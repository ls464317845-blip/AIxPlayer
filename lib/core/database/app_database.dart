import 'dart:convert';

import 'package:drift/drift.dart';

import '../models/media_item.dart';
import '../models/source_config.dart';
import '../storage/media_stats_repository.dart';

part 'app_database.g.dart';

/// Persisted configured media sources (credentials are stored separately
/// in [CredentialVault], never in SQLite).
@DataClassName('MediaSourceData')
class MediaSources extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  TextColumn get host => text().withDefault(const Constant(''))();
  IntColumn get port => integer().withDefault(const Constant(445))();
  TextColumn get shareName => text().withDefault(const Constant(''))();
  TextColumn get rootPath => text()();
  TextColumn get username => text().withDefault(const Constant(''))();
  TextColumn get domain => text().withDefault(const Constant(''))();
  TextColumn get extraConfigJson => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// Persisted media items, playback statistics, `.swipe_trash` status,
/// and Phase 2 local-AI metadata.
@TableIndex(name: 'idx_media_items_source', columns: {#sourceId})
@TableIndex(name: 'idx_media_items_play_count', columns: {#playCount})
@TableIndex(name: 'idx_media_items_size_bytes', columns: {#sizeBytes})
@TableIndex(name: 'idx_media_items_favorite', columns: {#isFavorite})
@TableIndex(name: 'idx_media_items_disliked', columns: {#isDisliked})
@TableIndex(name: 'idx_media_items_trashed', columns: {#isTrashed})
@DataClassName('MediaItemData')
class MediaItems extends Table {
  TextColumn get id => text()();
  TextColumn get sourceId => text()();
  TextColumn get sourceType => text()();
  TextColumn get relativePath => text()();
  TextColumn get title => text()();
  TextColumn get uri => text()();
  IntColumn get sizeBytes => integer().withDefault(const Constant(0))();
  IntColumn get durationMs => integer().withDefault(const Constant(0))();
  TextColumn get codec => text().withDefault(const Constant(''))();
  IntColumn get playCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastPlayedAt => dateTime().nullable()();
  IntColumn get lastPositionMs => integer().withDefault(const Constant(0))();
  RealColumn get completionRate => real().withDefault(const Constant(0.0))();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  BoolColumn get isDisliked => boolean().withDefault(const Constant(false))();
  BoolColumn get isTrashed => boolean().withDefault(const Constant(false))();
  TextColumn get aiSummary => text().withDefault(const Constant(''))();
  TextColumn get aiTagsJson => text().withDefault(const Constant('[]'))();
  TextColumn get thumbnailPath => text().nullable()();
  TextColumn get posterUrl => text().nullable()();
  TextColumn get headersJson => text().withDefault(const Constant('{}'))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [MediaSources, MediaItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(mediaItems, mediaItems.isDisliked);
          }
          if (from < 3) {
            await m.addColumn(mediaSources, mediaSources.extraConfigJson);
            await m.addColumn(mediaItems, mediaItems.posterUrl);
            await m.addColumn(mediaItems, mediaItems.headersJson);
          }
        },
      );
}

/// Drift SQLite implementation of [MediaStatsRepository].
class DriftMediaStatsRepository implements MediaStatsRepository {
  DriftMediaStatsRepository(this._db);

  final AppDatabase _db;

  @override
  Future<void> upsertSource(SourceConfig config) async {
    await _db.into(_db.mediaSources).insertOnConflictUpdate(
          MediaSourcesCompanion(
            id: Value(config.id),
            name: Value(config.name),
            type: Value(config.type.name),
            host: Value(config.host),
            port: Value(config.port),
            shareName: Value(config.shareName),
            rootPath: Value(config.rootPath),
            username: Value(config.username),
            domain: Value(config.domain),
            extraConfigJson: Value(config.extraConfigJson),
            createdAt: Value(config.createdAt ?? DateTime.now()),
          ),
        );
  }

  @override
  Future<List<SourceConfig>> getSources() async {
    final rows = await (_db.select(_db.mediaSources)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
    return rows.map(_sourceFromRow).toList(growable: false);
  }

  @override
  Future<void> deleteSource(String sourceId) async {
    await _db.transaction(() async {
      await (_db.delete(_db.mediaItems)
            ..where((t) => t.sourceId.equals(sourceId)))
          .go();
      await (_db.delete(_db.mediaSources)..where((t) => t.id.equals(sourceId)))
          .go();
    });
  }

  @override
  Future<void> upsertDiscoveredItems(List<MediaItem> items) async {
    if (items.isEmpty) return;
    final now = DateTime.now();
    await _db.transaction(() async {
      for (final item in items) {
        final existing = await (_db.select(_db.mediaItems)
              ..where((t) => t.id.equals(item.id)))
            .getSingleOrNull();
        if (existing == null) {
          await _db.into(_db.mediaItems).insert(
                MediaItemsCompanion.insert(
                  id: item.id,
                  sourceId: item.sourceId,
                  sourceType: item.sourceType.name,
                  relativePath: item.relativePath,
                  title: item.title,
                  uri: item.uri,
                  sizeBytes: Value(item.sizeBytes),
                  durationMs: Value(item.durationMs),
                  codec: Value(item.codec),
                  playCount: Value(item.playCount),
                  lastPlayedAt: Value(item.lastPlayedAt),
                  lastPositionMs: Value(item.lastPositionMs),
                  completionRate: Value(item.completionRate),
                  isFavorite: Value(item.isFavorite),
                  isDisliked: Value(item.isDisliked),
                  isTrashed: Value(item.isTrashed),
                  aiSummary: Value(item.aiSummary),
                  aiTagsJson: Value(jsonEncode(item.tags)),
                  thumbnailPath: Value(item.thumbnailPath),
                  posterUrl: Value(item.posterUrl),
                  headersJson: Value(item.headersJson),
                  updatedAt: Value(item.updatedAt ?? now),
                ),
              );
        } else {
          // Preserve playback stats, favorite, disliked, trash status, and AI tags.
          await (_db.update(_db.mediaItems)..where((t) => t.id.equals(item.id)))
              .write(
            MediaItemsCompanion(
              title: Value(item.title),
              relativePath: Value(item.relativePath),
              uri: Value(existing.isTrashed ? existing.uri : item.uri),
              sizeBytes: Value(item.sizeBytes),
              durationMs: Value(
                item.durationMs > 0 ? item.durationMs : existing.durationMs,
              ),
              codec: Value(
                item.codec.isNotEmpty ? item.codec : existing.codec,
              ),
              aiSummary: Value(
                existing.aiSummary.isEmpty && item.aiSummary.isNotEmpty
                    ? item.aiSummary
                    : existing.aiSummary,
              ),
              aiTagsJson: Value(
                (_itemFromRow(existing).tags.isEmpty && item.tags.isNotEmpty)
                    ? jsonEncode(sanitizeMediaTags(item.tags))
                    : existing.aiTagsJson,
              ),
              thumbnailPath: Value(
                ((existing.thumbnailPath == null ||
                            existing.thumbnailPath!.isEmpty) &&
                        item.thumbnailPath != null &&
                        item.thumbnailPath!.isNotEmpty)
                    ? item.thumbnailPath
                    : existing.thumbnailPath,
              ),
              posterUrl: Value(
                (item.posterUrl != null && item.posterUrl!.isNotEmpty)
                    ? item.posterUrl
                    : existing.posterUrl,
              ),
              headersJson: Value(
                item.headersJson.isNotEmpty && item.headersJson != '{}'
                    ? item.headersJson
                    : existing.headersJson,
              ),
              updatedAt: Value(now),
            ),
          );
        }
      }
    });
  }

  @override
  Future<void> recordPlayback({
    required String itemId,
    required int positionMs,
    required double completionRate,
    bool incrementPlayCount = true,
  }) async {
    final existing = await (_db.select(_db.mediaItems)
          ..where((t) => t.id.equals(itemId)))
        .getSingleOrNull();
    if (existing == null) return;
    final clampedRate = completionRate.clamp(0.0, 1.0);
    final nextCompletion =
        clampedRate > existing.completionRate ? clampedRate : existing.completionRate;
    final now = DateTime.now();
    await (_db.update(_db.mediaItems)..where((t) => t.id.equals(itemId))).write(
      MediaItemsCompanion(
        playCount: Value(
          incrementPlayCount ? existing.playCount + 1 : existing.playCount,
        ),
        lastPlayedAt: Value(now),
        lastPositionMs: Value(positionMs),
        completionRate: Value(nextCompletion),
        updatedAt: Value(now),
      ),
    );
  }

  @override
  Future<void> setFavorite({
    required String itemId,
    required bool isFavorite,
  }) async {
    await (_db.update(_db.mediaItems)..where((t) => t.id.equals(itemId))).write(
      MediaItemsCompanion(
        isFavorite: Value(isFavorite),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> setDisliked({
    required String itemId,
    required bool isDisliked,
  }) async {
    await (_db.update(_db.mediaItems)..where((t) => t.id.equals(itemId))).write(
      MediaItemsCompanion(
        isDisliked: Value(isDisliked),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> setTrashed({
    required String itemId,
    required bool isTrashed,
    String? trashedUri,
  }) async {
    await (_db.update(_db.mediaItems)..where((t) => t.id.equals(itemId))).write(
      MediaItemsCompanion(
        isTrashed: Value(isTrashed),
        uri: trashedUri != null ? Value(trashedUri) : const Value.absent(),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> updateTags({
    required String itemId,
    required List<String> tags,
  }) async {
    final cleanTags = sanitizeMediaTags(tags);
    await (_db.update(_db.mediaItems)..where((t) => t.id.equals(itemId))).write(
      MediaItemsCompanion(
        aiTagsJson: Value(jsonEncode(cleanTags)),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<List<String>> getAllTags({
    String? sourceId,
    MediaSourceType? sourceType,
  }) async {
    final stmt = _db.select(_db.mediaItems)
      ..where((t) {
        Expression<bool> cond = t.isTrashed.equals(false);
        if (sourceId != null) {
          cond = cond & t.sourceId.equals(sourceId);
        }
        if (sourceType != null) {
          cond = cond & t.sourceType.equals(sourceType.name);
        }
        return cond;
      });
    final rows = await stmt.get();
    final tagSet = <String>{};
    for (final row in rows) {
      final item = _itemFromRow(row);
      for (final tag in item.tags) {
        final trimmed = tag.trim();
        if (trimmed.isNotEmpty) {
          tagSet.add(trimmed);
        }
      }
    }
    final list = tagSet.toList()
      ..sort((a, b) {
        final cmp = a.toLowerCase().compareTo(b.toLowerCase());
        return cmp != 0 ? cmp : a.compareTo(b);
      });
    return List<String>.unmodifiable(list);
  }

  @override
  Future<void> updateAiMetadata({
    required String itemId,
    required String summary,
    required List<String> tags,
  }) async {
    await (_db.update(_db.mediaItems)..where((t) => t.id.equals(itemId))).write(
      MediaItemsCompanion(
        aiSummary: Value(summary),
        aiTagsJson: Value(jsonEncode(tags)),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> updateThumbnailPath({
    required String itemId,
    required String thumbnailPath,
  }) async {
    await (_db.update(_db.mediaItems)..where((t) => t.id.equals(itemId))).write(
      MediaItemsCompanion(
        thumbnailPath: Value(thumbnailPath),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> removeItem(String itemId) async {
    await (_db.delete(_db.mediaItems)..where((t) => t.id.equals(itemId))).go();
  }

  @override
  Future<List<MediaItem>> queryLibrary({
    String? sourceId,
    MediaSourceType? sourceType,
    LibrarySort sort = LibrarySort.newestAdded,
    bool favoritesOnly = false,
    bool trashedOnly = false,
    bool dislikedOnly = false,
    bool excludeDisliked = false,
    List<String> filterTags = const [],
    TagMatchMode tagMatchMode = TagMatchMode.any,
    String? searchQuery,
  }) async {
    final stmt = _db.select(_db.mediaItems)
      ..where((t) {
        Expression<bool> cond = t.isTrashed.equals(trashedOnly);
        if (sourceId != null) {
          cond = cond & t.sourceId.equals(sourceId);
        }
        if (sourceType != null) {
          cond = cond & t.sourceType.equals(sourceType.name);
        }
        if (dislikedOnly) {
          cond = cond & t.isDisliked.equals(true);
        } else if (excludeDisliked) {
          cond = cond & t.isDisliked.equals(false);
        }
        if (favoritesOnly) {
          cond = cond & t.isFavorite.equals(true);
        }
        final q = searchQuery?.trim();
        if (q != null && q.isNotEmpty) {
          final pattern = '%$q%';
          cond = cond &
              (t.title.like(pattern) |
                  t.aiSummary.like(pattern) |
                  t.aiTagsJson.like(pattern));
        }
        return cond;
      })
      ..orderBy(_orderTermsFor(sort));

    final rows = await stmt.get();
    final items = rows.map(_itemFromRow);
    final normalizedFilterTags = sanitizeMediaTags(filterTags)
        .map((t) => t.toLowerCase())
        .toList(growable: false);
    if (normalizedFilterTags.isEmpty) {
      return items.toList(growable: false);
    }
    return items.where((item) {
      final itemTags = sanitizeMediaTags(item.tags)
          .map((t) => t.toLowerCase())
          .toSet();
      return switch (tagMatchMode) {
        TagMatchMode.any =>
          normalizedFilterTags.any((t) => itemTags.contains(t)),
        TagMatchMode.all =>
          normalizedFilterTags.every((t) => itemTags.contains(t)),
      };
    }).toList(growable: false);
  }

  @override
  Future<List<MediaItem>> findColdItems({
    required DateTime cutoff,
    int maxPlayCount = 0,
    int minSizeBytes = 0,
  }) async {
    final stmt = _db.select(_db.mediaItems)
      ..where((t) {
        final notTrashed = t.isTrashed.equals(false);
        final minSize = t.sizeBytes.isBiggerOrEqualValue(minSizeBytes);
        final lowPlays = t.playCount.isSmallerOrEqualValue(maxPlayCount);
        final stale =
            t.lastPlayedAt.isNull() | t.lastPlayedAt.isSmallerThanValue(cutoff);
        return notTrashed & minSize & (lowPlays | stale);
      })
      ..orderBy([(t) => OrderingTerm.desc(t.sizeBytes)]);

    final rows = await stmt.get();
    return rows.map(_itemFromRow).toList(growable: false);
  }

  List<OrderingTerm Function($MediaItemsTable)> _orderTermsFor(
    LibrarySort sort,
  ) {
    switch (sort) {
      case LibrarySort.newestAdded:
        return [(t) => OrderingTerm.desc(t.updatedAt)];
      case LibrarySort.nameAsc:
        return [(t) => OrderingTerm.asc(t.title)];
      case LibrarySort.sizeDesc:
        return [(t) => OrderingTerm.desc(t.sizeBytes)];
      case LibrarySort.playCountAsc:
        return [
          (t) => OrderingTerm.asc(t.playCount),
          (t) => OrderingTerm.desc(t.sizeBytes),
        ];
      case LibrarySort.playCountDesc:
        return [(t) => OrderingTerm.desc(t.playCount)];
      case LibrarySort.lastPlayedDesc:
        return [(t) => OrderingTerm.desc(t.lastPlayedAt)];
      case LibrarySort.coldLargeFirst:
        return [
          (t) => OrderingTerm.asc(t.playCount),
          (t) => OrderingTerm.desc(t.sizeBytes),
        ];
    }
  }

  SourceConfig _sourceFromRow(MediaSourceData row) {
    return SourceConfig(
      id: row.id,
      name: row.name,
      type: MediaSourceType.values.firstWhere(
        (e) => e.name == row.type,
        orElse: () => MediaSourceType.local,
      ),
      host: row.host,
      port: row.port,
      shareName: row.shareName,
      rootPath: row.rootPath,
      username: row.username,
      domain: row.domain,
      extraConfigJson: row.extraConfigJson,
      createdAt: row.createdAt,
    );
  }

  MediaItem _itemFromRow(MediaItemData row) {
    List<String> parsedTags = const [];
    try {
      final decoded = jsonDecode(row.aiTagsJson);
      if (decoded is List) {
        parsedTags = decoded.map((e) => e.toString()).toList(growable: false);
      }
    } catch (_) {
      parsedTags = const [];
    }
    return MediaItem(
      id: row.id,
      sourceId: row.sourceId,
      sourceType: MediaSourceType.values.firstWhere(
        (e) => e.name == row.sourceType,
        orElse: () => MediaSourceType.local,
      ),
      relativePath: row.relativePath,
      title: row.title,
      uri: row.uri,
      sizeBytes: row.sizeBytes,
      durationMs: row.durationMs,
      codec: row.codec,
      playCount: row.playCount,
      lastPlayedAt: row.lastPlayedAt,
      lastPositionMs: row.lastPositionMs,
      completionRate: row.completionRate,
      isFavorite: row.isFavorite,
      isDisliked: row.isDisliked,
      isTrashed: row.isTrashed,
      aiSummary: row.aiSummary,
      tags: parsedTags,
      thumbnailPath: row.thumbnailPath,
      posterUrl: row.posterUrl,
      headersJson: row.headersJson,
      updatedAt: row.updatedAt,
    );
  }

  @override
  Future<Map<String, int>> getTagUsageCounts({
    String? sourceId,
    MediaSourceType? sourceType,
  }) async {
    final stmt = _db.select(_db.mediaItems)
      ..where((t) {
        Expression<bool> cond = t.isTrashed.equals(false);
        if (sourceId != null) {
          cond = cond & t.sourceId.equals(sourceId);
        }
        if (sourceType != null) {
          cond = cond & t.sourceType.equals(sourceType.name);
        }
        return cond;
      });
    final rows = await stmt.get();
    final counts = <String, int>{};
    for (final row in rows) {
      final item = _itemFromRow(row);
      for (final tag in sanitizeMediaTags(item.tags)) {
        counts[tag] = (counts[tag] ?? 0) + 1;
      }
    }
    return counts;
  }

  @override
  Future<void> renameTagGlobally({
    required String oldTag,
    required String newTag,
  }) async {
    await mergeTagsGlobally(sourceTags: [oldTag], targetTag: newTag);
  }

  @override
  Future<void> mergeTagsGlobally({
    required List<String> sourceTags,
    required String targetTag,
  }) async {
    final cleanedTarget = sanitizeMediaTags([targetTag]);
    if (cleanedTarget.isEmpty) return;
    final target = cleanedTarget.first;
    final sourceLower = sourceTags
        .map((e) => e.trim().toLowerCase())
        .where((e) => e.isNotEmpty)
        .toSet();
    if (sourceLower.isEmpty) return;

    final rows = await _db.select(_db.mediaItems).get();
    final now = DateTime.now();
    await _db.transaction(() async {
      for (final row in rows) {
        final item = _itemFromRow(row);
        var changed = false;
        final nextTags = <String>[];
        for (final tag in item.tags) {
          if (sourceLower.contains(tag.trim().toLowerCase())) {
            nextTags.add(target);
            changed = true;
          } else {
            nextTags.add(tag);
          }
        }
        if (!changed) continue;
        final sanitized = sanitizeMediaTags(nextTags);
        await (_db.update(_db.mediaItems)..where((t) => t.id.equals(row.id)))
            .write(
          MediaItemsCompanion(
            aiTagsJson: Value(jsonEncode(sanitized)),
            updatedAt: Value(now),
          ),
        );
      }
    });
  }

  @override
  Future<void> deleteTagGlobally(String tag) async {
    final targetLower = tag.trim().toLowerCase();
    if (targetLower.isEmpty) return;
    final rows = await _db.select(_db.mediaItems).get();
    final now = DateTime.now();
    await _db.transaction(() async {
      for (final row in rows) {
        final item = _itemFromRow(row);
        final filtered = item.tags
            .where((t) => t.trim().toLowerCase() != targetLower)
            .toList(growable: false);
        if (filtered.length == item.tags.length) continue;
        await (_db.update(_db.mediaItems)..where((t) => t.id.equals(row.id)))
            .write(
          MediaItemsCompanion(
            aiTagsJson: Value(jsonEncode(filtered)),
            updatedAt: Value(now),
          ),
        );
      }
    });
  }
}
