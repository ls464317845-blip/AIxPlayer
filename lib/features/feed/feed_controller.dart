import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ai/hybrid_recommend_service.dart';
import '../../core/models/media_item.dart';
import '../../core/models/source_config.dart';
import '../../core/providers/app_providers.dart';
import '../../core/sources/media_source.dart';
import '../../core/storage/media_stats_repository.dart';

/// Playback queue ordering modes supported by the swipe feed.
enum FeedPlaybackMode {
  sequential('顺序播放'),
  listLoop('列表循环'),
  singleLoop('单片循环'),
  shuffleNoRepeat('无重复随机'),
  smartRecommend('智能推荐');

  const FeedPlaybackMode(this.label);
  final String label;
}

/// Immutable state for the vertical swipe feed.
class FeedState {
  const FeedState({
    this.items = const [],
    this.currentIndex = 0,
    this.queueRevision = 0,
    this.playbackMode = FeedPlaybackMode.shuffleNoRepeat,
    this.isLoading = false,
    this.aiRecommendReasons = const {},
  });

  final List<MediaItem> items;
  final int currentIndex;
  final int queueRevision;
  final FeedPlaybackMode playbackMode;
  final bool isLoading;
  final Map<String, String> aiRecommendReasons;

  MediaItem? get currentItem =>
      items.isEmpty || currentIndex < 0 || currentIndex >= items.length
          ? null
          : items[currentIndex];

  FeedState copyWith({
    List<MediaItem>? items,
    int? currentIndex,
    int? queueRevision,
    FeedPlaybackMode? playbackMode,
    bool? isLoading,
    Map<String, String>? aiRecommendReasons,
  }) {
    return FeedState(
      items: items ?? this.items,
      currentIndex: currentIndex ?? this.currentIndex,
      queueRevision: queueRevision ?? this.queueRevision,
      playbackMode: playbackMode ?? this.playbackMode,
      isLoading: isLoading ?? this.isLoading,
      aiRecommendReasons: aiRecommendReasons ?? this.aiRecommendReasons,
    );
  }
}

/// Manages the swipe feed queue, non-repeating shuffle / local weighted
/// recommendation ordering, favorite toggling, and playback stats persistence.
class FeedController extends Notifier<FeedState> {
  final Random _rng = Random();
  List<MediaItem> _rawItems = const [];
  CachedAiRecommendations? _aiCache;
  bool _hasAttemptedBootstrap = false;

  @override
  FeedState build() => const FeedState();

  /// Ensures a default device-wide local media source exists when no sources
  /// are configured yet, scans it, and reloads the feed.
  Future<int> scanDefaultLocalMedia({bool force = false}) async {
    if (kIsWeb) return 0;
    if (!force && _hasAttemptedBootstrap) return 0;
    _hasAttemptedBootstrap = true;

    final repo = ref.read(mediaStatsRepositoryProvider);
    final sources = await repo.getSources();
    if (!force && sources.isNotEmpty) return 0;

    final existingDefault = sources
        .where((s) => s.id == kDefaultDeviceMediaSourceId)
        .firstOrNull;
    final defaultConfig = existingDefault ??
        SourceConfig(
          id: kDefaultDeviceMediaSourceId,
          name: '本机媒体库 (默认)',
          type: MediaSourceType.local,
          rootPath: kDefaultDeviceMediaRoot,
          createdAt: DateTime.now(),
        );
    await repo.upsertSource(defaultConfig);
    final source = await ref
        .read(mediaSourceRegistryProvider)
        .getOrCreate(defaultConfig);
    final discovered = await source.scanMedia();
    if (discovered.isNotEmpty) {
      await repo.upsertDiscoveredItems(discovered);
    }
    return discovered.length;
  }

