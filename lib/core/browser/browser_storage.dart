import 'dart:convert';

/// Persisted browser bookmark item.
class BrowserBookmark {
  const BrowserBookmark({
    required this.id,
    required this.title,
    required this.url,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String url;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'url': url,
        'createdAt': createdAt.toIso8601String(),
      };

  factory BrowserBookmark.fromJson(Map<String, dynamic> map) {
    return BrowserBookmark(
      id: map['id']?.toString() ?? 'bm_${DateTime.now().millisecondsSinceEpoch}',
      title: map['title']?.toString() ?? '',
      url: map['url']?.toString() ?? '',
      createdAt: DateTime.tryParse(map['createdAt']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}

/// Persisted browser history entry.
class BrowserHistoryEntry {
  const BrowserHistoryEntry({
    required this.url,
    required this.title,
    required this.visitedAt,
  });

  final String url;
  final String title;
  final DateTime visitedAt;

  Map<String, dynamic> toJson() => {
        'url': url,
        'title': title,
        'visitedAt': visitedAt.toIso8601String(),
      };

  factory BrowserHistoryEntry.fromJson(Map<String, dynamic> map) {
    return BrowserHistoryEntry(
      url: map['url']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      visitedAt: DateTime.tryParse(map['visitedAt']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}

/// Serialization and Chrome-compatible Netscape HTML bookmark import/export.
class BrowserDataCodec {
  const BrowserDataCodec._();

  static List<BrowserBookmark> decodeBookmarks(String? raw) {
    if (raw == null || raw.trim().isEmpty) return <BrowserBookmark>[];
    try {
      final list = jsonDecode(raw);
      if (list is! List) return <BrowserBookmark>[];
      return list
          .whereType<Map>()
          .map((e) => BrowserBookmark.fromJson(Map<String, dynamic>.from(e)))
          .where((b) => b.url.isNotEmpty)
          .toList();
    } catch (_) {
      return <BrowserBookmark>[];
    }
  }

  static String encodeBookmarks(List<BrowserBookmark> bookmarks) {
    return jsonEncode(bookmarks.map((e) => e.toJson()).toList(growable: false));
  }

  static List<BrowserHistoryEntry> decodeHistory(String? raw) {
    if (raw == null || raw.trim().isEmpty) return <BrowserHistoryEntry>[];
    try {
      final list = jsonDecode(raw);
      if (list is! List) return <BrowserHistoryEntry>[];
      return list
          .whereType<Map>()
          .map((e) => BrowserHistoryEntry.fromJson(Map<String, dynamic>.from(e)))
          .where((h) => h.url.isNotEmpty)
          .toList();
    } catch (_) {
      return <BrowserHistoryEntry>[];
    }
  }

  static String encodeHistory(List<BrowserHistoryEntry> history) {
    return jsonEncode(history.map((e) => e.toJson()).toList(growable: false));
  }

  /// Exports [bookmarks] into standard Netscape Bookmark HTML format
  /// (`<!DOCTYPE NETSCAPE-Bookmark-file-1>`), directly importable by Chrome,
  /// Edge, Firefox, and Via.
  static String exportBookmarksToNetscapeHtml(
    List<BrowserBookmark> bookmarks, {
    String folderName = 'Swipe NAS Player 书签',
  }) {
    final buf = StringBuffer()
      ..writeln('<!DOCTYPE NETSCAPE-Bookmark-file-1>')
      ..writeln('<!-- This is an automatically generated file.')
      ..writeln('     It will be read and overwritten.')
      ..writeln('     DO NOT EDIT! -->')
      ..writeln('<META HTTP-EQUIV="Content-Type" CONTENT="text/html; charset=UTF-8">')
      ..writeln('<TITLE>Bookmarks</TITLE>')
      ..writeln('<H1>Bookmarks</H1>')
      ..writeln('<DL><p>')
      ..writeln('    <DT><H3 ADD_DATE="${DateTime.now().millisecondsSinceEpoch ~/ 1000}">${_escapeHtml(folderName)}</H3>')
      ..writeln('    <DL><p>');

    for (final bm in bookmarks) {
      final ts = bm.createdAt.millisecondsSinceEpoch ~/ 1000;
      final title = _escapeHtml(bm.title.isEmpty ? bm.url : bm.title);
      final url = _escapeHtml(bm.url);
      buf.writeln('        <DT><A HREF="$url" ADD_DATE="$ts">$title</A>');
    }

    buf
      ..writeln('    </DL><p>')
      ..writeln('</DL><p>');
    return buf.toString();
  }

  /// Imports bookmarks from Chrome / Edge / Firefox Netscape HTML format.
  static List<BrowserBookmark> importBookmarksFromNetscapeHtml(String html) {
    final regex = RegExp(
      r'<A\s+[^>]*HREF="([^"]+)"[^>]*>([\s\S]*?)<\/A>',
      caseSensitive: false,
    );
    final results = <BrowserBookmark>[];
    final seen = <String>{};
    var idx = 0;
    for (final match in regex.allMatches(html)) {
      final url = _unescapeHtml(match.group(1) ?? '').trim();
      final title = _unescapeHtml(match.group(2) ?? '').trim();
      if (url.isEmpty || !url.startsWith('http') || !seen.add(url)) continue;
      results.add(
        BrowserBookmark(
          id: 'bm_imp_${DateTime.now().millisecondsSinceEpoch}_${idx++}',
          title: title.isEmpty ? url : title,
          url: url,
          createdAt: DateTime.now(),
        ),
      );
    }
    return results;
  }

  static String _escapeHtml(String raw) => raw
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;');

  static String _unescapeHtml(String raw) => raw
      .replaceAll('&quot;', '"')
      .replaceAll('&gt;', '>')
      .replaceAll('&lt;', '<')
      .replaceAll('&amp;', '&');
}
