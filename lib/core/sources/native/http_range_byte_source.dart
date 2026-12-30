import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'random_access_byte_source.dart';
import 'smb_stream_proxy.dart';

/// [RandomAccessByteSource] adapter for WebDAV and direct HTTP/HTTPS video URLs.
///
/// Supports custom authentication/anti-hotlink headers (`Authorization`,
/// `Referer`, `User-Agent`, `Cookie`, etc.), HTTP 3xx redirects (up to 5 hops),
/// and safe `Range` probing. When a remote server does not support HTTP byte
/// ranges, callers can check [supportsRange] and fall back to direct streaming.
class HttpRangeByteSource implements RandomAccessByteSource {
  HttpRangeByteSource({
    required this.uri,
    this.headers = const {},
    String? contentType,
    this.connectionTimeout = const Duration(seconds: 10),
    this.maxRedirects = 5,
    this.maxWindowBytes = 8 * 1024 * 1024,
    this.windowBytesProvider,
    HttpClient? httpClient,
    this.onNetworkBytes,
    this.onTtfbSample,
    this.onBurstTransfer,
  })  : _contentType = contentType ?? SmbStreamProxy.mimeTypeForPath(uri.path),
        _externalClient = httpClient;

  final Uri uri;
  final Map<String, String> headers;
  final Duration connectionTimeout;
  final int maxRedirects;

  /// Caps each upstream HTTP `Range` request to a bounded window (default 8 MB)
  /// while yielding a seamless stream to the local proxy consumer. Prevents
  /// open-ended `bytes=N-` requests from keeping huge cloud-CDN transfers open
  /// when `mpv` only probes headers or the user swipes away.
  final int maxWindowBytes;
  final int Function()? windowBytesProvider;
  final HttpClient? _externalClient;
  final void Function(int bytes)? onNetworkBytes;
  final void Function(int ttfbMs)? onTtfbSample;
  final void Function(int bytes, int elapsedMicroseconds)? onBurstTransfer;

  HttpClient? _ownedClient;
  String _contentType;
  int _cachedLength = -1;
  bool? _supportsRange;
  Uri? _resolvedUri;

  HttpClient _getClient() {
    final external = _externalClient;
    if (external != null) return external;
    return _ownedClient ??= (HttpClient()
      ..connectionTimeout = connectionTimeout
      ..idleTimeout = const Duration(seconds: 4)
      ..maxConnectionsPerHost = 4
      ..autoUncompress = false);
  }

  /// Releases the internal [HttpClient] if this instance created its own.
  void dispose() {
    _ownedClient?.close(force: true);
    _ownedClient = null;
  }

  @override
  String get contentType => _contentType;

  /// Whether the remote server supports RFC 7233 byte-range requests (`206`).
  /// Populated after [probe] or [getLength] runs.
  bool get supportsRange => _supportsRange ?? false;

  /// Returns `true` when [uri] points to a direct HTTP/HTTPS media file rather
  /// than an adaptive HLS playlist (`.m3u8` / `.m3u`).
  static bool isDirectHttpVideoUri(Uri uri) {
    if (!uri.isScheme('http') && !uri.isScheme('https')) return false;
    final lowerPath = uri.path.toLowerCase();
    final lowerFull = uri.toString().toLowerCase();
    if (lowerPath.endsWith('.m3u8') ||
        lowerPath.endsWith('.m3u') ||
        lowerFull.contains('.m3u8?')) {
      return false;
    }
    return true;
  }

  /// Probes content length, MIME type, and HTTP `Range` support.
  Future<({int length, bool supportsRange})> probe() async {
    if (_cachedLength > 0 && _supportsRange != null) {
      return (length: _cachedLength, supportsRange: _supportsRange!);
    }

    final client = _getClient();
    try {
      // First try a lightweight 1-byte Range GET — reliably tests both real
      // Range support and total length even when servers disable/strip HEAD.
      final probeSw = Stopwatch()..start();
      final rangeResp = await _sendFollowingRedirects(
        client: client,
        method: 'GET',
        target: _resolvedUri ?? uri,
        extraHeaders: const {HttpHeaders.rangeHeader: 'bytes=0-0'},
      );
      probeSw.stop();
      onTtfbSample?.call(probeSw.elapsedMilliseconds);

      final mime = rangeResp.headers.contentType?.mimeType;
      if (mime != null && mime.isNotEmpty && mime != 'application/octet-stream') {
        _contentType = mime;
      }

      if (rangeResp.statusCode == HttpStatus.partialContent) {
        final contentRange =
            rangeResp.headers.value(HttpHeaders.contentRangeHeader);
        final parsedTotal = _parseTotalFromContentRange(contentRange);
        await rangeResp.drain<void>();
        _supportsRange = parsedTotal != null && parsedTotal > 0;
        if (parsedTotal != null && parsedTotal > 0) {
          _cachedLength = parsedTotal;
        }
        return (
          length: _cachedLength > 0 ? _cachedLength : 0,
          supportsRange: _supportsRange!,
        );
      }

      // Server answered 200 OK instead of 206: drain immediately without
      // reading the whole video and mark Range unsupported.
      if (rangeResp.statusCode == HttpStatus.ok) {
        final len = rangeResp.contentLength;
        if (len > 0) _cachedLength = len;
        final acceptRanges =
            rangeResp.headers.value(HttpHeaders.acceptRangesHeader);
        final accepts =
            acceptRanges != null && acceptRanges.toLowerCase().contains('bytes');
        _supportsRange = accepts && _cachedLength > 0;
        return (
          length: _cachedLength > 0 ? _cachedLength : 0,
          supportsRange: _supportsRange!,
        );
      }

      await rangeResp.drain<void>();
      _supportsRange = false;
      return (length: 0, supportsRange: false);
    } catch (_) {
      _supportsRange = false;
      return (length: 0, supportsRange: false);
    }
  }

