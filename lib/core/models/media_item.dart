import 'dart:convert';

/// Supported storage backends for a media item.
enum MediaSourceType {
  local,
  smb,
  webdav,
  nfs,
  remoteFeed,
  script,
}

extension MediaSourceTypeX on MediaSourceType {
  /// Whether this backend fetches media over the network rather than local disk.
  bool get isNetworkSource => this != MediaSourceType.local;

  /// Whether this backend is strictly read-only (no remote trash/delete).
  bool get isReadOnly =>
      this == MediaSourceType.remoteFeed || this == MediaSourceType.script;
}

/// Sorting options for the media library waterfall view.
enum LibrarySort {
  newestAdded,
  oldestAdded,
  nameAsc,
  nameDesc,
  sizeDesc,
  sizeAsc,
  durationDesc,
  durationAsc,
  playCountAsc,
  playCountDesc,
  lastPlayedDesc,
  coldLargeFirst,
}

/// Matching strategy when filtering media items by multiple tags.
enum TagMatchMode {
  any,
  all,
}

/// Core domain model representing a playable video, its local usage stats,
/// trash status, and Phase 2 local-AI metadata.
class MediaItem {
  const MediaItem({
    required this.id,
    required this.sourceId,
    required this.sourceType,
    required this.relativePath,
    required this.title,
    required this.uri,
    this.sizeBytes = 0,
    this.durationMs = 0,
    this.codec = '',
    this.playCount = 0,
    this.lastPlayedAt,
    this.lastPositionMs = 0,
    this.completionRate = 0.0,
    this.isFavorite = false,
    this.isDisliked = false,
    this.isTrashed = false,
    this.aiSummary = '',
    this.tags = const [],
    this.thumbnailPath,
    this.posterUrl,
    this.headersJson = '{}',
    this.fileModifiedAt,
    this.updatedAt,
  });

  final String id;
  final String sourceId;
  final MediaSourceType sourceType;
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
  final List<String> tags;
  final String? thumbnailPath;
  final String? posterUrl;
  final String headersJson;
  final DateTime? fileModifiedAt;
  final DateTime? updatedAt;

  /// Decoded HTTP headers (e.g. `Referer`, `User-Agent`) for remote playback.
  Map<String, String> get httpHeaders {
    if (headersJson.isEmpty || headersJson == '{}') return const {};
    try {
      final decoded = jsonDecode(headersJson);
      if (decoded is Map) {
        return decoded.map(
          (k, v) => MapEntry(k.toString(), v?.toString() ?? ''),
        )..removeWhere((k, v) => k.isEmpty || v.isEmpty);
      }
    } catch (_) {}
    return const {};
  }

  MediaItem copyWith({
    String? id,
    String? sourceId,
    MediaSourceType? sourceType,
    String? relativePath,
    String? title,
    String? uri,
    int? sizeBytes,
    int? durationMs,
    String? codec,
    int? playCount,
    DateTime? lastPlayedAt,
    int? lastPositionMs,
    double? completionRate,
    bool? isFavorite,
    bool? isDisliked,
    bool? isTrashed,
    String? aiSummary,
    List<String>? tags,
    String? thumbnailPath,
    String? posterUrl,
    String? headersJson,
    DateTime? fileModifiedAt,
    DateTime? updatedAt,
  }) {
    return MediaItem(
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
      tags: tags ?? this.tags,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      posterUrl: posterUrl ?? this.posterUrl,
      headersJson: headersJson ?? this.headersJson,
      fileModifiedAt: fileModifiedAt ?? this.fileModifiedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// Deduplicates [MediaSourceType.local] items that point to the same physical
/// file [MediaItem.uri] across overlapping local sources (e.g. `mediastore://all`
/// and a custom subfolder source such as `DCIM`), preserving non-local items
/// and original list ordering while keeping the richest metadata record.
List<MediaItem> deduplicateLocalMediaItems(List<MediaItem> items) {
  if (items.length <= 1) return items;

  final result = <MediaItem>[];
  final seenLocalIndexByUri = <String, int>{};

  for (final item in items) {
    if (item.sourceType != MediaSourceType.local) {
      result.add(item);
      continue;
    }
    final normalizedUri = item.uri.trim().replaceAll('\\', '/');
    if (normalizedUri.isEmpty) {
      result.add(item);
      continue;
    }

    final existingIdx = seenLocalIndexByUri[normalizedUri];
    if (existingIdx == null) {
      seenLocalIndexByUri[normalizedUri] = result.length;
      result.add(item);
    } else if (_localItemRichnessScore(item) >
        _localItemRichnessScore(result[existingIdx])) {
      result[existingIdx] = item;
    }
  }

  return result;
}

int _localItemRichnessScore(MediaItem item) {
  var score = 0;
  if (item.isFavorite) score += 1000;
  if (item.aiSummary.trim().isNotEmpty) score += 200;
  score += item.tags.length * 50;
  score += item.playCount * 10;
  score += (item.completionRate * 100).round();
  // Prefer deeper root-relative paths (e.g. `DCIM/Camera/x.mp4` from full
  // device library over `Camera/x.mp4` from a subfolder source) on ties.
  score += item.relativePath.replaceAll('\\', '/').split('/').length;
  return score;
}
