import '../models/media_item.dart';
import '../models/source_config.dart';
import '../sources/media_source.dart';
import 'media_stats_repository.dart';

/// In-memory [MediaStatsRepository] used for Web preview and deterministic tests.
class InMemoryMediaStatsRepository implements MediaStatsRepository {
  final Map<String, SourceConfig> _sources = {};
  final Map<String, MediaItem> _items = {};

  @override
  Future<void> upsertSource(SourceConfig config) async {
    _sources[config.id] = config.copyWith(
      createdAt: config.createdAt ?? DateTime.now(),
    );
  }

  @override
  Future<List<SourceConfig>> getSources() async {
    return _sources.values.toList(growable: false);
  }

  @override
  Future<void> deleteSource(String sourceId) async {
    _sources.remove(sourceId);
    _items.removeWhere((_, item) => item.sourceId == sourceId);
  }

  @override
  Future<void> upsertDiscoveredItems(List<MediaItem> items) async {
    final now = DateTime.now();
    for (final item in items) {
      final existing = _items[item.id];
      if (existing == null) {
        _items[item.id] = item.copyWith(
          fileModifiedAt: item.fileModifiedAt ?? item.updatedAt ?? now,
          updatedAt: item.updatedAt ?? now,
        );
      } else {
        _items[item.id] = existing.copyWith(
          title: item.title,
          uri: item.uri,
          relativePath: item.relativePath,
          sizeBytes: item.sizeBytes,
          durationMs:
              item.durationMs > 0 ? item.durationMs : existing.durationMs,
          codec: item.codec.isNotEmpty ? item.codec : existing.codec,
          aiSummary: existing.aiSummary.isEmpty && item.aiSummary.isNotEmpty
              ? item.aiSummary
              : existing.aiSummary,
          tags: existing.tags.isEmpty && item.tags.isNotEmpty
              ? sanitizeMediaTags(item.tags)
              : existing.tags,
          thumbnailPath: ((existing.thumbnailPath == null ||
                      existing.thumbnailPath!.isEmpty) &&
                  item.thumbnailPath != null &&
                  item.thumbnailPath!.isNotEmpty)
              ? item.thumbnailPath
              : existing.thumbnailPath,
          fileModifiedAt: item.fileModifiedAt ?? existing.fileModifiedAt,
          updatedAt: now,
        );
      }
    }
  }

