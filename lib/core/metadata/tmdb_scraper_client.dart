import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../storage/media_stats_repository.dart';

/// Result returned by [TmdbScraperClient] for a matched movie/show.
class TmdbScrapeResult {
  const TmdbScrapeResult({
    required this.title,
    required this.overview,
    required this.tags,
    this.posterBytes,
    this.year,
  });

  final String title;
  final String overview;
  final List<String> tags;
  final Uint8List? posterBytes;
  final int? year;
}

/// Optional lightweight TMDB v3 online metadata & poster scraper.
class TmdbScraperClient {
  TmdbScraperClient({http.Client? httpClient})
      : _http = httpClient ?? http.Client();

  final http.Client _http;

  static const Map<int, String> _genreNamesZh = {
    28: '动作',
    12: '冒险',
    16: '动画',
    35: '喜剧',
    80: '犯罪',
    99: '纪录片',
    18: '剧情',
    10751: '家庭',
    14: '奇幻',
    36: '历史',
    27: '恐怖',
    10402: '音乐',
    9648: '悬疑',
    10749: '爱情',
    878: '科幻',
    10770: '电视电影',
    53: '惊悚',
    10752: '战争',
    37: '西部',
  };

  /// Cleans release-group tags, resolutions, and codecs from a filename to
  /// extract a searchable `(query, year)` pair.
  static ({String query, int? year}) parseFilenameToQuery(String rawTitle) {
    var text = rawTitle.trim();
    // Strip bracketed site/group prefixes like [电影天堂 www.dy2018.com]
    text = text.replaceAll(RegExp(r'\[[^\]]*\]|【[^】]*】'), ' ');
    // Strip domain names
    text = text.replaceAll(RegExp(r'www\.[a-zA-Z0-9.-]+'), ' ');

    // Extract 4-digit year (1920..2039)
    int? year;
    final yearMatch = RegExp(r'\b(19\d{2}|20[0-3]\d)\b').firstMatch(text);
    if (yearMatch != null) {
      year = int.tryParse(yearMatch.group(1)!);
      text = text.substring(0, yearMatch.start);
    }

    // Strip common technical tokens
    text = text.replaceAll(
      RegExp(
        r'\b(1080p|720p|2160p|4k|x264|x265|h264|h265|hevc|10bit|aac|dts|bluray|bdrip|web-dl|webrip|hdrip|remux)\b',
        caseSensitive: false,
      ),
      ' ',
    );

    text = text
        .replaceAll(RegExp(r'[._()（）]+'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return (query: text, year: year);
  }

  /// Searches TMDB for [rawTitle] and downloads its `w500` poster if available.
  Future<TmdbScrapeResult?> scrapeByFilename({
    required String apiKey,
    required String rawTitle,
    String language = 'zh-CN',
  }) async {
    final trimmedKey = apiKey.trim();
    if (trimmedKey.isEmpty) return null;

    final parsed = parseFilenameToQuery(rawTitle);
    if (parsed.query.isEmpty) return null;

    final queryParams = <String, String>{
      'api_key': trimmedKey,
      'query': parsed.query,
      'language': language,
      if (parsed.year != null) 'year': '${parsed.year}',
    };
    final uri = Uri.https('api.themoviedb.org', '/3/search/movie', queryParams);
    final resp = await _http.get(uri).timeout(const Duration(seconds: 10));
    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      return null;
    }

    final decoded = jsonDecode(resp.body) as Map<String, dynamic>;
    final results = decoded['results'] as List<dynamic>? ?? const [];
    if (results.isEmpty) return null;

    final first = results.first as Map<String, dynamic>;
    final title = (first['title'] ?? first['original_title'] ?? '').toString();
    final overview = (first['overview'] ?? '').toString().trim();
    final genreIds = (first['genre_ids'] as List<dynamic>? ?? const [])
        .whereType<num>()
        .map((n) => n.toInt());
    final tags = sanitizeMediaTags([
      for (final gid in genreIds)
        if (_genreNamesZh.containsKey(gid)) _genreNamesZh[gid]!,
      if (parsed.year != null) '${parsed.year}',
    ]);

    Uint8List? posterBytes;
    final posterPath = first['poster_path']?.toString();
    if (posterPath != null && posterPath.isNotEmpty) {
      try {
        final posterUri = Uri.parse('https://image.tmdb.org/t/p/w500$posterPath');
        final imgResp =
            await _http.get(posterUri).timeout(const Duration(seconds: 10));
        if (imgResp.statusCode >= 200 &&
            imgResp.statusCode < 300 &&
            imgResp.bodyBytes.isNotEmpty) {
          posterBytes = imgResp.bodyBytes;
        }
      } catch (_) {}
    }

    return TmdbScrapeResult(
      title: title,
      overview: overview,
      tags: tags,
      posterBytes: posterBytes,
      year: parsed.year,
    );
  }
}
