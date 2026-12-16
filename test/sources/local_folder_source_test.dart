import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/sources/native/local_folder_source.dart';

void main() {
  late Directory tempRoot;
  late LocalFolderSource source;

  setUp(() async {
    tempRoot = await Directory.systemTemp.createTemp('swipe_local_src_');
    source = LocalFolderSource(
      SourceConfig(
        id: 'local_test',
        name: 'Test DCIM',
        type: MediaSourceType.local,
        rootPath: tempRoot.path,
      ),
    );
  });

  tearDown(() async {
    if (await tempRoot.exists()) {
      await tempRoot.delete(recursive: true);
    }
  });

  test('scans nested videos, skips hidden/.swipe_trash, and handles trash lifecycle',
      () async {
    final cameraDir = Directory('${tempRoot.path}${Platform.pathSeparator}Camera');
    final hiddenDir = Directory('${tempRoot.path}${Platform.pathSeparator}.hidden');
    await cameraDir.create(recursive: true);
    await hiddenDir.create(recursive: true);

    final vid1 = File('${cameraDir.path}${Platform.pathSeparator}clip1.mp4');
    final vidHidden = File('${hiddenDir.path}${Platform.pathSeparator}secret.mp4');
    final nonVideo = File('${tempRoot.path}${Platform.pathSeparator}note.txt');
    await vid1.writeAsBytes([1, 2, 3, 4]);
    await vidHidden.writeAsBytes([5, 6, 7]);
    await nonVideo.writeAsString('ignore');

    final items = await source.scanMedia();
    expect(items, hasLength(1));
    expect(items.first.title, 'clip1');
    expect(items.first.relativePath, 'Camera/clip1.mp4');

    // Move to .swipe_trash
    final trashedPath = await source.moveToTrash(items.first);
    expect(await File(trashedPath).exists(), isTrue);
    expect(await vid1.exists(), isFalse);
    expect(await source.scanMedia(), isEmpty);

    // Restore from .swipe_trash
    final restoredPath = await source.restoreFromTrash(
      items.first.copyWith(uri: trashedPath, isTrashed: true),
    );
    expect(await File(restoredPath).exists(), isTrue);
    expect(await source.scanMedia(), hasLength(1));

    // Move to trash again & emptyTrash
    await source.moveToTrash(items.first);
    final removed = await source.emptyTrash();
    expect(removed, 1);

    // Batch moveManyToTrash, restoreManyFromTrash, and deleteManyPermanently
    final vid2 = File('${cameraDir.path}${Platform.pathSeparator}clip2.mp4');
    final vid3 = File('${cameraDir.path}${Platform.pathSeparator}clip3.mp4');
    await vid2.writeAsBytes([10, 20]);
    await vid3.writeAsBytes([30, 40]);

    final batchItems = await source.scanMedia();
    expect(batchItems, hasLength(2));

    final movedMap = await source.moveManyToTrash(batchItems);
    expect(movedMap.length, 2);
    expect(await source.scanMedia(), isEmpty);

    final trashedBatch = batchItems
        .map((e) => e.copyWith(uri: movedMap[e.id], isTrashed: true))
        .toList();
    final restoredMap = await source.restoreManyFromTrash(trashedBatch);
    expect(restoredMap.length, 2);
    expect(await source.scanMedia(), hasLength(2));

    final deletedIds = await source.deleteManyPermanently(batchItems);
    expect(deletedIds, hasLength(2));
    expect(await source.scanMedia(), isEmpty);
  });
}
