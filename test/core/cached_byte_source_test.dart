import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:aix_player/core/cache/network_video_cache_io.dart';
import 'package:aix_player/core/sources/native/cached_byte_source.dart';
import 'package:aix_player/core/sources/native/http_range_byte_source.dart';
import 'package:aix_player/core/sources/native/random_access_byte_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

class _CountingByteSource implements RandomAccessByteSource {
  _CountingByteSource(this._data);

  final Uint8List _data;
  int upstreamBytesRead = 0;
  int rangeRequests = 0;
  int lengthCalls = 0;

  @override
  final String contentType = 'video/mp4';

  @override
  Future<int> getLength() async {
    lengthCalls++;
    return _data.length;
  }

  @override
  Stream<Uint8List> openRange(int start, int end) async* {
    rangeRequests++;
    var offset = start;
    const chunk = 64;
    while (offset < end) {
      final next = (offset + chunk) > end ? end : (offset + chunk);
      final slice = Uint8List.fromList(_data.sublist(offset, next));
      upstreamBytesRead += slice.length;
      yield slice;
      offset = next;
    }
  }
}

Future<Uint8List> _collect(Stream<Uint8List> stream) async {
  final builder = BytesBuilder(copy: false);
  await for (final chunk in stream) {
    builder.add(chunk);
  }
  return builder.takeBytes();
}

Uint8List _patternBytes(int length) {
  return Uint8List.fromList(List<int>.generate(length, (i) => (i * 31 + 7) & 0xff));
}

