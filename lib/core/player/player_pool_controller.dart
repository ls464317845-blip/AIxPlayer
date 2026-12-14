import 'dart:async';

import '../models/media_item.dart';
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
  });

  final VideoEngine engine;
  final PlayableUriResolver uriResolver;
  final PlayableStreamResolver? streamResolver;
  final Duration preloadDelay;

  final Map<int, VideoPlayerHandle> _slots = {};
  final List<VideoPlayerHandle> _recycled = [];
  final Set<int> _loadingIndices = {};
  List<MediaItem> _items = const [];
  int _activeIndex = -1;
  int _playlistEpoch = 0;
  bool _disposed = false;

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
    _items = List<MediaItem>.unmodifiable(items);
    if (_items.isEmpty) {
      _activeIndex = -1;
      await _recycleAllSlots();
      return;
    }
    final clamped = initialIndex.clamp(0, _items.length - 1);
    _activeIndex = clamped;
    await _recycleAllSlots();
    if (_disposed || epoch != _playlistEpoch) return;
    await activateIndex(clamped, autoPlay: autoPlay);
  }

  /// Activates [index], recycles handles outside `[index - 1, index + 1]`,
  /// pauses neighbors, optionally starts playing [index], and silently preloads `index + 1`.
  Future<void> activateIndex(int index, {bool autoPlay = true}) async {
    if (_disposed || _items.isEmpty) return;
    if (index < 0 || index >= _items.length) return;
    _activeIndex = index;

    final keepRangeStart = index - 1;
    final keepRangeEnd = index + 1;

    // 1. Recycle handles outside the 3-slot window without tearing down libmpv.
    final evictKeys = _slots.keys
        .where((k) => k < keepRangeStart || k > keepRangeEnd)
        .toList(growable: false);
    for (final key in evictKeys) {
      final handle = _slots.remove(key);
      if (handle != null && !handle.isDisposed) {
        await handle.pause();
        await handle.stop();
        _recycled.add(handle);
      }
    }

    // 2. Pause neighbors inside the window.
    for (final entry in _slots.entries) {
      if (entry.key != index) {
        await entry.value.pause();
        await entry.value.setVolume(0);
      }
    }

    // 3. Ensure active index is loaded and playing/paused per [autoPlay].
    final currentHandle = await _ensureLoaded(index, autoPlay: autoPlay);
    if (currentHandle != null && _activeIndex == index && !_disposed) {
      await currentHandle.setVolume(100);
      if (autoPlay) {
        await currentHandle.play();
      } else {
        await currentHandle.pause();
      }
    }

    // 4. Silently preload next item (index + 1) paused & muted, optionally
    // staggered so it does not compete with active stream startup over SMB.
    final nextIndex = index + 1;
    if (nextIndex < _items.length && !_slots.containsKey(nextIndex)) {
      if (preloadDelay > Duration.zero) {
        unawaited(
          Future<void>.delayed(preloadDelay, () async {
            if (_disposed || _activeIndex != index) return;
            await _ensureLoaded(nextIndex, autoPlay: false);
          }),
        );
      } else {
        await _ensureLoaded(nextIndex, autoPlay: false);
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
    if (_slots.containsKey(index)) return _slots[index];
    if (_loadingIndices.contains(index)) return null;

    _loadingIndices.add(index);
    final epoch = _playlistEpoch;
    try {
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

      _slots[index] = handle;
      await handle.setVolume(autoPlay ? 100 : 0);
      await handle.open(
        resolved.uri,
        play: autoPlay,
        httpHeaders: resolved.headers,
      );
      if (_disposed || epoch != _playlistEpoch) {
        await handle.pause();
        await handle.stop();
        _slots.remove(index);
        if (!_disposed) {
          _recycled.add(handle);
        } else {
          await handle.dispose();
        }
        return null;
      }
      if (!autoPlay) {
        await handle.pause();
      }
      return handle;
    } finally {
      _loadingIndices.remove(index);
    }
  }

  Future<void> _recycleAllSlots() async {
    final handles = _slots.values.toList(growable: false);
    _slots.clear();
    _loadingIndices.clear();
    for (final handle in handles) {
      if (!handle.isDisposed) {
        await handle.pause();
        await handle.stop();
        _recycled.add(handle);
      }
    }
  }

  /// Disposes every player handle in the pool while keeping controller reusable.
  Future<void> disposeAllHandles() async {
    final all = <VideoPlayerHandle>[
      ..._slots.values,
      ..._recycled,
    ];
    _slots.clear();
    _recycled.clear();
    _loadingIndices.clear();
    for (final handle in all) {
      if (!handle.isDisposed) {
        await handle.dispose();
      }
    }
  }

  /// Permanently disposes this pool controller and all handles.
  Future<void> dispose() async {
    _disposed = true;
    _playlistEpoch++;
    await disposeAllHandles();
  }
}
