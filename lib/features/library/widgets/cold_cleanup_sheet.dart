import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/models/media_item.dart';
import '../../../core/storage/duplicate_video_finder.dart';

/// Bottom sheet for:
/// 1. Cold large videos (0-play / stale) cleanup & H.265 transcode export
/// 2. Duplicate video detection (exact & suspected groups) with smart 1-tap
///    extra-copy selection
///
/// Neither tab pre-selects any video by default, and all destructive actions
/// require explicit secondary confirmation.
class ColdCleanupSheet extends StatefulWidget {
  const ColdCleanupSheet({
    super.key,
    required this.coldItems,
    this.allItems = const [],
    this.readLocalFingerprints = true,
    required this.onMoveSelectedToTrash,
    required this.onEmptyAllTrash,
    this.confirmInParent = false,
  });

  final List<MediaItem> coldItems;
  final List<MediaItem> allItems;
  final bool readLocalFingerprints;
  final Future<void> Function(List<MediaItem> selected) onMoveSelectedToTrash;
  final Future<void> Function() onEmptyAllTrash;
  final bool confirmInParent;

  @override
  State<ColdCleanupSheet> createState() => _ColdCleanupSheetState();
}

class _ColdCleanupSheetState extends State<ColdCleanupSheet>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  final Set<String> _coldSelectedIds = {};
  final Set<String> _dupSelectedIds = {};
  bool _busy = false;
  bool _scanningDuplicates = true;
  List<DuplicateVideoGroup> _duplicateGroups = const [];

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    _tabCtrl.addListener(() {
      if (mounted) setState(() {});
    });
    _scanDuplicates();
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  Future<void> _scanDuplicates() async {
    setState(() => _scanningDuplicates = true);
    try {
      final groups = await DuplicateVideoFinder.findDuplicates(
        widget.allItems,
        readLocalFingerprints: widget.readLocalFingerprints,
      );
      if (!mounted) return;
      setState(() {
        _duplicateGroups = groups;
        _scanningDuplicates = false;
      });
    } catch (_) {
      if (mounted) setState(() => _scanningDuplicates = false);
    }
  }

  List<MediaItem> get _selectedColdItems => widget.coldItems
      .where((e) => _coldSelectedIds.contains(e.id))
      .toList(growable: false);

  List<MediaItem> get _selectedDupItems {
    final byId = <String, MediaItem>{
      for (final g in _duplicateGroups)
        for (final item in g.items) item.id: item,
    };
    return _dupSelectedIds
        .map((id) => byId[id])
        .whereType<MediaItem>()
        .toList(growable: false);
  }

  List<MediaItem> get _activeSelectedItems =>
      _tabCtrl.index == 0 ? _selectedColdItems : _selectedDupItems;

  int get _activeSelectedBytes =>
      _activeSelectedItems.fold<int>(0, (sum, e) => sum + e.sizeBytes);

  String _formatSize(int bytes) {
    if (bytes >= 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / 1024).toStringAsFixed(0)} KB';
  }

  String _localizeDuplicateReason(String raw, AppLocalizations l10n) =>
      switch (raw) {
        '大小与头尾指纹完全一致' => l10n.s.dupReasonFingerprint,
        '文件大小与名称完全一致' => l10n.s.dupReasonNameSize,
        '标准化片名相同（可能为不同清晰度或副本）' => l10n.s.dupReasonSimilarTitle,
        _ => raw,
      };

  Future<void> _exportTranscodeList() async {
    final targets = _selectedColdItems;
    if (targets.isEmpty) return;
    final l10n = AppLocalizations.of(context);
    final lines = targets
        .map(
          (e) => l10n.s.libColdExportLine(
            e.relativePath,
            _formatSize(e.sizeBytes),
            '${e.playCount}',
          ),
        )
        .join('\n');
    await Clipboard.setData(ClipboardData(text: lines));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.s.libColdExportCopied('${targets.length}')),
      ),
    );
  }

  Future<void> _confirmAndMoveSelected() async {
    final targets = _activeSelectedItems;
    if (targets.isEmpty || _busy) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final l10n = AppLocalizations.of(ctx);
        return AlertDialog(
          title: Text(l10n.s.libColdConfirmMoveTitle),
          content: Text(
            l10n.s.libColdConfirmMoveBody(
              '${targets.length}',
              _formatSize(_activeSelectedBytes),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l10n.s.commonCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l10n.s.libColdConfirmMoveBtn),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busy = true);
    try {
      await widget.onMoveSelectedToTrash(targets);
      if (mounted) Navigator.of(context).pop(true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmAndEmptyTrash() async {
    if (_busy) return;
    if (widget.confirmInParent) {
      setState(() => _busy = true);
      try {
        await widget.onEmptyAllTrash();
      } finally {
        if (mounted) setState(() => _busy = false);
      }
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final l10n = AppLocalizations.of(ctx);
        return AlertDialog(
          title: Text(l10n.s.libColdConfirmEmptyTitle),
          content: Text(l10n.s.libColdConfirmEmptyBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l10n.s.commonCancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(ctx).colorScheme.error,
                foregroundColor: Theme.of(ctx).colorScheme.onError,
              ),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l10n.s.libColdEmptyConfirmBtn),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;
    await widget.onEmptyAllTrash();
  }

  void _selectExtraExactDuplicates() {
    setState(() {
      _dupSelectedIds.clear();
      for (final group in _duplicateGroups) {
        if (group.confidence != DuplicateConfidence.exact) continue;
        for (final item in group.items) {
          if (item.id != group.recommendedKeepId) {
            _dupSelectedIds.add(item.id);
          }
        }
      }
    });
  }

  Widget _buildColdTab(BuildContext context, AppLocalizations l10n) {
    final allSelected = widget.coldItems.isNotEmpty &&
        _coldSelectedIds.length == widget.coldItems.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.s.libColdSelectedSummary(
                  '${_selectedColdItems.length}',
                  '${widget.coldItems.length}',
                  _formatSize(_activeSelectedBytes),
                ),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            if (widget.coldItems.isNotEmpty)
              TextButton(
                onPressed: () {
                  setState(() {
                    if (allSelected) {
                      _coldSelectedIds.clear();
                    } else {
                      _coldSelectedIds
                          .addAll(widget.coldItems.map((e) => e.id));
                    }
                  });
                },
                child: Text(allSelected ? l10n.deselectAll : l10n.selectAll),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Expanded(
          child: widget.coldItems.isEmpty
              ? Center(child: Text(l10n.s.libColdEmptyState))
              : ListView.builder(
                  itemCount: widget.coldItems.length,
                  itemBuilder: (context, index) {
                    final item = widget.coldItems[index];
                    final checked = _coldSelectedIds.contains(item.id);
                    return CheckboxListTile(
                      value: checked,
                      onChanged: _busy
                          ? null
                          : (val) {
                              setState(() {
                                if (val == true) {
                                  _coldSelectedIds.add(item.id);
                                } else {
                                  _coldSelectedIds.remove(item.id);
                                }
                              });
                            },
                      title: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        l10n.s.libColdItemSub(
                          _formatSize(item.sizeBytes),
                          '${item.playCount}',
                          item.relativePath,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildDuplicatesTab(BuildContext context, AppLocalizations l10n) {
    if (_scanningDuplicates) {
      return const Center(child: CircularProgressIndicator());
    }
    final exactCount = _duplicateGroups
        .where((g) => g.confidence == DuplicateConfidence.exact)
        .length;
    final suspectedCount = _duplicateGroups.length - exactCount;
    final exactReclaim = _duplicateGroups
        .where((g) => g.confidence == DuplicateConfidence.exact)
        .fold<int>(0, (sum, g) => sum + g.reclaimableBytes);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                _duplicateGroups.isEmpty
                    ? l10n.s.libDupNoneFound
                    : l10n.s.libDupSummary(
                        '$exactCount',
                        _formatSize(exactReclaim),
                        '$suspectedCount',
                      ),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            if (exactCount > 0)
              TextButton(
                key: const Key('dup_select_extra_button'),
                onPressed: _selectExtraExactDuplicates,
                child: Text(l10n.s.libDupSelectExtras),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Expanded(
          child: _duplicateGroups.isEmpty
              ? Center(child: Text(l10n.s.libDupEmptyState))
              : ListView.builder(
                  itemCount: _duplicateGroups.length,
                  itemBuilder: (context, index) {
                    final group = _duplicateGroups[index];
                    final isExact =
                        group.confidence == DuplicateConfidence.exact;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: (isExact
                                            ? Colors.redAccent
                                            : Colors.amber)
                                        .withValues(alpha: 0.18),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    isExact
                                        ? l10n.s.libDupExactBadge
                                        : l10n.s.libDupSuspectedBadge,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: isExact
                                          ? Colors.redAccent
                                          : Colors.amber,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    l10n.s.libDupGroupMeta(
                                      _localizeDuplicateReason(
                                        group.reason,
                                        l10n,
                                      ),
                                      '${group.items.length}',
                                    ),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            for (final item in group.items)
                              CheckboxListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                value: _dupSelectedIds.contains(item.id),
                                onChanged: _busy
                                    ? null
                                    : (val) {
                                        setState(() {
                                          if (val == true) {
                                            _dupSelectedIds.add(item.id);
                                          } else {
                                            _dupSelectedIds.remove(item.id);
                                          }
                                        });
                                      },
                                title: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 13),
                                      ),
                                    ),
                                    if (item.id == group.recommendedKeepId)
                                      Container(
                                        margin: const EdgeInsetsDirectional.only(
                                          start: 6,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 1,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.teal
                                              .withValues(alpha: 0.18),
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          l10n.s.libDupRecommendedKeep,
                                          style: const TextStyle(
                                            fontSize: 10.5,
                                            color: Colors.tealAccent,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                subtitle: Text(
                                  l10n.s.libDupItemSub(
                                    _formatSize(item.sizeBytes),
                                    '${item.playCount}',
                                    item.relativePath,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 11),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final activeItems = _activeSelectedItems;
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.78,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(Icons.cleaning_services_outlined),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.s.libCleanupAssistantTitle,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _busy ? null : _confirmAndEmptyTrash,
                    icon: const Icon(Icons.delete_forever_outlined),
                    label: Text(l10n.s.libColdEmptyTrashBtn),
                  ),
                ],
              ),
              TabBar(
                controller: _tabCtrl,
                tabs: [
                  Tab(
                    text: l10n.s.libCleanupTabCold('${widget.coldItems.length}'),
                  ),
                  Tab(
                    text:
                        l10n.s.libCleanupTabDup('${_duplicateGroups.length}'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: TabBarView(
                  controller: _tabCtrl,
                  children: [
                    _buildColdTab(context, l10n),
                    _buildDuplicatesTab(context, l10n),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  if (_tabCtrl.index == 0) ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed:
                            _selectedColdItems.isEmpty || _busy
                                ? null
                                : _exportTranscodeList,
                        icon: const Icon(Icons.compress),
                        label: Text(l10n.s.libColdExportBtn),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: FilledButton.icon(
                      key: const Key('cleanup_move_to_trash_button'),
                      onPressed: activeItems.isEmpty || _busy
                          ? null
                          : _confirmAndMoveSelected,
                      icon: const Icon(Icons.delete_outline),
                      label: Text(
                        l10n.s.libCleanupMoveToTrashBtn('${activeItems.length}'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
