import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:pointycastle/export.dart';

import '../cache/network_cache_policy.dart';

/// Parsed `#EXT-X-STREAM-INF` variant entry inside a Master HLS playlist.
class HlsVariantInfo {
  const HlsVariantInfo({
    required this.uri,
    this.bandwidth = 0,
    this.resolution = '',
    this.codecs = '',
  });

  final Uri uri;
  final int bandwidth;
  final String resolution;
  final String codecs;

  /// Human-friendly quality label such as `1080p`, `720p`, or `3.2 Mbps`.
  String get qualityLabel {
    if (resolution.isNotEmpty) {
      final parts = resolution.toLowerCase().split('x');
      if (parts.length == 2) {
        final h = int.tryParse(parts[1].trim());
        if (h != null && h > 0) return '${h}p';
      }
      return resolution;
    }
    if (bandwidth >= 1000000) {
      return '${(bandwidth / 1000000).toStringAsFixed(1)} Mbps';
    }
    if (bandwidth >= 1000) {
      return '${(bandwidth / 1000).round()} kbps';
    }
    return '默认画质';
  }
}

/// Parsed HLS segment descriptor including optional AES-128 encryption key/IV
/// and fMP4 `#EXT-X-MAP` initialization section.
class HlsSegmentEntry {
  const HlsSegmentEntry({
    required this.uri,
    this.keyUri,
    this.iv,
    this.mapUri,
    this.mapByteRange,
    this.durationSeconds = 0,
    this.isDiscontinuity = false,
  });

  final Uri uri;
  final Uri? keyUri;
  final Uint8List? iv;
  final Uri? mapUri;
  final String? mapByteRange;
  final double durationSeconds;
  final bool isDiscontinuity;

  String? get mapKey =>
      mapUri == null ? null : '$mapUri|${mapByteRange ?? ''}';
}

/// Result returned by [HlsConcurrentDownloader.download].
class HlsConcurrentDownloadResult {
  const HlsConcurrentDownloadResult({
    required this.mediaUri,
    required this.segments,
    required this.completedIndices,
    required this.totalBytesDownloaded,
    required this.totalDurationSeconds,
    required this.hasInitMap,
  });

  final Uri mediaUri;
  final List<HlsSegmentEntry> segments;
  final Set<int> completedIndices;
  final int totalBytesDownloaded;
  final double totalDurationSeconds;
  final bool hasInitMap;
}

/// Lightweight HLS (`.m3u8`) segment stream downloader & playlist parser.
///
/// Supports master playlist resolution, `#EXT-X-KEY:METHOD=AES-128` CBC
/// decryption, `#EXT-X-MAP` fMP4 initialization sections, and stripping
/// disguised non-TS header bytes before `0x47`.
class HlsSegmentStream {
  const HlsSegmentStream._();

  static Stream<List<int>> open({
    required Uri playlistUri,
    Map<String, String> headers = const {},
    http.Client? httpClient,
    int startSegmentIndex = 0,
    void Function(int totalSegments)? onSegmentsParsed,
    void Function(int completedIndex, int totalSegments)? onSegmentCompleted,
  }) async* {
    final client = httpClient ?? http.Client();
    final keyCache = <String, Uint8List>{};
    try {
      final resolved = await fetchPlaylistSegments(
        playlistUri: playlistUri,
        headers: headers,
        httpClient: client,
      );
      final segments = resolved.segments;
      if (segments.isEmpty) {
        throw StateError('HLS 列表未包含可下载的视频分片');
      }
      onSegmentsParsed?.call(segments.length);

      final safeStart = startSegmentIndex.clamp(0, segments.length);
      String? lastMapKey;
      if (safeStart > 0) {
        final prevSeg = segments[safeStart - 1];
        if (prevSeg.mapKey != null) {
          lastMapKey = prevSeg.mapKey;
        }
      }

      for (var idx = safeStart; idx < segments.length; idx++) {
        final seg = segments[idx];
        if (seg.mapUri != null) {
          final mapKey = seg.mapKey!;
          if (mapKey != lastMapKey) {
            final resolvedMap = await fetchInitMap(
              client: client,
              segment: seg,
              headers: headers,
              keyCache: keyCache,
            );
            if (resolvedMap.isNotEmpty) {
              yield resolvedMap;
            }
            lastMapKey = mapKey;
          }
        }

        final segResp = await client
            .get(seg.uri, headers: headers)
            .timeout(const Duration(seconds: 20));
        if (segResp.statusCode < 200 || segResp.statusCode >= 300) {
          onSegmentCompleted?.call(idx + 1, segments.length);
          continue;
        }

        final processed = await processSegmentBytes(
          rawBytes: segResp.bodyBytes,
          segment: seg,
          client: client,
          headers: headers,
          keyCache: keyCache,
        );
        yield processed;
        onSegmentCompleted?.call(idx + 1, segments.length);
      }
    } finally {
      if (httpClient == null) client.close();
    }
  }

