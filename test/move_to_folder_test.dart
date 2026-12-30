import 'dart:io';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/sources/local_file_mover.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/sources/remote/webdav_media_source.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:path/path.dart' as p;

void main() {
  group('WebDavMediaSource.moveItemToDirectory', () {
    final config = SourceConfig(
      id: 'dav_1',
      name: 'MyWebDAV',
      type: MediaSourceType.webdav,
      host: '192.168.1.10',
      port: 5244,
      shareName: '/dav',
      rootPath: '/dav',
    );

    test('sends MOVE with Destination and Overwrite headers', () async {
      final captured = <http.BaseRequest>[];
      final existingPaths = <String>{};
      final client = MockClient((req) async {
        captured.add(req);
        if (req.method == 'MKCOL') {
          return http.Response('', 201);
        }
        if (req.method == 'HEAD') {
          return http.Response(
            '',
            existingPaths.contains(req.url.path) ? 200 : 404,
          );
        }
        if (req.method == 'MOVE') {
          return http.Response('', 201);
        }
        return http.Response('', 404);
      });

      final source = WebDavMediaSource(config, httpClient: client);
      final item = MediaItem(
        id: computeMediaId('dav_1', 'Movies/demo.mp4'),
        sourceId: 'dav_1',
        sourceType: MediaSourceType.webdav,
        relativePath: 'Movies/demo.mp4',
        title: 'demo',
        uri: 'http://192.168.1.10:5244/dav/Movies/demo.mp4',
      );

      final result = await source.moveItemToDirectory(
        item: item,
        targetRelativeDir: 'Favorites',
        conflictPolicy: UploadConflictPolicy.autoRename,
      );

      expect(result.wasSkipped, isFalse);
      expect(result.relativePath, 'Favorites/demo.mp4');
      expect(result.finalFileName, 'demo.mp4');

      final moveReq = captured.firstWhere((r) => r.method == 'MOVE');
      expect(
        moveReq.headers['Destination'],
        'http://192.168.1.10:5244/dav/Favorites/demo.mp4',
      );
      expect(moveReq.headers['Overwrite'], 'F');
    });

    test('auto-renames when destination already exists', () async {
      final client = MockClient((req) async {
        if (req.method == 'MKCOL') return http.Response('', 201);
        if (req.method == 'HEAD') {
          final exists = req.url.path == '/dav/Favorites/demo.mp4';
          return http.Response('', exists ? 200 : 404);
        }
        if (req.method == 'MOVE') return http.Response('', 201);
        return http.Response('', 404);
      });

      final source = WebDavMediaSource(config, httpClient: client);
      final item = MediaItem(
        id: computeMediaId('dav_1', 'demo.mp4'),
        sourceId: 'dav_1',
        sourceType: MediaSourceType.webdav,
        relativePath: 'demo.mp4',
        title: 'demo',
        uri: 'http://192.168.1.10:5244/dav/demo.mp4',
      );

      final result = await source.moveItemToDirectory(
        item: item,
        targetRelativeDir: 'Favorites',
        conflictPolicy: UploadConflictPolicy.autoRename,
      );

      expect(result.finalFileName, 'demo (1).mp4');
      expect(result.relativePath, 'Favorites/demo (1).mp4');
    });

    test('skips when already inside target directory', () async {
      var networkCalls = 0;
      final client = MockClient((req) async {
        networkCalls++;
        return http.Response('', 200);
      });

      final source = WebDavMediaSource(config, httpClient: client);
      final item = MediaItem(
        id: computeMediaId('dav_1', 'Favorites/demo.mp4'),
        sourceId: 'dav_1',
        sourceType: MediaSourceType.webdav,
        relativePath: 'Favorites/demo.mp4',
        title: 'demo',
        uri: 'http://192.168.1.10:5244/dav/Favorites/demo.mp4',
      );

      final result = await source.moveItemToDirectory(
        item: item,
        targetRelativeDir: 'Favorites',
      );

      expect(result.wasSkipped, isTrue);
      expect(networkCalls, 0);
    });

    test('throws descriptive error on HTTP 405 Method Not Allowed', () async {
      final client = MockClient((req) async {
        if (req.method == 'MKCOL') return http.Response('', 201);
        if (req.method == 'HEAD') return http.Response('', 404);
        if (req.method == 'MOVE') return http.Response('', 405);
        return http.Response('', 404);
      });

      final source = WebDavMediaSource(config, httpClient: client);
      final item = MediaItem(
        id: computeMediaId('dav_1', 'demo.mp4'),
        sourceId: 'dav_1',
        sourceType: MediaSourceType.webdav,
        relativePath: 'demo.mp4',
        title: 'demo',
        uri: 'http://192.168.1.10:5244/dav/demo.mp4',
      );

      expect(
        () => source.moveItemToDirectory(
          item: item,
          targetRelativeDir: 'Favorites',
        ),
        throwsA(
          isA<UnsupportedError>().having(
            (e) => e.message,
            'message',
            contains('WEBDAV_MOVE_NOT_SUPPORTED'),
          ),
        ),
      );
    });
  });

  group('moveLocalVideoFile', () {
    test('moves file into new subfolder and auto-renames on conflict', () async {
      final tempRoot = await Directory.systemTemp.createTemp('aix_move_test_');
      addTearDown(() async {
        if (await tempRoot.exists()) await tempRoot.delete(recursive: true);
      });

      final srcDir = Directory(p.join(tempRoot.path, 'Camera'));
      final dstDir = Directory(p.join(tempRoot.path, 'Favorites'));
      await srcDir.create(recursive: true);
      await dstDir.create(recursive: true);

      final srcFile = File(p.join(srcDir.path, 'clip.mp4'));
      await srcFile.writeAsString('video-content-new');
      final existingDst = File(p.join(dstDir.path, 'clip.mp4'));
      await existingDst.writeAsString('video-content-old');

      final item = MediaItem(
        id: computeMediaId('local_1', 'Camera/clip.mp4'),
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: 'Camera/clip.mp4',
        title: 'clip',
        uri: srcFile.path,
      );

      final outcome = await moveLocalVideoFile(
        item: item,
        targetDirPath: dstDir.path,
        sourceRootPath: tempRoot.path,
        conflictPolicy: UploadConflictPolicy.autoRename,
      );

      expect(outcome.ok, isTrue);
      expect(outcome.skipped, isFalse);
      expect(outcome.finalFileName, 'clip (1).mp4');
      expect(outcome.relativePath, 'Favorites/clip (1).mp4');
      expect(await srcFile.exists(), isFalse);
      expect(await existingDst.exists(), isTrue);
      expect(await File(outcome.destPath).readAsString(), 'video-content-new');
    });
  });

  group('InMemoryMediaStatsRepository.migrateMovedItem', () {
    test('preserves favorite, tags, summary, stats and removes old id', () async {
      final repo = InMemoryMediaStatsRepository();
      final oldId = computeMediaId('dav_1', 'Inbox/fav.mp4');
      final oldItem = MediaItem(
        id: oldId,
        sourceId: 'dav_1',
        sourceType: MediaSourceType.webdav,
        relativePath: 'Inbox/fav.mp4',
        title: 'fav',
        uri: 'http://nas/dav/Inbox/fav.mp4',
        sizeBytes: 1024,
        playCount: 5,
        lastPositionMs: 12000,
        completionRate: 0.85,
        isFavorite: true,
        aiSummary: 'Great clip',
        tags: const ['Travel', '4K'],
        thumbnailPath: '/tmp/old.jpg',
      );
      await repo.upsertDiscoveredItems([oldItem]);

      final migrated = await repo.migrateMovedItem(
        oldItem: oldItem,
        newRelativePath: 'Favorites/fav.mp4',
        newUri: 'http://nas/dav/Favorites/fav.mp4',
        newTitle: 'fav',
      );

      final expectedNewId = computeMediaId('dav_1', 'Favorites/fav.mp4');
      expect(migrated.id, expectedNewId);
      expect(migrated.isFavorite, isTrue);
      expect(migrated.playCount, 5);
      expect(migrated.lastPositionMs, 12000);
      expect(migrated.completionRate, 0.85);
      expect(migrated.aiSummary, 'Great clip');
      expect(migrated.tags, ['Travel', '4K']);

      final all = await repo.queryLibrary();
      expect(all.length, 1);
      expect(all.first.id, expectedNewId);
    });
  });
}
