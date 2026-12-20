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

/// Filters repository [items] according to the user's Feed content source
/// configuration (`FeedSourceMode` + `feedSelectedSourceIds`).
List<MediaItem> filterItemsForFeedSource(
  List<MediaItem> items, {
  required FeedSourceMode mode,
  required List<String> selectedSourceIds,
}) {
  switch (mode) {
    case FeedSourceMode.all:
      return items;
    case FeedSourceMode.localOnly:
      return items
          .where((e) => e.sourceType == MediaSourceType.local)
          .toList(growable: false);
    case FeedSourceMode.networkOnly:
      return items
          .where((e) => e.sourceType.isNetworkSource)
          .toList(growable: false);
    case FeedSourceMode.customSources:
      if (selectedSourceIds.isEmpty) return const [];
      final allowed = selectedSourceIds.toSet();
      return items
          .where((e) => allowed.contains(e.sourceId))
          .toList(growable: false);
  }
}

/// Result of a lightweight incremental local-media synchronization pass.
class LocalSyncResult {
  const LocalSyncResult({
    this.discoveredCount = 0,
    this.addedCount = 0,
    this.updatedCount = 0,
    this.skipped = false,
  });

  final int discoveredCount;
  final int addedCount;
  final int updatedCount;
  final bool skipped;

  bool get hasChanges => addedCount > 0 || updatedCount > 0;
}

