/// Web stub for WebDAV streaming upload.
Future<int> streamPutLocalFileToWebDav({
  required Uri targetUri,
  required String localFilePath,
  required Map<String, String> headers,
  void Function(int sentBytes, int totalBytes)? onProgress,
  bool Function()? isCancelled,
}) async {
  throw UnsupportedError('Web 预览模式不支持上传本地文件到 WebDAV');
}
