import 'dart:convert';

/// Persisted browser bookmark item.
class BrowserBookmark {
  const BrowserBookmark({
    required this.id,
    required this.title,
    required this.url,
    required this.createdAt,
    this.folder = '',
  });

  final String id;
  final String title;
  final String url;
  final DateTime createdAt;
  final String folder;

  BrowserBookmark copyWith({
    String? id,
    String? title,
    String? url,
    DateTime? createdAt,
    String? folder,
  }) {
    return BrowserBookmark(
      id: id ?? this.id,
      title: title ?? this.title,
      url: url ?? this.url,
      createdAt: createdAt ?? this.createdAt,
      folder: folder ?? this.folder,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'url': url,
        'createdAt': createdAt.toIso8601String(),
        if (folder.trim().isNotEmpty) 'folder': folder.trim(),
      };

  factory BrowserBookmark.fromJson(Map<String, dynamic> map) {
    return BrowserBookmark(
      id: map['id']?.toString() ?? 'bm_${DateTime.now().millisecondsSinceEpoch}',
      title: map['title']?.toString() ?? '',
      url: map['url']?.toString() ?? '',
      createdAt: DateTime.tryParse(map['createdAt']?.toString() ?? '') ??
          DateTime.now(),
      folder: (map['folder']?.toString() ?? '').trim(),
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

  static const Set<String> _ignoredRootFolders = {
    'Bookmarks',
    'Bookmarks bar',
    'Bookmarks Bar',
    'Bookmarks Menu',
    'Other Bookmarks',
    '书签栏',
    '其他书签',
    'Swipe NAS Player 书签',
  };

  /// Exports [bookmarks] into standard Netscape Bookmark HTML format
  /// (`<!DOCTYPE NETSCAPE-Bookmark-file-1>`), directly importable by Chrome,
  /// Edge, Firefox, and Via, preserving folder groupings via `<H3>` nodes.
  static String exportBookmarksToNetscapeHtml(
    List<BrowserBookmark> bookmarks, {
    String folderName = 'Swipe NAS Player 书签',
  }) {
    final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final buf = StringBuffer()
      ..writeln('<!DOCTYPE NETSCAPE-Bookmark-file-1>')
      ..writeln('<!-- This is an automatically generated file.')
      ..writeln('     It will be read and overwritten.')
      ..writeln('     DO NOT EDIT! -->')
      ..writeln('<META HTTP-EQUIV="Content-Type" CONTENT="text/html; charset=UTF-8">')
      ..writeln('<TITLE>Bookmarks</TITLE>')
      ..writeln('<H1>Bookmarks</H1>')
      ..writeln('<DL><p>')
      ..writeln('    <DT><H3 ADD_DATE="$nowSec">${_escapeHtml(folderName)}</H3>')
      ..writeln('    <DL><p>');

    final ungrouped = <BrowserBookmark>[];
    final grouped = <String, List<BrowserBookmark>>{};
    for (final bm in bookmarks) {
      final f = bm.folder.trim();
      if (f.isEmpty) {
        ungrouped.add(bm);
      } else {
        grouped.putIfAbsent(f, () => <BrowserBookmark>[]).add(bm);
      }
    }

    for (final entry in grouped.entries) {
      buf
        ..writeln('        <DT><H3 ADD_DATE="$nowSec">${_escapeHtml(entry.key)}</H3>')
        ..writeln('        <DL><p>');
      for (final bm in entry.value) {
        final ts = bm.createdAt.millisecondsSinceEpoch ~/ 1000;
        final title = _escapeHtml(bm.title.isEmpty ? bm.url : bm.title);
        final url = _escapeHtml(bm.url);
        buf.writeln('            <DT><A HREF="$url" ADD_DATE="$ts">$title</A>');
      }
      buf.writeln('        </DL><p>');
    }

    for (final bm in ungrouped) {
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

  /// Imports bookmarks from Chrome / Edge / Firefox Netscape HTML format,
  /// preserving `<H3>` folder names when present.
  static List<BrowserBookmark> importBookmarksFromNetscapeHtml(String html) {
    final tokenRegex = RegExp(
      r'(<DL\b[^>]*>|<\/DL>|<H3\b[^>]*>([\s\S]*?)<\/H3>|<A\s+[^>]*HREF="([^"]+)"[^>]*>([\s\S]*?)<\/A>)',
      caseSensitive: false,
    );
    final results = <BrowserBookmark>[];
    final seen = <String>{};
    final folderStack = <String>[];
    String? pendingFolder;
    var idx = 0;

    for (final match in tokenRegex.allMatches(html)) {
      final full = match.group(1) ?? '';
      final upper = full.toUpperCase();
      if (upper.startsWith('<H3')) {
        pendingFolder = _unescapeHtml(match.group(2) ?? '').trim();
      } else if (upper.startsWith('<DL')) {
        folderStack.add(pendingFolder ?? '');
        pendingFolder = null;
      } else if (upper.startsWith('</DL')) {
        if (folderStack.isNotEmpty) {
          folderStack.removeLast();
        }
        pendingFolder = null;
      } else {
        final url = _unescapeHtml(match.group(3) ?? '').trim();
        final title = _unescapeHtml(match.group(4) ?? '').trim();
        if (url.isEmpty || !url.startsWith('http') || !seen.add(url)) continue;
        String resolvedFolder = '';
        for (var i = folderStack.length - 1; i >= 0; i--) {
          final candidate = folderStack[i].trim();
          if (candidate.isNotEmpty && !_ignoredRootFolders.contains(candidate)) {
            resolvedFolder = candidate;
            break;
          }
        }
        results.add(
          BrowserBookmark(
            id: 'bm_imp_${DateTime.now().millisecondsSinceEpoch}_${idx++}',
            title: title.isEmpty ? url : title,
            url: url,
            createdAt: DateTime.now(),
            folder: resolvedFolder,
          ),
        );
      }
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
