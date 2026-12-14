import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../models/media_item.dart';
import '../../models/source_config.dart';
import '../media_source.dart';

/// Supported remote subscription feed formats.
enum RemoteFeedFormat {
  auto,
  m3u,
  json,
}

/// Configuration extracted from [SourceConfig.extraConfigJson] for [RemoteFeedSource].
class RemoteFeedConfig {
  const RemoteFeedConfig({
    this.format = RemoteFeedFormat.auto,
    this.headers = const {},
    this.maxPages = 3,
  });

  final RemoteFeedFormat format;
  final Map<String, String> headers;
  final int maxPages;

  factory RemoteFeedConfig.fromJsonString(String raw) {
    if (raw.trim().isEmpty) return const RemoteFeedConfig();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return const RemoteFeedConfig();
      final fmtStr = decoded['format']?.toString().toLowerCase() ?? 'auto';
      final format = RemoteFeedFormat.values.firstWhere(
        (e) => e.name == fmtStr,
        orElse: () => RemoteFeedFormat.auto,
      );
      final headers = <String, String>{};
      final rawHeaders = decoded['headers'];
      if (rawHeaders is Map) {
        for (final entry in rawHeaders.entries) {
          final k = entry.key.toString().trim();
          final v = entry.value?.toString().trim() ?? '';
          if (k.isNotEmpty && v.isNotEmpty) {
            headers[k] = v;
          }
        }
      }
      final maxPages = (decoded['maxPages'] as num?)?.toInt() ?? 3;
      return RemoteFeedConfig(
        format: format,
        headers: headers,
        maxPages: maxPages.clamp(1, 20),
      );
    } catch (_) {
      return const RemoteFeedConfig();
    }
  }
}

/// Read-only remote subscription source supporting M3U/M3U8 playlists and
/// standard JSON / MacCMS v10 feeds.
class RemoteFeedSource with SequentialBatchTrash implements MediaSource {
  RemoteFeedSource(
    this.config, {
    http.Client? httpClient,
    this.defaultHeaders = const {},
  }) : _http = httpClient ?? http.Client();

  @override
  final SourceConfig config;
  final http.Client _http;
  final Map<String, String> defaultHeaders;

  late final RemoteFeedConfig _feedConfig =
      RemoteFeedConfig.fromJsonString(config.extraConfigJson);

  @override
  String get id => config.id;

  @override
  String get displayName => config.name;

  @override
  MediaSourceType get type => MediaSourceType.remoteFeed;

  @override
  bool get isReadOnly => true;

  @override
  bool get supportsPagination => true;

  Map<String, String> get _mergedHeaders => {
        ...defaultHeaders,
        ..._feedConfig.headers,
      };

  @override
  Future<List<MediaItem>> scanMedia() => fetchPage(page: 1);

  @override
  Future<List<MediaItem>> fetchPage({int page = 1, String? query}) async {
    final uri = _buildPageUri(page: page, query: query);
    final resp = await _http
        .get(uri, headers: _mergedHeaders)
        .timeout(const Duration(seconds: 15));
    if (resp.statusCode >= 400) {
      throw StateError('订阅源拉取失败 (HTTP ${resp.statusCode})');
    }
    final body = utf8.decode(resp.bodyBytes);
    return parseFeedBody(
      body: body,
      sourceId: config.id,
      format: _feedConfig.format,
      baseHeaders: _mergedHeaders,
    );
  }

  Uri _buildPageUri({required int page, String? query}) {
    final base = Uri.parse(config.rootPath.trim());
    final params = Map<String, String>.from(base.queryParameters);
    if (page > 1 && !params.containsKey('pg') && !params.containsKey('page')) {
      params['pg'] = '$page';
    }
    if (query != null && query.trim().isNotEmpty && !params.containsKey('wd')) {
      params['wd'] = query.trim();
    }
    return base.replace(queryParameters: params.isEmpty ? null : params);
  }

  @override
  Future<Uri> resolvePlayableUri(MediaItem item) async => Uri.parse(item.uri);

