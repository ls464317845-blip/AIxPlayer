import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/cache/network_cache_policy.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/models/media_item.dart';
import '../../core/providers/app_providers.dart';
import '../../core/sources/media_source.dart';
import '../../core/theme/app_themes.dart';
import '../../core/ui/ios_download_destination_dialog.dart';
import '../../core/ui/quick_snackbar.dart';
import '../../core/upload/nas_upload_task.dart';
import '../feed/standalone_player_page.dart';

enum _CacheTaskFilter { all, active, completed }

/// Dedicated page splitting permanent local downloads (`Movies/AIxPlayer`),
/// local-to-NAS uploads, and temporary network video caches, with per-tab
/// `全部 / 进行中 / 已完成` filters.
class CacheTasksPage extends ConsumerStatefulWidget {
  const CacheTasksPage({super.key, this.initialTabIndex});

  /// Optional initial tab: `0` Downloads, `1` Uploads, `2` Caches.
  final int? initialTabIndex;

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
    final uploadTasks = ref.read(nasUploadManagerProvider).tasksNotifier.value;
    final hasActiveDownloads = tasks.any((t) => t.isLocalDownload && t.isActive);
    final hasActiveUploads = uploadTasks.any((t) => t.isActive);
    final hasActiveCaches = tasks.any((t) => !t.isLocalDownload && t.isActive);
    final hasDownloads = tasks.any((t) => t.isLocalDownload);
    final hasUploads = uploadTasks.isNotEmpty;
    final hasCaches = tasks.any((t) => !t.isLocalDownload);

    final int computedInitial;
    if (widget.initialTabIndex != null) {
      computedInitial = widget.initialTabIndex!.clamp(0, 2);
    } else if (!hasActiveDownloads && hasActiveUploads) {
      computedInitial = 1;
    } else if (!hasActiveDownloads && hasActiveCaches) {
      computedInitial = 2;
    } else if (!hasDownloads && hasUploads) {
      computedInitial = 1;
    } else if (!hasDownloads && hasCaches) {
      computedInitial = 2;
    } else {
      computedInitial = 0;
    }
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: computedInitial,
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
    final destination = await resolveIosDestination(context, ref);
    if (destination == null || !mounted) return;
    final cache = ref.read(networkVideoCacheProvider);
    final messenger = ScaffoldMessenger.of(context);
    final res = await cache.promoteCacheToDownload(
      task.itemId,
      title: task.title,
      saveToPhotos: destination == IosDownloadSaveLocation.photos,
      savePrivately: destination == IosDownloadSaveLocation.privateMedia,
    );
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    showQuickFeedbackSnackBar(
      messenger,
      message: res != null
          ? l10n.s.libCachePromoteSuccess(formatDownloadDestinationLabel(res.uri))
          : l10n.s.libCachePromoteFailed,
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
      MediaItem? tracked;
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        final library = await ref.read(mediaStatsRepositoryProvider).queryLibrary(
          sourceType: MediaSourceType.local,
        );
        tracked = library.where((e) => e.uri == task.localUri).firstOrNull;
      }
      item = tracked ?? MediaItem(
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
    await StandaloneVideoPlayerPage.open(
      context,
      items: [item],
      initialIndex: 0,
      title: task.title,
    );
  }

