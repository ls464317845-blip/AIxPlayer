import 'dart:typed_data';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/sources/native/nfs_media_source.dart';
import 'package:aix_player/core/sources/native/nfs_v3_client.dart';
import 'package:aix_player/features/library/widgets/add_source_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('XDR & ONC-RPC framing', () {
    test('round-trips uint32, uint64, UTF-8 Chinese string, and opaque padding', () {
      final w = XdrWriter()
        ..writeUint32(0x12345678)
        ..writeUint64(0x0000000180000005)
        ..writeString('家庭视频_测试.mp4')
        ..writeOpaque(Uint8List.fromList([1, 2, 3]));
      final bytes = w.toBytes();
      expect(bytes.length % 4, 0);

      final r = XdrReader(bytes);
      expect(r.readUint32(), 0x12345678);
      expect(r.readUint64(), 0x0000000180000005);
      expect(r.readString(), '家庭视频_测试.mp4');
      expect(r.readOpaque(), Uint8List.fromList([1, 2, 3]));
      expect(r.remaining, 0);
    });

    test('RpcRecordDecoder handles fragmented and coalesced TCP frames', () {
      final p1 = Uint8List.fromList([10, 20, 30, 40, 50]);
      final p2 = Uint8List.fromList([60, 70]);
      final frame1 = wrapRpcRecordMark(p1, lastFragment: true);
      final frame2a = wrapRpcRecordMark(Uint8List.fromList([80]), lastFragment: false);
      final frame2b = wrapRpcRecordMark(p2, lastFragment: true);

      final combined = Uint8List.fromList([...frame1, ...frame2a, ...frame2b]);
      final decoder = RpcRecordDecoder();

      final out = <Uint8List>[];
      // Feed 2 bytes at a time to simulate arbitrary TCP fragmentation
      for (var i = 0; i < combined.length; i += 2) {
        final end = (i + 2 < combined.length) ? i + 2 : combined.length;
        out.addAll(decoder.addChunk(Uint8List.sublistView(combined, i, end)));
      }
      expect(out.length, 2);
      expect(out[0], p1);
      expect(out[1], Uint8List.fromList([80, 60, 70]));
    });
  });

  group('formatNfsErrorMessage', () {
    test('formats read-only export (ro) error clearly in Chinese', () {
      final msg = formatNfsErrorMessage(
        const NfsException('NFS3ERR_ROFS (a.mp4)', statusCode: 30, operation: 'REMOVE'),
      );
      expect(msg, contains('只读模式（ro）'));
      expect(msg, contains('读写（rw）'));
    });

    test('formats permission denied / non-privileged port error clearly', () {
      final msg = formatNfsErrorMessage(
        const NfsException('NFS3ERR_ACCES (a.mp4)', statusCode: 13, operation: 'RENAME'),
      );
      expect(msg, contains('权限不足'));
      expect(msg, contains('insecure'));
    });

    test('formats missing export path error clearly', () {
      final msg = formatNfsErrorMessage(
        const NfsException('MOUNT_ERR_NOENT (/missing)', statusCode: 2, operation: 'MNT'),
      );
      expect(msg, contains('找不到指定的 NFS 导出路径'));
    });
  });

  group('NfsExtraConfig & AddSourceDialog NFS UI', () {
    test('encodes and decodes optional NFS parameters', () {
      final raw = NfsExtraConfig.encode(
        portmapPort: 11111,
        mountPort: 12048,
        uid: 0,
        gid: 0,
      );
      final parsed = NfsExtraConfig.fromJson(raw);
      expect(parsed.portmapPort, 11111);
      expect(parsed.mountPort, 12048);
      expect(parsed.uid, 0);
      expect(parsed.gid, 0);
    });

    testWidgets('switches to NFS dropdown, defaults port to 2049, and browses exports',
        (WidgetTester tester) async {
      AddSourceResult? submitted;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  submitted = await showDialog<AddSourceResult>(
                    context: context,
                    builder: (_) => AddSourceDialog(
                      defaultType: MediaSourceType.smb,
                      lockType: true,
                      onListNfsExports: (_) async => ['/volume1/video', '/mnt/nas'],
                      onTestNfsConnection: (_) async => null,
                    ),
                  );
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(DropdownButtonFormField<MediaSourceType>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('NFS').last);
      await tester.pumpAndSettle();

      expect(find.widgetWithText(TextField, '2049'), findsOneWidget);
      expect(find.widgetWithText(TextField, '导出路径 *'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextField, '主机 / IP 地址 *'),
        '192.168.1.90',
      );
      await tester.tap(find.byKey(const Key('add_source_browse_nfs_exports')));
      await tester.pumpAndSettle();

      expect(find.text('选择 NFS 导出路径 (192.168.1.90)'), findsOneWidget);
      await tester.tap(find.text('/volume1/video').last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('保存并扫描'));
      await tester.pumpAndSettle();

      expect(submitted, isNotNull);
      expect(submitted!.config.type, MediaSourceType.nfs);
      expect(submitted!.config.port, 2049);
      expect(submitted!.config.shareName, '/volume1/video');
    });
  });
}
