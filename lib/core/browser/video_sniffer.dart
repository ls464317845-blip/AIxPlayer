import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'adblock_filter.dart';
import 'hls_downloader.dart';

/// A selectable quality variant inside a sniffed Master HLS playlist.
class HlsVariant {
  const HlsVariant({
    required this.url,
    this.bandwidth = 0,
    this.resolution = '',
    this.label = '',
  });

  final String url;
  final int bandwidth;
  final String resolution;
  final String label;
}

/// A video stream discovered by [VideoSniffer] inside [InAppBrowserPage].
class SniffedVideo {
  const SniffedVideo({
    required this.url,
    required this.title,
    required this.isHls,
    required this.headers,
    required this.discoveredAt,
    this.mimeType = '',
    this.durationSeconds,
    this.estimatedSizeBytes,
    this.resolution = '',
    this.formatLabel = '',
    this.variants = const [],
    this.selectedVariantUrl,
    this.isProbed = false,
    this.isProbing = false,
    this.isMasterPlaylist = false,
    this.childPlaylistUrls = const [],
    this.isSizeEstimated = false,
  });

  final String url;
  final String title;
  final bool isHls;
  final Map<String, String> headers;
  final DateTime discoveredAt;
  final String mimeType;
  final double? durationSeconds;
  final int? estimatedSizeBytes;
  final String resolution;
  final String formatLabel;
  final List<HlsVariant> variants;
  final String? selectedVariantUrl;
  final bool isProbed;
  final bool isProbing;
  final bool isMasterPlaylist;
  final List<String> childPlaylistUrls;
  final bool isSizeEstimated;

  String get headersJson => jsonEncode(headers);

  /// The actual stream URL to play/download (prefers user-selected variant,
  /// otherwise highest-quality variant for master playlists, otherwise [url]).
  String get effectiveUrl {
    if (selectedVariantUrl != null && selectedVariantUrl!.isNotEmpty) {
      return selectedVariantUrl!;
    }
    if (variants.isNotEmpty) {
      return variants.first.url;
    }
    return url;
  }

  /// Uppercase format badge such as `M3U8`, `MP4`, `WEBM`, `MOV`.
  String get displayFormat {
    if (formatLabel.isNotEmpty) return formatLabel;
    if (isHls) return 'M3U8';
    final uri = Uri.tryParse(url);
    final path = (uri?.path ?? url).toLowerCase();
    for (final ext in const ['mp4', 'webm', 'mov', 'flv', 'm4v', 'mkv', 'ts']) {
      if (path.endsWith('.$ext')) return ext.toUpperCase();
    }
    if (mimeType.toLowerCase().contains('webm')) return 'WEBM';
    return 'MP4';
  }

  /// Formatted duration like `04:32` or `1:12:05` (empty when unknown).
  String get formattedDuration {
    final secs = durationSeconds;
    if (secs == null || secs <= 0) return '';
    final total = secs.round();
    final h = total ~/ 3600;
    final m = (total % 3600) ~/ 60;
    final s = total % 60;
    final mm = m.toString().padLeft(2, '0');
    final ss = s.toString().padLeft(2, '0');
    return h > 0 ? '$h:$mm:$ss' : '$mm:$ss';
  }

