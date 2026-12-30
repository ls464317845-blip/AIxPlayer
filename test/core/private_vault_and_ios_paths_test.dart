import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/ui/ios_download_destination_dialog.dart';

import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/privacy/private_vault_service_io.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/features/library/widgets/folder_browser_view.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('iOS private downloads', () {
    const channel = MethodChannel('dev.aixplayer.app/local_media');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.iOS);
    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      messenger.setMockMethodCallHandler(channel, null);
    });

    test('private download labels and library path match the scan', () {
      const uri = '/Library/Application Support/PrivateMedia/私密下载/a.ts';
      expect(downloadRelativePath(uri, 'a.ts'), '私密下载/a.ts');
      expect(formatDownloadDestinationLabel(uri), '仅 AIxPlayer 可见');
      expect(
        formatPendingDownloadTargetLabel(IosDownloadSaveLocation.privateMedia),
        '仅 AIxPlayer 可见',
      );
      expect(
        downloadRelativePath('/Documents/AIxPlayer/a.ts', 'a.ts'),
        'AIxPlayer/a.ts',
      );
      expect(formatDownloadDestinationLabel('phasset://123'), '系统相册');
    });

    test(
      'migration passes only requested URIs and requires a full mapping',
      () async {
        const service = FolderVisibilityService();
        const uri = 'phasset://123';
        const path = '/Library/Application Support/PrivateMedia/私密相册/a.mov';
        messenger.setMockMethodCallHandler(channel, (call) async {
          expect(call.method, 'movePrivateVideos');
          final args = call.arguments as Map;
          return args['restore'] == true ? {path: uri} : {uri: path};
        });
        expect(await service.moveIosVideos([uri], restore: false), {uri: path});
        expect(await service.moveIosVideos([path], restore: true), {path: uri});
        await expectLater(
          service.moveIosVideos([uri, 'phasset://456'], restore: false),
          throwsStateError,
        );
      },
    );

    test(
      'system cancellation propagates without a successful mapping',
      () async {
        messenger.setMockMethodCallHandler(
          channel,
          (_) async => throw PlatformException(code: 'cancelled'),
        );
        await expectLater(
          const FolderVisibilityService().moveIosVideos([
            'phasset://123',
          ], restore: false),
          throwsA(isA<PlatformException>()),
        );
      },
    );
  });

  group('PrivateVaultService', () {
    test('migrates legacy videos once and leaves the original import intact', () async {
      final root = await Directory.systemTemp.createTemp('legacy_move_');
      addTearDown(() => root.delete(recursive: true));
      final original = await File('${root.path}/clip.mp4').writeAsBytes([1, 2, 3]);
      final vault = PrivateVaultService(overrideRoot: root);
      await vault.importFilePaths([original.path]);
      expect(await vault.migrateToPrivateDownloads(), 1);
      expect(await vault.migrateToPrivateDownloads(), 0);
      final files = await Directory('${root.path}/PrivateMedia/私密下载').list().toList();
      expect(await File(files.single.path).readAsBytes(), await original.readAsBytes());
    });

    test(
      'imports, lists, and deletes isolated files safely without deleting originals by default',
      () async {
        final tempRoot = await Directory.systemTemp.createTemp(
          'aix_vault_test_',
        );
        final sourceDir = await Directory(
          '${tempRoot.path}/src',
        ).create(recursive: true);
        final vaultRoot = await Directory(
          '${tempRoot.path}/support',
        ).create(recursive: true);
        final sample = File('${sourceDir.path}/secret_clip.mp4');
        await sample.writeAsBytes([1, 2, 3, 4, 5, 6, 7, 8]);

        final service = PrivateVaultService(overrideRoot: vaultRoot);
        final imported = await service.importFilePaths([sample.path]);
        expect(imported, hasLength(1));
        expect(await sample.exists(), isTrue);

        final listed = await service.listItems();
        expect(listed, hasLength(1));
        expect(listed.first.title, 'secret_clip');
        expect(listed.first.sizeBytes, 8);
        expect(await File(listed.first.vaultPath).exists(), isTrue);

        await service.deleteItem(listed.first.id);
        expect(await service.listItems(), isEmpty);
        expect(await File(listed.first.vaultPath).exists(), isFalse);

        await tempRoot.delete(recursive: true);
      },
    );
  });

  group('resolveLocalFolderAbsolutePath for iOS paths', () {
    test(
      'returns phasset-album:// URI for iOS Photos items instead of Android /storage path',
      () {
        const folder = FolderNodeEntry(
          name: '相册',
          path: '相册',
          recursiveItems: [
            MediaItem(
              id: 'p1',
              sourceId: kDefaultDeviceMediaSourceId,
              sourceType: MediaSourceType.local,
              relativePath: '相册/demo.mp4',
              title: 'demo',
              uri: 'phasset://ABC-123',
            ),
          ],
          directSubfolderNames: {},
        );

        final resolved = resolveLocalFolderAbsolutePath(folder, const []);
        expect(resolved, 'phasset-album://相册');
      },
    );

    test('returns PrivateMedia root for hidden iOS sandbox folders', () {
      const folder = FolderNodeEntry(
        name: 'AIxPlayer',
        path: 'AIxPlayer',
        recursiveItems: [
          MediaItem(
            id: 's1',
            sourceId: kDefaultDeviceMediaSourceId,
            sourceType: MediaSourceType.local,
            relativePath: 'AIxPlayer/clip.mp4',
            title: 'clip',
            uri:
                '/var/mobile/Containers/Data/Application/UUID1/Library/Application Support/PrivateMedia/f123/clip.mp4',
          ),
        ],
        directSubfolderNames: {},
      );

      final resolved = resolveLocalFolderAbsolutePath(folder, const []);
      expect(
        resolved,
        '/var/mobile/Containers/Data/Application/UUID1/Library/Application Support/PrivateMedia/f123',
      );
    });
  });
}
