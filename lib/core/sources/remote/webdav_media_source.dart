import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

import '../../models/media_item.dart';
import '../../models/source_config.dart';
import '../media_source.dart';

/// WebDAV media source supporting `PROPFIND` directory discovery and
/// Basic-authenticated HTTP Range streaming.
class WebDavMediaSource with SequentialBatchTrash implements MediaSource {
  WebDavMediaSource(
    this.config, {
    this.password = '',
    http.Client? httpClient,
    this.maxDepth = 16,
    this.maxItems = 20000,
  }) : _http = httpClient ?? http.Client();

  @override
  final SourceConfig config;
  final String password;
  final http.Client _http;
  final int maxDepth;
  final int maxItems;

  /// Non-fatal subdirectory scan errors encountered during the most recent
  /// [scanMedia] call (e.g. HTTP 403/404 or timeout on a nested folder).
  final List<String> lastScanErrors = <String>[];

  @override
  String get id => config.id;

  @override
  String get displayName => config.name;

  @override
  MediaSourceType get type => MediaSourceType.webdav;

  @override
  bool get isReadOnly => false;

  @override
  bool get supportsPagination => false;

  Map<String, String> get _authHeaders {
    final headers = <String, String>{};
    if (config.username.isNotEmpty || password.isNotEmpty) {
      final token = base64Encode(utf8.encode('${config.username}:$password'));
      headers['Authorization'] = 'Basic $token';
    }
    return headers;
  }

  Uri _buildRootUri() {
    final rawRoot = config.rootPath.trim();
    if (rawRoot.startsWith('http://') || rawRoot.startsWith('https://')) {
      return Uri.parse(rawRoot.endsWith('/') ? rawRoot : '$rawRoot/');
    }
    final scheme = config.port == 443 ? 'https' : 'http';
    final path = rawRoot.isEmpty
        ? '/'
        : (rawRoot.startsWith('/') ? rawRoot : '/$rawRoot');
    final normalizedPath = path.endsWith('/') ? path : '$path/';
    return Uri(
      scheme: scheme,
      host: config.host,
      port: config.port > 0 ? config.port : (scheme == 'https' ? 443 : 80),
      path: normalizedPath,
    );
  }

