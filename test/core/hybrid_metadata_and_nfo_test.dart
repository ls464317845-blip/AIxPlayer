import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:swipe_nas_player/core/ai/local_llm_client.dart';
import 'package:swipe_nas_player/core/metadata/hybrid_metadata_service.dart';
import 'package:swipe_nas_player/core/metadata/nfo_parser.dart';
import 'package:swipe_nas_player/core/metadata/tmdb_scraper_client.dart';
import 'package:swipe_nas_player/core/models/media_item.dart';
import 'package:swipe_nas_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:swipe_nas_player/core/thumbnails/thumbnail_service.dart';

class _AllowRealHttpOverrides extends HttpOverrides {}

class _NoopThumbnailService extends Fake implements ThumbnailService {
  @override
  Future<String?> getCachedPath(String itemId) async => null;
}

void main() {
  group('NfoParser', () {
    test('parses Kodi/Emby/MDCx XML metadata and sanitizes tags', () {
      const xml = '''
<?xml version="1.0" encoding="utf-8"?>
<movie>
  <title><![CDATA[创：战纪 &amp; 光影]]></title>
  <plot>年轻程序员萨姆进入父亲创造的数字世界。</plot>
  <year>2010</year>
  <genre>科幻</genre>
  <genre>动作</genre>
  <tag>赛博朋克</tag>
  <actor><name>加内特·赫德兰</name></actor>
</movie>
''';
      final parsed = NfoParser.parse(xml);
      expect(parsed.title, '创：战纪 & 光影');
      expect(parsed.summary, '年轻程序员萨姆进入父亲创造的数字世界。');
      expect(parsed.year, 2010);
      expect(parsed.tags, containsAll(['科幻', '动作', '赛博朋克', '加内特·赫德兰']));
    });

    test('matches sibling .nfo and poster images in priority order', () {
      const siblings = [
        'movie.nfo',
        'clip.nfo',
        'folder.jpg',
        'clip-poster.png',
      ];
      expect(NfoParser.findNfoFileName('clip.mp4', siblings), 'clip.nfo');
      expect(
        NfoParser.findNfoFileName('other.mp4', siblings),
        'movie.nfo',
      );
      expect(
        NfoParser.findPosterFileName('clip.mp4', siblings),
        'clip-poster.png',
      );
      expect(
        NfoParser.findPosterFileName('other.mp4', siblings),
        'folder.jpg',
      );
    });
  });

  group('TmdbScraperClient.parseFilenameToQuery', () {
    test('extracts clean title and year from release filenames', () {
      final p1 = TmdbScraperClient.parseFilenameToQuery(
        '[电影天堂 www.dy2018.com]创战纪.2010.1080p.x265.mkv',
      );
      expect(p1.query, '创战纪');
      expect(p1.year, 2010);

      final p2 = TmdbScraperClient.parseFilenameToQuery(
        'Appleseed Alpha (2014) [1080p x265 10bit AAC]',
      );
      expect(p2.query, 'Appleseed Alpha');
      expect(p2.year, 2014);
    });
  });

  group('HybridMetadataService', () {
    test('enriches item via LocalLlmClient and persists summary & tags',
        () async {
      final mockHttp = MockClient((request) async {
        expect(request.url.path, endsWith('/chat/completions'));
        return http.Response(
          jsonEncode({
            'choices': [
              {
                'message': {
                  'content': '{"summary":"海边日落延时摄影","tags":["海边","日落","风景"]}',
                },
              },
            ],
          }),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      });

      final repo = InMemoryMediaStatsRepository();
      const item = MediaItem(
        id: 'vid_ai_1',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: 'VID_sunset.mp4',
        title: 'VID_sunset',
        uri: '/VID_sunset.mp4',
      );
      await repo.upsertDiscoveredItems(const [item]);

      final service = HybridMetadataService(
        llmClient: LocalLlmClient(httpClient: mockHttp),
        tmdbClient: TmdbScraperClient(httpClient: mockHttp),
        repository: repo,
        thumbnailService: _NoopThumbnailService(),
      );

      final outcome = await service.enrichItem(
        item: item,
        llmConfig: const LocalLlmConfig(
          baseUrl: 'https://example.test/v1',
          modelName: 'gemini-3.5-flash-lite',
          apiKey: 'test-key',
        ),
        inlineKeyframeJpeg: Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xD9]),
      );

      expect(outcome.sourceLabel, 'AI 识片');
      expect(outcome.tags, ['海边', '日落', '风景']);

      final saved = await repo.queryLibrary();
      expect(saved.single.aiSummary, '海边日落延时摄影');
      expect(saved.single.tags, ['海边', '日落', '风景']);
    });
  });

  const liveKey = String.fromEnvironment('GEMINI_TEST_KEY');
  test(
    'Live Google AI Studio integration with gemini-3.5-flash-lite',
    () async {
      await HttpOverrides.runWithHttpOverrides(() async {
        final llmClient = LocalLlmClient();
        final config = LocalLlmConfig(
          baseUrl: 'https://generativelanguage.googleapis.com/v1beta/openai',
          modelName: 'gemini-3.5-flash-lite',
          apiKey: liveKey,
        );

        final (ok, msg) = await llmClient.testConnection(config);
        expect(ok, isTrue, reason: msg);

        final repo = InMemoryMediaStatsRepository();
        const item = MediaItem(
          id: 'live_1',
          sourceId: 'nas_1',
          sourceType: MediaSourceType.smb,
          relativePath: 'Movies/Appleseed.Alpha.2014.1080p.mkv',
          title: 'Appleseed Alpha (2014) [1080p x265 10bit AAC]',
          uri: 'smb://nas/videos/Movies/Appleseed.Alpha.2014.1080p.mkv',
        );
        await repo.upsertDiscoveredItems(const [item]);

        final service = HybridMetadataService(
          llmClient: llmClient,
          tmdbClient: TmdbScraperClient(),
          repository: repo,
          thumbnailService: _NoopThumbnailService(),
        );

        final sampleFrame = base64Decode(
          'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
        );
        final outcome = await service.enrichItem(
          item: item,
          llmConfig: config,
          inlineKeyframeJpeg: sampleFrame,
        );
        // ignore: avoid_print
        print(
          'LIVE_GEMINI => source=${outcome.sourceLabel}, '
          'tags=${outcome.tags}, summary=${outcome.summary}',
        );
        expect(outcome.tags, isNotEmpty);
        expect(outcome.summary, isNotEmpty);
      }, _AllowRealHttpOverrides());
    },
    skip: liveKey.isEmpty ? 'Set GEMINI_TEST_KEY to run live API check' : false,
  );
}
