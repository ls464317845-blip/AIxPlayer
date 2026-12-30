import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ai/ai_video_search_service.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/models/media_item.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import '../../core/thumbnails/local_thumbnail_image.dart';
import '../../core/thumbnails/remote_thumbnail_matcher.dart';
import '../../core/ui/quick_snackbar.dart';

/// Interactive AI semantic search sheet supporting cross-library search
/// (Local + NAS), intent/reason explanations, background index enrichment,
/// and one-tap queue playback in the Feed.
class AiSearchSheet extends ConsumerStatefulWidget {
  const AiSearchSheet({
    super.key,
    required this.initialQuery,
    required this.onPlayQueue,
  });

  final String initialQuery;
  final void Function(List<MediaItem> queue, int initialIndex) onPlayQueue;

  @override
  ConsumerState<AiSearchSheet> createState() => _AiSearchSheetState();
}

class _AiSearchSheetState extends ConsumerState<AiSearchSheet> {
  late final TextEditingController _queryCtrl;
  MediaSourceType? _scope; // null = both local + network
  bool _searching = false;
  bool _indexing = false;
  int _indexDone = 0;
  int _indexTotal = 0;
  AiVideoSearchResult? _result;

  List<String> _exampleQueries(AppLocalizations l10n) => [
        l10n.s.libAiSearchEx1,
        l10n.s.libAiSearchEx2,
        l10n.s.libAiSearchEx3,
        l10n.s.libAiSearchEx4,
      ];

