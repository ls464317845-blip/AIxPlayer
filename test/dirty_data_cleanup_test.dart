import 'dart:io';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/player/video_engine.dart';
import 'package:aix_player/core/privacy/credential_vault.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/sources/local_file_probe.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/sources/source_factory.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/core/thumbnails/thumbnail_service.dart';
import 'package:aix_player/features/feed/feed_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

class _SpyThumbnailService extends ThumbnailService {
  _SpyThumbnailService() : super(engine: _NoOpVideoEngine());

  final List<String> deletedIds = [];

  @override
  Future<void> deleteThumbnail(String itemId) async {
    deletedIds.add(itemId);
  }

  @override
  Future<void> deleteThumbnails(Iterable<String> itemIds) async {
    deletedIds.addAll(itemIds);
  }
}

class _NoOpVideoEngine implements VideoEngine {
  @override
  Future<VideoPlayerHandle> createPlayer() =>
      throw UnimplementedError('Not needed in cleanup tests');
}

class _FakeLocalMediaSource implements MediaSource {
  _FakeLocalMediaSource(this.config, this.items);

  @override
  final SourceConfig config;

  final List<MediaItem> items;

  @override
  String get id => config.id;

  @override
  String get displayName => config.name;

  @override
  MediaSourceType get type => config.type;

  @override
  bool get isReadOnly => false;

  @override
  bool get supportsPagination => false;

  @override
  Future<List<MediaItem>> fetchPage({int page = 1, String? query}) async =>
      page == 1 ? items : const [];

  @override
  Future<({Uri uri, Map<String, String> headers})> resolvePlayableStream(
    MediaItem item,
  ) async =>
      (uri: Uri.parse(item.uri), headers: const <String, String>{});

  @override
  Future<Set<String>> deleteManyPermanently(List<MediaItem> items) async => {};

  @override
  Future<bool> deletePermanently(MediaItem item) async => false;

  @override
  Future<void> dispose() async {}

  @override
  Future<int> emptyTrash() async => 0;

  @override
  Future<Map<String, String>> moveManyToTrash(List<MediaItem> items) async => {};

  @override
  Future<String> moveToTrash(MediaItem item) async => item.uri;

  @override
  Future<Uri> resolvePlayableUri(MediaItem item) async => Uri.parse(item.uri);

  @override
  Future<String> restoreFromTrash(MediaItem item) async => item.uri;

  @override
  Future<Map<String, String>> restoreManyFromTrash(List<MediaItem> items) async => {};

  @override
  Future<List<MediaItem>> scanMedia() async => items;
}

class _FakeRegistry extends MediaSourceRegistry {
  _FakeRegistry(this._source) : super(vault: CredentialVault());

  final MediaSource _source;

