import '../models/media_item.dart';
import '../models/tag_category.dart';
import '../storage/media_stats_repository.dart';
import 'local_llm_client.dart';

/// Structured intent parsed from a natural-language video search query.
class AiSearchIntent {
  const AiSearchIntent({
    this.keywords = const [],
    this.tags = const [],
    this.favoritesOnly,
    this.sourceType,
    this.minDurationSeconds,
    this.maxDurationSeconds,
    this.recentDays,
    this.sort = 'relevance',
  });

  final List<String> keywords;
  final List<String> tags;
  final bool? favoritesOnly;
  final MediaSourceType? sourceType;
  final int? minDurationSeconds;
  final int? maxDurationSeconds;
  final int? recentDays;
  final String sort;

  bool get hasHardConstraints =>
      favoritesOnly == true ||
      sourceType != null ||
      minDurationSeconds != null ||
      maxDurationSeconds != null ||
      recentDays != null;

  factory AiSearchIntent.fromJson(Map<String, dynamic> json) {
    List<String> parseStringList(dynamic raw) {
      if (raw is! List) return const [];
      return sanitizeMediaTags(raw.map((e) => e.toString()));
    }

    int? parseMinutesToSec(dynamic raw) {
      if (raw is num && raw > 0) return (raw * 60).round();
      return null;
    }

    MediaSourceType? parseSource(dynamic raw) {
      final s = (raw ?? '').toString().trim().toLowerCase();
      if (s == 'local') return MediaSourceType.local;
      if (s == 'network' || s == 'smb' || s == 'nas') {
        return MediaSourceType.smb;
      }
      return null;
    }

    final recentRaw = json['recentDays'];
    final recentDays =
        (recentRaw is num && recentRaw > 0) ? recentRaw.round() : null;

    return AiSearchIntent(
      keywords: parseStringList(json['keywords']),
      tags: parseStringList(json['tags']),
      favoritesOnly:
          json['favoritesOnly'] is bool ? json['favoritesOnly'] as bool : null,
      sourceType: parseSource(json['sourceType']),
      minDurationSeconds: parseMinutesToSec(json['minDurationMinutes']),
      maxDurationSeconds: parseMinutesToSec(json['maxDurationMinutes']),
      recentDays: recentDays,
      sort: (json['sort'] ?? 'relevance').toString(),
    );
  }

  /// Deterministic local parser used as fallback when LLM is offline/unavailable.
  factory AiSearchIntent.fallbackFromQuery(String query) {
    final trimmed = query.trim();
    final lower = trimmed.toLowerCase();

    bool? favoritesOnly;
    if (lower.contains('收藏') || lower.contains('最爱')) {
      favoritesOnly = true;
    }

    MediaSourceType? sourceType;
    if (lower.contains('本地')) {
      sourceType = MediaSourceType.local;
    } else if (lower.contains('nas') || lower.contains('网络')) {
      sourceType = MediaSourceType.smb;
    }

    int? minDurationSeconds;
    final overMinMatch =
        RegExp(r'(?:超过|大于|至少)\s*(\d+)\s*分钟').firstMatch(trimmed);
    if (overMinMatch != null) {
      final mins = int.tryParse(overMinMatch.group(1) ?? '');
      if (mins != null && mins > 0) minDurationSeconds = mins * 60;
    }

    int? maxDurationSeconds;
    final underMinMatch =
        RegExp(r'(?:不超过|小于|低于|短于)\s*(\d+)\s*分钟').firstMatch(trimmed);
    if (underMinMatch != null) {
      final mins = int.tryParse(underMinMatch.group(1) ?? '');
      if (mins != null && mins > 0) maxDurationSeconds = mins * 60;
    }

    int? recentDays;
    if (lower.contains('今天') || lower.contains('今日')) {
      recentDays = 1;
    } else if (lower.contains('上周') || lower.contains('最近一周') || lower.contains('7天')) {
      recentDays = 7;
    } else if (lower.contains('最近') || lower.contains('这几天')) {
      recentDays = 14;
    }

    final stopWords = <String>{
      '找一下',
      '帮我找',
      '搜索',
      '看看',
      '视频',
      '电影',
      '片子',
      '收藏',
      '本地',
      '网络',
      'nas',
      '上周',
      '最近',
      '看过',
      '超过',
      '分钟',
      '的',
      '和',
      '或者',
    };
    final rawTokens = trimmed
        .split(RegExp(r'[\s,，。；;、]+'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty && !stopWords.contains(e.toLowerCase()))
        .toList(growable: false);

    return AiSearchIntent(
      keywords: rawTokens.isEmpty && trimmed.isNotEmpty ? [trimmed] : rawTokens,
      favoritesOnly: favoritesOnly,
      sourceType: sourceType,
      minDurationSeconds: minDurationSeconds,
      maxDurationSeconds: maxDurationSeconds,
      recentDays: recentDays,
    );
  }
}

/// Single ranked result from [AiVideoSearchService].
class AiSearchHit {
  const AiSearchHit({
    required this.item,
    required this.score,
    required this.reason,
  });