  /// Verifies WebDAV endpoint reachability and credentials.
  Future<void> testConnection() async {
    final root = _buildRootUri();
    final req = http.Request('PROPFIND', root)
      ..headers.addAll({
        ..._authHeaders,
        'Depth': '0',
        'Content-Type': 'application/xml; charset=utf-8',
      })
      ..body = _propfindBody;
    final streamed = await _http.send(req).timeout(const Duration(seconds: 8));
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode >= 400) {
      throw StateError('WebDAV 连接失败 (HTTP ${resp.statusCode})');
    }
  }

  @override
  Future<List<MediaItem>> scanMedia() async {
    lastScanErrors.clear();
    final root = _buildRootUri();
    final results = <MediaItem>[];
    final visited = <String>{};
    await _walkDirectory(
      dirUri: root,
      rootUri: root,
      depth: 0,
      visited: visited,
      out: results,
    );
    return results;
  }

  Future<void> _walkDirectory({
    required Uri dirUri,
    required Uri rootUri,
    required int depth,
    required Set<String> visited,
    required List<MediaItem> out,
  }) async {
    if (depth > maxDepth || out.length >= maxItems) return;
    final key = _normalizedDirKey(dirUri);
    if (!visited.add(key)) return;

    late final http.Response resp;
    try {
      final req = http.Request('PROPFIND', dirUri)
        ..headers.addAll({
          ..._authHeaders,
          'Depth': '1',
          'Content-Type': 'application/xml; charset=utf-8',
        })
        ..body = _propfindBody;
      final streamed = await _http.send(req).timeout(const Duration(seconds: 15));
      resp = await http.Response.fromStream(streamed);
      if (resp.statusCode >= 400) {
        throw StateError('WebDAV PROPFIND 失败 (HTTP ${resp.statusCode})');
      }
    } catch (e) {
      if (depth == 0) rethrow;
      final msg = 'WebDAV 跳过子目录 ${dirUri.path}: $e';
      lastScanErrors.add(msg);
      debugPrint(msg);
      return;
    }

    final List<WebDavEntry> entries;
    try {
      final body = utf8.decode(resp.bodyBytes, allowMalformed: true);
      entries = parseWebDavPropfindXml(body, baseUri: dirUri);
    } catch (e) {
      if (depth == 0) rethrow;
      final msg = 'WebDAV 解析子目录 XML 失败 ${dirUri.path}: $e';
      lastScanErrors.add(msg);
      debugPrint(msg);
      return;
    }

    for (final entry in entries) {
      if (out.length >= maxItems) break;
      final entryPath = entry.uri.path;
      if (_normalizeDirPath(entryPath) == _normalizeDirPath(dirUri.path)) {
        continue;
      }
      if (entryPath.contains('/$kSwipeTrashFolderName')) continue;

      if (entry.isDirectory) {
        final subUri = entry.uri.path.endsWith('/')
            ? entry.uri
            : entry.uri.replace(
                pathSegments: [
                  ...entry.uri.pathSegments.where((s) => s.isNotEmpty),
                  '',
                ],
              );
        try {
          await _walkDirectory(
            dirUri: subUri,
            rootUri: rootUri,
            depth: depth + 1,
            visited: visited,
            out: out,
          );
        } catch (e) {
          final msg = 'WebDAV 跳过子目录 ${subUri.path}: $e';
          lastScanErrors.add(msg);
          debugPrint(msg);
        }
        continue;
      }

      final ext = p.extension(entry.uri.path).toLowerCase();
      if (!kSupportedVideoExtensions.contains(ext)) continue;

      final rel = _relativePathFrom(rootUri.path, entry.uri.path);
      final title =
          _safeDecodeComponent(p.basenameWithoutExtension(entry.uri.path));
      out.add(
        MediaItem(
          id: computeMediaId(config.id, rel),
          sourceId: config.id,
          sourceType: MediaSourceType.webdav,
          relativePath: rel,
          title: title.isEmpty ? rel : title,
          uri: entry.uri.toString(),
          sizeBytes: entry.sizeBytes,
          headersJson: jsonEncode(_authHeaders),
          updatedAt: DateTime.now(),
        ),
      );
    }
  }

  @override
  Future<List<MediaItem>> fetchPage({int page = 1, String? query}) async =>
      page == 1 ? scanMedia() : const [];

  @override
  Future<Uri> resolvePlayableUri(MediaItem item) async => Uri.parse(item.uri);

  @override
  Future<({Uri uri, Map<String, String> headers})> resolvePlayableStream(
    MediaItem item,
  ) async {
    return (uri: Uri.parse(item.uri), headers: _authHeaders);
  }

  @override
  Future<String> moveToTrash(MediaItem item) async {
    final root = _buildRootUri();
    final src = Uri.parse(item.uri);
    final rel = item.relativePath.replaceAll('\\', '/');
    final trashUri = root.resolve('$kSwipeTrashFolderName/$rel');
    await _ensureParentCollections(trashUri, root);
    final req = http.Request('MOVE', src)
      ..headers.addAll({
        ..._authHeaders,
        'Destination': trashUri.toString(),
        'Overwrite': 'T',
      });
    final streamed = await _http.send(req).timeout(const Duration(seconds: 15));
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode >= 400) {
      throw StateError('WebDAV 移入回收站失败 (HTTP ${resp.statusCode})');
    }
    return trashUri.toString();
  }

  @override
  Future<String> restoreFromTrash(MediaItem item) async {
    final root = _buildRootUri();
    final src = Uri.parse(item.uri);
    final rel = item.relativePath.replaceAll('\\', '/');
    final destUri = root.resolve(rel);
    await _ensureParentCollections(destUri, root);
    final req = http.Request('MOVE', src)
      ..headers.addAll({
        ..._authHeaders,
        'Destination': destUri.toString(),
        'Overwrite': 'T',
      });
    final streamed = await _http.send(req).timeout(const Duration(seconds: 15));
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode >= 400) {
      throw StateError('WebDAV 恢复失败 (HTTP ${resp.statusCode})');
    }
    return destUri.toString();
  }

  @override
  Future<int> emptyTrash() async {
    final trashRoot = _buildRootUri().resolve('$kSwipeTrashFolderName/');
    final req = http.Request('DELETE', trashRoot)..headers.addAll(_authHeaders);
    final streamed = await _http.send(req).timeout(const Duration(seconds: 15));
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode == 404) return 0;
    if (resp.statusCode >= 400) {
      throw StateError('WebDAV 清空回收站失败 (HTTP ${resp.statusCode})');
    }
    return 1;
  }

  @override
  Future<bool> deletePermanently(MediaItem item) async {
    final req = http.Request('DELETE', Uri.parse(item.uri))
      ..headers.addAll(_authHeaders);
    final streamed = await _http.send(req).timeout(const Duration(seconds: 15));
    final resp = await http.Response.fromStream(streamed);
    return resp.statusCode >= 200 && resp.statusCode < 300;
  }

  Future<void> _ensureParentCollections(Uri target, Uri root) async {
    final rootSegs = root.pathSegments.where((s) => s.isNotEmpty).toList();
    final targetSegs = target.pathSegments.where((s) => s.isNotEmpty).toList();
    if (targetSegs.length <= rootSegs.length + 1) return;
    for (var i = rootSegs.length + 1; i < targetSegs.length; i++) {
      final colPath = '/${targetSegs.sublist(0, i).join('/')}/';
      final colUri = root.replace(path: colPath);
      final req = http.Request('MKCOL', colUri)..headers.addAll(_authHeaders);
      await _http.send(req).timeout(const Duration(seconds: 8));
    }
  }

  @override
  Future<void> dispose() async {
    _http.close();
  }

  static String _normalizeDirPath(String path) =>
      path.endsWith('/') ? path : '$path/';

  static String _normalizedDirKey(Uri uri) {
    final normPath = _normalizeDirPath(uri.path);
    return '${uri.scheme.toLowerCase()}://${uri.host.toLowerCase()}${uri.hasPort ? ':${uri.port}' : ''}$normPath';
  }

  static String _relativePathFrom(String rootPath, String fullPath) {
    final normRoot = _normalizeDirPath(_safeDecodeComponent(rootPath));
    final decodedFull = _safeDecodeComponent(fullPath);
    if (decodedFull.startsWith(normRoot)) {
      return decodedFull.substring(normRoot.length);
    }
    return decodedFull.startsWith('/') ? decodedFull.substring(1) : decodedFull;
  }

  static String _safeDecodeComponent(String raw) {
    try {
      return Uri.decodeComponent(raw);
    } catch (_) {
      return raw;
    }
  }
}

