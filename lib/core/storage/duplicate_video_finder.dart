import '../models/media_item.dart';
import 'local_file_fingerprint.dart';

enum DuplicateConfidence {
  /// Same file size AND (same filename OR identical local head+tail sample).
  exact,

  /// Normalized title matches (e.g. different resolution/remux or `(1)` copy).
  suspected,
}

class DuplicateVideoGroup {
  const DuplicateVideoGroup({
    required this.id,
    required this.confidence,
    required this.reason,
    required this.items,
    required this.recommendedKeepId,
  });

  final String id;
  final DuplicateConfidence confidence;
  final String reason;
  final List<MediaItem> items;
  final String recommendedKeepId;

  int get reclaimableBytes {
    var sum = 0;
    for (final item in items) {
      if (item.id != recommendedKeepId) {
        sum += item.sizeBytes;
      }
    }
    return sum;
  }
}

/// Detects both exact duplicate files and suspected duplicate titles across
/// a list of [MediaItem]s.
class DuplicateVideoFinder {
  /// Picks the best copy to preserve in a duplicate group:
  /// 1. Favorited items first
  /// 2. Higher play count & completion rate
  /// 3. Local copy over remote copy (or larger/higher-quality copy for suspected)
  static String pickRecommendedKeeper(
    List<MediaItem> group, {
    required DuplicateConfidence confidence,
  }) {
    if (group.isEmpty) return '';
    final sorted = [...group]..sort((a, b) {
        if (a.isFavorite != b.isFavorite) {
          return a.isFavorite ? -1 : 1;
        }
        final playCmp = b.playCount.compareTo(a.playCount);
        if (playCmp != 0) return playCmp;
        final compCmp = b.completionRate.compareTo(a.completionRate);
        if (compCmp != 0) return compCmp;
        if (confidence == DuplicateConfidence.suspected) {
          final sizeCmp = b.sizeBytes.compareTo(a.sizeBytes);
          if (sizeCmp != 0) return sizeCmp;
        }
        if (a.sourceType != b.sourceType) {
          return a.sourceType == MediaSourceType.local ? -1 : 1;
        }
        return b.id.compareTo(a.id);
      });
    return sorted.first.id;
  }

  /// Normalizes a video title/filename by removing extension, copy suffixes
  /// like `(1)` / `- 副本`, and resolution/codec tags (`1080p`, `4K`, `x265`).
  static String normalizeTitleForCompare(String raw) {
    var s = raw.trim().toLowerCase();
    // Strip extension
    s = s.replaceFirst(RegExp(r'\.[a-z0-9]{2,5}$'), '');
    // Strip bracketed tags like [1080p], (2024), 【高清】
    s = s.replaceAll(RegExp(r'[\[\(【（][^\]\)】）]{1,24}[\]\)】）]'), ' ');
    // Strip common copy/resolution/codec tokens
    s = s.replaceAll(
      RegExp(
        r'\b(4k|2160p|1080p|720p|480p|x264|x265|hevc|h264|h265|aac|hdr|remux|bluray|web-dl|copy)\b',
      ),
      ' ',
    );
    s = s.replaceAll(RegExp(r'[-_\s]+副本\d*'), ' ');
    s = s.replaceAll(RegExp(r'[\s._\-]+'), ' ').trim();
    return s;
  }

  static Future<List<DuplicateVideoGroup>> findDuplicates(
    List<MediaItem> allItems, {
    bool readLocalFingerprints = true,
  }) async {
    final activeItems =
        allItems.where((e) => !e.isTrashed).toList(growable: false);
    if (activeItems.length < 2) return const [];

    final groups = <DuplicateVideoGroup>[];
    final claimedInExact = <String>{};

    // 1. Exact duplicate pass: group by sizeBytes (> 0)
    final bySize = <int, List<MediaItem>>{};
    for (final item in activeItems) {
      if (item.sizeBytes <= 0) continue;
      bySize.putIfAbsent(item.sizeBytes, () => []).add(item);
    }

    for (final entry in bySize.entries) {
      final bucket = entry.value;
      if (bucket.length < 2) continue;

      final subGroups = <String, List<MediaItem>>{};
      for (final item in bucket) {
        String? fp;
        if (readLocalFingerprints && item.sourceType == MediaSourceType.local) {
          fp = await computeLocalHeadTailFingerprint(item.uri);
        }
        final baseName = item.title
            .trim()
            .toLowerCase()
            .replaceFirst(RegExp(r'\s*\(\d+\)(?=\.[^.]+$)'), '');
        final key = fp != null ? 'fp_$fp' : 'name_$baseName';
        subGroups.putIfAbsent(key, () => []).add(item);
      }

      for (final sub in subGroups.entries) {
        if (sub.value.length < 2) continue;
        final keeper = pickRecommendedKeeper(
          sub.value,
          confidence: DuplicateConfidence.exact,
        );
        for (final item in sub.value) {
          claimedInExact.add(item.id);
        }
        groups.add(
          DuplicateVideoGroup(
            id: 'exact_${entry.key}_${sub.key}',
            confidence: DuplicateConfidence.exact,
            reason: sub.key.startsWith('fp_')
                ? '大小与头尾指纹完全一致'
                : '文件大小与名称完全一致',
            items: List<MediaItem>.unmodifiable(sub.value),
            recommendedKeepId: keeper,
          ),
        );
      }
    }

    // 2. Suspected duplicate pass: normalized title match for remaining items
    final byNormTitle = <String, List<MediaItem>>{};
    for (final item in activeItems) {
      if (claimedInExact.contains(item.id)) continue;
      final norm = normalizeTitleForCompare(item.title);
      if (norm.length < 2) continue;
      byNormTitle.putIfAbsent(norm, () => []).add(item);
    }

    for (final entry in byNormTitle.entries) {
      if (entry.value.length < 2) continue;
      final keeper = pickRecommendedKeeper(
        entry.value,
        confidence: DuplicateConfidence.suspected,
      );
      groups.add(
        DuplicateVideoGroup(
          id: 'suspected_${entry.key}',
          confidence: DuplicateConfidence.suspected,
          reason: '标准化片名相同（可能为不同清晰度或副本）',
          items: List<MediaItem>.unmodifiable(entry.value),
          recommendedKeepId: keeper,
        ),
      );
    }

    // Sort: exact groups first, then largest reclaimable space first
    groups.sort((a, b) {
      if (a.confidence != b.confidence) {
        return a.confidence == DuplicateConfidence.exact ? -1 : 1;
      }
      return b.reclaimableBytes.compareTo(a.reclaimableBytes);
    });

    return List<DuplicateVideoGroup>.unmodifiable(groups);
  }
}
