import 'dart:async';

import 'package:flutter/foundation.dart'
    show TargetPlatform, debugPrint, defaultTargetPlatform, kDebugMode, kIsWeb;

import '../diagnostics/app_debug_logger.dart';
import '../models/media_item.dart';
import 'adaptive_stream_policy.dart';
import 'video_engine.dart';

/// Resolves a playable [Uri] for a [MediaItem] when loading into the pool.
typedef PlayableUriResolver = Future<Uri> Function(MediaItem item);

/// Resolves both playable [Uri] and optional HTTP headers for a [MediaItem].
typedef PlayableStreamResolver =
    Future<({Uri uri, Map<String, String> headers})> Function(MediaItem item);

/// Sliding-window video player pool strictly capping active decoder instances
/// to at most 3 (`[currentIndex - 1, currentIndex, currentIndex + 1]`).
///
/// Recycles the 3 [VideoPlayerHandle] instances via `stop()` + `open()` instead
/// of disposing `libmpv` handles on every swipe, preventing `NativeCallable`
/// teardown races and avoiding texture re-allocation overhead.
class PlayerPoolController {
  PlayerPoolController({
    required this.engine,
    required this.uriResolver,
    this.streamResolver,
    this.preloadDelay = Duration.zero,
    this.onSlotChanged,
    this.activeBufferTuning = PlayerBufferTuning.defaultActive,
    this.preloadBufferTuning = PlayerBufferTuning.preload,
    this.startupBufferTuning = PlayerBufferTuning.startup,
    this.enablePreload = true,
    this.bidirectionalPreload = true,
    this.gateNetworkPreloadOnActiveReady = false,
    bool? serializeEvictionBeforePlay,
    this.decisionProvider,
    this.lookaheadResolver,
  }) : serializeEvictionBeforePlay = serializeEvictionBeforePlay ??
            (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS);

  final VideoEngine engine;
  final PlayableUriResolver uriResolver;
  final PlayableStreamResolver? streamResolver;
  final Duration preloadDelay;
  final void Function(int index)? onSlotChanged;
  PlayerBufferTuning activeBufferTuning;
  final PlayerBufferTuning preloadBufferTuning;
  final PlayerBufferTuning startupBufferTuning;
  bool enablePreload;
  bool bidirectionalPreload;
  final bool gateNetworkPreloadOnActiveReady;
  /// When `true` (default on iOS), waits for evicted/paused sibling slots to
  /// finish `stop()` before calling `play()` on the newly active slot so
  /// `libmpv`'s `AURemoteIO` teardown cannot deactivate the shared
  /// `AVAudioSession` after the new video has already started playing.
  final bool serializeEvictionBeforePlay;
  final AdaptiveStreamDecision Function(MediaItem item)? decisionProvider;
  final Future<void> Function(MediaItem item)? lookaheadResolver;

  final Map<int, VideoPlayerHandle> _slots = {};
  final List<VideoPlayerHandle> _recycled = [];
  final Map<int, Future<VideoPlayerHandle?>> _loads = {};
  final Set<VideoPlayerHandle> _inFlightHandles = {};
  final Set<void Function()> _activeWaitCancelers = {};
  final Set<String> _warmedLookaheadIds = {};
  List<MediaItem> _items = const [];
  int _activeIndex = -1;
  int _playlistEpoch = 0;
  bool _disposed = false;

  AdaptiveStreamDecision? _decisionFor(int index) {
    if (decisionProvider == null || index < 0 || index >= _items.length) {
      return null;
    }
    return decisionProvider!(_items[index]);
  }