  /// Resolves a playlist URL (following Master -> highest-bandwidth variant
  /// when `#EXT-X-STREAM-INF` is present) and returns parsed segments and
  /// total `#EXTINF` duration.
  static Future<
      ({
        Uri mediaUri,
        List<HlsSegmentEntry> segments,
        double totalDurationSeconds,
      })> fetchPlaylistSegments({
    required Uri playlistUri,
    Map<String, String> headers = const {},
    http.Client? httpClient,
  }) async {
    final client = httpClient ?? http.Client();
    try {
      final firstResp = await client
          .get(playlistUri, headers: headers)
          .timeout(const Duration(seconds: 15));
      if (firstResp.statusCode >= 400) {
        throw StateError('HLS 列表拉取失败 (HTTP ${firstResp.statusCode})');
      }
      final firstBody = utf8.decode(firstResp.bodyBytes, allowMalformed: true);
      final variants = parseMasterVariants(firstBody, baseUri: playlistUri);

      Uri mediaUri = playlistUri;
      String mediaBody = firstBody;
      if (variants.isNotEmpty) {
        mediaUri = variants.first.uri;
        final subResp = await client
            .get(mediaUri, headers: headers)
            .timeout(const Duration(seconds: 15));
        if (subResp.statusCode >= 400) {
          throw StateError('HLS 子列表拉取失败 (HTTP ${subResp.statusCode})');
        }
        mediaBody = utf8.decode(subResp.bodyBytes, allowMalformed: true);
      }

      final segments = parseSegments(mediaBody, baseUri: mediaUri);
      final totalDuration = parseTotalDurationSeconds(mediaBody);
      return (
        mediaUri: mediaUri,
        segments: segments,
        totalDurationSeconds: totalDuration,
      );
    } finally {
      if (httpClient == null) client.close();
    }
  }

  /// Fetches and optionally decrypts an `#EXT-X-MAP` initialization section.
  static Future<Uint8List> fetchInitMap({
    required http.Client client,
    required HlsSegmentEntry segment,
    required Map<String, String> headers,
    required Map<String, Uint8List> keyCache,
    Map<String, Future<Uint8List?>>? inFlightKeys,
  }) async {
    if (segment.mapUri == null) return Uint8List(0);
    final mapBytes = await _fetchBytesWithOptionalRange(
      client: client,
      uri: segment.mapUri!,
      headers: headers,
      byteRange: segment.mapByteRange,
    );
    if (mapBytes.isEmpty) return Uint8List(0);
    var resolvedMap = mapBytes;
    if (segment.keyUri != null && !looksLikeMp4Box(resolvedMap)) {
      final key = await _resolveKey(
        client: client,
        keyUri: segment.keyUri!,
        headers: headers,
        keyCache: keyCache,
        inFlightKeys: inFlightKeys,
      );
      if (key != null && segment.iv != null) {
        resolvedMap = decryptAes128Cbc(resolvedMap, key: key, iv: segment.iv!);
      }
    }
    return resolvedMap;
  }

  /// Decrypts AES-128-CBC (if needed) and strips disguised non-TS prefix bytes
  /// for MPEG-TS segments while preserving fMP4 boxes intact.
  static Future<Uint8List> processSegmentBytes({
    required Uint8List rawBytes,
    required HlsSegmentEntry segment,
    required http.Client client,
    required Map<String, String> headers,
    required Map<String, Uint8List> keyCache,
    Map<String, Future<Uint8List?>>? inFlightKeys,
  }) async {
    var bytes = rawBytes;
    if (segment.keyUri != null) {
      final key = await _resolveKey(
        client: client,
        keyUri: segment.keyUri!,
        headers: headers,
        keyCache: keyCache,
        inFlightKeys: inFlightKeys,
      );
      if (key != null && segment.iv != null) {
        bytes = decryptAes128Cbc(bytes, key: key, iv: segment.iv!);
      }
    }
    if (segment.mapUri != null || looksLikeMp4Box(bytes)) {
      return bytes;
    }
    return stripDisguisedHeader(bytes);
  }

