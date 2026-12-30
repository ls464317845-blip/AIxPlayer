import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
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

  test('Android trash and restore keep overlapping local sources in sync', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final video = MediaItem(
      id: 'camera',
      sourceId: 'all',
      sourceType: MediaSourceType.local,
      relativePath: 'DCIM/a.mp4',
      title: 'a',
      uri: '/storage/emulated/0/DCIM/a.mp4',
    );
    final alias = video.copyWith(id: 'folder', sourceId: 'dcim');
    await repo.upsertDiscoveredItems([video, alias]);
    await repo.setTrashed(itemId: video.id, isTrashed: true, trashedUri: video.uri);
    await repo.upsertDiscoveredItems([video.copyWith(id: 'rescan')]);
    expect(await repo.queryLibrary(), isEmpty);
    expect(await repo.queryLibrary(trashedOnly: true), hasLength(3));
    await repo.setTrashed(itemId: alias.id, isTrashed: false, trashedUri: video.uri);
    expect(await repo.queryLibrary(), hasLength(3));
    const moved = '/storage/emulated/0/DCIM/.swipe_trash/a.mp4';
    await repo.setTrashed(itemId: video.id, isTrashed: true, trashedUri: moved);
    final pending = await repo.queryLibrary(trashedOnly: true);
    expect(pending, hasLength(3));
    expect(pending.map((e) => e.uri), everyElement(moved));
    await repo.setTrashed(itemId: alias.id, isTrashed: false, trashedUri: video.uri);
    expect((await repo.queryLibrary()).map((e) => e.uri), everyElement(video.uri));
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

  group('fileModifiedAt sorting decoupled from playback and metadata updates', () {
    Future<void> runDateSortSuite(MediaStatsRepository repository) async {
      final tOld = DateTime.utc(2024, 1, 10, 8, 0, 0);
      final tMid = DateTime.utc(2025, 6, 15, 12, 0, 0);
      final tNew = DateTime.utc(2026, 3, 20, 18, 30, 0);

      await repository.upsertDiscoveredItems([
        MediaItem(
          id: 'vid_old',
          sourceId: 'src_1',
          sourceType: MediaSourceType.local,
          relativePath: 'old.mp4',
          title: 'Old Clip',
          uri: '/old.mp4',
          fileModifiedAt: tOld,
          updatedAt: tOld,
        ),
        MediaItem(
          id: 'vid_mid',
          sourceId: 'src_1',
          sourceType: MediaSourceType.webdav,
          relativePath: 'mid.mp4',
          title: 'Mid Clip',
          uri: 'https://nas/mid.mp4',
          fileModifiedAt: tMid,
          updatedAt: tMid,
        ),
        MediaItem(
          id: 'vid_new',
          sourceId: 'src_1',
          sourceType: MediaSourceType.smb,
          relativePath: 'new.mp4',
          title: 'New Clip',
          uri: '/smb/new.mp4',
          fileModifiedAt: tNew,
          updatedAt: tNew,
        ),
      ]);

      // Watching, favoriting, tagging, or generating a thumbnail on the oldest
      // video must NOT pin it to the top of newestAdded.
      await repository.recordPlayback(
        itemId: 'vid_old',
        positionMs: 15000,
        completionRate: 0.9,
      );
      await repository.setFavorite(itemId: 'vid_old', isFavorite: true);
      await repository.updateTags(itemId: 'vid_old', tags: const ['favorite']);
      await repository.updateThumbnailPath(
        itemId: 'vid_old',
        thumbnailPath: '/cache/old.jpg',
      );
      // Re-scanning without a new fileModifiedAt must preserve original file time.
      await repository.upsertDiscoveredItems([
        const MediaItem(
          id: 'vid_old',
          sourceId: 'src_1',
          sourceType: MediaSourceType.local,
          relativePath: 'old.mp4',
          title: 'Old Clip',
          uri: '/old.mp4',
        ),
      ]);

      final newest = await repository.queryLibrary(sort: LibrarySort.newestAdded);
      expect(newest.map((e) => e.id).toList(), ['vid_new', 'vid_mid', 'vid_old']);

      final oldest = await repository.queryLibrary(sort: LibrarySort.oldestAdded);
      expect(oldest.map((e) => e.id).toList(), ['vid_old', 'vid_mid', 'vid_new']);

      // Explicit lastPlayedDesc still puts the watched video first.
      final lastPlayed =
          await repository.queryLibrary(sort: LibrarySort.lastPlayedDesc);
      expect(lastPlayed.first.id, 'vid_old');

      // When a file is genuinely updated on disk/NAS, rescan updates fileModifiedAt.
      final tReplaced = DateTime.utc(2026, 12, 1, 9, 0, 0);
      await repository.upsertDiscoveredItems([
        MediaItem(
          id: 'vid_old',
          sourceId: 'src_1',
          sourceType: MediaSourceType.local,
          relativePath: 'old.mp4',
          title: 'Old Clip',
          uri: '/old.mp4',
          fileModifiedAt: tReplaced,
          updatedAt: tReplaced,
        ),
      ]);
      final afterReplace =
          await repository.queryLibrary(sort: LibrarySort.newestAdded);
      expect(afterReplace.first.id, 'vid_old');
    }

    test('DriftMediaStatsRepository keeps newestAdded/oldestAdded stable after playback', () async {
      await runDateSortSuite(repo);
    });

    test('InMemoryMediaStatsRepository keeps newestAdded/oldestAdded stable after playback', () async {
      await runDateSortSuite(InMemoryMediaStatsRepository());
    });
  });
}