  @override
  Future<({Uri uri, Map<String, String> headers})> resolvePlayableStream(
    MediaItem item,
  ) async {
    final headers = <String, String>{
      ..._mergedHeaders,
      ...item.httpHeaders,
    };
    return (uri: Uri.parse(item.uri), headers: headers);
  }

  @override
  Future<String> moveToTrash(MediaItem item) async {
    throw UnsupportedError('网络订阅源为只读数据源，不支持移入回收站');
  }

  @override
  Future<String> restoreFromTrash(MediaItem item) async {
    throw UnsupportedError('网络订阅源为只读数据源，不支持恢复操作');
  }

  @override
  Future<int> emptyTrash() async => 0;

  @override
  Future<bool> deletePermanently(MediaItem item) async => false;

  @override
  Future<void> dispose() async {
    _http.close();
  }

  /// Parses M3U/M3U8 or JSON / MacCMS v10 feed payloads into [MediaItem] list.
  static List<MediaItem> parseFeedBody({
    required String body,
    required String sourceId,
    RemoteFeedFormat format = RemoteFeedFormat.auto,
    Map<String, String> baseHeaders = const {},
  }) {
    final trimmed = body.trim();
    if (trimmed.isEmpty) return const [];

    final resolvedFormat = format != RemoteFeedFormat.auto
        ? format
        : ((trimmed.startsWith('{') || trimmed.startsWith('['))
            ? RemoteFeedFormat.json
            : RemoteFeedFormat.m3u);

    if (resolvedFormat == RemoteFeedFormat.json) {
      return _parseJsonFeed(
        trimmed,
        sourceId: sourceId,
        baseHeaders: baseHeaders,
      );
    }
    return _parseM3uFeed(
      trimmed,
      sourceId: sourceId,
      baseHeaders: baseHeaders,
    );
  }

  static List<MediaItem> _parseM3uFeed(
    String raw, {
    required String sourceId,
    required Map<String, String> baseHeaders,
  }) {
    final lines = const LineSplitter().convert(raw);
    final items = <MediaItem>[];
    String? pendingTitle;
    String? pendingPoster;
    final pendingTags = <String>[];
    final pendingHeaders = <String, String>{...baseHeaders};

    final logoRegex = RegExp(r'tvg-logo="([^"]*)"');
    final groupRegex = RegExp(r'group-title="([^"]*)"');

    for (final rawLine in lines) {
      final line = rawLine.trim();
      if (line.isEmpty) continue;

      if (line.startsWith('#EXTINF:')) {
        pendingTitle = line.contains(',')
            ? line.substring(line.lastIndexOf(',') + 1).trim()
            : '';
        pendingPoster = logoRegex.firstMatch(line)?.group(1)?.trim();
        final group = groupRegex.firstMatch(line)?.group(1)?.trim();
        pendingTags.clear();
        if (group != null && group.isNotEmpty) {
          for (final part in group.split(';')) {
            final clean = part.trim();
            if (clean.isNotEmpty) pendingTags.add(clean);
          }
        }
        continue;
      }

      if (line.startsWith('#EXTVLCOPT:')) {
        final opt = line.substring('#EXTVLCOPT:'.length);
        final eq = opt.indexOf('=');
        if (eq > 0) {
          final k = opt.substring(0, eq).trim().toLowerCase();
          final v = opt.substring(eq + 1).trim();
          if (k == 'http-referrer' && v.isNotEmpty) {
            pendingHeaders['Referer'] = v;
          } else if (k == 'http-user-agent' && v.isNotEmpty) {
            pendingHeaders['User-Agent'] = v;
          }
        }
        continue;
      }

      if (line.startsWith('#')) continue;

      final uri = Uri.tryParse(line);
      if (uri == null || !uri.hasScheme) continue;

      final title = (pendingTitle != null && pendingTitle.isNotEmpty)
          ? pendingTitle
          : (uri.pathSegments.isNotEmpty ? uri.pathSegments.last : line);
      final relPath = line;
      items.add(
        MediaItem(
          id: computeMediaId(sourceId, relPath),
          sourceId: sourceId,
          sourceType: MediaSourceType.remoteFeed,
          relativePath: relPath,
          title: title,
          uri: line,
          posterUrl:
              (pendingPoster != null && pendingPoster.isNotEmpty) ? pendingPoster : null,
          tags: List<String>.from(pendingTags),
          headersJson: jsonEncode(pendingHeaders),
          updatedAt: DateTime.now(),
        ),
      );

      pendingTitle = null;
      pendingPoster = null;
      pendingTags.clear();
      pendingHeaders
        ..clear()
        ..addAll(baseHeaders);
    }
    return items;
  }

