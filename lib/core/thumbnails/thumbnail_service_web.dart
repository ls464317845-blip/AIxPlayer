import 'dart:typed_data';

import '../models/media_item.dart';
import '../player/video_engine.dart';

typedef ThumbnailUriResolver = Future<Uri?> Function(MediaItem item);
typedef RemoteSidecarBytesFetcher = Future<Uint8List?> Function();

/// Web no-op [ThumbnailService] avoiding `dart:io` filesystem dependencies.
class ThumbnailService {
  ThumbnailService({
    required VideoEngine engine,
    this.maxCacheBytes = 1024 * 1024 * 1024,
    this.interJobDelay = const Duration(milliseconds: 300),
    this.maxSidecarConcurrency = 3,
  });

  int maxCacheBytes;
  final Duration interJobDelay;
  final int maxSidecarConcurrency;

  void setMaxCacheBytes(int bytes) {
    if (bytes > 0) maxCacheBytes = bytes;
  }

  bool get isPlaybackPriorityActive => false;

  void acquirePlaybackPriority() {}

  void releasePlaybackPriority() {}

  void clearFailureCache() {}

  String? peekCachedPathSync(String itemId) => null;

  Future<String?> getCachedPath(String itemId) async => null;

  Future<String?> saveThumbnailBytes(String itemId, Uint8List bytes) async =>
      null;

  Future<String?> captureFromActivePlayer(
    MediaItem item,
    VideoPlayerHandle player,
  ) async =>
      null;

  Future<String?> requestRemoteSidecarThumbnail(
    MediaItem item,
    RemoteSidecarBytesFetcher fetchBytes, {
    Duration debounce = const Duration(milliseconds: 100),
  }) async =>
      null;

  Future<String?> requestThumbnail(
    MediaItem item,
    ThumbnailUriResolver uriResolver,
  ) async =>
      null;

  void cancelPending(String itemId) {}

  Future<int> getCacheSizeBytes() async => 0;

  Future<String?> migrateThumbnailKey(
    String oldItemId,
    String newItemId,
  ) async =>
      null;

  Future<void> deleteThumbnail(String itemId) async {}

  Future<void> deleteThumbnails(Iterable<String> itemIds) async {}

  Future<void> clearCache() async {}

  Future<void> dispose() async {}
}