  final MediaItem item;
  final double score;
  final String reason;
}

/// Complete search outcome including parsed intent, ranked hits, and index stats.
class AiVideoSearchResult {
  const AiVideoSearchResult({
    required this.intent,
    required this.hits,
    required this.unindexedCount,
    required this.usedLlm,
  });

  final AiSearchIntent intent;
  final List<AiSearchHit> hits;
  final int unindexedCount;
  final bool usedLlm;
}

/// Hybrid natural-language video search combining:
/// 1. LLM intent parsing + synonym expansion (with deterministic offline fallback)
/// 2. Fast local candidate recall over titles, paths, `.nfo`/AI summaries, tags, and stats
/// 3. Optional LLM semantic reranking with concise match explanations
class AiVideoSearchService {
  AiVideoSearchService({
    required this.llmClient,
    required this.repository,
  });

  final LocalLlmClient llmClient;
  final MediaStatsRepository repository;

  Future<AiVideoSearchResult> search({
    required String query,
    required LocalLlmConfig llmConfig,
    required TagTaxonomy taxonomy,
    MediaSourceType? scopeOverride,
  }) async {
    final allItems = await repository.queryLibrary(
      sourceType: scopeOverride,
      excludeDisliked: false,
    );
    final unindexedCount = allItems
        .where((e) => e.aiSummary.trim().isEmpty && e.tags.isEmpty)
        .length;

    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return AiVideoSearchResult(
        intent: const AiSearchIntent(),
        hits: const [],
        unindexedCount: unindexedCount,
        usedLlm: false,
      );
    }

    var usedLlm = false;
    AiSearchIntent intent = AiSearchIntent.fallbackFromQuery(trimmed);

    final availableCategories = <String, List<String>>{
      for (final cat in taxonomy.categories)
        if (cat.tags.isNotEmpty) cat.name: cat.tags,
    };

    if (llmConfig.baseUrl.trim().isNotEmpty &&
        llmConfig.modelName.trim().isNotEmpty) {
      try {
        final rawIntent = await llmClient.parseSearchIntent(
          config: llmConfig,
          query: trimmed,
          availableCategories: availableCategories,
        );
        if (rawIntent.isNotEmpty) {
          intent = AiSearchIntent.fromJson(rawIntent);
          usedLlm = true;
        }
      } catch (_) {
        // Fall back to deterministic local intent parser seamlessly.
      }
    }

    final effectiveSourceType = scopeOverride ?? intent.sourceType;
    final now = DateTime.now();

    final scored = <AiSearchHit>[];
    for (final item in allItems) {
      if (intent.favoritesOnly == true && !item.isFavorite) continue;
      if (effectiveSourceType != null &&
          item.sourceType != effectiveSourceType) {
        continue;
      }
      if (intent.minDurationSeconds != null &&
          item.durationMs > 0 &&
          item.durationMs < intent.minDurationSeconds! * 1000) {
        continue;
      }
      if (intent.maxDurationSeconds != null &&
          item.durationMs > 0 &&
          item.durationMs > intent.maxDurationSeconds! * 1000) {
        continue;
      }
      if (intent.recentDays != null) {
        final refTime = item.lastPlayedAt ?? item.updatedAt;
        if (refTime == null ||
            now.difference(refTime).inDays > intent.recentDays!) {
          continue;
        }
      }

      final evaluation = _scoreItem(item, intent, trimmed);
      if (evaluation.score > 0 ||
          (intent.hasHardConstraints &&
              intent.keywords.isEmpty &&
              intent.tags.isEmpty)) {
        scored.add(evaluation);
      }
    }

    scored.sort((a, b) => _compareHits(a, b, intent.sort));

    var finalHits = scored.take(30).toList(growable: false);

