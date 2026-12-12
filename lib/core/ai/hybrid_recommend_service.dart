import 'dart:convert';
import 'dart:math';

import '../models/media_item.dart';
import '../privacy/credential_vault.dart';
import 'local_llm_client.dart';

/// Single AI-curated recommendation entry persisted in the local 24h cache.
class AiRecommendEntry {
  const AiRecommendEntry({
    required this.itemId,
    required this.reason,
    required this.boost,
  });

  final String itemId;
  final String reason;
  final double boost;

  Map<String, dynamic> toJson() => {
        'id': itemId,
        'reason': reason,
        'boost': boost,
      };

  factory AiRecommendEntry.fromJson(Map<String, dynamic> json) {
    return AiRecommendEntry(
      itemId: (json['id'] ?? '').toString(),
      reason: (json['reason'] ?? '').toString(),
      boost: (json['boost'] as num?)?.toDouble() ?? 2.0,
    );
  }
}

/// Locally persisted AI recommendation pool with a TTL (default 24 hours)
/// to avoid redundant LLM token usage.
class CachedAiRecommendations {
  const CachedAiRecommendations({
    required this.generatedAt,
    required this.entries,
  });

  static const Duration defaultTtl = Duration(hours: 24);

  final DateTime generatedAt;
  final Map<String, AiRecommendEntry> entries;

  bool isExpired({Duration ttl = defaultTtl, DateTime? now}) {
    final current = now ?? DateTime.now();
    return current.difference(generatedAt) >= ttl;
  }

  String toJsonString() => jsonEncode({
        'generatedAt': generatedAt.toIso8601String(),
        'entries': entries.values.map((e) => e.toJson()).toList(growable: false),
      });

  static CachedAiRecommendations? fromJsonString(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final ts = DateTime.tryParse((decoded['generatedAt'] ?? '').toString());
      if (ts == null) return null;
      final list = decoded['entries'] as List<dynamic>? ?? const [];
      final map = <String, AiRecommendEntry>{};
      for (final item in list) {
        if (item is! Map<String, dynamic>) continue;
        final entry = AiRecommendEntry.fromJson(item);
        if (entry.itemId.isNotEmpty) {
          map[entry.itemId] = entry;
        }
      }
      return CachedAiRecommendations(generatedAt: ts, entries: map);
    } catch (_) {
      return null;
    }
  }
}

/// Hybrid recommendation engine combining:
/// 1. Real-time zero-token local scoring (tag affinity, completion rate,
///    favorites, freshness/unseen boost, disliked penalty).
/// 2. 24-hour locally cached AI recommendation picks & concise reasons.
class HybridRecommendService {
  HybridRecommendService({
    required this.llmClient,
    required this.vault,
  });

  static const String _cachePrefKey = 'ai_recommend_cache_json';

  final LocalLlmClient llmClient;
  final CredentialVault vault;

  /// Computes per-tag affinity weights from user playback & favorite history.
  static Map<String, double> computeTagAffinity(List<MediaItem> items) {
    final scores = <String, double>{};
    for (final item in items) {
      final weight = item.playCount * (0.4 + item.completionRate) +
          (item.isFavorite ? 3.0 : 0.0) -
          (item.isDisliked ? 3.0 : 0.0);
      if (weight == 0) continue;
      for (final tag in item.tags) {
        final key = tag.trim().toLowerCase();
        if (key.isEmpty) continue;
        scores[key] = (scores[key] ?? 0.0) + weight;
      }
    }
    return scores;
  }