  @override
  void initState() {
    super.initState();
    _queryCtrl = TextEditingController(text: widget.initialQuery);
    if (widget.initialQuery.trim().isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _runSearch());
    }
  }

  @override
  void dispose() {
    _queryCtrl.dispose();
    super.dispose();
  }

  Future<void> _runSearch([String? overrideQuery]) async {
    final q = (overrideQuery ?? _queryCtrl.text).trim();
    if (overrideQuery != null) {
      _queryCtrl.text = q;
    }
    if (q.isEmpty || _searching) return;
    setState(() => _searching = true);
    try {
      final prefs = ref.read(appPreferencesProvider);
      final res = await ref.read(aiVideoSearchServiceProvider).search(
            query: q,
            llmConfig: prefs.llmConfig,
            taxonomy: prefs.effectiveTagTaxonomy,
            scopeOverride: _scope,
          );
      if (!mounted) return;
      setState(() {
        _result = res;
        _searching = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _searching = false);
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message: AppLocalizations.of(context).s.libAiSearchFailed('$e'),
      );
    }
  }

  Future<void> _backfillUnindexedBatch() async {
    if (_indexing) return;
    final repo = ref.read(mediaStatsRepositoryProvider);
    final all = deduplicateLocalMediaItems(
      await repo.queryLibrary(sourceType: _scope),
    );
    final unindexed = all
        .where((e) => e.aiSummary.trim().isEmpty && e.tags.isEmpty)
        .take(10)
        .toList(growable: false);
    if (unindexed.isEmpty) {
      if (!mounted) return;
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message: AppLocalizations.of(context).s.libAiSearchAllIndexed,
      );
      return;
    }

    setState(() {
      _indexing = true;
      _indexDone = 0;
      _indexTotal = unindexed.length;
    });

    final prefs = ref.read(appPreferencesProvider);
    final service = ref.read(hybridMetadataServiceProvider);
    try {
      for (var i = 0; i < unindexed.length; i++) {
        if (!mounted) return;
        await service.enrichItem(
          item: unindexed[i],
          llmConfig: prefs.llmConfig,
          tmdbApiKey: prefs.tmdbApiKey,
          classificationMode: prefs.aiClassificationMode,
          allowedCategories: prefs.effectiveTagTaxonomy.allowedAiCategories(),
        );
        if (mounted) {
          setState(() => _indexDone = i + 1);
        }
        if (i + 1 < unindexed.length) {
          await Future<void>.delayed(const Duration(seconds: 1));
        }
      }
      if (!mounted) return;
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message:
            AppLocalizations.of(context).s.libAiSearchBackfillDone('$_indexDone'),
      );
      if (_queryCtrl.text.trim().isNotEmpty) {
        await _runSearch();
      }
    } catch (e) {
      if (mounted) {
        showQuickFeedbackSnackBar(
          ScaffoldMessenger.of(context),
          message: AppLocalizations.of(context)
              .s
              .libAiSearchBackfillInterrupted('$e'),
        );
      }
    } finally {
      if (mounted) setState(() => _indexing = false);
    }
  }

  String _formatDuration(int durationMs) {
    if (durationMs <= 0) return '';
    final totalSec = durationMs ~/ 1000;
    final m = totalSec ~/ 60;
    final s = totalSec % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final result = _result;

    return DraggableScrollableSheet(
      initialChildSize: 0.88,
      minChildSize: 0.5,
      maxChildSize: 0.96,
      expand: false,
      builder: (ctx, scrollController) => Container(
        decoration: BoxDecoration(
          color: Theme.of(ctx).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: tokens.hairlineSeparator,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
              child: Row(
                children: [
                  Icon(Icons.auto_awesome, size: 20, color: accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.s.libAiSearchTitle,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (result != null && result.hits.isNotEmpty)
                    FilledButton.tonalIcon(
                      onPressed: () {
                        final queue = result.hits
                            .map((e) => e.item)
                            .toList(growable: false);
                        Navigator.of(context).pop();
                        widget.onPlayQueue(queue, 0);
                      },
                      icon: const Icon(Icons.playlist_play_rounded, size: 18),
                      label: Text(
                        l10n.s.libAiSearchPlayAll('${result.hits.length}'),
                      ),
                    ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      key: const Key('ai_search_input'),
                      controller: _queryCtrl,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (_) => _runSearch(),
                      decoration: InputDecoration(
                        hintText: l10n.s.libAiSearchHint,
                        prefixIcon: const Icon(Icons.auto_awesome, size: 18),
                        filled: true,
                        fillColor: surfaceColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: tokens.hairlineSeparator),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    key: const Key('ai_search_submit'),
                    onPressed: _searching ? null : () => _runSearch(),
                    child: _searching
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(l10n.s.libAiSearchSubmit),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Scope selector
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  ChoiceChip(
                    label: Text(l10n.s.libAiSearchScopeAll),
                    selected: _scope == null,
                    onSelected: (_) => setState(() => _scope = null),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text(l10n.s.libAiSearchScopeLocal),
                    selected: _scope == MediaSourceType.local,
                    onSelected: (_) =>
                        setState(() => _scope = MediaSourceType.local),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text(l10n.s.libAiSearchScopeNetwork),
                    selected: _scope == MediaSourceType.smb,
                    onSelected: (_) =>
                        setState(() => _scope = MediaSourceType.smb),
                  ),
                ],
              ),
            ),
            const Divider(height: 16),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                children: [
                  if (result == null) ...[
                    Text(
                      l10n.s.libAiSearchTryLabel,
                      style: TextStyle(fontSize: 12.5, color: tokens.mutedText),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final ex in _exampleQueries(l10n))
                          ActionChip(
                            label: Text(ex, style: const TextStyle(fontSize: 12)),
                            onPressed: () => _runSearch(ex),
                          ),
                      ],
                    ),
                  ] else ...[
                    // Parsed intent summary
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: tokens.hairlineSeparator),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            result.usedLlm
                                ? Icons.psychology_outlined
                                : Icons.offline_bolt_outlined,
                            size: 16,
                            color: accent,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              result.usedLlm
                                  ? l10n.s.libAiSearchIntentLlm(
                                      '${result.hits.length}',
                                    )
                                  : l10n.s.libAiSearchIntentOffline(
                                      '${result.hits.length}',
                                    ),
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (result.unindexedCount > 0) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                _indexing
                                    ? l10n.s.libAiSearchBackfilling(
                                        '$_indexDone',
                                        '$_indexTotal',
                                      )
                                    : l10n.s.libAiSearchUnindexedHint(
                                        '${result.unindexedCount}',
                                      ),
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                            TextButton(
                              onPressed:
                                  _indexing ? null : _backfillUnindexedBatch,
                              child: Text(l10n.s.libAiSearchBackfillBtn),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    if (result.hits.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 36),
                        child: Center(
                          child: Text(
                            l10n.s.libAiSearchEmpty,
                            style: TextStyle(color: tokens.mutedText),
                          ),
                        ),
                      )
                    else
                      for (var i = 0; i < result.hits.length; i++)
                        _AiSearchResultTile(
                          hit: result.hits[i],
                          durationText:
                              _formatDuration(result.hits[i].item.durationMs),
                          onTap: () {
                            final queue = result.hits
                                .map((e) => e.item)
                                .toList(growable: false);
                            Navigator.of(context).pop();
                            widget.onPlayQueue(queue, i);
                          },
                        ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AiSearchResultTile extends StatelessWidget {
  const _AiSearchResultTile({
    required this.hit,
    required this.durationText,
    required this.onTap,
  });

  final AiSearchHit hit;
  final String durationText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final item = hit.item;
    final isLocal = item.sourceType == MediaSourceType.local;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 72,
                  height: 54,
                  child: item.thumbnailPath != null &&
                          item.thumbnailPath!.isNotEmpty &&
                          !isRemoteSidecarThumbPath(item.thumbnailPath)
                      ? buildLocalThumbnailImage(
                          item.thumbnailPath!,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          color: tokens.secondaryFill,
                          child: const Icon(Icons.play_circle_outline_rounded),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      hit.reason,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: accent,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1.5,
                          ),
                          decoration: BoxDecoration(
                            color: tokens.secondaryFill,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            isLocal ? l10n.s.libBadgeLocal : 'NAS',
                            style: TextStyle(
                              fontSize: 10.5,
                              color: tokens.mutedText,
                            ),
                          ),
                        ),
                        if (durationText.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          Text(
                            durationText,
                            style: TextStyle(
                              fontSize: 11,
                              color: tokens.mutedText,
                            ),
                          ),
                        ],
                        if (item.tags.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              item.tags.take(3).map((t) => '#$t').join(' '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                color: tokens.mutedText,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.play_arrow_rounded),
            ],
          ),
        ),
      ),
    );
  }
}