  @override
  Future<int> getLength() async {
    if (_cachedLength > 0) return _cachedLength;
    final res = await probe();
    return res.length;
  }

  @override
  Stream<Uint8List> openRange(int start, int end) async* {
    if (end <= start) return;
    final client = _getClient();
    var cursor = start;

    while (cursor < end) {
      final rawWin = windowBytesProvider?.call() ?? maxWindowBytes;
      final windowSize = rawWin > 0 ? rawWin : (end - cursor);
      final winEnd = (cursor + windowSize) < end ? (cursor + windowSize) : end;
      final sw = Stopwatch()..start();
      var response = await _sendFollowingRedirects(
        client: client,
        method: 'GET',
        target: _resolvedUri ?? uri,
        extraHeaders: {
          HttpHeaders.rangeHeader: 'bytes=$cursor-${winEnd - 1}',
        },
      );
      sw.stop();
      onTtfbSample?.call(sw.elapsedMilliseconds);
      if ((response.statusCode == HttpStatus.forbidden ||
              response.statusCode == HttpStatus.gone) &&
          _resolvedUri != null &&
          _resolvedUri != uri) {
        // Signed 302 CDN URL may have expired; re-resolve from the origin URI.
        await response.drain<void>();
        _resolvedUri = null;
        response = await _sendFollowingRedirects(
          client: client,
          method: 'GET',
          target: uri,
          extraHeaders: {
            HttpHeaders.rangeHeader: 'bytes=$cursor-${winEnd - 1}',
          },
        );
      }
      if (response.statusCode != HttpStatus.partialContent &&
          response.statusCode != HttpStatus.ok) {
        await response.drain<void>();
        throw HttpException(
          'HTTP ${response.statusCode} while reading bytes $cursor-${winEnd - 1}',
          uri: _resolvedUri ?? uri,
        );
      }

      final expected = winEnd - cursor;
      var remaining = expected;
      var receivedInWindow = 0;
      final bodySw = Stopwatch()..start();
      await for (final chunk in response) {
        if (chunk.isEmpty) continue;
        final bytes = chunk is Uint8List ? chunk : Uint8List.fromList(chunk);
        if (bytes.length > remaining) {
          final slice = Uint8List.sublistView(bytes, 0, remaining);
          onNetworkBytes?.call(slice.length);
          yield slice;
          receivedInWindow += slice.length;
          remaining = 0;
          break;
        }
        onNetworkBytes?.call(bytes.length);
        yield bytes;
        receivedInWindow += bytes.length;
        remaining -= bytes.length;
        if (remaining <= 0) break;
      }
      bodySw.stop();
      if (receivedInWindow >= 48 * 1024) {
        onBurstTransfer?.call(receivedInWindow, bodySw.elapsedMicroseconds);
      }

      if (receivedInWindow <= 0) break;
      cursor += receivedInWindow;
      if (response.statusCode == HttpStatus.ok) {
        // Server ignored Range and returned from offset 0; stop after first pass.
        break;
      }
    }
  }

  Future<HttpClientResponse> _sendFollowingRedirects({
    required HttpClient client,
    required String method,
    required Uri target,
    Map<String, String> extraHeaders = const {},
  }) async {
    var current = target;
    final initialOrigin = target.hasScheme && target.host.isNotEmpty
        ? '${target.scheme.toLowerCase()}://${target.host.toLowerCase()}:${target.port}'
        : '';
    for (var hop = 0; hop <= maxRedirects; hop++) {
      final currentOrigin = current.hasScheme && current.host.isNotEmpty
          ? '${current.scheme.toLowerCase()}://${current.host.toLowerCase()}:${current.port}'
          : '';
      final isCrossOrigin =
          initialOrigin.isNotEmpty && currentOrigin != initialOrigin;
      final req = await client.openUrl(method, current);
      req.followRedirects = false;
      headers.forEach((k, v) {
        if (v.trim().isEmpty) return;
        final lowerKey = k.toLowerCase();
        // Strip Authorization credentials when following cross-origin 3xx
        // redirects (e.g. OpenList/AList 302 to 115/Aliyun/Quark CDN) so
        // third-party CDNs do not reject the request with 400/403.
        if (isCrossOrigin &&
            (lowerKey == 'authorization' ||
                lowerKey == 'proxy-authorization')) {
          return;
        }
        req.headers.set(k, v);
      });
      extraHeaders.forEach(req.headers.set);
      final resp = await req.close();
      if (_isRedirect(resp.statusCode)) {
        final location = resp.headers.value(HttpHeaders.locationHeader);
        await resp.drain<void>();
        if (location == null || location.isEmpty) {
          return resp;
        }
        current = current.resolve(location);
        _resolvedUri = current;
        continue;
      }
      _resolvedUri = current;
      return resp;
    }
    throw HttpException('Too many redirects ($maxRedirects)', uri: target);
  }

  static bool _isRedirect(int code) =>
      code == HttpStatus.movedPermanently ||
      code == HttpStatus.found ||
      code == HttpStatus.seeOther ||
      code == HttpStatus.temporaryRedirect ||
      code == HttpStatus.permanentRedirect;

  static int? _parseTotalFromContentRange(String? header) {
    if (header == null || header.isEmpty) return null;
    final slash = header.lastIndexOf('/');
    if (slash < 0 || slash + 1 >= header.length) return null;
    final totalStr = header.substring(slash + 1).trim();
    if (totalStr == '*') return null;
    return int.tryParse(totalStr);
  }
}
