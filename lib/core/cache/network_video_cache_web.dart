import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/media_item.dart';
import 'network_cache_policy.dart';

/// Web no-op stub for [NetworkVideoCache] (browser streams directly).
class NetworkVideoCache {
  NetworkVideoCache({Object? overrideDirectory});

  final ValueNotifier<List<NetworkCacheTaskInfo>> tasksNotifier =
      ValueNotifier<List<NetworkCacheTaskInfo>>(const []);

  Future<void> Function(
    ({String uri, String fileName, int sizeBytes, String title}) res,
  )? onLocalDownloadCompleted;

  Future<void> remapLocalDownloads(Map<String, String> paths) async {}

  void upsertExternalTask(NetworkCacheTaskInfo info) {}

  bool isExternalTaskCancelled(String itemId) => false;

  bool isExternalTaskPaused(String itemId) => false;

  void pauseTask(String itemId) {}

  void pauseAutoCacheTasks({String? exceptItemId}) {}

  Future<void> resumeTask(String itemId) async {}

  Future<void> restorePersistedDownloads({
    Future<List<MediaItem>> Function()? loadKnownItems,
  }) async {}

  Future<({String uri, String fileName, int sizeBytes})?> enqueueLocalDownload({
    required String url,
    required String title,
    required bool isHls,
    Map<String, String> headers = const {},
    String? existingTaskId,
    String? originItemId,
    bool saveToPhotos = true,
    bool savePrivately = false,
  }) async =>
      null;

  void cancelTask(String itemId) {}

  void clearFinishedTasks({bool? isLocalDownload}) {}

  bool isOriginDownloading(String originItemId) => false;

  Future<Uri?> getDownloadedFileUri(String originItemId) async => null;

  Future<({String uri, String fileName, int sizeBytes})?>
      promoteCacheToDownload(
    String itemId, {
    String? title,
    bool saveToPhotos = true,
    bool savePrivately = false,
  }) async =>
          null;

  Future<({String uri, String fileName, int sizeBytes})?>
      enqueueNetworkItemDownload({
    required MediaItem item,
    Future<Stream<List<int>>?> Function()? openStream,
    bool saveToPhotos = true,
    bool savePrivately = false,
  }) async =>
          null;

  Future<String?> rangeCacheBasePath(String itemId) async => null;

  Future<String?> getCachedFilePath(
    String itemId, {
    Duration? maxAge,
  }) async =>
      null;

  Future<Uri?> getCachedFileUri(
    String itemId, {
    Duration? maxAge,
  }) async =>
      null;

  Future<void> cacheFromStream({
    required String itemId,
    String title = '',
    int expectedTotalBytes = 0,
    String extensionHint = '.mp4',
    CacheTriggerSource triggerSource = CacheTriggerSource.auto,
    required Future<Stream<List<int>>?> Function() openStream,
    Duration? maxAge,
    int? maxBytes,
  }) async {}

  Future<void> prune({Duration? maxAge, int? maxBytes}) async {}

  Future<({int bytes, int fileCount})> getCacheStats({
    Duration? maxAge,
  }) async =>
      (bytes: 0, fileCount: 0);

  Future<bool> removeCachedItem(String itemId) async => false;

  Future<Set<String>> filterCachedIds(
    Iterable<String> itemIds, {
    Duration? maxAge,
  }) async =>
      const <String>{};

  Future<void> clearCache() async {}
}
