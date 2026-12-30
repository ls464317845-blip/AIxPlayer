import 'dart:convert';

import 'media_item.dart';

/// Persisted metadata for a configured media source.
///
/// Passwords are NEVER stored in [SourceConfig] or SQLite; they are stored
/// securely via [CredentialVault] keyed by `source_pwd_<id>`.
class SourceConfig {
  const SourceConfig({
    required this.id,
    required this.name,
    required this.type,
    required this.rootPath,
    this.host = '',
    this.port = 445,
    this.shareName = '',
    this.username = '',
    this.domain = '',
    this.extraConfigJson = '',
    this.createdAt,
  });

  final String id;
  final String name;
  final MediaSourceType type;
  final String rootPath;
  final String host;
  final int port;
  final String shareName;
  final String username;
  final String domain;
  final String extraConfigJson;
  final DateTime? createdAt;

  /// Parses configured SMB share names in order, preferring `extraConfigJson`'s
  /// `shares` list and falling back to comma-separated [shareName].
  List<String> get smbShareNames {
    if (extraConfigJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(extraConfigJson);
        if (decoded is Map && decoded['shares'] is List) {
          final seen = <String>{};
          final result = <String>[];
          for (final item in decoded['shares'] as List) {
            final cleaned = item
                .toString()
                .replaceAll(RegExp(r'^/+|/+$'), '')
                .trim();
            if (cleaned.isNotEmpty && seen.add(cleaned)) {
              result.add(cleaned);
            }
          }
          if (result.isNotEmpty) return result;
        }
      } catch (_) {}
    }
    return parseSmbShareInput(shareName);
  }

  /// Splits raw user input (single or comma-separated share names) into clean,
  /// deduplicated share names.
  static List<String> parseSmbShareInput(String raw) {
    final seen = <String>{};
    final result = <String>[];
    for (final part in raw.split(RegExp(r'[,，]+'))) {
      final cleaned = part.replaceAll(RegExp(r'^/+|/+$'), '').trim();
      if (cleaned.isNotEmpty && seen.add(cleaned)) {
        result.add(cleaned);
      }
    }
    return result;
  }

  /// Encodes multi-share selection into `extraConfigJson` while keeping single
  /// share configs clean and backward-compatible.
  static String encodeSmbSharesExtraJson(
    List<String> shares, {
    String existingExtraJson = '',
  }) {
    Map<String, dynamic> map = <String, dynamic>{};
    if (existingExtraJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(existingExtraJson);
        if (decoded is Map) {
          map = Map<String, dynamic>.from(decoded);
        }
      } catch (_) {}
    }
    if (shares.length <= 1) {
      map.remove('shares');
      return map.isEmpty ? '' : jsonEncode(map);
    }
    map['shares'] = shares;
    return jsonEncode(map);
  }

  SourceConfig copyWith({
    String? id,
    String? name,
    MediaSourceType? type,
    String? rootPath,
    String? host,
    int? port,
    String? shareName,
    String? username,
    String? domain,
    String? extraConfigJson,
    DateTime? createdAt,
  }) {
    return SourceConfig(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      rootPath: rootPath ?? this.rootPath,
      host: host ?? this.host,
      port: port ?? this.port,
      shareName: shareName ?? this.shareName,
      username: username ?? this.username,
      domain: domain ?? this.domain,
      extraConfigJson: extraConfigJson ?? this.extraConfigJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
