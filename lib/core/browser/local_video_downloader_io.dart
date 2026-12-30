import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../cache/network_cache_policy.dart';
import 'hls_downloader.dart';
import 'ts_timestamp_normalizer.dart';

/// Downloads a remote `.mp4` or `.m3u8` (AES-128 & fMP4 supported) video into
/// the user's public `Movies/AIxPlayer` folder with:
/// - Multi-threaded concurrent HLS segment pool (`downloads/<taskKey>_segs/`)
///   and arbitrary-segment checkpoint resume (`completedIndices` in `meta.json`).
/// - Multi-threaded HTTP `Range` segmented download for MP4/direct videos
///   (`>= 2 MB` when server supports `Accept-Ranges: bytes`), with per-segment
///   byte-offset resume and graceful fallback to single-stream resume.
/// - Real-time speed (`speedBytesPerSec`) and `List<double> segmentProgress`
///   reporting.
class LocalVideoDownloader {
  const LocalVideoDownloader._();

  static const MethodChannel _localMediaChannel =
      MethodChannel('dev.aixplayer.app/local_media');

  static const int _maxAutoRetries = 3;
  static const int defaultConcurrency = 6;
  static const int defaultMultiThreadMinBytes = 2 * 1024 * 1024;

  static Future<Directory> _downloadsWorkDir({Directory? override}) async {
    if (override != null) {
      if (!await override.exists()) {
        await override.create(recursive: true);
      }
      return override;
    }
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

  /// Removes any persisted `.part`, `.meta.json`, and `_segs/` artifacts for [taskId].
  static Future<void> cleanupTaskArtifacts(
    String taskId, {
    Directory? workDirOverride,
  }) async {
    try {
      final dir = await _downloadsWorkDir(override: workDirOverride);
      final key = _safeTaskKey(taskId);
      final partFile = File(p.join(dir.path, '$key.part'));
      final metaFile = File(p.join(dir.path, '$key.meta.json'));
      final segsDir = Directory(p.join(dir.path, '${key}_segs'));
      if (await partFile.exists()) await partFile.delete();
      if (await metaFile.exists()) await metaFile.delete();
      if (await segsDir.exists()) await segsDir.delete(recursive: true);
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
    void Function(DownloadProgressSnapshot snapshot)? onDetailedProgress,
    bool Function()? isCancelled,
    bool Function()? isPaused,
    int concurrency = defaultConcurrency,
    int multiThreadMinBytes = defaultMultiThreadMinBytes,
    bool saveToPhotos = true,
    bool savePrivately = false,
    Directory? workDirOverride,
    http.Client? httpClient,
    Future<({String uri, String fileName, int sizeBytes})> Function(
      File mergedFile,
      String title,
      String ext,
    )? onSaveFileOverride,
  }) async {
    final uri = Uri.parse(url);
    final safeBase = _sanitizeFileName(title.isEmpty ? 'video' : title);
    final key = _safeTaskKey(taskId ?? 'dl_${safeBase}_${url.hashCode}');
    final workDir = await _downloadsWorkDir(override: workDirOverride);

    void checkControlSignals() {
      if (isCancelled?.call() == true) {
        throw const DownloadCancelledException();
      }
      if (isPaused?.call() == true) {
        throw const DownloadPausedException();
      }
    }

    void emitProgress({
      required int receivedBytes,
      required int totalBytes,
      required double speedBytesPerSec,
      required List<double> segmentProgress,
    }) {
      onProgress?.call(receivedBytes, totalBytes);
      onDetailedProgress?.call(
        DownloadProgressSnapshot(
          receivedBytes: receivedBytes,
          totalBytes: totalBytes,
          speedBytesPerSec: speedBytesPerSec,
          segmentProgress: segmentProgress,
        ),
      );
    }

    Future<({String uri, String fileName, int sizeBytes})> finalizeFile(
      File sourceFile,
      String ext,
    ) async {
      final res = onSaveFileOverride != null
          ? await onSaveFileOverride(sourceFile, title, ext)
          : await saveLocalFileToMovies(
              sourceFile: sourceFile,
              title: title,
              extensionHint: ext,
              saveToPhotos: saveToPhotos,
              savePrivately: savePrivately,
            );
      await cleanupTaskArtifacts(key, workDirOverride: workDirOverride);
      return res;
    }

    if (isHls) {
      final merged = await _downloadHlsMultiThreaded(
        uri: uri,
        url: url,
        title: title,
        key: key,
        workDir: workDir,
        headers: headers,
        concurrency: concurrency,
        httpClient: httpClient,
        checkControlSignals: checkControlSignals,
        isCancelled: isCancelled,
        isPaused: isPaused,
        emitProgress: emitProgress,
      );
      return finalizeFile(merged.file, merged.ext);
    }

    // Direct video: probe Range support or resume existing multi-thread MP4 task.
    final segsDir = Directory(p.join(workDir.path, '${key}_segs'));
    final segsMetaFile = File(p.join(segsDir.path, 'meta.json'));
    final partFile = File(p.join(workDir.path, '$key.part'));

    var useMultiThread = false;
    int probedTotalBytes = 0;

    if (await segsMetaFile.exists()) {
      try {
        final decoded = jsonDecode(await segsMetaFile.readAsString());
        if (decoded is Map && decoded['mode'] == 'mp4_range') {
          probedTotalBytes = (decoded['totalBytes'] as num?)?.toInt() ?? 0;
          if (probedTotalBytes > 0) {
            useMultiThread = true;
          }
        }
      } catch (_) {}
    } else if (!await partFile.exists() || await partFile.length() == 0) {
      checkControlSignals();
      final probe = await _probeDirectRangeSupport(
        uri: uri,
        headers: headers,
        httpClient: httpClient,
      );
      if (probe.acceptsRanges && probe.totalBytes >= multiThreadMinBytes) {
        useMultiThread = true;
        probedTotalBytes = probe.totalBytes;
      }
    }

    if (useMultiThread) {
      try {
        final merged = await _downloadMp4MultiThreaded(
          uri: uri,
          url: url,
          title: title,
          key: key,
          workDir: workDir,
          totalBytes: probedTotalBytes,
          headers: headers,
          concurrency: concurrency,
          httpClient: httpClient,
          checkControlSignals: checkControlSignals,
          isCancelled: isCancelled,
          isPaused: isPaused,
          emitProgress: emitProgress,
        );
        return finalizeFile(merged.file, merged.ext);
      } on _RangeNotSupportedFallbackException {
        // Server claimed Accept-Ranges on HEAD but returned 200 on ranged GET.
        if (await segsDir.exists()) {
          try {
            await segsDir.delete(recursive: true);
          } catch (_) {}
        }
      }
    }

    // Single-stream fallback with Range resume.
    final single = await _downloadDirectSingleStream(
      uri: uri,
      url: url,
      title: title,
      key: key,
      workDir: workDir,
      headers: headers,
      httpClient: httpClient,
      checkControlSignals: checkControlSignals,
      emitProgress: emitProgress,
    );
    return finalizeFile(single.file, single.ext);
  }

  /// Multi-threaded HLS downloader writing per-segment files and `meta.json`
  /// inside `downloads/<key>_segs/`, then merging sequentially on completion.
  static Future<({File file, String ext})> _downloadHlsMultiThreaded({
    required Uri uri,
    required String url,
    required String title,
    required String key,
    required Directory workDir,
    required Map<String, String> headers,
    required int concurrency,
    required http.Client? httpClient,
    required void Function() checkControlSignals,
    required bool Function()? isCancelled,
    required bool Function()? isPaused,
    required void Function({
      required int receivedBytes,
      required int totalBytes,
      required double speedBytesPerSec,
      required List<double> segmentProgress,
    }) emitProgress,
  }) async {
    final segsDir = Directory(p.join(workDir.path, '${key}_segs'));
    if (!await segsDir.exists()) {
      await segsDir.create(recursive: true);
    }
    final metaFile = File(p.join(segsDir.path, 'meta.json'));

    String segFileName(int idx) => 'seg_${idx.toString().padLeft(6, '0')}.bin';
    String mapFileName(String mapKey) =>
        'map_${sha256.convert(utf8.encode(mapKey)).toString().substring(0, 16)}.bin';

    // Load persisted checkpoint & reconcile with actual segment files on disk.
    final completedIndices = <int>{};
    final savedMapKeys = <String>{};
    var knownTotalBytes = 0;
    var totalSegments = 0;
    var initialBytes = 0;

    if (await metaFile.exists()) {
      try {
        final decoded = jsonDecode(await metaFile.readAsString());
        if (decoded is Map) {
          totalSegments = (decoded['totalSegments'] as num?)?.toInt() ?? 0;
          knownTotalBytes = (decoded['totalBytes'] as num?)?.toInt() ?? 0;
          final rawDone = decoded['completedIndices'];
          if (rawDone is List) {
            for (final v in rawDone) {
              if (v is num) completedIndices.add(v.toInt());
            }
          }
          final rawMaps = decoded['savedMapKeys'];
          if (rawMaps is List) {
            for (final v in rawMaps) {
              if (v is String && v.isNotEmpty) savedMapKeys.add(v);
            }
          }
        }
      } catch (_) {}
    }

    // Verify existing segment files on disk (handles force-kill before meta flush).
    final verifiedDone = <int>{};
    await for (final entity in segsDir.list(followLinks: false)) {
      if (entity is! File) continue;
      final name = p.basename(entity.path);
      final match = RegExp(r'^seg_(\d+)\.bin$').firstMatch(name);
      if (match == null) continue;
      final idx = int.tryParse(match.group(1)!);
      if (idx == null) continue;
      final len = await entity.length();
      if (len > 0) {
        verifiedDone.add(idx);
        initialBytes += len;
      }
    }
    completedIndices
      ..clear()
      ..addAll(verifiedDone);

    // Filter savedMapKeys to those whose files actually exist.
    final verifiedMaps = <String>{};
    for (final mk in savedMapKeys) {
      final f = File(p.join(segsDir.path, mapFileName(mk)));
      if (await f.exists() && await f.length() > 0) {
        verifiedMaps.add(mk);
      }
    }

    Future<void> metaWriteChain = Future<void>.value();
    Future<void> saveMeta({
      required Set<int> doneSet,
      required int totalSegs,
      required int receivedBytes,
      required int totalBytes,
    }) {
      metaWriteChain = metaWriteChain.then((_) async {
        try {
          if (!await segsDir.exists()) return;
          final sortedDone = doneSet.toList()..sort();
          final payload = jsonEncode({
            'mode': 'hls',
            'url': url,
            'title': title,
            'totalSegments': totalSegs,
            'completedIndices': sortedDone,
            'savedMapKeys': verifiedMaps.toList(growable: false),
            'receivedBytes': receivedBytes,
            'totalBytes': totalBytes,
          });
          final tmp = File(p.join(segsDir.path, 'meta.json.tmp'));
          await tmp.writeAsString(payload);
          await tmp.rename(metaFile.path);
        } catch (_) {}
      });
      return metaWriteChain;
    }

    var latestCompleted = Set<int>.from(completedIndices);
    var latestReceived = initialBytes;
    var latestTotal = knownTotalBytes;
    var attempt = 0;
    late HlsConcurrentDownloadResult result;

    while (true) {
      try {
        checkControlSignals();
        result = await HlsConcurrentDownloader.download(
          playlistUri: uri,
          headers: headers,
          httpClient: httpClient,
          concurrency: concurrency,
          alreadyCompletedIndices: latestCompleted,
          initialBytesDownloaded: latestReceived,
          alreadySavedMapKeys: verifiedMaps,
          isCancelled: isCancelled,
          isPaused: isPaused,
          onPlaylistResolved: (segs, _) {
            totalSegments = segs.length;
          },
          onInitMapData: (mapKey, bytes) async {
            final target = File(p.join(segsDir.path, mapFileName(mapKey)));
            final tmp = File('${target.path}.tmp');
            await tmp.writeAsBytes(bytes, flush: true);
            await tmp.rename(target.path);
            verifiedMaps.add(mapKey);
          },
          onSegmentData: (idx, bytes) async {
            final target = File(p.join(segsDir.path, segFileName(idx)));
            final tmp = File('${target.path}.tmp');
            await tmp.writeAsBytes(bytes, flush: true);
            await tmp.rename(target.path);
          },
          onProgress: ({
            required int receivedBytes,
            required int totalBytes,
            required Set<int> completedIndices,
            required int totalSegments,
            required double speedBytesPerSec,
            required List<double> segmentProgress,
          }) {
            latestCompleted = Set<int>.from(completedIndices);
            latestReceived = receivedBytes;
            if (totalBytes > 0) latestTotal = totalBytes;
            unawaited(
              saveMeta(
                doneSet: latestCompleted,
                totalSegs: totalSegments,
                receivedBytes: latestReceived,
                totalBytes: latestTotal,
              ),
            );
            emitProgress(
              receivedBytes: receivedBytes,
              totalBytes: latestTotal,
              speedBytesPerSec: speedBytesPerSec,
              segmentProgress: segmentProgress,
            );
          },
        );
        await metaWriteChain;
        break;
      } on DownloadCancelledException {
        await metaWriteChain;
        await cleanupTaskArtifacts(key, workDirOverride: workDir);
        rethrow;
      } on DownloadPausedException {
        await saveMeta(
          doneSet: latestCompleted,
          totalSegs: totalSegments,
          receivedBytes: latestReceived,
          totalBytes: latestTotal,
        );
        rethrow;
      } catch (e) {
        await saveMeta(
          doneSet: latestCompleted,
          totalSegs: totalSegments,
          receivedBytes: latestReceived,
          totalBytes: latestTotal,
        );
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

    // Sequentially merge all init maps & decrypted segments into <key>.part.
    final mergedFile = File(p.join(workDir.path, '$key.part'));
    final headBytes = <int>[];
    var written = 0;
    final tsNormalizer = result.hasInitMap ? null : TsTimestampNormalizer();
    final sink = mergedFile.openWrite(mode: FileMode.write);
    try {
      String? lastMapKey;
      for (var idx = 0; idx < result.segments.length; idx++) {
        checkControlSignals();
        final seg = result.segments[idx];
        final mk = seg.mapKey;
        if (mk != null && mk != lastMapKey) {
          final mapFile = File(p.join(segsDir.path, mapFileName(mk)));
          if (await mapFile.exists()) {
            await for (final chunk in mapFile.openRead()) {
              if (headBytes.length < 16) {
                headBytes.addAll(chunk.take(16 - headBytes.length));
              }
              sink.add(chunk);
              written += chunk.length;
            }
          }
          lastMapKey = mk;
        }
        final segFile = File(p.join(segsDir.path, segFileName(idx)));
        if (await segFile.exists()) {
          if (tsNormalizer != null && seg.isDiscontinuity) {
            tsNormalizer.beginDiscontinuity();
          }
          await for (final chunk in segFile.openRead()) {
            final data = tsNormalizer == null ? chunk : tsNormalizer.process(chunk);
            if (data.isEmpty) continue;
            if (headBytes.length < 16) {
              headBytes.addAll(data.take(16 - headBytes.length));
            }
            sink.add(data);
            written += data.length;
          }
        }
      }
      if (tsNormalizer != null) {
        final tail = tsNormalizer.flush();
        if (tail.isNotEmpty) {
          sink.add(tail);
          written += tail.length;
        }
      }
      await sink.flush();
    } finally {
      await sink.close();
    }

    if (written == 0) {
      await cleanupTaskArtifacts(key, workDirOverride: workDir);
      throw StateError('下载结果为空，未获取到视频数据');
    }

    final isMp4Container =
        result.hasInitMap || HlsSegmentStream.looksLikeMp4Box(headBytes);
    final ext = isMp4Container ? '.mp4' : '.ts';
    return (file: mergedFile, ext: ext);
  }

  /// Probes whether a direct URL supports HTTP `Range: bytes=...` and returns
  /// its total content length.
  static Future<({bool acceptsRanges, int totalBytes})>
      _probeDirectRangeSupport({
    required Uri uri,
    required Map<String, String> headers,
    required http.Client? httpClient,
  }) async {
    final client = httpClient ?? http.Client();
    try {
      try {
        final headResp = await client
            .head(uri, headers: headers)
            .timeout(const Duration(seconds: 10));
        if (headResp.statusCode >= 200 && headResp.statusCode < 400) {
          final acceptRanges = (headResp.headers['accept-ranges'] ??
                  headResp.headers['Accept-Ranges'] ??
                  '')
              .toLowerCase();
          final rawLen = headResp.headers['content-length'] ??
              headResp.headers['Content-Length'];
          final len = int.tryParse(rawLen?.trim() ?? '') ?? 0;
          if (acceptRanges.contains('bytes') && len > 0) {
            return (acceptsRanges: true, totalBytes: len);
          }
        }
      } catch (_) {}

      // Fallback probe: 1-byte Range GET to reliably detect Range support.
      try {
        final req = http.Request('GET', uri)
          ..headers.addAll(headers)
          ..headers['Range'] = 'bytes=0-0';
        final streamed =
            await client.send(req).timeout(const Duration(seconds: 10));
        try {
          if (streamed.statusCode == 206) {
            final total = _parseTotalBytes(streamed.headers, null, 0);
            if (total > 0) {
              return (acceptsRanges: true, totalBytes: total);
            }
          }
          return (
            acceptsRanges: false,
            totalBytes: streamed.contentLength ?? 0,
          );
        } finally {
          unawaited(streamed.stream.drain<void>().catchError((_) {}));
        }
      } catch (_) {}

      return (acceptsRanges: false, totalBytes: 0);
    } finally {
      if (httpClient == null) client.close();
    }
  }

  /// Multi-threaded HTTP Range downloader splitting a direct file into
  /// concurrent byte ranges persisted in `downloads/<key>_segs/range_<i>.part`.
  static Future<({File file, String ext})> _downloadMp4MultiThreaded({
    required Uri uri,
    required String url,
    required String title,
    required String key,
    required Directory workDir,
    required int totalBytes,
    required Map<String, String> headers,
    required int concurrency,
    required http.Client? httpClient,
    required void Function() checkControlSignals,
    required bool Function()? isCancelled,
    required bool Function()? isPaused,
    required void Function({
      required int receivedBytes,
      required int totalBytes,
      required double speedBytesPerSec,
      required List<double> segmentProgress,
    }) emitProgress,
  }) async {
    final segsDir = Directory(p.join(workDir.path, '${key}_segs'));
    if (!await segsDir.exists()) {
      await segsDir.create(recursive: true);
    }
    final metaFile = File(p.join(segsDir.path, 'meta.json'));

    final threadCount = math.max(
      2,
      math.min(concurrency.clamp(2, 8), math.max(2, totalBytes ~/ 1024)),
    );

    final ranges = <_ByteRangeSegment>[];
    if (await metaFile.exists()) {
      try {
        final decoded = jsonDecode(await metaFile.readAsString());
        if (decoded is Map &&
            decoded['mode'] == 'mp4_range' &&
            (decoded['totalBytes'] as num?)?.toInt() == totalBytes &&
            decoded['ranges'] is List) {
          for (final raw in (decoded['ranges'] as List).whereType<Map>()) {
            ranges.add(
              _ByteRangeSegment(
                index: (raw['index'] as num).toInt(),
                start: (raw['start'] as num).toInt(),
                end: (raw['end'] as num).toInt(),
              ),
            );
          }
        }
      } catch (_) {}
    }

    if (ranges.isEmpty) {
      final chunkSize = (totalBytes + threadCount - 1) ~/ threadCount;
      var cursor = 0;
      var idx = 0;
      while (cursor < totalBytes) {
        final end = math.min(totalBytes - 1, cursor + chunkSize - 1);
        ranges.add(_ByteRangeSegment(index: idx, start: cursor, end: end));
        cursor = end + 1;
        idx++;
      }
    }

    File rangeFile(int index) => File(p.join(segsDir.path, 'range_$index.part'));

    // Reconcile per-range received bytes with actual range_<i>.part file lengths.
    for (final r in ranges) {
      final f = rangeFile(r.index);
      if (await f.exists()) {
        final len = await f.length();
        if (len > r.length) {
          await f.delete();
          r.received = 0;
        } else {
          r.received = len;
        }
      } else {
        r.received = 0;
      }
    }

    Future<void> metaWriteChain = Future<void>.value();
    Future<void> saveMeta() {
      metaWriteChain = metaWriteChain.then((_) async {
        try {
          if (!await segsDir.exists()) return;
          final payload = jsonEncode({
            'mode': 'mp4_range',
            'url': url,
            'title': title,
            'totalBytes': totalBytes,
            'ranges': ranges
                .map(
                  (r) => {
                    'index': r.index,
                    'start': r.start,
                    'end': r.end,
                    'received': r.received,
                  },
                )
                .toList(growable: false),
          });
          final tmp = File(p.join(segsDir.path, 'meta.json.tmp'));
          await tmp.writeAsString(payload);
          await tmp.rename(metaFile.path);
        } catch (_) {}
      });
      return metaWriteChain;
    }

    await saveMeta();

    int totalReceived() => ranges.fold<int>(0, (sum, r) => sum + r.received);
    List<double> buildRangeProgress() => ranges
        .map((r) => r.length > 0 ? (r.received / r.length).clamp(0.0, 1.0) : 1.0)
        .toList(growable: false);

    final speedTracker = DownloadSpeedTracker();
    var lastProgressMs = 0;
    var lastMetaMs = 0;

    void reportProgress({bool force = false}) {
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      if (!force && nowMs - lastProgressMs < 180) return;
      lastProgressMs = nowMs;
      emitProgress(
        receivedBytes: totalReceived(),
        totalBytes: totalBytes,
        speedBytesPerSec: speedTracker.currentSpeed(nowMs: nowMs),
        segmentProgress: buildRangeProgress(),
      );
      if (nowMs - lastMetaMs >= 1000) {
        lastMetaMs = nowMs;
        unawaited(saveMeta());
      }
    }

    // Emit initial restored state if resuming.
    if (totalReceived() > 0) {
      reportProgress(force: true);
    }

    final client = httpClient ?? http.Client();
    Object? controlError;
    Object? fatalError;

    try {
      Future<void> downloadRange(_ByteRangeSegment seg) async {
        var attempt = 0;
        while (seg.received < seg.length) {
          if (controlError != null || fatalError != null) return;
          if (isCancelled?.call() == true) {
            controlError = const DownloadCancelledException();
            return;
          }
          if (isPaused?.call() == true) {
            controlError = const DownloadPausedException();
            return;
          }

          IOSink? sink;
          try {
            final currentOffset = seg.start + seg.received;
            final req = http.Request('GET', uri)
              ..headers.addAll(headers)
              ..headers['Range'] = 'bytes=$currentOffset-${seg.end}';
            final streamed =
                await client.send(req).timeout(const Duration(seconds: 20));

            if (streamed.statusCode == 200) {
              unawaited(streamed.stream.drain<void>().catchError((_) {}));
              fatalError ??= const _RangeNotSupportedFallbackException();
              return;
            }
            if (streamed.statusCode != 206) {
              unawaited(streamed.stream.drain<void>().catchError((_) {}));
              throw StateError(
                '分段 #${seg.index} 下载失败 (HTTP ${streamed.statusCode})',
              );
            }

            final f = rangeFile(seg.index);
            sink = f.openWrite(
              mode: seg.received > 0 ? FileMode.append : FileMode.write,
            );
            final expectedRemaining = seg.length - seg.received;
            var writtenThisResp = 0;

            await for (final chunk in streamed.stream) {
              if (controlError != null || fatalError != null) break;
              if (isCancelled?.call() == true) {
                controlError = const DownloadCancelledException();
                break;
              }
              if (isPaused?.call() == true) {
                controlError = const DownloadPausedException();
                break;
              }
              if (chunk.isEmpty) continue;
              final remaining = expectedRemaining - writtenThisResp;
              if (remaining <= 0) break;
              final slice = chunk.length <= remaining
                  ? chunk
                  : chunk.sublist(0, remaining);
              sink.add(slice);
              writtenThisResp += slice.length;
              seg.received += slice.length;
              speedTracker.record(slice.length);
              reportProgress();
            }

            await sink.flush();
            await sink.close();
            sink = null;
          } catch (e) {
            try {
              await sink?.flush();
              await sink?.close();
            } catch (_) {}
            if (controlError != null) return;
            if (_isTransientError(e) && attempt < _maxAutoRetries) {
              attempt++;
              await Future<void>.delayed(Duration(seconds: attempt * 2));
              continue;
            }
            fatalError ??= e;
            return;
          }
        }
      }

      await Future.wait(ranges.map(downloadRange));
      await saveMeta();

      if (controlError is DownloadCancelledException) {
        await cleanupTaskArtifacts(key, workDirOverride: workDir);
        throw controlError!;
      }
      if (controlError is DownloadPausedException) {
        throw controlError!;
      }
      if (fatalError != null) {
        throw fatalError!;
      }
      reportProgress(force: true);
    } finally {
      if (httpClient == null) client.close();
    }

    // Merge all range files sequentially into <key>.part.
    final mergedFile = File(p.join(workDir.path, '$key.part'));
    final sink = mergedFile.openWrite(mode: FileMode.write);
    var mergedBytes = 0;
    try {
      for (final r in ranges) {
        checkControlSignals();
        final f = rangeFile(r.index);
        await for (final chunk in f.openRead()) {
          sink.add(chunk);
          mergedBytes += chunk.length;
        }
      }
      await sink.flush();
    } finally {
      await sink.close();
    }

    if (mergedBytes == 0) {
      await cleanupTaskArtifacts(key, workDirOverride: workDir);
      throw StateError('下载结果为空，未获取到视频数据');
    }

    return (file: mergedFile, ext: _inferDirectVideoExt(uri));
  }

  /// Single-stream direct download fallback with HTTP `Range` resume.
  static Future<({File file, String ext})> _downloadDirectSingleStream({
    required Uri uri,
    required String url,
    required String title,
    required String key,
    required Directory workDir,
    required Map<String, String> headers,
    required http.Client? httpClient,
    required void Function() checkControlSignals,
    required void Function({
      required int receivedBytes,
      required int totalBytes,
      required double speedBytesPerSec,
      required List<double> segmentProgress,
    }) emitProgress,
  }) async {
    final partFile = File(p.join(workDir.path, '$key.part'));
    final metaFile = File(p.join(workDir.path, '$key.meta.json'));

    var knownTotalBytes = 0;
    if (await metaFile.exists()) {
      try {
        final decoded = jsonDecode(await metaFile.readAsString());
        if (decoded is Map) {
          knownTotalBytes = (decoded['totalBytes'] as num?)?.toInt() ?? 0;
        }
      } catch (_) {}
    }

    var written = await partFile.exists() ? await partFile.length() : 0;
    final speedTracker = DownloadSpeedTracker();

    Future<void> saveMeta() async {
      try {
        await metaFile.writeAsString(
          jsonEncode({
            'url': url,
            'title': title,
            'isHls': false,
            'totalBytes': knownTotalBytes,
          }),
        );
      } catch (_) {}
    }

    var attempt = 0;
    while (true) {
      IOSink? sink;
      final client = httpClient ?? http.Client();
      try {
        checkControlSignals();
        final req = http.Request('GET', uri)..headers.addAll(headers);
        if (written > 0) {
          req.headers['Range'] = 'bytes=$written-';
        }
        final streamed =
            await client.send(req).timeout(const Duration(seconds: 20));

        if (streamed.statusCode == 416 && written > 0) {
          unawaited(streamed.stream.drain<void>().catchError((_) {}));
          if (knownTotalBytes > 0 && written >= knownTotalBytes) {
            break;
          }
          written = 0;
          continue;
        }

        if (streamed.statusCode >= 400) {
          unawaited(streamed.stream.drain<void>().catchError((_) {}));
          throw StateError('视频下载失败 (HTTP ${streamed.statusCode})');
        }

        final isPartial = streamed.statusCode == 206 && written > 0;
        if (!isPartial && written > 0) {
          written = 0;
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
          sink.add(chunk);
          written += chunk.length;
          final speed = speedTracker.record(chunk.length);
          final ratio = knownTotalBytes > 0
              ? (written / knownTotalBytes).clamp(0.0, 1.0)
              : 0.0;
          emitProgress(
            receivedBytes: written,
            totalBytes: knownTotalBytes,
            speedBytesPerSec: speed,
            segmentProgress: knownTotalBytes > 0 ? [ratio] : const [],
          );
        }
        await sink.flush();
        await sink.close();
        sink = null;
        break;
      } on DownloadCancelledException {
        try {
          await sink?.close();
        } catch (_) {}
        await cleanupTaskArtifacts(key, workDirOverride: workDir);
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
      } finally {
        if (httpClient == null) client.close();
      }
    }

    if (written == 0) {
      await cleanupTaskArtifacts(key, workDirOverride: workDir);
      throw StateError('下载结果为空，未获取到视频数据');
    }

    return (file: partFile, ext: _inferDirectVideoExt(uri));
  }

  static String _inferDirectVideoExt(Uri uri) {
    final ext = p.extension(uri.path).toLowerCase();
    return switch (ext) {
      '.mp4' || '.webm' || '.mov' || '.mkv' || '.m4v' || '.ts' => ext,
      _ => '.mp4',
    };
  }

  /// Copies [sourceFile] into the public `Movies/AIxPlayer` directory
  /// (Android MediaStore) or the user's `Downloads/AIxPlayer` folder on
  /// desktop platforms, returning the saved URI, file name, and byte size.
  static Future<({String uri, String fileName, int sizeBytes})>
      saveLocalFileToMovies({
    required File sourceFile,
    required String title,
    String? extensionHint,
    bool saveToPhotos = true,
    bool savePrivately = false,
  }) async {
    final sizeBytes = await sourceFile.length();
    if (sizeBytes <= 0) {
      throw StateError('文件为空，无法写入 Movies/AIxPlayer');
    }
    final safeBase = _sanitizeFileName(title.isEmpty ? 'video' : title);
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final rawExt = (extensionHint ?? p.extension(sourceFile.path))
        .trim()
        .toLowerCase();
    var ext = rawExt.isEmpty
        ? '.mp4'
        : (rawExt.startsWith('.') ? rawExt : '.$rawExt');

    File effectiveSource = sourceFile;
    File? tempRemuxedFile;
    if (Platform.isAndroid && ext == '.ts') {
      final candidate = File('${sourceFile.path}.remux.mp4');
      try {
        final ok = await _localMediaChannel.invokeMethod<bool>(
          'remuxTsToMp4',
          {
            'inputPath': sourceFile.path,
            'outputPath': candidate.path,
          },
        );
        if (ok == true && await candidate.exists() && await candidate.length() > 0) {
          effectiveSource = candidate;
          tempRemuxedFile = candidate;
          ext = '.mp4';
        } else if (await candidate.exists()) {
          await candidate.delete();
        }
      } catch (_) {
        try {
          if (await candidate.exists()) await candidate.delete();
        } catch (_) {}
      }
    }

    final finalSizeBytes = await effectiveSource.length();
    final mimeType = switch (ext) {
      '.ts' => 'video/mp2t',
      '.mkv' => 'video/x-matroska',
      '.webm' => 'video/webm',
      '.mov' => 'video/quicktime',
      _ => 'video/mp4',
    };
    final fileName = '${safeBase}_$stamp$ext';

    try {
      if (Platform.isAndroid) {
        final savedPath = await _localMediaChannel.invokeMethod<String>(
          'saveVideoToMovies',
          {
            'tempPath': effectiveSource.path,
            'displayName': fileName,
            'mimeType': mimeType,
          },
        );
        if (savedPath == null || savedPath.isEmpty) {
          throw StateError('写入系统 Movies/AIxPlayer 目录失败');
        }
        return (uri: savedPath, fileName: fileName, sizeBytes: finalSizeBytes);
      }

      if (Platform.isIOS) {
        if (savePrivately) {
          final root = await getApplicationSupportDirectory();
          final dir = Directory(p.join(root.path, 'PrivateMedia', '私密下载'));
          await dir.create(recursive: true);
          final target = File(p.join(dir.path, fileName));
          final stage = await dir.createTemp('.incoming-');
          try {
            final copy = await effectiveSource.copy(p.join(stage.path, 'video.part'));
            if (await copy.length() != finalSizeBytes || await target.exists()) {
              throw StateError('私密下载写入失败或文件重名');
            }
            await copy.rename(target.path);
          } finally {
            await stage.delete(recursive: true);
          }
          return (uri: target.path, fileName: fileName, sizeBytes: finalSizeBytes);
        }
        const photosCompatibleExts = {'.mp4', '.mov', '.m4v'};
        if (saveToPhotos && photosCompatibleExts.contains(ext)) {
          try {
            final raw = await _localMediaChannel
                .invokeMapMethod<String, dynamic>(
              'saveVideoToPhotos',
              {'tempPath': effectiveSource.path, 'fileName': fileName},
            );
            if (raw != null && raw['saved'] == true) {
              final readable = raw['readable'] == true;
              final phUri = (raw['uri'] ?? '').toString();
              if (readable && phUri.isNotEmpty) {
                return (
                  uri: phUri,
                  fileName: fileName,
                  sizeBytes: finalSizeBytes,
                );
              }
              // Saved to Photos under addOnly/limited: keep a playable sandbox
              // copy so AIxPlayer can still play it without re-saving to Photos.
            }
          } catch (_) {
            // Fall back safely to sandbox Documents/AIxPlayer below.
          }
        }
      }

      final baseDir = Platform.isIOS
          ? await getApplicationDocumentsDirectory()
          : (await getDownloadsDirectory() ??
              await getApplicationDocumentsDirectory());
      final outDir = Directory(p.join(baseDir.path, 'AIxPlayer'));
      if (!await outDir.exists()) {
        await outDir.create(recursive: true);
      }
      final destFile = File(p.join(outDir.path, fileName));
      await effectiveSource.copy(destFile.path);
      return (uri: destFile.path, fileName: fileName, sizeBytes: finalSizeBytes);
    } finally {
      if (tempRemuxedFile != null) {
        try {
          if (await tempRemuxedFile.exists()) {
            await tempRemuxedFile.delete();
          }
        } catch (_) {}
      }
    }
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

class _ByteRangeSegment {
  _ByteRangeSegment({
    required this.index,
    required this.start,
    required this.end,
  });

  final int index;
  final int start;
  final int end;
  int received = 0;

  int get length => end - start + 1;
}

class _RangeNotSupportedFallbackException implements Exception {
  const _RangeNotSupportedFallbackException();
}
