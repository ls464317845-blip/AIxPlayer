import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:swipe_nas_player/core/ai/ai_video_search_service.dart';
import 'package:swipe_nas_player/core/ai/local_llm_client.dart';
import 'package:swipe_nas_player/core/models/media_item.dart';
import 'package:swipe_nas_player/core/models/tag_category.dart';
import 'package:swipe_nas_player/core/providers/app_providers.dart';
import 'package:swipe_nas_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:swipe_nas_player/features/library/ai_search_sheet.dart';

void main() {
  group('AiSearchIntent offline parser', () {
    test('extracts duration, favorite, sourceType, and keywords', () {
      final intent = AiSearchIntent.fallbackFromQuery('超过10分钟的 收藏 本地 科幻');
      expect(intent.minDurationSeconds, 600);
      expect(intent.favoritesOnly, isTrue);
      expect(intent.sourceType, MediaSourceType.local);
      expect(intent.keywords, contains('科幻'));
    });
  });

  group('AiVideoSearchService', () {
    test('uses LLM intent + rerank and falls back gracefully when offline', () async {
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertDiscoveredItems(const [
        MediaItem(
          id: 'm1',
          sourceId: 'nas1',
          sourceType: MediaSourceType.smb,
          relativePath: 'movies/cyber.mp4',
          title: '银翼杀手',
          uri: 'smb://nas1/movies/cyber.mp4',
          durationMs: 20 * 60 * 1000,
          isFavorite: true,
          aiSummary: '赛博朋克雨夜都市侦探故事',
          tags: ['科幻', '赛博'],
        ),
        MediaItem(
          id: 'm2',
          sourceId: 'local1',
          sourceType: MediaSourceType.local,
          relativePath: 'DCIM/cat.mp4',
          title: 'VID_001',
          uri: 'file:///cat.mp4',
          durationMs: 30 * 1000,
        ),
      ]);

      final mockClient = MockClient((request) async {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final msg = ((body['messages'] as List).first as Map)['content'] as String;
        if (msg.contains('解析为结构化检索条件')) {
          return http.Response.bytes(
            utf8.encode(
              jsonEncode({
                'choices': [
                  {
                    'message': {
                      'content': jsonEncode({
                        'keywords': ['赛博朋克', '雨夜'],
                        'tags': ['科幻'],
                        'favoritesOnly': true,
                        'sourceType': null,
                        'minDurationMinutes': 10,
                        'maxDurationMinutes': null,
                        'recentDays': null,
                        'sort': 'relevance',
                      }),
                    },
                  },
                ],
              }),
            ),
            200,
            headers: {'content-type': 'application/json; charset=utf-8'},
          );
        }
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'choices': [
                {
                  'message': {
                    'content': jsonEncode({
                      'matches': [
                        {'id': 'm1', 'reason': '符合雨夜赛博科幻与收藏条件'},
                      ],
                    }),
                  },
                },
              ],
            }),
          ),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      });

      final service = AiVideoSearchService(
        llmClient: LocalLlmClient(httpClient: mockClient),
        repository: repo,
      );

      final result = await service.search(
        query: '找一下收藏的超过10分钟的雨夜赛博电影',
        llmConfig: const LocalLlmConfig(
          baseUrl: 'http://localhost:11434/v1',
          modelName: 'test-model',
        ),
        taxonomy: TagTaxonomy.defaultPreset(),
      );

      expect(result.usedLlm, isTrue);
      expect(result.unindexedCount, 1);
      expect(result.hits.length, 1);
      expect(result.hits.first.item.id, 'm1');
      expect(result.hits.first.reason, '符合雨夜赛博科幻与收藏条件');

      // Offline fallback test
      final offlineService = AiVideoSearchService(
        llmClient: LocalLlmClient(
          httpClient: MockClient((_) async => http.Response('err', 500)),
        ),
        repository: repo,
      );
      final offlineRes = await offlineService.search(
        query: '银翼杀手',
        llmConfig: const LocalLlmConfig(
          baseUrl: 'http://localhost:11434/v1',
          modelName: 'test-model',
        ),
        taxonomy: TagTaxonomy.defaultPreset(),
      );
      expect(offlineRes.usedLlm, isFalse);
      expect(offlineRes.hits.length, 1);
      expect(offlineRes.hits.first.item.id, 'm1');
    });
  });

  group('AiSearchSheet widget', () {
    testWidgets('searches and launches queue on tap', (tester) async {
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertDiscoveredItems(const [
        MediaItem(
          id: 'v1',
          sourceId: 'local1',
          sourceType: MediaSourceType.local,
          relativePath: 'trip.mp4',
          title: '海边日落旅行',
          uri: 'file:///trip.mp4',
          durationMs: 120000,
          tags: ['旅行'],
        ),
      ]);

      final searchService = AiVideoSearchService(
        llmClient: LocalLlmClient(
          httpClient: MockClient((_) async => http.Response('offline', 503)),
        ),
        repository: repo,
      );

      List<MediaItem>? playedQueue;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            aiVideoSearchServiceProvider.overrideWithValue(searchService),
          ],
          child: MaterialApp(
            home: Scaffold(
              body: AiSearchSheet(
                initialQuery: '海边',
                onPlayQueue: (q, idx) => playedQueue = q,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('海边日落旅行'), findsOneWidget);
      await tester.tap(find.text('海边日落旅行'));
      await tester.pumpAndSettle();
      expect(playedQueue, isNotNull);
      expect(playedQueue!.length, 1);
    });
  });
}
