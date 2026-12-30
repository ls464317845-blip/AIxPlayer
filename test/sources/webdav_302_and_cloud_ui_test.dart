import 'dart:io';
import 'dart:typed_data';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/sources/native/http_range_byte_source.dart';
import 'package:aix_player/features/library/widgets/add_source_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HttpRangeByteSource cross-origin 302 redirect', () {
    test('strips Authorization header when redirected to another origin', () async {
      await HttpOverrides.runWithHttpOverrides(() async {
        final cdnPayload = Uint8List.fromList(List<int>.generate(256, (i) => i));
        String? cdnAuthHeader;
        String? cdnUserAgent;
        String? originAuthHeader;

        final cdnServer = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        final originServer = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        try {
          cdnServer.listen((req) async {
            cdnAuthHeader = req.headers.value(HttpHeaders.authorizationHeader);
            cdnUserAgent = req.headers.value(HttpHeaders.userAgentHeader);
            final range = req.headers.value(HttpHeaders.rangeHeader);
            if (range == 'bytes=0-0') {
              req.response
                ..statusCode = HttpStatus.partialContent
                ..headers.contentType = ContentType('video', 'mp4')
                ..headers.set(
                  HttpHeaders.contentRangeHeader,
                  'bytes 0-0/${cdnPayload.length}',
                )
                ..add(cdnPayload.sublist(0, 1));
            } else {
              req.response
                ..statusCode = HttpStatus.partialContent
                ..headers.contentType = ContentType('video', 'mp4')
                ..headers.set(
                  HttpHeaders.contentRangeHeader,
                  'bytes 0-15/${cdnPayload.length}',
                )
                ..add(cdnPayload.sublist(0, 16));
            }
            await req.response.close();
          });

          originServer.listen((req) async {
            originAuthHeader = req.headers.value(HttpHeaders.authorizationHeader);
            req.response
              ..statusCode = HttpStatus.found
              ..headers.set(
                HttpHeaders.locationHeader,
                'http://127.0.0.1:${cdnServer.port}/cdn/movie.mp4',
              );
            await req.response.close();
          });

          final source = HttpRangeByteSource(
            uri: Uri.parse('http://127.0.0.1:${originServer.port}/dav/movie.mp4'),
            headers: const {
              'Authorization': 'Basic dXNlcjpwYXNz',
              'User-Agent': 'AIxPlayer-Test/1.0',
            },
          );

          final probe = await source.probe();
          expect(probe.supportsRange, isTrue);
          expect(probe.length, cdnPayload.length);
          expect(originAuthHeader, 'Basic dXNlcjpwYXNz');
          expect(cdnAuthHeader, isNull);
          expect(cdnUserAgent, 'AIxPlayer-Test/1.0');

          final chunks = await source.openRange(0, 16).toList();
          final merged = chunks.expand((e) => e).toList();
          expect(merged, cdnPayload.sublist(0, 16));
        } finally {
          await cdnServer.close(force: true);
          await originServer.close(force: true);
        }
      }, _RealLoopbackHttpOverrides());
    });
  });

  group('formatWebDavErrorMessage', () {
    test('translates common WebDAV HTTP errors into Chinese hints', () {
      expect(
        formatWebDavErrorMessage('WebDAV 连接失败 (HTTP 401)'),
        contains('账号或密码校验失败'),
      );
      expect(
        formatWebDavErrorMessage('WebDAV 连接失败 (HTTP 403)'),
        contains('访问被拒绝'),
      );
      expect(
        formatWebDavErrorMessage('WebDAV 连接失败 (HTTP 404)'),
        contains('/dav'),
      );
      expect(
        formatWebDavErrorMessage('WebDAV 连接失败 (HTTP 429)'),
        contains('限流'),
      );
    });
  });

  group('AddSourceDialog WebDAV cloud drive guidance UI', () {
    testWidgets('shows cloud drive presets, mount guide dialog, and tests connection',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AddSourceDialog(
              defaultType: MediaSourceType.smb,
              lockType: true,
              onTestWebDavConnection: (_, _) async => null,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(DropdownButtonFormField<MediaSourceType>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('WebDAV（含网盘挂载）').last);
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('add_source_cloud_drive_hint')), findsOneWidget);

      // Scroll to and tap OpenList preset chip
      final openListChip = find.text('OpenList (:5244/dav)');
      await tester.ensureVisible(openListChip);
      await tester.pumpAndSettle();
      await tester.tap(openListChip);
      await tester.pumpAndSettle();
      expect(find.text('http://192.168.1.100:5244/dav'), findsOneWidget);

      // Open mount guide dialog
      final guideBtn = find.byKey(const Key('add_source_cloud_mount_guide'));
      await tester.ensureVisible(guideBtn);
      await tester.pumpAndSettle();
      await tester.tap(guideBtn);
      await tester.pumpAndSettle();
      expect(find.text('115 / 夸克 / 阿里云盘挂载步骤'), findsOneWidget);
      await tester.tap(find.text('知道了'));
      await tester.pumpAndSettle();

      // Run connection test
      await tester.tap(find.byKey(const Key('add_source_test_webdav_connection')));
      await tester.pumpAndSettle();
      expect(find.text('连接成功，WebDAV 目录可访问'), findsOneWidget);
    });
  });
}

class _RealLoopbackHttpOverrides extends HttpOverrides {}
