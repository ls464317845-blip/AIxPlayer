import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../models/media_item.dart';
import '../../models/source_config.dart';
import '../media_source.dart';
import 'script_runtime_adapter.dart';
import 'script_sandbox.dart';

/// Parsed configuration stored in [SourceConfig.extraConfigJson] for
/// [ScriptMediaSource].
class ScriptSourceConfig {
  const ScriptSourceConfig({
    this.scriptCode = '',
    this.previousScriptCode = '',
    this.category = '',
    this.headers = const {},
  });

  final String scriptCode;
  final String previousScriptCode;
  final String category;
  final Map<String, String> headers;

  factory ScriptSourceConfig.fromJsonString(String raw) {
    if (raw.trim().isEmpty) return const ScriptSourceConfig();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return const ScriptSourceConfig();
      final headers = <String, String>{};
      if (decoded['headers'] is Map) {
        (decoded['headers'] as Map).forEach((k, v) {
          final key = k.toString().trim();
          final val = v?.toString().trim() ?? '';
          if (key.isNotEmpty && val.isNotEmpty) headers[key] = val;
        });
      }
      return ScriptSourceConfig(
        scriptCode: decoded['scriptCode']?.toString() ?? '',
        previousScriptCode: decoded['previousScriptCode']?.toString() ?? '',
        category: decoded['category']?.toString() ?? '',
        headers: headers,
      );
    } catch (_) {
      return const ScriptSourceConfig();
    }
  }

  String toJsonString() => jsonEncode({
        'scriptCode': scriptCode,
        'previousScriptCode': previousScriptCode,
        'category': category,
        'headers': headers,
      });
}

/// Read-only media source powered by a user-supplied JS extension script
/// executed inside [ScriptSandbox].
class ScriptMediaSource with SequentialBatchTrash implements MediaSource {
  ScriptMediaSource(
    this.config, {
    ScriptSandbox? sandbox,
    JsRuntimeAdapter? runtime,
    http.Client? httpClient,
    ScriptSandboxPolicy policy = const ScriptSandboxPolicy(),
  }) : _sandbox = sandbox ??
            ScriptSandbox(
              runtime: runtime,
              httpClient: httpClient,
              policy: policy,
            );

  @override
  final SourceConfig config;
  final ScriptSandbox _sandbox;

  late final ScriptSourceConfig _scriptConfig =
      ScriptSourceConfig.fromJsonString(config.extraConfigJson);

  @override
  String get id => config.id;

  @override
  String get displayName => config.name;

  @override
  MediaSourceType get type => MediaSourceType.script;

  @override
  bool get isReadOnly => true;

  @override
  bool get supportsPagination => true;

  @override
  Future<List<MediaItem>> scanMedia() => fetchPage(page: 1);

  @override
  Future<List<MediaItem>> fetchPage({int page = 1, String? query}) async {
    final code = _scriptConfig.scriptCode.trim();
    if (code.isEmpty) {
      throw StateError('扩展脚本内容为空，请先导入或通过 AI 生成脚本');
    }

    final hasQuery = query != null && query.trim().isNotEmpty;
    final entryCall = hasQuery
        ? 'typeof search === "function" ? search(${jsonEncode(query.trim())}, $page) : fetchFeed($page, ${jsonEncode(_scriptConfig.category)})'
        : 'fetchFeed($page, ${jsonEncode(_scriptConfig.category)})';

    final result = await _sandbox.runEntry(
      scriptCode: code,
      entryCall: entryCall,
    );
    return _parseScriptItems(result);
  }

  List<MediaItem> _parseScriptItems(dynamic raw) {
    if (raw is! List) return const [];
    final items = <MediaItem>[];
    for (final entry in raw) {
      if (entry is! Map) continue;
      final title = (entry['title'] ?? '').toString().trim();
      final playUrl =
          (entry['playUrl'] ?? entry['url'] ?? '').toString().trim();
      final itemIdRaw = (entry['id'] ?? playUrl).toString().trim();
      if (itemIdRaw.isEmpty) continue;
      final posterUrl = (entry['posterUrl'] ?? entry['poster'] ?? '')
          .toString()
          .trim();

      final headers = <String, String>{..._scriptConfig.headers};
      if (entry['headers'] is Map) {
        (entry['headers'] as Map).forEach((k, v) {
          final key = k.toString().trim();
          final val = v?.toString().trim() ?? '';
          if (key.isNotEmpty && val.isNotEmpty) headers[key] = val;
        });
      }

      final tags = <String>[
        if (entry['tags'] is List)
          ...(entry['tags'] as List)
              .map((e) => e.toString().trim())
              .where((e) => e.isNotEmpty),
      ];

      items.add(
        MediaItem(
          id: computeMediaId(config.id, itemIdRaw),
          sourceId: config.id,
          sourceType: MediaSourceType.script,
          relativePath: itemIdRaw,
          title: title.isEmpty ? itemIdRaw : title,
          uri: playUrl.isNotEmpty ? playUrl : itemIdRaw,
          posterUrl: posterUrl.isNotEmpty ? posterUrl : null,
          tags: tags,
          headersJson: jsonEncode(headers),
          updatedAt: DateTime.now(),
        ),
      );
    }
    return items;
  }

  @override
  Future<Uri> resolvePlayableUri(MediaItem item) async {
    final resolved = await resolvePlayableStream(item);
    return resolved.uri;
  }

  @override
  Future<({Uri uri, Map<String, String> headers})> resolvePlayableStream(
    MediaItem item,
  ) async {
    final code = _scriptConfig.scriptCode.trim();
    final mergedHeaders = <String, String>{
      ..._scriptConfig.headers,
      ...item.httpHeaders,
    };
    if (code.isEmpty) {
      return (uri: Uri.parse(item.uri), headers: mergedHeaders);
    }

    final payload = jsonEncode({
      'id': item.relativePath,
      'title': item.title,
      'url': item.uri,
      'playUrl': item.uri,
    });
    final res = await _sandbox.runEntry(
      scriptCode: code,
      entryCall:
          'typeof resolvePlayUrl === "function" ? resolvePlayUrl($payload) : null',
    );
    if (res is String && res.trim().isNotEmpty) {
      return (uri: Uri.parse(res.trim()), headers: mergedHeaders);
    }
    if (res is Map) {
      final url = (res['playUrl'] ?? res['url'] ?? item.uri).toString().trim();
      if (res['headers'] is Map) {
        (res['headers'] as Map).forEach((k, v) {
          final key = k.toString().trim();
          final val = v?.toString().trim() ?? '';
          if (key.isNotEmpty && val.isNotEmpty) mergedHeaders[key] = val;
        });
      }
      return (uri: Uri.parse(url), headers: mergedHeaders);
    }
    return (uri: Uri.parse(item.uri), headers: mergedHeaders);
  }

  @override
  Future<String> moveToTrash(MediaItem item) async {
    throw UnsupportedError('扩展脚本源为只读数据源，不支持移入回收站');
  }

  @override
  Future<String> restoreFromTrash(MediaItem item) async {
    throw UnsupportedError('扩展脚本源为只读数据源，不支持恢复操作');
  }

  @override
  Future<int> emptyTrash() async => 0;

  @override
  Future<bool> deletePermanently(MediaItem item) async => false;

  @override
  Future<void> dispose() async {
    await _sandbox.dispose();
  }
}
