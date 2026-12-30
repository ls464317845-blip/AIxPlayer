import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:aix_player/core/browser/local_video_downloader_io.dart';
import 'package:aix_player/core/browser/video_sniffer.dart';
import 'package:aix_player/core/cache/network_cache_policy.dart';
import 'package:aix_player/core/cache/network_video_cache.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/sources/remote/webdav_media_source.dart';
import 'package:aix_player/core/theme/app_themes.dart';
import 'package:aix_player/features/browser/in_app_browser_page.dart';
import 'package:aix_player/features/library/cache_tasks_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:path/path.dart' as p;
import 'package:pointycastle/export.dart';

String _propfindXml(String selfHref, List<({String href, bool isDir, int size})> children) {
  final buf = StringBuffer()
    ..writeln('<?xml version="1.0" encoding="utf-8"?>')
    ..writeln('<D:multistatus xmlns:D="DAV:">')
    ..writeln('  <D:response>')
    ..writeln('    <D:href>$selfHref</D:href>')
    ..writeln('    <D:propstat><D:prop><D:resourcetype><D:collection/></D:resourcetype></D:prop></D:propstat>')
    ..writeln('  </D:response>');
  for (final c in children) {
    buf.writeln('  <D:response>');
    buf.writeln('    <D:href>${c.href}</D:href>');
    if (c.isDir) {
      buf.writeln('    <D:propstat><D:prop><D:resourcetype><D:collection/></D:resourcetype></D:prop></D:propstat>');
    } else {
      buf.writeln('    <D:propstat><D:prop><D:getcontentlength>${c.size}</D:getcontentlength></D:prop></D:propstat>');
    }
    buf.writeln('  </D:response>');
  }
  buf.writeln('</D:multistatus>');
  return buf.toString();
}

Uint8List _aesEncrypt(Uint8List plain, Uint8List key, Uint8List iv) {
  final enc = PaddedBlockCipherImpl(
    PKCS7Padding(),
    CBCBlockCipher(AESEngine()),
  )..init(
      true,
      PaddedBlockCipherParameters(ParametersWithIV(KeyParameter(key), iv), null),
    );
  return enc.process(plain);
}

Uint8List _seqIv(int seq) {
  final out = Uint8List(16);
  var v = seq;
  for (var i = 15; i >= 0 && v > 0; i--) {
    out[i] = v & 0xff;
    v >>= 8;
  }
  return out;
}

