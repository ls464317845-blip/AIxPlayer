import '../models/media_item.dart';
import '../player/video_engine.dart';

typedef ThumbnailUriResolver = Future<Uri?> Function(MediaItem item);

/// Web no-op [ThumbnailService] avoiding `dart:io` filesystem dependencies.
class ThumbnailService {
  ThumbnailService({
    required VideoEngine engine,
    this.maxCacheBytes = 500 * 1024 * 1024,
    this.interJobDelay = const Duration(milliseconds: 300),
  });

  final int maxCacheBytes;
  final Duration interJobDelay;

  Future<String?> getCachedPath(String itemId) async => null;

  Future<String?> requestThumbnail(
    MediaItem item,
    ThumbnailUriResolver uriResolver,
  ) async =>
      null;

  void cancelPending(String itemId) {}

  Future<int> getCacheSizeBytes() async => 0;

  Future<void> deleteThumbnail(String itemId) async {}

  Future<void> deleteThumbnails(Iterable<String> itemIds) async {}

  Future<void> clearCache() async {}

  Future<void> dispose() async {}
}