  /// Decrypts AES-128-CBC PKCS7-padded HLS segment bytes.
  static Uint8List decryptAes128Cbc(
    Uint8List cipherText, {
    required Uint8List key,
    required Uint8List iv,
  }) {
    if (cipherText.isEmpty || cipherText.length % 16 != 0) {
      return cipherText;
    }
    final cipher = PaddedBlockCipherImpl(
      PKCS7Padding(),
      CBCBlockCipher(AESEngine()),
    )..init(
        false,
        PaddedBlockCipherParameters(
          ParametersWithIV(KeyParameter(key), iv),
          null,
        ),
      );
    return cipher.process(cipherText);
  }

  /// Returns true if [bytes] begins with a known ISO BMFF / fMP4 box header.
  static bool looksLikeMp4Box(List<int> bytes) {
    if (bytes.length < 8) return false;
    final boxType = String.fromCharCodes(bytes.sublist(4, 8));
    return const {
      'ftyp',
      'styp',
      'moov',
      'moof',
      'sidx',
      'mdat',
      'free',
      'skip',
      'emsg',
    }.contains(boxType);
  }

  static Future<Uint8List?> _resolveKey({
    required http.Client client,
    required Uri keyUri,
    required Map<String, String> headers,
    required Map<String, Uint8List> keyCache,
    Map<String, Future<Uint8List?>>? inFlightKeys,
  }) async {
    final keyStr = keyUri.toString();
    final cached = keyCache[keyStr];
    if (cached != null) return cached;

    if (inFlightKeys != null) {
      final existing = inFlightKeys[keyStr];
      if (existing != null) return existing;
    }

    Future<Uint8List?> doFetch() async {
      final keyResp = await client
          .get(keyUri, headers: headers)
          .timeout(const Duration(seconds: 10));
      if (keyResp.statusCode >= 200 &&
          keyResp.statusCode < 300 &&
          keyResp.bodyBytes.length == 16) {
        keyCache[keyStr] = keyResp.bodyBytes;
        return keyResp.bodyBytes;
      }
      return null;
    }

    final future = doFetch();
    if (inFlightKeys != null) {
      inFlightKeys[keyStr] = future;
      try {
        return await future;
      } finally {
        inFlightKeys.remove(keyStr);
      }
    }
    return future;
  }