void main() {
  group('ByteRange interval helpers', () {
    test('mergeByteRanges sorts and merges overlapping/adjacent ranges', () {
      final merged = mergeByteRanges(const [
        ByteRange(50, 80),
        ByteRange(0, 20),
        ByteRange(20, 40),
        ByteRange(70, 120),
        ByteRange(200, 200), // empty ignored
      ]);
      expect(merged, const [ByteRange(0, 40), ByteRange(50, 120)]);
    });

    test('planByteSegments splits covered and uncovered slices accurately', () {
      final segments = planByteSegments(
        10,
        100,
        const [ByteRange(0, 30), ByteRange(50, 80)],
      );
      expect(segments, const [
        (start: 10, end: 30, isCached: true),
        (start: 30, end: 50, isCached: false),
        (start: 50, end: 80, isCached: true),
        (start: 80, end: 100, isCached: false),
      ]);
    });
  });

  group('RangeDiskCache & CachingRandomAccessByteSource', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('aix_range_cache_');
    });

    tearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('persists out-of-order writes and reloads index across instances',
        () async {
      final payload = _patternBytes(1000);
      final basePath = p.join(tempDir.path, 'video_ooo');
      final cache1 = RangeDiskCache(
        basePath: basePath,
        flushThresholdBytes: 1,
      );
      await cache1.setMetadata(totalLength: payload.length, contentType: 'video/mp4');
      // Write tail (MP4 moov simulation) BEFORE head.
      await cache1.writeBytes(800, Uint8List.sublistView(payload, 800, 1000));
      await cache1.writeBytes(0, Uint8List.sublistView(payload, 0, 200));
      await cache1.flushIndex();

      // Reload from disk using a fresh instance.
      final cache2 = RangeDiskCache(basePath: basePath);
      expect(await cache2.getTotalLength(), 1000);
      expect(await cache2.getCoveredRanges(), const [
        ByteRange(0, 200),
        ByteRange(800, 1000),
      ]);
      expect(await cache2.readSlice(0, 200), payload.sublist(0, 200));
      expect(await cache2.readSlice(800, 1000), payload.sublist(800, 1000));
    });

    test('serves cached head from disk and fetches only missing suffix on replay',
        () async {
      final payload = _patternBytes(1024);
      final basePath = p.join(tempDir.path, 'video_replay');
      final upstream1 = _CountingByteSource(payload);
      final cached1 = CachingRandomAccessByteSource(
        inner: upstream1,
        diskCache: RangeDiskCache(basePath: basePath, flushThresholdBytes: 1),
      );

      expect(await cached1.getLength(), 1024);
      final head1 = await _collect(cached1.openRange(0, 256));
      final tail1 = await _collect(cached1.openRange(900, 1024));
      expect(head1, payload.sublist(0, 256));
      expect(tail1, payload.sublist(900, 1024));
      expect(upstream1.upstreamBytesRead, 256 + 124);

      // Simulate re-entering the video later with a brand-new cache handle.
      final upstream2 = _CountingByteSource(payload);
      final cached2 = CachingRandomAccessByteSource(
        inner: upstream2,
        diskCache: RangeDiskCache(basePath: basePath, flushThresholdBytes: 1),
      );

      // Metadata served without touching upstream.
      expect(await cached2.getLength(), 1024);
      expect(upstream2.lengthCalls, 0);

      // Replaying cached head consumes ZERO upstream bytes.
      final head2 = await _collect(cached2.openRange(0, 256));
      expect(head2, payload.sublist(0, 256));
      expect(upstream2.upstreamBytesRead, 0);

      // Reading across boundary fetches ONLY the missing [256, 900) gap.
      final full = await _collect(cached2.openRange(0, 1024));
      expect(full, payload);
      expect(upstream2.upstreamBytesRead, 900 - 256);

      // Entire video is now marked complete on disk.
      expect(await cached2.diskCache.isComplete(), isTrue);
    });

    test('bypasses disk cache completely when disabled', () async {
      final payload = _patternBytes(256);
      final basePath = p.join(tempDir.path, 'video_disabled');
      final upstream = _CountingByteSource(payload);
      final cached = CachingRandomAccessByteSource(
        inner: upstream,
        diskCache: RangeDiskCache(basePath: basePath),
        isCacheEnabled: () => false,
      );

      final out = await _collect(cached.openRange(0, 128));
      expect(out, payload.sublist(0, 128));
      expect(await File('$basePath.rcache').exists(), isFalse);
      expect(await File('$basePath.rcache.idx').exists(), isFalse);
    });

    test('NetworkVideoCache stats, prune, and remove manage .rcache pairs cleanly',
        () async {
      final payload = _patternBytes(512);
      final netCache = NetworkVideoCache(overrideDirectory: tempDir);
      final basePath = await netCache.rangeCacheBasePath('item_range');
      final disk = RangeDiskCache(basePath: basePath, flushThresholdBytes: 1);
      await disk.setMetadata(totalLength: 1024, contentType: 'video/mp4');
      await disk.writeBytes(0, payload);
      await disk.flushIndex();

      // Incomplete .rcache must NOT be returned as a full cached file.
      expect(await netCache.getCachedFilePath('item_range'), isNull);
      expect(await netCache.filterCachedIds(['item_range']), isEmpty);

      // Stats count the .rcache data file bytes (ignoring .rcache.idx metadata).
      final stats = await netCache.getCacheStats();
      expect(stats.fileCount, 1);
      expect(stats.bytes, 512);

      // Prune with smaller cap deletes both .rcache and .rcache.idx.
      await netCache.prune(maxBytes: 100);
      expect(await File('$basePath.rcache').exists(), isFalse);
      expect(await File('$basePath.rcache.idx').exists(), isFalse);

      // removeCachedItem also cleans up range cache pairs.
      await disk.writeBytes(0, payload);
      await disk.flushIndex();
      expect(await netCache.removeCachedItem('item_range'), isTrue);
      expect(await File('$basePath.rcache').exists(), isFalse);
      expect(await File('$basePath.rcache.idx').exists(), isFalse);
    });
  });

  group('HttpRangeByteSource', () {
    late HttpServer server;
    late Uint8List payload;
    final receivedAuth = <String?>[];
    final receivedReferer = <String?>[];

    setUp(() async {
      payload = _patternBytes(1024);
      receivedAuth.clear();
      receivedReferer.clear();
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((req) async {
        receivedAuth.add(req.headers.value(HttpHeaders.authorizationHeader));
        receivedReferer.add(req.headers.value(HttpHeaders.refererHeader));
        final path = req.uri.path;
        if (path == '/redirect.mp4') {
          req.response.statusCode = HttpStatus.found;
          req.response.headers.set(HttpHeaders.locationHeader, '/video.mp4');
          await req.response.close();
          return;
        }
        if (path == '/no-range.mp4') {
          req.response.statusCode = HttpStatus.ok;
          req.response.headers.contentLength = payload.length;
          req.response.add(payload);
          await req.response.close();
          return;
        }
        if (path == '/video.mp4') {
          final range = req.headers.value(HttpHeaders.rangeHeader);
          if (range != null && range.startsWith('bytes=')) {
            final parts = range.substring(6).split('-');
            final s = int.parse(parts[0]);
            final e = parts[1].isEmpty ? payload.length - 1 : int.parse(parts[1]);
            req.response.statusCode = HttpStatus.partialContent;
            req.response.headers.set(HttpHeaders.acceptRangesHeader, 'bytes');
            req.response.headers.set(
              HttpHeaders.contentRangeHeader,
              'bytes $s-$e/${payload.length}',
            );
            req.response.headers.contentLength = e - s + 1;
            req.response.add(payload.sublist(s, e + 1));
            await req.response.close();
            return;
          }
          req.response.statusCode = HttpStatus.ok;
          req.response.headers.contentLength = payload.length;
          req.response.add(payload);
          await req.response.close();
          return;
        }
        req.response.statusCode = HttpStatus.notFound;
        await req.response.close();
      });
    });

    tearDown(() async {
      await server.close(force: true);
    });

    test('follows redirects, sends auth/referer headers, and reads byte ranges',
        () async {
      final source = HttpRangeByteSource(
        uri: Uri.parse('http://127.0.0.1:${server.port}/redirect.mp4'),
        headers: const {
          'Authorization': 'Basic dXNlcjpwYXNz',
          'Referer': 'https://example.com/',
        },
      );
      final probe = await source.probe();
      expect(probe.supportsRange, isTrue);
      expect(probe.length, 1024);

      final slice = await _collect(source.openRange(100, 350));
      expect(slice, payload.sublist(100, 350));
      expect(receivedAuth.every((v) => v == 'Basic dXNlcjpwYXNz'), isTrue);
      expect(receivedReferer.every((v) => v == 'https://example.com/'), isTrue);
    });

    test('marks supportsRange=false when server ignores Range header', () async {
      final source = HttpRangeByteSource(
        uri: Uri.parse('http://127.0.0.1:${server.port}/no-range.mp4'),
      );
      final probe = await source.probe();
      expect(probe.supportsRange, isFalse);
    });

    test('isDirectHttpVideoUri skips HLS playlists', () {
      expect(
        HttpRangeByteSource.isDirectHttpVideoUri(
          Uri.parse('https://example.com/movie.mp4'),
        ),
        isTrue,
      );
      expect(
        HttpRangeByteSource.isDirectHttpVideoUri(
          Uri.parse('https://example.com/live/index.m3u8?token=abc'),
        ),
        isFalse,
      );
    });

    test('windows openRange requests to maxWindowBytes without gaps', () async {
      final requestedRanges = <String>[];
      final windowedServer = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => windowedServer.close(force: true));
      windowedServer.listen((req) async {
        final range = req.headers.value(HttpHeaders.rangeHeader)!;
        requestedRanges.add(range);
        final parts = range.substring(6).split('-');
        final s = int.parse(parts[0]);
        final e = int.parse(parts[1]);
        req.response.statusCode = HttpStatus.partialContent;
        req.response.headers.set(HttpHeaders.acceptRangesHeader, 'bytes');
        req.response.headers.set(
          HttpHeaders.contentRangeHeader,
          'bytes $s-$e/${payload.length}',
        );
        req.response.headers.contentLength = e - s + 1;
        req.response.add(payload.sublist(s, e + 1));
        await req.response.close();
      });

      final source = HttpRangeByteSource(
        uri: Uri.parse('http://127.0.0.1:${windowedServer.port}/video.mp4'),
        maxWindowBytes: 256,
      );
      addTearDown(source.dispose);

      final out = await _collect(source.openRange(0, payload.length));
      expect(out, payload);
      expect(requestedRanges, const [
        'bytes=0-255',
        'bytes=256-511',
        'bytes=512-767',
        'bytes=768-1023',
      ]);
    });

    test('supports dynamic windowBytesProvider and reports TTFB samples', () async {
      final requestedRanges = <String>[];
      final ttfbSamples = <int>[];
      final dynServer = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => dynServer.close(force: true));
      dynServer.listen((req) async {
        final range = req.headers.value(HttpHeaders.rangeHeader)!;
        requestedRanges.add(range);
        final parts = range.substring(6).split('-');
        final s = int.parse(parts[0]);
        final e = int.parse(parts[1]);
        req.response.statusCode = HttpStatus.partialContent;
        req.response.headers.set(HttpHeaders.acceptRangesHeader, 'bytes');
        req.response.headers.set(
          HttpHeaders.contentRangeHeader,
          'bytes $s-$e/${payload.length}',
        );
        req.response.headers.contentLength = e - s + 1;
        req.response.add(payload.sublist(s, e + 1));
        await req.response.close();
      });

      var dynamicWindow = 256;
      final source = HttpRangeByteSource(
        uri: Uri.parse('http://127.0.0.1:${dynServer.port}/video.mp4'),
        windowBytesProvider: () {
          final current = dynamicWindow;
          dynamicWindow = 512; // Widen after first window
          return current;
        },
        onTtfbSample: ttfbSamples.add,
      );
      addTearDown(source.dispose);

      final out = await _collect(source.openRange(0, payload.length));
      expect(out, payload);
      expect(requestedRanges, const [
        'bytes=0-255',
        'bytes=256-767',
        'bytes=768-1023',
      ]);
      expect(ttfbSamples.length, 3);
    });
  });
}
