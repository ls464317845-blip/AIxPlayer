import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/sources/native/smb_media_source.dart';
import 'package:aix_player/features/library/widgets/add_source_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smb_connect/src/exceptions.dart';

void main() {
  group('extractSmbErrorMessage & formatSmbErrorMessage', () {
    test('extracts message from SmbAuthException instead of Instance of', () {
      final err = SmbAuthException('Logon failure: unknown user name or bad password.');
      final extracted = extractSmbErrorMessage(err);
      expect(extracted, contains('SmbAuthException'));
      expect(extracted, contains('Logon failure'));
      expect(extracted, isNot(contains('Instance of')));

      final formatted = formatSmbErrorMessage(SmbReadableException(extracted));
      expect(formatted, contains('账号或密码校验失败'));
    });

    test('extracts message from SmbException for dialect / compatibility errors', () {
      final err = SmbException('This client is not compatible with the server.');
      final extracted = extractSmbErrorMessage(err);
      expect(extracted, contains('not compatible'));

      final formatted = formatSmbErrorMessage(SmbReadableException(extracted));
      expect(formatted, contains('协议或加密方式不兼容'));
    });

    test('formats bad network name with browse-shares guidance', () {
      final formatted = formatSmbErrorMessage(
        const SmbReadableException('SmbException: The network name cannot be found.'),
      );
      expect(formatted, contains('找不到指定的共享名'));
      expect(formatted, contains('浏览'));
    });

    test('formats connection refused without hardcoding port 445', () {
      final formatted = formatSmbErrorMessage(
        const SmbReadableException("SmbConnectException: Can't connect to 192.168.1.10:1445"),
      );
      expect(formatted, contains('无法连接到服务器 SMB 端口'));
    });
  });

  group('isIgnoredNasSystemFolderName', () {
    test('skips common NAS recycle bin and thumbnail metadata folders', () {
      expect(isIgnoredNasSystemFolderName('#recycle'), isTrue);
      expect(isIgnoredNasSystemFolderName('@eaDir'), isTrue);
      expect(isIgnoredNasSystemFolderName(r'$RECYCLE.BIN'), isTrue);
      expect(isIgnoredNasSystemFolderName('System Volume Information'), isTrue);
      expect(isIgnoredNasSystemFolderName('lost+found'), isTrue);
      expect(isIgnoredNasSystemFolderName('.Trash-1000'), isTrue);
      expect(isIgnoredNasSystemFolderName('__MACOSX'), isTrue);
    });

    test('keeps regular user media folders', () {
      expect(isIgnoredNasSystemFolderName('10T盘'), isFalse);
      expect(isIgnoredNasSystemFolderName('内置1T'), isFalse);
      expect(isIgnoredNasSystemFolderName('家庭文件'), isFalse);
      expect(isIgnoredNasSystemFolderName('Movies'), isFalse);
    });
  });

  group('SourceConfig multi-share parsing', () {
    test('parses single share, comma-separated shares, and extraConfigJson', () {
      const single = SourceConfig(
        id: 's1',
        name: 'NAS',
        type: MediaSourceType.smb,
        rootPath: '',
        shareName: '/movies/',
      );
      expect(single.smbShareNames, ['movies']);
      expect(SourceConfig.encodeSmbSharesExtraJson(['movies']), '');

      const comma = SourceConfig(
        id: 's2',
        name: 'NAS',
        type: MediaSourceType.smb,
        rootPath: '',
        shareName: '内置1T，15245121615, 内置1T',
      );
      expect(comma.smbShareNames, ['内置1T', '15245121615']);

      final extra = SourceConfig.encodeSmbSharesExtraJson(['nas_test', '10T盘']);
      final fromExtra = SourceConfig(
        id: 's3',
        name: 'NAS',
        type: MediaSourceType.smb,
        rootPath: '',
        shareName: 'nas_test, 10T盘',
        extraConfigJson: extra,
      );
      expect(fromExtra.smbShareNames, ['nas_test', '10T盘']);
    });
  });

  group('AddSourceDialog protocol dropdown & multi-share picker', () {
    testWidgets('switches network protocol via dropdown and selects multiple SMB shares',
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
                      onListSmbShares: (_, _) async => [
                        'nas_test',
                        '10T盘',
                        'Users',
                      ],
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

      // Verify protocol dropdown switches cleanly to WebDAV and back to SMB.
      await tester.tap(find.byType(DropdownButtonFormField<MediaSourceType>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('WebDAV（含网盘挂载）').last);
      await tester.pumpAndSettle();
      expect(find.widgetWithText(TextField, 'WebDAV 地址'), findsOneWidget);

      await tester.tap(find.byType(DropdownButtonFormField<MediaSourceType>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('SMB').last);
      await tester.pumpAndSettle();

      // Enter host and tap "保存并扫描" without share name -> auto-opens picker.
      await tester.enterText(
        find.widgetWithText(TextField, '主机 / IP 地址 *'),
        '192.168.0.4',
      );
      await tester.tap(find.text('保存并扫描'));
      await tester.pumpAndSettle();

      expect(find.text('选择共享文件夹 (192.168.0.4)'), findsOneWidget);
      await tester.tap(find.text('nas_test'));
      await tester.tap(find.text('10T盘'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定 (2)'));
      await tester.pumpAndSettle();

      expect(submitted, isNotNull);
      expect(submitted!.config.smbShareNames, ['nas_test', '10T盘']);
      expect(submitted!.config.shareName, 'nas_test, 10T盘');
      expect(submitted!.config.rootPath, isEmpty);
    });
  });
}
