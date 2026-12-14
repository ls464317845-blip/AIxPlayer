import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../browser/download_foreground_bridge.dart';
import '../browser/local_video_downloader.dart';
import 'network_cache_policy.dart';

/// Disk cache for streamed network (SMB) videos, isolated with `.nomedia`
/// and evicted by retention age ([maxAge]) and LRU total size ([maxBytes]).
class NetworkVideoCache {
  NetworkVideoCache({this.overrideDirectory});

  final Directory? overrideDirectory;
  Directory? _cacheDir;
  final Set<String> _inFlight = {};
  final Set<String> _cancelledIds = {};
  final Set<String> _pausedIds = {};
  final ListQueue<_QueuedCacheJob> _pendingQueue = ListQueue<_QueuedCacheJob>();
  final Map<String, _QueuedCacheJob> _jobsByItemId = {};
  final Map<String, _PersistedDownloadSpec> _persistedDownloads = {};
  bool _isProcessingQueue = false;
  bool _foregroundServiceActive = false;
  int _lastForegroundSyncMs = 0;
  final Map<String, NetworkCacheTaskInfo> _tasks = {};
  final ValueNotifier<List<NetworkCacheTaskInfo>> tasksNotifier =
      ValueNotifier<List<NetworkCacheTaskInfo>>(const []);

  Future<void> Function(
    ({String uri, String fileName, int sizeBytes, String title}) res,
  )? onLocalDownloadCompleted;

  void _emitTasks() {
    final list = _tasks.values.toList(growable: false)
      ..sort((a, b) {
        if (a.isActive != b.isActive) return a.isActive ? -1 : 1;
        if (a.status != b.status &&
            a.isActive &&
            b.isActive) {
          return a.status == CacheTaskStatus.downloading ? -1 : 1;
        }
        final at = a.createdAt ?? a.updatedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bt = b.createdAt ?? b.updatedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final cmp = bt.compareTo(at);
        return cmp != 0 ? cmp : a.itemId.compareTo(b.itemId);
      });
    tasksNotifier.value = List<NetworkCacheTaskInfo>.unmodifiable(list);
    _syncForegroundService(list);
  }

  void _syncForegroundService(List<NetworkCacheTaskInfo> list) {
    if (overrideDirectory != null) return;
    final active = list.where((t) => t.isActive).toList(growable: false);
    if (active.isEmpty) {
      if (_foregroundServiceActive) {
        _foregroundServiceActive = false;
        unawaited(DownloadForegroundBridge.stop());
      }
      return;
    }
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    if (_foregroundServiceActive && nowMs - _lastForegroundSyncMs < 600) {
      return;
    }
    _foregroundServiceActive = true;
    _lastForegroundSyncMs = nowMs;
    final primary = active.first;
    final pct = primary.progress != null
        ? (primary.progress! * 100).round().clamp(0, 100)
        : -1;
    unawaited(
      DownloadForegroundBridge.startOrUpdate(
        title: primary.title,
        progressPercent: pct,
        activeCount: active.length,
      ),
    );
  }

  void _upsertTask(NetworkCacheTaskInfo info) {
    final prevCreatedAt = _tasks[info.itemId]?.createdAt;
    _tasks[info.itemId] = info.copyWith(
      createdAt: info.createdAt ?? prevCreatedAt ?? DateTime.now(),
    );
    _emitTasks();
  }

  /// Registers or updates an external download task (e.g. direct local
  /// `Movies/SwipeNasPlayer` downloads) so progress appears in [CacheTasksPage].
  void upsertExternalTask(NetworkCacheTaskInfo info) {
    if (!info.isActive) {
      _cancelledIds.remove(info.itemId);
    }
    _upsertTask(info);
  }

  /// Returns whether cancellation was requested for an external download task.
  bool isExternalTaskCancelled(String itemId) => _cancelledIds.contains(itemId);