  static Future<Uint8List> _fetchBytesWithOptionalRange({
    required http.Client client,
    required Uri uri,
    required Map<String, String> headers,
    String? byteRange,
  }) async {
    final reqHeaders = Map<String, String>.from(headers);
    int? rangeLen;
    int? rangeOffset;
    if (byteRange != null) {
      final m = RegExp(r'^(\d+)(?:@(\d+))?$').firstMatch(byteRange.trim());
      if (m != null) {
        rangeLen = int.tryParse(m.group(1)!);
        rangeOffset = int.tryParse(m.group(2) ?? '0') ?? 0;
        if (rangeLen != null && rangeLen > 0) {
          reqHeaders['Range'] =
              'bytes=$rangeOffset-${rangeOffset + rangeLen - 1}';
        }
      }
    }
    final resp = await client
        .get(uri, headers: reqHeaders)
        .timeout(const Duration(seconds: 15));
    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      return Uint8List(0);
    }
    if (resp.statusCode == 200 &&
        rangeLen != null &&
        rangeOffset != null &&
        resp.bodyBytes.length >= rangeOffset + rangeLen) {
      return Uint8List.sublistView(
        resp.bodyBytes,
        rangeOffset,
        rangeOffset + rangeLen,
      );
    }
    return resp.bodyBytes;
  }

  /// Strips fake image/binary bytes prepended before MPEG-TS sync byte `0x47`.
  static Uint8List stripDisguisedHeader(Uint8List bytes) {
    if (bytes.length < 189 || bytes[0] == 0x47) return bytes;
    final limit = bytes.length - 189;
    for (var i = 1; i <= limit && i < 4096; i++) {
      if (bytes[i] == 0x47 && bytes[i + 188] == 0x47) {
        return Uint8List.sublistView(bytes, i);
      }
    }
    return bytes;
  }

  /// Parses `#EXT-X-STREAM-INF` variants from a Master playlist, sorted from
  /// highest quality (highest bandwidth / resolution) to lowest.
  static List<HlsVariantInfo> parseMasterVariants(
    String m3u8Body, {
    required Uri baseUri,
  }) {
    final lines = const LineSplitter().convert(m3u8Body);
    final variants = <HlsVariantInfo>[];
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      if (!line.startsWith('#EXT-X-STREAM-INF:')) continue;
      final bwMatch = RegExp(r'BANDWIDTH=(\d+)').firstMatch(line);
      final bw = int.tryParse(bwMatch?.group(1) ?? '') ?? 0;
      final resMatch = RegExp(r'RESOLUTION=(\d+x\d+)').firstMatch(line);
      final resolution = resMatch?.group(1) ?? '';
      final codecsMatch = RegExp(r'CODECS="([^"]+)"').firstMatch(line);
      final codecs = codecsMatch?.group(1) ?? '';

      for (var j = i + 1; j < lines.length; j++) {
        final next = lines[j].trim();
        if (next.isEmpty || next.startsWith('#')) continue;
        variants.add(
          HlsVariantInfo(
            uri: baseUri.resolve(next),
            bandwidth: bw,
            resolution: resolution,
            codecs: codecs,
          ),
        );
        break;
      }
    }
    variants.sort((a, b) {
      final bwCmp = b.bandwidth.compareTo(a.bandwidth);
      if (bwCmp != 0) return bwCmp;
      return _resolutionArea(b.resolution)
          .compareTo(_resolutionArea(a.resolution));
    });
    return variants;
  }

  static int _resolutionArea(String res) {
    final parts = res.toLowerCase().split('x');
    if (parts.length != 2) return 0;
    final w = int.tryParse(parts[0].trim()) ?? 0;
    final h = int.tryParse(parts[1].trim()) ?? 0;
    return w * h;
  }

  /// Sums all `#EXTINF:<seconds>` durations inside a media playlist.
  static double parseTotalDurationSeconds(String m3u8Body) {
    var total = 0.0;
    for (final raw in const LineSplitter().convert(m3u8Body)) {
      final line = raw.trim();
      if (!line.startsWith('#EXTINF:')) continue;
      final rest = line.substring('#EXTINF:'.length);
      final commaIdx = rest.indexOf(',');
      final numStr = (commaIdx >= 0 ? rest.substring(0, commaIdx) : rest).trim();
      final d = double.tryParse(numStr);
      if (d != null && d > 0) total += d;
    }
    return total;
  }

  static List<Uri> parseSegmentUris(String m3u8Body, {required Uri baseUri}) {
    return parseSegments(m3u8Body, baseUri: baseUri)
        .map((e) => e.uri)
        .toList(growable: false);
  }

  static List<HlsSegmentEntry> parseSegments(
    String m3u8Body, {
    required Uri baseUri,
  }) {
    final entries = <HlsSegmentEntry>[];
    Uri? activeKeyUri;
    Uint8List? explicitIv;
    Uri? activeMapUri;
    String? activeMapByteRange;
    var pendingDuration = 0.0;
    var pendingDiscontinuity = false;
    var mediaSequence = 0;
    var segIndex = 0;

    for (final raw in const LineSplitter().convert(m3u8Body)) {
      final line = raw.trim();
      if (line.isEmpty) continue;

      if (line == '#EXT-X-DISCONTINUITY') {
        pendingDiscontinuity = true;
        continue;
      }

      if (line.startsWith('#EXT-X-MEDIA-SEQUENCE:')) {
        mediaSequence = int.tryParse(
              line.substring('#EXT-X-MEDIA-SEQUENCE:'.length).trim(),
            ) ??
            0;
        continue;
      }

      if (line.startsWith('#EXTINF:')) {
        final rest = line.substring('#EXTINF:'.length);
        final commaIdx = rest.indexOf(',');
        final numStr =
            (commaIdx >= 0 ? rest.substring(0, commaIdx) : rest).trim();
        pendingDuration = double.tryParse(numStr) ?? 0.0;
        continue;
      }

      if (line.startsWith('#EXT-X-MAP:')) {
        final uriMatch = RegExp(r'URI="([^"]+)"').firstMatch(line);
        if (uriMatch != null && uriMatch.group(1) != null) {
          activeMapUri = baseUri.resolve(uriMatch.group(1)!);
        }
        final rangeMatch = RegExp(r'BYTERANGE="([^"]+)"').firstMatch(line);
        activeMapByteRange = rangeMatch?.group(1);
        continue;
      }

      if (line.startsWith('#EXT-X-KEY:')) {
        final methodMatch = RegExp(r'METHOD=([^,\s]+)').firstMatch(line);
        final method = methodMatch?.group(1)?.toUpperCase() ?? 'NONE';
        if (method == 'NONE') {
          activeKeyUri = null;
          explicitIv = null;
        } else if (method == 'AES-128') {
          final uriMatch = RegExp(r'URI="([^"]+)"').firstMatch(line);
          if (uriMatch != null && uriMatch.group(1) != null) {
            activeKeyUri = baseUri.resolve(uriMatch.group(1)!);
          }
          final ivMatch = RegExp(r'IV=0x([0-9a-fA-F]+)').firstMatch(line);
          explicitIv = ivMatch != null ? _parseHexIv(ivMatch.group(1)!) : null;
        }
        continue;
      }

      if (line.startsWith('#')) continue;

      final segIv = activeKeyUri == null
          ? null
          : (explicitIv ?? _sequenceIv(mediaSequence + segIndex));
      entries.add(
        HlsSegmentEntry(
          uri: baseUri.resolve(line),
          keyUri: activeKeyUri,
          iv: segIv,
          mapUri: activeMapUri,
          mapByteRange: activeMapByteRange,
          durationSeconds: pendingDuration,
          isDiscontinuity: pendingDiscontinuity,
        ),
      );
      pendingDuration = 0.0;
      pendingDiscontinuity = false;
      segIndex++;
    }
    return entries;
  }

  static Uint8List _parseHexIv(String hex) {
    final padded = hex.padLeft(32, '0');
    final out = Uint8List(16);
    for (var i = 0; i < 16; i++) {
      out[i] = int.parse(padded.substring(i * 2, i * 2 + 2), radix: 16);
    }
    return out;
  }

  static Uint8List _sequenceIv(int seq) {
    final out = Uint8List(16);
    var v = seq;
    for (var i = 15; i >= 0 && v > 0; i--) {
      out[i] = v & 0xff;
      v >>= 8;
    }
    return out;
  }
}

