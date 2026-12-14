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
