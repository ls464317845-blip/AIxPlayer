import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pointycastle/export.dart';
import 'package:aix_player/core/browser/adblock_filter.dart';
import 'package:aix_player/core/browser/browser_storage.dart';
import 'package:aix_player/core/browser/hls_downloader.dart';
import 'package:aix_player/core/browser/userscript_manager.dart';
import 'package:aix_player/core/browser/video_sniffer.dart';
import 'package:aix_player/core/cache/network_cache_policy.dart';
import 'package:aix_player/core/cache/network_video_cache.dart';

void main() {
  group('AdblockFilter', () {
    test('blocks known ad hosts and subdomains', () {
      final filter = AdblockFilter(customBlockedHosts: {'ads.custom.test'});
      expect(filter.shouldBlock(Uri.parse('https://pagead2.googlesyndication.com/pagead/js')), isTrue);
      expect(filter.shouldBlock(Uri.parse('https://sub.ads.custom.test/banner.js')), isTrue);
      expect(filter.shouldBlock(Uri.parse('https://cdn.example.com/video.mp4')), isFalse);
      expect(filter.buildCssHideScript(), contains('__swipe_adblock_css'));

      final regex = RegExp(
        AdblockFilter.buildUrlFilterRegex('doubleclick.net'),
        caseSensitive: false,
      );
      expect(regex.hasMatch('https://doubleclick.net/pixel.js'), isTrue);
      expect(regex.hasMatch('https://ad.doubleclick.net/gampad'), isTrue);
      expect(
        regex.hasMatch(
          'https://accounts.google.com/o/oauth2/v2/auth?ref=doubleclick.net',
        ),
        isFalse,
      );
    });
  });

  group('VideoSniffer', () {
    test('sniffs mp4 and m3u8 streams, deduplicates, and ignores ad hosts', () {
      final sniffer = VideoSniffer();
      final adHit = sniffer.inspectRequest(
        url: Uri.parse('https://doubleclick.net/ad.mp4'),
      );
      expect(adHit, isNull);

      final mp4Hit = sniffer.inspectRequest(
        url: Uri.parse('https://cdn.example.com/movie/clip.mp4?token=1'),
        pageTitle: '测试样片',
        headers: {'Referer': 'https://example.com/'},
      );
      expect(mp4Hit, isNotNull);
      expect(mp4Hit!.isHls, isFalse);
      expect(mp4Hit.title, '测试样片');

      // Duplicate URL is ignored.
      expect(
        sniffer.inspectRequest(
          url: Uri.parse('https://cdn.example.com/movie/clip.mp4?token=1'),
        ),
        isNull,
      );

      final hlsHit = sniffer.inspectRequest(
        url: Uri.parse('https://live.example.com/stream/index.m3u8'),
        mimeType: 'application/vnd.apple.mpegurl',
      );
      expect(hlsHit, isNotNull);
      expect(hlsHit!.isHls, isTrue);
      expect(sniffer.count, 2);
    });
  });

  group('BrowserUserscript', () {
    test('parses ==UserScript== metadata and matches wildcard URLs', () {
      const code = '''
// ==UserScript==
// @name 去广告助手
// @match https://*.example.com/*
// @run-at document-start
// ==/UserScript==
document.querySelectorAll('.ad').forEach(e => e.remove());
''';
      final script = BrowserUserscript.parseFromCode(code);
      expect(script.name, '去广告助手');
      expect(script.runAt, UserscriptRunAt.documentStart);
      expect(script.matchesUri(Uri.parse('https://v.example.com/watch/1')), isTrue);
      expect(script.matchesUri(Uri.parse('https://other.org/watch/1')), isFalse);
    });
  });

  group('BrowserDataCodec', () {
    test('exports and re-imports Chrome Netscape bookmark HTML', () {
      final bookmarks = [
        BrowserBookmark(
          id: 'bm_1',
          title: 'Blender Open Movies & "4K"',
          url: 'https://studio.blender.org/films/',
          createdAt: DateTime(2026, 12, 14),
        ),
      ];
      final html = BrowserDataCodec.exportBookmarksToNetscapeHtml(bookmarks);
      expect(html, contains('<!DOCTYPE NETSCAPE-Bookmark-file-1>'));
      expect(html, contains('&amp;'));

      final imported = BrowserDataCodec.importBookmarksFromNetscapeHtml(html);
      expect(imported, hasLength(1));
      expect(imported.first.title, 'Blender Open Movies & "4K"');
      expect(imported.first.url, 'https://studio.blender.org/films/');
      expect(imported.first.folder, '');
    });

    test('preserves bookmark folders in JSON and Netscape HTML import/export', () {
      final bookmarks = [
        BrowserBookmark(
          id: 'bm_1',
          title: '开源电影',
          url: 'https://studio.blender.org/films/',
          createdAt: DateTime(2026, 12, 14),
          folder: '影视',
        ),
        BrowserBookmark(
          id: 'bm_2',
          title: 'Flutter',
          url: 'https://flutter.dev',
          createdAt: DateTime(2026, 12, 14),
          folder: '技术',
        ),
        BrowserBookmark(
          id: 'bm_3',
          title: 'Bing',
          url: 'https://www.bing.com',
          createdAt: DateTime(2026, 12, 14),
        ),
      ];

      final decodedJson = BrowserDataCodec.decodeBookmarks(
        BrowserDataCodec.encodeBookmarks(bookmarks),
      );
      expect(decodedJson.map((b) => b.folder).toList(), ['影视', '技术', '']);

      final html = BrowserDataCodec.exportBookmarksToNetscapeHtml(bookmarks);
      expect(html, contains('<H3'));
      expect(html, contains('影视'));
      expect(html, contains('技术'));

      final imported = BrowserDataCodec.importBookmarksFromNetscapeHtml(html);
      expect(imported, hasLength(3));
      expect(imported.firstWhere((b) => b.url == 'https://studio.blender.org/films/').folder, '影视');
      expect(imported.firstWhere((b) => b.url == 'https://flutter.dev').folder, '技术');
      expect(imported.firstWhere((b) => b.url == 'https://www.bing.com').folder, '');
    });

    test('round-trips bookmarks and history JSON', () {
      final hist = [
        BrowserHistoryEntry(
          url: 'https://example.com/v1',
          title: '示例视频',
          visitedAt: DateTime(2026, 12, 14, 12, 0),
        ),
      ];
      final decoded = BrowserDataCodec.decodeHistory(
        BrowserDataCodec.encodeHistory(hist),
      );
      expect(decoded, hasLength(1));
      expect(decoded.first.url, 'https://example.com/v1');
      expect(decoded.first.title, '示例视频');

      // Empty/null decode must return mutable lists so insert/removeWhere never throw.
      final emptyBm = BrowserDataCodec.decodeBookmarks(null);
      emptyBm.insert(
        0,
        BrowserBookmark(
          id: 'b',
          title: 't',
          url: 'https://a.com',
          createdAt: DateTime(2026),
        ),
      );
      expect(emptyBm, hasLength(1));

      final emptyHist = BrowserDataCodec.decodeHistory(null);
      emptyHist.insert(
        0,
        BrowserHistoryEntry(
          url: 'https://a.com',
          title: 't',
          visitedAt: DateTime(2026),
        ),
      );
      expect(emptyHist, hasLength(1));
    });
  });

  group('HlsSegmentStream', () {
    test('parses AES-128 key/IV and decrypts CBC segments to MPEG-TS 0x47', () {
      const m3u8 = '''
#EXTM3U
#EXT-X-VERSION:3
#EXT-X-MEDIA-SEQUENCE:10
#EXT-X-KEY:METHOD=AES-128,URI="/enc.key"
#EXTINF:4.0,
seg0.ts
''';
      final segments = HlsSegmentStream.parseSegments(
        m3u8,
        baseUri: Uri.parse('https://cdn.example.com/v/index.m3u8'),
      );
      expect(segments, hasLength(1));
      expect(segments.first.keyUri.toString(), 'https://cdn.example.com/enc.key');
      expect(segments.first.iv![15], 10);

      final key = Uint8List.fromList(List.generate(16, (i) => i + 1));
      final iv = segments.first.iv!;
      final plain = Uint8List.fromList([0x47, 0x40, 0x00, 0x10, 0x00]);
      final enc = PaddedBlockCipherImpl(
        PKCS7Padding(),
        CBCBlockCipher(AESEngine()),
      )..init(true, PaddedBlockCipherParameters(ParametersWithIV(KeyParameter(key), iv), null));
      final cipherBytes = enc.process(plain);

      final decrypted = HlsSegmentStream.decryptAes128Cbc(
        cipherBytes,
        key: key,
        iv: iv,
      );
      expect(decrypted, plain);
    });

    test('parses EXT-X-MAP and prepends fMP4 init segment before fragments', () async {
      const m3u8 = '''
#EXTM3U
#EXT-X-VERSION:7
#EXT-X-MAP:URI="init.mp4",BYTERANGE="16@0"
#EXTINF:4.0,
seg0.m4s
''';
      final initBox = Uint8List.fromList([
        0x00, 0x00, 0x00, 0x10, 0x66, 0x74, 0x79, 0x70, // ftyp
        0x69, 0x73, 0x6f, 0x6d, 0x00, 0x00, 0x02, 0x00,
      ]);
      final fragBox = Uint8List.fromList([
        0x00, 0x00, 0x00, 0x10, 0x73, 0x74, 0x79, 0x70, // styp
        0x6d, 0x73, 0x64, 0x68, 0x00, 0x00, 0x00, 0x00,
      ]);

      final segments = HlsSegmentStream.parseSegments(
        m3u8,
        baseUri: Uri.parse('https://cdn.example.com/v/index.m3u8'),
      );
      expect(segments, hasLength(1));
      expect(segments.first.mapUri.toString(), 'https://cdn.example.com/v/init.mp4');
      expect(segments.first.mapByteRange, '16@0');
      expect(HlsSegmentStream.looksLikeMp4Box(initBox), isTrue);
      expect(HlsSegmentStream.looksLikeMp4Box(fragBox), isTrue);

      final mockClient = MockClient((req) async {
        final path = req.url.path;
        if (path.endsWith('index.m3u8')) {
          return http.Response.bytes(utf8.encode(m3u8), 200);
        }
        if (path.endsWith('init.mp4')) {
          expect(req.headers['Range'], 'bytes=0-15');
          return http.Response.bytes(initBox, 206);
        }
        if (path.endsWith('seg0.m4s')) {
          return http.Response.bytes(fragBox, 200);
        }
        return http.Response('not found', 404);
      });

      final combined = <int>[];
      await for (final chunk in HlsSegmentStream.open(
        playlistUri: Uri.parse('https://cdn.example.com/v/index.m3u8'),
        httpClient: mockClient,
      )) {
        combined.addAll(chunk);
      }
      expect(combined, [...initBox, ...fragBox]);
    });
  });

  group('NetworkVideoCache external local download tracking', () {
    test('tracks progress, completion localUri, and cancellation', () {
      final cache = NetworkVideoCache();
      cache.upsertExternalTask(
        const NetworkCacheTaskInfo(
          itemId: 'local_dl_1',
          title: '测试视频',
          status: CacheTaskStatus.downloading,
          receivedBytes: 512,
          totalBytes: 1024,
          isLocalDownload: true,
        ),
      );
      expect(cache.tasksNotifier.value, hasLength(1));
      expect(cache.tasksNotifier.value.first.progress, 0.5);
      expect(cache.tasksNotifier.value.first.isLocalDownload, isTrue);

      cache.cancelTask('local_dl_1');
      expect(cache.isExternalTaskCancelled('local_dl_1'), isTrue);
      expect(cache.tasksNotifier.value.first.status, CacheTaskStatus.cancelled);

      cache.upsertExternalTask(
        const NetworkCacheTaskInfo(
          itemId: 'local_dl_2',
          title: '已完成视频',
          status: CacheTaskStatus.completed,
          receivedBytes: 2048,
          totalBytes: 2048,
          localUri: '/storage/emulated/0/Movies/AIxPlayer/demo.mp4',
          isLocalDownload: true,
        ),
      );
      final done = cache.tasksNotifier.value.firstWhere((t) => t.itemId == 'local_dl_2');
      expect(done.localUri, '/storage/emulated/0/Movies/AIxPlayer/demo.mp4');
      expect(done.isActive, isFalse);
    });
  });
}