/// Manages the swipe feed queue, non-repeating shuffle / local weighted
/// recommendation ordering, favorite toggling, and playback stats persistence.
class FeedController extends Notifier<FeedState> {
  final Random _rng = Random();
  List<MediaItem> _rawItems = const [];
  CachedAiRecommendations? _aiCache;
  bool _hasAttemptedBootstrap = false;
  bool _isSyncingLocal = false;
  DateTime? _lastLocalSyncAt;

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
    final discovered = <MediaItem>[...await source.scanMedia()];
    final seenUris = <String>{for (final item in discovered) item.uri};
    final hiddenFolders = ref.read(appPreferencesProvider).hiddenFolderPaths;
    if (hiddenFolders.isNotEmpty) {
      final visibilityService = ref.read(folderVisibilityServiceProvider);
      for (final hiddenPath in hiddenFolders) {
        final hiddenItems = await visibilityService.scanHiddenFolderVideos(
          sourceId: defaultConfig.id,
          folderPath: hiddenPath,
        );
        for (final item in hiddenItems) {
          if (seenUris.add(item.uri)) {
            discovered.add(item);
          }
        }
      }
    }
    if (discovered.isNotEmpty) {
      await repo.upsertDiscoveredItems(discovered);
      ref.read(localLibraryRevisionProvider.notifier).bump();
    }
    return discovered.length;
  }

  /// Lightweight incremental local scan invoked on app launch, foreground
  /// resume (`AppLifecycleState.resumed`), pull-to-refresh, or native
  /// `MediaStore` / `FileObserver` change notifications.
  ///
  /// Scans all configured local sources (plus any `.nomedia` locked folders)
  /// and only upserts newly discovered or updated videos without resetting
  /// active playback or wiping user tags/favorites.
  Future<LocalSyncResult> syncLocalMediaIncremental({
    bool force = false,
    Duration minInterval = const Duration(seconds: 3),
  }) async {
    if (kIsWeb) return const LocalSyncResult(skipped: true);
    if (_isSyncingLocal) return const LocalSyncResult(skipped: true);
    final now = DateTime.now();
    if (!force &&
        _lastLocalSyncAt != null &&
        now.difference(_lastLocalSyncAt!) < minInterval) {
      return const LocalSyncResult(skipped: true);
    }

    _isSyncingLocal = true;
    try {
      final repo = ref.read(mediaStatsRepositoryProvider);
      final registry = ref.read(mediaSourceRegistryProvider);
      final sources = await repo.getSources();
      var localSources = sources
          .where((s) => s.type == MediaSourceType.local)
          .toList(growable: false);

      if (localSources.isEmpty) {
        final defaultConfig = SourceConfig(
          id: kDefaultDeviceMediaSourceId,
          name: '本机媒体库 (默认)',
          type: MediaSourceType.local,
          rootPath: kDefaultDeviceMediaRoot,
          createdAt: now,
        );
        await repo.upsertSource(defaultConfig);
        localSources = [defaultConfig];
      }

      final discovered = <MediaItem>[];
      final seenUris = <String>{};
      for (final config in localSources) {
        try {
          final source = await registry.getOrCreate(config);
          final scanned = await source.scanMedia();
          for (final item in scanned) {
            if (seenUris.add(item.uri)) {
              discovered.add(item);
            }
          }
        } catch (_) {
          // One failing local source should not block the rest.
        }
      }

      final hiddenFolders = ref.read(appPreferencesProvider).hiddenFolderPaths;
      if (hiddenFolders.isNotEmpty) {
        final targetSourceId = localSources
                .where((s) => s.id == kDefaultDeviceMediaSourceId)
                .firstOrNull
                ?.id ??
            localSources.first.id;
        final visibilityService = ref.read(folderVisibilityServiceProvider);
        for (final hiddenPath in hiddenFolders) {
          try {
            final hiddenItems = await visibilityService.scanHiddenFolderVideos(
              sourceId: targetSourceId,
              folderPath: hiddenPath,
            );
            for (final item in hiddenItems) {
              if (seenUris.add(item.uri)) {
                discovered.add(item);
              }
            }
          } catch (_) {
            // Skip unreadable hidden directory gracefully.
          }
        }
      }

      final existingLocal = await repo.queryLibrary(
        sourceType: MediaSourceType.local,
        trashedOnly: false,
        excludeDisliked: false,
      );
      final existingTrashed = await repo.queryLibrary(
        sourceType: MediaSourceType.local,
        trashedOnly: true,
        excludeDisliked: false,
      );
      final existingById = <String, MediaItem>{
        for (final item in existingLocal) item.id: item,
        for (final item in existingTrashed) item.id: item,
      };
      final existingUris = <String>{
        for (final item in existingLocal) item.uri,
        for (final item in existingTrashed) item.uri,
      };

      final toUpsert = <MediaItem>[];
      var addedCount = 0;
      var updatedCount = 0;

      for (final item in discovered) {
        final existing = existingById[item.id];
        if (existing == null) {
          if (existingUris.contains(item.uri)) continue;
          addedCount++;
          toUpsert.add(item);
        } else if (!existing.isTrashed &&
            ((item.sizeBytes > 0 && item.sizeBytes != existing.sizeBytes) ||
                (item.durationMs > 0 && existing.durationMs == 0))) {
          updatedCount++;
          toUpsert.add(item);
        }
      }

      if (toUpsert.isNotEmpty) {
        await repo.upsertDiscoveredItems(toUpsert);
        ref.read(localLibraryRevisionProvider.notifier).bump();
        if (state.items.isEmpty) {
          await reloadFromRepository();
        } else {
          final currentId = state.currentItem?.id;
          final rawAll = await repo.queryLibrary(
            sort: LibrarySort.newestAdded,
            trashedOnly: false,
            excludeDisliked: true,
          );
          final prefs = ref.read(appPreferencesProvider);
          final filtered = filterItemsForFeedSource(
            deduplicateLocalMediaItems(rawAll),
            mode: prefs.feedSourceMode,
            selectedSourceIds: prefs.feedSelectedSourceIds,
          );
          _rawItems = filtered;
          if (filtered.length != state.items.length) {
            var nextIdx = state.currentIndex;
            if (currentId != null) {
              final foundIdx = filtered.indexWhere((e) => e.id == currentId);
              if (foundIdx != -1) nextIdx = foundIdx;
            }
            state = state.copyWith(
              items: filtered,
              currentIndex: filtered.isEmpty
                  ? 0
                  : nextIdx.clamp(0, filtered.length - 1),
            );
          }
        }
      }

      _lastLocalSyncAt = DateTime.now();
      return LocalSyncResult(
        discoveredCount: discovered.length,
        addedCount: addedCount,
        updatedCount: updatedCount,
      );
    } finally {
      _isSyncingLocal = false;
    }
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
    final deduped = deduplicateLocalMediaItems(rawDiscovered);
    final prefs = ref.read(appPreferencesProvider);
    final discovered = filterItemsForFeedSource(
      deduped,
      mode: prefs.feedSourceMode,
      selectedSourceIds: prefs.feedSelectedSourceIds,
    );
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
    ref.read(localLibraryRevisionProvider.notifier).bump();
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