  /// Hints that the user has begun dragging toward [targetIndex] so an
  /// uncached adjacent slot can begin resolving and preloading immediately
  /// before `onPageChanged` settles.
  void hintSwipeDirection(int targetIndex) {
    if (_disposed || !enablePreload) return;
    if (targetIndex < 0 || targetIndex >= _items.length) return;
    if ((targetIndex - _activeIndex).abs() != 1) return;
    if (_slots.containsKey(targetIndex) || _loads.containsKey(targetIndex)) {
      return;
    }
    final activeItem =
        (_activeIndex >= 0 && _activeIndex < _items.length) ? _items[_activeIndex] : null;
    final decision = activeItem != null ? decisionProvider?.call(activeItem) : null;
    if (decision != null &&
        (!decision.allowNeighborPreload || decision.isRapidSwiping)) {
      return;
    }
    final epoch = _playlistEpoch;
    unawaited(
      _ensureLoaded(targetIndex, autoPlay: false).then((loaded) {
        if (loaded != null && !_disposed && epoch == _playlistEpoch) {
          onSlotChanged?.call(targetIndex);
        }
      }),
    );
  }

  /// Updates the active playback demuxer buffer ceiling and applies it to the
  /// currently active slot immediately when loaded.
  Future<void> updateActiveBufferTuning(PlayerBufferTuning tuning) async {
    activeBufferTuning = tuning;
    final active = _slots[_activeIndex];
    if (active != null && !active.isDisposed && !_disposed) {
      await active.applyBufferTuning(tuning);
    }
  }

  /// Updates neighbor preload behavior dynamically without recreating the pool.
  void updatePreloadPolicy({
    required bool enabled,
    required bool bidirectional,
  }) {
    enablePreload = enabled;
    bidirectionalPreload = bidirectional;
  }

  /// Number of currently bound feed slots in the sliding window (always <= 3).
  int get activeCount => _slots.length;

  /// Currently focused feed index.
  int get activeIndex => _activeIndex;

  /// Returns the handle for [index] if loaded in the sliding window.
  VideoPlayerHandle? handleAt(int index) => _slots[index];

  /// Replaces the backing playlist and resets playback slots.
  Future<void> setPlaylist(
    List<MediaItem> items, {
    int initialIndex = 0,
    bool autoPlay = true,
  }) async {
    final epoch = ++_playlistEpoch;
    _warmedLookaheadIds.clear();
    _items = List<MediaItem>.unmodifiable(items);
    if (_items.isEmpty) {
      _activeIndex = -1;
      await _recycleAllSlots();
      return;
    }
    final clamped = initialIndex.clamp(0, _items.length - 1);
    _activeIndex = clamped;
    await _recycleAllSlots();
    if (_disposed || epoch != _playlistEpoch || _activeIndex != clamped) return;
    await activateIndex(clamped, autoPlay: autoPlay);
  }