/// Parsed WebDAV `PROPFIND` entry.
class WebDavEntry {
  const WebDavEntry({
    required this.uri,
    required this.isDirectory,
    required this.sizeBytes,
  });

  final Uri uri;
  final bool isDirectory;
  final int sizeBytes;
}

const String _propfindBody = '''<?xml version="1.0" encoding="utf-8" ?>
<D:propfind xmlns:D="DAV:">
  <D:prop>
    <D:resourcetype/>
    <D:getcontentlength/>
  </D:prop>
</D:propfind>''';

/// Decodes standard XML named entities (`&amp;`, `&lt;`, `&gt;`, `&quot;`,
/// `&apos;`) and numeric character references (`&#39;`, `&#x26;`, etc.) in a
/// single pass so double-escaped strings are never over-decoded.
String decodeXmlEntities(String input) {
  if (!input.contains('&')) return input;
  final entityRegex = RegExp(
    r'&(amp|lt|gt|quot|apos|#\d+|#x[0-9a-fA-F]+);',
  );
  return input.replaceAllMapped(entityRegex, (m) {
    final token = m.group(1)!;
    switch (token) {
      case 'amp':
        return '&';
      case 'lt':
        return '<';
      case 'gt':
        return '>';
      case 'quot':
        return '"';
      case 'apos':
        return "'";
      default:
        final code = token.startsWith('#x') || token.startsWith('#X')
            ? int.tryParse(token.substring(2), radix: 16)
            : int.tryParse(token.substring(1));
        if (code != null && code > 0 && code <= 0x10FFFF) {
          return String.fromCharCode(code);
        }
        return m.group(0)!;
    }
  });
}

/// Parses standard WebDAV `<D:multistatus>` XML responses without external XML deps.
List<WebDavEntry> parseWebDavPropfindXml(
  String xml, {
  required Uri baseUri,
}) {
  final responseRegex = RegExp(
    r'<(?:\w+:)?response\b[^>]*>([\s\S]*?)<\/(?:\w+:)?response>',
    caseSensitive: false,
  );
  final hrefRegex = RegExp(
    r'<(?:\w+:)?href\b[^>]*>([\s\S]*?)<\/(?:\w+:)?href>',
    caseSensitive: false,
  );
  final collectionRegex = RegExp(
    r'<(?:\w+:)?collection\b',
    caseSensitive: false,
  );
  final sizeRegex = RegExp(
    r'<(?:\w+:)?getcontentlength\b[^>]*>(\d+)<\/(?:\w+:)?getcontentlength>',
    caseSensitive: false,
  );

  final entries = <WebDavEntry>[];
  for (final match in responseRegex.allMatches(xml)) {
    final block = match.group(1) ?? '';
    final hrefMatch = hrefRegex.firstMatch(block);
    final rawHref = hrefMatch?.group(1)?.trim();
    if (rawHref == null || rawHref.isEmpty) continue;
    final decodedHref = decodeXmlEntities(rawHref);
    final resolved = baseUri.resolve(decodedHref);
    final isDir = collectionRegex.hasMatch(block) || decodedHref.endsWith('/');
    final sizeMatch = sizeRegex.firstMatch(block);
    final sizeBytes = int.tryParse(sizeMatch?.group(1) ?? '') ?? 0;
    entries.add(
      WebDavEntry(uri: resolved, isDirectory: isDir, sizeBytes: sizeBytes),
    );
  }
  return entries;
}
