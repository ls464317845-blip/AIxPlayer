import 'dart:async';
import 'dart:io';

import '../media_source.dart';

/// Streams a local file to a WebDAV endpoint via `dart:io` [HttpClient] `PUT`
/// without buffering the entire file in memory.
Future<int> streamPutLocalFileToWebDav({
  required Uri targetUri,
  required String localFilePath,
  required Map<String, String> headers,
  void Function(int sentBytes, int totalBytes)? onProgress,
  bool Function()? isCancelled,
}) async {
  final file = File(localFilePath);
  if (!await file.exists()) {
    throw FileSystemException('本地文件不存在', localFilePath);
  }
  final totalBytes = await file.length();
  final client = HttpClient()
    ..connectionTimeout = const Duration(seconds: 15);
  try {
    final req = await client.openUrl('PUT', targetUri);
    req.followRedirects = true;
    req.maxRedirects = 5;
    req.contentLength = totalBytes;
    headers.forEach((key, value) {
      req.headers.set(key, value);
    });
    req.headers.set(HttpHeaders.contentTypeHeader, 'application/octet-stream');

    var sent = 0;
    onProgress?.call(0, totalBytes);

    final raf = await file.open(mode: FileMode.read);
    const chunkSize = 128 * 1024;
    try {
      while (sent < totalBytes) {
        if (isCancelled?.call() == true) {
          req.abort();
          throw const UploadCancelledException();
        }
        final remaining = totalBytes - sent;
        final toRead = remaining < chunkSize ? remaining : chunkSize;
        final chunk = await raf.read(toRead);
        if (chunk.isEmpty) break;
        req.add(chunk);
        // Back-pressure periodically so memory stays flat on slow links.
        if (sent % (1024 * 1024) == 0) {
          await req.flush();
        }
        sent += chunk.length;
        onProgress?.call(sent, totalBytes);
      }
    } finally {
      await raf.close();
    }

    if (isCancelled?.call() == true) {
      req.abort();
      throw const UploadCancelledException();
    }

    final resp = await req.close().timeout(const Duration(seconds: 60));
    await resp.drain<void>();
    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      throw StateError('WebDAV PUT 上传失败 (HTTP ${resp.statusCode})');
    }
    return totalBytes;
  } finally {
    client.close(force: true);
  }
}
