import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/sources/remote/remote_feed_source.dart';
import 'package:aix_player/core/sources/remote/webdav_media_source.dart';

void main() {
  group('RemoteFeedSource', () {
    test('parses M3U playlist with poster, tags, and VLCOPT headers', () async {
      const m3uPayload = '''
#EXTM3U
#EXTINF:-1 tvg-logo="https://img.example.com/a.jpg" group-title="纪录片",自然奇观
#EXTVLCOPT:http-referrer=https://ref.example.com/
#EXTVLCOPT:http-user-agent=CustomAgent/1.0
https://cdn.example.com/nature/playlist.m3u8
''';
      final client = MockClient((req) async {
        return http.Response.bytes(
          utf8.encode(m3uPayload),
          200,
          headers: {'content-type': 'audio/x-mpegurl'},
        );
      });
      final source = RemoteFeedSource(
        const SourceConfig(
          id: 'feed_1',
          name: 'M3U 测试源',
          type: MediaSourceType.remoteFeed,
          rootPath: 'https://example.com/list.m3u',
        ),
        httpClient: client,
      );

      expect(source.isReadOnly, isTrue);
      final items = await source.fetchPage(page: 1);
      expect(items, hasLength(1));
      expect(items.first.title, '自然奇观');
      expect(items.first.posterUrl, 'https://img.example.com/a.jpg');
      expect(items.first.tags, ['纪录片']);
      final stream = await source.resolvePlayableStream(items.first);
      expect(stream.uri.toString(), 'https://cdn.example.com/nature/playlist.m3u8');
      expect(stream.headers['Referer'], 'https://ref.example.com/');
      expect(stream.headers['User-Agent'], 'CustomAgent/1.0');
      await expectLater(
        () => source.moveToTrash(items.first),
        throwsUnsupportedError,
      );
      await source.dispose();
    });

    test('parses MacCMS v10 JSON feed with pagination', () async {
      Uri? requestedUri;
      final client = MockClient((req) async {
        requestedUri = req.url;
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'list': [
                {
                  'vod_id': 42,
                  'vod_name': '星际穿越片段',
                  'vod_pic': 'https://img.example.com/42.jpg',
                  'type_name': '科幻',
                  'vod_blurb': '高清剪辑',
                  'vod_play_url':
                      r'正片$https://cdn.example.com/42/index.m3u8#花絮$https://cdn.example.com/42/extra.mp4',
                },
              ],
            }),
          ),
          200,
        );
      });

      final source = RemoteFeedSource(
        const SourceConfig(
          id: 'feed_json',
          name: 'JSON 源',
          type: MediaSourceType.remoteFeed,
          rootPath: 'https://api.example.com/provide/vod/?ac=detail',
        ),
        httpClient: client,
      );

      final items = await source.fetchPage(page: 2, query: '星际');
      expect(requestedUri?.queryParameters['pg'], '2');
      expect(requestedUri?.queryParameters['wd'], '星际');
      expect(items, hasLength(1));
      expect(items.first.title, '星际穿越片段');
      expect(items.first.uri, 'https://cdn.example.com/42/index.m3u8');
      expect(items.first.posterUrl, 'https://img.example.com/42.jpg');
      expect(items.first.tags, ['科幻']);
      await source.dispose();
    });
  });

  group('WebDavMediaSource', () {
    test('discovers videos via PROPFIND and attaches Basic auth headers', () async {
      const propfindXml = '''<?xml version="1.0" encoding="utf-8"?>
<D:multistatus xmlns:D="DAV:">
  <D:response>
    <D:href>/dav/videos/</D:href>
    <D:propstat><D:prop><D:resourcetype><D:collection/></D:resourcetype></D:prop></D:propstat>
  </D:response>
  <D:response>
    <D:href>/dav/videos/clip%201.mp4</D:href>
    <D:propstat><D:prop><D:getcontentlength>1048576</D:getcontentlength></D:prop></D:propstat>
  </D:response>
</D:multistatus>''';

      final client = MockClient((req) async {
        expect(req.method, 'PROPFIND');
        expect(req.headers['Authorization'], startsWith('Basic '));
        return http.Response.bytes(utf8.encode(propfindXml), 207);
      });

      final source = WebDavMediaSource(
        const SourceConfig(
          id: 'wd_1',
          name: 'Alist WebDAV',
          type: MediaSourceType.webdav,
          rootPath: 'https://dav.example.com/dav/videos/',
          username: 'alice',
        ),
        password: 'secret',
        httpClient: client,
      );

      final items = await source.scanMedia();
      expect(items, hasLength(1));
      expect(items.first.title, 'clip 1');
      expect(items.first.sizeBytes, 1048576);
      final stream = await source.resolvePlayableStream(items.first);
      expect(stream.headers['Authorization'], startsWith('Basic '));
      await source.dispose();
    });
  });

  group('Settings serialization', () {
    test('round-trips NetworkFeedSettings', () {
      const feed = NetworkFeedSettings(
        defaultUserAgent: 'SwipePlayer/1.0',
        defaultReferer: 'https://ref.example.com/',
        autoRefreshHours: 24,
      );
      final restoredFeed = NetworkFeedSettings.fromJsonString(feed.toJsonString());
      expect(restoredFeed.defaultUserAgent, 'SwipePlayer/1.0');
      expect(restoredFeed.defaultReferer, 'https://ref.example.com/');
      expect(restoredFeed.autoRefreshHours, 24);
    });
  });
}
