import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/pro_features.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/models/media_item.dart';
import '../../../core/models/source_config.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/sources/media_source.dart';
import '../../../core/theme/app_themes.dart';
import '../../../core/ui/quick_snackbar.dart';
import '../../../core/upload/nas_upload_task.dart';
import '../cache_tasks_page.dart';

/// Supported writable NAS source types for local video uploads.
bool isWritableNasSourceType(MediaSourceType type) {
  return type == MediaSourceType.smb ||
      type == MediaSourceType.webdav ||
      type == MediaSourceType.nfs;
}

/// Unified entry point for all 4 upload entry surfaces:
/// enforces Pro entitlement gate, loads writable NAS sources, presents
/// [NasUploadTargetSheet], enqueues the batch into `nasUploadManagerProvider`,
/// and shows a feedback SnackBar with a direct link to the Uploads tab.
Future<bool> openNasUploadFlow(
  BuildContext context,
  WidgetRef ref, {
  required List<NasUploadInputItem> items,
  String? initialSourceId,
  String? initialRelativeDir,
  bool allowDeleteLocalOption = true,
  VoidCallback? onRequestAddNasSource,
}) async {
  if (items.isEmpty) return false;
  final l10n = AppLocalizations.of(context);
  final entitlement = ref.read(proEntitlementProvider);
  if (!entitlement.canUploadToNas) {
    await showProFeatureDialog(
      context,
      featureName: l10n.s.nasUploadFeatureName,
      description: l10n.s.nasUploadProDesc,
    );
    return false;
  }

  final allSources = await ref.read(mediaStatsRepositoryProvider).getSources();
  final nasSources = allSources
      .where((s) => isWritableNasSourceType(s.type))
      .toList(growable: false);
  if (!context.mounted) return false;

  final chosen = await showModalBottomSheet<_NasUploadChoice>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppThemeTokens.of(context).cardBackground,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => _NasUploadTargetSheet(
      nasSources: nasSources,
      items: items,
      initialSourceId: initialSourceId,
      initialRelativeDir: initialRelativeDir,
      allowDeleteLocalOption: allowDeleteLocalOption,
      onRequestAddNasSource: onRequestAddNasSource,
    ),
  );
  if (chosen == null || !context.mounted) return false;

  ref.read(appPreferencesProvider.notifier).setLastNasUploadTarget(
        sourceId: chosen.source.id,
        relativeDir: chosen.relativeDir,
        conflictPolicy: chosen.conflictPolicy,
      );

  final manager = ref.read(nasUploadManagerProvider);
  final created = manager.enqueueBatch(
    targetSource: chosen.source,
    targetRelativeDir: chosen.relativeDir,
    items: items,
    conflictPolicy: chosen.conflictPolicy,
    deleteLocalAfterUpload: chosen.deleteLocalAfterUpload,
  );
  if (created.isEmpty || !context.mounted) return false;

  final messenger = ScaffoldMessenger.of(context);
  final navigator = Navigator.of(context);
  showQuickFeedbackSnackBar(
    messenger,
    message: l10n.s.nasUploadEnqueuedToast('${created.length}'),
    action: SnackBarAction(
      label: l10n.s.nasUploadViewProgressBtn,
      onPressed: () {
        navigator.push(
          MaterialPageRoute<void>(
            builder: (_) => const CacheTasksPage(initialTabIndex: 1),
          ),
        );
      },
    ),
  );
  return true;
}

class _NasUploadChoice {
  const _NasUploadChoice({
    required this.source,
    required this.relativeDir,
    required this.conflictPolicy,
    required this.deleteLocalAfterUpload,
  });

  final SourceConfig source;
  final String relativeDir;
  final UploadConflictPolicy conflictPolicy;
  final bool deleteLocalAfterUpload;
}

class _NasUploadTargetSheet extends ConsumerStatefulWidget {
  const _NasUploadTargetSheet({
    required this.nasSources,
    required this.items,
    required this.allowDeleteLocalOption,
    this.initialSourceId,
    this.initialRelativeDir,
    this.onRequestAddNasSource,
  });

