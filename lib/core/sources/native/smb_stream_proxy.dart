import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart' show debugPrint, visibleForTesting;
import 'package:path/path.dart' as p;

import '../../cache/network_cache_policy.dart';
import 'random_access_byte_source.dart';

/// Resolver callback that returns a [RandomAccessByteSource] for a registered
/// `sourceId` and `relativePath`.
typedef ByteSourceResolver = Future<RandomAccessByteSource?> Function(
  String sourceId,
  String relativePath,
);

/// Local loopback (`127.0.0.1`) HTTP `Range` proxy server.
///
/// Translates standard HTTP `GET`/`HEAD` requests (including RFC 7233 `Range`
/// headers) from `media_kit` into random-access byte reads from SMB shares.
/// Protected by a random per-session [sessionToken] query parameter so other
/// apps on the device cannot enumerate or fetch private streams.
class SmbStreamProxy {
  SmbStreamProxy({
    required this.resolver,
    this.useExternalUpstreamMeter = false,
  });

  final ByteSourceResolver resolver;

  /// When `true`, speed reporting is driven solely by [recordUpstreamBytes]
  /// (actual SMB / HTTP network reads) rather than loopback pipe writes,
  /// preventing local disk/RAM cache hits from inflating speed to 300+ MB/s.
  final bool useExternalUpstreamMeter;

  HttpServer? _server;
  String? _sessionToken;
  Future<void>? _lifecycleLock;
  final StreamController<int> _speedController =
      StreamController<int>.broadcast();
  final DownloadSpeedTracker _speedTracker =
      DownloadSpeedTracker(windowMs: 2000);
  Timer? _speedTimer;
  int _activeStreams = 0;

  bool get isRunning => _server != null;
  int? get port {
    final server = _server;
    if (server == null) return null;
    try {
      return server.port;
    } catch (_) {
      return null;
    }
  }
  String? get sessionToken => _sessionToken;

  /// Records [bytes] actually fetched from an upstream network socket
  /// (excluding local disk/RAM cache hits) for accurate speed display.
  void recordUpstreamBytes(int bytes) {
    if (bytes <= 0) return;
    _speedTracker.record(bytes);
    _ensureSpeedTimer();
  }

  /// Emits real-time upstream network transfer speed in bytes/sec while streaming.
  Stream<int> get speedBytesPerSecondStream => _speedController.stream;

  Future<bool> _probePortAlive(int port) async {
    Socket? socket;
    try {
      socket = await Socket.connect(
        InternetAddress.loopbackIPv4,
        port,
        timeout: const Duration(milliseconds: 300),
      );
      return true;
    } catch (_) {
      return false;
    } finally {
      try {
        socket?.destroy();
      } catch (_) {}
    }
  }

  Future<void> _bindFreshServer() async {
    final oldServer = _server;
    _server = null;
    if (oldServer != null) {
      try {
        await oldServer.close(force: true);
      } catch (_) {}
    }
    _sessionToken ??= _generateToken();
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    _server = server;
    server.listen(
      _handleRequest,
      onError: (Object error, StackTrace _) {
        debugPrint('[SmbStreamProxy] server stream error: $error');
        if (identical(_server, server)) {
          _server = null;
        }
      },
      onDone: () {
        if (identical(_server, server)) {
          _server = null;
        }
      },
    );
  }

  /// Starts the loopback HTTP server on an ephemeral port if not already running.
  ///
  /// When [verifyAlive] is `true` (defaults to `true` on iOS, where background
  /// suspension can reclaim listening sockets without closing the Dart handle),
  /// probes the bound loopback port and automatically rebinds if dead.
  Future<void> start({bool? verifyAlive}) async {
    while (_lifecycleLock != null) {
      await _lifecycleLock;
    }
    final completer = Completer<void>();
    _lifecycleLock = completer.future;
    try {
      final server = _server;
      if (server != null) {
        final shouldVerify = verifyAlive ?? Platform.isIOS;
        final boundPort = port;
        if (boundPort != null &&
            (!shouldVerify || await _probePortAlive(boundPort))) {
          return;
        }
        debugPrint(
          '[SmbStreamProxy] loopback port $boundPort is dead (reclaimed by OS); rebinding...',
        );
      }
      await _bindFreshServer();
    } finally {
      if (identical(_lifecycleLock, completer.future)) {
        _lifecycleLock = null;
      }
      completer.complete();
    }
  }

  /// Verifies that an already-started loopback server is still accepting
  /// connections and rebinds it if the OS (e.g. iOS background suspension)
  /// reclaimed the listening socket. No-op if the proxy was never started.
  Future<void> ensureAlive() async {
    if (_server == null) return;
    await start(verifyAlive: true);
  }

  /// Forces the loopback server to close and rebind on a fresh port.
  Future<void> restart() async {
    while (_lifecycleLock != null) {
      await _lifecycleLock;
    }
    final completer = Completer<void>();
    _lifecycleLock = completer.future;
    try {
      await _bindFreshServer();
    } finally {
      if (identical(_lifecycleLock, completer.future)) {
        _lifecycleLock = null;
      }
      completer.complete();
    }
  }