  /// Returns whether pause was requested for an external download task.
  bool isExternalTaskPaused(String itemId) => _pausedIds.contains(itemId);

  /// Pauses an active or queued download task while preserving partial data.
  void pauseTask(String itemId) {
    final existing = _tasks[itemId];
    if (existing == null || !existing.isActive) return;
    _pausedIds.add(itemId);
    if (!_inFlight.contains(itemId)) {
      _upsertTask(
        existing.copyWith(
          status: CacheTaskStatus.paused,
          updatedAt: DateTime.now(),
        ),
      );
      unawaited(_persistDownloadManifest());
      return;
    }
    final queued = _pendingQueue.where((j) => j.itemId == itemId).firstOrNull;
    if (queued != null) {
      _pendingQueue.remove(queued);
      _inFlight.remove(itemId);
      _pausedIds.remove(itemId);
      _upsertTask(
        existing.copyWith(
          status: CacheTaskStatus.paused,
          updatedAt: DateTime.now(),
        ),
      );
      if (!queued.completer.isCompleted) {
        queued.completer.complete();
      }
    }
  }

  /// Resumes a paused or failed download/cache task from its checkpoint.
  Future<void> resumeTask(String itemId) async {
    _pausedIds.remove(itemId);
    _cancelledIds.remove(itemId);

    final persisted = _persistedDownloads[itemId];
    if (persisted != null) {
      await enqueueLocalDownload(
        url: persisted.url,
        title: persisted.title,
        isHls: persisted.isHls,
        headers: persisted.headers,
        existingTaskId: itemId,
      );
      return;
    }

    final job = _jobsByItemId[itemId];
    if (job != null && !_inFlight.contains(itemId)) {
      _inFlight.add(itemId);
      final existing = _tasks[itemId];
      _upsertTask(
        NetworkCacheTaskInfo(
          itemId: itemId,
          title: job.displayTitle,
          status: CacheTaskStatus.queued,
          triggerSource: job.triggerSource,
          receivedBytes: existing?.receivedBytes ?? 0,
          totalBytes: job.expectedTotalBytes,
          updatedAt: DateTime.now(),
        ),
      );
      final newJob = _QueuedCacheJob(
        itemId: job.itemId,
        displayTitle: job.displayTitle,
        expectedTotalBytes: job.expectedTotalBytes,
        extensionHint: job.extensionHint,
        triggerSource: job.triggerSource,
        openStream: job.openStream,
        maxAge: job.maxAge,
        maxBytes: job.maxBytes,
        completer: Completer<void>(),
      );
      _jobsByItemId[itemId] = newJob;
      _pendingQueue.addLast(newJob);
      unawaited(_pumpQueue());
    }
  }

