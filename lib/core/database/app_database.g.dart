// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MediaSourcesTable extends MediaSources
    with TableInfo<$MediaSourcesTable, MediaSourceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaSourcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hostMeta = const VerificationMeta('host');
  @override
  late final GeneratedColumn<String> host = GeneratedColumn<String>(
    'host',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _portMeta = const VerificationMeta('port');
  @override
  late final GeneratedColumn<int> port = GeneratedColumn<int>(
    'port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(445),
  );
  static const VerificationMeta _shareNameMeta = const VerificationMeta(
    'shareName',
  );
  @override
  late final GeneratedColumn<String> shareName = GeneratedColumn<String>(
    'share_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _rootPathMeta = const VerificationMeta(
    'rootPath',
  );
  @override
  late final GeneratedColumn<String> rootPath = GeneratedColumn<String>(
    'root_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _domainMeta = const VerificationMeta('domain');
  @override
  late final GeneratedColumn<String> domain = GeneratedColumn<String>(
    'domain',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _extraConfigJsonMeta = const VerificationMeta(
    'extraConfigJson',
  );
  @override
  late final GeneratedColumn<String> extraConfigJson = GeneratedColumn<String>(
    'extra_config_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    host,
    port,
    shareName,
    rootPath,
    username,
    domain,
    extraConfigJson,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaSourceData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('host')) {
      context.handle(
        _hostMeta,
        host.isAcceptableOrUnknown(data['host']!, _hostMeta),
      );
    }
    if (data.containsKey('port')) {
      context.handle(
        _portMeta,
        port.isAcceptableOrUnknown(data['port']!, _portMeta),
      );
    }
    if (data.containsKey('share_name')) {
      context.handle(
        _shareNameMeta,
        shareName.isAcceptableOrUnknown(data['share_name']!, _shareNameMeta),
      );
    }
    if (data.containsKey('root_path')) {
      context.handle(
        _rootPathMeta,
        rootPath.isAcceptableOrUnknown(data['root_path']!, _rootPathMeta),
      );
    } else if (isInserting) {
      context.missing(_rootPathMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('domain')) {
      context.handle(
        _domainMeta,
        domain.isAcceptableOrUnknown(data['domain']!, _domainMeta),
      );
    }
    if (data.containsKey('extra_config_json')) {
      context.handle(
        _extraConfigJsonMeta,
        extraConfigJson.isAcceptableOrUnknown(
          data['extra_config_json']!,
          _extraConfigJsonMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaSourceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaSourceData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      host: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}host'],
      )!,
      port: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}port'],
      )!,
      shareName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}share_name'],
      )!,
      rootPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}root_path'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      domain: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}domain'],
      )!,
      extraConfigJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra_config_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MediaSourcesTable createAlias(String alias) {
    return $MediaSourcesTable(attachedDatabase, alias);
  }
}