  @override
  Future<MediaSource> getOrCreate(SourceConfig config) async => _source;
}

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('aix_cleanup_test_');
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('probeLocalFileExists', () {
    test('returns true for existing file, false for missing, null for non-file URIs', () async {
      final existingFile = File(p.join(tempDir.path, 'alive.mp4'));
      await existingFile.writeAsBytes([1, 2, 3]);
      final missingPath = p.join(tempDir.path, 'deleted.mp4');

      expect(await probeLocalFileExists(existingFile.path), isTrue);
      expect(await probeLocalFileExists(missingPath), isFalse);
      expect(await probeLocalFileExists(existingFile.uri.toString()), isTrue);

      expect(await probeLocalFileExists('content://media/external/video/1'), isNull);
      expect(await probeLocalFileExists('https://example.com/a.mp4'), isNull);
      expect(await probeLocalFileExists('smb://192.168.1.2/share/a.mp4'), isNull);
      expect(await probeLocalFileExists('mock://sample/1'), isNull);
      expect(await probeLocalFileExists(''), isNull);
    });
  });

  group('FeedController dirty data cleanup', () {
    test('Android trash refreshes library and preserves focus and recoverable rows', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final repo = InMemoryMediaStatsRepository();
      final removed = MediaItem(
        id: 'removed',
        sourceId: 'local',
        sourceType: MediaSourceType.local,
        relativePath: 'removed.mp4',
        title: 'removed',
        uri: p.join(tempDir.path, 'removed.mp4'),
      );
      await repo.upsertDiscoveredItems([removed]);
      await repo.setTrashed(itemId: removed.id, isTrashed: true);
      final container = ProviderContainer(overrides: [
        mediaStatsRepositoryProvider.overrideWithValue(repo),
        thumbnailServiceProvider.overrideWithValue(_SpyThumbnailService()),
      ]);
      addTearDown(container.dispose);
      final ctrl = container.read(feedControllerProvider.notifier);
      ctrl.setQueue([
        removed.copyWith(id: 'alias'),
        removed.copyWith(id: 'current', uri: '/current.mp4'),
        removed.copyWith(id: 'next', uri: '/next.mp4'),
      ], initialIndex: 1);
      final revision = container.read(localLibraryRevisionProvider);
      ctrl.onItemTrashed(removed);
      expect(container.read(localLibraryRevisionProvider), revision + 1);
      final feed = container.read(feedControllerProvider);
      expect(feed.items.map((e) => e.id), ['current', 'next']);
      expect(feed.currentItem?.id, 'current');
      expect(await ctrl.pruneMissingLocalItems(), 0);
      await repo.upsertDiscoveredItems([removed.copyWith(id: 'old_visible_alias')]);
      expect(await ctrl.pruneMissingLocalItems(), 1);
      expect((await repo.queryLibrary(trashedOnly: true)).single.id, removed.id);
    });

    test('syncLocalMediaIncremental prunes missing local files and deletes thumbnails', () async {
      final aliveFile = File(p.join(tempDir.path, 'alive.mp4'));
      await aliveFile.writeAsBytes([1, 2, 3, 4]);
      final missingPath = p.join(tempDir.path, 'gone.mp4');

      final srcConfig = SourceConfig(
        id: 'local_test',
        name: '测试本地库',
        type: MediaSourceType.local,
        rootPath: tempDir.path,
        createdAt: DateTime.now(),
      );

      final aliveItem = MediaItem(
        id: 'id_alive',
        sourceId: srcConfig.id,
        sourceType: MediaSourceType.local,
        relativePath: 'alive.mp4',
        title: 'alive',
        uri: aliveFile.path,
        sizeBytes: 4,
      );
      final goneItem = MediaItem(
        id: 'id_gone',
        sourceId: srcConfig.id,
        sourceType: MediaSourceType.local,
        relativePath: 'gone.mp4',
        title: 'gone',
        uri: missingPath,
        sizeBytes: 100,
      );
      final contentItem = MediaItem(
        id: 'id_content',
        sourceId: srcConfig.id,
        sourceType: MediaSourceType.local,
        relativePath: 'content.mp4',
        title: 'content',
        uri: 'content://media/external/video/media/99',
        sizeBytes: 100,
      );

      final repo = InMemoryMediaStatsRepository();
      await repo.upsertSource(srcConfig);
      await repo.upsertDiscoveredItems([aliveItem, goneItem, contentItem]);

      final spyThumb = _SpyThumbnailService();
      final fakeRegistry = _FakeRegistry(
        _FakeLocalMediaSource(srcConfig, [aliveItem]),
      );

      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          mediaSourceRegistryProvider.overrideWithValue(fakeRegistry),
          thumbnailServiceProvider.overrideWithValue(spyThumb),
        ],
      );
      addTearDown(container.dispose);

      final ctrl = container.read(feedControllerProvider.notifier);
      await ctrl.reloadFromRepository();
      expect(container.read(feedControllerProvider).items.length, 3);

      final result = await ctrl.syncLocalMediaIncremental(force: true);
      expect(result.removedCount, 1);
      expect(result.hasChanges, isTrue);
      expect(spyThumb.deletedIds, ['id_gone']);

      final remaining = await repo.queryLibrary(
        sourceType: MediaSourceType.local,
        excludeDisliked: false,
      );
      final remainingIds = remaining.map((e) => e.id).toSet();
      expect(remainingIds, {'id_alive', 'id_content'});
      expect(
        container.read(feedControllerProvider).items.map((e) => e.id).toSet(),
        {'id_alive', 'id_content'},
      );
    });

    test('deleteItemRecords removes DB rows, feed queue items, and thumbnails', () async {
      final repo = InMemoryMediaStatsRepository();
      final item1 = MediaItem(
        id: 'del_1',
        sourceId: 'src',
        sourceType: MediaSourceType.local,
        relativePath: 'a.mp4',
        title: 'a',
        uri: p.join(tempDir.path, 'a.mp4'),
      );
      final item2 = MediaItem(
        id: 'keep_2',
        sourceId: 'src',
        sourceType: MediaSourceType.local,
        relativePath: 'b.mp4',
        title: 'b',
        uri: p.join(tempDir.path, 'b.mp4'),
      );
      final alias = item1.copyWith(id: 'alias', sourceId: 'other');
      await repo.upsertDiscoveredItems([item1, item2, alias]);
      await repo.setTrashed(itemId: alias.id, isTrashed: true);

      final spyThumb = _SpyThumbnailService();
      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          thumbnailServiceProvider.overrideWithValue(spyThumb),
        ],
      );
      addTearDown(container.dispose);

      final ctrl = container.read(feedControllerProvider.notifier);
      ctrl.setQueue([item1, item2]);
      await ctrl.deleteItemRecords(['del_1']);

      expect(spyThumb.deletedIds, containsAll(['del_1', 'alias']));
      expect(await repo.queryLibrary(trashedOnly: true), isEmpty);
      expect(container.read(feedControllerProvider).items.map((e) => e.id), ['keep_2']);
      final dbItems = await repo.queryLibrary(excludeDisliked: false);
      expect(dbItems.map((e) => e.id), ['keep_2']);
    });

    test('pruneMissingRemoteItems removes deleted NAS rows and thumbnails while protecting trash and skipped dirs', () async {
      final repo = InMemoryMediaStatsRepository();
      final alive = MediaItem(
        id: 'smb_alive',
        sourceId: 'nas_1',
        sourceType: MediaSourceType.smb,
        relativePath: 'Movies/alive.mp4',
        title: 'alive',
        uri: '/share/Movies/alive.mp4',
      );
      final deleted = MediaItem(
        id: 'smb_deleted',
        sourceId: 'nas_1',
        sourceType: MediaSourceType.smb,
        relativePath: 'Movies/gone.mp4',
        title: 'gone',
        uri: '/share/Movies/gone.mp4',
        thumbnailPath: '/cache/gone.jpg',
      );
      final deletedDisliked = MediaItem(
        id: 'smb_disliked_deleted',
        sourceId: 'nas_1',
        sourceType: MediaSourceType.smb,
        relativePath: 'Movies/disliked_gone.mp4',
        title: 'disliked_gone',
        uri: '/share/Movies/disliked_gone.mp4',
        isDisliked: true,
      );
      final skippedFolderItem = MediaItem(
        id: 'smb_skipped_dir',
        sourceId: 'nas_1',
        sourceType: MediaSourceType.smb,
        relativePath: 'Private/locked/secret.mp4',
        title: 'secret',
        uri: '/share/Private/locked/secret.mp4',
      );
      final siblingPrefixItem = MediaItem(
        id: 'smb_sibling_prefix',
        sourceId: 'nas_1',
        sourceType: MediaSourceType.smb,
        relativePath: 'Private/locked2/gone.mp4',
        title: 'sibling_gone',
        uri: '/share/Private/locked2/gone.mp4',
      );
      final trashed = MediaItem(
        id: 'smb_trashed',
        sourceId: 'nas_1',
        sourceType: MediaSourceType.smb,
        relativePath: 'Movies/trashed.mp4',
        title: 'trashed',
        uri: '/share/.swipe_trash/trashed.mp4',
        isTrashed: true,
      );
      final otherSource = MediaItem(
        id: 'other_nas_item',
        sourceId: 'nas_2',
        sourceType: MediaSourceType.smb,
        relativePath: 'Movies/other.mp4',
        title: 'other',
        uri: '/other/Movies/other.mp4',
      );
      final feedItem = MediaItem(
        id: 'feed_1',
        sourceId: 'feed_src',
        sourceType: MediaSourceType.remoteFeed,
        relativePath: 'ep1.m3u8',
        title: 'ep1',
        uri: 'https://example.com/ep1.m3u8',
      );
      await repo.upsertDiscoveredItems([
        alive,
        deleted,
        deletedDisliked,
        skippedFolderItem,
        siblingPrefixItem,
        trashed,
        otherSource,
        feedItem,
      ]);

      final spyThumb = _SpyThumbnailService();
      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          thumbnailServiceProvider.overrideWithValue(spyThumb),
        ],
      );
      addTearDown(container.dispose);

      final ctrl = container.read(feedControllerProvider.notifier);
      ctrl.setQueue([alive, deleted, skippedFolderItem, otherSource]);

      // Empty skipped prefix aborts safely (no deletion).
      expect(
        await ctrl.pruneMissingRemoteItems(
          sourceId: 'nas_1',
          sourceType: MediaSourceType.smb,
          discoveredIds: {'smb_alive'},
          skippedDirPrefixes: {''},
        ),
        0,
      );

      // Paginated remoteFeed is never pruned.
      expect(
        await ctrl.pruneMissingRemoteItems(
          sourceId: 'feed_src',
          sourceType: MediaSourceType.remoteFeed,
          discoveredIds: const {},
        ),
        0,
      );

      // Real full-tree diff prune with one skipped subdirectory.
      final removedCount = await ctrl.pruneMissingRemoteItems(
        sourceId: 'nas_1',
        sourceType: MediaSourceType.smb,
        discoveredIds: {'smb_alive'},
        skippedDirPrefixes: {'/Private/locked/'},
      );
      expect(removedCount, 3);
      expect(
        spyThumb.deletedIds.toSet(),
        {'smb_deleted', 'smb_disliked_deleted', 'smb_sibling_prefix'},
      );
      final remainingNas1 = await repo.queryLibrary(
        sourceId: 'nas_1',
        sourceType: MediaSourceType.smb,
        excludeDisliked: false,
      );
      expect(
        remainingNas1.map((e) => e.id).toSet(),
        {'smb_alive', 'smb_skipped_dir'},
      );
      expect(
        (await repo.queryLibrary(sourceId: 'nas_1', trashedOnly: true))
            .map((e) => e.id),
        ['smb_trashed'],
      );
      expect(
        (await repo.queryLibrary(sourceId: 'nas_2')).map((e) => e.id),
        ['other_nas_item'],
      );
      expect(
        (await repo.queryLibrary(sourceId: 'feed_src')).map((e) => e.id),
        ['feed_1'],
      );
      expect(
        container.read(feedControllerProvider).items.map((e) => e.id).toSet(),
        {'smb_alive', 'smb_skipped_dir', 'other_nas_item'},
      );
    });
  });
}
