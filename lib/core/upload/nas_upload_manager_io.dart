import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import '../browser/download_foreground_bridge.dart';
import '../models/media_item.dart';
import '../models/source_config.dart';
import '../sources/media_source.dart';
import '../sources/native/local_media_bridge.dart';
import '../storage/media_stats_repository.dart';
import 'nas_upload_task.dart';

/// Signature to resolve an [UploadableMediaSource] for a configured NAS target.
typedef UploadSourceResolver = Future<UploadableMediaSource?> Function(
  SourceConfig targetSource,
);

/// Signature to resolve a local [MediaItem] or raw URI to a readable local file path.
typedef LocalPathResolver = Future<String?> Function(String localUri);

/// Signature invoked after an entire upload batch finishes to clean up all
/// successfully uploaded (non-skipped) local items whose tasks requested cleanup.
typedef BatchLocalCleanupCallback = Future<Set<String>> Function(
  List<MediaItem> uploadedLocalItems,
);

/// Manages the sequential local-to-NAS upload queue, progress/speed reporting,
/// Android foreground service coordination, auto-indexing uploaded videos into
/// [MediaStatsRepository], and optional batch local cleanup.
class NasUploadManager {
  NasUploadManager({
    required this.resolveTargetSource,
    required this.repository,
    this.resolveLocalFilePath,
    this.onRemoteLibraryUpdated,
    this.onCleanupLocalItems,
    this.enableForegroundBridge = true,
  });

  final UploadSourceResolver resolveTargetSource;
  final MediaStatsRepository repository;
  final LocalPathResolver? resolveLocalFilePath;
  final VoidCallback? onRemoteLibraryUpdated;
  final BatchLocalCleanupCallback? onCleanupLocalItems;
  final bool enableForegroundBridge;

  final ValueNotifier<List<NasUploadTaskInfo>> tasksNotifier =
      ValueNotifier<List<NasUploadTaskInfo>>(const <NasUploadTaskInfo>[]);

  final Map<String, NasUploadTaskInfo> _tasksById = {};
  final Map<String, SourceConfig> _sourceConfigByTaskId = {};
  final Queue<String> _pendingQueue = Queue<String>();
  final Set<String> _cancelledIds = <String>{};
  final Map<String, List<String>> _batchTaskIds = {};

  bool _isProcessing = false;
  bool _foregroundActive = false;
  int _lastForegroundSyncMs = 0;
  int _seq = 0;

  List<NasUploadTaskInfo> get tasks => tasksNotifier.value;

  int get activeCount => tasksNotifier.value.where((t) => t.isActive).length;

  /// Enqueues one or more local files to upload to [targetSource] under
  /// [targetRelativeDir]. Returns the created task IDs.
  List<String> enqueueBatch({
    required SourceConfig targetSource,
    required String targetRelativeDir,
    required List<NasUploadInputItem> items,
    UploadConflictPolicy conflictPolicy = UploadConflictPolicy.autoRename,
    bool deleteLocalAfterUpload = false,
  }) {
    if (items.isEmpty) return const <String>[];
    final batchId = 'upload_batch_${DateTime.now().millisecondsSinceEpoch}_${++_seq}';
    final baseDir = normalizeRemoteRelativeDir(targetRelativeDir);
    final createdIds = <String>[];

    for (final item in items) {
      final taskId = 'upload_${DateTime.now().millisecondsSinceEpoch}_${++_seq}';
      final sub = normalizeRemoteRelativeDir(item.subRelativeDir);
      final combinedDir = baseDir.isEmpty
          ? sub
          : (sub.isEmpty ? baseDir : '$baseDir/$sub');
      final task = NasUploadTaskInfo(
        taskId: taskId,
        batchId: batchId,
        localUri: item.localUri,
        fileName: item.fileName,
        targetSourceId: targetSource.id,
        targetSourceName: targetSource.name,
        targetSourceType: targetSource.type,
        targetRelativeDir: combinedDir,
        conflictPolicy: conflictPolicy,
        deleteLocalAfterUpload: deleteLocalAfterUpload,
        status: NasUploadStatus.queued,
        localMediaItem: item.localMediaItem,
        totalBytes: item.sizeBytes,
        createdAt: DateTime.now(),
      );
      _tasksById[taskId] = task;
      _sourceConfigByTaskId[taskId] = targetSource;
      _pendingQueue.addLast(taskId);
      createdIds.add(taskId);
    }

    _batchTaskIds[batchId] = List<String>.of(createdIds);
    if (enableForegroundBridge) {
      unawaited(DownloadForegroundBridge.ensureNotificationPermission());
    }
    _emitTasks();
    unawaited(_pumpQueue());
    return createdIds;
  }

