import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'network_cache_policy.dart';

/// Disk cache for streamed network (SMB) videos, isolated with `.nomedia`
/// and evicted by retention age ([maxAge]) and LRU total size ([maxBytes]).
class NetworkVideoCache {
  NetworkVideoCache({this.overrideDirectory});

  final Directory? overrideDirectory;
  Directory? _cacheDir;
  final Set<String> _inFlight = {};
  final Set<String> _cancelledIds = {};
  final ListQueue<_QueuedCacheJob> _pendingQueue = ListQueue<_QueuedCacheJob>();
  bool _isProcessingQueue = false;
  final Map<String, NetworkCacheTaskInfo> _tasks = {};
  final ValueNotifier<List<NetworkCacheTaskInfo>> tasksNotifier =
      ValueNotifier<List<NetworkCacheTaskInfo>>(const []);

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

  /// Requests cancellation of an active or queued download task for [itemId].
  void cancelTask(String itemId) {
    final existing = _tasks[itemId];
    if (existing != null && existing.isActive && !_inFlight.contains(itemId)) {
      _cancelledIds.add(itemId);
      _upsertTask(
        existing.copyWith(
          status: CacheTaskStatus.cancelled,
          updatedAt: DateTime.now(),
        ),
      );
      return;
    }
    if (_inFlight.contains(itemId)) {
      _cancelledIds.add(itemId);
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
    _tasks.removeWhere((_, task) => !task.isActive);
    _emitTasks();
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