    // If LLM is available and we have candidates (or few strict matches in a
    // compact library), ask LLM to semantically rerank and provide explanations.
    if (usedLlm) {
      final candidates = finalHits.isNotEmpty
          ? finalHits.take(25).map((e) => e.item).toList(growable: false)
          : allItems
              .where((e) => e.aiSummary.isNotEmpty || e.tags.isNotEmpty)
              .take(25)
              .toList(growable: false);

      if (candidates.isNotEmpty) {
        try {
          final reranked = await llmClient.rerankSearchCandidates(
            config: llmConfig,
            query: trimmed,
            candidates: [
              for (final item in candidates)
                (
                  id: item.id,
                  title: item.title,
                  summary: item.aiSummary,
                  tags: item.tags,
                ),
            ],
          );
          if (reranked.isNotEmpty) {
            final byId = {for (final item in candidates) item.id: item};
            final fallbackById = {
              for (final hit in finalHits) hit.item.id: hit,
            };
            final rerankedHits = <AiSearchHit>[];
            final seen = <String>{};
            for (var i = 0; i < reranked.length; i++) {
              final m = reranked[i];
              final item = byId[m.id];
              if (item == null || !seen.add(m.id)) continue;
              final baseScore = fallbackById[m.id]?.score ?? 1.0;
              rerankedHits.add(
                AiSearchHit(
                  item: item,
                  score: baseScore + (reranked.length - i) * 2.0,
                  reason: m.reason.isNotEmpty
                      ? m.reason
                      : (fallbackById[m.id]?.reason ?? 'AI 语义匹配'),
                ),
              );
            }
            if (rerankedHits.isNotEmpty) {
              finalHits = rerankedHits;
            }
          }
        } catch (_) {
          // Keep deterministic recall results if rerank fails.
        }
      }
    }

    return AiVideoSearchResult(
      intent: intent,
      hits: finalHits,
      unindexedCount: unindexedCount,
      usedLlm: usedLlm,
    );
  }

  AiSearchHit _scoreItem(
    MediaItem item,
    AiSearchIntent intent,
    String rawQuery,
  ) {
    var score = 0.0;
    final reasons = <String>[];

    final titleLower = item.title.toLowerCase();
    final pathLower = item.relativePath.toLowerCase();
    final summaryLower = item.aiSummary.toLowerCase();
    final tagLowers = item.tags.map((t) => t.toLowerCase()).toList();

    for (final tag in intent.tags) {
      final tl = tag.toLowerCase();
      if (tagLowers.any((t) => t.contains(tl) || tl.contains(t))) {
        score += 4.5;
        reasons.add('标签 #$tag');
      }
    }

    final allKeywords = sanitizeMediaTags([...intent.keywords, rawQuery]);
    for (final kw in allKeywords) {
      final kl = kw.toLowerCase();
      if (kl.isEmpty) continue;
      if (tagLowers.any((t) => t.contains(kl))) {
        score += 4.0;
        if (!reasons.any((r) => r.contains(kw))) reasons.add('标签命中 $kw');
      }
      if (titleLower.contains(kl)) {
        score += 3.0;
        if (!reasons.contains('标题匹配')) reasons.add('标题匹配');
      } else if (pathLower.contains(kl)) {
        score += 2.0;
        if (!reasons.contains('路径匹配')) reasons.add('路径匹配');
      }
      if (summaryLower.contains(kl)) {
        score += 2.5;
        if (!reasons.contains('简介语义匹配')) reasons.add('简介语义匹配');
      }
    }

    if (item.isFavorite && intent.favoritesOnly == true) {
      score += 1.5;
      reasons.add('已收藏');
    } else if (score > 0 && item.isFavorite) {
      score += 0.5;
    }

    if (intent.minDurationSeconds != null && item.durationMs > 0) {
      final mins = (item.durationMs / 60000).round();
      reasons.add('时长 $mins 分钟');
    }

    return AiSearchHit(
      item: item,
      score: score,
      reason: reasons.isEmpty ? '条件匹配' : reasons.take(3).join(' · '),
    );
  }

  int _compareHits(AiSearchHit a, AiSearchHit b, String sort) {
    switch (sort) {
      case 'newest':
        final at = a.item.fileModifiedAt ??
            a.item.updatedAt ??
            DateTime.fromMillisecondsSinceEpoch(0);
        final bt = b.item.fileModifiedAt ??
            b.item.updatedAt ??
            DateTime.fromMillisecondsSinceEpoch(0);
        return bt.compareTo(at);
      case 'mostPlayed':
        return b.item.playCount.compareTo(a.item.playCount);
      case 'longest':
        return b.item.durationMs.compareTo(a.item.durationMs);
      default:
        final cmp = b.score.compareTo(a.score);
        if (cmp != 0) return cmp;
        return b.item.playCount.compareTo(a.item.playCount);
    }
  }
}