  static List<MediaItem> _parseJsonFeed(
    String raw, {
    required String sourceId,
    required Map<String, String> baseHeaders,
  }) {
    final decoded = jsonDecode(raw);
    final List<dynamic> list;
    if (decoded is List) {
      list = decoded;
    } else if (decoded is Map) {
      final candidate = decoded['list'] ?? decoded['items'] ?? decoded['data'];
      if (candidate is! List) return const [];
      list = candidate;
    } else {
      return const [];
    }

    final items = <MediaItem>[];
    for (final entry in list) {
      if (entry is! Map) continue;

      // Support MacCMS v10 schema as well as generic JSON feed items.
      final title = (entry['vod_name'] ?? entry['title'] ?? entry['name'] ?? '')
          .toString()
          .trim();
      final poster =
          (entry['vod_pic'] ?? entry['posterUrl'] ?? entry['poster'] ?? entry['cover'] ?? '')
              .toString()
              .trim();
      final summary =
          (entry['vod_blurb'] ?? entry['summary'] ?? entry['description'] ?? '')
              .toString()
              .trim();
      final typeTag = (entry['type_name'] ?? '').toString().trim();

      final rawTags = <String>[
        if (typeTag.isNotEmpty) typeTag,
        if (entry['tags'] is List)
          ...(entry['tags'] as List).map((e) => e.toString().trim()),
      ].where((e) => e.isNotEmpty).toList(growable: false);

      final itemHeaders = <String, String>{...baseHeaders};
      if (entry['headers'] is Map) {
        (entry['headers'] as Map).forEach((k, v) {
          final key = k.toString().trim();
          final val = v?.toString().trim() ?? '';
          if (key.isNotEmpty && val.isNotEmpty) itemHeaders[key] = val;
        });
      }

      String? playUrl = (entry['playUrl'] ??
              entry['videoUrl'] ??
              entry['url'] ??
              entry['src'])
          ?.toString()
          .trim();

      if ((playUrl == null || playUrl.isEmpty) && entry['vod_play_url'] != null) {
        playUrl = _extractFirstMacCmsPlayUrl(entry['vod_play_url'].toString());
      }
      if (playUrl == null || playUrl.isEmpty) continue;

      final resolvedTitle = title.isEmpty ? playUrl : title;
      final relPath = (entry['vod_id'] ?? entry['id'] ?? playUrl).toString();

      items.add(
        MediaItem(
          id: computeMediaId(sourceId, relPath),
          sourceId: sourceId,
          sourceType: MediaSourceType.remoteFeed,
          relativePath: relPath,
          title: resolvedTitle,
          uri: playUrl,
          aiSummary: summary,
          posterUrl: poster.isNotEmpty ? poster : null,
          tags: rawTags,
          headersJson: jsonEncode(itemHeaders),
          updatedAt: DateTime.now(),
        ),
      );
    }
    return items;
  }

  /// Extracts the first playable HTTP(S) URL from MacCMS `vod_play_url`
  /// (e.g. `第1集$https://cdn.example.com/1.m3u8#第2集$https://...`).
  static String? _extractFirstMacCmsPlayUrl(String raw) {
    final groups = raw.split(r'$$$');
    for (final group in groups) {
      final episodes = group.split('#');
      for (final ep in episodes) {
        final idx = ep.indexOf(r'$');
        final candidate = (idx >= 0 ? ep.substring(idx + 1) : ep).trim();
        if (candidate.startsWith('http://') || candidate.startsWith('https://')) {
          return candidate;
        }
      }
    }
    return null;
  }
}
