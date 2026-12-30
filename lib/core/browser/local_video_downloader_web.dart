import '../cache/network_cache_policy.dart';

/// Web stub for [LocalVideoDownloader].
class LocalVideoDownloader {
  const LocalVideoDownloader._();

  static Future<({String uri, String fileName, int sizeBytes})>
      downloadToPublicMovies({
    required String url,
    required String title,
    required bool isHls,
    String? taskId,
    Map<String, String> headers = const {},
    void Function(int receivedBytes, int totalBytes)? onProgress,
    void Function(DownloadProgressSnapshot snapshot)? onDetailedProgress,
    bool Function()? isCancelled,
    bool Function()? isPaused,
    int concurrency = 6,
    int multiThreadMinBytes = 2 * 1024 * 1024,
    bool saveToPhotos = true,
    bool savePrivately = false,
  }) async {
    throw UnsupportedError('Web 预览不支持下载到本地公共目录');
  }

  static Future<void> cleanupTaskArtifacts(String taskId) async {}
}
