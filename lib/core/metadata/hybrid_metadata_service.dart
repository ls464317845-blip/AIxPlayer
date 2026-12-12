import 'dart:typed_data';

import '../ai/local_llm_client.dart';
import '../models/media_item.dart';
import '../models/tag_category.dart';
import '../storage/media_stats_repository.dart';
import '../thumbnails/thumbnail_service.dart';
import '../ui/custom_icon_storage.dart';
import 'tmdb_scraper_client.dart';

/// Outcome of running the hybrid metadata pipeline on a [MediaItem].
class MetadataEnrichOutcome {
  const MetadataEnrichOutcome({
    required this.sourceLabel,
    required this.summary,
    required this.tags,
    this.posterSaved = false,
  });

  /// `'nfo'` | `'tmdb'` | `'ai'`
  final String sourceLabel;
  final String summary;
  final List<String> tags;
  final bool posterSaved;
}

/// Three-tier metadata & poster enrichment pipeline:
/// 1. Preserve existing `.nfo` / user tags when present (unless forced);
/// 2. Try lightweight TMDB scraping if [tmdbApiKey] is configured;
/// 3. Fall back to multimodal LLM keyframe/title tagging via [LocalLlmClient].
class HybridMetadataService {
  HybridMetadataService({
    required this.llmClient,
    required this.tmdbClient,
    required this.repository,
    required this.thumbnailService,
  });

  final LocalLlmClient llmClient;
  final TmdbScraperClient tmdbClient;
  final MediaStatsRepository repository;
  final ThumbnailService thumbnailService;

  Future<MetadataEnrichOutcome> enrichItem({
    required MediaItem item,
    required LocalLlmConfig llmConfig,
    String tmdbApiKey = '',
    Uint8List? inlineKeyframeJpeg,
    AiClassificationMode classificationMode = AiClassificationMode.preferExisting,
    Map<String, List<String>> allowedCategories = const {},
  }) async {
    // Tier 2: Optional TMDB online scraping when API key is provided
    if (tmdbApiKey.trim().isNotEmpty) {
      final tmdb = await tmdbClient.scrapeByFilename(
        apiKey: tmdbApiKey,
        rawTitle: item.title,
      );
      if (tmdb != null && (tmdb.overview.isNotEmpty || tmdb.tags.isNotEmpty)) {
        final mergedTags = sanitizeMediaTags([...item.tags, ...tmdb.tags]);
        await repository.updateAiMetadata(
          itemId: item.id,
          summary: tmdb.overview.isNotEmpty ? tmdb.overview : item.aiSummary,
          tags: mergedTags,
        );
        var posterSaved = false;
        if (tmdb.posterBytes != null && tmdb.posterBytes!.isNotEmpty) {
          final savedPath = await savePosterBytesToCache(
            item.id,
            tmdb.posterBytes!,
          );
          if (savedPath != null) {
            await repository.updateThumbnailPath(
              itemId: item.id,
              thumbnailPath: savedPath,
            );
            posterSaved = true;
          }
        }
        return MetadataEnrichOutcome(
          sourceLabel: 'TMDB 刮削',
          summary: tmdb.overview,
          tags: mergedTags,
          posterSaved: posterSaved,
        );
      }
    }

    // Tier 3: Multimodal LLM keyframe/title tagging
    final frames = <Uint8List>[];
    if (inlineKeyframeJpeg != null && inlineKeyframeJpeg.isNotEmpty) {
      frames.add(inlineKeyframeJpeg);
    } else {
      final cachedPath = await thumbnailService.getCachedPath(item.id);
      if (cachedPath != null) {
        final bytes = await readLocalImageBytes(cachedPath);
        if (bytes != null && bytes.isNotEmpty) {
          frames.add(bytes);
        }
      }
    }

    final aiResult = await llmClient.tagVideoKeyframes(
      config: llmConfig,
      title: item.title,
      jpegFrames: frames,
      classificationMode: classificationMode,
      allowedCategories: allowedCategories,
    );
    final mergedTags = sanitizeMediaTags([...item.tags, ...aiResult.tags]);
    await repository.updateAiMetadata(
      itemId: item.id,
      summary: aiResult.summary,
      tags: mergedTags,
    );
    return MetadataEnrichOutcome(
      sourceLabel: 'AI 识片',
      summary: aiResult.summary,
      tags: mergedTags,
    );
  }
}
