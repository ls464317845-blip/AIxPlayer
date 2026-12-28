import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../core/l10n/app_localizations.dart';
import '../../../core/models/media_item.dart';
import '../../../core/models/source_config.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/sources/local_file_mover.dart';
import '../../../core/sources/media_source.dart';
import '../../../core/theme/app_themes.dart';
import '../../../core/ui/quick_snackbar.dart';

/// Unified entry point for moving selected items (local or NAS) into a target
/// folder within the same source. Returns `true` when at least one item moved.
Future<bool> openMoveToFolderFlow(
  BuildContext context,
  WidgetRef ref, {
  required List<MediaItem> items,
}) async {
  if (items.isEmpty) return false;
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);

  // Enforce single-source move (Scheme A: zero hidden cross-machine traffic).
  final uniqueSourceIds = items.map((e) => e.sourceId).toSet();
  if (uniqueSourceIds.length > 1) {
    showQuickFeedbackSnackBar(
      messenger,
      message: l10n.s.moveToFolderMultiSourceError,
    );
    return false;
  }

  final sourceId = uniqueSourceIds.first;
  final allSources = await ref.read(mediaStatsRepositoryProvider).getSources();
  final sourceConfig = allSources.where((s) => s.id == sourceId).firstOrNull;
  if (!context.mounted) return false;

  if (sourceConfig == null || sourceConfig.type.isReadOnly) {
    showQuickFeedbackSnackBar(
      messenger,
      message: l10n.s.moveToFolderUnsupportedSource,
    );
    return false;
  }

  final isLocal = sourceConfig.type == MediaSourceType.local;
  if (isLocal) {
    final granted = await hasLocalMovePermission();
    if (!context.mounted) return false;
    if (!granted) {
      final shouldRequest = await showDialog<bool>(
        context: context,
        builder: (dialogCtx) => AlertDialog(
          title: Text(l10n.s.moveToFolderNeedPermissionTitle),
          content: Text(l10n.s.moveToFolderNeedPermissionBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(false),
              child: Text(l10n.isChinese ? '取消' : 'Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogCtx).pop(true),
              child: Text(l10n.isChinese ? '前往开启' : 'Open Settings'),
            ),
          ],
        ),
      );
      if (shouldRequest != true) return false;
      final ok = await requestLocalMovePermission();
      if (!ok || !context.mounted) return false;
    }
  } else {
    final registry = ref.read(mediaSourceRegistryProvider);
    final src = await registry.getOrCreate(sourceConfig);
    if (!context.mounted) return false;
    if (src is! MovableMediaSource || src is! UploadableMediaSource) {
      showQuickFeedbackSnackBar(
        messenger,
        message: l10n.s.moveToFolderUnsupportedSource,
      );
      return false;
    }
  }

  final choice = await showModalBottomSheet<_MoveTargetChoice>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppThemeTokens.of(context).cardBackground,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => _MoveToFolderSheet(
      sourceConfig: sourceConfig,
      itemCount: items.length,
    ),
  );
  if (choice == null || !context.mounted) return false;

  return _executeBatchMove(
    context,
    ref,
    sourceConfig: sourceConfig,
    items: items,
    choice: choice,
  );
}

class _MoveTargetChoice {
  const _MoveTargetChoice({
    required this.relativeDir,
    required this.conflictPolicy,
  });

  final String relativeDir;
  final UploadConflictPolicy conflictPolicy;
}