void main() {
  group('WebDavMediaSource deep directory scan (#11)', () {
    test('defaults maxDepth to 20 and maxItems to 50000', () {
      final source = WebDavMediaSource(
        const SourceConfig(
          id: 'wd_defaults',
          name: 'Default',
          type: MediaSourceType.webdav,
          rootPath: 'https://dav.test/root/',
        ),
      );
      expect(source.maxDepth, 20);
      expect(source.maxItems, 50000);
    });

    test('parseWebDavDate & parseWebDavPropfindXml extract getlastmodified and creationdate', () {
      expect(
        parseWebDavDate('Mon, 23 Dec 2024 14:30:00 GMT'),
        DateTime.utc(2024, 12, 23, 14, 30, 0),
      );
      expect(
        parseWebDavDate('2025-05-01T08:15:30Z'),
        DateTime.utc(2025, 5, 1, 8, 15, 30),
      );
      expect(
        parseWebDavDate('Tue, 02 Jun 2026 10:00:00 +0800'),
        DateTime.utc(2026, 6, 2, 2, 0, 0),
      );

      const xml = '''<?xml version="1.0" encoding="utf-8"?>
<D:multistatus xmlns:D="DAV:">
  <D:response>
    <D:href>/dav/clip_a.mp4</D:href>
    <D:propstat>
      <D:prop>
        <D:getcontentlength>1024</D:getcontentlength>
        <D:getlastmodified>Mon, 23 Dec 2024 14:30:00 GMT</D:getlastmodified>
      </D:prop>
    </D:propstat>
  </D:response>
  <D:response>
    <D:href>/dav/clip_b.mp4</D:href>
    <D:propstat>
      <D:prop>
        <D:getcontentlength>2048</D:getcontentlength>
        <D:creationdate>2026-04-10T09:20:00Z</D:creationdate>
      </D:prop>
    </D:propstat>
  </D:response>
</D:multistatus>''';
      final entries = parseWebDavPropfindXml(
        xml,
        baseUri: Uri.parse('https://dav.test/dav/'),
      );
      expect(entries, hasLength(2));
      expect(entries[0].lastModified, DateTime.utc(2024, 12, 23, 14, 30, 0));
      expect(entries[1].lastModified, DateTime.utc(2026, 4, 10, 9, 20, 0));
    });

    test('scans 6-level nested directories, skips forbidden subdirs, and prevents cycles', () async {
      final responses = <String, String>{
        '/dav/': _propfindXml('/dav/', [
          (href: '/dav/l1/', isDir: true, size: 0),
        ]),
        '/dav/l1/': _propfindXml('/dav/l1/', [
          (href: '/dav/l1/l2/', isDir: true, size: 0),
          (href: '/dav/l1/forbidden/', isDir: true, size: 0),
        ]),
        '/dav/l1/l2/': _propfindXml('/dav/l1/l2/', [
          (href: '/dav/l1/l2/l3/', isDir: true, size: 0),
          (href: '/dav/l1/l2/mid_clip.mkv', isDir: false, size: 2048),
        ]),
        '/dav/l1/l2/l3/': _propfindXml('/dav/l1/l2/l3/', [
          (href: '/dav/l1/l2/l3/l4/', isDir: true, size: 0),
        ]),
        '/dav/l1/l2/l3/l4/': _propfindXml('/dav/l1/l2/l3/l4/', [
          (href: '/dav/l1/l2/l3/l4/l5/', isDir: true, size: 0),
          // Cycle pointing back to root!
          (href: '/dav/', isDir: true, size: 0),
        ]),
        '/dav/l1/l2/l3/l4/l5/': _propfindXml('/dav/l1/l2/l3/l4/l5/', [
          (href: '/dav/l1/l2/l3/l4/l5/l6/', isDir: true, size: 0),
        ]),
        '/dav/l1/l2/l3/l4/l5/l6/': _propfindXml('/dav/l1/l2/l3/l4/l5/l6/', [
          (
            href: '/dav/l1/l2/l3/l4/l5/l6/deep_layer6_video.mp4',
            isDir: false,
            size: 9876543,
          ),
        ]),
      };

      final client = MockClient((req) async {
        expect(req.method, 'PROPFIND');
        if (req.url.path == '/dav/l1/forbidden/') {
          return http.Response('Forbidden', 403);
        }
        final xml = responses[req.url.path];
        if (xml == null) {
          return http.Response('Not Found', 404);
        }
        return http.Response.bytes(utf8.encode(xml), 207);
      });

      final source = WebDavMediaSource(
        const SourceConfig(
          id: 'wd_deep',
          name: 'Deep WebDAV',
          type: MediaSourceType.webdav,
          rootPath: 'https://dav.test/dav/',
        ),
        httpClient: client,
      );

      final items = await source.scanMedia();
      expect(items, hasLength(2));
      final titles = items.map((e) => e.title).toSet();
      expect(titles, containsAll(['mid_clip', 'deep_layer6_video']));
      final deep = items.firstWhere((e) => e.title == 'deep_layer6_video');
      expect(deep.relativePath, 'l1/l2/l3/l4/l5/l6/deep_layer6_video.mp4');
      expect(deep.sizeBytes, 9876543);
      expect(source.lastScanErrors, hasLength(1));
      expect(source.lastScanErrors.first, contains('/dav/l1/forbidden/'));
      await source.dispose();
    });

    test('decodes XML entities (&amp;, &#39;, &quot;, &#x26;) in WebDAV hrefs without 404', () async {
      expect(
        decodeXmlEntities('/dav/Tom%20&amp;%20Jerry/ep&#39;1&#x26;2.mp4'),
        "/dav/Tom%20&%20Jerry/ep'1&2.mp4",
      );
      // Single-pass decoding never double-unescapes &amp;lt;
      expect(decodeXmlEntities('&amp;lt;tag&amp;gt;'), '&lt;tag&gt;');

      final requestedPaths = <String>[];
      final responses = <String, String>{
        '/dav/': _propfindXml('/dav/', [
          (href: '/dav/Tom%20&amp;%20Jerry/', isDir: true, size: 0),
          (href: '/dav/Rock&#39;n&amp;Roll', isDir: true, size: 0),
        ]),
        '/dav/Tom%20&%20Jerry/': _propfindXml('/dav/Tom%20&amp;%20Jerry/', [
          (
            href: '/dav/Tom%20&amp;%20Jerry/S01%20&amp;%20S02.mp4',
            isDir: false,
            size: 123456,
          ),
        ]),
        "/dav/Rock'n&Roll/": _propfindXml('/dav/Rock&#39;n&amp;Roll/', [
          (
            href: '/dav/Rock&#39;n&amp;Roll/Live%20&amp;%20Loud.mkv',
            isDir: false,
            size: 654321,
          ),
        ]),
      };

      final client = MockClient((req) async {
        expect(req.method, 'PROPFIND');
        final rawPath = req.url.path;
        requestedPaths.add(rawPath);
        // Simulate OpenList: literal &amp; in path must 404!
        if (rawPath.contains('&amp;') || rawPath.contains('&#39;')) {
          return http.Response('Not Found', 404);
        }
        final xml = responses[rawPath];
        if (xml == null) {
          return http.Response('Not Found: $rawPath', 404);
        }
        return http.Response.bytes(utf8.encode(xml), 207);
      });

      final source = WebDavMediaSource(
        const SourceConfig(
          id: 'wd_xml_entities',
          name: 'OpenList WebDAV',
          type: MediaSourceType.webdav,
          rootPath: 'https://dav.test/dav/',
        ),
        httpClient: client,
      );

      final items = await source.scanMedia();
      expect(source.lastScanErrors, isEmpty);
      expect(items, hasLength(2));
      expect(requestedPaths, contains('/dav/Tom%20&%20Jerry/'));
      expect(requestedPaths, contains("/dav/Rock'n&Roll/"));
      expect(
        items.map((e) => e.title).toSet(),
        {'S01 & S02', 'Live & Loud'},
      );
      expect(
        items.map((e) => e.uri).toSet(),
        {
          'https://dav.test/dav/Tom%20&%20Jerry/S01%20&%20S02.mp4',
          "https://dav.test/dav/Rock'n&Roll/Live%20&%20Loud.mkv",
        },
      );
      await source.dispose();
    });
  });

  group('VideoSniffer dedup and metadata probe (#12)', () {
    const masterPlaylist = '''
#EXTM3U
#EXT-X-STREAM-INF:BANDWIDTH=4000000,RESOLUTION=1920x1080
1080p/media.m3u8
#EXT-X-STREAM-INF:BANDWIDTH=1500000,RESOLUTION=1280x720
720p/media.m3u8
''';

    const mediaPlaylist1080 = '''
#EXTM3U
#EXT-X-VERSION:3
#EXTINF:10.0,
seg0.ts
#EXTINF:10.0,
seg1.ts
#EXTINF:10.0,
seg2.ts
#EXT-X-ENDLIST
''';

    MockClient buildMockClient() {
      return MockClient((req) async {
        final path = req.url.path;
        if (path.endsWith('/master.m3u8')) {
          return http.Response(masterPlaylist, 200);
        }
        if (path.endsWith('/1080p/media.m3u8') || path.endsWith('/720p/media.m3u8')) {
          return http.Response(mediaPlaylist1080, 200);
        }
        if (path.endsWith('seg0.ts') && req.method == 'HEAD') {
          return http.Response('', 200, headers: {'content-length': '200000'});
        }
        if (path.endsWith('/movie.mp4') && req.method == 'HEAD') {
          return http.Response('', 200, headers: {'content-length': '52428800'});
        }
        return http.Response('not found', 404);
      });
    }

    test('deduplicates Master then Media .m3u8 into 1 entry with duration, size, and variants', () async {
      final sniffer = VideoSniffer(httpClient: buildMockClient());
      final masterHit = sniffer.inspectRequest(
        url: Uri.parse('https://cdn.test/v1/master.m3u8?token=abc'),
        pageTitle: '高清预告片',
      );
      expect(masterHit, isNotNull);

      final probed = await sniffer.probeItem(masterHit!.url);
      expect(probed, isNotNull);
      expect(probed!.isMasterPlaylist, isTrue);
      expect(probed.variants, hasLength(2));
      expect(probed.variants.first.label, '1080p');
      expect(probed.durationSeconds, closeTo(30.0, 0.01));
      // 4,000,000 bps * 30s / 8 = 15,000,000 bytes
      expect(probed.estimatedSizeBytes, 15000000);
      expect(probed.formattedDuration, '00:30');
      expect(probed.formattedSize, '~14.3 MB');

      // Now WebView loads the child media playlist -> must be deduplicated!
      final childHit = sniffer.inspectRequest(
        url: Uri.parse('https://cdn.test/v1/1080p/media.m3u8?token=xyz'),
        pageTitle: '高清预告片',
      );
      expect(childHit, isNull);
      expect(sniffer.count, 1);
    });

    test('merges Media arrived BEFORE Master into 1 entry upon probing Master', () async {
      final sniffer = VideoSniffer(httpClient: buildMockClient());
      final childHit = sniffer.inspectRequest(
        url: Uri.parse('https://cdn.test/v1/1080p/media.m3u8'),
        pageTitle: '同一视频',
      );
      expect(childHit, isNotNull);
      expect(sniffer.count, 1);

      final masterHit = sniffer.inspectRequest(
        url: Uri.parse('https://cdn.test/v1/master.m3u8'),
        pageTitle: '同一视频',
      );
      expect(masterHit, isNotNull);
      expect(sniffer.count, 2);

      await sniffer.probeItem(masterHit!.url);
      // Child media entry must be merged/removed -> count drops back to 1!
      expect(sniffer.count, 1);
      expect(sniffer.items.first.isMasterPlaylist, isTrue);
      expect(sniffer.items.first.effectiveUrl, 'https://cdn.test/v1/1080p/media.m3u8');
    });

    test('normalizes token-only query differences and probes direct MP4 Content-Length', () async {
      final sniffer = VideoSniffer(httpClient: buildMockClient());
      final first = sniffer.inspectRequest(
        url: Uri.parse('https://cdn.test/direct/movie.mp4?token=111&expires=999'),
        pageTitle: '测试直链',
      );
      expect(first, isNotNull);

      final second = sniffer.inspectRequest(
        url: Uri.parse('https://cdn.test/direct/movie.mp4?token=222&expires=1000'),
        pageTitle: '测试直链',
      );
      expect(second, isNull);
      expect(sniffer.count, 1);
      expect(sniffer.items.first.url, contains('token=222'));

      final probed = await sniffer.probeItem(sniffer.items.first.url);
      expect(probed!.estimatedSizeBytes, 52428800);
      expect(probed.formattedSize, '50.0 MB');
      expect(probed.displayFormat, 'MP4');

      expect(sniffer.renameItem(probed.url, '自定义片名'), isTrue);
      expect(sniffer.items.first.title, '自定义片名');
    });
  });

  group('Multi-threaded HLS & MP4 Downloader (#12)', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('dl_v2_test_');
    });

    tearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('downloads HLS concurrently (6 workers), supports arbitrary-segment pause/resume without re-fetching completed segments, and merges AES-128 segments in order', () async {
      const segCount = 12;
      final key = Uint8List.fromList(List.generate(16, (i) => i + 10));
      final plainSegments = <Uint8List>[];
      final encryptedSegments = <Uint8List>[];

      for (var i = 0; i < segCount; i++) {
        // Valid MPEG-TS sync byte 0x47 at 0 and 188 so stripDisguisedHeader keeps it exact.
        final ts = Uint8List(376);
        ts[0] = 0x47;
        ts[1] = i;
        ts[188] = 0x47;
        ts[189] = i;
        plainSegments.add(ts);
        encryptedSegments.add(_aesEncrypt(ts, key, _seqIv(i)));
      }

      final m3u8Buf = StringBuffer()
        ..writeln('#EXTM3U')
        ..writeln('#EXT-X-VERSION:3')
        ..writeln('#EXT-X-MEDIA-SEQUENCE:0')
        ..writeln('#EXT-X-KEY:METHOD=AES-128,URI="https://cdn.test/hls/enc.key"');
      for (var i = 0; i < segCount; i++) {
        m3u8Buf.writeln('#EXTINF:4.0,');
        m3u8Buf.writeln('seg_$i.ts');
      }
      m3u8Buf.writeln('#EXT-X-ENDLIST');
      final m3u8Body = m3u8Buf.toString();

      var activeRequests = 0;
      var maxConcurrentRequests = 0;
      final fetchCounts = <int, int>{};
      var shouldPause = false;
      var completedBeforePause = 0;

      final mockClient = MockClient((req) async {
        final path = req.url.path;
        if (path.endsWith('index.m3u8')) {
          return http.Response(m3u8Body, 200);
        }
        if (path.endsWith('enc.key')) {
          return http.Response.bytes(key, 200);
        }
        final m = RegExp(r'seg_(\d+)\.ts$').firstMatch(path);
        if (m != null) {
          final idx = int.parse(m.group(1)!);
          fetchCounts[idx] = (fetchCounts[idx] ?? 0) + 1;
          activeRequests++;
          if (activeRequests > maxConcurrentRequests) {
            maxConcurrentRequests = activeRequests;
          }
          await Future<void>.delayed(const Duration(milliseconds: 20));
          activeRequests--;
          return http.Response.bytes(encryptedSegments[idx], 200);
        }
        return http.Response('not found', 404);
      });

      final snapshots = <DownloadProgressSnapshot>[];
      const taskId = 'hls_resume_task';

      // Phase 1: Start download and pause after first batch of segments completes.
      await expectLater(
        () => LocalVideoDownloader.downloadToPublicMovies(
          url: 'https://cdn.test/hls/index.m3u8',
          title: 'HLS并发测试',
          isHls: true,
          taskId: taskId,
          concurrency: 6,
          workDirOverride: tempDir,
          httpClient: mockClient,
          isPaused: () => shouldPause,
          onDetailedProgress: (snap) {
            snapshots.add(snap);
            final doneBuckets = snap.segmentProgress.where((v) => v >= 1.0).length;
            if (doneBuckets >= 4) {
              shouldPause = true;
            }
          },
          onSaveFileOverride: (file, title, ext) async => (
            uri: file.path,
            fileName: '$title$ext',
            sizeBytes: await file.length(),
          ),
        ),
        throwsA(isA<DownloadPausedException>()),
      );

      expect(maxConcurrentRequests, greaterThanOrEqualTo(2));
      final segsDir = Directory(p.join(tempDir.path, '${taskId}_segs'));
      final metaFile = File(p.join(segsDir.path, 'meta.json'));
      expect(await metaFile.exists(), isTrue);
      final metaJson = jsonDecode(await metaFile.readAsString()) as Map;
      final savedDone = (metaJson['completedIndices'] as List).cast<num>().map((e) => e.toInt()).toSet();
      expect(savedDone, isNotEmpty);
      completedBeforePause = savedDone.length;

      // Record fetch counts before resuming.
      final countsBeforeResume = Map<int, int>.from(fetchCounts);

      // Phase 2: Resume the same task and finish.
      shouldPause = false;
      Uint8List? savedBytes;
      String? savedExt;
      final res = await LocalVideoDownloader.downloadToPublicMovies(
        url: 'https://cdn.test/hls/index.m3u8',
        title: 'HLS并发测试',
        isHls: true,
        taskId: taskId,
        concurrency: 6,
        workDirOverride: tempDir,
        httpClient: mockClient,
        onDetailedProgress: snapshots.add,
        onSaveFileOverride: (file, title, ext) async {
          savedBytes = await file.readAsBytes();
          savedExt = ext;
          return (
            uri: '/movies/$title$ext',
            fileName: '$title$ext',
            sizeBytes: savedBytes!.length,
          );
        },
      );

      // Every already-completed segment must NOT be re-downloaded after resume!
      for (final doneIdx in savedDone) {
        expect(
          fetchCounts[doneIdx],
          countsBeforeResume[doneIdx],
          reason: 'Completed HLS segment #$doneIdx should not be re-fetched after resume',
        );
      }
      expect(completedBeforePause, greaterThanOrEqualTo(4));
      expect(savedExt, '.ts');
      final expectedAll = <int>[for (final s in plainSegments) ...s];
      expect(savedBytes, expectedAll);
      expect(res.sizeBytes, expectedAll.length);
      expect(snapshots.any((s) => s.segmentProgress.length == segCount), isTrue);
      // Temp segment directory must be cleaned up after completion!
      expect(await segsDir.exists(), isFalse);
    });

    test('downloads MP4 via multi-threaded HTTP Range with pause/resume and falls back gracefully when Range unsupported', () async {
      final fullPayload = Uint8List.fromList(
        List<int>.generate(96 * 1024, (i) => (i * 31 + 7) & 0xff),
      );
      var rangeReqCount = 0;
      var pauseFlag = false;

      final rangeClient = MockClient.streaming((req, _) async {
        if (req.method == 'HEAD') {
          return http.StreamedResponse(
            const Stream<List<int>>.empty(),
            200,
            headers: {
              'accept-ranges': 'bytes',
              'content-length': '${fullPayload.length}',
            },
          );
        }
        final rangeHeader = req.headers['Range'] ?? req.headers['range'];
        if (rangeHeader != null) {
          rangeReqCount++;
          final m = RegExp(r'bytes=(\d+)-(\d+)').firstMatch(rangeHeader)!;
          final start = int.parse(m.group(1)!);
          final end = int.parse(m.group(2)!);
          final slice = fullPayload.sublist(start, end + 1);
          // Emit in 2 chunks so pause can trigger mid-range!
          final mid = slice.length ~/ 2;
          Stream<List<int>> body() async* {
            yield slice.sublist(0, mid);
            await Future<void>.delayed(const Duration(milliseconds: 15));
            yield slice.sublist(mid);
          }

          return http.StreamedResponse(
            body(),
            206,
            contentLength: slice.length,
            headers: {
              'accept-ranges': 'bytes',
              'content-range': 'bytes $start-$end/${fullPayload.length}',
            },
          );
        }
        return http.StreamedResponse(
          Stream.value(fullPayload),
          200,
          contentLength: fullPayload.length,
        );
      });

      final snapshots = <DownloadProgressSnapshot>[];
      const taskId = 'mp4_range_task';

      // Start & pause mid-way
      await expectLater(
        () => LocalVideoDownloader.downloadToPublicMovies(
          url: 'https://cdn.test/video/demo.mp4',
          title: '分段MP4测试',
          isHls: false,
          taskId: taskId,
          concurrency: 4,
          multiThreadMinBytes: 32 * 1024,
          workDirOverride: tempDir,
          httpClient: rangeClient,
          isPaused: () => pauseFlag,
          onDetailedProgress: (snap) {
            snapshots.add(snap);
            if (snap.receivedBytes >= 16 * 1024) {
              pauseFlag = true;
            }
          },
          onSaveFileOverride: (file, title, ext) async => (
            uri: file.path,
            fileName: '$title$ext',
            sizeBytes: await file.length(),
          ),
        ),
        throwsA(isA<DownloadPausedException>()),
      );

      expect(rangeReqCount, greaterThanOrEqualTo(4));
      final segsDir = Directory(p.join(tempDir.path, '${taskId}_segs'));
      expect(await File(p.join(segsDir.path, 'meta.json')).exists(), isTrue);

      // Resume and finish
      pauseFlag = false;
      Uint8List? mergedMp4;
      await LocalVideoDownloader.downloadToPublicMovies(
        url: 'https://cdn.test/video/demo.mp4',
        title: '分段MP4测试',
        isHls: false,
        taskId: taskId,
        concurrency: 4,
        multiThreadMinBytes: 32 * 1024,
        workDirOverride: tempDir,
        httpClient: rangeClient,
        onDetailedProgress: snapshots.add,
        onSaveFileOverride: (file, title, ext) async {
          mergedMp4 = await file.readAsBytes();
          return (
            uri: '/movies/$title$ext',
            fileName: '$title$ext',
            sizeBytes: mergedMp4!.length,
          );
        },
      );

      expect(mergedMp4, fullPayload);
      expect(snapshots.any((s) => s.segmentProgress.length == 4), isTrue);
      expect(await segsDir.exists(), isFalse);

      // Graceful fallback when server does not support Range
      final noRangeClient = MockClient((req) async {
        if (req.method == 'HEAD') {
          return http.Response(
            '',
            200,
            headers: {
              'accept-ranges': 'none',
              'content-length': '${fullPayload.length}',
            },
          );
        }
        return http.Response.bytes(fullPayload, 200);
      });

      Uint8List? fallbackMp4;
      await LocalVideoDownloader.downloadToPublicMovies(
        url: 'https://cdn.test/video/no_range.mp4',
        title: '单流回退测试',
        isHls: false,
        taskId: 'mp4_fallback_task',
        multiThreadMinBytes: 32 * 1024,
        workDirOverride: tempDir,
        httpClient: noRangeClient,
        onSaveFileOverride: (file, title, ext) async {
          fallbackMp4 = await file.readAsBytes();
          return (
            uri: '/movies/$title$ext',
            fileName: '$title$ext',
            sizeBytes: fallbackMp4!.length,
          );
        },
      );
      expect(fallbackMp4, fullPayload);
    });
  });

  group('UI widgets: Segmented progress bar & SniffedVideosSheet (#12)', () {
    testWidgets('CacheTasksPage displays segmented progress bar and real-time download speed', (tester) async {
      final cache = NetworkVideoCache();
      cache.upsertExternalTask(
        NetworkCacheTaskInfo(
          itemId: 'dl_seg_ui',
          title: '多线程高速下载测试',
          status: CacheTaskStatus.downloading,
          triggerSource: CacheTriggerSource.manual,
          receivedBytes: 52 * 1024 * 1024,
          totalBytes: 100 * 1024 * 1024,
          speedBytesPerSec: 1.44 * 1024 * 1024,
          segmentProgress: const [1.0, 0.75, 0.0, 1.0, 0.5, 0.25],
          isLocalDownload: true,
          createdAt: DateTime(2026, 12, 19),
        ),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [networkVideoCacheProvider.overrideWithValue(cache)],
          child: MaterialApp(
            theme: buildAppTheme(AppThemePreset.iosDark),
            home: const CacheTasksPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('多线程高速下载测试'), findsOneWidget);
      expect(find.text('1.44 MB/s'), findsOneWidget);
      expect(find.byKey(const Key('segmented_progress_dl_seg_ui')), findsOneWidget);
      expect(find.byType(SegmentedDownloadProgressBar), findsOneWidget);
    });

    testWidgets('SniffedVideosSheet shows metadata chips and allows renaming filename before download', (tester) async {
      final mockClient = MockClient((req) async {
        if (req.url.path.endsWith('master.m3u8')) {
          return http.Response('''
#EXTM3U
#EXT-X-STREAM-INF:BANDWIDTH=3200000,RESOLUTION=1920x1080
1080p.m3u8
#EXT-X-STREAM-INF:BANDWIDTH=1200000,RESOLUTION=1280x720
720p.m3u8
''', 200);
        }
        return http.Response('''
#EXTM3U
#EXTINF:60.0,
s0.ts
#EXTINF:65.0,
s1.ts
#EXT-X-ENDLIST
''', 200);
      });

      final sniffer = VideoSniffer(httpClient: mockClient);
      final hit = sniffer.inspectRequest(
        url: Uri.parse('https://vid.test/master.m3u8'),
        pageTitle: '原始网页标题',
      );
      await sniffer.probeItem(hit!.url);

      final revision = ValueNotifier<int>(0);
      addTearDown(revision.dispose);
      SniffedVideo? downloaded;

      await tester.pumpWidget(
        MaterialApp(
          theme: buildAppTheme(AppThemePreset.iosDark),
          home: Scaffold(
            body: SniffedVideosSheet(
              sniffer: sniffer,
              revision: revision,
              onPlay: (_) {},
              onSaveToLibrary: (_) {},
              onDownload: (v) => downloaded = v,
              onMutated: () => revision.value++,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('嗅探到 1 个视频'), findsOneWidget);
      expect(find.text('M3U8'), findsOneWidget);
      expect(find.text('02:05'), findsOneWidget);
      expect(find.text('~47.7 MB'), findsOneWidget);
      expect(find.text('1080p (最高清)'), findsOneWidget);
      expect(find.text('720p'), findsOneWidget);

      // Tap pencil icon to rename filename before download
      await tester.tap(find.byKey(const Key('sniffed_rename_btn_0')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '我最爱的旅行大片');
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();

      expect(find.text('我最爱的旅行大片'), findsOneWidget);

      // Tap download button and verify renamed title is passed
      await tester.tap(find.byKey(const Key('sniffed_download_btn_0')));
      await tester.pumpAndSettle();
      expect(downloaded, isNotNull);
      expect(downloaded!.title, '我最爱的旅行大片');
    });
  });
}
