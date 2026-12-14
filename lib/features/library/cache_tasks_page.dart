import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/cache/network_cache_policy.dart';
import '../../core/models/media_item.dart';
import '../../core/providers/app_providers.dart';
import '../../core/sources/media_source.dart';
import '../../core/theme/app_themes.dart';
import '../../core/ui/quick_snackbar.dart';
import '../feed/feed_controller.dart';

enum _CacheTaskFilter { all, active, completed }

/// Dedicated page splitting permanent local downloads (`Movies/SwipeNasPlayer`)
/// and temporary network video caches (`network_video_cache/`), with per-tab
/// `全部 / 进行中 / 已完成` filters and cache-to-download promotion.
class CacheTasksPage extends ConsumerStatefulWidget {
  const CacheTasksPage({super.key});

  @override
  ConsumerState<CacheTasksPage> createState() => _CacheTasksPageState();
}

class _CacheTasksPageState extends ConsumerState<CacheTasksPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  _CacheTaskFilter _filter = _CacheTaskFilter.all;

  @override
  void initState() {
    super.initState();
    final tasks = ref.read(networkVideoCacheProvider).tasksNotifier.value;
    final hasDownloads = tasks.any((t) => t.isLocalDownload);
    final hasCaches = tasks.any((t) => !t.isLocalDownload);
    final initialIndex = (!hasDownloads && hasCaches) ? 1 : 0;
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: initialIndex,
    )..addListener(() {
        if (!_tabController.indexIsChanging && mounted) {
          setState(() {});
        }
      });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _promoteToDownload(NetworkCacheTaskInfo task) async {
    final cache = ref.read(networkVideoCacheProvider);
    final messenger = ScaffoldMessenger.of(context);
    final res = await cache.promoteCacheToDownload(
      task.itemId,
      title: task.title,
    );
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      messenger,
      message: res != null
          ? '已转存到 Movies/SwipeNasPlayer（永久保存）'
          : '转存失败，缓存文件可能已失效',
    );
    if (res != null) {
      _tabController.animateTo(0);
    }
  }

  Future<void> _playCompletedTask(NetworkCacheTaskInfo task) async {
    final MediaItem item;
    if (task.isLocalDownload &&
        task.localUri != null &&
        task.localUri!.isNotEmpty) {
      item = MediaItem(
        id: computeMediaId(kDefaultDeviceMediaSourceId, task.localUri!),
        sourceId: kDefaultDeviceMediaSourceId,
        sourceType: MediaSourceType.local,
        relativePath: task.localUri!,
        title: task.title,
        uri: task.localUri!,
        sizeBytes: task.receivedBytes,
        updatedAt: DateTime.now(),
      );
    } else {
      final cache = ref.read(networkVideoCacheProvider);
      final cachedUri = await cache.getCachedFileUri(task.itemId);
      if (cachedUri == null || !mounted) return;
      item = MediaItem(
        id: task.itemId,
        sourceId: 'browser_sniffed_source',
        sourceType: MediaSourceType.remoteFeed,
        relativePath: cachedUri.path,
        title: task.title,
        uri: cachedUri.toString(),
        sizeBytes: task.receivedBytes,
        updatedAt: DateTime.now(),
      );
    }
    if (!mounted) return;
    ref.read(feedControllerProvider.notifier).setQueue([item], initialIndex: 0);
    ref.read(navigationTabProvider.notifier).selectTab(0);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final cache = ref.read(networkVideoCacheProvider);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;

    return ValueListenableBuilder<List<NetworkCacheTaskInfo>>(
      valueListenable: cache.tasksNotifier,
      builder: (ctx, allTasks, _) {
        final isDownloadTab = _tabController.index == 0;
        final downloadTasks = allTasks
            .where((t) => t.isLocalDownload)
            .toList(growable: false);
        final cacheTasks = allTasks
            .where((t) => !t.isLocalDownload)
            .toList(growable: false);
        final tasks = isDownloadTab ? downloadTasks : cacheTasks;
        final activeCount = tasks.where((t) => t.isActive).length;
        final completedCount =
            tasks.where((t) => t.status == CacheTaskStatus.completed).length;
        final hasFinished = tasks.any(
          (t) => !t.isActive && t.status != CacheTaskStatus.paused,
        );

        final filtered = switch (_filter) {
          _CacheTaskFilter.all => tasks,
          _CacheTaskFilter.active =>
            tasks.where((t) => t.isActive).toList(growable: false),
          _CacheTaskFilter.completed => tasks
              .where((t) => t.status == CacheTaskStatus.completed)
              .toList(growable: false),
        };

        return Scaffold(
          appBar: AppBar(
            title: const Text('下载与缓存任务'),
            actions: [
              if (hasFinished)
                TextButton(
                  onPressed: () => cache.clearFinishedTasks(
                    isLocalDownload: isDownloadTab,
                  ),
                  child: const Text('清除已完成'),
                ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(94),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TabBar(
                    controller: _tabController,
                    tabs: [
                      Tab(text: '下载 (${downloadTasks.length})'),
                      Tab(text: '缓存 (${cacheTasks.length})'),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                    child: Row(
                      children: [
                        _TaskFilterPill(
                          key: const Key('cache_tasks_filter_all'),
                          label: '全部 (${tasks.length})',
                          selected: _filter == _CacheTaskFilter.all,
                          accent: accent,
                          tokens: tokens,
                          onTap: () =>
                              setState(() => _filter = _CacheTaskFilter.all),
                        ),
                        const SizedBox(width: 8),
                        _TaskFilterPill(
                          key: const Key('cache_tasks_filter_active'),
                          label: '进行中 ($activeCount)',
                          selected: _filter == _CacheTaskFilter.active,
                          accent: accent,
                          tokens: tokens,
                          onTap: () =>
                              setState(() => _filter = _CacheTaskFilter.active),
                        ),
                        const SizedBox(width: 8),
                        _TaskFilterPill(
                          key: const Key('cache_tasks_filter_completed'),
                          label: '已完成 ($completedCount)',
                          selected: _filter == _CacheTaskFilter.completed,
                          accent: accent,
                          tokens: tokens,
                          onTap: () => setState(
                            () => _filter = _CacheTaskFilter.completed,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: filtered.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isDownloadTab
                              ? Icons.download_done_rounded
                              : Icons.cloud_done_outlined,
                          size: 48,
                          color: tokens.mutedText,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          isDownloadTab
                              ? switch (_filter) {
                                  _CacheTaskFilter.all =>
                                    '暂无永久下载任务\n视频保存在 Movies/SwipeNasPlayer，不受缓存自动清理影响',
                                  _CacheTaskFilter.active => '当前没有进行中的下载任务',
                                  _CacheTaskFilter.completed => '暂无已完成的下载任务',
                                }
                              : switch (_filter) {
                                  _CacheTaskFilter.all =>
                                    '暂无临时缓存任务\n播放网络视频或长按「缓存到本地」后将在此显示实时进度',
                                  _CacheTaskFilter.active => '当前没有进行中的缓存任务',
                                  _CacheTaskFilter.completed => '暂无已完成的缓存任务',
                                },
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13.5,
                            color: tokens.mutedText,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (_, index) {
                    final task = filtered[index];
                    return _CacheTaskCard(
                      key: ValueKey('cache_task_${task.itemId}'),
                      task: task,
                      onPause: task.isActive
                          ? () => cache.pauseTask(task.itemId)
                          : null,
                      onResume: task.canResume
                          ? () => cache.resumeTask(task.itemId)
                          : null,
                      onCancel: (task.isActive || task.canResume)
                          ? () => cache.cancelTask(task.itemId)
                          : null,
                      onPromoteToDownload: (!task.isLocalDownload &&
                              task.status == CacheTaskStatus.completed)
                          ? () => _promoteToDownload(task)
                          : null,
                      onPlay: task.status == CacheTaskStatus.completed
                          ? () => _playCompletedTask(task)
                          : null,
                    );
                  },
                ),
        );
      },
    );
  }
}

class _TaskFilterPill extends StatelessWidget {
  const _TaskFilterPill({
    super.key,
    required this.label,
    required this.selected,
    required this.accent,
    required this.tokens,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color accent;
  final AppThemeTokens tokens;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? accent.withValues(alpha: 0.18)
              : tokens.secondaryFill.withValues(alpha: 0.72),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? accent : tokens.mutedText,
          ),
        ),
      ),
    );
  }
}

class _CacheTaskCard extends StatelessWidget {
  const _CacheTaskCard({
    super.key,
    required this.task,
    this.onPause,
    this.onResume,
    this.onCancel,
    this.onPromoteToDownload,
    this.onPlay,
  });

  final NetworkCacheTaskInfo task;
  final VoidCallback? onPause;
  final VoidCallback? onResume;
  final VoidCallback? onCancel;
  final VoidCallback? onPromoteToDownload;
  final VoidCallback? onPlay;

  String _formatBytes(int bytes) {
    if (bytes >= 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final pct = task.progress;
    final statusLabel = switch (task.status) {
      CacheTaskStatus.queued => '排队等待中…',
      CacheTaskStatus.downloading => pct != null
          ? '${_formatBytes(task.receivedBytes)} / ${_formatBytes(task.totalBytes)} · ${(pct * 100).toStringAsFixed(0)}%'
          : '已下载 ${_formatBytes(task.receivedBytes)}…',
      CacheTaskStatus.paused => pct != null
          ? '已暂停 · ${_formatBytes(task.receivedBytes)} / ${_formatBytes(task.totalBytes)} · ${(pct * 100).toStringAsFixed(0)}%'
          : '已暂停 · 已下载 ${_formatBytes(task.receivedBytes)}',
      CacheTaskStatus.completed =>
        '已完成 · ${_formatBytes(task.receivedBytes)}',
      CacheTaskStatus.cancelled => '已取消',
      CacheTaskStatus.failed => '失败：${task.errorMessage ?? "未知错误"}',
    };

    return Material(
      color: tokens.cardBackground,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPlay,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  switch (task.status) {
                    CacheTaskStatus.queued => Icons.hourglass_top_rounded,
                    CacheTaskStatus.downloading => Icons.downloading_rounded,
                    CacheTaskStatus.paused => Icons.pause_circle_outline_rounded,
                    CacheTaskStatus.completed => Icons.check_circle_rounded,
                    CacheTaskStatus.cancelled => Icons.cancel_outlined,
                    CacheTaskStatus.failed => Icons.error_outline_rounded,
                  },
                  size: 19,
                  color: switch (task.status) {
                    CacheTaskStatus.queued => tokens.mutedText,
                    CacheTaskStatus.downloading => accent,
                    CacheTaskStatus.paused => Colors.amber,
                    CacheTaskStatus.completed => Colors.green,
                    CacheTaskStatus.cancelled => tokens.mutedText,
                    CacheTaskStatus.failed =>
                      Theme.of(context).colorScheme.error,
                  },
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    task.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: task.triggerSource == CacheTriggerSource.manual
                        ? accent.withValues(alpha: 0.16)
                        : tokens.secondaryFill,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    task.triggerSource.label,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: task.triggerSource == CacheTriggerSource.manual
                          ? accent
                          : tokens.mutedText,
                    ),
                  ),
                ),
                if (onPause != null)
                  IconButton(
                    tooltip: '暂停下载',
                    visualDensity: VisualDensity.compact,
                    onPressed: onPause,
                    icon: const Icon(Icons.pause_rounded, size: 19),
                  ),
                if (onResume != null)
                  IconButton(
                    tooltip: '继续下载',
                    visualDensity: VisualDensity.compact,
                    onPressed: onResume,
                    icon: const Icon(Icons.play_arrow_rounded, size: 20),
                  ),
                if (onCancel != null)
                  IconButton(
                    tooltip: task.isActive ? '取消下载' : '删除任务',
                    visualDensity: VisualDensity.compact,
                    onPressed: onCancel,
                    icon: const Icon(Icons.close_rounded, size: 18),
                  ),
                if (onPromoteToDownload != null)
                  IconButton(
                    key: Key('cache_task_promote_${task.itemId}'),
                    tooltip: '转为永久下载',
                    visualDensity: VisualDensity.compact,
                    onPressed: onPromoteToDownload,
                    icon: const Icon(Icons.save_alt_rounded, size: 19),
                  ),
                if (onPlay != null)
                  IconButton(
                    tooltip: task.isLocalDownload ? '播放下载视频' : '播放缓存视频',
                    visualDensity: VisualDensity.compact,
                    onPressed: onPlay,
                    icon: const Icon(Icons.play_circle_outline_rounded, size: 22),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (task.isActive || task.status == CacheTaskStatus.paused) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: pct,
                  minHeight: 5,
                  backgroundColor: tokens.secondaryFill,
                ),
              ),
              const SizedBox(height: 6),
            ],
            Text(
              statusLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, color: tokens.mutedText),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