Future<bool> _executeBatchMove(
  BuildContext context,
  WidgetRef ref, {
  required SourceConfig sourceConfig,
  required List<MediaItem> items,
  required _MoveTargetChoice choice,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final repo = ref.read(mediaStatsRepositoryProvider);
  final thumbService = ref.read(thumbnailServiceProvider);
  final isLocal = sourceConfig.type == MediaSourceType.local;

  final progressNotifier = ValueNotifier<(int, int)>((0, items.length));
  var cancelled = false;

  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogCtx) => PopScope(
      canPop: false,
      child: AlertDialog(
        content: ValueListenableBuilder<(int, int)>(
          valueListenable: progressNotifier,
          builder: (_, pair, _) {
            final current = pair.$1;
            final total = pair.$2;
            return Row(
              children: [
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2.5),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    l10n.s.moveToFolderProgress('$current', '$total'),
                  ),
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              cancelled = true;
              Navigator.of(dialogCtx).pop();
            },
            child: Text(l10n.s.libStopBtn),
          ),
        ],
      ),
    ),
  );

  var moved = 0;
  var skipped = 0;
  var failed = 0;
  String? firstError;

  try {
    if (isLocal) {
      final rootDir = resolveLocalMoveRoot(sourceConfig.rootPath);
      final targetDirPath = choice.relativeDir.isEmpty
          ? rootDir
          : p.join(rootDir, choice.relativeDir.replaceAll('/', p.separator));
      for (var i = 0; i < items.length; i++) {
        if (cancelled) break;
        progressNotifier.value = (i + 1, items.length);
        final item = items[i];
        final outcome = await moveLocalVideoFile(
          item: item,
          targetDirPath: targetDirPath,
          sourceRootPath: sourceConfig.rootPath,
          conflictPolicy: choice.conflictPolicy,
        );
        if (!outcome.ok) {
          failed++;
          firstError ??= outcome.errorMessage;
          continue;
        }
        if (outcome.skipped) {
          skipped++;
          continue;
        }
        final newTitle = p.basenameWithoutExtension(outcome.finalFileName);
        final migrated = await repo.migrateMovedItem(
          oldItem: item,
          newRelativePath: outcome.relativePath,
          newUri: outcome.destPath,
          newTitle: newTitle.isNotEmpty ? newTitle : item.title,
        );
        final newThumb =
            await thumbService.migrateThumbnailKey(item.id, migrated.id);
        if (newThumb != null && newThumb.isNotEmpty) {
          await repo.updateThumbnailPath(
            itemId: migrated.id,
            thumbnailPath: newThumb,
          );
        }
        moved++;
      }
    } else {
      final registry = ref.read(mediaSourceRegistryProvider);
      final src = await registry.getOrCreate(sourceConfig);
      final movable = src as MovableMediaSource;
      for (var i = 0; i < items.length; i++) {
        if (cancelled) break;
        progressNotifier.value = (i + 1, items.length);
        final item = items[i];
        try {
          final res = await movable.moveItemToDirectory(
            item: item,
            targetRelativeDir: choice.relativeDir,
            conflictPolicy: choice.conflictPolicy,
          );
          if (res.wasSkipped) {
            skipped++;
            continue;
          }
          final newTitle = p.posix.basenameWithoutExtension(res.finalFileName);
          final migrated = await repo.migrateMovedItem(
            oldItem: item,
            newRelativePath: res.relativePath,
            newUri: res.uri,
            newTitle: newTitle.isNotEmpty ? newTitle : item.title,
          );
          final newThumb =
              await thumbService.migrateThumbnailKey(item.id, migrated.id);
          if (newThumb != null && newThumb.isNotEmpty) {
            await repo.updateThumbnailPath(
              itemId: migrated.id,
              thumbnailPath: newThumb,
            );
          }
          moved++;
        } catch (e) {
          failed++;
          firstError ??= _formatMoveError(e, sourceConfig.type, l10n);
        }
      }
    }
  } finally {
    if (!cancelled && context.mounted) {
      Navigator.of(context, rootNavigator: true).pop();
    }
    progressNotifier.dispose();
  }

  if (moved > 0) {
    if (isLocal) {
      ref.read(localLibraryRevisionProvider.notifier).bump();
    } else {
      ref.read(networkLibraryRevisionProvider.notifier).bump();
    }
  }

  if (!context.mounted) return moved > 0;
  final summary = l10n.s.moveToFolderDoneSummary(
    '$moved',
    '$skipped',
    '$failed',
  );
  showQuickFeedbackSnackBar(
    messenger,
    message: (failed > 0 && firstError != null && firstError.isNotEmpty)
        ? '$summary\n$firstError'
        : summary,
  );
  return moved > 0;
}

String _formatMoveError(
  Object error,
  MediaSourceType type,
  AppLocalizations l10n,
) {
  final raw = error.toString();
  if (raw.contains('CROSS_SHARE_MOVE_UNSUPPORTED')) {
    return l10n.s.moveToFolderCrossShareUnsupported;
  }
  if (raw.contains('WEBDAV_MOVE_NOT_SUPPORTED')) {
    return l10n.s.moveToFolderWebDavUnsupported;
  }
  return switch (type) {
    MediaSourceType.smb => formatSmbErrorMessage(error),
    MediaSourceType.webdav => formatWebDavErrorMessage(error),
    MediaSourceType.nfs => formatNfsErrorMessage(error),
    _ => raw,
  };
}

class _MoveToFolderSheet extends ConsumerStatefulWidget {
  const _MoveToFolderSheet({
    required this.sourceConfig,
    required this.itemCount,
  });

  final SourceConfig sourceConfig;
  final int itemCount;

  @override
  ConsumerState<_MoveToFolderSheet> createState() => _MoveToFolderSheetState();
}

class _MoveToFolderSheetState extends ConsumerState<_MoveToFolderSheet> {
  String _currentDir = '';
  UploadConflictPolicy _conflictPolicy = UploadConflictPolicy.autoRename;
  bool _loadingDirs = false;
  bool _creatingDir = false;
  String? _dirError;
  List<String> _subdirs = const <String>[];
  int _loadSeq = 0;

  bool get _isLocal => widget.sourceConfig.type == MediaSourceType.local;

