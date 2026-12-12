import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
  });

  final List<MediaItem> coldItems;
  final List<MediaItem> allItems;
  final bool readLocalFingerprints;
  final Future<void> Function(List<MediaItem> selected) onMoveSelectedToTrash;
  final Future<void> Function() onEmptyAllTrash;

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

  Future<void> _exportTranscodeList() async {
    final targets = _selectedColdItems;
    if (targets.isEmpty) return;
    final lines = targets
        .map(
          (e) =>
              '${e.relativePath}  # ${_formatSize(e.sizeBytes)} | 播放${e.playCount}次',
        )
        .join('\n');
    await Clipboard.setData(ClipboardData(text: lines));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('已复制 ${targets.length} 条待 H.265 压缩文件路径到剪贴板'),
      ),
    );
  }

  Future<void> _confirmAndMoveSelected() async {
    final targets = _activeSelectedItems;
    if (targets.isEmpty || _busy) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('确认移入待清理箱'),
        content: Text(
          '你已勾选 ${targets.length} 个视频（共 ${_formatSize(_activeSelectedBytes)}）。\n'
          '移入待清理箱后仍可从待清理筛选中恢复，确定执行？',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('确认移入'),
          ),
        ],
      ),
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
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('确认清空待清理箱'),
        content: const Text(
          '清空待清理箱将永久删除其中所有视频文件，操作不可恢复！确定继续？',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('永久清空'),
          ),
        ],
      ),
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

  Widget _buildColdTab(BuildContext context) {
    final allSelected = widget.coldItems.isNotEmpty &&
        _coldSelectedIds.length == widget.coldItems.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '已勾选 ${_selectedColdItems.length} / ${widget.coldItems.length} 个（${_formatSize(_activeSelectedBytes)}）',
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
                child: Text(allSelected ? '取消全选' : '全选'),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Expanded(
          child: widget.coldItems.isEmpty
              ? const Center(child: Text('暂无长期吃灰的大体积视频，硬盘很健康！'))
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
                        '${_formatSize(item.sizeBytes)} · 播放 ${item.playCount} 次 · ${item.relativePath}',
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

  Widget _buildDuplicatesTab(BuildContext context) {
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
                    ? '未发现重复视频'
                    : '精确重复 $exactCount 组（可省 ${_formatSize(exactReclaim)}）· 疑似 $suspectedCount 组',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            if (exactCount > 0)
              TextButton(
                key: const Key('dup_select_extra_button'),
                onPressed: _selectExtraExactDuplicates,
                child: const Text('一键勾选多余副本'),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Expanded(
          child: _duplicateGroups.isEmpty
              ? const Center(child: Text('太棒了，暂未扫描到重复视频！'))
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
                                    isExact ? '精确重复' : '疑似同片',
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
                                    '${group.reason} · ${group.items.length} 份',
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
                                        margin: const EdgeInsets.only(left: 6),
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
                                        child: const Text(
                                          '建议保留',
                                          style: TextStyle(
                                            fontSize: 10.5,
                                            color: Colors.tealAccent,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                subtitle: Text(
                                  '${_formatSize(item.sizeBytes)} · 播放${item.playCount}次 · ${item.relativePath}',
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
                  const Expanded(
                    child: Text(
                      '硬盘瘦身助手',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _busy ? null : _confirmAndEmptyTrash,
                    icon: const Icon(Icons.delete_forever_outlined),
                    label: const Text('清空待清理箱'),
                  ),
                ],
              ),
              TabBar(
                controller: _tabCtrl,
                tabs: [
                  Tab(text: '冷门大文件 (${widget.coldItems.length})'),
                  Tab(text: '重复视频 (${_duplicateGroups.length})'),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: TabBarView(
                  controller: _tabCtrl,
                  children: [
                    _buildColdTab(context),
                    _buildDuplicatesTab(context),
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
                        label: const Text('导出转码清单'),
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
                      label: Text('移入待清理箱 (${activeItems.length})'),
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
