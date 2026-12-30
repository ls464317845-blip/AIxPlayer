/*
 * Copyright (c) 2019-2026 北京简单一点科技有限公司, All rights reserved.
 */

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'package:aix_player/core/database/app_database.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/sources/native/ios_local_trash.dart';

MediaItem video(String id, String uri, {String? rel}) => MediaItem(
  id: id,
  uri: uri,
  relativePath: rel ?? '$id.mp4',
  sourceId: 'local',
  title: id,
  sourceType: MediaSourceType.local,
  sizeBytes: 3,
  isFavorite: true,
  lastPositionMs: 1200,
  tags: const ['tag'],
);

void main() {
  late Directory root;
  late File file;
  late MediaItem local;
  final photo = video('photo', 'phasset://ABC/L0/001');
  setUp(() async {
    root = await Directory.systemTemp.createTemp('ios_trash_');
    file = await File(p.join(root.path, 'local.mp4')).writeAsBytes([1, 2, 3]);
    local = video('local', file.path);
  });
  tearDown(() async => root.delete(recursive: true));

  test(
    'new marks survive DB reopen and rescanning, undo preserves metadata',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final dbFile = File(p.join(root.path, 'media.sqlite'));
      var db = AppDatabase(NativeDatabase(dbFile));
      addTearDown(() => db.close());
      var repo = DriftMediaStatsRepository(db);
      await repo.upsertSource(
        const SourceConfig(
          id: 'local',
          name: 'Local',
          type: MediaSourceType.local,
          rootPath: kDefaultDeviceMediaRoot,
        ),
      );
      // The database sees iOS paths even when this test runs on Windows.
      final appVideo = local.copyWith(uri: '/Documents/local.mp4');
      final items = [photo, appVideo, appVideo.copyWith(id: 'alias')];
      await repo.upsertDiscoveredItems(items);
      const trash = IosLocalTrash();
      final marked = trash.mark([photo, appVideo]);
      for (final entry in marked.entries) {
        await repo.setTrashed(
          itemId: entry.key,
          isTrashed: true,
          trashedUri: entry.value,
        );
      }
      expect(trash.mark([local]), {local.id: file.path});
      expect(await file.exists(), isTrue);
      expect(
        await Directory(p.join(root.path, kSwipeTrashFolderName)).exists(),
        isFalse,
      );
      await db.close();
      db = AppDatabase(NativeDatabase(dbFile));
      repo = DriftMediaStatsRepository(db);
      await repo.upsertDiscoveredItems([
        photo,
        appVideo.copyWith(sizeBytes: 42),
        appVideo.copyWith(id: 'new-alias'),
      ]);
      expect(await repo.queryLibrary(), isEmpty);
      final pending = await repo.queryLibrary(trashedOnly: true);
      expect(pending, hasLength(4));
      expect(pending.singleWhere((e) => e.id == 'local').sizeBytes, 3);
      for (final item in pending) {
        final uri = await trash.restore(item);
        expect(uri, item.uri);
        await repo.setTrashed(
          itemId: item.id,
          isTrashed: false,
          trashedUri: uri,
        );
      }
      final restored = await repo.queryLibrary();
      expect(restored, hasLength(4));
      for (final item in restored) {
        expect(item.isFavorite, isTrue);
        expect(item.lastPositionMs, 1200);
        expect(item.tags, ['tag']);
      }
    },
  );

  test(
    'mixed cancellation leaves all files untouched, photo IDs submitted once',
    () async {
      var calls = 0;
      final trash = IosLocalTrash(
        deletePhotos: (uris) async {
          calls++;
          expect(uris, [photo.uri]);
          expect(await file.exists(), isTrue);
          return false;
        },
      );
      await expectLater(
        trash.purge([local, photo, photo.copyWith(id: 'other')]),
        throwsA(isA<MediaTrashCancelledException>()),
      );
      expect(calls, 1);
      expect(await file.readAsBytes(), [1, 2, 3]);
    },
  );

  test('permission or bridge failures stop local deletion', () async {
    for (final callback in <Future<bool?> Function(List<String>)>[
      (_) async => null,
      (_) async => throw StateError('denied'),
    ]) {
      await expectLater(
        IosLocalTrash(deletePhotos: callback).purge([local, photo]),
        throwsStateError,
      );
      expect(await file.exists(), isTrue);
    }
  });

  test(
    'mixed purge reports only files actually deleted, preserves changed files',
    () async {
      final changed = await File(
        p.join(root.path, 'other.mp4'),
      ).writeAsBytes([9]);
      final trash = IosLocalTrash(deletePhotos: (_) async => true);
      final removed = await trash.purge([
        local,
        photo,
        video('missing', p.join(root.path, 'missing.mp4')),
        video('changed', changed.path).copyWith(isTrashed: true),
      ]);
      expect(removed, {'photo', 'local'});
      expect(await file.exists(), isFalse);
      expect(await changed.readAsBytes(), [9]);
    },
  );

  test('local-only purge never prompts for Photos', () async {
    final trash = IosLocalTrash(
      deletePhotos: (_) async => fail('unexpected prompt'),
    );
    expect(await trash.purge([local]), {'local'});
    expect(await file.exists(), isFalse);
  });

  test(
    'legacy private bin restores to original parent after iOS container change',
    () async {
      final bin = await Directory(
        p.join(root.path, 'PrivateMedia', 'private', kSwipeTrashFolderName),
      ).create(recursive: true);
      final original = await file.rename(p.join(bin.path, 'local_123.mp4'));
      final trash = IosLocalTrash(support: () async => root);
      final item = local.copyWith(
        uri:
            '/var/mobile/Containers/Data/Application/old/Library/Application Support/PrivateMedia/private/.swipe_trash/local_123.mp4',
        relativePath: '私密下载/local.mp4',
      );
      final restored = await trash.restore(item);
      expect(restored, p.join(bin.parent.path, 'local.mp4'));
      expect(await File(restored).readAsBytes(), [1, 2, 3]);
      expect(await original.exists(), isFalse);
    },
  );

  test(
    'legacy restore refuses collisions and missing or ambiguous targets',
    () async {
      final bin = await Directory(
        p.join(root.path, kSwipeTrashFolderName),
      ).create();
      final old = await file.copy(p.join(bin.path, 'local_1.mp4'));
      final item = local.copyWith(uri: old.path);
      const trash = IosLocalTrash();
      await expectLater(
        trash.restore(item),
        throwsA(isA<FileSystemException>()),
      );
      await expectLater(
        trash.restore(
          item.copyWith(relativePath: '../escape.mp4'),
          customRoot: root.path,
        ),
        throwsA(isA<FileSystemException>()),
      );
      expect(await old.exists(), isTrue);
      expect(await file.exists(), isTrue);
      final nested = await Directory(p.join(root.path, 'nested')).create();
      expect(
        await trash.restore(
          item.copyWith(relativePath: 'nested/local.mp4'),
          customRoot: root.path,
        ),
        p.join(nested.path, 'local.mp4'),
      );
    },
  );
}
