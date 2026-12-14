import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:pointycastle/export.dart';

/// Parsed HLS segment descriptor including optional AES-128 encryption key/IV
/// and fMP4 `#EXT-X-MAP` initialization section.
class HlsSegmentEntry {
  const HlsSegmentEntry({
    required this.uri,
    this.keyUri,
    this.iv,
    this.mapUri,
    this.mapByteRange,
  });

  final Uri uri;
  final Uri? keyUri;
  final Uint8List? iv;
  final Uri? mapUri;
  final String? mapByteRange;
}

/// Lightweight HLS (`.m3u8`) segment stream downloader for offline caching.
///
/// Supports master playlist resolution, `#EXT-X-KEY:METHOD=AES-128` CBC
/// decryption, and stripping disguised non-TS header bytes before `0x47`.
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
      final mediaUri = await _resolveMediaPlaylistUri(
        client: client,
        uri: playlistUri,
        headers: headers,
      );
      final resp = await client
          .get(mediaUri, headers: headers)
          .timeout(const Duration(seconds: 15));
      if (resp.statusCode >= 400) {
        throw StateError('HLS 列表拉取失败 (HTTP ${resp.statusCode})');
      }
      final body = utf8.decode(resp.bodyBytes);
      final segments = parseSegments(body, baseUri: mediaUri);
      if (segments.isEmpty) {
        throw StateError('HLS 列表未包含可下载的视频分片');
      }
      onSegmentsParsed?.call(segments.length);

      final safeStart = startSegmentIndex.clamp(0, segments.length);
      String? lastMapKey;
      if (safeStart > 0) {
        final prevSeg = segments[safeStart - 1];
        if (prevSeg.mapUri != null) {
          lastMapKey = '${prevSeg.mapUri}|${prevSeg.mapByteRange ?? ''}';
        }
      }

      for (var idx = safeStart; idx < segments.length; idx++) {
        final seg = segments[idx];
        if (seg.mapUri != null) {
          final mapKey = '${seg.mapUri}|${seg.mapByteRange ?? ''}';
          if (mapKey != lastMapKey) {
            final mapBytes = await _fetchBytesWithOptionalRange(
              client: client,
              uri: seg.mapUri!,
              headers: headers,
              byteRange: seg.mapByteRange,
            );
            if (mapBytes.isNotEmpty) {
              var resolvedMap = mapBytes;
              if (seg.keyUri != null && !looksLikeMp4Box(resolvedMap)) {
                final key = await _resolveKey(
                  client: client,
                  keyUri: seg.keyUri!,
                  headers: headers,
                  keyCache: keyCache,
                );
                if (key != null && seg.iv != null) {
                  resolvedMap = decryptAes128Cbc(resolvedMap, key: key, iv: seg.iv!);
                }
              }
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

        var bytes = segResp.bodyBytes;
        if (seg.keyUri != null) {
          final key = await _resolveKey(
            client: client,
            keyUri: seg.keyUri!,
            headers: headers,
            keyCache: keyCache,
          );
          if (key != null && seg.iv != null) {
            bytes = decryptAes128Cbc(bytes, key: key, iv: seg.iv!);
          }
        }
        if (seg.mapUri != null || looksLikeMp4Box(bytes)) {
          yield bytes;
        } else {
          yield stripDisguisedHeader(bytes);
        }
        onSegmentCompleted?.call(idx + 1, segments.length);
      }
    } finally {
      if (httpClient == null) client.close();
    }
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
  }) async {
    final keyStr = keyUri.toString();
    final cached = keyCache[keyStr];
    if (cached != null) return cached;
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
          reqHeaders['Range'] = 'bytes=$rangeOffset-${rangeOffset + rangeLen - 1}';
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

  static Future<Uri> _resolveMediaPlaylistUri({
    required http.Client client,
    required Uri uri,
    required Map<String, String> headers,
  }) async {
    final resp = await client
        .get(uri, headers: headers)
        .timeout(const Duration(seconds: 15));
    if (resp.statusCode >= 400) return uri;
    final body = utf8.decode(resp.bodyBytes);
    final lines = const LineSplitter().convert(body);
    Uri? bestVariant;
    var bestBandwidth = -1;

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      if (line.startsWith('#EXT-X-STREAM-INF:')) {
        final bwMatch = RegExp(r'BANDWIDTH=(\d+)').firstMatch(line);
        final bw = int.tryParse(bwMatch?.group(1) ?? '') ?? 0;
        for (var j = i + 1; j < lines.length; j++) {
          final next = lines[j].trim();
          if (next.isEmpty || next.startsWith('#')) continue;
          if (bw >= bestBandwidth) {
            bestBandwidth = bw;
            bestVariant = uri.resolve(next);
          }
          break;
        }
      }
    }
    return bestVariant ?? uri;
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
    var mediaSequence = 0;
    var segIndex = 0;

    for (final raw in const LineSplitter().convert(m3u8Body)) {
      final line = raw.trim();
      if (line.isEmpty) continue;

      if (line.startsWith('#EXT-X-MEDIA-SEQUENCE:')) {
        mediaSequence =
            int.tryParse(line.substring('#EXT-X-MEDIA-SEQUENCE:'.length).trim()) ??
                0;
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
        ),
      );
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