  @override
  Future<void> recordPlayback({
    required String itemId,
    required int positionMs,
    required double completionRate,
    bool incrementPlayCount = true,
  }) async {
    final existing = _items[itemId];
    if (existing == null) return;
    final clampedRate = completionRate.clamp(0.0, 1.0);
    _items[itemId] = existing.copyWith(
      playCount: incrementPlayCount ? existing.playCount + 1 : existing.playCount,
      lastPlayedAt: DateTime.now(),
      lastPositionMs: positionMs,
      completionRate: clampedRate > existing.completionRate
          ? clampedRate
          : existing.completionRate,
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> setFavorite({
    required String itemId,
    required bool isFavorite,
  }) async {
    final existing = _items[itemId];
    if (existing == null) return;
    _items[itemId] = existing.copyWith(
      isFavorite: isFavorite,
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> setDisliked({
    required String itemId,
    required bool isDisliked,
  }) async {
    final existing = _items[itemId];
    if (existing == null) return;
    _items[itemId] = existing.copyWith(
      isDisliked: isDisliked,
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> setTrashed({
    required String itemId,
    required bool isTrashed,
    String? trashedUri,
  }) async {
    final existing = _items[itemId];
    if (existing == null) return;
    _items[itemId] = existing.copyWith(
      isTrashed: isTrashed,
      uri: trashedUri ?? existing.uri,
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> updateTags({
    required String itemId,
    required List<String> tags,
  }) async {
    final existing = _items[itemId];
    if (existing == null) return;
    _items[itemId] = existing.copyWith(
      tags: sanitizeMediaTags(tags),
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<List<String>> getAllTags({
    String? sourceId,
    MediaSourceType? sourceType,
  }) async {
    final tagSet = <String>{};
    for (final item in _items.values) {
      if (item.isTrashed) continue;
      if (sourceId != null && item.sourceId != sourceId) continue;
      if (sourceType != null && item.sourceType != sourceType) continue;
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
    final existing = _items[itemId];
    if (existing == null) return;
    _items[itemId] = existing.copyWith(
      aiSummary: summary,
      tags: List<String>.unmodifiable(tags),
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> updateThumbnailPath({
    required String itemId,
    required String thumbnailPath,
  }) async {
    final existing = _items[itemId];
    if (existing == null) return;
    _items[itemId] = existing.copyWith(
      thumbnailPath: thumbnailPath,
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> removeItem(String itemId) async {
    _items.remove(itemId);
  }

  @override
  Future<MediaItem> migrateMovedItem({
    required MediaItem oldItem,
    required String newRelativePath,
    required String newUri,
    required String newTitle,
  }) async {
    final normRel = newRelativePath.replaceAll('\\', '/');
    final newId = computeMediaId(oldItem.sourceId, normRel);
    final meta = _items[oldItem.id] ?? oldItem;
    final migrated = meta.copyWith(
      id: newId,
      relativePath: normRel,
      uri: newUri,
      title: newTitle,
      updatedAt: DateTime.now(),
    );
    if (newId != oldItem.id) {
      _items.remove(oldItem.id);
    }
    _items[newId] = migrated;
    return migrated;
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
    final query = searchQuery?.trim().toLowerCase() ?? '';
    final normalizedFilterTags = sanitizeMediaTags(filterTags)
        .map((t) => t.toLowerCase())
        .toList(growable: false);
    final list = _items.values.where((item) {
      if (sourceId != null && item.sourceId != sourceId) return false;
      if (sourceType != null && item.sourceType != sourceType) return false;
      if (trashedOnly != item.isTrashed) return false;
      if (dislikedOnly) {
        if (!item.isDisliked) return false;
      } else if (excludeDisliked && item.isDisliked) {
        return false;
      }
      if (favoritesOnly && !item.isFavorite) return false;
      if (normalizedFilterTags.isNotEmpty) {
        final itemTags = sanitizeMediaTags(item.tags)
            .map((t) => t.toLowerCase())
            .toSet();
        final matches = switch (tagMatchMode) {
          TagMatchMode.any =>
            normalizedFilterTags.any((t) => itemTags.contains(t)),
          TagMatchMode.all =>
            normalizedFilterTags.every((t) => itemTags.contains(t)),
        };
        if (!matches) return false;
      }
      if (query.isNotEmpty) {
        final inTitle = item.title.toLowerCase().contains(query);
        final inSummary = item.aiSummary.toLowerCase().contains(query);
        final inTags = item.tags.any((t) => t.toLowerCase().contains(query));
        if (!inTitle && !inSummary && !inTags) return false;
      }
      return true;
    }).toList();

    list.sort((a, b) => _compareItems(a, b, sort));
    return list;
  }

  @override
  Future<List<MediaItem>> findColdItems({
    required DateTime cutoff,
    int maxPlayCount = 0,
    int minSizeBytes = 0,
  }) async {
    final list = _items.values.where((item) {
      if (item.isTrashed) return false;
      if (item.sizeBytes < minSizeBytes) return false;
      final lowPlays = item.playCount <= maxPlayCount;
      final stale = item.lastPlayedAt == null || item.lastPlayedAt!.isBefore(cutoff);
      return lowPlays || stale;
    }).toList();

    list.sort((a, b) => b.sizeBytes.compareTo(a.sizeBytes));
    return list;
  }

  int _compareItems(MediaItem a, MediaItem b, LibrarySort sort) {
    switch (sort) {
      case LibrarySort.newestAdded:
        final aTime = a.fileModifiedAt ??
            a.updatedAt ??
            DateTime.fromMillisecondsSinceEpoch(0);
        final bTime = b.fileModifiedAt ??
            b.updatedAt ??
            DateTime.fromMillisecondsSinceEpoch(0);
        final cmp = bTime.compareTo(aTime);
        return cmp != 0 ? cmp : b.id.compareTo(a.id);
      case LibrarySort.oldestAdded:
        final aTime = a.fileModifiedAt ??
            a.updatedAt ??
            DateTime.fromMillisecondsSinceEpoch(0);
        final bTime = b.fileModifiedAt ??
            b.updatedAt ??
            DateTime.fromMillisecondsSinceEpoch(0);
        final cmp = aTime.compareTo(bTime);
        return cmp != 0 ? cmp : a.id.compareTo(b.id);
      case LibrarySort.nameAsc:
        return a.title.toLowerCase().compareTo(b.title.toLowerCase());
      case LibrarySort.nameDesc:
        return b.title.toLowerCase().compareTo(a.title.toLowerCase());
      case LibrarySort.sizeDesc:
        return b.sizeBytes.compareTo(a.sizeBytes);
      case LibrarySort.sizeAsc:
        return a.sizeBytes.compareTo(b.sizeBytes);
      case LibrarySort.durationDesc:
        return b.durationMs.compareTo(a.durationMs);
      case LibrarySort.durationAsc:
        return a.durationMs.compareTo(b.durationMs);
      case LibrarySort.playCountAsc:
        return a.playCount.compareTo(b.playCount);
      case LibrarySort.playCountDesc:
        return b.playCount.compareTo(a.playCount);
      case LibrarySort.lastPlayedDesc:
        final aTime = a.lastPlayedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bTime = b.lastPlayedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bTime.compareTo(aTime);
      case LibrarySort.coldLargeFirst:
        final playCmp = a.playCount.compareTo(b.playCount);
        if (playCmp != 0) return playCmp;
        return b.sizeBytes.compareTo(a.sizeBytes);
    }
  }

  @override
  Future<Map<String, int>> getTagUsageCounts({
    String? sourceId,
    MediaSourceType? sourceType,
  }) async {
    final counts = <String, int>{};
    for (final item in _items.values) {
      if (item.isTrashed) continue;
      if (sourceId != null && item.sourceId != sourceId) continue;
      if (sourceType != null && item.sourceType != sourceType) continue;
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

    final now = DateTime.now();
    for (final entry in _items.entries.toList()) {
      final item = entry.value;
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
      _items[entry.key] = item.copyWith(
        tags: sanitizeMediaTags(nextTags),
        updatedAt: now,
      );
    }
  }

  @override
  Future<void> deleteTagGlobally(String tag) async {
    final targetLower = tag.trim().toLowerCase();
    if (targetLower.isEmpty) return;
    final now = DateTime.now();
    for (final entry in _items.entries.toList()) {
      final item = entry.value;
      final filtered = item.tags
          .where((t) => t.trim().toLowerCase() != targetLower)
          .toList(growable: false);
      if (filtered.length == item.tags.length) continue;
      _items[entry.key] = item.copyWith(
        tags: filtered,
        updatedAt: now,
      );
    }
  }
}