/// Multi-threaded concurrent HLS segment downloader with arbitrary-index
/// checkpoint resume (`completedIndices`), coalesced AES key / init-map
/// fetching, rolling speed calculation, and bucketed segment progress.
class HlsConcurrentDownloader {
  const HlsConcurrentDownloader._();

  static Future<HlsConcurrentDownloadResult> download({
    required Uri playlistUri,
    Map<String, String> headers = const {},
    http.Client? httpClient,
    int concurrency = 6,
    Set<int> alreadyCompletedIndices = const {},
    int initialBytesDownloaded = 0,
    Set<String> alreadySavedMapKeys = const {},
    required Future<void> Function(int index, Uint8List bytes) onSegmentData,
    Future<void> Function(String mapKey, Uint8List bytes)? onInitMapData,
    void Function(List<HlsSegmentEntry> segments, double totalDurationSeconds)?
        onPlaylistResolved,
    void Function({
      required int receivedBytes,
      required int totalBytes,
      required Set<int> completedIndices,
      required int totalSegments,
      required double speedBytesPerSec,
      required List<double> segmentProgress,
    })? onProgress,
    bool Function()? isCancelled,
    bool Function()? isPaused,
    int maxSegmentRetries = 2,
  }) async {
    final client = httpClient ?? http.Client();
    final keyCache = <String, Uint8List>{};
    final inFlightKeys = <String, Future<Uint8List?>>{};
    final speedTracker = DownloadSpeedTracker();

    void checkSignals() {
      if (isCancelled?.call() == true) {
        throw const DownloadCancelledException();
      }
      if (isPaused?.call() == true) {
        throw const DownloadPausedException();
      }
    }

    try {
      checkSignals();
      final resolved = await HlsSegmentStream.fetchPlaylistSegments(
        playlistUri: playlistUri,
        headers: headers,
        httpClient: client,
      );
      final segments = resolved.segments;
      if (segments.isEmpty) {
        throw StateError('HLS 列表未包含可下载的视频分片');
      }
      onPlaylistResolved?.call(segments, resolved.totalDurationSeconds);

      final completedIndices = <int>{
        for (final i in alreadyCompletedIndices)
          if (i >= 0 && i < segments.length) i,
      };
      var totalBytesDownloaded = initialBytesDownloaded;

      // Download any unique #EXT-X-MAP init sections that haven't been persisted yet.
      final seenMaps = <String>{...alreadySavedMapKeys};
      var hasInitMap = false;
      for (final seg in segments) {
        final mk = seg.mapKey;
        if (mk == null) continue;
        hasInitMap = true;
        if (!seenMaps.add(mk)) continue;
        checkSignals();
        final mapBytes = await HlsSegmentStream.fetchInitMap(
          client: client,
          segment: seg,
          headers: headers,
          keyCache: keyCache,
          inFlightKeys: inFlightKeys,
        );
        if (mapBytes.isNotEmpty && onInitMapData != null) {
          await onInitMapData(mk, mapBytes);
        }
      }

      // Emit initial snapshot on resume so UI immediately reflects restored segments.
      if (completedIndices.isNotEmpty && onProgress != null) {
        final estTotal = totalBytesDownloaded > 0
            ? (totalBytesDownloaded * segments.length ~/ completedIndices.length)
            : 0;
        onProgress(
          receivedBytes: totalBytesDownloaded,
          totalBytes: estTotal,
          completedIndices: Set<int>.unmodifiable(completedIndices),
          totalSegments: segments.length,
          speedBytesPerSec: 0,
          segmentProgress: buildBucketedSegmentProgress(
            completedIndices: completedIndices,
            totalSegments: segments.length,
          ),
        );
      }

      final pending = Queue<int>();
      for (var i = 0; i < segments.length; i++) {
        if (!completedIndices.contains(i)) {
          pending.addLast(i);
        }
      }

      Object? controlError;
      Object? fatalError;
      final workerCount = math.max(
        1,
        math.min(concurrency, pending.isEmpty ? 1 : pending.length),
      );

      Future<void> runWorker() async {
        while (true) {
          if (controlError != null || fatalError != null) return;
          if (isCancelled?.call() == true) {
            controlError = const DownloadCancelledException();
            return;
          }
          if (isPaused?.call() == true) {
            controlError = const DownloadPausedException();
            return;
          }
          if (pending.isEmpty) return;
          final idx = pending.removeFirst();
          final seg = segments[idx];

          Uint8List? downloaded;
          Object? lastErr;
          for (var attempt = 0; attempt <= maxSegmentRetries; attempt++) {
            if (isCancelled?.call() == true) {
              controlError = const DownloadCancelledException();
              return;
            }
            if (isPaused?.call() == true) {
              controlError = const DownloadPausedException();
              return;
            }
            try {
              final segResp = await client
                  .get(seg.uri, headers: headers)
                  .timeout(const Duration(seconds: 20));
              if (segResp.statusCode >= 200 && segResp.statusCode < 300) {
                downloaded = await HlsSegmentStream.processSegmentBytes(
                  rawBytes: segResp.bodyBytes,
                  segment: seg,
                  client: client,
                  headers: headers,
                  keyCache: keyCache,
                  inFlightKeys: inFlightKeys,
                );
                break;
              }
              lastErr = StateError(
                'HLS 分片 #$idx 下载失败 (HTTP ${segResp.statusCode})',
              );
            } catch (e) {
              lastErr = e;
            }
            if (attempt < maxSegmentRetries) {
              await Future<void>.delayed(
                Duration(milliseconds: 300 * (attempt + 1)),
              );
            }
          }

          if (downloaded == null) {
            fatalError ??= lastErr ?? StateError('HLS 分片 #$idx 下载失败');
            return;
          }

          if (isCancelled?.call() == true) {
            controlError = const DownloadCancelledException();
            return;
          }

          await onSegmentData(idx, downloaded);
          completedIndices.add(idx);
          totalBytesDownloaded += downloaded.length;
          final speed = speedTracker.record(downloaded.length);
          final estTotal = completedIndices.isNotEmpty
              ? (totalBytesDownloaded * segments.length ~/ completedIndices.length)
              : 0;

          onProgress?.call(
            receivedBytes: totalBytesDownloaded,
            totalBytes: estTotal,
            completedIndices: Set<int>.unmodifiable(completedIndices),
            totalSegments: segments.length,
            speedBytesPerSec: speed,
            segmentProgress: buildBucketedSegmentProgress(
              completedIndices: completedIndices,
              totalSegments: segments.length,
            ),
          );
        }
      }

      if (pending.isNotEmpty) {
        await Future.wait(List.generate(workerCount, (_) => runWorker()));
      }

      if (controlError != null) {
        throw controlError!;
      }
      if (fatalError != null) {
        throw fatalError!;
      }

      return HlsConcurrentDownloadResult(
        mediaUri: resolved.mediaUri,
        segments: segments,
        completedIndices: completedIndices,
        totalBytesDownloaded: totalBytesDownloaded,
        totalDurationSeconds: resolved.totalDurationSeconds,
        hasInitMap: hasInitMap,
      );
    } finally {
      if (httpClient == null) client.close();
    }
  }
}