  /// Activates [index], recycles handles outside `[index - 1, index + 1]`,
  /// pauses neighbors, optionally starts playing [index], and silently preloads
  /// adjacent slots inside the 3-slot window (`index + 1` and `index - 1`),
  /// prioritizing the current swipe direction.
  ///
  /// When [restartIfCached] is `true` and [index] is already cached inside the
  /// sliding window with a non-zero position (e.g. swiping back up with
  /// auto-resume disabled), it seeks back to [Duration.zero] before playing.
  Future<void> activateIndex(
    int index, {
    bool autoPlay = true,
    bool restartIfCached = false,
  }) async {
    if (_disposed || _items.isEmpty) return;
    if (index < 0 || index >= _items.length) return;
    final traceEnabled = kDebugMode || AppDebugLogger.instance.enabled;
    final activateSw = traceEnabled ? (Stopwatch()..start()) : null;
    final previousIndex = _activeIndex;
    final movingBackward = previousIndex > index;
    _activeIndex = index;
    final epoch = _playlistEpoch;

    final keepRangeStart = index - 1;
    final keepRangeEnd = index + 1;

    // 1. Detach handles outside the 3-slot window and mute neighbors immediately
    // so audio never leaks while transitioning.
    final evictHandles = <VideoPlayerHandle>[];
    final evictKeys = _slots.keys
        .where((k) => k < keepRangeStart || k > keepRangeEnd)
        .toList(growable: false);
    for (final key in evictKeys) {
      final handle = _slots.remove(key);
      if (handle != null && !handle.isDisposed) {
        evictHandles.add(handle);
      }
    }

    Future<void> recycleEvicted() async {
      if (evictHandles.isEmpty) return;
      await Future.wait(
        evictHandles.map((handle) async {
          await handle.setVolume(0).catchError((_) {});
          await handle.pause().catchError((_) {});
          await handle.stop().catchError((_) {});
          if (!_disposed && !handle.isDisposed) {
            _recycled.add(handle);
          }
        }),
      );
    }

    final neighborPauseFuture = Future.wait(
      _slots.entries
          .where((entry) => entry.key != index && !entry.value.isDisposed)
          .map((entry) async {
            await entry.value.setVolume(0).catchError((_) {});
            await entry.value.pause().catchError((_) {});
          }),
    );

    final wasCached = _slots.containsKey(index);
    Future<void>? evictFuture;
    if (!wasCached && _recycled.isEmpty && evictHandles.isNotEmpty) {
      // Must finish recycling an evicted handle before creating/opening a new
      // slot so active decoder count stays strictly <= 3.
      await recycleEvicted();
    } else if (evictHandles.isNotEmpty) {
      evictFuture = recycleEvicted();
    }

    // 2. Activate & start playing the target index FIRST (especially instant
    // when preloaded), rather than blocking behind evicted stop() commands.
    if (_disposed || epoch != _playlistEpoch || _activeIndex != index) {
      await neighborPauseFuture;
      if (evictFuture != null) await evictFuture;
      return;
    }
    final currentHandle = await _ensureLoaded(index, autoPlay: autoPlay);
    if (_disposed || epoch != _playlistEpoch || _activeIndex != index) {
      await neighborPauseFuture;
      if (evictFuture != null) await evictFuture;
      return;
    }
    if (currentHandle != null && _activeIndex == index && !_disposed) {
      if (wasCached &&
          restartIfCached &&
          currentHandle.currentPosition > Duration.zero) {
        await currentHandle.seek(Duration.zero);
      }
      await currentHandle.setVolume(100);
      final decision = _decisionFor(index);
      final targetSteady = decision?.steadyTuning ?? activeBufferTuning;
      final targetStartup = decision?.startupTuning ?? startupBufferTuning;
      if (traceEnabled) {
        debugPrint(
          '[PerfTrace] activate idx=$index preloaded=$wasCached '
          'in ${activateSw?.elapsedMilliseconds ?? -1}ms '
          'tier=${decision?.tier.name ?? "fixed"} '
          'bps=${((decision?.estimatedThroughputBps ?? 0) / (1024 * 1024)).toStringAsFixed(1)}MB/s '
          'ttfb=${decision?.lastTtfbMs ?? -1}ms '
          'title=${_items[index].title}',
        );
      }
      // Promote preloaded slot (or cold-opened slot) to the active buffer ceiling.
      if (wasCached) {
        unawaited(currentHandle.applyBufferTuning(targetSteady));
      } else {
        _scheduleActiveBufferEscalation(
          currentHandle,
          index,
          epoch,
          startupTuning: targetStartup,
          steadyTuning: targetSteady,
        );
      }
      if (serializeEvictionBeforePlay) {
        await neighborPauseFuture;
        if (evictFuture != null) {
          await evictFuture;
          evictFuture = null;
        }
        if (_disposed || epoch != _playlistEpoch || _activeIndex != index) {
          return;
        }
      }
      if (autoPlay) {
        await currentHandle.play();
      } else {
        await currentHandle.pause();
      }
    }

    await neighborPauseFuture;
    if (evictFuture != null) {
      await evictFuture;
    }

    final activeDecision = _decisionFor(index);
    final allowPreloadNow =
        activeDecision?.allowNeighborPreload ?? enablePreload;
    if (!allowPreloadNow) return;

    // 3. Silently preload adjacent items inside `[index - 1, index + 1]`
    // paused & muted with lightweight preload buffer limits (4 MB / 2s),
    // prioritizing the current swipe direction.
    final rawOrder = movingBackward
        ? <int>[index - 1, index + 1]
        : <int>[index + 1, index - 1];
    final preloadOrder =
        bidirectionalPreload ? rawOrder : <int>[rawOrder.first];

    final immediateTargets = <int>[];
    final deferredTargets = <int>[];
    var scheduledNetworkPreload = false;
    for (final targetIndex in preloadOrder) {
      if (targetIndex < 0 ||
          targetIndex >= _items.length ||
          _slots.containsKey(targetIndex)) {
        continue;
      }
      final isNetwork = _items[targetIndex].sourceType.isNetworkSource;
      if (isNetwork) {
        if (scheduledNetworkPreload) continue;
        scheduledNetworkPreload = true;
      }
      final shouldDeferItem = isNetwork &&
          (gateNetworkPreloadOnActiveReady || preloadDelay > Duration.zero);
      if (shouldDeferItem) {
        deferredTargets.add(targetIndex);
      } else {
        immediateTargets.add(targetIndex);
      }
    }

    for (final targetIndex in immediateTargets) {
      if (_disposed || epoch != _playlistEpoch || _activeIndex != index) {
        return;
      }
      final loaded = await _ensureLoaded(targetIndex, autoPlay: false);
      if (loaded != null && !_disposed && epoch == _playlistEpoch) {
        onSlotChanged?.call(targetIndex);
      }
    }

    if (deferredTargets.isNotEmpty) {
      unawaited(
        _runDeferredPreloads(
          targets: deferredTargets,
          activeIndexSnapshot: index,
          activeHandle: currentHandle,
          autoPlay: autoPlay,
          movingBackward: movingBackward,
          allowLookahead: activeDecision?.allowMetadataLookahead ?? false,
          epoch: epoch,
        ),
      );
    }
  }