  Future<File> _manifestFile() async {
    final base = overrideDirectory ?? await getApplicationSupportDirectory();
    final dir = Directory(p.join(base.path, 'downloads'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return File(p.join(dir.path, 'download_manifest.json'));
  }

  Future<void> _persistDownloadManifest() async {
    if (overrideDirectory != null) return;
    try {
      final file = await _manifestFile();
      final payload = <Map<String, dynamic>>[];
      for (final entry in _persistedDownloads.entries) {
        final task = _tasks[entry.key];
        if (task == null || task.status == CacheTaskStatus.cancelled) {
          continue;
        }
        payload.add({
          ...entry.value.toJson(),
          'status': task.status.name,
          'receivedBytes': task.receivedBytes,
          'totalBytes': task.totalBytes,
          'localUri': task.localUri,
          'createdAt': task.createdAt?.toIso8601String(),
          'updatedAt': task.updatedAt?.toIso8601String(),
          'errorMessage': task.errorMessage,
        });
      }
      await file.writeAsString(jsonEncode(payload));
    } catch (_) {}
  }

  /// Restores unfinished or paused browser download tasks from disk after
  /// an app restart so the user can resume them in [CacheTasksPage].
  Future<void> restorePersistedDownloads() async {
    if (overrideDirectory != null) return;
    try {
      final file = await _manifestFile();
      if (!await file.exists()) return;
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! List) return;
      var changed = false;
      for (final raw in decoded.whereType<Map>()) {
        final map = Map<String, dynamic>.from(raw);
        final spec = _PersistedDownloadSpec.fromJson(map);
        if (spec.taskId.isEmpty || spec.url.isEmpty) continue;
        if (_tasks.containsKey(spec.taskId)) continue;
        _persistedDownloads[spec.taskId] = spec;
        final rawStatus = map['status']?.toString() ?? 'paused';
        final restoredStatus = switch (rawStatus) {
          'completed' => CacheTaskStatus.completed,
          'failed' => CacheTaskStatus.failed,
          _ => CacheTaskStatus.paused,
        };
        _tasks[spec.taskId] = NetworkCacheTaskInfo(
          itemId: spec.taskId,
          title: spec.title,
          status: restoredStatus,
          triggerSource: CacheTriggerSource.manual,
          receivedBytes: (map['receivedBytes'] as num?)?.toInt() ?? 0,
          totalBytes: (map['totalBytes'] as num?)?.toInt() ?? 0,
          localUri: map['localUri']?.toString(),
          errorMessage: map['errorMessage']?.toString(),
          isLocalDownload: true,
          createdAt: DateTime.tryParse(map['createdAt']?.toString() ?? ''),
          updatedAt: DateTime.tryParse(map['updatedAt']?.toString() ?? '') ??
              DateTime.now(),
        );
        changed = true;
      }
      if (changed) _emitTasks();
    } catch (_) {}
  }

  /// Enqueues or resumes a persistent browser video download to
  /// `Movies/SwipeNasPlayer`, keeping Android alive via foreground service.
  Future<({String uri, String fileName, int sizeBytes})?> enqueueLocalDownload({
    required String url,
    required String title,
    required bool isHls,
    Map<String, String> headers = const {},
    String? existingTaskId,
  }) async {
    final taskId = existingTaskId ??
        'local_dl_${url.hashCode}_${DateTime.now().millisecondsSinceEpoch}';
    if (overrideDirectory == null) {
      unawaited(DownloadForegroundBridge.ensureNotificationPermission());
    }
    _cancelledIds.remove(taskId);
    _pausedIds.remove(taskId);
    _persistedDownloads[taskId] = _PersistedDownloadSpec(
      taskId: taskId,
      url: url,
      title: title,
      isHls: isHls,
      headers: headers,
    );

    final prev = _tasks[taskId];
    upsertExternalTask(
      NetworkCacheTaskInfo(
        itemId: taskId,
        title: title,
        status: CacheTaskStatus.downloading,
        triggerSource: CacheTriggerSource.manual,
        receivedBytes: prev?.receivedBytes ?? 0,
        totalBytes: prev?.totalBytes ?? 0,
        isLocalDownload: true,
        updatedAt: DateTime.now(),
      ),
    );
    unawaited(_persistDownloadManifest());

    var lastReportMs = 0;
    var lastTotalBytes = prev?.totalBytes ?? 0;

    try {
      final res = await LocalVideoDownloader.downloadToPublicMovies(
        url: url,
        title: title,
        isHls: isHls,
        taskId: taskId,
        headers: headers,
        isCancelled: () => isExternalTaskCancelled(taskId),
        isPaused: () => isExternalTaskPaused(taskId),
        onProgress: (receivedBytes, totalBytes) {
          final nowMs = DateTime.now().millisecondsSinceEpoch;
          if (nowMs - lastReportMs < 300 && totalBytes == lastTotalBytes) {
            return;
          }
          lastReportMs = nowMs;
          lastTotalBytes = totalBytes;
          upsertExternalTask(
            NetworkCacheTaskInfo(
              itemId: taskId,
              title: title,
              status: CacheTaskStatus.downloading,
              triggerSource: CacheTriggerSource.manual,
              receivedBytes: receivedBytes,
              totalBytes: totalBytes,
              isLocalDownload: true,
              updatedAt: DateTime.now(),
            ),
          );
        },
      );
      upsertExternalTask(
        NetworkCacheTaskInfo(
          itemId: taskId,
          title: title,
          status: CacheTaskStatus.completed,
          triggerSource: CacheTriggerSource.manual,
          receivedBytes: res.sizeBytes,
          totalBytes: res.sizeBytes,
          localUri: res.uri,
          isLocalDownload: true,
          updatedAt: DateTime.now(),
        ),
      );
      unawaited(_persistDownloadManifest());
      await onLocalDownloadCompleted?.call((
        uri: res.uri,
        fileName: res.fileName,
        sizeBytes: res.sizeBytes,
        title: title,
      ));
      return res;
    } on DownloadPausedException {
      final cur = _tasks[taskId];
      upsertExternalTask(
        NetworkCacheTaskInfo(
          itemId: taskId,
          title: title,
          status: CacheTaskStatus.paused,
          triggerSource: CacheTriggerSource.manual,
          receivedBytes: cur?.receivedBytes ?? 0,
          totalBytes: cur?.totalBytes ?? 0,
          isLocalDownload: true,
          updatedAt: DateTime.now(),
        ),
      );
      unawaited(_persistDownloadManifest());
      return null;
    } on DownloadCancelledException {
      _persistedDownloads.remove(taskId);
      upsertExternalTask(
        NetworkCacheTaskInfo(
          itemId: taskId,
          title: title,
          status: CacheTaskStatus.cancelled,
          triggerSource: CacheTriggerSource.manual,
          isLocalDownload: true,
          updatedAt: DateTime.now(),
        ),
      );
      unawaited(_persistDownloadManifest());
      return null;
    } catch (e) {
      final cur = _tasks[taskId];
      upsertExternalTask(
        NetworkCacheTaskInfo(
          itemId: taskId,
          title: title,
          status: CacheTaskStatus.failed,
          triggerSource: CacheTriggerSource.manual,
          receivedBytes: cur?.receivedBytes ?? 0,
          totalBytes: cur?.totalBytes ?? 0,
          errorMessage: '$e',
          isLocalDownload: true,
          updatedAt: DateTime.now(),
        ),
      );
      unawaited(_persistDownloadManifest());
      rethrow;
    }
  }

  /// Requests cancellation of an active, paused, failed, or queued task for [itemId].
  void cancelTask(String itemId) {
    final existing = _tasks[itemId];
    if (existing != null && !_inFlight.contains(itemId)) {
      if (existing.isActive) {
        _cancelledIds.add(itemId);
        _upsertTask(
          existing.copyWith(
            status: CacheTaskStatus.cancelled,
            updatedAt: DateTime.now(),
          ),
        );
      } else {
        _tasks.remove(itemId);
        _emitTasks();
      }
      _pausedIds.remove(itemId);
      _persistedDownloads.remove(itemId);
      unawaited(LocalVideoDownloader.cleanupTaskArtifacts(itemId));
      unawaited(_persistDownloadManifest());
      return;
    }
    if (_inFlight.contains(itemId)) {
      _cancelledIds.add(itemId);
      _pausedIds.remove(itemId);
      final queued = _pendingQueue.where((j) => j.itemId == itemId).firstOrNull;
      if (queued != null) {
        _pendingQueue.remove(queued);
        _inFlight.remove(itemId);
        _cancelledIds.remove(itemId);
        _upsertTask(
          NetworkCacheTaskInfo(
            itemId: itemId,
            title: queued.displayTitle,
            status: CacheTaskStatus.cancelled,
            triggerSource: queued.triggerSource,
            totalBytes: queued.expectedTotalBytes,
            updatedAt: DateTime.now(),
          ),
        );
        if (!queued.completer.isCompleted) {
          queued.completer.complete();
        }
      }
    }
  }

  /// Removes finished (completed/failed/cancelled) task entries from the list.
  void clearFinishedTasks() {
    _tasks.removeWhere((id, task) {
      final remove = !task.isActive && task.status != CacheTaskStatus.paused;
      if (remove) {
        _persistedDownloads.remove(id);
        if (task.status != CacheTaskStatus.completed) {
          unawaited(LocalVideoDownloader.cleanupTaskArtifacts(id));
        }
      }
      return remove;
    });
    _emitTasks();
    unawaited(_persistDownloadManifest());
  }

  Future<Directory> _ensureCacheDir() async {
    if (_cacheDir != null) return _cacheDir!;
    final base = overrideDirectory ?? await getApplicationSupportDirectory();
    final dir = overrideDirectory != null
        ? base
        : Directory(p.join(base.path, 'network_video_cache'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    final nomedia = File(p.join(dir.path, '.nomedia'));
    if (!await nomedia.exists()) {
      await nomedia.create();
    }
    _cacheDir = dir;
    return dir;
  }

  String _cacheKey(String itemId) {
    return sha256.convert(utf8.encode(itemId)).toString();
  }

  String _sanitizeExtension(String extensionHint) {
    final ext = extensionHint.trim().toLowerCase();
    if (ext.isEmpty) return '.mp4';
    return ext.startsWith('.') ? ext : '.$ext';
  }

  Future<File?> _findExistingCacheFile(String itemId) async {
    final dir = await _ensureCacheDir();
    final key = _cacheKey(itemId);
    await for (final entity in dir.list(followLinks: false)) {
      if (entity is! File) continue;
      final name = p.basename(entity.path);
      if (name.startsWith('$key.') && !name.endsWith('.tmp')) {
        return entity;
      }
    }
    return null;
  }

  /// Returns the local cached file path for [itemId] if present and not expired.
  Future<String?> getCachedFilePath(
    String itemId, {
    Duration? maxAge,
  }) async {
    final file = await _findExistingCacheFile(itemId);
    if (file == null || !await file.exists()) return null;
    final stat = await file.stat();
    if (stat.size <= 0) {
      await _safeDelete(file);
      return null;
    }
    if (maxAge != null && DateTime.now().difference(stat.modified) > maxAge) {
      await _safeDelete(file);
      return null;
    }
    try {
      await file.setLastModified(DateTime.now());
    } catch (_) {}
    return file.path;
  }

  /// Returns `file://` URI for a cached video if present and valid.
  Future<Uri?> getCachedFileUri(
    String itemId, {
    Duration? maxAge,
  }) async {
    final path = await getCachedFilePath(itemId, maxAge: maxAge);
    return path == null ? null : Uri.file(path);
  }

  /// Enqueues a network video stream for serial (`maxConcurrency = 1`) local
  /// disk caching so background downloads never saturate SMB playback bandwidth.
  Future<void> cacheFromStream({
    required String itemId,
    String title = '',
    int expectedTotalBytes = 0,
    String extensionHint = '.mp4',
    CacheTriggerSource triggerSource = CacheTriggerSource.auto,
    required Future<Stream<List<int>>?> Function() openStream,
    Duration? maxAge,
    int? maxBytes,
  }) async {
    final normalizedExt = extensionHint.trim().toLowerCase();
    if (normalizedExt.contains('m3u8') || normalizedExt.contains('hls')) {
      return;
    }
    if (_inFlight.contains(itemId)) return;
    final existing = await getCachedFilePath(itemId, maxAge: maxAge);
    if (existing != null) return;

    _inFlight.add(itemId);
    _cancelledIds.remove(itemId);
    final displayTitle = title.isEmpty ? itemId : title;
    final now = DateTime.now();
    _upsertTask(
      NetworkCacheTaskInfo(
        itemId: itemId,
        title: displayTitle,
        status: CacheTaskStatus.queued,
        triggerSource: triggerSource,
        totalBytes: expectedTotalBytes,
        createdAt: now,
        updatedAt: now,
      ),
    );

    final job = _QueuedCacheJob(
      itemId: itemId,
      displayTitle: displayTitle,
      expectedTotalBytes: expectedTotalBytes,
      extensionHint: extensionHint,
      triggerSource: triggerSource,
      openStream: openStream,
      maxAge: maxAge,
      maxBytes: maxBytes,
      completer: Completer<void>(),
    );
    _jobsByItemId[itemId] = job;
    if (overrideDirectory == null && triggerSource == CacheTriggerSource.manual) {
      unawaited(DownloadForegroundBridge.ensureNotificationPermission());
    }
    _pendingQueue.addLast(job);
    unawaited(_pumpQueue());
    return job.completer.future;
  }

  Future<void> _pumpQueue() async {
    if (_isProcessingQueue) return;
    _isProcessingQueue = true;
    try {
      while (_pendingQueue.isNotEmpty) {
        final job = _pendingQueue.removeFirst();
        try {
          await _executeCacheJob(job);
        } finally {
          if (!job.completer.isCompleted) {
            job.completer.complete();
          }
        }
      }
    } finally {
      _isProcessingQueue = false;
    }
  }

  Future<void> _executeCacheJob(_QueuedCacheJob job) async {
    final itemId = job.itemId;
    final displayTitle = job.displayTitle;
    final expectedTotalBytes = job.expectedTotalBytes;
    final extensionHint = job.extensionHint;
    final triggerSource = job.triggerSource;
    final openStream = job.openStream;
    final maxAge = job.maxAge;
    final maxBytes = job.maxBytes;

    _upsertTask(
      NetworkCacheTaskInfo(
        itemId: itemId,
        title: displayTitle,
        status: CacheTaskStatus.downloading,
        triggerSource: triggerSource,
        totalBytes: expectedTotalBytes,
        updatedAt: DateTime.now(),
      ),
    );
    File? tmpFile;
    IOSink? sink;
    try {
      final stream = await openStream();
      if (stream == null) {
        _upsertTask(
          NetworkCacheTaskInfo(
            itemId: itemId,
            title: displayTitle,
            status: CacheTaskStatus.failed,
            triggerSource: triggerSource,
            totalBytes: expectedTotalBytes,
            errorMessage: '无法打开网络视频流',
            updatedAt: DateTime.now(),
          ),
        );
        return;
      }

      final dir = await _ensureCacheDir();
      final key = _cacheKey(itemId);
      final ext = _sanitizeExtension(extensionHint);
      final targetPath = p.join(dir.path, '$key$ext');
      final activeTmp = File('$targetPath.tmp');
      tmpFile = activeTmp;

      final activeSink = activeTmp.openWrite();
      sink = activeSink;
      var writtenBytes = 0;
      var lastEmitBytes = 0;
      await for (final chunk in stream) {
        if (_cancelledIds.contains(itemId)) {
          await activeSink.close();
          sink = null;
          await _safeDelete(activeTmp);
          tmpFile = null;
          _upsertTask(
            NetworkCacheTaskInfo(
              itemId: itemId,
              title: displayTitle,
              status: CacheTaskStatus.cancelled,
              triggerSource: triggerSource,
              receivedBytes: writtenBytes,
              totalBytes: expectedTotalBytes,
              updatedAt: DateTime.now(),
            ),
          );
          return;
        }
        if (_pausedIds.contains(itemId)) {
          await activeSink.close();
          sink = null;
          await _safeDelete(activeTmp);
          tmpFile = null;
          _upsertTask(
            NetworkCacheTaskInfo(
              itemId: itemId,
              title: displayTitle,
              status: CacheTaskStatus.paused,
              triggerSource: triggerSource,
              receivedBytes: writtenBytes,
              totalBytes: expectedTotalBytes,
              updatedAt: DateTime.now(),
            ),
          );
          return;
        }
        if (chunk.isEmpty) continue;
        activeSink.add(chunk);
        writtenBytes += chunk.length;
        if (writtenBytes - lastEmitBytes >= 128 * 1024) {
          lastEmitBytes = writtenBytes;
          _upsertTask(
            NetworkCacheTaskInfo(
              itemId: itemId,
              title: displayTitle,
              status: CacheTaskStatus.downloading,
              triggerSource: triggerSource,
              receivedBytes: writtenBytes,
              totalBytes: expectedTotalBytes,
              updatedAt: DateTime.now(),
            ),
          );
        }
      }
      await activeSink.flush();
      await activeSink.close();
      sink = null;

      if (writtenBytes > 0) {
        final targetFile = File(targetPath);
        if (await targetFile.exists()) {
          await _safeDelete(targetFile);
        }
        await activeTmp.rename(targetPath);
        tmpFile = null;
        await prune(maxAge: maxAge, maxBytes: maxBytes);
        _upsertTask(
          NetworkCacheTaskInfo(
            itemId: itemId,
            title: displayTitle,
            status: CacheTaskStatus.completed,
            triggerSource: triggerSource,
            receivedBytes: writtenBytes,
            totalBytes:
                expectedTotalBytes > 0 ? expectedTotalBytes : writtenBytes,
            updatedAt: DateTime.now(),
          ),
        );
      } else {
        await _safeDelete(activeTmp);
        tmpFile = null;
        _upsertTask(
          NetworkCacheTaskInfo(
            itemId: itemId,
            title: displayTitle,
            status: CacheTaskStatus.failed,
            triggerSource: triggerSource,
            totalBytes: expectedTotalBytes,
            errorMessage: '空视频流',
            updatedAt: DateTime.now(),
          ),
        );
      }
    } catch (e) {
      try {
        await sink?.close();
      } catch (_) {}
      if (tmpFile != null) {
        await _safeDelete(tmpFile);
      }
      _upsertTask(
        NetworkCacheTaskInfo(
          itemId: itemId,
          title: displayTitle,
          status: CacheTaskStatus.failed,
          triggerSource: triggerSource,
          totalBytes: expectedTotalBytes,
          errorMessage: '$e',
          updatedAt: DateTime.now(),
        ),
      );
    } finally {
      _inFlight.remove(itemId);
      _cancelledIds.remove(itemId);
      _pausedIds.remove(itemId);
    }
  }

  /// Removes expired files (older than [maxAge]) and evicts least-recently-used
  /// files until total size is within [maxBytes].
  Future<void> prune({Duration? maxAge, int? maxBytes}) async {
    final dir = await _ensureCacheDir();
    final now = DateTime.now();
    final entries = <({File file, int size, DateTime modified})>[];
    var totalBytes = 0;

    await for (final entity in dir.list(followLinks: false)) {
      if (entity is! File) continue;
      final name = p.basename(entity.path);
      if (name == '.nomedia' || name.endsWith('.tmp')) continue;
      final stat = await entity.stat();
      if (maxAge != null && now.difference(stat.modified) > maxAge) {
        await _safeDelete(entity);
        continue;
      }
      entries.add((file: entity, size: stat.size, modified: stat.modified));
      totalBytes += stat.size;
    }

    if (maxBytes == null || totalBytes <= maxBytes) return;

    entries.sort((a, b) => a.modified.compareTo(b.modified));
    for (final entry in entries) {
      if (totalBytes <= maxBytes) break;
      await _safeDelete(entry.file);
      totalBytes -= entry.size;
    }
  }

  /// Returns current disk usage (bytes) and cached video file count.
  Future<({int bytes, int fileCount})> getCacheStats({Duration? maxAge}) async {
    if (maxAge != null) {
      await prune(maxAge: maxAge);
    }
    final dir = await _ensureCacheDir();
    var totalBytes = 0;
    var count = 0;
    await for (final entity in dir.list(followLinks: false)) {
      if (entity is! File) continue;
      final name = p.basename(entity.path);
      if (name == '.nomedia' || name.endsWith('.tmp')) continue;
      final stat = await entity.stat();
      totalBytes += stat.size;
      count++;
    }
    return (bytes: totalBytes, fileCount: count);
  }

  /// Deletes a single cached video by [itemId], returning `true` if removed.
  Future<bool> removeCachedItem(String itemId) async {
    final file = await _findExistingCacheFile(itemId);
    if (file == null || !await file.exists()) return false;
    await _safeDelete(file);
    return true;
  }

  /// Returns the subset of [itemIds] that currently have valid non-expired
  /// cached files on disk (without touching LRU timestamps).
  Future<Set<String>> filterCachedIds(
    Iterable<String> itemIds, {
    Duration? maxAge,
  }) async {
    final dir = await _ensureCacheDir();
    final now = DateTime.now();
    final validKeys = <String>{};
    await for (final entity in dir.list(followLinks: false)) {
      if (entity is! File) continue;
      final name = p.basename(entity.path);
      if (name == '.nomedia' || name.endsWith('.tmp')) continue;
      final dotIdx = name.indexOf('.');
      if (dotIdx <= 0) continue;
      final stat = await entity.stat();
      if (stat.size <= 0) continue;
      if (maxAge != null && now.difference(stat.modified) > maxAge) continue;
      validKeys.add(name.substring(0, dotIdx));
    }

    final result = <String>{};
    for (final id in itemIds) {
      if (validKeys.contains(_cacheKey(id))) {
        result.add(id);
      }
    }
    return result;
  }

  /// Clears all cached network videos while keeping `.nomedia` intact.
  Future<void> clearCache() async {
    final dir = await _ensureCacheDir();
    await for (final entity in dir.list(followLinks: false)) {
      if (entity is! File) continue;
      if (p.basename(entity.path) == '.nomedia') continue;
      await _safeDelete(entity);
    }
  }

  Future<void> _safeDelete(File file) async {
    try {
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {}
  }
}

class _QueuedCacheJob {
  const _QueuedCacheJob({
    required this.itemId,
    required this.displayTitle,
    required this.expectedTotalBytes,
    required this.extensionHint,
    required this.triggerSource,
    required this.openStream,
    required this.maxAge,
    required this.maxBytes,
    required this.completer,
  });

  final String itemId;
  final String displayTitle;
  final int expectedTotalBytes;
  final String extensionHint;
  final CacheTriggerSource triggerSource;
  final Future<Stream<List<int>>?> Function() openStream;
  final Duration? maxAge;
  final int? maxBytes;
  final Completer<void> completer;
}

class _PersistedDownloadSpec {
  const _PersistedDownloadSpec({
    required this.taskId,
    required this.url,
    required this.title,
    required this.isHls,
    required this.headers,
  });

  final String taskId;
  final String url;
  final String title;
  final bool isHls;
  final Map<String, String> headers;

  Map<String, dynamic> toJson() => {
        'taskId': taskId,
        'url': url,
        'title': title,
        'isHls': isHls,
        'headers': headers,
      };

  factory _PersistedDownloadSpec.fromJson(Map<String, dynamic> map) {
    final rawHeaders = map['headers'];
    final headers = <String, String>{};
    if (rawHeaders is Map) {
      for (final e in rawHeaders.entries) {
        headers[e.key.toString()] = e.value.toString();
      }
    }
    return _PersistedDownloadSpec(
      taskId: map['taskId']?.toString() ?? '',
      url: map['url']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      isHls: map['isHls'] == true,
      headers: headers,
    );
  }
}
