import 'dart:io';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'hls_downloader.dart';

/// Downloads a remote `.mp4` or `.m3u8` (AES-128 supported) video directly
/// into the user's public `Movies/SwipeNasPlayer` folder so it appears in
/// the system file manager, gallery, and the app's Local Library.
class LocalVideoDownloader {
  const LocalVideoDownloader._();

  static const MethodChannel _localMediaChannel =
      MethodChannel('dev.openswipe.swipe_nas_player/local_media');

  static Future<({String uri, String fileName, int sizeBytes})>
      downloadToPublicMovies({
    required String url,
    required String title,
    required bool isHls,
    Map<String, String> headers = const {},
    void Function(int receivedBytes, int totalBytes)? onProgress,
    bool Function()? isCancelled,
  }) async {
    final uri = Uri.parse(url);
    final safeBase = _sanitizeFileName(title.isEmpty ? 'video' : title);
    final stamp = DateTime.now().millisecondsSinceEpoch;

    final tmpDir = await getTemporaryDirectory();
    final tmpFile = File(p.join(tmpDir.path, 'dl_${safeBase}_$stamp.part'));
    final sink = tmpFile.openWrite();
    var written = 0;
    final headBytes = <int>[];

    void recordHead(List<int> chunk) {
      if (headBytes.length >= 16) return;
      final need = 16 - headBytes.length;
      headBytes.addAll(chunk.take(need));
    }

    try {
      if (isHls) {
        await for (final chunk in HlsSegmentStream.open(
          playlistUri: uri,
          headers: headers,
        )) {
          if (isCancelled?.call() == true) {
            throw StateError('已取消下载');
          }
          if (chunk.isEmpty) continue;
          recordHead(chunk);
          sink.add(chunk);
          written += chunk.length;
          onProgress?.call(written, 0);
        }
      } else {
        final client = http.Client();
        try {
          final req = http.Request('GET', uri)..headers.addAll(headers);
          final streamed = await client.send(req);
          if (streamed.statusCode >= 400) {
            throw StateError('视频下载失败 (HTTP ${streamed.statusCode})');
          }
          final totalBytes = streamed.contentLength ?? 0;
          await for (final chunk in streamed.stream) {
            if (isCancelled?.call() == true) {
              throw StateError('已取消下载');
            }
            if (chunk.isEmpty) continue;
            recordHead(chunk);
            sink.add(chunk);
            written += chunk.length;
            onProgress?.call(written, totalBytes);
          }
        } finally {
          client.close();
        }
      }
      await sink.flush();
      await sink.close();

      if (written == 0) {
        throw StateError('下载结果为空，未获取到视频数据');
      }

      final isMp4Container =
          !isHls || HlsSegmentStream.looksLikeMp4Box(headBytes);
      final ext = isMp4Container ? '.mp4' : '.ts';
      final mimeType = isMp4Container ? 'video/mp4' : 'video/mp2t';
      final fileName = '${safeBase}_$stamp$ext';

      if (Platform.isAndroid) {
        final savedPath = await _localMediaChannel.invokeMethod<String>(
          'saveVideoToMovies',
          {
            'tempPath': tmpFile.path,
            'displayName': fileName,
            'mimeType': mimeType,
          },
        );
        if (savedPath == null || savedPath.isEmpty) {
          throw StateError('写入系统 Movies/SwipeNasPlayer 目录失败');
        }
        return (uri: savedPath, fileName: fileName, sizeBytes: written);
      }

      final baseDir =
          await getDownloadsDirectory() ?? await getApplicationDocumentsDirectory();
      final outDir = Directory(p.join(baseDir.path, 'SwipeNasPlayer'));
      if (!await outDir.exists()) {
        await outDir.create(recursive: true);
      }
      final destFile = File(p.join(outDir.path, fileName));
      await tmpFile.copy(destFile.path);
      return (uri: destFile.path, fileName: fileName, sizeBytes: written);
    } finally {
      try {
        await sink.close();
      } catch (_) {}
      if (await tmpFile.exists()) {
        try {
          await tmpFile.delete();
        } catch (_) {}
      }
    }
  }

  static String _sanitizeFileName(String raw) {
    final cleaned = raw
        .replaceAll(RegExp(r'[\\/:*?"<>|\r\n]+'), '_')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned.isEmpty) return 'video';
    return cleaned.length > 48 ? cleaned.substring(0, 48).trim() : cleaned;
  }
}
