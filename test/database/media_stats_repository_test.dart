import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/database/app_database.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/core/storage/media_stats_repository.dart';

void main() {
  late AppDatabase db;
  late DriftMediaStatsRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftMediaStatsRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('incremental upsert preserves playCount, favorites, and AI tags', () async {
    await repo.upsertSource(
      const SourceConfig(
        id: 'src_1',
        name: 'NAS Share',
        type: MediaSourceType.smb,
        host: '192.168.1.10',
        shareName: 'videos',
        rootPath: '',
      ),
    );

    final initial = MediaItem(
      id: 'item_a',
      sourceId: 'src_1',
      sourceType: MediaSourceType.smb,
      relativePath: 'a.mp4',
      title: 'Clip A',
      uri: '/videos/a.mp4',
      sizeBytes: 500 * 1024 * 1024,
    );

    await repo.upsertDiscoveredItems([initial]);
    await repo.recordPlayback(
      itemId: 'item_a',
      positionMs: 12000,
      completionRate: 0.75,
    );
    await repo.setFavorite(itemId: 'item_a', isFavorite: true);
    await repo.updateAiMetadata(
      itemId: 'item_a',
      summary: '海边日落航拍',
      tags: const ['日落', '航拍'],
    );

    // Re-scan same file with updated size; stats & AI tags must stay intact.
    await repo.upsertDiscoveredItems([
      initial.copyWith(sizeBytes: 510 * 1024 * 1024),
    ]);

    final found = await repo.queryLibrary(searchQuery: '航拍');
    expect(found, hasLength(1));
    expect(found.first.playCount, 1);
    expect(found.first.isFavorite, isTrue);
    expect(found.first.completionRate, closeTo(0.75, 0.001));
    expect(found.first.sizeBytes, 510 * 1024 * 1024);
    expect(found.first.tags, containsAll(['日落', '航拍']));
  });

  test('trash filter and cold large file query sort largest first', () async {
    await repo.upsertDiscoveredItems([
      const MediaItem(
        id: 'small_cold',
        sourceId: 's1',
        sourceType: MediaSourceType.local,
        relativePath: 'small.mp4',
        title: 'Small Cold',
        uri: '/small.mp4',
        sizeBytes: 100,
      ),
      const MediaItem(
        id: 'huge_cold',
        sourceId: 's1',
        sourceType: MediaSourceType.local,
        relativePath: 'huge.mkv',
        title: 'Huge Cold',
        uri: '/huge.mkv',
        sizeBytes: 9000,
      ),
      const MediaItem(
        id: 'hot_watched',
        sourceId: 's1',
        sourceType: MediaSourceType.local,
        relativePath: 'hot.mp4',
        title: 'Hot Watched',
        uri: '/hot.mp4',
        sizeBytes: 5000,
      ),
    ]);

    await repo.recordPlayback(
      itemId: 'hot_watched',
      positionMs: 5000,
      completionRate: 0.9,
    );

    final cold = await repo.findColdItems(
      cutoff: DateTime.now().subtract(const Duration(days: 30)),
      maxPlayCount: 0,
    );
    expect(cold.map((e) => e.id).toList(), ['huge_cold', 'small_cold']);

    await repo.setTrashed(
      itemId: 'huge_cold',
      isTrashed: true,
      trashedUri: '/.swipe_trash/huge.mkv',
    );

    final active = await repo.queryLibrary(trashedOnly: false);
    final trashed = await repo.queryLibrary(trashedOnly: true);
    expect(active.map((e) => e.id), isNot(contains('huge_cold')));
    expect(trashed.map((e) => e.id), ['huge_cold']);
  });

  group('disliked, tags, getAllTags, and multi-tag queryLibrary', () {
    Future<void> runContractSuite(MediaStatsRepository repository) async {
      await repository.upsertDiscoveredItems([
        const MediaItem(
          id: 'v1',
          sourceId: 'src_1',
          sourceType: MediaSourceType.local,
          relativePath: 'v1.mp4',
          title: 'Sunset Beach',
          uri: '/v1.mp4',
        ),
        const MediaItem(
          id: 'v2',
          sourceId: 'src_1',
          sourceType: MediaSourceType.local,
          relativePath: 'v2.mp4',
          title: 'Mountain Drone',
          uri: '/v2.mp4',
        ),
        const MediaItem(
          id: 'v3',
          sourceId: 'src_2',
          sourceType: MediaSourceType.smb,
          relativePath: 'v3.mp4',
          title: 'City Night',
          uri: '/v3.mp4',
        ),
        const MediaItem(
          id: 'v4_trashed',
          sourceId: 'src_1',
          sourceType: MediaSourceType.local,
          relativePath: 'v4.mp4',
          title: 'Trashed Clip',
          uri: '/v4.mp4',
        ),
      ]);

      // 1. setDisliked + dislikedOnly / excludeDisliked + upsert preservation.
      await repository.setDisliked(itemId: 'v2', isDisliked: true);

      // Re-upsert v2 to ensure isDisliked is preserved.
      await repository.upsertDiscoveredItems([
        const MediaItem(
          id: 'v2',
          sourceId: 'src_1',
          sourceType: MediaSourceType.local,
          relativePath: 'v2.mp4',
          title: 'Mountain Drone Updated',
          uri: '/v2.mp4',
          sizeBytes: 2048,
        ),
      ]);

      final dislikedItems = await repository.queryLibrary(dislikedOnly: true);
      expect(dislikedItems.map((e) => e.id), ['v2']);
      expect(dislikedItems.first.isDisliked, isTrue);
      expect(dislikedItems.first.title, 'Mountain Drone Updated');

      final feedVisible = await repository.queryLibrary(excludeDisliked: true);
      expect(feedVisible.map((e) => e.id), isNot(contains('v2')));
      expect(feedVisible.map((e) => e.id), containsAll(['v1', 'v3', 'v4_trashed']));

      // Undo disliked.
      await repository.setDisliked(itemId: 'v2', isDisliked: false);
      expect(await repository.queryLibrary(dislikedOnly: true), isEmpty);

      // 2. updateTags sanitizes and preserves aiSummary.
      await repository.updateAiMetadata(
        itemId: 'v1',
        summary: 'Golden hour waves',
        tags: const ['initial'],
      );
      await repository.updateTags(
        itemId: 'v1',
        tags: const [' #Travel ', 'Sunset', '##travel', '', '   ', '#4K'],
      );
      await repository.updateTags(
        itemId: 'v2',
        tags: const ['Drone', '#4k', 'Nature'],
      );
      await repository.updateTags(
        itemId: 'v3',
        tags: const ['City', 'Night'],
      );
      await repository.updateTags(
        itemId: 'v4_trashed',
        tags: const ['HiddenTrashTag'],
      );
      await repository.setTrashed(itemId: 'v4_trashed', isTrashed: true);

      final v1List = await repository.queryLibrary(searchQuery: 'Sunset Beach');
      expect(v1List, hasLength(1));
      expect(v1List.first.aiSummary, 'Golden hour waves');
      expect(v1List.first.tags, ['Travel', 'Sunset', '4K']);

      // Re-upsert v1 to ensure tags are preserved.
      await repository.upsertDiscoveredItems([
        const MediaItem(
          id: 'v1',
          sourceId: 'src_1',
          sourceType: MediaSourceType.local,
          relativePath: 'v1.mp4',
          title: 'Sunset Beach',
          uri: '/v1.mp4',
          sizeBytes: 999,
        ),
      ]);
      final v1AfterRescan =
          await repository.queryLibrary(searchQuery: 'Sunset Beach');
      expect(v1AfterRescan.first.tags, ['Travel', 'Sunset', '4K']);

      // 3. getAllTags excludes trashed items, deduplicates, sorts alphabetically,
      // and supports optional sourceId filter.
      final allTags = await repository.getAllTags();
      expect(allTags, isNot(contains('HiddenTrashTag')));
      expect(
        allTags,
        containsAll(['4K', 'City', 'Drone', 'Nature', 'Night', 'Sunset', 'Travel']),
      );
      // Verify alphabetical ordering (case-insensitive).
      final sortedCopy = [...allTags]..sort((a, b) {
          final c = a.toLowerCase().compareTo(b.toLowerCase());
          return c != 0 ? c : a.compareTo(b);
        });
      expect(allTags, sortedCopy);

      final src2Tags = await repository.getAllTags(sourceId: 'src_2');
      expect(src2Tags, ['City', 'Night']);

      // 4. Multi-tag queryLibrary with TagMatchMode.any and TagMatchMode.all.
      final anyMatch = await repository.queryLibrary(
        filterTags: const ['#travel', 'DRONE'],
        tagMatchMode: TagMatchMode.any,
      );
      expect(anyMatch.map((e) => e.id), unorderedEquals(['v1', 'v2']));

      final allMatch = await repository.queryLibrary(
        filterTags: const ['4k', '#TRAVEL'],
        tagMatchMode: TagMatchMode.all,
      );
      expect(allMatch.map((e) => e.id), ['v1']);

      final allMatch4k = await repository.queryLibrary(
        filterTags: const ['#4K'],
        tagMatchMode: TagMatchMode.all,
      );
      expect(allMatch4k.map((e) => e.id), unorderedEquals(['v1', 'v2']));
    }

    test('DriftMediaStatsRepository satisfies full contract', () async {
      await runContractSuite(repo);
    });

    test('InMemoryMediaStatsRepository satisfies full contract', () async {
      await runContractSuite(InMemoryMediaStatsRepository());
    });
  });
}