  /// Loads non-trashed media items from [MediaStatsRepository].
  Future<void> reloadFromRepository({
    String? focusItemId,
    bool autoInitDefault = false,
  }) async {
    state = state.copyWith(isLoading: true);
    if (autoInitDefault) {
      try {
        await scanDefaultLocalMedia();
      } catch (_) {}
    }
    final repo = ref.read(mediaStatsRepositoryProvider);
    final rawDiscovered = await repo.queryLibrary(
      sort: LibrarySort.newestAdded,
      trashedOnly: false,
      excludeDisliked: true,
    );
    final discovered = deduplicateLocalMediaItems(rawDiscovered);
    _rawItems = discovered;
    _aiCache ??= await ref.read(hybridRecommendServiceProvider).readCache();
    final ordered = _applyOrder(discovered, state.playbackMode);
    var nextIndex = 0;
    if (focusItemId != null) {
      final found = ordered.indexWhere((e) => e.id == focusItemId);
      if (found != -1) nextIndex = found;
    } else if (ordered.isNotEmpty) {
      nextIndex = state.currentIndex.clamp(0, ordered.length - 1);
    }
    state = state.copyWith(
      items: ordered,
      currentIndex: nextIndex,
      queueRevision: state.queueRevision + 1,
      isLoading: false,
      aiRecommendReasons: _reasonsFromCache(_aiCache),
    );
    if (state.playbackMode == FeedPlaybackMode.smartRecommend) {
      unawaited(refreshAiRecommendations(force: false));
    }
  }

  /// Sets the queue directly (e.g. when tapping a card inside Library) and
  /// switches to [initialIndex].
  void setQueue(List<MediaItem> items, {int initialIndex = 0}) {
    final clamped = items.isEmpty ? 0 : initialIndex.clamp(0, items.length - 1);
    final isSameQueueAndTarget =
        state.currentIndex == clamped &&
        state.items.length == items.length &&
        _hasSameItemIds(state.items, items);
    _rawItems = List<MediaItem>.unmodifiable(items);
    state = state.copyWith(
      items: _rawItems,
      currentIndex: clamped,
      queueRevision:
          isSameQueueAndTarget ? state.queueRevision : state.queueRevision + 1,
      isLoading: false,
    );
  }