  void _scheduleActiveBufferEscalation(
    VideoPlayerHandle handle,
    int index,
    int epoch, {
    required PlayerBufferTuning startupTuning,
    required PlayerBufferTuning steadyTuning,
  }) {
    if (steadyTuning.maxBytes <= startupTuning.maxBytes) {
      return;
    }
    unawaited(() async {
      await _waitUntilHandleReady(
        handle,
        maxWait: const Duration(milliseconds: 1200),
      );
      if (_disposed ||
          handle.isDisposed ||
          epoch != _playlistEpoch ||
          _activeIndex != index) {
        return;
      }
      await handle.applyBufferTuning(steadyTuning);
    }());
  }

  Future<void> _waitUntilHandleReady(
    VideoPlayerHandle handle, {
    required Duration maxWait,
  }) async {
    if (handle.isDisposed ||
        (handle.isRenderSurfaceReady && !handle.isBuffering)) {
      return;
    }
    final completer = Completer<void>();
    StreamSubscription<bool>? bufSub;
    StreamSubscription<({int width, int height})>? sizeSub;
    Timer? timer;

    void finish() {
      if (completer.isCompleted) return;
      _activeWaitCancelers.remove(finish);
      timer?.cancel();
      unawaited(bufSub?.cancel());
      unawaited(sizeSub?.cancel());
      completer.complete();
    }

    _activeWaitCancelers.add(finish);
    timer = Timer(maxWait, finish);
    bufSub = handle.bufferingStream.listen((buffering) {
      if (!buffering && handle.videoWidth > 0) {
        finish();
      }
    });
    sizeSub = handle.videoSizeStream.listen((size) {
      if (size.width > 0 && size.height > 0 && !handle.isBuffering) {
        finish();
      }
    });

    await completer.future;
  }

