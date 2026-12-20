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
      await repo.upsertDiscoveredItems([item1, item2]);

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

      expect(spyThumb.deletedIds, ['del_1']);
      expect(container.read(feedControllerProvider).items.map((e) => e.id), ['keep_2']);
      final dbItems = await repo.queryLibrary(excludeDisliked: false);
      expect(dbItems.map((e) => e.id), ['keep_2']);
    });
  });
}