  Future<void> _playCompletedUploadTask(NasUploadTaskInfo task) async {
    if (task.remoteUri == null || task.remoteUri!.isEmpty) return;
    final rel = task.remoteRelativePath ?? task.fileName;
    final item = MediaItem(
      id: computeMediaId(task.targetSourceId, rel),
      sourceId: task.targetSourceId,
      sourceType: task.targetSourceType,
      relativePath: rel,
      title: task.finalFileName ?? task.fileName,
      uri: task.remoteUri!,
      sizeBytes: task.totalBytes,
      updatedAt: task.completedAt ?? DateTime.now(),
    );
    if (!mounted) return;
    await StandaloneVideoPlayerPage.open(
      context,
      items: [item],
      initialIndex: 0,
      title: item.title,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cache = ref.read(networkVideoCacheProvider);
    final uploadManager = ref.read(nasUploadManagerProvider);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;

    return ValueListenableBuilder<List<NetworkCacheTaskInfo>>(
      valueListenable: cache.tasksNotifier,
      builder: (ctx, allTasks, _) {
        return ValueListenableBuilder<List<NasUploadTaskInfo>>(
          valueListenable: uploadManager.tasksNotifier,
          builder: (ctx2, uploadTasks, _) {
            final tabIndex = _tabController.index;
            final isDownloadTab = tabIndex == 0;
            final isUploadTab = tabIndex == 1;
            final downloadTasks = allTasks
                .where((t) => t.isLocalDownload)
                .toList(growable: false);
            final cacheTasks = allTasks
                .where((t) => !t.isLocalDownload)
                .toList(growable: false);
            final downloadActiveCount =
                downloadTasks.where((t) => t.isActive).length;
            final uploadActiveCount =
                uploadTasks.where((t) => t.isActive).length;
            final cacheActiveCount = cacheTasks.where((t) => t.isActive).length;

            final totalCount = isUploadTab
                ? uploadTasks.length
                : (isDownloadTab ? downloadTasks.length : cacheTasks.length);
            final activeCount = isUploadTab
                ? uploadActiveCount
                : (isDownloadTab ? downloadActiveCount : cacheActiveCount);
            final completedCount = isUploadTab
                ? uploadTasks
                    .where(
                      (t) =>
                          t.status == NasUploadStatus.completed ||
                          t.status == NasUploadStatus.skipped,
                    )
                    .length
                : (isDownloadTab ? downloadTasks : cacheTasks)
                    .where((t) => t.status == CacheTaskStatus.completed)
                    .length;
            final hasFinished = isUploadTab
                ? uploadTasks.any((t) => t.isTerminal)
                : (isDownloadTab ? downloadTasks : cacheTasks).any(
                    (t) => !t.isActive && t.status != CacheTaskStatus.paused,
                  );

            final filteredCacheTasks = isUploadTab
                ? const <NetworkCacheTaskInfo>[]
                : switch (_filter) {
                    _CacheTaskFilter.all =>
                      isDownloadTab ? downloadTasks : cacheTasks,
                    _CacheTaskFilter.active =>
                      (isDownloadTab ? downloadTasks : cacheTasks)
                          .where((t) => t.isActive)
                          .toList(growable: false),
                    _CacheTaskFilter.completed =>
                      (isDownloadTab ? downloadTasks : cacheTasks)
                          .where((t) => t.status == CacheTaskStatus.completed)
                          .toList(growable: false),
                  };

            final filteredUploads = !isUploadTab
                ? const <NasUploadTaskInfo>[]
                : switch (_filter) {
                    _CacheTaskFilter.all => uploadTasks,
                    _CacheTaskFilter.active =>
                      uploadTasks.where((t) => t.isActive).toList(growable: false),
                    _CacheTaskFilter.completed => uploadTasks
                        .where(
                          (t) =>
                              t.status == NasUploadStatus.completed ||
                              t.status == NasUploadStatus.skipped,
                        )
                        .toList(growable: false),
                  };

            return Scaffold(
              appBar: AppBar(
                title: Text(l10n.s.libCacheTasksTitle),
                actions: [
                  if (hasFinished)
                    TextButton(
                      onPressed: () {
                        if (isUploadTab) {
                          uploadManager.clearFinishedTasks();
                        } else {
                          cache.clearFinishedTasks(
                            isLocalDownload: isDownloadTab,
                          );
                        }
                      },
                      child: Text(l10n.s.libCacheClearFinished),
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
                          Tab(
                            text: downloadActiveCount > 0
                                ? l10n.s.libCacheTabDownloadsActive(
                                    '${downloadTasks.length}',
                                    '$downloadActiveCount',
                                  )
                                : l10n.s.libCacheTabDownloads(
                                    '${downloadTasks.length}',
                                  ),
                          ),
                          Tab(
                            text: uploadActiveCount > 0
                                ? l10n.s.libCacheTabUploadsActive(
                                    '${uploadTasks.length}',
                                    '$uploadActiveCount',
                                  )
                                : l10n.s.libCacheTabUploads(
                                    '${uploadTasks.length}',
                                  ),
                          ),
                          Tab(
                            text: cacheActiveCount > 0
                                ? l10n.s.libCacheTabCachesActive(
                                    '${cacheTasks.length}',
                                    '$cacheActiveCount',
                                  )
                                : l10n.s.libCacheTabCaches(
                                    '${cacheTasks.length}',
                                  ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                        child: Row(
                          children: [
                            _TaskFilterPill(
                              key: const Key('cache_tasks_filter_all'),
                              label: l10n.s.libCountAll('$totalCount'),
                              selected: _filter == _CacheTaskFilter.all,
                              accent: accent,
                              tokens: tokens,
                              onTap: () => setState(
                                () => _filter = _CacheTaskFilter.all,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _TaskFilterPill(
                              key: const Key('cache_tasks_filter_active'),
                              label: l10n.s.libCacheFilterActive('$activeCount'),
                              selected: _filter == _CacheTaskFilter.active,
                              accent: accent,
                              tokens: tokens,
                              onTap: () => setState(
                                () => _filter = _CacheTaskFilter.active,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _TaskFilterPill(
                              key: const Key('cache_tasks_filter_completed'),
                              label: l10n.s.libCacheFilterCompleted(
                                '$completedCount',
                              ),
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
              body: isUploadTab
                  ? (filteredUploads.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 28),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.cloud_upload_outlined,
                                  size: 48,
                                  color: tokens.mutedText,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  l10n.isChinese
                                      ? '暂无上传任务\n可在本地资源库多选、文件夹菜单或播放页选择「上传到 NAS」'
                                      : 'No upload tasks yet.\nUpload local videos from Library or the player menu.',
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
                          itemCount: filteredUploads.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (_, index) {
                            final task = filteredUploads[index];
                            return _UploadTaskCard(
                              key: ValueKey('upload_task_${task.taskId}'),
                              task: task,
                              onCancel: task.isActive
                                  ? () => uploadManager.cancelTask(task.taskId)
                                  : null,
                              onRetry: (task.status == NasUploadStatus.failed ||
                                      task.status == NasUploadStatus.cancelled)
                                  ? () => uploadManager.retryTask(task.taskId)
                                  : null,
                              onPlay: (task.status == NasUploadStatus.completed ||
                                          task.status ==
                                              NasUploadStatus.skipped) &&
                                      task.remoteUri != null
                                  ? () => _playCompletedUploadTask(task)
                                  : null,
                            );
                          },
                        ))
                  : (filteredCacheTasks.isEmpty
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
                                            l10n.s.libCacheEmptyDownloadsAll,
                                          _CacheTaskFilter.active =>
                                            l10n.s.libCacheEmptyDownloadsActive,
                                          _CacheTaskFilter.completed =>
                                            l10n.s.libCacheEmptyDownloadsCompleted,
                                        }
                                      : switch (_filter) {
                                          _CacheTaskFilter.all =>
                                            l10n.s.libCacheEmptyCachesAll,
                                          _CacheTaskFilter.active =>
                                            l10n.s.libCacheEmptyCachesActive,
                                          _CacheTaskFilter.completed =>
                                            l10n.s.libCacheEmptyCachesCompleted,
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
                          itemCount: filteredCacheTasks.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (_, index) {
                            final task = filteredCacheTasks[index];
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
                        )),
            );
          },
        );
      },
    );
  }
}

class _UploadTaskCard extends StatelessWidget {
  const _UploadTaskCard({
    super.key,
    required this.task,
    this.onCancel,
    this.onRetry,
    this.onPlay,
  });

  final NasUploadTaskInfo task;
  final VoidCallback? onCancel;
  final VoidCallback? onRetry;
  final VoidCallback? onPlay;

  String _formatBytes(int bytes) {
    if (bytes <= 0) return '0 B';
    const kb = 1024.0;
    const mb = kb * 1024;
    const gb = mb * 1024;
    if (bytes >= gb) return '${(bytes / gb).toStringAsFixed(2)} GB';
    if (bytes >= mb) return '${(bytes / mb).toStringAsFixed(1)} MB';
    if (bytes >= kb) return '${(bytes / kb).toStringAsFixed(0)} KB';
    return '$bytes B';
  }

  String _formatSpeed(double bps) {
    if (bps <= 0) return '';
    const kb = 1024.0;
    const mb = kb * 1024;
    if (bps >= mb) return '${(bps / mb).toStringAsFixed(1)} MB/s';
    if (bps >= kb) return '${(bps / kb).toStringAsFixed(0)} KB/s';
    return '${bps.toStringAsFixed(0)} B/s';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final scheme = Theme.of(context).colorScheme;

    final (statusLabel, statusColor) = switch (task.status) {
      NasUploadStatus.queued => (
          l10n.isChinese ? '排队中' : 'Queued',
          tokens.mutedText,
        ),
      NasUploadStatus.uploading => (
          l10n.isChinese ? '上传中' : 'Uploading',
          scheme.primary,
        ),
      NasUploadStatus.completed => (
          task.localCleanedUp
              ? (l10n.isChinese ? '已完成 · 已清理本地' : 'Done · Local cleaned')
              : (l10n.isChinese ? '已完成' : 'Completed'),
          Colors.green,
        ),
      NasUploadStatus.skipped => (
          l10n.isChinese ? '已跳过（同名已存在）' : 'Skipped (exists)',
          Colors.orange,
        ),
      NasUploadStatus.failed => (
          l10n.isChinese ? '上传失败' : 'Failed',
          scheme.error,
        ),
      NasUploadStatus.cancelled => (
          l10n.isChinese ? '已取消' : 'Cancelled',
          tokens.mutedText,
        ),
    };

    final speedText = task.status == NasUploadStatus.uploading
        ? _formatSpeed(task.bytesPerSecond)
        : '';
    final pct = task.progress != null
        ? '${(task.progress! * 100).round()}%'
        : '';

    return InkWell(
      onTap: onPlay,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: tokens.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: tokens.hairlineSeparator),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  task.status == NasUploadStatus.completed
                      ? Icons.cloud_done_rounded
                      : Icons.cloud_upload_outlined,
                  size: 20,
                  color: statusColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    task.finalFileName ?? task.fileName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    statusLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              task.displayTargetPath,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
            ),
            if (task.isActive) ...[
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: task.progress,
                  minHeight: 5,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '${_formatBytes(task.sentBytes)} / ${_formatBytes(task.totalBytes)}',
                    style: TextStyle(fontSize: 11, color: tokens.mutedText),
                  ),
                  if (speedText.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Text(
                      speedText,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: scheme.primary,
                      ),
                    ),
                  ],
                  const Spacer(),
                  if (pct.isNotEmpty)
                    Text(
                      pct,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: scheme.primary,
                      ),
                    ),
                ],
              ),
            ],
            if (task.errorMessage != null && task.errorMessage!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                task.errorMessage!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 11.5, color: scheme.error),
              ),
            ],
            if (onCancel != null || onRetry != null || onPlay != null) ...[
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (onPlay != null)
                    TextButton.icon(
                      onPressed: onPlay,
                      icon: const Icon(Icons.play_arrow_rounded, size: 17),
                      label: Text(l10n.isChinese ? '播放' : 'Play'),
                    ),
                  if (onRetry != null)
                    TextButton.icon(
                      onPressed: onRetry,
                      icon: const Icon(Icons.refresh_rounded, size: 17),
                      label: Text(l10n.isChinese ? '重试' : 'Retry'),
                    ),
                  if (onCancel != null)
                    TextButton.icon(
                      onPressed: onCancel,
                      icon: const Icon(Icons.close_rounded, size: 17),
                      label: Text(l10n.isChinese ? '取消' : 'Cancel'),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final pct = task.progress;
    final speedText = (task.status == CacheTaskStatus.downloading &&
            task.speedBytesPerSec > 0)
        ? formatDownloadSpeed(task.speedBytesPerSec)
        : '';
    final statusLabel = switch (task.status) {
      CacheTaskStatus.queued => l10n.s.libCacheStatusQueued,
      CacheTaskStatus.downloading => pct != null
          ? '${formatDownloadBytes(task.receivedBytes)} / ${formatDownloadBytes(task.totalBytes)} · ${(pct * 100).toStringAsFixed(0)}%'
          : l10n.s.libCacheStatusDownloadingUnknown(
              formatDownloadBytes(task.receivedBytes),
            ),
      CacheTaskStatus.paused => pct != null
          ? l10n.s.libCacheStatusPaused(
              formatDownloadBytes(task.receivedBytes),
              formatDownloadBytes(task.totalBytes),
              (pct * 100).toStringAsFixed(0),
            )
          : l10n.s.libCacheStatusPausedUnknown(
              formatDownloadBytes(task.receivedBytes),
            ),
      CacheTaskStatus.completed => l10n.s.libCacheStatusCompleted(
          formatDownloadBytes(task.receivedBytes),
        ),
      CacheTaskStatus.cancelled => l10n.s.libCacheStatusCancelled,
      CacheTaskStatus.failed => l10n.s.libCacheStatusFailed(
          task.errorMessage ?? l10n.s.libCacheUnknownError,
        ),
    };
    final barColor = task.status == CacheTaskStatus.paused
        ? Colors.amber
        : const Color(0xFF22C55E);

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
                      CacheTaskStatus.paused =>
                        Icons.pause_circle_outline_rounded,
                      CacheTaskStatus.completed => Icons.check_circle_rounded,
                      CacheTaskStatus.cancelled => Icons.cancel_outlined,
                      CacheTaskStatus.failed => Icons.error_outline_rounded,
                    },
                    size: 19,
                    color: switch (task.status) {
                      CacheTaskStatus.queued => tokens.mutedText,
                      CacheTaskStatus.downloading => barColor,
                      CacheTaskStatus.paused => Colors.amber,
                      CacheTaskStatus.completed => const Color(0xFF22C55E),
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
                      task.triggerSource.localizedLabel(l10n),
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
                      tooltip: l10n.s.libCacheTooltipPause,
                      visualDensity: VisualDensity.compact,
                      onPressed: onPause,
                      icon: const Icon(Icons.pause_rounded, size: 19),
                    ),
                  if (onResume != null)
                    IconButton(
                      tooltip: l10n.s.libCacheTooltipResume,
                      visualDensity: VisualDensity.compact,
                      onPressed: onResume,
                      icon: const Icon(Icons.play_arrow_rounded, size: 20),
                    ),
                  if (onCancel != null)
                    IconButton(
                      tooltip: task.isActive
                          ? l10n.s.libCacheTooltipCancel
                          : l10n.s.libCacheTooltipDeleteTask,
                      visualDensity: VisualDensity.compact,
                      onPressed: onCancel,
                      icon: const Icon(Icons.close_rounded, size: 18),
                    ),
                  if (onPromoteToDownload != null)
                    IconButton(
                      key: Key('cache_task_promote_${task.itemId}'),
                      tooltip: l10n.s.libCacheTooltipPromote,
                      visualDensity: VisualDensity.compact,
                      onPressed: onPromoteToDownload,
                      icon: const Icon(Icons.save_alt_rounded, size: 19),
                    ),
                  if (onPlay != null)
                    IconButton(
                      tooltip: task.isLocalDownload
                          ? l10n.s.libCacheTooltipPlayDownload
                          : l10n.s.libCacheTooltipPlayCache,
                      visualDensity: VisualDensity.compact,
                      onPressed: onPlay,
                      icon: const Icon(
                        Icons.play_circle_outline_rounded,
                        size: 22,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (task.isActive || task.status == CacheTaskStatus.paused) ...[
                SegmentedDownloadProgressBar(
                  key: Key('segmented_progress_${task.itemId}'),
                  segments: task.segmentProgress,
                  fallbackProgress: pct,
                  activeColor: barColor,
                  trackColor: tokens.secondaryFill,
                  height: 7,
                ),
                const SizedBox(height: 6),
              ],
              Row(
                children: [
                  Expanded(
                    child: Text(
                      statusLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: tokens.mutedText),
                    ),
                  ),
                  if (speedText.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Text(
                      speedText,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: barColor,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Formats a byte count into human-readable `KB` / `MB` / `GB`.
String formatDownloadBytes(int bytes) {
  if (bytes >= 1024 * 1024 * 1024) {
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }
  if (bytes >= 1024 * 1024) {
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
  if (bytes >= 1024) {
    return '${(bytes / 1024).toStringAsFixed(0)} KB';
  }
  return '$bytes B';
}

/// Formats throughput (`bytes/sec`) into `1.44 MB/s` or `620 KB/s`.
String formatDownloadSpeed(double bytesPerSec) {
  if (bytesPerSec <= 0) return '0 KB/s';
  if (bytesPerSec >= 1024 * 1024) {
    return '${(bytesPerSec / (1024 * 1024)).toStringAsFixed(2)} MB/s';
  }
  if (bytesPerSec >= 1024) {
    return '${(bytesPerSec / 1024).toStringAsFixed(0)} KB/s';
  }
  return '${bytesPerSec.toStringAsFixed(0)} B/s';
}

/// Multi-segment visual progress bar showing per-thread / per-bucket
/// completion in parallel (with gray gaps for unfinished ranges).
class SegmentedDownloadProgressBar extends StatelessWidget {
  const SegmentedDownloadProgressBar({
    super.key,
    required this.segments,
    this.fallbackProgress,
    this.activeColor = const Color(0xFF22C55E),
    this.trackColor,
    this.height = 6,
    this.gap = 1.5,
  });

  final List<double> segments;
  final double? fallbackProgress;
  final Color activeColor;
  final Color? trackColor;
  final double height;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final bg = trackColor ??
        Theme.of(context).colorScheme.surfaceContainerHighest;

    if (segments.length <= 1) {
      final value = segments.isNotEmpty
          ? segments.first.clamp(0.0, 1.0)
          : fallbackProgress;
      return ClipRRect(
        borderRadius: BorderRadius.circular(height / 2),
        child: LinearProgressIndicator(
          value: value,
          minHeight: height,
          color: activeColor,
          backgroundColor: bg,
        ),
      );
    }

    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _SegmentedDownloadBarPainter(
          segments: segments,
          activeColor: activeColor,
          trackColor: bg,
          gap: gap,
        ),
      ),
    );
  }
}

class _SegmentedDownloadBarPainter extends CustomPainter {
  const _SegmentedDownloadBarPainter({
    required this.segments,
    required this.activeColor,
    required this.trackColor,
    required this.gap,
  });

  final List<double> segments;
  final Color activeColor;
  final Color trackColor;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final count = segments.length;
    if (count == 0 || size.width <= 0 || size.height <= 0) return;

    final effectiveGap =
        count > 1 ? math.min(gap, (size.width / count) * 0.25) : 0.0;
    final totalGap = effectiveGap * (count - 1);
    final slotWidth = (size.width - totalGap) / count;
    if (slotWidth <= 0) return;

    final radius = Radius.circular(math.min(size.height / 2, 2.5));
    final trackPaint = Paint()..color = trackColor;
    final activePaint = Paint()..color = activeColor;

    for (var i = 0; i < count; i++) {
      final left = i * (slotWidth + effectiveGap);
      final trackRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(left, 0, slotWidth, size.height),
        radius,
      );
      canvas.drawRRect(trackRect, trackPaint);

      final fillRatio = segments[i].clamp(0.0, 1.0);
      if (fillRatio > 0) {
        final fillW = slotWidth * fillRatio;
        final fillRect = RRect.fromRectAndRadius(
          Rect.fromLTWH(left, 0, fillW, size.height),
          radius,
        );
        canvas.drawRRect(fillRect, activePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SegmentedDownloadBarPainter oldDelegate) {
    if (oldDelegate.activeColor != activeColor ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.gap != gap ||
        oldDelegate.segments.length != segments.length) {
      return true;
    }
    for (var i = 0; i < segments.length; i++) {
      if ((oldDelegate.segments[i] - segments[i]).abs() > 0.005) {
        return true;
      }
    }
    return false;
  }
}
