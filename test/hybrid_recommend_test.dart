import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:swipe_nas_player/core/ai/hybrid_recommend_service.dart';
import 'package:swipe_nas_player/core/ai/local_llm_client.dart';
import 'package:swipe_nas_player/core/models/media_item.dart';
import 'package:swipe_nas_player/core/privacy/credential_vault.dart';
import 'package:swipe_nas_player/core/providers/app_providers.dart';
import 'package:swipe_nas_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:swipe_nas_player/features/library/tag_category_manager_page.dart';

class _InMemoryVault extends CredentialVault {
  final Map<String, String> _prefs = {};

  @override
  Future<String?> readAppPref(String key) async => _prefs[key];

  @override
  Future<void> saveAppPref(String key, String value) async {
    _prefs[key] = value;
  }
}

void main() {
  group('HybridRecommendService', () {
    test('sorts preferred and AI-boosted items ahead of disliked items', () {
      const items = [
        MediaItem(
          id: 'disliked',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: 'd.mp4',
          title: '不喜欢',
          uri: 'file:///d.mp4',
          isDisliked: true,
        ),
        MediaItem(
          id: 'ai_pick',
          sourceId: 'nas',
          sourceType: MediaSourceType.smb,
          relativePath: 'a.mp4',
          title: '未看精品',
          uri: 'smb://a.mp4',
          playCount: 0,
          tags: ['科幻'],
        ),
        MediaItem(
          id: 'fav_history',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: 'f.mp4',
          title: '收藏科幻',
          uri: 'file:///f.mp4',
          playCount: 2,
          completionRate: 0.95,
          isFavorite: true,
          tags: ['科幻'],
        ),
      ];

      final cache = CachedAiRecommendations(
        generatedAt: DateTime.now(),
        entries: const {
          'ai_pick': AiRecommendEntry(
            itemId: 'ai_pick',
            reason: '符合科幻偏好',
            boost: 4.5,
          ),
        },
      );

      final sorted = HybridRecommendService.sortRecommended(
        items,
        aiCache: cache,
        rng: Random(42),
      );
      expect(sorted.last.id, 'disliked');
      expect({sorted[0].id, sorted[1].id}, {'ai_pick', 'fav_history'});
    });

    test('uses 24h local cache without spending extra LLM tokens', () async {
      var llmCalls = 0;
      final mockHttp = MockClient((_) async {
        llmCalls++;
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'choices': [
                {
                  'message': {
                    'content': jsonEncode({
                      'picks': [
                        {'id': 'v2', 'reason': '画面治愈'},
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

      final vault = _InMemoryVault();
      final service = HybridRecommendService(
        llmClient: LocalLlmClient(httpClient: mockHttp),
        vault: vault,
      );

      const items = [
        MediaItem(
          id: 'v1',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: '1.mp4',
          title: '片1',
          uri: 'file:///1.mp4',
          isFavorite: true,
          tags: ['风景'],
        ),
        MediaItem(
          id: 'v2',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: '2.mp4',
          title: '片2',
          uri: 'file:///2.mp4',
          tags: ['风景'],
        ),
      ];

      const cfg = LocalLlmConfig(
        baseUrl: 'http://localhost:11434/v1',
        modelName: 'test-model',
      );

      final first = await service.getOrRefreshAiRecommendations(
        libraryItems: items,
        llmConfig: cfg,
      );
      expect(llmCalls, 1);
      expect(first?.entries['v2']?.reason, '画面治愈');

      // Second call within 24h must hit cache -> 0 new LLM calls
      final second = await service.getOrRefreshAiRecommendations(
        libraryItems: items,
        llmConfig: cfg,
      );
      expect(llmCalls, 1);
      expect(second?.entries['v2']?.reason, '画面治愈');

      // Forced refresh triggers a new call
      await service.getOrRefreshAiRecommendations(
        libraryItems: items,
        llmConfig: cfg,
        force: true,
      );
      expect(llmCalls, 2);
    });
  });

  group('TagCategoryManagerPage 2-tab separation', () {
    testWidgets('shows Categories & Tags tabs with collapsed categories', (tester) async {
      final repo = InMemoryMediaStatsRepository();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
          ],
          child: const MaterialApp(
            home: TagCategoryManagerPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('分类组 ('), findsWidgets);
      expect(find.textContaining('标签库 ('), findsOneWidget);

      // Switch to 标签库 tab
      await tester.tap(find.textContaining('标签库 ('));
      await tester.pumpAndSettle();
      expect(find.text('搜索标签名…'), findsOneWidget);
      expect(find.textContaining('未分组 ('), findsOneWidget);
    });
  });
}
