import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import 'package:aix_player/core/sources/native/random_access_byte_source.dart';
import 'package:aix_player/core/sources/native/smb_stream_proxy.dart';

void main() {
  late Uint8List payload;
  late SmbStreamProxy proxy;
  late http.Client client;

  setUp(() async {
    payload = Uint8List.fromList(List<int>.generate(1024, (i) => i % 256));
    proxy = SmbStreamProxy(
      resolver: (sourceId, path) async {
        if (sourceId == 'nas_1' && path == 'movie.mp4') {
          return MemoryByteSource(payload, contentType: 'video/mp4');
        }
        return null;
      },
    );
    await proxy.start();
    client = http.Client();
  });

  tearDown(() async {
    client.close();
    await proxy.stop();
  });

  test('rejects requests without valid session token with 403', () async {
    final uri = Uri(
      scheme: 'http',
      host: '127.0.0.1',
      port: proxy.port,
      path: '/stream',
      queryParameters: {
        'token': 'wrong-token',
        'source': 'nas_1',
        'path': 'movie.mp4',
      },
    );
    final resp = await client.get(uri);
    expect(resp.statusCode, HttpStatus.forbidden);
  });

  test('serves full content (200) with Accept-Ranges header', () async {
    final uri = proxy.buildStreamUri(sourceId: 'nas_1', relativePath: 'movie.mp4');
    final resp = await client.get(uri);
    expect(resp.statusCode, HttpStatus.ok);
    expect(resp.headers['accept-ranges'], 'bytes');
    expect(resp.bodyBytes, payload);
  });

  test('serves exact byte slice (206 Partial Content) for Range header', () async {
    final uri = proxy.buildStreamUri(sourceId: 'nas_1', relativePath: 'movie.mp4');
    final resp = await client.get(
      uri,
      headers: {'Range': 'bytes=100-199'},
    );
    expect(resp.statusCode, HttpStatus.partialContent);
    expect(resp.headers['content-range'], 'bytes 100-199/1024');
    expect(resp.bodyBytes.length, 100);
    expect(resp.bodyBytes, payload.sublist(100, 200));
  });

  test('returns 416 Range Not Satisfiable for out-of-bounds Range', () async {
    final uri = proxy.buildStreamUri(sourceId: 'nas_1', relativePath: 'movie.mp4');
    final resp = await client.get(
      uri,
      headers: {'Range': 'bytes=2000-3000'},
    );
    expect(resp.statusCode, HttpStatus.requestedRangeNotSatisfiable);
    expect(resp.headers['content-range'], 'bytes */1024');
  });

  test('rebinds automatically when OS reclaims loopback socket (iOS background)', () async {
    final oldPort = proxy.port;
    expect(oldPort, isNotNull);

    // Simulate iOS reclaiming the listening socket while Dart still holds _server.
    await proxy.simulateOsSocketReclaimForTest();
    expect(proxy.isRunning, isTrue);

    await proxy.ensureAlive();
    expect(proxy.isRunning, isTrue);
    expect(proxy.port, isNotNull);

    final uri = proxy.buildStreamUri(sourceId: 'nas_1', relativePath: 'movie.mp4');
    final resp = await client.get(
      uri,
      headers: {'Range': 'bytes=0-15'},
    );
    expect(resp.statusCode, HttpStatus.partialContent);
    expect(resp.bodyBytes, payload.sublist(0, 16));
  });

  test('restart binds a fresh live server and keeps serving requests', () async {
    await proxy.restart();
    final uri = proxy.buildStreamUri(sourceId: 'nas_1', relativePath: 'movie.mp4');
    final resp = await client.get(uri);
    expect(resp.statusCode, HttpStatus.ok);
    expect(resp.bodyBytes, payload);
  });
}