  final List<SourceConfig> nasSources;
  final List<NasUploadInputItem> items;
  final bool allowDeleteLocalOption;
  final String? initialSourceId;
  final String? initialRelativeDir;
  final VoidCallback? onRequestAddNasSource;

  @override
  ConsumerState<_NasUploadTargetSheet> createState() =>
      _NasUploadTargetSheetState();
}

class _NasUploadTargetSheetState extends ConsumerState<_NasUploadTargetSheet> {
  SourceConfig? _selectedSource;
  String _currentDir = '';
  UploadConflictPolicy _conflictPolicy = UploadConflictPolicy.autoRename;
  bool _deleteLocalAfterUpload = false;

  bool _loadingDirs = false;
  bool _creatingDir = false;
  String? _dirError;
  List<String> _subdirs = const <String>[];
  int _loadSeq = 0;

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(appPreferencesProvider);
    _conflictPolicy = prefs.lastNasUploadConflictPolicy;
    if (widget.nasSources.isNotEmpty) {
      final preferredId = widget.initialSourceId?.isNotEmpty == true
          ? widget.initialSourceId!
          : prefs.lastNasUploadSourceId;
      _selectedSource = widget.nasSources
              .where((s) => s.id == preferredId)
              .firstOrNull ??
          widget.nasSources.first;
      if (widget.initialRelativeDir != null &&
          widget.initialSourceId == _selectedSource!.id) {
        _currentDir = normalizeRemoteRelativeDir(widget.initialRelativeDir!);
      } else if (_selectedSource!.id == prefs.lastNasUploadSourceId) {
        _currentDir = normalizeRemoteRelativeDir(prefs.lastNasUploadDir);
      } else {
        _currentDir = '';
      }
      unawaited(_loadSubdirectories());
    }
  }

  int get _totalBytes =>
      widget.items.fold<int>(0, (sum, e) => sum + e.sizeBytes);

  String _formatBytes(int bytes) {
    if (bytes <= 0) return '--';
    const kb = 1024.0;
    const mb = kb * 1024;
    const gb = mb * 1024;
    if (bytes >= gb) return '${(bytes / gb).toStringAsFixed(2)} GB';
    if (bytes >= mb) return '${(bytes / mb).toStringAsFixed(1)} MB';
    if (bytes >= kb) return '${(bytes / kb).toStringAsFixed(0)} KB';
    return '$bytes B';
  }

  Future<void> _loadSubdirectories() async {
    final sourceCfg = _selectedSource;
    if (sourceCfg == null) return;
    final seq = ++_loadSeq;
    setState(() {
      _loadingDirs = true;
      _dirError = null;
    });
    try {
      final registry = ref.read(mediaSourceRegistryProvider);
      final src = await registry.getOrCreate(sourceCfg);
      if (src is! UploadableMediaSource) {
        throw StateError('该数据源暂不支持上传');
      }
      final dirs = await (src as UploadableMediaSource)
          .listSubdirectories(_currentDir);
      if (!mounted || seq != _loadSeq) return;
      setState(() {
        _subdirs = dirs;
        _loadingDirs = false;
      });
    } catch (e) {
      if (!mounted || seq != _loadSeq) return;
      final friendly = switch (sourceCfg.type) {
        MediaSourceType.smb => formatSmbErrorMessage(e),
        MediaSourceType.webdav => formatWebDavErrorMessage(e),
        MediaSourceType.nfs => formatNfsErrorMessage(e),
        _ => e.toString(),
      };
      setState(() {
        _subdirs = const <String>[];
        _dirError = friendly;
        _loadingDirs = false;
      });
    }
  }

  Future<void> _createSubfolder() async {
    final sourceCfg = _selectedSource;
    if (sourceCfg == null || _creatingDir) return;
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Text(l10n.s.nasUploadNewFolderTitle),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: InputDecoration(
              hintText: l10n.s.nasUploadNewFolderHint,
            ),
            onSubmitted: (v) => Navigator.of(dialogCtx).pop(v.trim()),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(),
              child: Text(l10n.isChinese ? '取消' : 'Cancel'),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.of(dialogCtx).pop(controller.text.trim()),
              child: Text(l10n.isChinese ? '确定' : 'Confirm'),
            ),
          ],
        );
      },
    );
    controller.dispose();
    if (name == null || name.isEmpty || !mounted) return;
    final cleanName = name.replaceAll(RegExp(r'[/\\:*?"<>|]'), '_').trim();
    if (cleanName.isEmpty) return;

    setState(() => _creatingDir = true);
    try {
      final registry = ref.read(mediaSourceRegistryProvider);
      final src = await registry.getOrCreate(sourceCfg);
      if (src is! UploadableMediaSource) {
        throw StateError('该数据源不支持创建文件夹');
      }
      final nextDir =
          _currentDir.isEmpty ? cleanName : '$_currentDir/$cleanName';
      await (src as UploadableMediaSource).ensureDirectory(nextDir);
      if (!mounted) return;
      setState(() {
        _currentDir = nextDir;
        _creatingDir = false;
      });
      await _loadSubdirectories();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _creatingDir = false;
        _dirError = e.toString();
      });
    }
  }

  String _protocolLabel(MediaSourceType type) {
    return switch (type) {
      MediaSourceType.smb => 'SMB',
      MediaSourceType.webdav => 'WebDAV',
      MediaSourceType.nfs => 'NFS',
      _ => type.name.toUpperCase(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final s = l10n.s;
    final tokens = AppThemeTokens.of(context);
    final scheme = Theme.of(context).colorScheme;
    final hasCleanableLocalItems = widget.allowDeleteLocalOption &&
        widget.items.any((e) => e.localMediaItem != null);
    final breadcrumbs = _currentDir.isEmpty
        ? const <String>[]
        : _currentDir.split('/');

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.86,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),
            Center(
              child: Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: tokens.hairlineSeparator,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
              child: Row(
                children: [
                  Icon(Icons.cloud_upload_outlined, color: scheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.nasUploadSheetTitle,
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          s.nasUploadSummaryCount(
                            '${widget.items.length}',
                            _formatBytes(_totalBytes),
                          ),
                          style: TextStyle(
                            fontSize: 12,
                            color: tokens.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            if (widget.nasSources.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.dns_outlined,
                      size: 42,
                      color: tokens.mutedText,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      s.nasUploadNoSourcesTitle,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      s.nasUploadNoSourcesSub,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12.5, color: tokens.mutedText),
                    ),
                    if (widget.onRequestAddNasSource != null) ...[
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: () {
                          Navigator.of(context).pop();
                          widget.onRequestAddNasSource?.call();
                        },
                        icon: const Icon(Icons.add_rounded),
                        label: Text(s.libAddNetworkResource),
                      ),
                    ],
                  ],
                ),
              )
            else
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  children: [
                    // 1. Target NAS source selector
                    Text(
                      s.nasUploadSelectTargetLabel,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: tokens.mutedText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: widget.nasSources.map((src) {
                          final selected = src.id == _selectedSource?.id;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              selected: selected,
                              label: Text(
                                '${src.name} (${_protocolLabel(src.type)})',
                              ),
                              onSelected: (_) {
                                if (src.id == _selectedSource?.id) return;
                                setState(() {
                                  _selectedSource = src;
                                  _currentDir = '';
                                });
                                unawaited(_loadSubdirectories());
                              },
                            ),
                          );
                        }).toList(growable: false),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 2. Remote directory browser + breadcrumb + New folder
                    Row(
                      children: [
                        Text(
                          s.nasUploadTargetDirLabel,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: tokens.mutedText,
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: _creatingDir ? null : _createSubfolder,
                          icon: _creatingDir
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(
                                  Icons.create_new_folder_outlined,
                                  size: 16,
                                ),
                          label: Text(s.nasUploadNewFolderBtn),
                        ),
                      ],
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ActionChip(
                            label: Text(s.nasUploadRootDirLabel),
                            avatar: const Icon(Icons.home_outlined, size: 15),
                            onPressed: _currentDir.isEmpty
                                ? null
                                : () {
                                    setState(() => _currentDir = '');
                                    unawaited(_loadSubdirectories());
                                  },
                          ),
                          for (var i = 0; i < breadcrumbs.length; i++) ...[
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2),
                              child: Icon(Icons.chevron_right_rounded, size: 16),
                            ),
                            ActionChip(
                              label: Text(breadcrumbs[i]),
                              onPressed: i == breadcrumbs.length - 1
                                  ? null
                                  : () {
                                      setState(() {
                                        _currentDir = breadcrumbs
                                            .sublist(0, i + 1)
                                            .join('/');
                                      });
                                      unawaited(_loadSubdirectories());
                                    },
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      constraints: const BoxConstraints(
                        minHeight: 88,
                        maxHeight: 190,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.surface.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: tokens.hairlineSeparator),
                      ),
                      child: _loadingDirs
                          ? const Center(
                              child: Padding(
                                padding: EdgeInsets.all(20),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                ),
                              ),
                            )
                          : _dirError != null
                              ? Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(14),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          _dirError!,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: scheme.error,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        TextButton.icon(
                                          onPressed: _loadSubdirectories,
                                          icon: const Icon(
                                            Icons.refresh_rounded,
                                            size: 16,
                                          ),
                                          label: Text(
                                            l10n.isChinese ? '重试' : 'Retry',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : _subdirs.isEmpty
                                  ? Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Text(
                                          s.nasUploadDirEmpty,
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            color: tokens.mutedText,
                                          ),
                                        ),
                                      ),
                                    )
                                  : ListView.separated(
                                      shrinkWrap: true,
                                      itemCount: _subdirs.length,
                                      separatorBuilder: (_, _) => Divider(
                                        height: 1,
                                        color: tokens.hairlineSeparator,
                                      ),
                                      itemBuilder: (_, idx) {
                                        final name = _subdirs[idx];
                                        return ListTile(
                                          dense: true,
                                          leading: Icon(
                                            Icons.folder_rounded,
                                            color: scheme.primary,
                                            size: 20,
                                          ),
                                          title: Text(
                                            name,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          trailing: const Icon(
                                            Icons.chevron_right_rounded,
                                            size: 18,
                                          ),
                                          onTap: () {
                                            setState(() {
                                              _currentDir = _currentDir.isEmpty
                                                  ? name
                                                  : '$_currentDir/$name';
                                            });
                                            unawaited(_loadSubdirectories());
                                          },
                                        );
                                      },
                                    ),
                    ),
                    const SizedBox(height: 16),

                    // 3. Conflict resolution policy
                    Text(
                      s.nasUploadConflictLabel,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: tokens.mutedText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SegmentedButton<UploadConflictPolicy>(
                      segments: [
                        ButtonSegment(
                          value: UploadConflictPolicy.autoRename,
                          label: Text(s.nasUploadConflictRename),
                        ),
                        ButtonSegment(
                          value: UploadConflictPolicy.skip,
                          label: Text(s.nasUploadConflictSkip),
                        ),
                        ButtonSegment(
                          value: UploadConflictPolicy.overwrite,
                          label: Text(s.nasUploadConflictOverwrite),
                        ),
                      ],
                      selected: {_conflictPolicy},
                      onSelectionChanged: (set) {
                        if (set.isNotEmpty) {
                          setState(() => _conflictPolicy = set.first);
                        }
                      },
                    ),

                    if (hasCleanableLocalItems) ...[
                      const SizedBox(height: 12),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          s.nasUploadDeleteLocalTitle,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          s.nasUploadDeleteLocalSub,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: _deleteLocalAfterUpload
                                ? scheme.error
                                : tokens.mutedText,
                          ),
                        ),
                        value: _deleteLocalAfterUpload,
                        onChanged: (v) =>
                            setState(() => _deleteLocalAfterUpload = v),
                      ),
                    ],
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      key: const Key('nas_upload_confirm_btn'),
                      onPressed: _selectedSource == null
                          ? null
                          : () {
                              Navigator.of(context).pop(
                                _NasUploadChoice(
                                  source: _selectedSource!,
                                  relativeDir: _currentDir,
                                  conflictPolicy: _conflictPolicy,
                                  deleteLocalAfterUpload:
                                      hasCleanableLocalItems &&
                                          _deleteLocalAfterUpload,
                                ),
                              );
                            },
                      icon: const Icon(Icons.cloud_upload_rounded),
                      label: Text(
                        '${s.nasUploadStartBtn} (${widget.items.length})',
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