  /// Test-only helper that closes the OS socket while keeping `_server`
  /// non-null to simulate iOS background socket reclamation.
  @visibleForTesting
  Future<void> simulateOsSocketReclaimForTest() async {
    final server = _server;
    if (server != null) {
      await server.close(force: true);
      _server = server;
    }
  }

  /// Stops the HTTP server cleanly.
  Future<void> stop() async {
    _speedTimer?.cancel();
    _speedTimer = null;
    _speedTracker.reset();
    _activeStreams = 0;
    if (!_speedController.isClosed) {
      _speedController.add(0);
    }
    final server = _server;
    _server = null;
    _sessionToken = null;
    if (server != null) {
      await server.close(force: true);
    }
  }

  void _ensureSpeedTimer() {
    if (_speedTimer != null) return;
    _speedTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      final bps = _speedTracker.currentSpeed().round();
      if (!_speedController.isClosed) {
        _speedController.add(bps);
      }
      if (_activeStreams <= 0 && bps == 0) {
        _speedTimer?.cancel();
        _speedTimer = null;
      }
    });
  }

  /// Builds an authenticated loopback URL for the given [sourceId] and [relativePath].
  Uri buildStreamUri({
    required String sourceId,
    required String relativePath,
  }) {
    final server = _server;
    final token = _sessionToken;
    if (server == null || token == null) {
      throw StateError('SmbStreamProxy must be started before building URIs.');
    }
    return Uri(
      scheme: 'http',
      host: InternetAddress.loopbackIPv4.address,
      port: server.port,
      path: '/stream',
      queryParameters: {
        'token': token,
        'source': sourceId,
        'path': relativePath,
      },
    );
  }

  Future<void> _handleRequest(HttpRequest request) async {
    final response = request.response;
    try {
      if (request.uri.path != '/stream') {
        response.statusCode = HttpStatus.notFound;
        await response.close();
        return;
      }

      if (request.method != 'GET' && request.method != 'HEAD') {
        response.statusCode = HttpStatus.methodNotAllowed;
        await response.close();
        return;
      }

      final token = request.uri.queryParameters['token'];
      if (token == null || token != _sessionToken) {
        response.statusCode = HttpStatus.forbidden;
        await response.close();
        return;
      }

      final sourceId = request.uri.queryParameters['source'];
      final relativePath = request.uri.queryParameters['path'];
      if (sourceId == null ||
          sourceId.isEmpty ||
          relativePath == null ||
          relativePath.isEmpty) {
        response.statusCode = HttpStatus.badRequest;
        await response.close();
        return;
      }

      final byteSource = await resolver(sourceId, relativePath);
      if (byteSource == null) {
        debugPrint(
          '[SmbStreamProxy] 404 byteSource=null source=$sourceId path=$relativePath',
        );
        response.statusCode = HttpStatus.notFound;
        await response.close();
        return;
      }

      final totalLength = await byteSource.getLength();
      response.headers.set(HttpHeaders.acceptRangesHeader, 'bytes');
      response.headers.set(
        HttpHeaders.contentTypeHeader,
        byteSource.contentType,
      );

      final rangeHeader = request.headers.value(HttpHeaders.rangeHeader);
      if (rangeHeader == null || rangeHeader.isEmpty) {
        response.statusCode = HttpStatus.ok;
        response.headers.contentLength = totalLength;
        if (request.method == 'HEAD') {
          await response.close();
          return;
        }
        await _pipeStream(byteSource.openRange(0, totalLength), response);
        return;
      }

      final parsed = _parseRangeHeader(rangeHeader, totalLength);
      if (parsed == null) {
        response.statusCode = HttpStatus.requestedRangeNotSatisfiable;
        response.headers.set(
          HttpHeaders.contentRangeHeader,
          'bytes */$totalLength',
        );
        await response.close();
        return;
      }

      final (start, endInclusive) = parsed;
      final contentLength = endInclusive - start + 1;
      response.statusCode = HttpStatus.partialContent;
      response.headers.set(
        HttpHeaders.contentRangeHeader,
        'bytes $start-$endInclusive/$totalLength',
      );
      response.headers.contentLength = contentLength;

      if (request.method == 'HEAD') {
        await response.close();
        return;
      }

      await _pipeStream(
        byteSource.openRange(start, endInclusive + 1),
        response,
      );
    } on SocketException {
      // Client disconnected (e.g. user swiped to next video).
    } on HttpException {
      // Connection closed mid-stream.
    } catch (e) {
      debugPrint('[SmbStreamProxy] 500 error: $e');
      try {
        response.statusCode = HttpStatus.internalServerError;
        await response.close();
      } catch (_) {}
    }
  }

  Future<void> _pipeStream(
    Stream<List<int>> source,
    HttpResponse response,
  ) async {
    _activeStreams++;
    _ensureSpeedTimer();
    response.bufferOutput = false;
    var clientClosed = false;
    final doneCompleter = Completer<void>();
    StreamSubscription<List<int>>? sub;
    var unflushedBytes = 0;
    var sentFirstChunk = false;

    void finish([Object? error, StackTrace? st]) {
      if (doneCompleter.isCompleted) return;
      if (error != null && !clientClosed) {
        doneCompleter.completeError(error, st);
      } else {
        doneCompleter.complete();
      }
    }

    unawaited(
      response.done.then<void>(
        (_) {
          clientClosed = true;
          final activeSub = sub;
          sub = null;
          if (activeSub != null) {
            unawaited(activeSub.cancel().catchError((_) {}));
          }
          finish();
        },
        onError: (_) {
          clientClosed = true;
          final activeSub = sub;
          sub = null;
          if (activeSub != null) {
            unawaited(activeSub.cancel().catchError((_) {}));
          }
          finish();
        },
      ),
    );

    try {
      sub = source.listen(
        (chunk) {
          if (clientClosed || chunk.isEmpty) return;
          if (!useExternalUpstreamMeter) {
            _speedTracker.record(chunk.length);
          }
          try {
            response.add(chunk);
          } catch (_) {
            clientClosed = true;
            final activeSub = sub;
            sub = null;
            if (activeSub != null) {
              unawaited(activeSub.cancel().catchError((_) {}));
            }
            finish();
            return;
          }
          unflushedBytes += chunk.length;
          // Flush immediately on the very first chunk for instant TTFB, then
          // every 256 KB to enforce real TCP backpressure when mpv's demuxer
          // buffer fills up.
          if (!sentFirstChunk || unflushedBytes >= 256 * 1024) {
            sentFirstChunk = true;
            unflushedBytes = 0;
            final activeSub = sub;
            activeSub?.pause();
            response.flush().then<void>(
              (_) {
                if (!clientClosed) {
                  activeSub?.resume();
                }
              },
              onError: (_) {
                clientClosed = true;
                if (activeSub != null) {
                  unawaited(activeSub.cancel().catchError((_) {}));
                }
                finish();
              },
            );
          }
        },
        onError: (Object e, StackTrace st) {
          finish(e, st);
        },
        onDone: finish,
        cancelOnError: true,
      );

      await doneCompleter.future;
      final activeSub = sub;
      sub = null;
      if (activeSub != null) {
        await activeSub.cancel().catchError((_) {});
      }
      if (!clientClosed) {
        await response.flush();
        await response.close();
      }
    } on SocketException {
      // Client disconnected (e.g. seek or swipe).
    } on HttpException {
      // Connection closed mid-stream.
    } catch (_) {
      if (!clientClosed) rethrow;
    } finally {
      final leftover = sub;
      sub = null;
      if (leftover != null) {
        unawaited(leftover.cancel().catchError((_) {}));
      }
      _activeStreams = (_activeStreams - 1).clamp(0, 1 << 20);
    }
  }

  /// Parses `bytes=start-end`, `bytes=start-`, or `bytes=-suffix`.
  /// Returns `(start, endInclusive)` or `null` when unsatisfiable.
  (int, int)? _parseRangeHeader(String header, int totalLength) {
    if (totalLength <= 0 || !header.startsWith('bytes=')) return null;
    final rangeSpec = header.substring('bytes='.length).split(',').first.trim();
    final parts = rangeSpec.split('-');
    if (parts.length != 2) return null;

    final startStr = parts[0].trim();
    final endStr = parts[1].trim();

    if (startStr.isEmpty && endStr.isEmpty) return null;

    if (startStr.isEmpty) {
      // Suffix byte range: bytes=-500
      final suffixLength = int.tryParse(endStr);
      if (suffixLength == null || suffixLength <= 0) return null;
      final start = (totalLength - suffixLength).clamp(0, totalLength - 1);
      return (start, totalLength - 1);
    }

    final start = int.tryParse(startStr);
    if (start == null || start < 0 || start >= totalLength) return null;

    if (endStr.isEmpty) {
      return (start, totalLength - 1);
    }

    final end = int.tryParse(endStr);
    if (end == null || end < start) return null;
    final clampedEnd = end >= totalLength ? totalLength - 1 : end;
    return (start, clampedEnd);
  }

  String _generateToken() {
    final rng = Random.secure();
    final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Guesses standard video MIME type from file extension.
  static String mimeTypeForPath(String filePath) {
    switch (p.extension(filePath).toLowerCase()) {
      case '.mp4':
      case '.m4v':
        return 'video/mp4';
      case '.mkv':
        return 'video/x-matroska';
      case '.webm':
        return 'video/webm';
      case '.mov':
        return 'video/quicktime';
      case '.avi':
        return 'video/x-msvideo';
      case '.flv':
        return 'video/x-flv';
      case '.mpg':
      case '.mpeg':
        return 'video/mpeg';
      case '.ts':
        return 'video/mp2t';
      default:
        return 'application/octet-stream';
    }
  }
}
