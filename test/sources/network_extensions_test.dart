import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:swipe_nas_player/core/ai/local_llm_client.dart';
import 'package:swipe_nas_player/core/models/media_item.dart';
import 'package:swipe_nas_player/core/models/source_config.dart';
import 'package:swipe_nas_player/core/providers/app_providers.dart';
import 'package:swipe_nas_player/core/sources/remote/remote_feed_source.dart';
import 'package:swipe_nas_player/core/sources/remote/webdav_media_source.dart';
import 'package:swipe_nas_player/core/sources/script/script_media_source.dart';
import 'package:swipe_nas_player/core/sources/script/script_runtime_adapter.dart';
import 'package:swipe_nas_player/core/sources/script/script_sandbox.dart';

class _FakeJsRuntimeAdapter implements JsRuntimeAdapter {
  _FakeJsRuntimeAdapter({required this.handler});

  final Future<String> Function(
    String code,
    Future<dynamic> Function(String channel, dynamic args) sendMessage,
  ) handler;

  final Map<String, Future<dynamic> Function(dynamic args)> _channels = {};

  @override
  void onHostMessage(
    String channel,
    Future<dynamic> Function(dynamic args) channelHandler,
  ) {
    _channels[channel] = channelHandler;
  }

  @override
  Future<String> evaluateAsync(
    String code, {
    Duration timeout = const Duration(seconds: 10),
  }) {
    return handler(code, (channel, args) async {
      final cb = _channels[channel];
      if (cb == null) throw StateError('No channel $channel');
      return cb(args);
    });
  }

  @override
  Future<void> dispose() async {}
}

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

  group('ScriptSandbox & ScriptMediaSource', () {
    test('enforces domain allowlist and script engine enabled policy', () async {
      final runtime = _FakeJsRuntimeAdapter(
        handler: (code, sendMessage) async {
          await sendMessage(
            '__hostHttp',
            jsonEncode({
              'method': 'GET',
              'url': 'https://blocked.example.net/api',
              'headers': {},
              'body': '',
            }),
          );
          return '[]';
        },
      );

      final sandbox = ScriptSandbox(
        runtime: runtime,
        httpClient: MockClient((_) async => http.Response('{}', 200)),
        policy: const ScriptSandboxPolicy(
          enabled: true,
          allowedDomains: ['allowed.example.com'],
        ),
      );

      await expectLater(
        () => sandbox.runEntry(
          scriptCode: 'async function fetchFeed() { return []; }',
          entryCall: 'fetchFeed()',
        ),
        throwsA(isA<StateError>()),
      );

      final disabledSandbox = ScriptSandbox(
        runtime: runtime,
        policy: const ScriptSandboxPolicy(enabled: false),
      );
      await expectLater(
        () => disabledSandbox.runEntry(
          scriptCode: 'async function fetchFeed() { return []; }',
          entryCall: 'fetchFeed()',
        ),
        throwsA(isA<StateError>()),
      );
      await sandbox.dispose();
    });

    test('parses fetchFeed items and resolves stream via ScriptMediaSource', () async {
      final runtime = _FakeJsRuntimeAdapter(
        handler: (code, sendMessage) async {
          if (code.contains('resolvePlayUrl')) {
            return jsonEncode({
              'playUrl': 'https://cdn.example.com/resolved.m3u8',
              'headers': {'Referer': 'https://player.example.com/'},
            });
          }
          return jsonEncode([
            {
              'id': 'ep_1',
              'title': '测试短片',
              'posterUrl': 'https://img.example.com/ep1.jpg',
              'playUrl': 'https://cdn.example.com/initial.m3u8',
              'tags': ['精选'],
            }
          ]);
        },
      );

      final source = ScriptMediaSource(
        SourceConfig(
          id: 'sc_1',
          name: 'JS 源',
          type: MediaSourceType.script,
          rootPath: 'https://example.com',
          extraConfigJson: const ScriptSourceConfig(
            scriptCode: 'async function fetchFeed(p) { return []; }',
          ).toJsonString(),
        ),
        runtime: runtime,
      );

      final items = await source.fetchPage(page: 1);
      expect(items, hasLength(1));
      expect(items.first.title, '测试短片');
      expect(items.first.posterUrl, 'https://img.example.com/ep1.jpg');

      final stream = await source.resolvePlayableStream(items.first);
      expect(stream.uri.toString(), 'https://cdn.example.com/resolved.m3u8');
      expect(stream.headers['Referer'], 'https://player.example.com/');
      await source.dispose();
    });

    test('strips ES module export keywords before evaluating script', () async {
      late String evaluatedCode;
      final runtime = _FakeJsRuntimeAdapter(
        handler: (code, sendMessage) async {
          evaluatedCode = code;
          return '[]';
        },
      );
      final sandbox = ScriptSandbox(runtime: runtime);
      await sandbox.runEntry(
        scriptCode: 'export async function fetchFeed(p) { return []; }',
        entryCall: 'fetchFeed(1)',
      );
      expect(evaluatedCode.contains('export async function'), isFalse);
      expect(evaluatedCode.contains('async function fetchFeed(p)'), isTrue);
      await sandbox.dispose();
    });
  });

  group('Settings serialization & AI script generation', () {
    test('round-trips NetworkFeedSettings and ScriptEngineSettings', () {
      const feed = NetworkFeedSettings(
        defaultUserAgent: 'SwipePlayer/1.0',
        defaultReferer: 'https://ref.example.com/',
        autoRefreshHours: 24,
      );
      final restoredFeed = NetworkFeedSettings.fromJsonString(feed.toJsonString());
      expect(restoredFeed.defaultUserAgent, 'SwipePlayer/1.0');
      expect(restoredFeed.defaultReferer, 'https://ref.example.com/');
      expect(restoredFeed.autoRefreshHours, 24);

      const script = ScriptEngineSettings(
        enabled: false,
        timeoutSeconds: 20,
        maxRequestsPerRun: 8,
        allowedDomains: ['a.com', 'b.org'],
      );
      final restoredScript =
          ScriptEngineSettings.fromJsonString(script.toJsonString());
      expect(restoredScript.enabled, isFalse);
      expect(restoredScript.timeoutSeconds, 20);
      expect(restoredScript.maxRequestsPerRun, 8);
      expect(restoredScript.allowedDomains, ['a.com', 'b.org']);
    });

    test('LocalLlmClient compacts HTML and parses generated script payload', () async {
      final client = LocalLlmClient(
        httpClient: MockClient((req) async {
          return http.Response.bytes(
            utf8.encode(
              jsonEncode({
                'choices': [
                  {
                    'message': {
                      'content': jsonEncode({
                        'mode': 'script',
                        'scriptCode': 'async function fetchFeed() { return []; }',
                        'format': 'auto',
                        'headers': {'Referer': 'https://example.com/'},
                        'explanation': '已提取列表',
                      }),
                    },
                  }
                ],
              }),
            ),
            200,
          );
        }),
      );

      final compacted = LocalLlmClient.compactPageSample(
        '<html><style>.a{}</style><script>var x=1;</script><body><div>Video</div></body></html>',
      );
      expect(compacted.contains('<script>'), isFalse);
      expect(compacted.contains('Video'), isTrue);

      final res = await client.generateOrRepairSourceScript(
        config: const LocalLlmConfig(
          baseUrl: 'http://127.0.0.1:11434/v1',
          modelName: 'test-model',
        ),
        targetUrl: 'https://example.com/list',
        samplePayload: compacted,
      );
      expect(res.mode, 'script');
      expect(res.scriptCode, contains('fetchFeed'));
      expect(res.headers['Referer'], 'https://example.com/');
    });
  });
}