  @override
  void initState() {
    super.initState();
    unawaited(_loadSubdirectories());
  }

  Future<void> _loadSubdirectories() async {
    final seq = ++_loadSeq;
    setState(() {
      _loadingDirs = true;
      _dirError = null;
    });
    try {
      List<String> dirs;
      if (_isLocal) {
        final root = resolveLocalMoveRoot(widget.sourceConfig.rootPath);
        final full = _currentDir.isEmpty
            ? root
            : p.join(root, _currentDir.replaceAll('/', p.separator));
        dirs = await listLocalSubdirectories(full);
      } else {
        final registry = ref.read(mediaSourceRegistryProvider);
        final src = await registry.getOrCreate(widget.sourceConfig);
        if (src is! UploadableMediaSource) {
          throw StateError('UNSUPPORTED');
        }
        dirs = await (src as UploadableMediaSource)
            .listSubdirectories(_currentDir);
      }
      if (!mounted || seq != _loadSeq) return;
      setState(() {
        _subdirs = dirs;
        _loadingDirs = false;
      });
    } catch (e) {
      if (!mounted || seq != _loadSeq) return;
      setState(() {
        _subdirs = const <String>[];
        _dirError = _formatMoveError(
          e,
          widget.sourceConfig.type,
          AppLocalizations.of(context),
        );
        _loadingDirs = false;
      });
    }
  }

  Future<void> _createSubfolder() async {
    if (_creatingDir) return;
    final l10n = AppLocalizations.of(context);
    final rawName = await showDialog<String>(
      context: context,
      builder: (_) => _CreateFolderDialog(
        title: l10n.s.moveToFolderNewFolderTitle,
        hintText: l10n.s.moveToFolderNewFolderHint,
        cancelLabel: l10n.isChinese ? '取消' : 'Cancel',
        confirmLabel: l10n.isChinese ? '确定' : 'Confirm',
      ),
    );
    if (rawName == null || rawName.trim().isEmpty || !mounted) return;
    final cleanName =
        rawName.trim().replaceAll(RegExp(r'[/\\:*?"<>|]'), '_').trim();
    if (cleanName.isEmpty) return;

    setState(() => _creatingDir = true);
    try {
      final nextDir =
          _currentDir.isEmpty ? cleanName : '$_currentDir/$cleanName';
      if (_isLocal) {
        final root = resolveLocalMoveRoot(widget.sourceConfig.rootPath);
        final full = p.join(root, nextDir.replaceAll('/', p.separator));
        await ensureLocalDirectory(full);
      } else {
        final registry = ref.read(mediaSourceRegistryProvider);
        final src = await registry.getOrCreate(widget.sourceConfig);
        if (src is! UploadableMediaSource) {
          throw StateError('UNSUPPORTED');
        }
        await (src as UploadableMediaSource).ensureDirectory(nextDir);
      }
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
        _dirError = _formatMoveError(
          e,
          widget.sourceConfig.type,
          l10n,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final s = l10n.s;
    final tokens = AppThemeTokens.of(context);
    final scheme = Theme.of(context).colorScheme;
    final breadcrumbs = _currentDir.isEmpty
        ? const <String>[]
        : _currentDir.split('/');

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.84,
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
                  Icon(Icons.drive_file_move_outlined, color: scheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.moveToFolderSheetTitle,
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${widget.sourceConfig.name} · ${s.moveToFolderSummaryCount('${widget.itemCount}')}',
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
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          size: 16,
                          color: scheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            s.moveToFolderHintBanner,
                            style: TextStyle(
                              fontSize: 12,
                              color: scheme.onSurface.withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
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
                          label: Text(
                            _isLocal
                                ? s.moveToFolderLocalRootLabel
                                : s.nasUploadRootDirLabel,
                          ),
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
                      maxHeight: 220,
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
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    key: const Key('move_to_folder_confirm_btn'),
                    onPressed: () {
                      Navigator.of(context).pop(
                        _MoveTargetChoice(
                          relativeDir: _currentDir,
                          conflictPolicy: _conflictPolicy,
                        ),
                      );
                    },
                    icon: const Icon(Icons.drive_file_move_rounded),
                    label: Text(
                      '${s.moveToFolderConfirmBtn} (${widget.itemCount})',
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

class _CreateFolderDialog extends StatefulWidget {
  const _CreateFolderDialog({
    required this.title,
    required this.hintText,
    required this.cancelLabel,
    required this.confirmLabel,
  });

  final String title;
  final String hintText;
  final String cancelLabel;
  final String confirmLabel;

  @override
  State<_CreateFolderDialog> createState() => _CreateFolderDialogState();
}

class _CreateFolderDialogState extends State<_CreateFolderDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: InputDecoration(hintText: widget.hintText),
        onSubmitted: (v) => Navigator.of(context).pop(v.trim()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(widget.cancelLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}