  /// Cancels a queued or currently uploading task.
  void cancelTask(String taskId) {
    final task = _tasksById[taskId];
    if (task == null || task.isTerminal) return;
    _cancelledIds.add(taskId);
    if (task.status == NasUploadStatus.queued) {
      _pendingQueue.remove(taskId);
      _tasksById[taskId] = task.copyWith(
        status: NasUploadStatus.cancelled,
        bytesPerSecond: 0,
        completedAt: DateTime.now(),
      );
      _emitTasks();
      unawaited(_maybeFinalizeBatch(task.batchId));
    }
  }

  /// Retries a failed or cancelled task.
  void retryTask(String taskId) {
    final task = _tasksById[taskId];
    if (task == null ||
        (task.status != NasUploadStatus.failed &&
            task.status != NasUploadStatus.cancelled)) {
      return;
    }
    _cancelledIds.remove(taskId);
    _tasksById[taskId] = task.copyWith(
      status: NasUploadStatus.queued,
      sentBytes: 0,
      bytesPerSecond: 0,
      clearError: true,
    );
    _pendingQueue.addLast(taskId);
    if (enableForegroundBridge) {
      unawaited(DownloadForegroundBridge.ensureNotificationPermission());
    }
    _emitTasks();
    unawaited(_pumpQueue());
  }

  /// Removes all terminal (completed / skipped / failed / cancelled) tasks.
  void clearFinishedTasks() {
    final toRemove = _tasksById.values
        .where((t) => t.isTerminal)
        .map((t) => t.taskId)
        .toList(growable: false);
    for (final id in toRemove) {
      _tasksById.remove(id);
      _sourceConfigByTaskId.remove(id);
      _cancelledIds.remove(id);
    }
    _emitTasks();
  }

  Future<void> _pumpQueue() async {
    if (_isProcessing) return;
    _isProcessing = true;
    try {
      while (_pendingQueue.isNotEmpty) {
        final taskId = _pendingQueue.removeFirst();
        final task = _tasksById[taskId];
        if (task == null || task.status != NasUploadStatus.queued) continue;
        if (_cancelledIds.contains(taskId)) {
          _tasksById[taskId] = task.copyWith(
            status: NasUploadStatus.cancelled,
            bytesPerSecond: 0,
            completedAt: DateTime.now(),
          );
          _emitTasks();
          await _maybeFinalizeBatch(task.batchId);
          continue;
        }
        await _executeTask(taskId);
      }
    } finally {
      _isProcessing = false;
      _syncForegroundService(force: true);
    }
  }

  Future<String?> _defaultResolveLocalPath(String uri) async {
    if (uri.startsWith('phasset://')) {
      return LocalMediaBridge.resolvePhotoAssetPath(uri);
    }
    if (uri.startsWith('file://')) {
      try {
        return Uri.parse(uri).toFilePath();
      } catch (_) {
        return uri;
      }
    }
    return uri;
  }