  /// Formatted size like `~128.4 MB` or `45.2 MB` (empty when unknown).
  String get formattedSize {
    final bytes = estimatedSizeBytes;
    if (bytes == null || bytes <= 0) return '';
    final prefix = isSizeEstimated ? '~' : '';
    if (bytes >= 1024 * 1024 * 1024) {
      return '$prefix${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
    if (bytes >= 1024 * 1024) {
      return '$prefix${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '$prefix${(bytes / 1024).toStringAsFixed(0)} KB';
  }

  SniffedVideo copyWith({
    String? url,
    String? title,
    bool? isHls,
    Map<String, String>? headers,
    DateTime? discoveredAt,
    String? mimeType,
    double? durationSeconds,
    int? estimatedSizeBytes,
    String? resolution,
    String? formatLabel,
    List<HlsVariant>? variants,
    String? selectedVariantUrl,
    bool? isProbed,
    bool? isProbing,
    bool? isMasterPlaylist,
    List<String>? childPlaylistUrls,
    bool? isSizeEstimated,
  }) {
    return SniffedVideo(
      url: url ?? this.url,
      title: title ?? this.title,
      isHls: isHls ?? this.isHls,
      headers: headers ?? this.headers,
      discoveredAt: discoveredAt ?? this.discoveredAt,
      mimeType: mimeType ?? this.mimeType,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      estimatedSizeBytes: estimatedSizeBytes ?? this.estimatedSizeBytes,
      resolution: resolution ?? this.resolution,
      formatLabel: formatLabel ?? this.formatLabel,
      variants: variants ?? this.variants,
      selectedVariantUrl: selectedVariantUrl ?? this.selectedVariantUrl,
      isProbed: isProbed ?? this.isProbed,
      isProbing: isProbing ?? this.isProbing,
      isMasterPlaylist: isMasterPlaylist ?? this.isMasterPlaylist,
      childPlaylistUrls: childPlaylistUrls ?? this.childPlaylistUrls,
      isSizeEstimated: isSizeEstimated ?? this.isSizeEstimated,
    );
  }
}

/// Inspects WebView resource requests/responses, deduplicates master/child
/// `.m3u8` playlists and token-only URL variants, and asynchronously probes
/// video duration, resolution, and file size.
class VideoSniffer {
  VideoSniffer({
    AdblockFilter? adblockFilter,
    this.httpClient,
  }) : _adblock = adblockFilter ?? AdblockFilter();

  static const Set<String> _ephemeralQueryParams = {
    'token',
    'sign',
    'sig',
    'signature',
    'expires',
    'expire',
    'exp',
    't',
    'ts',
    'timestamp',
    'time',
    'auth',
    'auth_key',
    'key',
    'hash',
    'e',
    'hdnts',
    'policy',
    'key-pair-id',
    'x-amz-signature',
    'x-amz-credential',
    'x-amz-date',
    'x-amz-expires',
    'x-amz-security-token',
    'wssecret',
    'wstime',
    'utm_source',
    'utm_medium',
    'utm_campaign',
    '_',
    'rnd',
    'rand',
    'nocache',
    'nonce',
    'session',
    'sid',
  };

  static const Set<String> _identityQueryParams = {
    'id',
    'vid',
    'v',
    'video_id',
    'file',
    'name',
    'quality',
    'res',
    'resolution',
    'bitrate',
    'stream',
    'channel',
    'episode',
    'ep',
    'part',
    'p',
  };

  final AdblockFilter _adblock;
  final http.Client? httpClient;

  /// Canonical key -> sniffed video.
  final Map<String, SniffedVideo> _found = {};

  /// Canonical key of a child media `.m3u8` -> canonical key of its parent Master `.m3u8`.
  final Map<String, String> _childToParentKey = {};

  /// Monotonically incremented on clear() so stale in-flight probes from a
  /// previous page are silently discarded.
  int _generation = 0;

  List<SniffedVideo> get items => _found.values.toList(growable: false);
  int get count => _found.length;

  void clear() {
    _generation++;
    _found.clear();
    _childToParentKey.clear();
  }

  /// Normalizes a media [Uri] into a deduplication key that merges URLs
  /// differing only by ephemeral CDN tokens, timestamps, or signatures.
  static String canonicalKey(Uri url) {
    final scheme = url.scheme.toLowerCase();
    final host = url.host.toLowerCase();
    final port = url.hasPort &&
            !((scheme == 'http' && url.port == 80) ||
                (scheme == 'https' && url.port == 443))
        ? ':${url.port}'
        : '';
    final path = url.path;
    final pathLower = path.toLowerCase();
    final hasStaticMediaExt = pathLower.endsWith('.m3u8') ||
        pathLower.endsWith('.mp4') ||
        pathLower.endsWith('.webm') ||
        pathLower.endsWith('.mov') ||
        pathLower.endsWith('.flv') ||
        pathLower.endsWith('.m4v');

    if (url.queryParameters.isEmpty) {
      return '$scheme://$host$port$path';
    }

    final kept = <String, String>{};
    for (final entry in url.queryParameters.entries) {
      final lowerKey = entry.key.toLowerCase();
      if (_ephemeralQueryParams.contains(lowerKey)) continue;
      if (hasStaticMediaExt && !_identityQueryParams.contains(lowerKey)) {
        continue;
      }
      kept[lowerKey] = entry.value;
    }

    if (kept.isEmpty) {
      return '$scheme://$host$port$path';
    }
    final sortedKeys = kept.keys.toList()..sort();
    final queryPart = sortedKeys.map((k) => '$k=${kept[k]}').join('&');
    return '$scheme://$host$port$path?$queryPart';
  }

  /// Inspects a loaded URL / MIME type and records it if it is a playable video.
  ///
  /// Returns the newly recorded [SniffedVideo], or `null` if blocked, non-video,
  /// already known (same canonical URL), or already owned by a Master `.m3u8`.
  SniffedVideo? inspectRequest({
    required Uri url,
    String? mimeType,
    String? pageTitle,
    Map<String, String> headers = const {},
  }) {
    if (url.scheme != 'http' && url.scheme != 'https') return null;
    if (_adblock.shouldBlock(url)) return null;

    final pathLower = url.path.toLowerCase();
    final mimeLower = (mimeType ?? '').toLowerCase();

    final isHls = pathLower.endsWith('.m3u8') ||
        mimeLower.contains('mpegurl') ||
        mimeLower.contains('vnd.apple.mpegurl');
    final isDirectVideo = pathLower.endsWith('.mp4') ||
        pathLower.endsWith('.webm') ||
        pathLower.endsWith('.mov') ||
        pathLower.endsWith('.flv') ||
        pathLower.endsWith('.m4v') ||
        mimeLower.startsWith('video/');

    if (!isHls && !isDirectVideo) return null;

    final cKey = canonicalKey(url);

    // If this media .m3u8 is already registered as a child of a Master .m3u8,
    // suppress duplicate listing and refresh the matching variant URL if needed.
    final parentKey = _childToParentKey[cKey];
    if (parentKey != null && _found.containsKey(parentKey)) {
      _refreshChildVariantInParent(parentKey, cKey, url.toString());
      return null;
    }

    // If canonical URL already exists (exact duplicate or refreshed auth token),
    // update URL/headers in-place without adding a duplicate entry.
    final existing = _found[cKey];
    if (existing != null) {
      if (existing.url != url.toString() || headers.isNotEmpty) {
        final mergedHeaders = Map<String, String>.from(existing.headers)
          ..addAll(headers);
        _found[cKey] = existing.copyWith(
          url: url.toString(),
          headers: mergedHeaders,
        );
      }
      return null;
    }

    final fallbackTitle = url.pathSegments.isNotEmpty
        ? Uri.decodeComponent(url.pathSegments.last)
        : url.host;
    final cleanTitle =
        (pageTitle != null && pageTitle.trim().isNotEmpty) ? pageTitle.trim() : fallbackTitle;

    final item = SniffedVideo(
      url: url.toString(),
      title: cleanTitle,
      isHls: isHls,
      mimeType: mimeType ?? '',
      headers: Map<String, String>.from(headers),
      discoveredAt: DateTime.now(),
    );
    _found[cKey] = item;
    return item;
  }

  void _refreshChildVariantInParent(
    String parentKey,
    String childCanonicalKey,
    String freshChildUrl,
  ) {
    final parent = _found[parentKey];
    if (parent == null || parent.variants.isEmpty) return;
    var updated = false;
    final newVariants = parent.variants.map((v) {
      final vUri = Uri.tryParse(v.url);
      if (vUri != null && canonicalKey(vUri) == childCanonicalKey && v.url != freshChildUrl) {
        updated = true;
        return HlsVariant(
          url: freshChildUrl,
          bandwidth: v.bandwidth,
          resolution: v.resolution,
          label: v.label,
        );
      }
      return v;
    }).toList(growable: false);

    if (updated) {
      String? nextSelected = parent.selectedVariantUrl;
      if (nextSelected != null) {
        final selUri = Uri.tryParse(nextSelected);
        if (selUri != null && canonicalKey(selUri) == childCanonicalKey) {
          nextSelected = freshChildUrl;
        }
      }
      _found[parentKey] = parent.copyWith(
        variants: newVariants,
        selectedVariantUrl: nextSelected,
      );
    }
  }

  /// Updates the user-editable display title / filename for a sniffed video.
  bool renameItem(String itemUrl, String newTitle) {
    final cleaned = newTitle.trim();
    if (cleaned.isEmpty) return false;
    final uri = Uri.tryParse(itemUrl);
    final key = uri != null ? canonicalKey(uri) : itemUrl;
    final existing = _found[key];
    if (existing == null) return false;
    _found[key] = existing.copyWith(title: cleaned);
    return true;
  }

  /// Selects a specific quality variant URL for a sniffed Master HLS video.
  bool selectVariant(String itemUrl, String variantUrl) {
    final uri = Uri.tryParse(itemUrl);
    final key = uri != null ? canonicalKey(uri) : itemUrl;
    final existing = _found[key];
    if (existing == null) return false;
    final matched = existing.variants
        .where((v) => v.url == variantUrl)
        .firstOrNull;
    int? nextEstimatedSize = existing.estimatedSizeBytes;
    if (matched != null &&
        matched.bandwidth > 0 &&
        existing.durationSeconds != null &&
        existing.durationSeconds! > 0) {
      nextEstimatedSize =
          (matched.bandwidth * existing.durationSeconds! / 8).round();
    }
    _found[key] = existing.copyWith(
      selectedVariantUrl: variantUrl,
      resolution: matched?.resolution.isNotEmpty == true
          ? matched!.resolution
          : existing.resolution,
      estimatedSizeBytes: nextEstimatedSize,
    );
    return true;
  }

  /// Asynchronously probes [itemUrl] to:
  /// 1. Detect Master `.m3u8` vs Media sub-`.m3u8` ownership and merge/deduplicate
  ///    any already-sniffed child playlists into a single entry.
  /// 2. Compute HLS total duration (`#EXTINF` sum) and estimated file size
  ///    (`BANDWIDTH * duration / 8` or first-segment HEAD/Range sampling).
  /// 3. Read `Content-Length` via `HEAD` (or `Range: bytes=0-0`) for direct MP4.
  Future<SniffedVideo?> probeItem(String itemUrl) async {
    final uri = Uri.tryParse(itemUrl);
    if (uri == null) return null;
    final cKey = canonicalKey(uri);
    final current = _found[cKey];
    if (current == null || current.isProbed || current.isProbing) {
      return current;
    }

    final gen = _generation;
    _found[cKey] = current.copyWith(isProbing: true);

    final client = httpClient ?? http.Client();
    try {
      if (current.isHls) {
        await _probeHls(
          client: client,
          canonicalItemKey: cKey,
          item: current,
          generation: gen,
        );
      } else {
        await _probeDirectVideo(
          client: client,
          canonicalItemKey: cKey,
          item: current,
          generation: gen,
        );
      }
    } catch (_) {
      if (_generation == gen && _found.containsKey(cKey)) {
        _found[cKey] = _found[cKey]!.copyWith(
          isProbing: false,
          isProbed: true,
        );
      }
    } finally {
      if (httpClient == null) client.close();
    }
    return _generation == gen ? _found[cKey] : null;
  }

  Future<void> _probeHls({
    required http.Client client,
    required String canonicalItemKey,
    required SniffedVideo item,
    required int generation,
  }) async {
    final uri = Uri.parse(item.url);
    final resp = await client
        .get(uri, headers: item.headers)
        .timeout(const Duration(seconds: 8));
    if (_generation != generation || !_found.containsKey(canonicalItemKey)) {
      return;
    }
    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      _found[canonicalItemKey] = _found[canonicalItemKey]!.copyWith(
        isProbing: false,
        isProbed: true,
      );
      return;
    }

    final body = utf8.decode(resp.bodyBytes, allowMalformed: true);
    final parsedVariants = HlsSegmentStream.parseMasterVariants(
      body,
      baseUri: uri,
    );

    if (parsedVariants.isNotEmpty) {
      // Master playlist! Register all child playlists and remove any already-sniffed duplicates.
      final childUrls = <String>[];
      final variants = <HlsVariant>[];
      double? inheritedDuration;
      int? inheritedSize;

      for (final v in parsedVariants) {
        final vUrl = v.uri.toString();
        childUrls.add(vUrl);
        variants.add(
          HlsVariant(
            url: vUrl,
            bandwidth: v.bandwidth,
            resolution: v.resolution,
            label: v.qualityLabel,
          ),
        );
        final childKey = canonicalKey(v.uri);
        if (childKey != canonicalItemKey) {
          _childToParentKey[childKey] = canonicalItemKey;
          final removedChild = _found.remove(childKey);
          if (removedChild != null) {
            inheritedDuration ??= removedChild.durationSeconds;
            inheritedSize ??= removedChild.estimatedSizeBytes;
          }
        }
      }

      // Probe the highest-quality variant playlist to determine total duration and size.
      final best = parsedVariants.first;
      double? durationSec = inheritedDuration;
      int? estBytes = inheritedSize;
      try {
        final subResp = await client
            .get(best.uri, headers: item.headers)
            .timeout(const Duration(seconds: 8));
        if (subResp.statusCode >= 200 && subResp.statusCode < 300) {
          final subBody = utf8.decode(subResp.bodyBytes, allowMalformed: true);
          final parsedDur = HlsSegmentStream.parseTotalDurationSeconds(subBody);
          if (parsedDur > 0) durationSec = parsedDur;

          if (best.bandwidth > 0 && durationSec != null && durationSec > 0) {
            estBytes = (best.bandwidth * durationSec / 8).round();
          } else {
            final segs = HlsSegmentStream.parseSegments(
              subBody,
              baseUri: best.uri,
            );
            estBytes = await _estimateHlsSizeFromFirstSegment(
              client: client,
              segments: segs,
              headers: item.headers,
            );
          }
        }
      } catch (_) {}

      if (_generation != generation || !_found.containsKey(canonicalItemKey)) {
        return;
      }
      final latest = _found[canonicalItemKey]!;
      _found[canonicalItemKey] = latest.copyWith(
        isMasterPlaylist: true,
        variants: variants,
        selectedVariantUrl: latest.selectedVariantUrl ?? variants.first.url,
        resolution: best.resolution.isNotEmpty
            ? best.resolution
            : (best.qualityLabel != '默认画质' ? best.qualityLabel : ''),
        durationSeconds: durationSec,
        estimatedSizeBytes: estBytes,
        isSizeEstimated: estBytes != null && estBytes > 0,
        childPlaylistUrls: childUrls,
        formatLabel: 'M3U8',
        isProbing: false,
        isProbed: true,
      );
      return;
    }

    // Media playlist (no #EXT-X-STREAM-INF).
    final durationSec = HlsSegmentStream.parseTotalDurationSeconds(body);
    final segments = HlsSegmentStream.parseSegments(body, baseUri: uri);
    final estBytes = await _estimateHlsSizeFromFirstSegment(
      client: client,
      segments: segments,
      headers: item.headers,
    );

    if (_generation != generation || !_found.containsKey(canonicalItemKey)) {
      return;
    }
    final latest = _found[canonicalItemKey]!;
    _found[canonicalItemKey] = latest.copyWith(
      durationSeconds: durationSec > 0 ? durationSec : latest.durationSeconds,
      estimatedSizeBytes: estBytes ?? latest.estimatedSizeBytes,
      isSizeEstimated: estBytes != null && estBytes > 0,
      formatLabel: 'M3U8',
      isProbing: false,
      isProbed: true,
    );
  }

  Future<int?> _estimateHlsSizeFromFirstSegment({
    required http.Client client,
    required List<HlsSegmentEntry> segments,
    required Map<String, String> headers,
  }) async {
    if (segments.isEmpty) return null;
    final firstUri = segments.first.uri;
    final segLen = await _probeContentLength(
      client: client,
      uri: firstUri,
      headers: headers,
    );
    if (segLen != null && segLen > 0) {
      return segLen * segments.length;
    }
    return null;
  }

  Future<void> _probeDirectVideo({
    required http.Client client,
    required String canonicalItemKey,
    required SniffedVideo item,
    required int generation,
  }) async {
    final uri = Uri.parse(item.url);
    final len = await _probeContentLength(
      client: client,
      uri: uri,
      headers: item.headers,
    );
    if (_generation != generation || !_found.containsKey(canonicalItemKey)) {
      return;
    }
    final latest = _found[canonicalItemKey]!;
    _found[canonicalItemKey] = latest.copyWith(
      estimatedSizeBytes: len ?? latest.estimatedSizeBytes,
      isSizeEstimated: false,
      isProbing: false,
      isProbed: true,
    );
  }

  Future<int?> _probeContentLength({
    required http.Client client,
    required Uri uri,
    required Map<String, String> headers,
  }) async {
    try {
      final headResp = await client
          .head(uri, headers: headers)
          .timeout(const Duration(seconds: 6));
      if (headResp.statusCode >= 200 && headResp.statusCode < 400) {
        final rawLen =
            headResp.headers['content-length'] ?? headResp.headers['Content-Length'];
        final parsed = int.tryParse(rawLen?.trim() ?? '');
        if (parsed != null && parsed > 0) return parsed;
      }
    } catch (_) {}

    // Fallback: lightweight 1-byte Range request to inspect Content-Range total size.
    try {
      final req = http.Request('GET', uri)
        ..headers.addAll(headers)
        ..headers['Range'] = 'bytes=0-0';
      final streamed = await client.send(req).timeout(const Duration(seconds: 6));
      try {
        final cr = streamed.headers['content-range'] ??
            streamed.headers['Content-Range'];
        if (cr != null) {
          final slash = cr.lastIndexOf('/');
          if (slash != -1) {
            final total = int.tryParse(cr.substring(slash + 1).trim());
            if (total != null && total > 0) return total;
          }
        }
        if (streamed.statusCode == 200 &&
            streamed.contentLength != null &&
            streamed.contentLength! > 0) {
          return streamed.contentLength;
        }
      } finally {
        unawaited(streamed.stream.drain<void>().catchError((_) {}));
      }
    } catch (_) {}

    return null;
  }
}
