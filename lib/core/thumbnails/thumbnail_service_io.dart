import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../models/media_item.dart';
import '../player/video_engine.dart';
import '../sources/native/local_media_bridge.dart';

/// Callback resolving a playable URI for thumbnail extraction.
typedef ThumbnailUriResolver = Future<Uri?> Function(MediaItem item);

/// Hybrid single-worker LIFO lazy thumbnail extraction service with `.nomedia`
/// gallery isolation and a 500 MB LRU disk cache cap.
///
/// - Local Android videos fast-path through native hardware `ThumbnailUtils` /
///   `MediaMetadataRetriever` (~10–30 ms per frame).
/// - SMB/NAS or unsupported formats fall back to a single `media_kit` keyframe
///   capture worker with inter-job throttling so Wi-Fi streaming stays smooth.
class ThumbnailService {
  ThumbnailService({
    required this.engine,
    this.maxCacheBytes = 500 * 1024 * 1024,
    this.interJobDelay = const Duration(milliseconds: 250),
  });

  final VideoEngine engine;
  final int maxCacheBytes;
  final Duration interJobDelay;

  final ListQueue<_ThumbJob> _queue = ListQueue<_ThumbJob>();
  final Map<String, _ThumbJob> _pendingById = {};
  Directory? _cacheDir;
  VideoPlayerHandle? _workerPlayer;
  bool _processing = false;
  bool _disposed = false;

