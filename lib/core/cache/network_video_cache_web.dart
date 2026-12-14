import 'dart:async';

import 'package:flutter/foundation.dart';

import 'network_cache_policy.dart';

/// Web no-op stub for [NetworkVideoCache] (browser streams directly).
class NetworkVideoCache {
  NetworkVideoCache({Object? overrideDirectory});

  final ValueNotifier<List<NetworkCacheTaskInfo>> tasksNotifier =
      ValueNotifier<List<NetworkCacheTaskInfo>>(const []);

  void upsertExternalTask(NetworkCacheTaskInfo info) {}

  bool isExternalTaskCancelled(String itemId) => false;

  void cancelTask(String itemId) {}

  void clearFinishedTasks() {}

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