  Future<void> _executeTask(String taskId) async {
    final initial = _tasksById[taskId];
    final targetConfig = _sourceConfigByTaskId[taskId];
    if (initial == null || targetConfig == null) return;

    _tasksById[taskId] = initial.copyWith(
      status: NasUploadStatus.uploading,
      sentBytes: 0,
      bytesPerSecond: 0,
      clearError: true,
    );
    _emitTasks();

    try {
      final resolvedPath = await (resolveLocalFilePath != null
          ? resolveLocalFilePath!(initial.localUri)
          : _defaultResolveLocalPath(initial.localUri));
      if (resolvedPath == null || resolvedPath.isEmpty) {
        throw StateError('无法读取本地视频文件：${initial.fileName}');
      }
      final file = File(resolvedPath);
      if (!await file.exists()) {
        throw FileSystemException('本地文件不存在或已被移除', resolvedPath);
      }
      final fileSize = await file.length();
      _tasksById[taskId] = _tasksById[taskId]!.copyWith(totalBytes: fileSize);
      _emitTasks();

      final targetSource = await resolveTargetSource(targetConfig);
      if (targetSource == null) {
        throw StateError('目标 NAS 数据源不支持上传：${targetConfig.name}');
      }

      var lastEmitMs = 0;
      var lastSampleMs = DateTime.now().millisecondsSinceEpoch;
      var lastSampleBytes = 0;
      var smoothedSpeed = 0.0;

      final result = await targetSource.uploadFile(
        localFilePath: resolvedPath,
        targetRelativeDir: initial.targetRelativeDir,
        fileName: initial.fileName,
        conflictPolicy: initial.conflictPolicy,
        isCancelled: () => _cancelledIds.contains(taskId),
        onProgress: (sent, total) {
          final nowMs = DateTime.now().millisecondsSinceEpoch;
          final elapsedMs = nowMs - lastSampleMs;
          if (elapsedMs >= 300) {
            final deltaBytes = sent - lastSampleBytes;
            final instantSpeed = deltaBytes * 1000.0 / elapsedMs;
            smoothedSpeed = smoothedSpeed <= 0
                ? instantSpeed
                : (smoothedSpeed * 0.6 + instantSpeed * 0.4);
            lastSampleMs = nowMs;
            lastSampleBytes = sent;
          }
          if (nowMs - lastEmitMs >= 200 || sent >= total) {
            lastEmitMs = nowMs;
            final current = _tasksById[taskId];
            if (current != null && current.status == NasUploadStatus.uploading) {
              _tasksById[taskId] = current.copyWith(
                sentBytes: sent,
                totalBytes: total > 0 ? total : current.totalBytes,
                bytesPerSecond: smoothedSpeed,
              );
              _emitTasks();
            }
          }
        },
      );

      final now = DateTime.now();
      if (result.wasSkipped) {
        _tasksById[taskId] = _tasksById[taskId]!.copyWith(
          status: NasUploadStatus.skipped,
          sentBytes: result.sizeBytes > 0 ? result.sizeBytes : fileSize,
          totalBytes: result.sizeBytes > 0 ? result.sizeBytes : fileSize,
          bytesPerSecond: 0,
          remoteUri: result.uri,
          remoteRelativePath: result.relativePath,
          finalFileName: result.finalFileName,
          completedAt: now,
        );
      } else {
        await _indexUploadedRemoteItem(
          targetConfig: targetConfig,
          result: result,
          localItem: initial.localMediaItem,
        );
        _tasksById[taskId] = _tasksById[taskId]!.copyWith(
          status: NasUploadStatus.completed,
          sentBytes: result.sizeBytes > 0 ? result.sizeBytes : fileSize,
          totalBytes: result.sizeBytes > 0 ? result.sizeBytes : fileSize,
          bytesPerSecond: 0,
          remoteUri: result.uri,
          remoteRelativePath: result.relativePath,
          finalFileName: result.finalFileName,
          completedAt: now,
        );
      }
      _emitTasks();
    } on UploadCancelledException {
      final current = _tasksById[taskId];
      if (current != null) {
        _tasksById[taskId] = current.copyWith(
          status: NasUploadStatus.cancelled,
          bytesPerSecond: 0,
          completedAt: DateTime.now(),
        );
        _emitTasks();
      }
    } catch (e) {
      final current = _tasksById[taskId];
      if (current != null) {
        final friendly = _formatUploadError(targetConfig.type, e);
        _tasksById[taskId] = current.copyWith(
          status: NasUploadStatus.failed,
          bytesPerSecond: 0,
          errorMessage: friendly,
          completedAt: DateTime.now(),
        );
        _emitTasks();
      }
    } finally {
      await _maybeFinalizeBatch(initial.batchId);
    }
  }