  static bool _hasSameItemIds(List<MediaItem> a, List<MediaItem> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i].id != b[i].id) return false;
    }
    return true;
  }

  void setCurrentIndex(int index) {
    if (state.items.isEmpty) return;
    final clamped = index.clamp(0, state.items.length - 1);
    state = state.copyWith(currentIndex: clamped);
  }

  /// Cycles to the next [FeedPlaybackMode] and reorders the remaining queue
  /// while keeping the currently playing item at index 0.
  void cyclePlaybackMode() {
    const modes = FeedPlaybackMode.values;
    final nextMode = modes[(state.playbackMode.index + 1) % modes.length];
    setPlaybackMode(nextMode);
  }

  void setPlaybackMode(FeedPlaybackMode mode) {
    final current = state.currentItem;
    final ordered = _applyOrder(_rawItems, mode, keepFirstId: current?.id);
    final nextIndex = current == null
        ? 0
        : ordered.indexWhere((e) => e.id == current.id).clamp(0, ordered.length - 1);
    state = state.copyWith(
      playbackMode: mode,
      items: ordered,
      currentIndex: ordered.isEmpty ? 0 : nextIndex,
      queueRevision: state.queueRevision + 1,
    );
    if (mode == FeedPlaybackMode.smartRecommend) {
      unawaited(refreshAiRecommendations(force: false));
    }
  }

  /// Refreshes the 24h cached AI recommendation pool (returns number of picks).
  /// When `force` is `false`, skips the LLM call if the local cache is < 24h old.
  Future<int> refreshAiRecommendations({bool force = true}) async {
    if (_rawItems.isEmpty) return 0;
    final prefs = ref.read(appPreferencesProvider);
    final service = ref.read(hybridRecommendServiceProvider);
    final cache = await service.getOrRefreshAiRecommendations(
      libraryItems: _rawItems,
      llmConfig: prefs.llmConfig,
      force: force,
    );
    if (cache == null) return 0;
    _aiCache = cache;
    final reasons = _reasonsFromCache(cache);
    if (state.playbackMode == FeedPlaybackMode.smartRecommend && force) {
      final current = state.currentItem;
      final ordered = _applyOrder(
        _rawItems,
        FeedPlaybackMode.smartRecommend,
        keepFirstId: current?.id,
      );
      final nextIndex = current == null
          ? 0
          : ordered
              .indexWhere((e) => e.id == current.id)
              .clamp(0, ordered.length - 1);
      state = state.copyWith(
        items: ordered,
        currentIndex: ordered.isEmpty ? 0 : nextIndex,
        aiRecommendReasons: reasons,
      );
    } else {
      state = state.copyWith(aiRecommendReasons: reasons);
    }
    return reasons.length;
  }

  Map<String, String> _reasonsFromCache(CachedAiRecommendations? cache) {
    if (cache == null || cache.entries.isEmpty) return const {};
    return {
      for (final entry in cache.entries.entries) entry.key: entry.value.reason,
    };
  }

  Future<void> toggleFavorite(MediaItem item) async {
    final nextFav = !item.isFavorite;
    await ref.read(mediaStatsRepositoryProvider).setFavorite(
          itemId: item.id,
          isFavorite: nextFav,
        );
    _updateLocalItem(item.id, (old) => old.copyWith(isFavorite: nextFav));
  }

  Future<void> setDisliked(MediaItem item, {required bool isDisliked}) async {
    await ref.read(mediaStatsRepositoryProvider).setDisliked(
          itemId: item.id,
          isDisliked: isDisliked,
        );
    if (isDisliked) {
      removeFromFeed(item.id);
    } else {
      await reloadFromRepository(focusItemId: item.id);
    }
  }

  Future<void> updateItemTags(String itemId, List<String> rawTags) async {
    final cleanTags = sanitizeMediaTags(rawTags);
    await ref.read(mediaStatsRepositoryProvider).updateTags(
          itemId: itemId,
          tags: cleanTags,
        );
    _updateLocalItem(itemId, (old) => old.copyWith(tags: cleanTags));
  }

  Future<void> recordPlayback({
    required String itemId,
    required int positionMs,
    required double completionRate,
    bool incrementPlayCount = true,
  }) async {
    await ref.read(mediaStatsRepositoryProvider).recordPlayback(
          itemId: itemId,
          positionMs: positionMs,
          completionRate: completionRate,
          incrementPlayCount: incrementPlayCount,
        );
    _updateLocalItem(
      itemId,
      (old) => old.copyWith(
        playCount: incrementPlayCount ? old.playCount + 1 : old.playCount,
        lastPlayedAt: DateTime.now(),
        lastPositionMs: positionMs,
        completionRate: completionRate > old.completionRate
            ? completionRate.clamp(0.0, 1.0)
            : old.completionRate,
      ),
    );
  }

  /// Removes an item from the active feed list (after trashing or deleting).
  void removeFromFeed(String itemId) {
    _rawItems = _rawItems.where((e) => e.id != itemId).toList(growable: false);
    final updated =
        state.items.where((e) => e.id != itemId).toList(growable: false);
    final nextIndex =
        updated.isEmpty ? 0 : state.currentIndex.clamp(0, updated.length - 1);
    state = state.copyWith(items: updated, currentIndex: nextIndex);
  }

  void _updateLocalItem(
    String itemId,
    MediaItem Function(MediaItem old) transform,
  ) {
    _rawItems = _rawItems
        .map((e) => e.id == itemId ? transform(e) : e)
        .toList(growable: false);
    final updated = state.items
        .map((e) => e.id == itemId ? transform(e) : e)
        .toList(growable: false);
    state = state.copyWith(items: updated);
  }

  List<MediaItem> _applyOrder(
    List<MediaItem> source,
    FeedPlaybackMode mode, {
    String? keepFirstId,
  }) {
    if (source.length <= 1) return List<MediaItem>.from(source);
    final copy = List<MediaItem>.from(source);

    switch (mode) {
      case FeedPlaybackMode.sequential:
      case FeedPlaybackMode.listLoop:
      case FeedPlaybackMode.singleLoop:
        return copy;
      case FeedPlaybackMode.shuffleNoRepeat:
        // Fisher-Yates shuffle without repeating within a full cycle.
        for (var i = copy.length - 1; i > 0; i--) {
          final j = _rng.nextInt(i + 1);
          final tmp = copy[i];
          copy[i] = copy[j];
          copy[j] = tmp;
        }
        break;
      case FeedPlaybackMode.smartRecommend:
        final sorted = HybridRecommendService.sortRecommended(
          copy,
          aiCache: _aiCache,
          rng: _rng,
        );
        copy
          ..clear()
          ..addAll(sorted);
        break;
    }

    if (keepFirstId != null) {
      final idx = copy.indexWhere((e) => e.id == keepFirstId);
      if (idx > 0) {
        final item = copy.removeAt(idx);
        copy.insert(0, item);
      }
    }
    return copy;
  }
}

final feedControllerProvider = NotifierProvider<FeedController, FeedState>(
  FeedController.new,
);
