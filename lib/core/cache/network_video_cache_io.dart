import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../browser/download_foreground_bridge.dart';
import '../browser/local_video_downloader_io.dart';
import '../models/media_item.dart';
import '../sources/native/local_media_bridge.dart';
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
  Future<void> _enqueueChain = Future<void>.value();
  final Map<String, _PersistedDownloadSpec> _persistedDownloads = {};
  final Map<String, String> _downloadedLocalUriByOriginId = {};
  final Set<String> _activeDownloadOriginIds = {};
  int _activeManualDownloads = 0;

  /// Whether [originItemId] currently has a manual permanent download in flight.
  bool isOriginDownloading(String originItemId) =>
      _activeDownloadOriginIds.contains(originItemId);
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
        unawaited(DownloadForegroundBridge.clearTransferChannel('download'));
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
      DownloadForegroundBridge.updateTransferChannel(
        'download',
        title: '',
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
  /// `Movies/AIxPlayer` downloads) so progress appears in [CacheTasksPage].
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
          speedBytesPerSec: 0,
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
          speedBytesPerSec: 0,
          updatedAt: DateTime.now(),
        ),
      );
      if (!queued.completer.isCompleted) {
        queued.completer.complete();
      }
    }
  }

  /// Pauses all active or queued automatic background cache tasks except
  /// [exceptItemId]. Manual cache tasks and permanent downloads keep running.
  void pauseAutoCacheTasks({String? exceptItemId}) {
    final snapshot = List<NetworkCacheTaskInfo>.of(_tasks.values);
    for (final task in snapshot) {
      if (task.isLocalDownload ||
          task.triggerSource != CacheTriggerSource.auto ||
          !task.isActive ||
          task.itemId == exceptItemId) {
        continue;
      }
      pauseTask(task.itemId);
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
        originItemId: persisted.originItemId,
        saveToPhotos: persisted.saveToPhotos,
        savePrivately: persisted.savePrivately,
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
          'segmentProgress': task.segmentProgress,
          'localUri': task.localUri,
          'createdAt': task.createdAt?.toIso8601String(),
          'updatedAt': task.updatedAt?.toIso8601String(),
          'errorMessage': task.errorMessage,
        });
      }
      await file.writeAsString(jsonEncode(payload));
    } catch (_) {}
  }

  Future<File> _cacheManifestFile() async {
    final dir = await _ensureCacheDir();
    return File(p.join(dir.path, 'cache_manifest.json'));
  }

  Future<void> _saveCacheManifest() async {
    try {
      final file = await _cacheManifestFile();
      final list = _tasks.values
          .where((t) => !t.isLocalDownload && t.status == CacheTaskStatus.completed)
          .map(
            (t) => <String, dynamic>{
              'itemId': t.itemId,
              'title': t.title,
              'triggerSource': t.triggerSource.name,
              'receivedBytes': t.receivedBytes,
              'totalBytes': t.totalBytes,
              'createdAt': t.createdAt?.toIso8601String(),
              'updatedAt': t.updatedAt?.toIso8601String(),
            },
          )
          .toList(growable: false);
      await file.writeAsString(jsonEncode(list));
    } catch (_) {}
  }

  /// Restores unfinished or paused browser download tasks and completed
  /// network video cache records from disk after an app restart.
  Future<void> restorePersistedDownloads({
    Future<List<MediaItem>> Function()? loadKnownItems,
  }) async {
    if (overrideDirectory != null) return;
    var changed = false;
    try {
      final file = await _manifestFile();
      if (await file.exists()) {
        final decoded = jsonDecode(await file.readAsString());
        if (decoded is List) {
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
            var restoredLocalUri = map['localUri']?.toString();
            if (Platform.isIOS && restoredLocalUri != null &&
                restoredLocalUri.contains('/Library/Application Support/PrivateMedia/')) {
              final support = await getApplicationSupportDirectory();
              final suffix = restoredLocalUri.split('/Library/Application Support/').last;
              final candidate = p.join(support.path, suffix);
              if (p.isWithin(p.join(support.path, 'PrivateMedia'), candidate)) {
                restoredLocalUri = candidate;
              }
            }
            if (restoredStatus == CacheTaskStatus.completed &&
                spec.originItemId != null &&
                spec.originItemId!.isNotEmpty &&
                restoredLocalUri != null &&
                restoredLocalUri.isNotEmpty) {
              _downloadedLocalUriByOriginId[spec.originItemId!] =
                  restoredLocalUri;
            }
            final rawSegProgress = map['segmentProgress'];
            final restoredSegProgress = rawSegProgress is List
                ? rawSegProgress
                    .whereType<num>()
                    .map((n) => n.toDouble().clamp(0.0, 1.0))
                    .toList(growable: false)
                : const <double>[];
            _tasks[spec.taskId] = NetworkCacheTaskInfo(
              itemId: spec.taskId,
              title: spec.title,
              status: restoredStatus,
              triggerSource: CacheTriggerSource.manual,
              receivedBytes: (map['receivedBytes'] as num?)?.toInt() ?? 0,
              totalBytes: (map['totalBytes'] as num?)?.toInt() ?? 0,
              segmentProgress: restoredSegProgress,
              localUri: restoredLocalUri,
              errorMessage: map['errorMessage']?.toString(),
              isLocalDownload: true,
              createdAt: DateTime.tryParse(map['createdAt']?.toString() ?? ''),
              updatedAt:
                  DateTime.tryParse(map['updatedAt']?.toString() ?? '') ??
                  DateTime.now(),
            );
            changed = true;
          }
        }
      }
    } catch (_) {}

    try {
      final cacheManifest = await _cacheManifestFile();
      if (await cacheManifest.exists()) {
        final decoded = jsonDecode(await cacheManifest.readAsString());
        if (decoded is List) {
          for (final raw in decoded.whereType<Map>()) {
            final map = Map<String, dynamic>.from(raw);
            final itemId = map['itemId']?.toString() ?? '';
            if (itemId.isEmpty || _tasks.containsKey(itemId)) continue;
            final existingPath = await getCachedFilePath(itemId);
            if (existingPath == null) continue;
            final statSize = await File(existingPath).length();
            final totalBytes = (map['totalBytes'] as num?)?.toInt() ?? statSize;
            final triggerName = map['triggerSource']?.toString();
            final triggerSource = triggerName == CacheTriggerSource.manual.name
                ? CacheTriggerSource.manual
                : CacheTriggerSource.auto;
            _tasks[itemId] = NetworkCacheTaskInfo(
              itemId: itemId,
              title: map['title']?.toString() ?? itemId,
              status: CacheTaskStatus.completed,
              triggerSource: triggerSource,
              receivedBytes: (map['receivedBytes'] as num?)?.toInt() ?? statSize,
              totalBytes: totalBytes > 0 ? totalBytes : statSize,
              isLocalDownload: false,
              createdAt: DateTime.tryParse(map['createdAt']?.toString() ?? ''),
              updatedAt:
                  DateTime.tryParse(map['updatedAt']?.toString() ?? '') ??
                  DateTime.now(),
            );
            changed = true;
          }
        }
      }
    } catch (_) {}

    if (loadKnownItems != null) {
      try {
        final dir = await _ensureCacheDir();
        final trackedKeys = _tasks.values
            .where(
              (t) => !t.isLocalDownload && t.status == CacheTaskStatus.completed,
            )
            .map((t) => _cacheKey(t.itemId))
            .toSet();
        final orphanFiles = <String, File>{};
        await for (final entity in dir.list(followLinks: false)) {
          if (entity is! File) continue;
          final name = p.basename(entity.path);
          if (name == '.nomedia' ||
              name == 'cache_manifest.json' ||
              name.endsWith('.tmp')) {
            continue;
          }
          final dotIdx = name.indexOf('.');
          final key = dotIdx > 0 ? name.substring(0, dotIdx) : name;
          if (!trackedKeys.contains(key)) {
            orphanFiles[key] = entity;
          }
        }
        if (orphanFiles.isNotEmpty) {
          final knownItems = await loadKnownItems();
          var reconciled = false;
          for (final item in knownItems) {
            final key = _cacheKey(item.id);
            final file = orphanFiles.remove(key);
            if (file == null) continue;
            final stat = await file.stat();
            if (stat.size <= 0) continue;
            _tasks[item.id] = NetworkCacheTaskInfo(
              itemId: item.id,
              title: item.title.isEmpty ? item.id : item.title,
              status: CacheTaskStatus.completed,
              triggerSource: CacheTriggerSource.auto,
              receivedBytes: stat.size,
              totalBytes: item.sizeBytes > 0 ? item.sizeBytes : stat.size,
              isLocalDownload: false,
              updatedAt: stat.modified,
            );
            changed = true;
            reconciled = true;
            if (orphanFiles.isEmpty) break;
          }
          if (reconciled) {
            await _saveCacheManifest();
          }
        }
      } catch (_) {}
    }

    if (changed) _emitTasks();
  }

  /// Enqueues or resumes a persistent browser video download to
  /// `Movies/AIxPlayer`, keeping Android alive via foreground service.
  Future<({String uri, String fileName, int sizeBytes})?> enqueueLocalDownload({
    required String url,
    required String title,
    required bool isHls,
    Map<String, String> headers = const {},
    String? existingTaskId,
    String? originItemId,
    bool saveToPhotos = true,
    bool savePrivately = false,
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
      originItemId: originItemId,
      saveToPhotos: saveToPhotos,
      savePrivately: savePrivately,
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
        segmentProgress: prev?.segmentProgress ?? const [],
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
        saveToPhotos: saveToPhotos,
        savePrivately: savePrivately,
        isCancelled: () => isExternalTaskCancelled(taskId),
        isPaused: () => isExternalTaskPaused(taskId),
        onDetailedProgress: (snapshot) {
          final nowMs = DateTime.now().millisecondsSinceEpoch;
          if (nowMs - lastReportMs < 200 &&
              snapshot.totalBytes == lastTotalBytes) {
            return;
          }
          lastReportMs = nowMs;
          lastTotalBytes = snapshot.totalBytes;
          upsertExternalTask(
            NetworkCacheTaskInfo(
              itemId: taskId,
              title: title,
              status: CacheTaskStatus.downloading,
              triggerSource: CacheTriggerSource.manual,
              receivedBytes: snapshot.receivedBytes,
              totalBytes: snapshot.totalBytes,
              speedBytesPerSec: snapshot.speedBytesPerSec,
              segmentProgress: snapshot.segmentProgress,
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
          speedBytesPerSec: 0,
          segmentProgress: const [1.0],
          localUri: res.uri,
          isLocalDownload: true,
          updatedAt: DateTime.now(),
        ),
      );
      unawaited(_persistDownloadManifest());
      if (originItemId != null) _downloadedLocalUriByOriginId[originItemId] = res.uri;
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
          speedBytesPerSec: 0,
          segmentProgress: cur?.segmentProgress ?? const [],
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
          speedBytesPerSec: 0,
          segmentProgress: cur?.segmentProgress ?? const [],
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
  void clearFinishedTasks({bool? isLocalDownload}) {
    _tasks.removeWhere((id, task) {
      final remove = !task.isActive &&
          task.status != CacheTaskStatus.paused &&
          (isLocalDownload == null || task.isLocalDownload == isLocalDownload);
      if (remove) {
        final spec = _persistedDownloads.remove(id);
        if (spec?.originItemId != null) {
          _downloadedLocalUriByOriginId.remove(spec!.originItemId);
        }
        if (task.status != CacheTaskStatus.completed) {
          unawaited(LocalVideoDownloader.cleanupTaskArtifacts(id));
        }
      }
      return remove;
    });
    _emitTasks();
    if (isLocalDownload != false) {
      unawaited(_persistDownloadManifest());
    }
    if (isLocalDownload != true) {
      unawaited(_saveCacheManifest());
    }
  }

  Future<void> remapLocalDownloads(Map<String, String> paths) async {
    _downloadedLocalUriByOriginId.updateAll((_, uri) => paths[uri] ?? uri);
    for (final task in _tasks.values.toList()) {
      final next = paths[task.localUri];
      if (next != null) _upsertTask(task.copyWith(localUri: next));
    }
    await _persistDownloadManifest();
  }

  /// Returns the local `file://` or `content://` URI if [originItemId] has
  /// already been permanently downloaded.
  Future<Uri?> getDownloadedFileUri(String originItemId) async {
    final raw = _downloadedLocalUriByOriginId[originItemId];
    if (raw == null || raw.isEmpty) return null;
    if (raw.startsWith('content://')) {
      return Uri.tryParse(raw);
    }
    if (raw.startsWith('phasset://')) {
      final resolved = await LocalMediaBridge.resolvePhotoAssetPath(raw);
      if (resolved != null && resolved.isNotEmpty) {
        final file = File(resolved);
        if (await file.exists() && (await file.length()) > 0) {
          return Uri.file(resolved);
        }
      }
      final status = await LocalMediaBridge.checkPhotoAssetStatus(raw);
      if (status == 'missing') {
        _downloadedLocalUriByOriginId.remove(originItemId);
      }
      return null;
    }
    final file = File(raw);
    if (await file.exists() && (await file.length()) > 0) {
      return Uri.file(raw);
    }
    _downloadedLocalUriByOriginId.remove(originItemId);
    return null;
  }

  /// Promotes an already-cached temporary video in `network_video_cache/` to a
  /// permanent download without re-downloading, then removes the temporary cache
  /// copy to avoid duplicate storage.
  Future<({String uri, String fileName, int sizeBytes})?>
      promoteCacheToDownload(
    String itemId, {
    String? title,
    bool saveToPhotos = true,
    bool savePrivately = false,
  }) async {
    final cachedPath = await getCachedFilePath(itemId);
    if (cachedPath == null) return null;
    final displayTitle = (title != null && title.trim().isNotEmpty)
        ? title.trim()
        : (_tasks[itemId]?.title ?? itemId);
    final res = await LocalVideoDownloader.saveLocalFileToMovies(
      sourceFile: File(cachedPath),
      title: displayTitle,
      extensionHint: p.extension(cachedPath),
      saveToPhotos: saveToPhotos,
      savePrivately: savePrivately,
    );
    final taskId =
        'dl_cache_${_cacheKey(itemId).substring(0, 12)}_${DateTime.now().millisecondsSinceEpoch}';
    final now = DateTime.now();
    _persistedDownloads[taskId] = _PersistedDownloadSpec(
      taskId: taskId,
      url: 'cache://$itemId',
      saveToPhotos: saveToPhotos,
      savePrivately: savePrivately,
      title: displayTitle,
      isHls: false,
      headers: const {},
      originItemId: itemId,
    );
    _downloadedLocalUriByOriginId[itemId] = res.uri;
    _upsertTask(
      NetworkCacheTaskInfo(
        itemId: taskId,
        title: displayTitle,
        status: CacheTaskStatus.completed,
        triggerSource: CacheTriggerSource.manual,
        receivedBytes: res.sizeBytes,
        totalBytes: res.sizeBytes,
        localUri: res.uri,
        isLocalDownload: true,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await _persistDownloadManifest();
    await removeCachedItem(itemId);
    try {
      await onLocalDownloadCompleted?.call((
        uri: res.uri,
        fileName: res.fileName,
        sizeBytes: res.sizeBytes,
        title: displayTitle,
      ));
    } catch (_) {}
    return res;
  }

  /// Downloads a NAS/network [MediaItem] permanently into `Movies/AIxPlayer`.
  /// If it is already cached locally, promotes the cached file immediately.
  Future<({String uri, String fileName, int sizeBytes})?>
      enqueueNetworkItemDownload({
    required MediaItem item,
    Future<Stream<List<int>>?> Function()? openStream,
    bool saveToPhotos = true,
    bool savePrivately = false,
  }) async {
    final existingUri = await getDownloadedFileUri(item.id);
    if (existingUri != null || _activeDownloadOriginIds.contains(item.id)) {
      return (
        uri: existingUri?.toString() ?? '',
        fileName: existingUri != null ? p.basename(existingUri.path) : '',
        sizeBytes: item.sizeBytes,
      );
    }

    final promoted = await promoteCacheToDownload(
      item.id,
      title: item.title,
      saveToPhotos: saveToPhotos,
      savePrivately: savePrivately,
    );
    if (promoted != null) return promoted;
    if (openStream == null) return null;

    // Manual download takes priority: cancel any in-flight or queued
    // temporary cache job for the same item so all bandwidth goes to download.
    if (_inFlight.contains(item.id) || _jobsByItemId.containsKey(item.id)) {
      cancelTask(item.id);
    }

    _activeDownloadOriginIds.add(item.id);
    _activeManualDownloads++;

    final taskId =
        'dl_net_${_cacheKey(item.id).substring(0, 12)}_${DateTime.now().millisecondsSinceEpoch}';
    final displayTitle = item.title.isEmpty ? item.id : item.title;
    final now = DateTime.now();
    _persistedDownloads[taskId] = _PersistedDownloadSpec(
      taskId: taskId,
      url: item.uri,
      title: displayTitle,
      isHls: false,
      headers: item.httpHeaders,
      saveToPhotos: saveToPhotos,
      savePrivately: savePrivately,
      originItemId: item.id,
    );
    _upsertTask(
      NetworkCacheTaskInfo(
        itemId: taskId,
        title: displayTitle,
        status: CacheTaskStatus.downloading,
        triggerSource: CacheTriggerSource.manual,
        totalBytes: item.sizeBytes,
        isLocalDownload: true,
        createdAt: now,
        updatedAt: now,
      ),
    );

    File? tempFile;
    IOSink? sink;
    try {
      final stream = await openStream();
      if (stream == null) {
        throw StateError('无法打开网络视频流');
      }
      final base = overrideDirectory ?? await getApplicationSupportDirectory();
      final dlDir = Directory(p.join(base.path, 'downloads'));
      if (!await dlDir.exists()) {
        await dlDir.create(recursive: true);
      }
      final ext = p.extension(item.relativePath).trim().isNotEmpty
          ? p.extension(item.relativePath).trim()
          : '.mp4';
      tempFile = File(p.join(dlDir.path, '$taskId$ext.part'));
      final activeSink = tempFile.openWrite();
      sink = activeSink;
      var written = 0;
      var lastEmit = 0;
      final speedTracker = DownloadSpeedTracker();
      await for (final chunk in stream) {
        if (_cancelledIds.contains(taskId)) {
          await activeSink.close();
          sink = null;
          await _safeDelete(tempFile);
          _upsertTask(
            NetworkCacheTaskInfo(
              itemId: taskId,
              title: displayTitle,
              status: CacheTaskStatus.cancelled,
              triggerSource: CacheTriggerSource.manual,
              receivedBytes: written,
              totalBytes: item.sizeBytes,
              isLocalDownload: true,
              createdAt: now,
              updatedAt: DateTime.now(),
            ),
          );
          await _persistDownloadManifest();
          return null;
        }
        activeSink.add(chunk);
        written += chunk.length;
        final speed = speedTracker.record(chunk.length);
        if (written - lastEmit >= 256 * 1024) {
          lastEmit = written;
          final total = item.sizeBytes > 0 ? item.sizeBytes : written;
          _upsertTask(
            NetworkCacheTaskInfo(
              itemId: taskId,
              title: displayTitle,
              status: CacheTaskStatus.downloading,
              triggerSource: CacheTriggerSource.manual,
              receivedBytes: written,
              totalBytes: total,
              speedBytesPerSec: speed,
              segmentProgress: total > 0 ? [(written / total).clamp(0.0, 1.0)] : const [],
              isLocalDownload: true,
              createdAt: now,
              updatedAt: DateTime.now(),
            ),
          );
        }
      }
      await activeSink.flush();
      await activeSink.close();
      sink = null;

      final res = await LocalVideoDownloader.saveLocalFileToMovies(
        sourceFile: tempFile,
        title: displayTitle,
        extensionHint: ext,
        saveToPhotos: saveToPhotos,
        savePrivately: savePrivately,
      );
      await _safeDelete(tempFile);
      tempFile = null;

      _downloadedLocalUriByOriginId[item.id] = res.uri;
      _upsertTask(
        NetworkCacheTaskInfo(
          itemId: taskId,
          title: displayTitle,
          status: CacheTaskStatus.completed,
          triggerSource: CacheTriggerSource.manual,
          receivedBytes: res.sizeBytes,
          totalBytes: res.sizeBytes,
          localUri: res.uri,
          isLocalDownload: true,
          createdAt: now,
          updatedAt: DateTime.now(),
        ),
      );
      await _persistDownloadManifest();
      try {
        await onLocalDownloadCompleted?.call((
          uri: res.uri,
          fileName: res.fileName,
          sizeBytes: res.sizeBytes,
          title: displayTitle,
        ));
      } catch (_) {}
      return res;
    } catch (e) {
      final streamStillOpen = sink != null;
      try {
        await sink?.close();
      } catch (_) {}
      // Only discard partial stream files; keep completed tempFile if saving failed.
      if (streamStillOpen && tempFile != null) {
        await _safeDelete(tempFile);
      }
      _upsertTask(
        NetworkCacheTaskInfo(
          itemId: taskId,
          title: displayTitle,
          status: CacheTaskStatus.failed,
          triggerSource: CacheTriggerSource.manual,
          totalBytes: item.sizeBytes,
          errorMessage: '$e',
          isLocalDownload: true,
          createdAt: now,
          updatedAt: DateTime.now(),
        ),
      );
      await _persistDownloadManifest();
      return null;
    } finally {
      _cancelledIds.remove(taskId);
      _activeDownloadOriginIds.remove(item.id);
      _activeManualDownloads = (_activeManualDownloads - 1).clamp(0, 1 << 20);
      if (_activeManualDownloads == 0) {
        unawaited(_pumpQueue());
      }
    }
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

  /// Returns the range-cache file prefix (`<cacheDir>/<sha256>`) for [itemId].
  ///
  /// The interval-based cache appends `.rcache` and `.rcache.idx` to this path.
  Future<String> rangeCacheBasePath(String itemId) async {
    final dir = await _ensureCacheDir();
    return p.join(dir.path, _cacheKey(itemId));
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
      if (name.startsWith('$key.') &&
          !name.endsWith('.tmp') &&
          !name.endsWith('.rcache') &&
          !name.endsWith('.rcache.idx')) {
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
    if (_inFlight.contains(itemId) ||
        _activeDownloadOriginIds.contains(itemId)) {
      return;
    }

    // Serialize the async disk-existence check so back-to-back calls preserve
    // strict FIFO enqueue ordering regardless of filesystem list() timing.
    final gate = Completer<_QueuedCacheJob?>();
    _enqueueChain = _enqueueChain.then((_) async {
      try {
        if (_inFlight.contains(itemId) ||
            _activeDownloadOriginIds.contains(itemId)) {
          gate.complete(null);
          return;
        }
        if (await getDownloadedFileUri(itemId) != null) {
          gate.complete(null);
          return;
        }
        final existing = await getCachedFilePath(itemId, maxAge: maxAge);
        if (existing != null) {
          gate.complete(null);
          return;
        }

        _inFlight.add(itemId);
        _cancelledIds.remove(itemId);
        _pausedIds.remove(itemId);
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
        if (overrideDirectory == null &&
            triggerSource == CacheTriggerSource.manual) {
          unawaited(DownloadForegroundBridge.ensureNotificationPermission());
        }
        _pendingQueue.addLast(job);
        unawaited(_pumpQueue());
        gate.complete(job);
      } catch (e, st) {
        if (!gate.isCompleted) gate.completeError(e, st);
      }
    });

    final job = await gate.future;
    if (job == null) return;
    return job.completer.future;
  }

  Future<void> _pumpQueue() async {
    if (_isProcessingQueue) return;
    _isProcessingQueue = true;
    try {
      while (_pendingQueue.isNotEmpty) {
        final next = _pendingQueue.first;
        // Defer auto-cache jobs while any manual download is running so
        // NAS/network bandwidth is reserved for the user's explicit download.
        if (_activeManualDownloads > 0 &&
            next.triggerSource == CacheTriggerSource.auto) {
          break;
        }
        final job = _pendingQueue.removeFirst();
        try {
          if (_activeDownloadOriginIds.contains(job.itemId)) {
            _inFlight.remove(job.itemId);
            _jobsByItemId.remove(job.itemId);
            continue;
          }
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
      if (_cancelledIds.contains(itemId) || _pausedIds.contains(itemId)) {
        final cancelled = _cancelledIds.contains(itemId);
        _upsertTask(
          NetworkCacheTaskInfo(
            itemId: itemId,
            title: displayTitle,
            status:
                cancelled ? CacheTaskStatus.cancelled : CacheTaskStatus.paused,
            triggerSource: triggerSource,
            totalBytes: expectedTotalBytes,
            updatedAt: DateTime.now(),
          ),
        );
        return;
      }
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
      final speedTracker = DownloadSpeedTracker();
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
        final speed = speedTracker.record(chunk.length);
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
              speedBytesPerSec: speed,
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
        await _saveCacheManifest();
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
      if (name == '.nomedia' ||
          name == 'cache_manifest.json' ||
          name.endsWith('.tmp') ||
          name.endsWith('.rcache.idx')) {
        continue;
      }
      final stat = await entity.stat();
      if (maxAge != null && now.difference(stat.modified) > maxAge) {
        await _safeDelete(entity);
        if (name.endsWith('.rcache')) {
          await _safeDelete(File('${entity.path}.idx'));
        }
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
      if (entry.file.path.endsWith('.rcache')) {
        await _safeDelete(File('${entry.file.path}.idx'));
      }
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
      if (name == '.nomedia' ||
          name == 'cache_manifest.json' ||
          name.endsWith('.tmp') ||
          name.endsWith('.rcache.idx')) {
        continue;
      }
      final stat = await entity.stat();
      totalBytes += stat.size;
      count++;
    }
    return (bytes: totalBytes, fileCount: count);
  }

  /// Deletes a single cached video by [itemId], returning `true` if removed.
  Future<bool> removeCachedItem(String itemId) async {
    final file = await _findExistingCacheFile(itemId);
    final basePath = await rangeCacheBasePath(itemId);
    final rangeFile = File('$basePath.rcache');
    final rangeIdxFile = File('$basePath.rcache.idx');
    final hadRange = await rangeFile.exists() || await rangeIdxFile.exists();
    await _safeDelete(rangeFile);
    await _safeDelete(rangeIdxFile);
    await _safeDelete(File('$basePath.rcache.idx.tmp'));
    final removedTask = _tasks.remove(itemId);
    if (removedTask != null) {
      _emitTasks();
      await _saveCacheManifest();
    }
    if (file == null || !await file.exists()) return hadRange;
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
      if (name == '.nomedia' ||
          name == 'cache_manifest.json' ||
          name.endsWith('.tmp') ||
          name.endsWith('.rcache') ||
          name.endsWith('.rcache.idx')) {
        continue;
      }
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
    _tasks.removeWhere(
      (_, t) => !t.isLocalDownload && t.status == CacheTaskStatus.completed,
    );
    _emitTasks();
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
    this.originItemId,
    this.saveToPhotos = true,
    this.savePrivately = false,
  });

  final String taskId;
  final String url;
  final String title;
  final bool isHls;
  final Map<String, String> headers;
  final String? originItemId;
  final bool saveToPhotos;
  final bool savePrivately;

  Map<String, dynamic> toJson() => {
        'taskId': taskId,
        'url': url,
        'title': title,
        'isHls': isHls,
        'headers': headers,
        if (originItemId != null) 'originItemId': originItemId,
        'saveToPhotos': saveToPhotos,
        'savePrivately': savePrivately,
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
      originItemId: map['originItemId']?.toString(),
      saveToPhotos: map['saveToPhotos'] != false,
      savePrivately: map['savePrivately'] == true,
    );
  }
}
