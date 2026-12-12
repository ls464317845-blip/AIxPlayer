import '../storage/media_stats_repository.dart';

/// Parsed metadata from a Kodi / Emby / Jellyfin / MDCx / TMM `.nfo` XML file.
class NfoMetadata {
  const NfoMetadata({
    this.title = '',
    this.summary = '',
    this.tags = const [],
    this.year,
  });

  final String title;
  final String summary;
  final List<String> tags;
  final int? year;

  bool get isEmpty => title.isEmpty && summary.isEmpty && tags.isEmpty;
}

/// Lightweight, dependency-free parser for standard `.nfo` XML metadata and
/// sidecar poster/NFO filename matching.
class NfoParser {
  const NfoParser._();

  static const _posterExts = ['.jpg', '.jpeg', '.png', '.webp'];

  /// Parses standard `.nfo` XML content into [NfoMetadata].
  static NfoMetadata parse(String xml) {
    if (xml.trim().isEmpty) return const NfoMetadata();

    final title = _firstTagValue(xml, 'title') ??
        _firstTagValue(xml, 'originaltitle') ??
        '';
    final summary = _firstTagValue(xml, 'plot') ??
        _firstTagValue(xml, 'outline') ??
        '';
    final yearStr = _firstTagValue(xml, 'year');
    final year = yearStr != null ? int.tryParse(yearStr.trim()) : null;

    final rawTags = <String>[
      ..._allTagValues(xml, 'genre'),
      ..._allTagValues(xml, 'tag'),
    ];

    // Include up to 3 lead actor names for convenient actor-based filtering.
    final actorBlocks = _allTagValues(xml, 'actor');
    var actorCount = 0;
    for (final block in actorBlocks) {
      final name = _firstTagValue(block, 'name');
      if (name != null && name.isNotEmpty) {
        rawTags.add(name);
        actorCount++;
        if (actorCount >= 3) break;
      }
    }

    return NfoMetadata(
      title: title,
      summary: summary,
      tags: sanitizeMediaTags(rawTags),
      year: year,
    );
  }

  /// Finds the best matching `.nfo` filename among [siblingNames] for [videoName].
  static String? findNfoFileName(
    String videoName,
    Iterable<String> siblingNames,
  ) {
    final lowerMap = <String, String>{
      for (final name in siblingNames) name.toLowerCase(): name,
    };
    final stem = _stemOf(videoName).toLowerCase();
    return lowerMap['$stem.nfo'] ?? lowerMap['movie.nfo'];
  }

  /// Finds the best matching sidecar poster image among [siblingNames] for [videoName].
  static String? findPosterFileName(
    String videoName,
    Iterable<String> siblingNames,
  ) {
    final lowerMap = <String, String>{
      for (final name in siblingNames) name.toLowerCase(): name,
    };
    final stem = _stemOf(videoName).toLowerCase();
    final candidates = <String>[
      for (final ext in _posterExts) '$stem-poster$ext',
      for (final ext in _posterExts) '$stem$ext',
      for (final ext in _posterExts) 'poster$ext',
      for (final ext in _posterExts) 'folder$ext',
      for (final ext in _posterExts) '$stem-thumb$ext',
      for (final ext in _posterExts) 'fanart$ext',
    ];
    for (final key in candidates) {
      final hit = lowerMap[key];
      if (hit != null) return hit;
    }
    return null;
  }

  static String _stemOf(String fileName) {
    final dot = fileName.lastIndexOf('.');
    return dot > 0 ? fileName.substring(0, dot) : fileName;
  }

  static String? _firstTagValue(String xml, String tag) {
    final re = RegExp(
      '<$tag(?:\\s[^>]*)?>(.*?)</$tag>',
      caseSensitive: false,
      dotAll: true,
    );
    final match = re.firstMatch(xml);
    if (match == null) return null;
    final cleaned = _cleanXmlText(match.group(1) ?? '');
    return cleaned.isEmpty ? null : cleaned;
  }

  static List<String> _allTagValues(String xml, String tag) {
    final re = RegExp(
      '<$tag(?:\\s[^>]*)?>(.*?)</$tag>',
      caseSensitive: false,
      dotAll: true,
    );
    return re
        .allMatches(xml)
        .map((m) => _cleanXmlText(m.group(1) ?? ''))
        .where((v) => v.isNotEmpty)
        .toList(growable: false);
  }

  static String _cleanXmlText(String raw) {
    var text = raw.trim();
    if (text.startsWith('<![CDATA[') && text.endsWith(']]>')) {
      text = text.substring(9, text.length - 3).trim();
    }
    return text
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&apos;', "'")
        .trim();
  }
}