  Future<void> _runDeferredPreloads({
    required List<int> targets,
    required int activeIndexSnapshot,
    required VideoPlayerHandle? activeHandle,
    required bool autoPlay,
    required bool movingBackward,
    required bool allowLookahead,
    required int epoch,
  }) async {
    if (gateNetworkPreloadOnActiveReady &&
        autoPlay &&
        activeHandle != null &&
        !activeHandle.isDisposed) {
      await _waitUntilHandleReady(
        activeHandle,
        maxWait: const Duration(milliseconds: 1100),
      );
    } else if (preloadDelay > Duration.zero) {
      await Future<void>.delayed(preloadDelay);
    }

    for (final targetIndex in targets) {
      if (_disposed ||
          epoch != _playlistEpoch ||
          _activeIndex != activeIndexSnapshot) {
        return;
      }
      final loaded = await _ensureLoaded(targetIndex, autoPlay: false);
      if (loaded != null && !_disposed && epoch == _playlistEpoch) {
        onSlotChanged?.call(targetIndex);
      }
    }

    if (allowLookahead &&
        lookaheadResolver != null &&
        !_disposed &&
        epoch == _playlistEpoch &&
        _activeIndex == activeIndexSnapshot) {
      final lookaheadIdx =
          movingBackward ? activeIndexSnapshot - 2 : activeIndexSnapshot + 2;
      if (lookaheadIdx >= 0 && lookaheadIdx < _items.length) {
        final lookaheadItem = _items[lookaheadIdx];
        if (lookaheadItem.sourceType.isNetworkSource &&
            _warmedLookaheadIds.add(lookaheadItem.id)) {
          if (_warmedLookaheadIds.length > 128) {
            _warmedLookaheadIds.remove(_warmedLookaheadIds.first);
          }
          unawaited(lookaheadResolver!(lookaheadItem).catchError((_) {}));
        }
      }
    }
  }

  /// Pauses the currently active player (e.g. when app goes to background).
  Future<void> pauseActive() async {
    final handle = _slots[_activeIndex];
    if (handle != null) {
      await handle.pause();
    }
  }

  /// Mutes and pauses all active/recycled slots without calling `stop()`,
  /// allowing outgoing route transitions to keep the last frame visible.
  Future<void> muteAndPauseAll() async {
    final handles = <VideoPlayerHandle>[
      ..._slots.values,
      ..._inFlightHandles,
    ];
    await Future.wait(
      handles.where((h) => !h.isDisposed).map((handle) async {
        await handle.setVolume(0).catchError((_) {});
        await handle.pause().catchError((_) {});
      }),
    );
  }

  /// Resumes the currently active player (e.g. when returning to Feed tab).
  Future<void> resumeActive() async {
    final handle = _slots[_activeIndex];
    if (handle != null) {
      await handle.play();
    }
  }

  Future<VideoPlayerHandle?> _ensureLoaded(
    int index, {
    required bool autoPlay,
  }) async {
    if (_disposed || index < 0 || index >= _items.length) return null;
    // A swipe can arrive while the next video's URI or player is still opening.
    final pending = _loads[index];
    if (pending != null) return pending;
    if (_slots.containsKey(index)) return _slots[index];
    final load = _openItem(index, autoPlay, _playlistEpoch);
    _loads[index] = load;
    try {
      return await load;
    } finally {
      if (identical(_loads[index], load)) _loads.remove(index);
    }
  }

