import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/cache/network_cache_policy.dart';
import '../../core/models/media_item.dart';
import '../../core/providers/app_providers.dart';
import '../../core/sources/media_source.dart';
import '../../core/theme/app_themes.dart';
import '../feed/feed_controller.dart';

enum _CacheTaskFilter { all, active, completed }

/// Dedicated page displaying active and finished network video cache tasks
/// with `全部 / 进行中 / 已完成` filters, live progress, and cancel/clear actions.
class CacheTasksPage extends ConsumerStatefulWidget {
  const CacheTasksPage({super.key});

  @override
  ConsumerState<CacheTasksPage> createState() => _CacheTasksPageState();
}

class _CacheTasksPageState extends ConsumerState<CacheTasksPage> {
  _CacheTaskFilter _filter = _CacheTaskFilter.all;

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
      builder: (ctx, tasks, _) {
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
                  onPressed: cache.clearFinishedTasks,
                  child: const Text('清除已完成'),
                ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(48),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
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
                      onTap: () =>
                          setState(() => _filter = _CacheTaskFilter.completed),
                    ),
                  ],
                ),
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
                          Icons.cloud_done_outlined,
                          size: 48,
                          color: tokens.mutedText,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          switch (_filter) {
                            _CacheTaskFilter.all =>
                              '暂无缓存任务\n播放网络视频或长按/多选「缓存到本地」后将在此显示实时进度',
                            _CacheTaskFilter.active => '当前没有正在进行中的缓存任务',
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
    this.onPlay,
  });

  final NetworkCacheTaskInfo task;
  final VoidCallback? onPause;
  final VoidCallback? onResume;
  final VoidCallback? onCancel;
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
                if (onPlay != null)
                  IconButton(
                    tooltip: '播放缓存视频',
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