  Future<Directory> _ensureCacheDir() async {
    if (_cacheDir != null) return _cacheDir!;
    final supportDir = await getApplicationSupportDirectory();
    final dir = Directory(p.join(supportDir.path, 'thumbnails'));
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

  /// Returns cached thumbnail file path immediately if present on disk.
  Future<String?> getCachedPath(String itemId) async {
    final dir = await _ensureCacheDir();
    final file = File(p.join(dir.path, '${_cacheKey(itemId)}.jpg'));
    if (await file.exists() && (await file.length()) > 0) {
      return file.path;
    }
    return null;
  }

  /// Enqueues [item] at the front of the LIFO queue (visible viewport items
  /// take priority) and resolves with the cached JPEG file path, or `null`.
  Future<String?> requestThumbnail(
    MediaItem item,
    ThumbnailUriResolver uriResolver,
  ) async {
    if (_disposed) return null;
    final cached = await getCachedPath(item.id);
    if (cached != null) return cached;

    final existing = _pendingById[item.id];
    if (existing != null) {
      return existing.completer.future;
    }

    final job = _ThumbJob(
      item: item,
      uriResolver: uriResolver,
      completer: Completer<String?>(),
    );
    _pendingById[item.id] = job;
    _queue.addFirst(job);
    unawaited(_drainQueue());
    return job.completer.future;
  }

  /// Cancels a queued (not yet started) thumbnail request when a card scrolls
  /// off-screen.
  void cancelPending(String itemId) {
    final job = _pendingById.remove(itemId);
    if (job != null) {
      _queue.remove(job);
      if (!job.completer.isCompleted) {
        job.completer.complete(null);
      }
    }
  }

  Future<void> _drainQueue() async {
    if (_processing || _disposed) return;
    _processing = true;
    try {
      final dir = await _ensureCacheDir();
      while (_queue.isNotEmpty && !_disposed) {
        final job = _queue.removeFirst();
        _pendingById.remove(job.item.id);
        try {
          final resultPath = await _extractSingle(job, dir);
          if (!job.completer.isCompleted) {
            job.completer.complete(resultPath);
          }
          if (resultPath != null) {
            await _enforceLruLimit(dir);
          }
        } catch (_) {
          if (!job.completer.isCompleted) {
            job.completer.complete(null);
          }
        }
        if (_queue.isNotEmpty && !_disposed) {
          final delay = job.item.sourceType == MediaSourceType.local
              ? const Duration(milliseconds: 30)
              : interJobDelay;
          await Future<void>.delayed(delay);
        }
      }
    } finally {
      _processing = false;
    }
  }

  Future<String?> _extractSingle(_ThumbJob job, Directory dir) async {
    final outPath = p.join(dir.path, '${_cacheKey(job.item.id)}.jpg');

    // Fast hardware path for local Android videos.
    if (Platform.isAndroid &&
        job.item.sourceType == MediaSourceType.local &&
        !job.item.uri.startsWith('mock://')) {
      final ok = await LocalMediaBridge.extractLocalThumbnail(
        videoPath: job.item.uri,
        outputPath: outPath,
      );
      if (ok) return outPath;
    }

    final uri = await job.uriResolver(job.item);
    if (uri == null || _disposed) return null;

    _workerPlayer ??= await engine.createPlayer();
    final player = _workerPlayer!;
    await player.setVolume(0);
    await player.open(uri, play: true);

    await Future<void>.delayed(const Duration(milliseconds: 450));
    final duration = player.currentDuration;
    if (duration > Duration.zero) {
      final targetMs = (duration.inMilliseconds * 0.1).round().clamp(500, 3000);
      await player.seek(Duration(milliseconds: targetMs));
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
    await player.pause();

    final bytes = await player.screenshot();
    await player.stop();
    if (bytes == null || bytes.isEmpty) return null;

    final outFile = File(outPath);
    await outFile.writeAsBytes(bytes, flush: true);
    return outFile.path;
  }

  Future<void> _enforceLruLimit(Directory dir) async {
    final files = <({File file, int size, DateTime modified})>[];
    var totalBytes = 0;

    await for (final entity in dir.list(followLinks: false)) {
      if (entity is! File) continue;
      if (p.basename(entity.path) == '.nomedia') continue;
      final stat = await entity.stat();
      totalBytes += stat.size;
      files.add((file: entity, size: stat.size, modified: stat.modified));
    }

    if (totalBytes <= maxCacheBytes) return;

    files.sort((a, b) => a.modified.compareTo(b.modified));
    for (final entry in files) {
      if (totalBytes <= maxCacheBytes) break;
      try {
        await entry.file.delete();
        totalBytes -= entry.size;
      } catch (_) {}
    }
  }

  /// Returns total bytes currently used by cached thumbnails.
  Future<int> getCacheSizeBytes() async {
    final dir = await _ensureCacheDir();
    var total = 0;
    await for (final entity in dir.list(followLinks: false)) {
      if (entity is File && p.basename(entity.path) != '.nomedia') {
        total += (await entity.stat()).size;
      }
    }
    return total;
  }

  /// Deletes the cached thumbnail JPEG for [itemId] and cancels any pending job.
  Future<void> deleteThumbnail(String itemId) async {
    cancelPending(itemId);
    final dir = await _ensureCacheDir();
    final file = File(p.join(dir.path, '${_cacheKey(itemId)}.jpg'));
    if (await file.exists()) {
      try {
        await file.delete();
      } catch (_) {}
    }
  }

  /// Deletes cached thumbnail JPEGs for all given [itemIds].
  Future<void> deleteThumbnails(Iterable<String> itemIds) async {
    if (itemIds.isEmpty) return;
    final dir = await _ensureCacheDir();
    for (final itemId in itemIds) {
      cancelPending(itemId);
      final file = File(p.join(dir.path, '${_cacheKey(itemId)}.jpg'));
      if (await file.exists()) {
        try {
          await file.delete();
        } catch (_) {}
      }
    }
  }

  /// Clears all cached thumbnails while keeping `.nomedia` intact.
  Future<void> clearCache() async {
    final dir = await _ensureCacheDir();
    await for (final entity in dir.list(followLinks: false)) {
      if (entity is File && p.basename(entity.path) != '.nomedia') {
        try {
          await entity.delete();
        } catch (_) {}
      }
    }
  }

  Future<void> dispose() async {
    _disposed = true;
    while (_queue.isNotEmpty) {
      final job = _queue.removeFirst();
      if (!job.completer.isCompleted) {
        job.completer.complete(null);
      }
    }
    _pendingById.clear();
    await _workerPlayer?.dispose();
    _workerPlayer = null;
  }
}

class _ThumbJob {
  _ThumbJob({
    required this.item,
    required this.uriResolver,
    required this.completer,
  });

  final MediaItem item;
  final ThumbnailUriResolver uriResolver;
  final Completer<String?> completer;
}
