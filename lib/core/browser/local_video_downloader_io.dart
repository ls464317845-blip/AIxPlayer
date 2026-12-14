import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../cache/network_cache_policy.dart';
import 'hls_downloader.dart';

/// Downloads a remote `.mp4` or `.m3u8` (AES-128 & fMP4 supported) video into
/// the user's public `Movies/SwipeNasPlayer` folder, with persistent `.part`
/// resume (HTTP `Range` for MP4 and segment-index checkpoint for HLS) and
/// automatic transient-error retries.
class LocalVideoDownloader {
  const LocalVideoDownloader._();

  static const MethodChannel _localMediaChannel =
      MethodChannel('dev.openswipe.swipe_nas_player/local_media');

  static const int _maxAutoRetries = 3;

  static Future<Directory> _downloadsWorkDir() async {
    final base = await getApplicationSupportDirectory();
    final dir = Directory(p.join(base.path, 'downloads'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  static String _safeTaskKey(String raw) {
    final cleaned = raw.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    return cleaned.isEmpty ? 'dl_task' : cleaned;
  }

  /// Removes any persisted `.part` and `.meta.json` artifacts for [taskId].
  static Future<void> cleanupTaskArtifacts(String taskId) async {
    try {
      final dir = await _downloadsWorkDir();
      final key = _safeTaskKey(taskId);
      final partFile = File(p.join(dir.path, '$key.part'));
      final metaFile = File(p.join(dir.path, '$key.meta.json'));
      if (await partFile.exists()) await partFile.delete();
      if (await metaFile.exists()) await metaFile.delete();
    } catch (_) {}
  }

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
    final uri = Uri.parse(url);
    final safeBase = _sanitizeFileName(title.isEmpty ? 'video' : title);
    final key = _safeTaskKey(taskId ?? 'dl_${safeBase}_${url.hashCode}');

    final workDir = await _downloadsWorkDir();
    final partFile = File(p.join(workDir.path, '$key.part'));
    final metaFile = File(p.join(workDir.path, '$key.meta.json'));

    var completedSegments = 0;
    var totalSegments = 0;
    var knownTotalBytes = 0;

    if (await metaFile.exists()) {
      try {
        final decoded = jsonDecode(await metaFile.readAsString());
        if (decoded is Map) {
          completedSegments = (decoded['completedSegments'] as num?)?.toInt() ?? 0;
          totalSegments = (decoded['totalSegments'] as num?)?.toInt() ?? 0;
          knownTotalBytes = (decoded['totalBytes'] as num?)?.toInt() ?? 0;
        }
      } catch (_) {}
    }

    var written = await partFile.exists() ? await partFile.length() : 0;
    if (written == 0) {
      completedSegments = 0;
    }
    final headBytes = <int>[];
    if (written > 0) {
      try {
        final raf = await partFile.open(mode: FileMode.read);
        final prefix = await raf.read(16);
        await raf.close();
        headBytes.addAll(prefix);
      } catch (_) {}
    }

    void recordHead(List<int> chunk) {
      if (headBytes.length >= 16) return;
      final need = 16 - headBytes.length;
      headBytes.addAll(chunk.take(need));
    }

    Future<void> saveMeta() async {
      try {
        await metaFile.writeAsString(
          jsonEncode({
            'url': url,
            'title': title,
            'isHls': isHls,
            'totalBytes': knownTotalBytes,
            'completedSegments': completedSegments,
            'totalSegments': totalSegments,
          }),
        );
      } catch (_) {}
    }

    void checkControlSignals() {
      if (isCancelled?.call() == true) {
        throw const DownloadCancelledException();
      }
      if (isPaused?.call() == true) {
        throw const DownloadPausedException();
      }
    }

    var attempt = 0;
    while (true) {
      IOSink? sink;
      try {
        checkControlSignals();
        if (isHls) {
          sink = partFile.openWrite(
            mode: written > 0 ? FileMode.append : FileMode.write,
          );
          await for (final chunk in HlsSegmentStream.open(
            playlistUri: uri,
            headers: headers,
            startSegmentIndex: completedSegments,
            onSegmentsParsed: (total) {
              totalSegments = total;
            },
            onSegmentCompleted: (doneIdx, total) {
              completedSegments = doneIdx;
              totalSegments = total;
              unawaited(saveMeta());
            },
          )) {
            checkControlSignals();
            if (chunk.isEmpty) continue;
            recordHead(chunk);
            sink.add(chunk);
            written += chunk.length;
            final estTotal = (totalSegments > 0 && completedSegments > 0)
                ? (written * totalSegments ~/ completedSegments)
                : knownTotalBytes;
            if (estTotal > 0) knownTotalBytes = estTotal;
            onProgress?.call(written, estTotal);
          }
          await sink.flush();
          await sink.close();
          sink = null;
          break;
        } else {
          final client = http.Client();
          try {
            final req = http.Request('GET', uri)..headers.addAll(headers);
            if (written > 0) {
              req.headers['Range'] = 'bytes=$written-';
            }
            final streamed = await client
                .send(req)
                .timeout(const Duration(seconds: 20));

            if (streamed.statusCode == 416 && written > 0) {
              // Range not satisfiable: either already complete or stale part.
              if (knownTotalBytes > 0 && written >= knownTotalBytes) {
                break;
              }
              written = 0;
              headBytes.clear();
              continue;
            }

            if (streamed.statusCode >= 400) {
              throw StateError('视频下载失败 (HTTP ${streamed.statusCode})');
            }

            final isPartial = streamed.statusCode == 206 && written > 0;
            if (!isPartial && written > 0) {
              // Server ignored Range header; restart from byte 0.
              written = 0;
              headBytes.clear();
            }

            final parsedTotal = _parseTotalBytes(
              streamed.headers,
              streamed.contentLength,
              isPartial ? written : 0,
            );
            if (parsedTotal > 0) {
              knownTotalBytes = parsedTotal;
            }
            await saveMeta();

            sink = partFile.openWrite(
              mode: isPartial ? FileMode.append : FileMode.write,
            );
            await for (final chunk in streamed.stream) {
              checkControlSignals();
              if (chunk.isEmpty) continue;
              recordHead(chunk);
              sink.add(chunk);
              written += chunk.length;
              onProgress?.call(written, knownTotalBytes);
            }
            await sink.flush();
            await sink.close();
            sink = null;
            break;
          } finally {
            client.close();
          }
        }
      } on DownloadCancelledException {
        try {
          await sink?.close();
        } catch (_) {}
        await cleanupTaskArtifacts(key);
        rethrow;
      } on DownloadPausedException {
        try {
          await sink?.flush();
          await sink?.close();
        } catch (_) {}
        await saveMeta();
        rethrow;
      } catch (e) {
        try {
          await sink?.flush();
          await sink?.close();
        } catch (_) {}
        await saveMeta();
        if (_isTransientError(e) && attempt < _maxAutoRetries) {
          attempt++;
          final delaySeconds = attempt * 2;
          for (var s = 0; s < delaySeconds * 4; s++) {
            await Future<void>.delayed(const Duration(milliseconds: 250));
            checkControlSignals();
          }
          continue;
        }
        rethrow;
      }
    }

    if (written == 0) {
      await cleanupTaskArtifacts(key);
      throw StateError('下载结果为空，未获取到视频数据');
    }

    final isMp4Container =
        !isHls || HlsSegmentStream.looksLikeMp4Box(headBytes);
    final ext = isMp4Container ? '.mp4' : '.ts';

    try {
      return await saveLocalFileToMovies(
        sourceFile: partFile,
        title: title,
        extensionHint: ext,
      );
    } finally {
      await cleanupTaskArtifacts(key);
    }
  }

  /// Copies [sourceFile] into the public `Movies/SwipeNasPlayer` directory
  /// (Android MediaStore) or the user's `Downloads/SwipeNasPlayer` folder on
  /// desktop platforms, returning the saved URI, file name, and byte size.
  static Future<({String uri, String fileName, int sizeBytes})>
      saveLocalFileToMovies({
    required File sourceFile,
    required String title,
    String? extensionHint,
  }) async {
    final sizeBytes = await sourceFile.length();
    if (sizeBytes <= 0) {
      throw StateError('文件为空，无法写入 Movies/SwipeNasPlayer');
    }
    final safeBase = _sanitizeFileName(title.isEmpty ? 'video' : title);
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final rawExt = (extensionHint ?? p.extension(sourceFile.path))
        .trim()
        .toLowerCase();
    final ext = rawExt.isEmpty
        ? '.mp4'
        : (rawExt.startsWith('.') ? rawExt : '.$rawExt');
    final mimeType = switch (ext) {
      '.ts' => 'video/mp2t',
      '.mkv' => 'video/x-matroska',
      '.webm' => 'video/webm',
      '.mov' => 'video/quicktime',
      _ => 'video/mp4',
    };
    final fileName = '${safeBase}_$stamp$ext';

    if (Platform.isAndroid) {
      final savedPath = await _localMediaChannel.invokeMethod<String>(
        'saveVideoToMovies',
        {
          'tempPath': sourceFile.path,
          'displayName': fileName,
          'mimeType': mimeType,
        },
      );
      if (savedPath == null || savedPath.isEmpty) {
        throw StateError('写入系统 Movies/SwipeNasPlayer 目录失败');
      }
      return (uri: savedPath, fileName: fileName, sizeBytes: sizeBytes);
    }

    final baseDir =
        await getDownloadsDirectory() ?? await getApplicationDocumentsDirectory();
    final outDir = Directory(p.join(baseDir.path, 'SwipeNasPlayer'));
    if (!await outDir.exists()) {
      await outDir.create(recursive: true);
    }
    final destFile = File(p.join(outDir.path, fileName));
    await sourceFile.copy(destFile.path);
    return (uri: destFile.path, fileName: fileName, sizeBytes: sizeBytes);
  }

  static int _parseTotalBytes(
    Map<String, String> headers,
    int? contentLength,
    int offset,
  ) {
    final contentRange = headers['content-range'] ?? headers['Content-Range'];
    if (contentRange != null) {
      final slashIdx = contentRange.lastIndexOf('/');
      if (slashIdx != -1) {
        final totalStr = contentRange.substring(slashIdx + 1).trim();
        final parsed = int.tryParse(totalStr);
        if (parsed != null && parsed > 0) return parsed;
      }
    }
    if (contentLength != null && contentLength > 0) {
      return offset + contentLength;
    }
    return 0;
  }

  static bool _isTransientError(Object error) {
    return error is SocketException ||
        error is HttpException ||
        error is http.ClientException ||
        error is TimeoutException;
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
