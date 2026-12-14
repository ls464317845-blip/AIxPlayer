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
    bool Function()? isCancelled,
    bool Function()? isPaused,
  }) async {
    throw UnsupportedError('Web 预览不支持下载到本地公共目录');
  }

  static Future<void> cleanupTaskArtifacts(String taskId) async {}
}
