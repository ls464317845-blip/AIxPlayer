// NFSv3 兼容性实验室端到端测试（覆盖 listExports / ro / rw / 无写权限）。
// 运行：flutter test tool/nfs_lab/nfs_probe_test.dart --no-pub --concurrency=1
import 'dart:io';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/sources/native/nfs_media_source.dart';
import 'package:aix_player/core/sources/native/nfs_v3_client.dart';
import 'package:aix_player/core/sources/native/smb_stream_proxy.dart';
import 'package:flutter_test/flutter_test.dart';

NfsMediaSource _makeSource({
  required String id,
  required String exportPath,
  required String host,
  required int nfsPort,
  required int mountPort,
  required int portmapPort,
  int? uid,
  int? gid,
}) {
  return NfsMediaSource(
    config: SourceConfig(
      id: id,
      name: id,
      type: MediaSourceType.nfs,
      host: host,
      port: nfsPort,
      shareName: exportPath,
      rootPath: '',
      extraConfigJson: NfsExtraConfig.encode(
        portmapPort: portmapPort,
        mountPort: mountPort,
        uid: uid,
        gid: gid,
      ),
    ),
    proxy: SmbStreamProxy(resolver: (_, _) async => null),
  );
}

void main() {
  final host = Platform.environment['NFS_LAB_HOST'] ?? '127.0.0.1';
  final nfsPort = int.tryParse(Platform.environment['NFS_LAB_PORT'] ?? '') ?? 12049;
  final mountPort = int.tryParse(Platform.environment['NFS_LAB_MOUNT_PORT'] ?? '') ?? 12048;
  final portmapPort = int.tryParse(Platform.environment['NFS_LAB_PORTMAP_PORT'] ?? '') ?? 11111;

  test('NFSv3 lab: listExports returns ro, rw, and no_write exports', () async {
    final src = _makeSource(
      id: 'nfs_exports',
      exportPath: '/data_ro',
      host: host,
      nfsPort: nfsPort,
      mountPort: mountPort,
      portmapPort: portmapPort,
    );
    try {
      final exports = await src.listExports();
      // ignore: avoid_print
      print('[NFS listExports] => $exports');
      expect(exports, containsAll(['/data_ro', '/data_rw', '/data_no_write']));
    } finally {
      await src.dispose();
    }
  });

  test('NFSv3 lab [ro]: scans, seeks/reads, and blocks trash/delete with friendly Chinese hint',
      () async {
    final src = _makeSource(
      id: 'nfs_ro',
      exportPath: '/data_ro',
      host: host,
      nfsPort: nfsPort,
      mountPort: mountPort,
      portmapPort: portmapPort,
      uid: 0,
      gid: 0,
    );
    try {
      await src.testConnection();
      final items = await src.scanMediaWithProgress(batchSize: 5);
      // ignore: avoid_print
      print('[NFS ro] scanned=${items.length}');
      expect(items, isNotEmpty);

      // Verify random-access Seek/Read
      final byteSource = await src.openByteSource(items.first.relativePath);
      expect(byteSource, isNotNull);
      final len = await byteSource!.getLength();
      expect(len, greaterThan(0));
      final head = await byteSource.openRange(0, len < 64 ? len : 64).toList();
      expect(head.expand((e) => e).length, len < 64 ? len : 64);

      // Verify read-only trash produces friendly Chinese message
      Object? trashErr;
      try {
        await src.moveToTrash(items.first);
      } catch (e) {
        trashErr = e;
      }
      // ignore: avoid_print
      print('[NFS ro moveToTrash] => $trashErr');
      expect(trashErr, isA<NfsException>());
      expect(trashErr.toString(), contains('只读模式（ro）'));

      // Verify read-only delete produces friendly Chinese message
      Object? delErr;
      try {
        await src.deletePermanently(items.first);
      } catch (e) {
        delErr = e;
      }
      // ignore: avoid_print
      print('[NFS ro deletePermanently] => $delErr');
      expect(delErr, isA<NfsException>());
      expect(delErr.toString(), contains('只读模式（ro）'));
    } finally {
      await src.dispose();
    }
  });

  test('NFSv3 lab [rw]: scans, reads, trashes, restores, and empties trash cleanly',
      () async {
    final src = _makeSource(
      id: 'nfs_rw',
      exportPath: '/data_rw',
      host: host,
      nfsPort: nfsPort,
      mountPort: mountPort,
      portmapPort: portmapPort,
      uid: 0,
      gid: 0,
    );
    try {
      await src.testConnection();
      final items = await src.scanMediaWithProgress();
      // ignore: avoid_print
      print('[NFS rw] scanned=${items.length}');
      final target = items.firstWhere((e) => e.relativePath == 'rw_sample.mp4');

      // 1. Move to trash
      final trashedUri = await src.moveToTrash(target);
      // ignore: avoid_print
      print('[NFS rw] trashedUri=$trashedUri');
      expect(trashedUri, contains('.swipe_trash/'));

      // 2. Restore from trash
      final restoredUri = await src.restoreFromTrash(
        target.copyWith(uri: trashedUri, isTrashed: true),
      );
      // ignore: avoid_print
      print('[NFS rw] restoredUri=$restoredUri');
      expect(restoredUri, contains('rw_sample.mp4'));

      // 3. Move to trash again & empty trash
      await src.moveToTrash(target.copyWith(uri: restoredUri, isTrashed: false));
      final removed = await src.emptyTrash();
      // ignore: avoid_print
      print('[NFS rw] emptyTrash removed=$removed');
      expect(removed, greaterThanOrEqualTo(1));
    } finally {
      await src.dispose();
    }
  });

  test('NFSv3 lab [no_write]: blocks trash/delete with friendly permission hint',
      () async {
    final src = _makeSource(
      id: 'nfs_no_write',
      exportPath: '/data_no_write',
      host: host,
      nfsPort: nfsPort,
      mountPort: mountPort,
      portmapPort: portmapPort,
      uid: 1000,
      gid: 1000,
    );
    try {
      await src.testConnection();
      final items = await src.scanMediaWithProgress();
      expect(items, isNotEmpty);

      Object? trashErr;
      try {
        await src.moveToTrash(items.first);
      } catch (e) {
        trashErr = e;
      }
      // ignore: avoid_print
      print('[NFS no_write moveToTrash] => $trashErr');
      expect(trashErr, isA<NfsException>());
      expect(trashErr.toString(), contains('权限不足'));
    } finally {
      await src.dispose();
    }
  });
}