class MediaSourceData extends DataClass implements Insertable<MediaSourceData> {
  final String id;
  final String name;
  final String type;
  final String host;
  final int port;
  final String shareName;
  final String rootPath;
  final String username;
  final String domain;
  final String extraConfigJson;
  final DateTime createdAt;
  const MediaSourceData({
    required this.id,
    required this.name,
    required this.type,
    required this.host,
    required this.port,
    required this.shareName,
    required this.rootPath,
    required this.username,
    required this.domain,
    required this.extraConfigJson,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['host'] = Variable<String>(host);
    map['port'] = Variable<int>(port);
    map['share_name'] = Variable<String>(shareName);
    map['root_path'] = Variable<String>(rootPath);
    map['username'] = Variable<String>(username);
    map['domain'] = Variable<String>(domain);
    map['extra_config_json'] = Variable<String>(extraConfigJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MediaSourcesCompanion toCompanion(bool nullToAbsent) {
    return MediaSourcesCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      host: Value(host),
      port: Value(port),
      shareName: Value(shareName),
      rootPath: Value(rootPath),
      username: Value(username),
      domain: Value(domain),
      extraConfigJson: Value(extraConfigJson),
      createdAt: Value(createdAt),
    );
  }

  factory MediaSourceData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaSourceData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      host: serializer.fromJson<String>(json['host']),
      port: serializer.fromJson<int>(json['port']),
      shareName: serializer.fromJson<String>(json['shareName']),
      rootPath: serializer.fromJson<String>(json['rootPath']),
      username: serializer.fromJson<String>(json['username']),
      domain: serializer.fromJson<String>(json['domain']),
      extraConfigJson: serializer.fromJson<String>(json['extraConfigJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'host': serializer.toJson<String>(host),
      'port': serializer.toJson<int>(port),
      'shareName': serializer.toJson<String>(shareName),
      'rootPath': serializer.toJson<String>(rootPath),
      'username': serializer.toJson<String>(username),
      'domain': serializer.toJson<String>(domain),
      'extraConfigJson': serializer.toJson<String>(extraConfigJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MediaSourceData copyWith({
    String? id,
    String? name,
    String? type,
    String? host,
    int? port,
    String? shareName,
    String? rootPath,
    String? username,
    String? domain,
    String? extraConfigJson,
    DateTime? createdAt,
  }) => MediaSourceData(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    host: host ?? this.host,
    port: port ?? this.port,
    shareName: shareName ?? this.shareName,
    rootPath: rootPath ?? this.rootPath,
    username: username ?? this.username,
    domain: domain ?? this.domain,
    extraConfigJson: extraConfigJson ?? this.extraConfigJson,
    createdAt: createdAt ?? this.createdAt,
  );
  MediaSourceData copyWithCompanion(MediaSourcesCompanion data) {
    return MediaSourceData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      host: data.host.present ? data.host.value : this.host,
      port: data.port.present ? data.port.value : this.port,
      shareName: data.shareName.present ? data.shareName.value : this.shareName,
      rootPath: data.rootPath.present ? data.rootPath.value : this.rootPath,
      username: data.username.present ? data.username.value : this.username,
      domain: data.domain.present ? data.domain.value : this.domain,
      extraConfigJson: data.extraConfigJson.present
          ? data.extraConfigJson.value
          : this.extraConfigJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaSourceData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('host: $host, ')
          ..write('port: $port, ')
          ..write('shareName: $shareName, ')
          ..write('rootPath: $rootPath, ')
          ..write('username: $username, ')
          ..write('domain: $domain, ')
          ..write('extraConfigJson: $extraConfigJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    type,
    host,
    port,
    shareName,
    rootPath,
    username,
    domain,
    extraConfigJson,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaSourceData &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.host == this.host &&
          other.port == this.port &&
          other.shareName == this.shareName &&
          other.rootPath == this.rootPath &&
          other.username == this.username &&
          other.domain == this.domain &&
          other.extraConfigJson == this.extraConfigJson &&
          other.createdAt == this.createdAt);
}

class MediaSourcesCompanion extends UpdateCompanion<MediaSourceData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> host;
  final Value<int> port;
  final Value<String> shareName;
  final Value<String> rootPath;
  final Value<String> username;
  final Value<String> domain;
  final Value<String> extraConfigJson;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const MediaSourcesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.host = const Value.absent(),
    this.port = const Value.absent(),
    this.shareName = const Value.absent(),
    this.rootPath = const Value.absent(),
    this.username = const Value.absent(),
    this.domain = const Value.absent(),
    this.extraConfigJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaSourcesCompanion.insert({
    required String id,
    required String name,
    required String type,
    this.host = const Value.absent(),
    this.port = const Value.absent(),
    this.shareName = const Value.absent(),
    required String rootPath,
    this.username = const Value.absent(),
    this.domain = const Value.absent(),
    this.extraConfigJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type),
       rootPath = Value(rootPath);
  static Insertable<MediaSourceData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? host,
    Expression<int>? port,
    Expression<String>? shareName,
    Expression<String>? rootPath,
    Expression<String>? username,
    Expression<String>? domain,
    Expression<String>? extraConfigJson,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (host != null) 'host': host,
      if (port != null) 'port': port,
      if (shareName != null) 'share_name': shareName,
      if (rootPath != null) 'root_path': rootPath,
      if (username != null) 'username': username,
      if (domain != null) 'domain': domain,
      if (extraConfigJson != null) 'extra_config_json': extraConfigJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaSourcesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String>? host,
    Value<int>? port,
    Value<String>? shareName,
    Value<String>? rootPath,
    Value<String>? username,
    Value<String>? domain,
    Value<String>? extraConfigJson,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return MediaSourcesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      host: host ?? this.host,
      port: port ?? this.port,
      shareName: shareName ?? this.shareName,
      rootPath: rootPath ?? this.rootPath,
      username: username ?? this.username,
      domain: domain ?? this.domain,
      extraConfigJson: extraConfigJson ?? this.extraConfigJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (host.present) {
      map['host'] = Variable<String>(host.value);
    }
    if (port.present) {
      map['port'] = Variable<int>(port.value);
    }
    if (shareName.present) {
      map['share_name'] = Variable<String>(shareName.value);
    }
    if (rootPath.present) {
      map['root_path'] = Variable<String>(rootPath.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (domain.present) {
      map['domain'] = Variable<String>(domain.value);
    }
    if (extraConfigJson.present) {
      map['extra_config_json'] = Variable<String>(extraConfigJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaSourcesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('host: $host, ')
          ..write('port: $port, ')
          ..write('shareName: $shareName, ')
          ..write('rootPath: $rootPath, ')
          ..write('username: $username, ')
          ..write('domain: $domain, ')
          ..write('extraConfigJson: $extraConfigJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MediaItemsTable extends MediaItems
    with TableInfo<$MediaItemsTable, MediaItemData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relativePathMeta = const VerificationMeta(
    'relativePath',
  );
  @override
  late final GeneratedColumn<String> relativePath = GeneratedColumn<String>(
    'relative_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uriMeta = const VerificationMeta('uri');
  @override
  late final GeneratedColumn<String> uri = GeneratedColumn<String>(
    'uri',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _codecMeta = const VerificationMeta('codec');
  @override
  late final GeneratedColumn<String> codec = GeneratedColumn<String>(
    'codec',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _playCountMeta = const VerificationMeta(
    'playCount',
  );
  @override
  late final GeneratedColumn<int> playCount = GeneratedColumn<int>(
    'play_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastPlayedAtMeta = const VerificationMeta(
    'lastPlayedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPlayedAt = GeneratedColumn<DateTime>(
    'last_played_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPositionMsMeta = const VerificationMeta(
    'lastPositionMs',
  );
  @override
  late final GeneratedColumn<int> lastPositionMs = GeneratedColumn<int>(
    'last_position_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completionRateMeta = const VerificationMeta(
    'completionRate',
  );
  @override
  late final GeneratedColumn<double> completionRate = GeneratedColumn<double>(
    'completion_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDislikedMeta = const VerificationMeta(
    'isDisliked',
  );
  @override
  late final GeneratedColumn<bool> isDisliked = GeneratedColumn<bool>(
    'is_disliked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_disliked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isTrashedMeta = const VerificationMeta(
    'isTrashed',
  );
  @override
  late final GeneratedColumn<bool> isTrashed = GeneratedColumn<bool>(
    'is_trashed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_trashed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _aiSummaryMeta = const VerificationMeta(
    'aiSummary',
  );
  @override
  late final GeneratedColumn<String> aiSummary = GeneratedColumn<String>(
    'ai_summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _aiTagsJsonMeta = const VerificationMeta(
    'aiTagsJson',
  );
  @override
  late final GeneratedColumn<String> aiTagsJson = GeneratedColumn<String>(
    'ai_tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _thumbnailPathMeta = const VerificationMeta(
    'thumbnailPath',
  );
  @override
  late final GeneratedColumn<String> thumbnailPath = GeneratedColumn<String>(
    'thumbnail_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _posterUrlMeta = const VerificationMeta(
    'posterUrl',
  );
  @override
  late final GeneratedColumn<String> posterUrl = GeneratedColumn<String>(
    'poster_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _headersJsonMeta = const VerificationMeta(
    'headersJson',
  );
  @override
  late final GeneratedColumn<String> headersJson = GeneratedColumn<String>(
    'headers_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _fileModifiedAtMeta = const VerificationMeta(
    'fileModifiedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fileModifiedAt =
      GeneratedColumn<DateTime>(
        'file_modified_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceId,
    sourceType,
    relativePath,
    title,
    uri,
    sizeBytes,
    durationMs,
    codec,
    playCount,
    lastPlayedAt,
    lastPositionMs,
    completionRate,
    isFavorite,
    isDisliked,
    isTrashed,
    aiSummary,
    aiTagsJson,
    thumbnailPath,
    posterUrl,
    headersJson,
    fileModifiedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaItemData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('relative_path')) {
      context.handle(
        _relativePathMeta,
        relativePath.isAcceptableOrUnknown(
          data['relative_path']!,
          _relativePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relativePathMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('uri')) {
      context.handle(
        _uriMeta,
        uri.isAcceptableOrUnknown(data['uri']!, _uriMeta),
      );
    } else if (isInserting) {
      context.missing(_uriMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('codec')) {
      context.handle(
        _codecMeta,
        codec.isAcceptableOrUnknown(data['codec']!, _codecMeta),
      );
    }
    if (data.containsKey('play_count')) {
      context.handle(
        _playCountMeta,
        playCount.isAcceptableOrUnknown(data['play_count']!, _playCountMeta),
      );
    }
    if (data.containsKey('last_played_at')) {
      context.handle(
        _lastPlayedAtMeta,
        lastPlayedAt.isAcceptableOrUnknown(
          data['last_played_at']!,
          _lastPlayedAtMeta,
        ),
      );
    }
    if (data.containsKey('last_position_ms')) {
      context.handle(
        _lastPositionMsMeta,
        lastPositionMs.isAcceptableOrUnknown(
          data['last_position_ms']!,
          _lastPositionMsMeta,
        ),
      );
    }
    if (data.containsKey('completion_rate')) {
      context.handle(
        _completionRateMeta,
        completionRate.isAcceptableOrUnknown(
          data['completion_rate']!,
          _completionRateMeta,
        ),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('is_disliked')) {
      context.handle(
        _isDislikedMeta,
        isDisliked.isAcceptableOrUnknown(data['is_disliked']!, _isDislikedMeta),
      );
    }
    if (data.containsKey('is_trashed')) {
      context.handle(
        _isTrashedMeta,
        isTrashed.isAcceptableOrUnknown(data['is_trashed']!, _isTrashedMeta),
      );
    }
    if (data.containsKey('ai_summary')) {
      context.handle(
        _aiSummaryMeta,
        aiSummary.isAcceptableOrUnknown(data['ai_summary']!, _aiSummaryMeta),
      );
    }
    if (data.containsKey('ai_tags_json')) {
      context.handle(
        _aiTagsJsonMeta,
        aiTagsJson.isAcceptableOrUnknown(
          data['ai_tags_json']!,
          _aiTagsJsonMeta,
        ),
      );
    }
    if (data.containsKey('thumbnail_path')) {
      context.handle(
        _thumbnailPathMeta,
        thumbnailPath.isAcceptableOrUnknown(
          data['thumbnail_path']!,
          _thumbnailPathMeta,
        ),
      );
    }
    if (data.containsKey('poster_url')) {
      context.handle(
        _posterUrlMeta,
        posterUrl.isAcceptableOrUnknown(data['poster_url']!, _posterUrlMeta),
      );
    }
    if (data.containsKey('headers_json')) {
      context.handle(
        _headersJsonMeta,
        headersJson.isAcceptableOrUnknown(
          data['headers_json']!,
          _headersJsonMeta,
        ),
      );
    }
    if (data.containsKey('file_modified_at')) {
      context.handle(
        _fileModifiedAtMeta,
        fileModifiedAt.isAcceptableOrUnknown(
          data['file_modified_at']!,
          _fileModifiedAtMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaItemData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaItemData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      relativePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relative_path'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      uri: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uri'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
      codec: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codec'],
      )!,
      playCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}play_count'],
      )!,
      lastPlayedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_played_at'],
      ),
      lastPositionMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_position_ms'],
      )!,
      completionRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}completion_rate'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      isDisliked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_disliked'],
      )!,
      isTrashed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_trashed'],
      )!,
      aiSummary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ai_summary'],
      )!,
      aiTagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ai_tags_json'],
      )!,
      thumbnailPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_path'],
      ),
      posterUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poster_url'],
      ),
      headersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}headers_json'],
      )!,
      fileModifiedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}file_modified_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MediaItemsTable createAlias(String alias) {
    return $MediaItemsTable(attachedDatabase, alias);
  }
}

class MediaItemData extends DataClass implements Insertable<MediaItemData> {
  final String id;
  final String sourceId;
  final String sourceType;
  final String relativePath;
  final String title;
  final String uri;
  final int sizeBytes;
  final int durationMs;
  final String codec;
  final int playCount;
  final DateTime? lastPlayedAt;
  final int lastPositionMs;
  final double completionRate;
  final bool isFavorite;
  final bool isDisliked;
  final bool isTrashed;
  final String aiSummary;
  final String aiTagsJson;
  final String? thumbnailPath;
  final String? posterUrl;
  final String headersJson;
  final DateTime? fileModifiedAt;
  final DateTime updatedAt;
  const MediaItemData({
    required this.id,
    required this.sourceId,
    required this.sourceType,
    required this.relativePath,
    required this.title,
    required this.uri,
    required this.sizeBytes,
    required this.durationMs,
    required this.codec,
    required this.playCount,
    this.lastPlayedAt,
    required this.lastPositionMs,
    required this.completionRate,
    required this.isFavorite,
    required this.isDisliked,
    required this.isTrashed,
    required this.aiSummary,
    required this.aiTagsJson,
    this.thumbnailPath,
    this.posterUrl,
    required this.headersJson,
    this.fileModifiedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source_id'] = Variable<String>(sourceId);
    map['source_type'] = Variable<String>(sourceType);
    map['relative_path'] = Variable<String>(relativePath);
    map['title'] = Variable<String>(title);
    map['uri'] = Variable<String>(uri);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['duration_ms'] = Variable<int>(durationMs);
    map['codec'] = Variable<String>(codec);
    map['play_count'] = Variable<int>(playCount);
    if (!nullToAbsent || lastPlayedAt != null) {
      map['last_played_at'] = Variable<DateTime>(lastPlayedAt);
    }
    map['last_position_ms'] = Variable<int>(lastPositionMs);
    map['completion_rate'] = Variable<double>(completionRate);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['is_disliked'] = Variable<bool>(isDisliked);
    map['is_trashed'] = Variable<bool>(isTrashed);
    map['ai_summary'] = Variable<String>(aiSummary);
    map['ai_tags_json'] = Variable<String>(aiTagsJson);
    if (!nullToAbsent || thumbnailPath != null) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath);
    }
    if (!nullToAbsent || posterUrl != null) {
      map['poster_url'] = Variable<String>(posterUrl);
    }
    map['headers_json'] = Variable<String>(headersJson);
    if (!nullToAbsent || fileModifiedAt != null) {
      map['file_modified_at'] = Variable<DateTime>(fileModifiedAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MediaItemsCompanion toCompanion(bool nullToAbsent) {
    return MediaItemsCompanion(
      id: Value(id),
      sourceId: Value(sourceId),
      sourceType: Value(sourceType),
      relativePath: Value(relativePath),
      title: Value(title),
      uri: Value(uri),
      sizeBytes: Value(sizeBytes),
      durationMs: Value(durationMs),
      codec: Value(codec),
      playCount: Value(playCount),
      lastPlayedAt: lastPlayedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPlayedAt),
      lastPositionMs: Value(lastPositionMs),
      completionRate: Value(completionRate),
      isFavorite: Value(isFavorite),
      isDisliked: Value(isDisliked),
      isTrashed: Value(isTrashed),
      aiSummary: Value(aiSummary),
      aiTagsJson: Value(aiTagsJson),
      thumbnailPath: thumbnailPath == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailPath),
      posterUrl: posterUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(posterUrl),
      headersJson: Value(headersJson),
      fileModifiedAt: fileModifiedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(fileModifiedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MediaItemData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaItemData(
      id: serializer.fromJson<String>(json['id']),
      sourceId: serializer.fromJson<String>(json['sourceId']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      relativePath: serializer.fromJson<String>(json['relativePath']),
      title: serializer.fromJson<String>(json['title']),
      uri: serializer.fromJson<String>(json['uri']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      codec: serializer.fromJson<String>(json['codec']),
      playCount: serializer.fromJson<int>(json['playCount']),
      lastPlayedAt: serializer.fromJson<DateTime?>(json['lastPlayedAt']),
      lastPositionMs: serializer.fromJson<int>(json['lastPositionMs']),
      completionRate: serializer.fromJson<double>(json['completionRate']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      isDisliked: serializer.fromJson<bool>(json['isDisliked']),
      isTrashed: serializer.fromJson<bool>(json['isTrashed']),
      aiSummary: serializer.fromJson<String>(json['aiSummary']),
      aiTagsJson: serializer.fromJson<String>(json['aiTagsJson']),
      thumbnailPath: serializer.fromJson<String?>(json['thumbnailPath']),
      posterUrl: serializer.fromJson<String?>(json['posterUrl']),
      headersJson: serializer.fromJson<String>(json['headersJson']),
      fileModifiedAt: serializer.fromJson<DateTime?>(json['fileModifiedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sourceId': serializer.toJson<String>(sourceId),
      'sourceType': serializer.toJson<String>(sourceType),
      'relativePath': serializer.toJson<String>(relativePath),
      'title': serializer.toJson<String>(title),
      'uri': serializer.toJson<String>(uri),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'durationMs': serializer.toJson<int>(durationMs),
      'codec': serializer.toJson<String>(codec),
      'playCount': serializer.toJson<int>(playCount),
      'lastPlayedAt': serializer.toJson<DateTime?>(lastPlayedAt),
      'lastPositionMs': serializer.toJson<int>(lastPositionMs),
      'completionRate': serializer.toJson<double>(completionRate),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'isDisliked': serializer.toJson<bool>(isDisliked),
      'isTrashed': serializer.toJson<bool>(isTrashed),
      'aiSummary': serializer.toJson<String>(aiSummary),
      'aiTagsJson': serializer.toJson<String>(aiTagsJson),
      'thumbnailPath': serializer.toJson<String?>(thumbnailPath),
      'posterUrl': serializer.toJson<String?>(posterUrl),
      'headersJson': serializer.toJson<String>(headersJson),
      'fileModifiedAt': serializer.toJson<DateTime?>(fileModifiedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MediaItemData copyWith({
    String? id,
    String? sourceId,
    String? sourceType,
    String? relativePath,
    String? title,
    String? uri,
    int? sizeBytes,
    int? durationMs,
    String? codec,
    int? playCount,
    Value<DateTime?> lastPlayedAt = const Value.absent(),
    int? lastPositionMs,
    double? completionRate,
    bool? isFavorite,
    bool? isDisliked,
    bool? isTrashed,
    String? aiSummary,
    String? aiTagsJson,
    Value<String?> thumbnailPath = const Value.absent(),
    Value<String?> posterUrl = const Value.absent(),
    String? headersJson,
    Value<DateTime?> fileModifiedAt = const Value.absent(),
    DateTime? updatedAt,
  }) => MediaItemData(
    id: id ?? this.id,
    sourceId: sourceId ?? this.sourceId,
    sourceType: sourceType ?? this.sourceType,
    relativePath: relativePath ?? this.relativePath,
    title: title ?? this.title,
    uri: uri ?? this.uri,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    durationMs: durationMs ?? this.durationMs,
    codec: codec ?? this.codec,
    playCount: playCount ?? this.playCount,
    lastPlayedAt: lastPlayedAt.present ? lastPlayedAt.value : this.lastPlayedAt,
    lastPositionMs: lastPositionMs ?? this.lastPositionMs,
    completionRate: completionRate ?? this.completionRate,
    isFavorite: isFavorite ?? this.isFavorite,
    isDisliked: isDisliked ?? this.isDisliked,
    isTrashed: isTrashed ?? this.isTrashed,
    aiSummary: aiSummary ?? this.aiSummary,
    aiTagsJson: aiTagsJson ?? this.aiTagsJson,
    thumbnailPath: thumbnailPath.present
        ? thumbnailPath.value
        : this.thumbnailPath,
    posterUrl: posterUrl.present ? posterUrl.value : this.posterUrl,
    headersJson: headersJson ?? this.headersJson,
    fileModifiedAt: fileModifiedAt.present
        ? fileModifiedAt.value
        : this.fileModifiedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MediaItemData copyWithCompanion(MediaItemsCompanion data) {
    return MediaItemData(
      id: data.id.present ? data.id.value : this.id,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      relativePath: data.relativePath.present
          ? data.relativePath.value
          : this.relativePath,
      title: data.title.present ? data.title.value : this.title,
      uri: data.uri.present ? data.uri.value : this.uri,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      codec: data.codec.present ? data.codec.value : this.codec,
      playCount: data.playCount.present ? data.playCount.value : this.playCount,
      lastPlayedAt: data.lastPlayedAt.present
          ? data.lastPlayedAt.value
          : this.lastPlayedAt,
      lastPositionMs: data.lastPositionMs.present
          ? data.lastPositionMs.value
          : this.lastPositionMs,
      completionRate: data.completionRate.present
          ? data.completionRate.value
          : this.completionRate,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      isDisliked: data.isDisliked.present
          ? data.isDisliked.value
          : this.isDisliked,
      isTrashed: data.isTrashed.present ? data.isTrashed.value : this.isTrashed,
      aiSummary: data.aiSummary.present ? data.aiSummary.value : this.aiSummary,
      aiTagsJson: data.aiTagsJson.present
          ? data.aiTagsJson.value
          : this.aiTagsJson,
      thumbnailPath: data.thumbnailPath.present
          ? data.thumbnailPath.value
          : this.thumbnailPath,
      posterUrl: data.posterUrl.present ? data.posterUrl.value : this.posterUrl,
      headersJson: data.headersJson.present
          ? data.headersJson.value
          : this.headersJson,
      fileModifiedAt: data.fileModifiedAt.present
          ? data.fileModifiedAt.value
          : this.fileModifiedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaItemData(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('sourceType: $sourceType, ')
          ..write('relativePath: $relativePath, ')
          ..write('title: $title, ')
          ..write('uri: $uri, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('durationMs: $durationMs, ')
          ..write('codec: $codec, ')
          ..write('playCount: $playCount, ')
          ..write('lastPlayedAt: $lastPlayedAt, ')
          ..write('lastPositionMs: $lastPositionMs, ')
          ..write('completionRate: $completionRate, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isDisliked: $isDisliked, ')
          ..write('isTrashed: $isTrashed, ')
          ..write('aiSummary: $aiSummary, ')
          ..write('aiTagsJson: $aiTagsJson, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('posterUrl: $posterUrl, ')
          ..write('headersJson: $headersJson, ')
          ..write('fileModifiedAt: $fileModifiedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    sourceId,
    sourceType,
    relativePath,
    title,
    uri,
    sizeBytes,
    durationMs,
    codec,
    playCount,
    lastPlayedAt,
    lastPositionMs,
    completionRate,
    isFavorite,
    isDisliked,
    isTrashed,
    aiSummary,
    aiTagsJson,
    thumbnailPath,
    posterUrl,
    headersJson,
    fileModifiedAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaItemData &&
          other.id == this.id &&
          other.sourceId == this.sourceId &&
          other.sourceType == this.sourceType &&
          other.relativePath == this.relativePath &&
          other.title == this.title &&
          other.uri == this.uri &&
          other.sizeBytes == this.sizeBytes &&
          other.durationMs == this.durationMs &&
          other.codec == this.codec &&
          other.playCount == this.playCount &&
          other.lastPlayedAt == this.lastPlayedAt &&
          other.lastPositionMs == this.lastPositionMs &&
          other.completionRate == this.completionRate &&
          other.isFavorite == this.isFavorite &&
          other.isDisliked == this.isDisliked &&
          other.isTrashed == this.isTrashed &&
          other.aiSummary == this.aiSummary &&
          other.aiTagsJson == this.aiTagsJson &&
          other.thumbnailPath == this.thumbnailPath &&
          other.posterUrl == this.posterUrl &&
          other.headersJson == this.headersJson &&
          other.fileModifiedAt == this.fileModifiedAt &&
          other.updatedAt == this.updatedAt);
}

class MediaItemsCompanion extends UpdateCompanion<MediaItemData> {
  final Value<String> id;
  final Value<String> sourceId;
  final Value<String> sourceType;
  final Value<String> relativePath;
  final Value<String> title;
  final Value<String> uri;
  final Value<int> sizeBytes;
  final Value<int> durationMs;
  final Value<String> codec;
  final Value<int> playCount;
  final Value<DateTime?> lastPlayedAt;
  final Value<int> lastPositionMs;
  final Value<double> completionRate;
  final Value<bool> isFavorite;
  final Value<bool> isDisliked;
  final Value<bool> isTrashed;
  final Value<String> aiSummary;
  final Value<String> aiTagsJson;
  final Value<String?> thumbnailPath;
  final Value<String?> posterUrl;
  final Value<String> headersJson;
  final Value<DateTime?> fileModifiedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MediaItemsCompanion({
    this.id = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.relativePath = const Value.absent(),
    this.title = const Value.absent(),
    this.uri = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.codec = const Value.absent(),
    this.playCount = const Value.absent(),
    this.lastPlayedAt = const Value.absent(),
    this.lastPositionMs = const Value.absent(),
    this.completionRate = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isDisliked = const Value.absent(),
    this.isTrashed = const Value.absent(),
    this.aiSummary = const Value.absent(),
    this.aiTagsJson = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    this.posterUrl = const Value.absent(),
    this.headersJson = const Value.absent(),
    this.fileModifiedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaItemsCompanion.insert({
    required String id,
    required String sourceId,
    required String sourceType,
    required String relativePath,
    required String title,
    required String uri,
    this.sizeBytes = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.codec = const Value.absent(),
    this.playCount = const Value.absent(),
    this.lastPlayedAt = const Value.absent(),
    this.lastPositionMs = const Value.absent(),
    this.completionRate = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isDisliked = const Value.absent(),
    this.isTrashed = const Value.absent(),
    this.aiSummary = const Value.absent(),
    this.aiTagsJson = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    this.posterUrl = const Value.absent(),
    this.headersJson = const Value.absent(),
    this.fileModifiedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sourceId = Value(sourceId),
       sourceType = Value(sourceType),
       relativePath = Value(relativePath),
       title = Value(title),
       uri = Value(uri);
  static Insertable<MediaItemData> custom({
    Expression<String>? id,
    Expression<String>? sourceId,
    Expression<String>? sourceType,
    Expression<String>? relativePath,
    Expression<String>? title,
    Expression<String>? uri,
    Expression<int>? sizeBytes,
    Expression<int>? durationMs,
    Expression<String>? codec,
    Expression<int>? playCount,
    Expression<DateTime>? lastPlayedAt,
    Expression<int>? lastPositionMs,
    Expression<double>? completionRate,
    Expression<bool>? isFavorite,
    Expression<bool>? isDisliked,
    Expression<bool>? isTrashed,
    Expression<String>? aiSummary,
    Expression<String>? aiTagsJson,
    Expression<String>? thumbnailPath,
    Expression<String>? posterUrl,
    Expression<String>? headersJson,
    Expression<DateTime>? fileModifiedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceId != null) 'source_id': sourceId,
      if (sourceType != null) 'source_type': sourceType,
      if (relativePath != null) 'relative_path': relativePath,
      if (title != null) 'title': title,
      if (uri != null) 'uri': uri,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (durationMs != null) 'duration_ms': durationMs,
      if (codec != null) 'codec': codec,
      if (playCount != null) 'play_count': playCount,
      if (lastPlayedAt != null) 'last_played_at': lastPlayedAt,
      if (lastPositionMs != null) 'last_position_ms': lastPositionMs,
      if (completionRate != null) 'completion_rate': completionRate,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (isDisliked != null) 'is_disliked': isDisliked,
      if (isTrashed != null) 'is_trashed': isTrashed,
      if (aiSummary != null) 'ai_summary': aiSummary,
      if (aiTagsJson != null) 'ai_tags_json': aiTagsJson,
      if (thumbnailPath != null) 'thumbnail_path': thumbnailPath,
      if (posterUrl != null) 'poster_url': posterUrl,
      if (headersJson != null) 'headers_json': headersJson,
      if (fileModifiedAt != null) 'file_modified_at': fileModifiedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? sourceId,
    Value<String>? sourceType,
    Value<String>? relativePath,
    Value<String>? title,
    Value<String>? uri,
    Value<int>? sizeBytes,
    Value<int>? durationMs,
    Value<String>? codec,
    Value<int>? playCount,
    Value<DateTime?>? lastPlayedAt,
    Value<int>? lastPositionMs,
    Value<double>? completionRate,
    Value<bool>? isFavorite,
    Value<bool>? isDisliked,
    Value<bool>? isTrashed,
    Value<String>? aiSummary,
    Value<String>? aiTagsJson,
    Value<String?>? thumbnailPath,
    Value<String?>? posterUrl,
    Value<String>? headersJson,
    Value<DateTime?>? fileModifiedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return MediaItemsCompanion(
      id: id ?? this.id,
      sourceId: sourceId ?? this.sourceId,
      sourceType: sourceType ?? this.sourceType,
      relativePath: relativePath ?? this.relativePath,
      title: title ?? this.title,
      uri: uri ?? this.uri,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      durationMs: durationMs ?? this.durationMs,
      codec: codec ?? this.codec,
      playCount: playCount ?? this.playCount,
      lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
      lastPositionMs: lastPositionMs ?? this.lastPositionMs,
      completionRate: completionRate ?? this.completionRate,
      isFavorite: isFavorite ?? this.isFavorite,
      isDisliked: isDisliked ?? this.isDisliked,
      isTrashed: isTrashed ?? this.isTrashed,
      aiSummary: aiSummary ?? this.aiSummary,
      aiTagsJson: aiTagsJson ?? this.aiTagsJson,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      posterUrl: posterUrl ?? this.posterUrl,
      headersJson: headersJson ?? this.headersJson,
      fileModifiedAt: fileModifiedAt ?? this.fileModifiedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (relativePath.present) {
      map['relative_path'] = Variable<String>(relativePath.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (uri.present) {
      map['uri'] = Variable<String>(uri.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (codec.present) {
      map['codec'] = Variable<String>(codec.value);
    }
    if (playCount.present) {
      map['play_count'] = Variable<int>(playCount.value);
    }
    if (lastPlayedAt.present) {
      map['last_played_at'] = Variable<DateTime>(lastPlayedAt.value);
    }
    if (lastPositionMs.present) {
      map['last_position_ms'] = Variable<int>(lastPositionMs.value);
    }
    if (completionRate.present) {
      map['completion_rate'] = Variable<double>(completionRate.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (isDisliked.present) {
      map['is_disliked'] = Variable<bool>(isDisliked.value);
    }
    if (isTrashed.present) {
      map['is_trashed'] = Variable<bool>(isTrashed.value);
    }
    if (aiSummary.present) {
      map['ai_summary'] = Variable<String>(aiSummary.value);
    }
    if (aiTagsJson.present) {
      map['ai_tags_json'] = Variable<String>(aiTagsJson.value);
    }
    if (thumbnailPath.present) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath.value);
    }
    if (posterUrl.present) {
      map['poster_url'] = Variable<String>(posterUrl.value);
    }
    if (headersJson.present) {
      map['headers_json'] = Variable<String>(headersJson.value);
    }
    if (fileModifiedAt.present) {
      map['file_modified_at'] = Variable<DateTime>(fileModifiedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaItemsCompanion(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('sourceType: $sourceType, ')
          ..write('relativePath: $relativePath, ')
          ..write('title: $title, ')
          ..write('uri: $uri, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('durationMs: $durationMs, ')
          ..write('codec: $codec, ')
          ..write('playCount: $playCount, ')
          ..write('lastPlayedAt: $lastPlayedAt, ')
          ..write('lastPositionMs: $lastPositionMs, ')
          ..write('completionRate: $completionRate, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isDisliked: $isDisliked, ')
          ..write('isTrashed: $isTrashed, ')
          ..write('aiSummary: $aiSummary, ')
          ..write('aiTagsJson: $aiTagsJson, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('posterUrl: $posterUrl, ')
          ..write('headersJson: $headersJson, ')
          ..write('fileModifiedAt: $fileModifiedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MediaSourcesTable mediaSources = $MediaSourcesTable(this);
  late final $MediaItemsTable mediaItems = $MediaItemsTable(this);
  late final Index idxMediaItemsSource = Index(
    'idx_media_items_source',
    'CREATE INDEX idx_media_items_source ON media_items (source_id)',
  );
  late final Index idxMediaItemsPlayCount = Index(
    'idx_media_items_play_count',
    'CREATE INDEX idx_media_items_play_count ON media_items (play_count)',
  );
  late final Index idxMediaItemsSizeBytes = Index(
    'idx_media_items_size_bytes',
    'CREATE INDEX idx_media_items_size_bytes ON media_items (size_bytes)',
  );
  late final Index idxMediaItemsFavorite = Index(
    'idx_media_items_favorite',
    'CREATE INDEX idx_media_items_favorite ON media_items (is_favorite)',
  );
  late final Index idxMediaItemsDisliked = Index(
    'idx_media_items_disliked',
    'CREATE INDEX idx_media_items_disliked ON media_items (is_disliked)',
  );
  late final Index idxMediaItemsTrashed = Index(
    'idx_media_items_trashed',
    'CREATE INDEX idx_media_items_trashed ON media_items (is_trashed)',
  );
  late final Index idxMediaItemsFileModifiedAt = Index(
    'idx_media_items_file_modified_at',
    'CREATE INDEX idx_media_items_file_modified_at ON media_items (file_modified_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    mediaSources,
    mediaItems,
    idxMediaItemsSource,
    idxMediaItemsPlayCount,
    idxMediaItemsSizeBytes,
    idxMediaItemsFavorite,
    idxMediaItemsDisliked,
    idxMediaItemsTrashed,
    idxMediaItemsFileModifiedAt,
  ];
}

typedef $$MediaSourcesTableCreateCompanionBuilder =
    MediaSourcesCompanion Function({
      required String id,
      required String name,
      required String type,
      Value<String> host,
      Value<int> port,
      Value<String> shareName,
      required String rootPath,
      Value<String> username,
      Value<String> domain,
      Value<String> extraConfigJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$MediaSourcesTableUpdateCompanionBuilder =
    MediaSourcesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> type,
      Value<String> host,
      Value<int> port,
      Value<String> shareName,
      Value<String> rootPath,
      Value<String> username,
      Value<String> domain,
      Value<String> extraConfigJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$MediaSourcesTableFilterComposer
    extends Composer<_$AppDatabase, $MediaSourcesTable> {
  $$MediaSourcesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shareName => $composableBuilder(
    column: $table.shareName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rootPath => $composableBuilder(
    column: $table.rootPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get domain => $composableBuilder(
    column: $table.domain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extraConfigJson => $composableBuilder(
    column: $table.extraConfigJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MediaSourcesTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaSourcesTable> {
  $$MediaSourcesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shareName => $composableBuilder(
    column: $table.shareName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rootPath => $composableBuilder(
    column: $table.rootPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get domain => $composableBuilder(
    column: $table.domain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extraConfigJson => $composableBuilder(
    column: $table.extraConfigJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MediaSourcesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaSourcesTable> {
  $$MediaSourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get host =>
      $composableBuilder(column: $table.host, builder: (column) => column);

  GeneratedColumn<int> get port =>
      $composableBuilder(column: $table.port, builder: (column) => column);

  GeneratedColumn<String> get shareName =>
      $composableBuilder(column: $table.shareName, builder: (column) => column);

  GeneratedColumn<String> get rootPath =>
      $composableBuilder(column: $table.rootPath, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get domain =>
      $composableBuilder(column: $table.domain, builder: (column) => column);

  GeneratedColumn<String> get extraConfigJson => $composableBuilder(
    column: $table.extraConfigJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$MediaSourcesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MediaSourcesTable,
          MediaSourceData,
          $$MediaSourcesTableFilterComposer,
          $$MediaSourcesTableOrderingComposer,
          $$MediaSourcesTableAnnotationComposer,
          $$MediaSourcesTableCreateCompanionBuilder,
          $$MediaSourcesTableUpdateCompanionBuilder,
          (
            MediaSourceData,
            BaseReferences<_$AppDatabase, $MediaSourcesTable, MediaSourceData>,
          ),
          MediaSourceData,
          PrefetchHooks Function()
        > {
  $$MediaSourcesTableTableManager(_$AppDatabase db, $MediaSourcesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaSourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaSourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaSourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> host = const Value.absent(),
                Value<int> port = const Value.absent(),
                Value<String> shareName = const Value.absent(),
                Value<String> rootPath = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> domain = const Value.absent(),
                Value<String> extraConfigJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaSourcesCompanion(
                id: id,
                name: name,
                type: type,
                host: host,
                port: port,
                shareName: shareName,
                rootPath: rootPath,
                username: username,
                domain: domain,
                extraConfigJson: extraConfigJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String type,
                Value<String> host = const Value.absent(),
                Value<int> port = const Value.absent(),
                Value<String> shareName = const Value.absent(),
                required String rootPath,
                Value<String> username = const Value.absent(),
                Value<String> domain = const Value.absent(),
                Value<String> extraConfigJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaSourcesCompanion.insert(
                id: id,
                name: name,
                type: type,
                host: host,
                port: port,
                shareName: shareName,
                rootPath: rootPath,
                username: username,
                domain: domain,
                extraConfigJson: extraConfigJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaSourcesTable, MediaSourceData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MediaSourcesTable,
                    MediaSourceData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MediaSourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MediaSourcesTable,
      MediaSourceData,
      $$MediaSourcesTableFilterComposer,
      $$MediaSourcesTableOrderingComposer,
      $$MediaSourcesTableAnnotationComposer,
      $$MediaSourcesTableCreateCompanionBuilder,
      $$MediaSourcesTableUpdateCompanionBuilder,
      (
        MediaSourceData,
        BaseReferences<_$AppDatabase, $MediaSourcesTable, MediaSourceData>,
      ),
      MediaSourceData,
      PrefetchHooks Function()
    >;
typedef $$MediaItemsTableCreateCompanionBuilder =
    MediaItemsCompanion Function({
      required String id,
      required String sourceId,
      required String sourceType,
      required String relativePath,
      required String title,
      required String uri,
      Value<int> sizeBytes,
      Value<int> durationMs,
      Value<String> codec,
      Value<int> playCount,
      Value<DateTime?> lastPlayedAt,
      Value<int> lastPositionMs,
      Value<double> completionRate,
      Value<bool> isFavorite,
      Value<bool> isDisliked,
      Value<bool> isTrashed,
      Value<String> aiSummary,
      Value<String> aiTagsJson,
      Value<String?> thumbnailPath,
      Value<String?> posterUrl,
      Value<String> headersJson,
      Value<DateTime?> fileModifiedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$MediaItemsTableUpdateCompanionBuilder =
    MediaItemsCompanion Function({
      Value<String> id,
      Value<String> sourceId,
      Value<String> sourceType,
      Value<String> relativePath,
      Value<String> title,
      Value<String> uri,
      Value<int> sizeBytes,
      Value<int> durationMs,
      Value<String> codec,
      Value<int> playCount,
      Value<DateTime?> lastPlayedAt,
      Value<int> lastPositionMs,
      Value<double> completionRate,
      Value<bool> isFavorite,
      Value<bool> isDisliked,
      Value<bool> isTrashed,
      Value<String> aiSummary,
      Value<String> aiTagsJson,
      Value<String?> thumbnailPath,
      Value<String?> posterUrl,
      Value<String> headersJson,
      Value<DateTime?> fileModifiedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$MediaItemsTableFilterComposer
    extends Composer<_$AppDatabase, $MediaItemsTable> {
  $$MediaItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uri => $composableBuilder(
    column: $table.uri,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codec => $composableBuilder(
    column: $table.codec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get playCount => $composableBuilder(
    column: $table.playCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastPositionMs => $composableBuilder(
    column: $table.lastPositionMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get completionRate => $composableBuilder(
    column: $table.completionRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDisliked => $composableBuilder(
    column: $table.isDisliked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isTrashed => $composableBuilder(
    column: $table.isTrashed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aiSummary => $composableBuilder(
    column: $table.aiSummary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aiTagsJson => $composableBuilder(
    column: $table.aiTagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get posterUrl => $composableBuilder(
    column: $table.posterUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headersJson => $composableBuilder(
    column: $table.headersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fileModifiedAt => $composableBuilder(
    column: $table.fileModifiedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MediaItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaItemsTable> {
  $$MediaItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uri => $composableBuilder(
    column: $table.uri,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codec => $composableBuilder(
    column: $table.codec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get playCount => $composableBuilder(
    column: $table.playCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastPositionMs => $composableBuilder(
    column: $table.lastPositionMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get completionRate => $composableBuilder(
    column: $table.completionRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDisliked => $composableBuilder(
    column: $table.isDisliked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isTrashed => $composableBuilder(
    column: $table.isTrashed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aiSummary => $composableBuilder(
    column: $table.aiSummary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aiTagsJson => $composableBuilder(
    column: $table.aiTagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get posterUrl => $composableBuilder(
    column: $table.posterUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headersJson => $composableBuilder(
    column: $table.headersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fileModifiedAt => $composableBuilder(
    column: $table.fileModifiedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MediaItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaItemsTable> {
  $$MediaItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceId =>
      $composableBuilder(column: $table.sourceId, builder: (column) => column);

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get uri =>
      $composableBuilder(column: $table.uri, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get codec =>
      $composableBuilder(column: $table.codec, builder: (column) => column);

  GeneratedColumn<int> get playCount =>
      $composableBuilder(column: $table.playCount, builder: (column) => column);

  GeneratedColumn<DateTime> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastPositionMs => $composableBuilder(
    column: $table.lastPositionMs,
    builder: (column) => column,
  );

  GeneratedColumn<double> get completionRate => $composableBuilder(
    column: $table.completionRate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDisliked => $composableBuilder(
    column: $table.isDisliked,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isTrashed =>
      $composableBuilder(column: $table.isTrashed, builder: (column) => column);

  GeneratedColumn<String> get aiSummary =>
      $composableBuilder(column: $table.aiSummary, builder: (column) => column);

  GeneratedColumn<String> get aiTagsJson => $composableBuilder(
    column: $table.aiTagsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get posterUrl =>
      $composableBuilder(column: $table.posterUrl, builder: (column) => column);

  GeneratedColumn<String> get headersJson => $composableBuilder(
    column: $table.headersJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fileModifiedAt => $composableBuilder(
    column: $table.fileModifiedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MediaItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MediaItemsTable,
          MediaItemData,
          $$MediaItemsTableFilterComposer,
          $$MediaItemsTableOrderingComposer,
          $$MediaItemsTableAnnotationComposer,
          $$MediaItemsTableCreateCompanionBuilder,
          $$MediaItemsTableUpdateCompanionBuilder,
          (
            MediaItemData,
            BaseReferences<_$AppDatabase, $MediaItemsTable, MediaItemData>,
          ),
          MediaItemData,
          PrefetchHooks Function()
        > {
  $$MediaItemsTableTableManager(_$AppDatabase db, $MediaItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sourceId = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<String> relativePath = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> uri = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<String> codec = const Value.absent(),
                Value<int> playCount = const Value.absent(),
                Value<DateTime?> lastPlayedAt = const Value.absent(),
                Value<int> lastPositionMs = const Value.absent(),
                Value<double> completionRate = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isDisliked = const Value.absent(),
                Value<bool> isTrashed = const Value.absent(),
                Value<String> aiSummary = const Value.absent(),
                Value<String> aiTagsJson = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                Value<String?> posterUrl = const Value.absent(),
                Value<String> headersJson = const Value.absent(),
                Value<DateTime?> fileModifiedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaItemsCompanion(
                id: id,
                sourceId: sourceId,
                sourceType: sourceType,
                relativePath: relativePath,
                title: title,
                uri: uri,
                sizeBytes: sizeBytes,
                durationMs: durationMs,
                codec: codec,
                playCount: playCount,
                lastPlayedAt: lastPlayedAt,
                lastPositionMs: lastPositionMs,
                completionRate: completionRate,
                isFavorite: isFavorite,
                isDisliked: isDisliked,
                isTrashed: isTrashed,
                aiSummary: aiSummary,
                aiTagsJson: aiTagsJson,
                thumbnailPath: thumbnailPath,
                posterUrl: posterUrl,
                headersJson: headersJson,
                fileModifiedAt: fileModifiedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sourceId,
                required String sourceType,
                required String relativePath,
                required String title,
                required String uri,
                Value<int> sizeBytes = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<String> codec = const Value.absent(),
                Value<int> playCount = const Value.absent(),
                Value<DateTime?> lastPlayedAt = const Value.absent(),
                Value<int> lastPositionMs = const Value.absent(),
                Value<double> completionRate = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isDisliked = const Value.absent(),
                Value<bool> isTrashed = const Value.absent(),
                Value<String> aiSummary = const Value.absent(),
                Value<String> aiTagsJson = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                Value<String?> posterUrl = const Value.absent(),
                Value<String> headersJson = const Value.absent(),
                Value<DateTime?> fileModifiedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaItemsCompanion.insert(
                id: id,
                sourceId: sourceId,
                sourceType: sourceType,
                relativePath: relativePath,
                title: title,
                uri: uri,
                sizeBytes: sizeBytes,
                durationMs: durationMs,
                codec: codec,
                playCount: playCount,
                lastPlayedAt: lastPlayedAt,
                lastPositionMs: lastPositionMs,
                completionRate: completionRate,
                isFavorite: isFavorite,
                isDisliked: isDisliked,
                isTrashed: isTrashed,
                aiSummary: aiSummary,
                aiTagsJson: aiTagsJson,
                thumbnailPath: thumbnailPath,
                posterUrl: posterUrl,
                headersJson: headersJson,
                fileModifiedAt: fileModifiedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaItemsTable, MediaItemData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MediaItemsTable,
                    MediaItemData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MediaItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MediaItemsTable,
      MediaItemData,
      $$MediaItemsTableFilterComposer,
      $$MediaItemsTableOrderingComposer,
      $$MediaItemsTableAnnotationComposer,
      $$MediaItemsTableCreateCompanionBuilder,
      $$MediaItemsTableUpdateCompanionBuilder,
      (
        MediaItemData,
        BaseReferences<_$AppDatabase, $MediaItemsTable, MediaItemData>,
      ),
      MediaItemData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MediaSourcesTableTableManager get mediaSources =>
      $$MediaSourcesTableTableManager(_db, _db.mediaSources);
  $$MediaItemsTableTableManager get mediaItems =>
      $$MediaItemsTableTableManager(_db, _db.mediaItems);
}