  Future<void> _indexUploadedRemoteItem({
    required SourceConfig targetConfig,
    required RemoteUploadResult result,
    MediaItem? localItem,
  }) async {
    try {
      final title = p.basenameWithoutExtension(result.finalFileName);
      final now = result.uploadedAt ?? DateTime.now();
      final remoteItem = MediaItem(
        id: computeMediaId(targetConfig.id, result.relativePath),
        sourceId: targetConfig.id,
        sourceType: targetConfig.type,
        relativePath: result.relativePath,
        title: title.isEmpty ? result.finalFileName : title,
        uri: result.uri,
        sizeBytes: result.sizeBytes,
        durationMs: localItem?.durationMs ?? 0,
        isFavorite: localItem?.isFavorite ?? false,
        aiSummary: localItem?.aiSummary ?? '',
        tags: localItem?.tags ?? const <String>[],
        fileModifiedAt: now,
        updatedAt: now,
      );
      await repository.upsertDiscoveredItems([remoteItem]);
      onRemoteLibraryUpdated?.call();
    } catch (e) {
      debugPrint('NasUploadManager auto-index failed: $e');
    }
  }

  Future<void> _maybeFinalizeBatch(String batchId) async {
    final ids = _batchTaskIds[batchId];
    if (ids == null || ids.isEmpty) return;
    final batchTasks = <NasUploadTaskInfo>[];
    for (final id in ids) {
      final t = _tasksById[id];
      if (t == null) continue;
      if (!t.isTerminal) return; // Batch still has queued/uploading tasks.
      batchTasks.add(t);
    }
    _batchTaskIds.remove(batchId);

    final cleanupTargets = <MediaItem>[];
    final taskByLocalId = <String, String>{};
    for (final t in batchTasks) {
      if (t.deleteLocalAfterUpload &&
          t.status == NasUploadStatus.completed &&
          t.localMediaItem != null) {
        cleanupTargets.add(t.localMediaItem!);
        taskByLocalId[t.localMediaItem!.id] = t.taskId;
      }
    }
    if (cleanupTargets.isEmpty || onCleanupLocalItems == null) return;
    try {
      final cleanedLocalIds = await onCleanupLocalItems!(cleanupTargets);
      var changed = false;
      for (final localId in cleanedLocalIds) {
        final taskId = taskByLocalId[localId];
        if (taskId == null) continue;
        final existing = _tasksById[taskId];
        if (existing != null) {
          _tasksById[taskId] = existing.copyWith(localCleanedUp: true);
          changed = true;
        }
      }
      if (changed) _emitTasks();
    } catch (e) {
      debugPrint('NasUploadManager batch local cleanup failed: $e');
    }
  }

  String _formatUploadError(MediaSourceType type, Object error) {
    switch (type) {
      case MediaSourceType.smb:
        return formatSmbErrorMessage(error);
      case MediaSourceType.webdav:
        return formatWebDavErrorMessage(error);
      case MediaSourceType.nfs:
        return formatNfsErrorMessage(error);
      default:
        return error.toString();
    }
  }

  void _emitTasks() {
    final list = _tasksById.values.toList()
      ..sort((a, b) {
        // Active tasks first, then newest first.
        if (a.isActive != b.isActive) return a.isActive ? -1 : 1;
        return b.createdAt.compareTo(a.createdAt);
      });
    tasksNotifier.value = List<NasUploadTaskInfo>.unmodifiable(list);
    _syncForegroundService();
  }

  void _syncForegroundService({bool force = false}) {
    if (!enableForegroundBridge) return;
    final active =
        tasksNotifier.value.where((t) => t.isActive).toList(growable: false);
    if (active.isEmpty) {
      if (_foregroundActive) {
        _foregroundActive = false;
        unawaited(DownloadForegroundBridge.clearTransferChannel('upload'));
      }
      return;
    }
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    if (!force && _foregroundActive && nowMs - _lastForegroundSyncMs < 600) {
      return;
    }
    _lastForegroundSyncMs = nowMs;
    _foregroundActive = true;
    final primary = active.first;
    final pct = primary.totalBytes > 0
        ? ((primary.sentBytes * 100) ~/ primary.totalBytes).clamp(0, 100)
        : -1;
    unawaited(
      DownloadForegroundBridge.updateTransferChannel(
        'upload',
        title: '正在上传：${primary.fileName}',
        progressPercent: pct,
        activeCount: active.length,
      ),
    );
  }

  void dispose() {
    if (_foregroundActive && enableForegroundBridge) {
      _foregroundActive = false;
      unawaited(DownloadForegroundBridge.clearTransferChannel('upload'));
    }
    tasksNotifier.dispose();
  }
}