  Future<VideoPlayerHandle?> _openItem(
    int index,
    bool autoPlay,
    int epoch,
  ) async {
    final item = _items[index];
    final resolved = streamResolver != null
        ? await streamResolver!(item)
        : (uri: await uriResolver(item), headers: item.httpHeaders);
    if (_disposed ||
        epoch != _playlistEpoch ||
        (index - _activeIndex).abs() > 1) {
      return null;
    }
    final handle = _recycled.isNotEmpty
        ? _recycled.removeLast()
        : await engine.createPlayer();

    // Re-check epoch and window after async resolution in case playlist
    // changed or user swiped rapidly.
    if (_disposed ||
        epoch != _playlistEpoch ||
        (index - _activeIndex).abs() > 1) {
      if (!_disposed) {
        await handle.stop();
        _recycled.add(handle);
      } else {
        await handle.dispose();
      }
      return null;
    }

    _inFlightHandles.add(handle);
    try {
      final decision = _decisionFor(index);
      final targetSteady = decision?.steadyTuning ?? activeBufferTuning;
      final targetStartup = decision?.startupTuning ?? startupBufferTuning;
      final targetPreload = decision?.preloadTuning ?? preloadBufferTuning;
      final initialTuning = autoPlay
          ? (targetSteady.maxBytes <= targetStartup.maxBytes
              ? targetSteady
              : targetStartup)
          : targetPreload;
      if (kDebugMode || AppDebugLogger.instance.enabled) {
        debugPrint(
          '[PerfTrace] open_slot idx=$index autoPlay=$autoPlay '
          'buf=${(initialTuning.maxBytes / (1024 * 1024)).toStringAsFixed(0)}MB '
          'title=${_items[index].title}',
        );
      }
      await handle.applyBufferTuning(initialTuning);
      await handle.setVolume(autoPlay ? 100 : 0);
      await handle.open(
        resolved.uri,
        play: autoPlay,
        httpHeaders: resolved.headers,
      );
      // Use live [_activeIndex] check rather than stale [autoPlay] alone so a
      // preloaded slot whose page became active mid-open is not re-paused.
      if ((index != _activeIndex && !autoPlay) || _disposed) {
        await handle.pause();
      } else if (index != _activeIndex) {
        await handle.pause();
      }
    } catch (_) {
      _inFlightHandles.remove(handle);
      await handle.dispose();
      rethrow;
    } finally {
      _inFlightHandles.remove(handle);
    }
    if (_disposed ||
        epoch != _playlistEpoch ||
        (index - _activeIndex).abs() > 1) {
      await handle.setVolume(0).catchError((_) {});
      await handle.pause().catchError((_) {});
      await handle.stop().catchError((_) {});
      if (!_disposed) {
        await handle.setRate(1.0).catchError((_) {});
        _recycled.add(handle);
      } else {
        await handle.dispose();
      }
      return null;
    }
    _slots[index] = handle;
    return handle;
  }

  Future<void> _recycleAllSlots() async {
    final handles = _slots.values.toList(growable: false);
    _slots.clear();
    _loads.clear();
    await Future.wait(
      handles.where((h) => !h.isDisposed).map((handle) async {
        await handle.setVolume(0).catchError((_) {});
        await handle.pause().catchError((_) {});
        await handle.setRate(1.0).catchError((_) {});
        await handle.stop().catchError((_) {});
        _recycled.add(handle);
      }),
    );
  }

  void _cancelPendingWaits() {
    for (final cancel in _activeWaitCancelers.toList(growable: false)) {
      cancel();
    }
    _activeWaitCancelers.clear();
  }

  /// Disposes every player handle in the pool while keeping controller reusable.
  Future<void> disposeAllHandles() async {
    _cancelPendingWaits();
    final all = <VideoPlayerHandle>[
      ..._slots.values,
      ..._recycled,
      ..._inFlightHandles,
    ];
    _slots.clear();
    _recycled.clear();
    _inFlightHandles.clear();
    _playlistEpoch++;
    _loads.clear();
    final active = all.where((h) => !h.isDisposed).toList(growable: false);
    // Silence and pause every decoder concurrently first so no sibling slot
    // keeps playing audio while waiting for sequential native disposal.
    await Future.wait(
      active.map((handle) async {
        await handle.setVolume(0).catchError((_) {});
        await handle.pause().catchError((_) {});
        await handle.stop().catchError((_) {});
      }),
    );
    await Future.wait(
      active.map((handle) => handle.dispose().catchError((_) {})),
    );
  }

  /// Permanently disposes this pool controller and all handles.
  Future<void> dispose() async {
    _disposed = true;
    _playlistEpoch++;
    _cancelPendingWaits();
    await disposeAllHandles();
  }
}
