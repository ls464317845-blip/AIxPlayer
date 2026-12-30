import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aix_player/core/ai/local_llm_client.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/tag_category.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/features/library/tag_category_manager_page.dart';
import 'package:aix_player/features/settings/viewing_stats_page.dart';

void main() {
  group('Batch tag & category parsing', () {
    test('parseBatchTagInput splits Chinese/English delimiters and strips #', () {
      final parsed = parseBatchTagInput('动作, 科幻，悬疑；#剧情\n#4K、HDR');
      expect(parsed, ['动作', '科幻', '悬疑', '剧情', '4K', 'HDR']);
    });

    test('parseBatchCategoryNames deduplicates and ignores ungrouped label', () {
      final parsed = parseBatchCategoryNames('题材, 未分组, 风格\n题材; 人物');
      expect(parsed, ['题材', '风格', '人物']);
    });
  });

  group('TagTaxonomy', () {
    test('ungroupedTags returns tags not assigned to any category', () {
      final taxonomy = TagTaxonomy.defaultPreset().copyWith(
        categories: const [
          TagCategory(
            id: 'cat_genre',
            name: '题材',
            colorValue: 0xFF38BDF8,
            tags: ['动作', '科幻'],
          ),
        ],
      );

      final ungrouped = taxonomy.ungroupedTags(['动作', '科幻', '老片', '私藏']);
      expect(ungrouped, ['老片', '私藏']);
    });

    test('expandFilterTags expands selected category IDs and ungrouped bucket', () {
      const taxonomy = TagTaxonomy(
        initialized: true,
        categories: [
          TagCategory(
            id: 'cat_genre',
            name: '题材',
            colorValue: 0xFF38BDF8,
            tags: ['动作', '科幻'],
          ),
          TagCategory(
            id: 'cat_style',
            name: '风格',
            colorValue: 0xFFA78BFA,
            tags: ['赛博'],
          ),
        ],
      );

      final expanded = taxonomy.expandFilterTags(
        selectedCategoryIds: {'cat_genre', TagTaxonomy.ungroupedId},
        selectedTags: {'赛博'},
        allKnownTags: const ['动作', '科幻', '赛博', '未分类1'],
      );
      expect(expanded, containsAll(['赛博', '动作', '科幻', '未分类1']));
    });
  });

  group('AI classification policy', () {
    final allowed = {
      '题材': ['动作', 'SciFi'],
      '风格': ['暗黑'],
    };

    test('strict mode drops unapproved tags and preserves canonical casing', () {
      final result = LocalLlmClient.applyClassificationPolicy(
        rawTags: ['scifi', '自造标签', '动作', '不存在'],
        mode: AiClassificationMode.strict,
        allowedCategories: allowed,
      );
      expect(result, ['SciFi', '动作']);
    });

    test('strict mode returns empty when no allowed tags exist', () {
      final result = LocalLlmClient.applyClassificationPolicy(
        rawTags: ['任意标签'],
        mode: AiClassificationMode.strict,
        allowedCategories: const {},
      );
      expect(result, isEmpty);
    });

    test('preferExisting normalizes known tags while keeping new ones', () {
      final result = LocalLlmClient.applyClassificationPolicy(
        rawTags: ['scifi', '新标签'],
        mode: AiClassificationMode.preferExisting,
        allowedCategories: allowed,
      );
      expect(result, ['SciFi', '新标签']);
    });

    test('buildTagPrompt includes strict constraint when in strict mode', () {
      final prompt = LocalLlmClient.buildTagPrompt(
        title: 'Test Movie',
        classificationMode: AiClassificationMode.strict,
        allowedCategories: allowed,
      );
      expect(prompt, contains('Never invent new tags.'));
      expect(prompt, contains('【题材】：动作、SciFi'));
      expect(prompt, contains('Simplified Chinese'));
    });
  });

  group('InMemoryMediaStatsRepository global tag operations', () {
    test('counts, merges, renames, and deletes tags across items', () async {
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertDiscoveredItems([
        MediaItem(
          id: '1',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: 'a.mp4',
          title: 'a',
          uri: 'file:///a.mp4',
          tags: const ['sci-fi', '动作'],
        ),
        MediaItem(
          id: '2',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: 'b.mp4',
          title: 'b',
          uri: 'file:///b.mp4',
          tags: const ['科幻', '动作'],
        ),
      ]);

      final counts = await repo.getTagUsageCounts();
      expect(counts['动作'], 2);
      expect(counts['sci-fi'], 1);

      await repo.mergeTagsGlobally(
        sourceTags: ['sci-fi', '科幻'],
        targetTag: '科幻片',
      );
      final afterMerge = await repo.queryLibrary();
      expect(afterMerge.firstWhere((e) => e.id == '1').tags, ['科幻片', '动作']);
      expect(afterMerge.firstWhere((e) => e.id == '2').tags, ['科幻片', '动作']);

      await repo.deleteTagGlobally('动作');
      final afterDelete = await repo.queryLibrary();
      expect(afterDelete.firstWhere((e) => e.id == '1').tags, ['科幻片']);
    });
  });

  group('Templates, AI category parsing, and dialog safety', () {
    test('applyCategories merges and deduplicates tags without dropping existing', () {
      const base = TagTaxonomy(
        initialized: true,
        categories: [
          TagCategory(
            id: 'c1',
            name: '题材',
            colorValue: 0xFF38BDF8,
            tags: ['自建标签'],
          ),
        ],
      );
      final tpl = TagTaxonomyTemplate.builtInTemplates.first;
      final merged = base.applyCategories(tpl.categories, mergeWithExisting: true);
      final genre = merged.categories.firstWhere((c) => c.name == '题材');
      expect(genre.tags, containsAll(['自建标签', '动作', '科幻']));
      expect(merged.categories.length, greaterThanOrEqualTo(tpl.categories.length));
    });

    test('LocalLlmClient.parseGeneratedCategories parses AI JSON template', () {
      final cats = LocalLlmClient.parseGeneratedCategories(
        '```json\n{"categories":[{"name":"二次元","tags":["番剧","MMD"]},{"name":"画质","tags":["4K","60fps"]}]}\n```',
      );
      expect(cats.length, 2);
      expect(cats.first.name, '二次元');
      expect(cats.first.tags, ['番剧', 'MMD']);
    });

    testWidgets('canceling empty batch-create dialog disposes cleanly without error', (tester) async {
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

      await tester.tap(find.byTooltip('批量创建分类组'));
      await tester.pumpAndSettle();
      expect(find.text('批量创建分类组'), findsOneWidget);

      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(find.text('批量创建分类组'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('ViewingStatsPage renders watch summary and preferences', (tester) async {
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertDiscoveredItems([
        const MediaItem(
          id: 'v1',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: 'a.mp4',
          title: '最爱电影',
          uri: 'file:///a.mp4',
          sizeBytes: 500 * 1024 * 1024,
          durationMs: 3600000,
          playCount: 3,
          completionRate: 0.9,
          isFavorite: true,
          tags: ['科幻'],
        ),
      ]);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
          ],
          child: const MaterialApp(
            home: ViewingStatsPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('观影偏好与时长报告'), findsNothing);
      expect(find.text('观影偏好与统计报告'), findsOneWidget);
      expect(find.text('3 次'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('#科幻 (1 部)'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('#科幻 (1 部)'), findsOneWidget);
    });
  });
}
