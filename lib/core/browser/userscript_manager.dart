import 'dart:convert';

/// Execution timing for a Via / Tampermonkey-style userscript.
enum UserscriptRunAt {
  documentStart,
  documentEnd,
}

/// Lightweight user script injected into [InAppBrowserPage].
class BrowserUserscript {
  const BrowserUserscript({
    required this.id,
    required this.name,
    required this.code,
    this.matches = const ['*://*/*'],
    this.runAt = UserscriptRunAt.documentEnd,
    this.enabled = true,
  });

  final String id;
  final String name;
  final String code;
  final List<String> matches;
  final UserscriptRunAt runAt;
  final bool enabled;

  BrowserUserscript copyWith({
    String? id,
    String? name,
    String? code,
    List<String>? matches,
    UserscriptRunAt? runAt,
    bool? enabled,
  }) {
    return BrowserUserscript(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      matches: matches ?? this.matches,
      runAt: runAt ?? this.runAt,
      enabled: enabled ?? this.enabled,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'code': code,
        'matches': matches,
        'runAt': runAt.name,
        'enabled': enabled,
      };

  factory BrowserUserscript.fromJson(Map<String, dynamic> map) {
    final runAtStr = map['runAt']?.toString() ?? 'documentEnd';
    return BrowserUserscript(
      id: map['id']?.toString() ?? 'us_${DateTime.now().millisecondsSinceEpoch}',
      name: map['name']?.toString() ?? '未命名脚本',
      code: map['code']?.toString() ?? '',
      matches: (map['matches'] is List)
          ? (map['matches'] as List).map((e) => e.toString()).toList()
          : const ['*://*/*'],
      runAt: UserscriptRunAt.values.firstWhere(
        (e) => e.name == runAtStr,
        orElse: () => UserscriptRunAt.documentEnd,
      ),
      enabled: map['enabled'] is bool ? map['enabled'] as bool : true,
    );
  }

  /// Parses `// ==UserScript==` metadata header if present.
  factory BrowserUserscript.parseFromCode(String rawCode, {String? fallbackName}) {
    var name = fallbackName ?? '自定义脚本';
    final matches = <String>[];
    var runAt = UserscriptRunAt.documentEnd;

    final metaMatch = RegExp(
      r'==UserScript==([\s\S]*?)==/UserScript==',
      caseSensitive: false,
    ).firstMatch(rawCode);

    if (metaMatch != null) {
      final block = metaMatch.group(1) ?? '';
      for (final line in const LineSplitter().convert(block)) {
        final m = RegExp(r'@(\S+)\s+(.+)').firstMatch(line);
        if (m == null) continue;
        final key = m.group(1)!.trim().toLowerCase();
        final val = m.group(2)!.trim();
        if (key == 'name' && val.isNotEmpty) {
          name = val;
        } else if ((key == 'match' || key == 'include') && val.isNotEmpty) {
          matches.add(val);
        } else if (key == 'run-at' && val.toLowerCase() == 'document-start') {
          runAt = UserscriptRunAt.documentStart;
        }
      }
    }

    return BrowserUserscript(
      id: 'us_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      code: rawCode,
      matches: matches.isEmpty ? const ['*://*/*'] : matches,
      runAt: runAt,
    );
  }

  /// Checks whether this script should run on [uri].
  bool matchesUri(Uri uri) {
    if (!enabled) return false;
    final urlStr = uri.toString();
    for (final pattern in matches) {
      if (_wildcardMatch(pattern.trim(), urlStr)) return true;
    }
    return false;
  }

  static bool _wildcardMatch(String pattern, String input) {
    if (pattern == '*' || pattern == '*://*/*') return true;
    final escaped = RegExp.escape(pattern).replaceAll(r'\*', '.*');
    return RegExp('^$escaped\$', caseSensitive: false).hasMatch(input);
  }
}
