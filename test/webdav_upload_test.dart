import 'dart:io';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/sources/remote/webdav_media_source.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late HttpServer server;
  late Directory tempDir;
  late File sampleVideo;
  final Map<String, List<int>> storedFiles = {};
  final Set<String> createdDirs = {'/dav/'};
  var allowMove = true;

  setUp(() async {
    storedFiles.clear();
    createdDirs
      ..clear()
      ..add('/dav/');
    allowMove = true;

    tempDir = await Directory.systemTemp.createTemp('aix_webdav_upload_test_');
    sampleVideo = File('${tempDir.path}/demo.mp4');
    await sampleVideo.writeAsBytes(List<int>.generate(16 * 1024, (i) => i % 251));

    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((HttpRequest req) async {
      final path = req.uri.path;
      switch (req.method) {
        case 'PROPFIND':
          final dirPath = path.endsWith('/') ? path : '$path/';
          final childrenXml = StringBuffer();
          childrenXml.write(
            '<D:response><D:href>$dirPath</D:href>'
            '<D:propstat><D:prop><D:resourcetype><D:collection/></D:resourcetype></D:prop></D:propstat></D:response>',
          );
          for (final d in createdDirs) {
            if (d != dirPath && d.startsWith(dirPath)) {
              final rest = d.substring(dirPath.length);
              if (rest.endsWith('/') &&
                  rest.indexOf('/') == rest.length - 1) {
                childrenXml.write(
                  '<D:response><D:href>$d</D:href>'
                  '<D:propstat><D:prop><D:resourcetype><D:collection/></D:resourcetype></D:prop></D:propstat></D:response>',
                );
              }
            }
          }
          req.response
            ..statusCode = 207
            ..headers.contentType = ContentType('application', 'xml', charset: 'utf-8')
            ..write('<?xml version="1.0" encoding="utf-8"?><D:multistatus xmlns:D="DAV:">$childrenXml</D:multistatus>');
          await req.response.close();
          break;
        case 'MKCOL':
          final col = path.endsWith('/') ? path : '$path/';
          if (createdDirs.contains(col)) {
            req.response.statusCode = 405;
          } else {
            createdDirs.add(col);
            req.response.statusCode = 201;
          }
          await req.response.close();
          break;
        case 'HEAD':
          req.response.statusCode = storedFiles.containsKey(path) ? 200 : 404;
          await req.response.close();
          break;
        case 'PUT':
          final bytes = <int>[];
          await for (final chunk in req) {
            bytes.addAll(chunk);
          }
          storedFiles[path] = bytes;
          req.response.statusCode = 201;
          await req.response.close();
          break;
        case 'MOVE':
          if (!allowMove) {
            req.response.statusCode = 405;
            await req.response.close();
            break;
          }
          final destHeader = req.headers.value('destination');
          if (destHeader == null || !storedFiles.containsKey(path)) {
            req.response.statusCode = 404;
            await req.response.close();
            break;
          }
          final destPath = Uri.parse(destHeader).path;
          storedFiles[destPath] = storedFiles.remove(path)!;
          req.response.statusCode = 201;
          await req.response.close();
          break;
        case 'DELETE':
          storedFiles.remove(path);
          req.response.statusCode = 204;
          await req.response.close();
          break;
        default:
          req.response.statusCode = 405;
          await req.response.close();
      }
    });
  });

  tearDown(() async {
    await server.close(force: true);
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  WebDavMediaSource buildSource() {
    return WebDavMediaSource(
      SourceConfig(
        id: 'webdav_test',
        name: 'TestDAV',
        type: MediaSourceType.webdav,
        rootPath: 'http://127.0.0.1:${server.port}/dav/',
      ),
    );
  }

  test('ensureDirectory, listSubdirectories, and atomic PUT+MOVE upload work', () async {
    final source = buildSource();
    addTearDown(source.dispose);

    await source.ensureDirectory('PhoneBackup/2026');
    final rootDirs = await source.listSubdirectories('');
    expect(rootDirs, ['PhoneBackup']);

    final progressEvents = <int>[];
    final result = await source.uploadFile(
      localFilePath: sampleVideo.path,
      targetRelativeDir: 'PhoneBackup/2026',
      fileName: 'demo.mp4',
      onProgress: (sent, _) => progressEvents.add(sent),
    );

    expect(result.wasSkipped, isFalse);
    expect(result.relativePath, 'PhoneBackup/2026/demo.mp4');
    expect(result.sizeBytes, 16 * 1024);
    expect(progressEvents.last, 16 * 1024);
    expect(
      storedFiles['/dav/PhoneBackup/2026/demo.mp4']?.length,
      16 * 1024,
    );
    // Temp file must not remain.
    expect(
      storedFiles.keys.any((k) => k.contains('.aix_uploading')),
      isFalse,
    );
  });

  test('falls back to direct PUT when server returns 405 for MOVE', () async {
    allowMove = false;
    final source = buildSource();
    addTearDown(source.dispose);

    final result = await source.uploadFile(
      localFilePath: sampleVideo.path,
      targetRelativeDir: '',
      fileName: 'demo.mp4',
    );
    expect(result.wasSkipped, isFalse);
    expect(storedFiles['/dav/demo.mp4']?.length, 16 * 1024);
    expect(
      storedFiles.keys.any((k) => k.contains('.aix_uploading')),
      isFalse,
    );
  });
}