  /// Sorts [items] using the hybrid local + cached AI recommendation score.
  static List<MediaItem> sortRecommended(
    List<MediaItem> items, {
    CachedAiRecommendations? aiCache,
    Random? rng,
  }) {
    if (items.length <= 1) return List<MediaItem>.from(items);
    final random = rng ?? Random();
    final tagAffinity = computeTagAffinity(items);
    final maxTagScore = tagAffinity.values.isEmpty
        ? 1.0
        : tagAffinity.values.reduce((a, b) => a > b ? a : b).clamp(1.0, 999.0);

    final scored = <({MediaItem item, double score})>[];
    for (final item in items) {
      var tagBoost = 0.0;
      for (final tag in item.tags) {
        final raw = tagAffinity[tag.trim().toLowerCase()] ?? 0.0;
        if (raw > 0) {
          tagBoost += (raw / maxTagScore) * 2.5;
        }
      }
      tagBoost = tagBoost.clamp(0.0, 5.0);

      final favScore = item.isFavorite ? 2.5 : 0.0;
      final completionScore = item.completionRate * 2.0;
      final freshnessScore = item.playCount == 0
          ? 1.8
          : (item.playCount <= 2 ? 0.8 : 0.0);
      final dislikePenalty = item.isDisliked ? -12.0 : 0.0;
      final aiBoost = aiCache?.entries[item.id]?.boost ?? 0.0;
      final jitter = random.nextDouble() * 0.8;

      final total = tagBoost +
          favScore +
          completionScore +
          freshnessScore +
          dislikePenalty +
          aiBoost +
          jitter;
      scored.add((item: item, score: total));
    }

    scored.sort((a, b) => b.score.compareTo(a.score));
    return scored.map((e) => e.item).toList(growable: false);
  }

  Future<CachedAiRecommendations?> readCache() async {
    try {
      final raw = await vault.readAppPref(_cachePrefKey);
      return CachedAiRecommendations.fromJsonString(raw);
    } catch (_) {
      return null;
    }
  }

  /// Returns cached AI picks if fresh (< 24h) and `!force`, otherwise queries
  /// the LLM once with a compact candidate slice and caches the result.
  Future<CachedAiRecommendations?> getOrRefreshAiRecommendations({
    required List<MediaItem> libraryItems,
    required LocalLlmConfig llmConfig,
    bool force = false,
  }) async {
    final existing = await readCache();
    if (!force && existing != null && !existing.isExpired()) {
      return existing;
    }
    if (llmConfig.baseUrl.trim().isEmpty ||
        llmConfig.modelName.trim().isEmpty ||
        libraryItems.isEmpty) {
      return existing;
    }

    final affinity = computeTagAffinity(libraryItems);
    final topTags = affinity.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final candidates = libraryItems
        .where((e) => !e.isTrashed && !e.isDisliked)
        .toList()
      ..sort((a, b) {
        // Prioritize unseen/low-play items with metadata so AI discovers gems
        final aMeta = (a.tags.isNotEmpty || a.aiSummary.isNotEmpty) ? 0 : 1;
        final bMeta = (b.tags.isNotEmpty || b.aiSummary.isNotEmpty) ? 0 : 1;
        if (aMeta != bMeta) return aMeta.compareTo(bMeta);
        return a.playCount.compareTo(b.playCount);
      });

    try {
      final picks = await llmClient.recommendFromCandidates(
        config: llmConfig,
        topPreferredTags: topTags.map((e) => e.key).take(10).toList(),
        candidates: [
          for (final item in candidates.take(40))
            (
              id: item.id,
              title: item.title,
              summary: item.aiSummary,
              tags: item.tags,
            ),
        ],
      );
      if (picks.isEmpty) return existing;

      final entries = <String, AiRecommendEntry>{};
      for (var i = 0; i < picks.length; i++) {
        final pick = picks[i];
        final boost = (4.5 - i * 0.2).clamp(1.5, 4.5);
        entries[pick.id] = AiRecommendEntry(
          itemId: pick.id,
          reason: pick.reason.isNotEmpty ? pick.reason : 'AI 猜你喜欢',
          boost: boost,
        );
      }

      final fresh = CachedAiRecommendations(
        generatedAt: DateTime.now(),
        entries: entries,
      );
      await vault.saveAppPref(_cachePrefKey, fresh.toJsonString());
      return fresh;
    } catch (_) {
      return existing;
    }
  }
}
