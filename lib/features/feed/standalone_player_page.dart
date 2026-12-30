import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

import '../../core/browser/hls_downloader.dart';
import '../../core/cache/network_cache_policy.dart';
import '../../core/cache/network_video_cache.dart';
import '../../core/config/pro_features.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/models/media_item.dart';
import '../../core/player/letterbox_detector.dart';
import '../../core/player/player_pool_controller.dart';
import '../../core/player/screen_brightness_bridge.dart';
import '../../core/player/video_engine.dart';
import '../../core/providers/app_providers.dart';
import '../../core/sources/local_file_probe.dart';
import '../../core/sources/media_source.dart';
import '../../core/sources/source_factory.dart';
import '../../core/sources/system_cast_bridge.dart';
import '../../core/storage/media_stats_repository.dart';
import '../../core/ui/ios_download_destination_dialog.dart';
import '../../core/ui/quick_snackbar.dart';
import '../../core/ui/system_ui_helper.dart';
import '../../core/upload/nas_upload_task.dart';
import '../library/widgets/nas_upload_target_sheet.dart';
import 'feed_controller.dart';
import 'feed_page.dart';
import 'playback_view_tracker.dart';
import 'widgets/playback_options_sheet.dart';
import 'widgets/tag_editor_sheet.dart';

/// Standalone fullscreen video player route pushed from Library or Browser tabs.
///
/// Reuses the exact same player kernel, gestures, hold-speed lock, widened
/// progress scrubber, and long-press menu as [FeedPage], while keeping the
/// user's current bottom tab and [feedControllerProvider] queue untouched.
class StandaloneVideoPlayerPage extends ConsumerStatefulWidget {
  const StandaloneVideoPlayerPage({
    super.key,
    required this.items,
    this.initialIndex = 0,
    this.title,
    this.onLastViewedChanged,
  });

  final List<MediaItem> items;
  final int initialIndex;
  final String? title;
  final ValueChanged<MediaItem?>? onLastViewedChanged;

  static Future<MediaItem?> open(
    BuildContext context, {
    required List<MediaItem> items,
    int initialIndex = 0,
    String? title,
  }) async {
    MediaItem? lastViewed = items.isNotEmpty
        ? items[initialIndex.clamp(0, items.length - 1)]
        : null;
    final popped = await Navigator.of(context).push<MediaItem?>(
      MaterialPageRoute<MediaItem?>(
        builder: (_) => StandaloneVideoPlayerPage(
          items: items,
          initialIndex: initialIndex,
          title: title,
          onLastViewedChanged: (item) => lastViewed = item,
        ),
      ),
    );
    return popped ?? lastViewed;
  }

  @override
  ConsumerState<StandaloneVideoPlayerPage> createState() =>
      _StandaloneVideoPlayerPageState();
}

class _StandaloneVideoPlayerPageState
    extends ConsumerState<StandaloneVideoPlayerPage>
    with WidgetsBindingObserver {
  late List<MediaItem> _items;
  late int _currentIndex;
  late final PageController _pageController;
  late final PlayerPoolController _pool;

  PlaybackViewTracker _viewTracker = PlaybackViewTracker();
  String? _trackedItemId;
  int _cacheActivePlayMs = 0;
  bool _cacheTriggeredForItem = false;
  bool _isTrackingBuffering = false;
  Duration _lastCacheTickPosition = Duration.zero;
  int _lastSavedPositionMs = -1;
  int _thumbActivePlayMs = 0;
  bool _thumbCaptureAttemptedForItem = false;
  Duration _lastThumbTickPosition = Duration.zero;
  bool _autoResumeCheckedForItem = false;
  String? _resumeTipText;
  Timer? _resumeTipTimer;
  Timer? _viewTickTimer;
  late final MediaStatsRepository _statsRepo;
  late final NetworkVideoCache _networkVideoCache;
  bool _disposing = false;
  Timer? _autoClearTimer;
  Timer? _networkStallCheckTimer;
  bool _wasPlayingForAutoClear = false;
  String? _playbackErrorMessage;
  String? _playbackErrorItemId;
  late final _thumbnailService = ref.read(thumbnailServiceProvider);
  bool _holdsThumbPriority = false;

  void _setThumbPlaybackPriority(bool active) {
    if (_holdsThumbPriority == active) return;
    _holdsThumbPriority = active;
    try {
      if (active) {
        _thumbnailService.acquirePlaybackPriority();
      } else {
        _thumbnailService.releasePlaybackPriority();
      }
    } catch (_) {}
  }
  StreamSubscription<bool>? _completedSub;
  StreamSubscription<bool>? _trackingBufferingSub;
  StreamSubscription<int>? _speedSub;
  int _streamSpeedBps = 0;

  FeedPlaybackMode _playbackMode = FeedPlaybackMode.sequential;
  double _playbackRate = 1.0;
  bool _isSpeedLocked = false;
  double _volume = 100.0;
  double? _customBrightness;
  bool _clearScreenMode = false;
  bool _autoOverlayHidden = false;
  bool _isLandscape = false;
  bool _isScreenLocked = false;
  bool _isMultiTouchZooming = false;
  String? _zoomItemId;
  double _zoomScale = 1.0;
  final LetterboxLandscapeFitTracker<VideoFitMode> _letterboxFitTracker =
      LetterboxLandscapeFitTracker<VideoFitMode>();

  double _zoomScaleFor(String itemId) =>
      _zoomItemId == itemId ? _zoomScale : 1.0;

  void _setZoomScale(String itemId, double scale) {
    final clamped = scale.clamp(0.5, 4.0);
    final normalized = (clamped - 1.0).abs() <= 0.015 ? 1.0 : clamped;
    if (_zoomItemId == itemId && (_zoomScale - normalized).abs() <= 0.005) {
      return;
    }
    setState(() {
      _zoomItemId = itemId;
      _zoomScale = normalized;
    });
  }

  MediaItem? get _currentItem {
    if (_items.isEmpty || _currentIndex < 0 || _currentIndex >= _items.length) {
      return null;
    }
    return _items[_currentIndex];
  }

  void _notifyLastViewedChanged() {
    widget.onLastViewedChanged?.call(_currentItem);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _statsRepo = ref.read(mediaStatsRepositoryProvider);
    _networkVideoCache = ref.read(networkVideoCacheProvider);
    _items = List<MediaItem>.of(widget.items);
    _currentIndex = _items.isEmpty
        ? 0
        : widget.initialIndex.clamp(0, _items.length - 1);
    _notifyLastViewedChanged();
    final initialPrefs = ref.read(appPreferencesProvider);
    _pageController = PageController(initialPage: _currentIndex);
    _pageController.addListener(_handlePageScrollHint);
    _setThumbPlaybackPriority(true);
    _pool = PlayerPoolController(
      engine: ref.read(videoEngineProvider),
      uriResolver: _resolvePlayableUri,
      streamResolver: _resolvePlayableStream,
      preloadDelay: const Duration(milliseconds: 120),
      activeBufferTuning: initialPrefs.playerBufferPreset.toBufferTuning(),
      enablePreload: initialPrefs.feedPreloadMode.isEnabled,
      bidirectionalPreload: initialPrefs.feedPreloadMode.isBidirectional,
      gateNetworkPreloadOnActiveReady: true,
      decisionProvider: (item) => evaluateAndApplyStreamPolicy(ref, item),
      lookaheadResolver: (item) => warmUpLookaheadItem(ref, item),
      onSlotChanged: (_) {
        if (!_disposing && mounted) {
          setState(() {});
        }
      },
    );
    _speedSub = ref
        .read(mediaSourceRegistryProvider)
        .streamSpeedBytesPerSecond
        .listen((bps) {
      if (!_disposing && mounted && bps != _streamSpeedBps) {
        setState(() => _streamSpeedBps = bps);
      }
    });

    Future.microtask(() {
      if (!mounted || _disposing) return;
      _syncSystemUiMode();
      // Ensure any active background feed player stops before standalone playback.
      ref.read(activePauseHookProvider)?.call();
      if (_items.isEmpty) return;
      final initialItem = _currentItem;
      if (initialItem != null) {
        _scheduleNetworkStallCheck(initialItem);
      }
      unawaited(
        _pool
            .setPlaylist(
              _items,
              initialIndex: _currentIndex,
              autoPlay: true,
            )
            .then((_) {
          if (!mounted || _disposing) return;
          final handle = _pool.handleAt(_currentIndex);
          if ((_playbackRate - 1.0).abs() > 0.01) {
            unawaited(handle?.setRate(_playbackRate));
          }
          if ((_volume - 100.0).abs() > 0.5) {
            unawaited(handle?.setVolume(_volume));
          }
          _bindViewTracker(_currentItem, handle, reset: true);
          setState(() {});
        }).catchError((Object error) {
          if (!mounted || _disposing || initialItem == null) return;
          _handlePlaybackOpenError(initialItem, error);
        }),
      );
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !_disposing && mounted) {
      _syncSystemUiMode();
    }
  }

  void _syncSystemUiMode() {
    if (_disposing || !mounted) return;
    final tab = ref.read(navigationTabProvider);
    final hideStatusBar =
        ref.read(appPreferencesProvider).immersivePlaybackHideStatusBar;
    _keepImmersiveOnExit = tab == 0 && hideStatusBar;
    unawaited(
      applyPlaybackSystemUiMode(
        immersive: _isLandscape || _clearScreenMode || hideStatusBar,
      ),
    );
  }

  bool _keepImmersiveOnExit = false;

  void _restoreSystemUiOnExit() {
    unawaited(applyPlaybackSystemUiMode(immersive: _keepImmersiveOnExit));
    if (_isLandscape || _clearScreenMode) {
      unawaited(SystemChrome.setPreferredOrientations(const []));
    }
  }

  void _handlePageScrollHint() {
    if (_disposing || !mounted || !_pageController.hasClients) return;
    final page = _pageController.page;
    if (page == null) return;
    final delta = page - _currentIndex;
    if (delta.abs() >= 0.15 && delta.abs() < 0.95) {
      _pool.hintSwipeDirection(delta > 0 ? _currentIndex + 1 : _currentIndex - 1);
    }
  }

  @override
  void dispose() {
    _disposing = true;
    _setThumbPlaybackPriority(false);
    _pageController.removeListener(_handlePageScrollHint);
    WidgetsBinding.instance.removeObserver(this);
    try {
      _persistCurrentPositionNow();
    } catch (_) {}
    _networkVideoCache.pauseAutoCacheTasks();
    _resumeTipTimer?.cancel();
    _viewTickTimer?.cancel();
    _autoClearTimer?.cancel();
    _networkStallCheckTimer?.cancel();
    unawaited(_completedSub?.cancel());
    unawaited(_trackingBufferingSub?.cancel());
    unawaited(_speedSub?.cancel());
    _restoreSystemUiOnExit();
    _pageController.dispose();
    unawaited(_pool.dispose());
    super.dispose();
  }

  void _cancelAutoClearTimer() {
    _autoClearTimer?.cancel();
    _autoClearTimer = null;
  }

  void _scheduleAutoClearTimer() {
    _cancelAutoClearTimer();
    if (!mounted ||
        _isLandscape ||
        _clearScreenMode ||
        _autoOverlayHidden ||
        _isScreenLocked) {
      return;
    }
    final prefs = ref.read(appPreferencesProvider);
    if (prefs.portraitGesturePreset != GesturePreset.classicSwipe) return;
    final delay = prefs.effectivePortraitAutoClearDuration;
    if (delay == null) return;
    _autoClearTimer = Timer(delay, () {
      if (!mounted ||
          _isLandscape ||
          _clearScreenMode ||
          _autoOverlayHidden ||
          _isScreenLocked) {
        return;
      }
      final activeHandle = _pool.handleAt(_currentIndex);
      if (activeHandle?.isPlaying == true) {
        setState(() => _autoOverlayHidden = true);
      }
    });
  }

  void _wakeAutoOverlay() {
    if (_autoOverlayHidden) {
      setState(() => _autoOverlayHidden = false);
    }
    _scheduleAutoClearTimer();
  }

  void _setClearScreen(bool enabled) {
    setState(() {
      _clearScreenMode = enabled;
      if (enabled) _autoOverlayHidden = false;
    });
    _syncSystemUiMode();
    if (enabled) {
      _cancelAutoClearTimer();
    } else {
      _scheduleAutoClearTimer();
    }
  }

  void _setLandscape(bool landscape) {
    setState(() {
      _isLandscape = landscape;
      _zoomItemId = null;
      _zoomScale = 1.0;
      if (!landscape) _isScreenLocked = false;
    });
    _syncSystemUiMode();
    if (landscape) {
      unawaited(
        SystemChrome.setPreferredOrientations(const [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]),
      );
    } else {
      unawaited(
        SystemChrome.setPreferredOrientations(const [
          DeviceOrientation.portraitUp,
        ]),
      );
    }
  }

  Future<Uri> _resolvePlayableUri(MediaItem item) async {
    if (item.sourceType.isNetworkSource) {
      final cache = ref.read(networkVideoCacheProvider);
      final downloadedUri = await cache.getDownloadedFileUri(item.id);
      if (downloadedUri != null) {
        return downloadedUri;
      }
      final prefs = ref.read(appPreferencesProvider);
      final cachedUri = await cache.getCachedFileUri(
        item.id,
        maxAge: prefs.networkCacheRetention.maxAge,
      );
      if (cachedUri != null) {
        return cachedUri;
      }
    }
    final sources = await ref.read(mediaStatsRepositoryProvider).getSources();
    final config = sources.where((s) => s.id == item.sourceId).firstOrNull;
    if (config == null) {
      return resolveStandaloneLocalUri(item.uri);
    }
    final source =
        await ref.read(mediaSourceRegistryProvider).getOrCreate(config);
    return source.resolvePlayableUri(item);
  }

  Future<({Uri uri, Map<String, String> headers})> _resolvePlayableStream(
    MediaItem item,
  ) async {
    if (item.sourceType.isNetworkSource) {
      final cache = ref.read(networkVideoCacheProvider);
      final downloadedUri = await cache.getDownloadedFileUri(item.id);
      if (downloadedUri != null) {
        return (uri: downloadedUri, headers: const <String, String>{});
      }
      final prefs = ref.read(appPreferencesProvider);
      final cachedUri = await cache.getCachedFileUri(
        item.id,
        maxAge: prefs.networkCacheRetention.maxAge,
      );
      if (cachedUri != null) {
        return (uri: cachedUri, headers: const <String, String>{});
      }
    }
    final sources = await ref.read(mediaStatsRepositoryProvider).getSources();
    final config = sources.where((s) => s.id == item.sourceId).firstOrNull;
    if (config == null) {
      return (
        uri: await resolveStandaloneLocalUri(item.uri),
        headers: item.httpHeaders,
      );
    }
    final registry = ref.read(mediaSourceRegistryProvider);
    final source = await registry.getOrCreate(config);
    final resolved = await source.resolvePlayableStream(item);
    if (item.sourceType.isNetworkSource) {
      final cachedProxyUri = await registry.resolveCachedProxyUri(
        item,
        directUri: resolved.uri,
        headers: resolved.headers,
      );
      if (cachedProxyUri != null) {
        return (uri: cachedProxyUri, headers: const <String, String>{});
      }
    }
    return resolved;
  }

  Future<void> _triggerBackgroundNetworkCache(
    MediaItem item, {
    bool forceManual = false,
  }) async {
    if (!item.sourceType.isNetworkSource) return;
    if (!forceManual && item.sourceType != MediaSourceType.smb) return;
    final cache = ref.read(networkVideoCacheProvider);
    if (cache.isOriginDownloading(item.id) ||
        await cache.getDownloadedFileUri(item.id) != null) {
      return;
    }
    final prefs = ref.read(appPreferencesProvider);
    if (!forceManual &&
        prefs.networkCacheStrategy == NetworkCacheStrategy.disabled) {
      return;
    }

    final uri = Uri.tryParse(item.uri);
    final isHls = uri != null && uri.path.toLowerCase().endsWith('.m3u8');

    if (item.sourceType == MediaSourceType.smb) {
      final sources = await ref.read(mediaStatsRepositoryProvider).getSources();
      final config = sources.where((s) => s.id == item.sourceId).firstOrNull;
      if (config == null) return;
      final ext = p.extension(item.relativePath);
      final registry = ref.read(mediaSourceRegistryProvider);
      await ref.read(networkVideoCacheProvider).cacheFromStream(
            itemId: item.id,
            title: item.title,
            expectedTotalBytes: item.sizeBytes,
            extensionHint: ext.isEmpty ? '.mp4' : ext,
            triggerSource: forceManual
                ? CacheTriggerSource.manual
                : CacheTriggerSource.auto,
            openStream: () => registry.openDownloadStream(config, item),
            maxAge: prefs.networkCacheRetention.maxAge,
            maxBytes: prefs.networkCacheMaxSize.maxBytes,
          );
      return;
    }

    if (uri == null || (!uri.isScheme('http') && !uri.isScheme('https'))) {
      return;
    }
    final rawExt = p.extension(uri.path);
    final extHint = isHls ? '.ts' : (rawExt.isEmpty ? '.mp4' : rawExt);
    await ref.read(networkVideoCacheProvider).cacheFromStream(
          itemId: item.id,
          title: item.title,
          expectedTotalBytes: item.sizeBytes,
          extensionHint: extHint,
          triggerSource:
              forceManual ? CacheTriggerSource.manual : CacheTriggerSource.auto,
          openStream: () async {
            if (isHls) {
              return HlsSegmentStream.open(
                playlistUri: uri,
                headers: item.httpHeaders,
              );
            }
            final req = http.Request('GET', uri)
              ..headers.addAll(item.httpHeaders);
            final streamed = await http.Client().send(req);
            return streamed.stream;
          },
          maxAge: prefs.networkCacheRetention.maxAge,
          maxBytes: prefs.networkCacheMaxSize.maxBytes,
        );
  }

  Future<void> _handleToggleManualNetworkCache(
    MediaItem item, {
    required bool currentlyCached,
  }) async {
    final l10n = AppLocalizations.of(context);
    if (currentlyCached) {
      await ref.read(networkVideoCacheProvider).removeCachedItem(item.id);
      if (!mounted) return;
      _showFeedback(l10n.s.feedLocalCacheDeleted);
      return;
    }
    _showFeedback(l10n.s.feedLocalCacheStarted);
    unawaited(_triggerBackgroundNetworkCache(item, forceManual: true));
  }

  Future<void> _handleDownloadNetworkItem(
    MediaItem item, {
    required bool alreadyDownloaded,
    required bool currentlyCached,
  }) async {
    final l10n = AppLocalizations.of(context);
    if (alreadyDownloaded) {
      _showFeedback(l10n.s.feedAlreadyDownloadedPermanent);
      return;
    }
    final destination = await resolveIosDestination(context, ref);
    if (destination == null || !mounted) return;
    final cache = ref.read(networkVideoCacheProvider);
    if (currentlyCached) {
      _showFeedback(l10n.s.feedPromotingCacheToDownload);
      final res = await cache.promoteCacheToDownload(
        item.id,
        title: item.title,
        saveToPhotos: destination == IosDownloadSaveLocation.photos,
        savePrivately: destination == IosDownloadSaveLocation.privateMedia,
      );
      if (!mounted) return;
      _showFeedback(
        res != null
            ? l10n.s.feedPromotedToDestination(
                formatDownloadDestinationLabel(res.uri),
              )
            : l10n.s.feedPromoteFailedRetry,
      );
      return;
    }

    _showFeedback(
      l10n.s.feedPermanentDownloadStarted(
        formatPendingDownloadTargetLabel(destination),
      ),
    );
    unawaited(
      cache.enqueueNetworkItemDownload(
        item: item,
        saveToPhotos: destination == IosDownloadSaveLocation.photos,
        savePrivately: destination == IosDownloadSaveLocation.privateMedia,
        openStream: () async {
          if (item.sourceType == MediaSourceType.smb) {
            final sources =
                await ref.read(mediaStatsRepositoryProvider).getSources();
            final config =
                sources.where((s) => s.id == item.sourceId).firstOrNull;
            if (config == null) return null;
            return ref
                .read(mediaSourceRegistryProvider)
                .openDownloadStream(config, item);
          }
          final uri = Uri.tryParse(item.uri);
          if (uri == null ||
              (!uri.isScheme('http') && !uri.isScheme('https'))) {
            return null;
          }
          if (uri.path.toLowerCase().endsWith('.m3u8')) {
            return HlsSegmentStream.open(
              playlistUri: uri,
              headers: item.httpHeaders,
            );
          }
          final req = http.Request('GET', uri)
            ..headers.addAll(item.httpHeaders);
          final streamed = await http.Client().send(req);
          return streamed.stream;
        },
      ),
    );
  }

  void _persistCurrentPositionNow({bool forceZero = false}) {
    final trackedId = _trackedItemId;
    if (trackedId == null) return;
    final activeHandle = _pool.handleAt(_currentIndex);
    if (activeHandle == null && !forceZero) return;
    final posMs = forceZero ? 0 : activeHandle!.currentPosition.inMilliseconds;
    final durMs = activeHandle == null
        ? 0
        : (activeHandle.currentDuration > Duration.zero
            ? activeHandle.currentDuration.inMilliseconds
            : (_currentItem?.durationMs ?? 0));
    final normalizedPosMs =
        (!forceZero && durMs > 0 && posMs >= durMs - 5000) ? 0 : posMs;
    if (!forceZero && normalizedPosMs < 5000) return;
    if (_lastSavedPositionMs == normalizedPosMs) return;
    _lastSavedPositionMs = normalizedPosMs;
    final rate = durMs > 0 ? (normalizedPosMs / durMs).clamp(0.0, 1.0) : 0.0;
    final idx = _items.indexWhere((e) => e.id == trackedId);
    if (idx != -1) {
      _items[idx] = _items[idx].copyWith(lastPositionMs: normalizedPosMs);
    }
    unawaited(
      _statsRepo.recordPlayback(
        itemId: trackedId,
        positionMs: normalizedPosMs,
        completionRate: rate,
        incrementPlayCount: false,
      ),
    );
  }

  String _formatResumeTimestamp(int positionMs) {
    final totalSec = (positionMs / 1000).floor();
    final h = totalSec ~/ 3600;
    final m = (totalSec % 3600) ~/ 60;
    final s = totalSec % 60;
    if (h > 0) {
      return '$h:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  void _maybeAutoResume(
    MediaItem item,
    VideoPlayerHandle handle,
    Duration dur,
  ) {
    if (_autoResumeCheckedForItem) return;
    final durMs = dur.inMilliseconds;
    if (durMs <= 0) return;
    _autoResumeCheckedForItem = true;
    final prefs = ref.read(appPreferencesProvider);
    if (!shouldAutoResumePlayback(
      enabled: prefs.autoResumeEnabled,
      minDurationMinutes: prefs.autoResumeMinDurationMinutes,
      lastPositionMs: item.lastPositionMs,
      totalDurationMs: durMs,
    )) {
      return;
    }
    final targetMs = item.lastPositionMs;
    _lastSavedPositionMs = targetMs;
    unawaited(handle.seek(Duration(milliseconds: targetMs)));
    if (prefs.autoResumeShowToast && mounted) {
      _resumeTipTimer?.cancel();
      setState(() {
        _resumeTipText = AppLocalizations.of(context).s.feedResumedAtPosition(
          _formatResumeTimestamp(targetMs),
        );
      });
      _resumeTipTimer = Timer(const Duration(milliseconds: 2500), () {
        if (mounted) {
          setState(() => _resumeTipText = null);
        }
      });
    }
  }

  void _bindViewTracker(
    MediaItem? item,
    VideoPlayerHandle? handle, {
    required bool reset,
  }) {
    const tickInterval = Duration(milliseconds: 250);
    if (reset || item?.id != _trackedItemId) {
      if (_trackedItemId != null && _trackedItemId != item?.id) {
        _persistCurrentPositionNow();
        _networkVideoCache.pauseAutoCacheTasks(exceptItemId: item?.id);
      }
      _viewTracker = PlaybackViewTracker();
      _trackedItemId = item?.id;
      _cacheActivePlayMs = 0;
      _cacheTriggeredForItem = false;
      _isTrackingBuffering = false;
      _lastCacheTickPosition = Duration.zero;
      _lastSavedPositionMs = -1;
      _thumbActivePlayMs = 0;
      _thumbCaptureAttemptedForItem = false;
      _lastThumbTickPosition = Duration.zero;
      _autoResumeCheckedForItem = false;
      _wasPlayingForAutoClear = false;
      _autoOverlayHidden = false;
      _cancelAutoClearTimer();
    }

    _viewTickTimer?.cancel();
    unawaited(_completedSub?.cancel());
    _completedSub = null;
    unawaited(_trackingBufferingSub?.cancel());
    _trackingBufferingSub = null;

    if (item == null) return;

    if (handle != null) {
      _completedSub = handle.completedStream.listen((completed) {
        if (!completed) return;
        _viewTracker.onLoopRestarted();
        _persistCurrentPositionNow(forceZero: true);
        if (_playbackMode == FeedPlaybackMode.singleLoop) {
          unawaited(handle.seek(Duration.zero));
          unawaited(handle.play());
        } else {
          _maybeAutoAdvance();
        }
      });
      _trackingBufferingSub = handle.bufferingStream.listen((buffering) {
        _isTrackingBuffering = buffering;
      });
    }

    _viewTickTimer = Timer.periodic(tickInterval, (_) {
      if (!mounted) return;
      final active = _currentItem;
      if (active == null || active.id != item.id) return;
      final activeHandle = _pool.handleAt(_currentIndex);
      if (activeHandle == null) return;

      final pos = activeHandle.currentPosition;
      final dur = activeHandle.currentDuration > Duration.zero
          ? activeHandle.currentDuration
          : Duration(milliseconds: item.durationMs);

      _maybeAutoResume(item, activeHandle, dur);

      if (activeHandle.isPlaying) {
        if (!_wasPlayingForAutoClear) {
          _wasPlayingForAutoClear = true;
          _scheduleAutoClearTimer();
        }
        final posMs = pos.inMilliseconds;
        if (posMs >= 5000 && (posMs - _lastSavedPositionMs).abs() >= 5000) {
          _persistCurrentPositionNow();
        }
      } else if (_wasPlayingForAutoClear) {
        _wasPlayingForAutoClear = false;
        _cancelAutoClearTimer();
        _persistCurrentPositionNow();
      }

      final countedNow = _viewTracker.onTick(
        isPlaying: activeHandle.isPlaying,
        elapsedDelta: tickInterval,
        position: pos,
        totalDuration: dur,
      );
      if (countedNow) {
        final durMs = dur.inMilliseconds;
        final rate = durMs > 0
            ? (pos.inMilliseconds / durMs).clamp(0.0, 1.0)
            : 0.3;
        final now = DateTime.now();
        final idx = _items.indexWhere((e) => e.id == item.id);
        if (idx != -1 && mounted) {
          final old = _items[idx];
          setState(() {
            _items[idx] = old.copyWith(
              playCount: old.playCount + 1,
              lastPlayedAt: now,
              lastPositionMs: pos.inMilliseconds,
              completionRate:
                  rate > old.completionRate ? rate : old.completionRate,
            );
          });
        }
        unawaited(
          ref
              .read(mediaStatsRepositoryProvider)
              .recordPlayback(
                itemId: item.id,
                positionMs: pos.inMilliseconds,
                completionRate: rate,
              )
              .then((_) {
            if (mounted) {
              ref.read(localLibraryRevisionProvider.notifier).bump();
            }
          }),
        );
      }

      if (item.sourceType == MediaSourceType.smb &&
          !_cacheTriggeredForItem &&
          activeHandle.isPlaying &&
          !_isTrackingBuffering &&
          pos != _lastCacheTickPosition) {
        _lastCacheTickPosition = pos;
        _cacheActivePlayMs += tickInterval.inMilliseconds;
        final durMs = dur.inMilliseconds;
        final progressRatio =
            durMs > 0 ? (pos.inMilliseconds / durMs).clamp(0.0, 1.0) : 0.0;
        final strategy = ref.read(appPreferencesProvider).networkCacheStrategy;
        if (strategy.shouldTrigger(
          activePlayMs: _cacheActivePlayMs,
          progressRatio: progressRatio,
        )) {
          _cacheTriggeredForItem = true;
          unawaited(_triggerBackgroundNetworkCache(item));
        }
      }

      if (!_thumbCaptureAttemptedForItem &&
          activeHandle.isPlaying &&
          !_isTrackingBuffering &&
          activeHandle.videoWidth > 0 &&
          activeHandle.videoHeight > 0 &&
          pos != _lastThumbTickPosition) {
        _lastThumbTickPosition = pos;
        _thumbActivePlayMs += tickInterval.inMilliseconds;
        if (_thumbActivePlayMs >= 3000) {
          _thumbCaptureAttemptedForItem = true;
          final policy = ref.read(appPreferencesProvider).networkThumbnailPolicy;
          if (!item.sourceType.isNetworkSource ||
              policy != NetworkThumbnailPolicy.disabled) {
            unawaited(
              ref
                  .read(thumbnailServiceProvider)
                  .captureFromActivePlayer(item, activeHandle),
            );
          }
        }
      }
    });
  }

  void _maybeAutoAdvance() {
    if (!mounted) return;
    if (!ref.read(appPreferencesProvider).autoPlayNext) return;
    if (_playbackMode == FeedPlaybackMode.singleLoop) return;
    if (_items.length < 2 || !_pageController.hasClients) return;
    final next = _currentIndex + 1;
    if (next >= _items.length) {
      if (_playbackMode == FeedPlaybackMode.listLoop) {
        _pageController.jumpToPage(0);
        unawaited(_onPageChanged(0));
      }
    } else {
      unawaited(
        _pageController.nextPage(
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
        ),
      );
    }
  }

  void _scheduleNetworkStallCheck(MediaItem item) {
    _networkStallCheckTimer?.cancel();
    if (!item.sourceType.isNetworkSource) return;
    _networkStallCheckTimer = Timer(const Duration(seconds: 5), () async {
      if (!mounted || _currentItem?.id != item.id) return;
      final handle = _pool.handleAt(_currentIndex);
      if (handle != null &&
          (handle.currentDuration > Duration.zero ||
              handle.currentPosition > Duration.zero)) {
        return;
      }
      final cache = ref.read(networkVideoCacheProvider);
      if (await cache.getDownloadedFileUri(item.id) != null) return;
      final prefs = ref.read(appPreferencesProvider);
      if (await cache.getCachedFileUri(
            item.id,
            maxAge: prefs.networkCacheRetention.maxAge,
          ) !=
          null) {
        return;
      }
      final sources = await ref.read(mediaStatsRepositoryProvider).getSources();
      final cfg = sources.where((s) => s.id == item.sourceId).firstOrNull;
      if (cfg == null) return;
      final error = await ref
          .read(mediaSourceRegistryProvider)
          .checkSourceReachable(cfg);
      if (!mounted || _currentItem?.id != item.id || error == null) return;
      setState(() {
        _playbackErrorMessage = error;
        _playbackErrorItemId = item.id;
      });
      _showFeedback(error, duration: const Duration(seconds: 4));
    });
  }

  void _handlePlaybackOpenError(MediaItem item, Object error) {
    _networkStallCheckTimer?.cancel();
    final l10n = AppLocalizations.of(context);
    final msg = item.sourceType.isNetworkSource
        ? l10n.s.feedNetworkPlayFailed
        : l10n.s.feedVideoLoadFailedDetail(error.toString());
    setState(() {
      _playbackErrorMessage = msg;
      _playbackErrorItemId = item.id;
    });
    _showFeedback(msg, duration: const Duration(seconds: 4));
  }

  Future<void> _retryCurrentVideo() async {
    final item = _currentItem;
    if (item == null) return;
    setState(() {
      _playbackErrorMessage = null;
      _playbackErrorItemId = null;
    });
    _scheduleNetworkStallCheck(item);
    try {
      await _pool.setPlaylist(
        _items,
        initialIndex: _currentIndex,
        autoPlay: true,
      );
      if (!mounted || _currentItem?.id != item.id) return;
      final handle = _pool.handleAt(_currentIndex);
      if ((_playbackRate - 1.0).abs() > 0.01) {
        unawaited(handle?.setRate(_playbackRate));
      }
      if ((_volume - 100.0).abs() > 0.5) {
        unawaited(handle?.setVolume(_volume));
      }
      _bindViewTracker(item, handle, reset: true);
      setState(() {});
    } catch (e) {
      if (!mounted) return;
      _handlePlaybackOpenError(item, e);
    }
  }

  Future<void> _onPageChanged(int index) async {
    if (!mounted || index < 0 || index >= _items.length) return;
    final item = _items[index];
    if (item.sourceType.isNetworkSource) {
      ref.read(adaptiveStreamPolicyProvider).recordSwipeTransition();
    }
    final itemId = item.id;
    if (_autoOverlayHidden) {
      setState(() => _autoOverlayHidden = false);
    }
    setState(() {
      _currentIndex = index;
      _zoomItemId = null;
      _zoomScale = 1.0;
      if (_playbackErrorItemId != itemId) {
        _playbackErrorMessage = null;
        _playbackErrorItemId = null;
      }
    });
    _notifyLastViewedChanged();
    _scheduleNetworkStallCheck(item);
    final restartIfCached =
        !ref.read(appPreferencesProvider).autoResumeEnabled;
    try {
      await _pool.activateIndex(index, restartIfCached: restartIfCached);
    } catch (e) {
      if (!mounted || _currentIndex != index || _currentItem?.id != itemId) {
        return;
      }
      _handlePlaybackOpenError(item, e);
      return;
    }
    if (!mounted || _currentIndex != index || _currentItem?.id != itemId) return;
    final activeHandle = _pool.handleAt(index);
    if ((_playbackRate - 1.0).abs() > 0.01) {
      unawaited(activeHandle?.setRate(_playbackRate));
    }
    if ((_volume - 100.0).abs() > 0.5) {
      unawaited(activeHandle?.setVolume(_volume));
    }
    _bindViewTracker(_currentItem, activeHandle, reset: true);
    setState(() {});
  }

  void _replaceItemLocally(MediaItem updated) {
    final idx = _items.indexWhere((e) => e.id == updated.id);
    if (idx < 0) return;
    setState(() {
      _items[idx] = updated;
    });
    if (idx == _currentIndex) {
      _notifyLastViewedChanged();
    }
  }

  void _removeItemLocally(String itemId) {
    final idx = _items.indexWhere((e) => e.id == itemId);
    if (idx < 0) return;
    final currentId = _currentItem?.id;
    setState(() {
      _items.removeAt(idx);
      if (_items.isEmpty) {
        _currentIndex = 0;
      } else {
        final keptIndex = _items.indexWhere((item) => item.id == currentId);
        _currentIndex = keptIndex >= 0 ? keptIndex : idx.clamp(0, _items.length - 1);
      }
    });
    _notifyLastViewedChanged();
    if (_items.isEmpty) {
      Navigator.of(context).pop(_currentItem);
      return;
    }
    unawaited(
      _pool.setPlaylist(
        _items,
        initialIndex: _currentIndex,
        autoPlay: true,
      ).then((_) {
        if (!mounted || _items.isEmpty) return;
        final handle = _pool.handleAt(_currentIndex);
        unawaited(handle?.setRate(_playbackRate));
        unawaited(handle?.setVolume(_volume));
        _bindViewTracker(_currentItem, handle, reset: true);
        setState(() {});
      }),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _items.isEmpty || !_pageController.hasClients) return;
      if (_pageController.page?.round() != _currentIndex) {
        _pageController.jumpToPage(_currentIndex);
      }
    });
  }

  Future<void> _handleToggleFavorite(MediaItem item) async {
    final next = !item.isFavorite;
    _replaceItemLocally(item.copyWith(isFavorite: next));
    try {
      await ref
          .read(mediaStatsRepositoryProvider)
          .setFavorite(itemId: item.id, isFavorite: next);
    } catch (_) {}
  }

  Future<void> _handleToggleDisliked(MediaItem item) async {
    final nextDisliked = !item.isDisliked;
    _replaceItemLocally(item.copyWith(isDisliked: nextDisliked));
    try {
      await ref
          .read(mediaStatsRepositoryProvider)
          .setDisliked(itemId: item.id, isDisliked: nextDisliked);
    } catch (_) {}
    if (!mounted || !nextDisliked) return;
    final l10n = AppLocalizations.of(context);
    _showFeedback(
      l10n.markedNotInterestedSnack,
      action: SnackBarAction(
        label: l10n.undoAction,
        onPressed: () {
          _replaceItemLocally(item.copyWith(isDisliked: false));
          unawaited(
            ref
                .read(mediaStatsRepositoryProvider)
                .setDisliked(itemId: item.id, isDisliked: false),
          );
        },
      ),
    );
  }

  Future<void> _handleEditTags(MediaItem item) async {
    final allTags =
        await ref.read(mediaStatsRepositoryProvider).getAllTags();
    if (!mounted) return;
    final updated = await showTagEditorSheet(
      context: context,
      initialTags: item.tags,
      allKnownTags: allTags,
      videoTitle: item.title,
    );
    if (updated == null || !mounted) return;
    _replaceItemLocally(item.copyWith(tags: updated));
    try {
      await ref
          .read(mediaStatsRepositoryProvider)
          .updateTags(itemId: item.id, tags: updated);
    } catch (_) {}
  }

  Future<void> _handleAiEnrich(
    MediaItem item,
    VideoPlayerHandle? handle,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (!ref.read(proEntitlementProvider).canUseAiSuite) {
      await showProFeatureDialog(
        context,
        featureName: l10n.s.feedProAiEnrichTitle,
        description: l10n.s.feedProAiEnrichDesc,
      );
      return;
    }
    final prefs = ref.read(appPreferencesProvider);
    if (!isAiLlmConfigured(prefs.llmConfig)) {
      await showAiNotConfiguredDialog(
        context,
        ref,
        popCurrentRouteFirst: true,
      );
      return;
    }
    _showFeedback(l10n.s.feedAiEnriching);
    try {
      final frame = await handle?.screenshot();
      final outcome = await ref.read(hybridMetadataServiceProvider).enrichItem(
            item: item,
            llmConfig: prefs.llmConfig,
            tmdbApiKey: prefs.tmdbApiKey,
            inlineKeyframeJpeg: frame,
            classificationMode: prefs.aiClassificationMode,
            allowedCategories: prefs.effectiveTagTaxonomy.allowedAiCategories(),
          );
      _replaceItemLocally(
        item.copyWith(
          tags: outcome.tags,
          aiSummary: outcome.summary.isNotEmpty ? outcome.summary : item.aiSummary,
        ),
      );
      if (!mounted) return;
      _showFeedback(
        l10n.s.feedAiEnrichSuccess(
          outcome.sourceLabel,
          outcome.tags.length.toString(),
        ),
        duration: kDefaultFeedbackDuration,
      );
    } catch (e) {
      if (!mounted) return;
      _showFeedback(
        l10n.s.feedAiEnrichFailed(e.toString()),
        duration: kDefaultFeedbackDuration,
      );
    }
  }

  Future<void> _handleDeleteItem(MediaItem item) async {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.read(appPreferencesProvider);
    final repo = ref.read(mediaStatsRepositoryProvider);
    final registry = ref.read(mediaSourceRegistryProvider);
    final sources = await repo.getSources();
    final config = sources.where((s) => s.id == item.sourceId).firstOrNull;

    if (prefs.deleteBehavior == DeleteBehavior.permanentWithConfirm) {
      if (!mounted) return;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.s.feedDeletePermanentTitle),
          content: Text(l10n.s.feedDeletePermanentContent(item.title)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l10n.s.commonCancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l10n.s.feedDeletePermanentConfirmBtn),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
      try {
        if (config != null) {
          final source = await registry.getOrCreate(config);
          final removed = await source.deletePermanently(item);
          if (!removed) {
            final exists = item.sourceType == MediaSourceType.local
                ? await probeLocalFileExists(item.uri)
                : null;
            if (exists == false) {
              await ref
                  .read(feedControllerProvider.notifier)
                  .deleteItemRecords([item.id]);
              ref.read(localLibraryRevisionProvider.notifier).bump();
              _showFeedback(l10n.s.feedDeleteMissingCleaned(item.title));
              _removeItemLocally(item.id);
              return;
            }
            _showFeedback(l10n.s.feedDeleteMissingOrNoPerm);
            return;
          }
        }
        await ref
            .read(feedControllerProvider.notifier)
            .deleteItemRecords([item.id]);
        ref.read(localLibraryRevisionProvider.notifier).bump();
        _showFeedback(l10n.s.feedDeletePermanentDone(item.title));
        _removeItemLocally(item.id);
      } catch (e) {
        _showFeedback(l10n.s.feedDeleteFailed(e.toString()));
      }
      return;
    }

    var trashedUri = item.uri;
    try {
      if (config != null) {
        final source = await registry.getOrCreate(config);
        trashedUri = await source.moveToTrash(item);
      }
    } on MediaTrashCancelledException {
      _showFeedback(l10n.s.feedTrashCanceled);
      return;
    } catch (e) {
      _showFeedback(l10n.s.feedTrashFailed(e.toString()));
      return;
    }
    await repo.setTrashed(
      itemId: item.id,
      isTrashed: true,
      trashedUri: trashedUri,
    );
    if (!mounted) return;
    if (item.sourceType == MediaSourceType.local) {
      ref.read(feedControllerProvider.notifier).onItemTrashed(item);
    }
    _showFeedback(l10n.s.feedMovedToTrash(item.title));
    _removeItemLocally(item.id);
  }

  Future<void> _openPlaybackOptionsSheet(
    MediaItem item,
    VideoPlayerHandle? handle,
  ) async {
    final audioOnly = ref.read(audioOnlyModeProvider);
    final prefs = ref.read(appPreferencesProvider);
    final activeFit = _isLandscape
        ? _letterboxFitTracker.resolveLandscapeFit(
            item.id,
            globalFit: prefs.landscapeVideoFit,
            autoDetectedFit: VideoFitMode.contain,
          )
        : prefs.portraitVideoFit;
    bool? isNetworkCached;
    bool? isNetworkDownloaded;
    bool isNetworkDownloading = false;
    if (item.sourceType.isNetworkSource) {
      final cache = ref.read(networkVideoCacheProvider);
      isNetworkDownloading = cache.isOriginDownloading(item.id);
      final downloadedUri = await cache.getDownloadedFileUri(item.id);
      isNetworkDownloaded = downloadedUri != null;
      final cachedPath = await cache.getCachedFilePath(
        item.id,
        maxAge: prefs.networkCacheRetention.maxAge,
      );
      isNetworkCached = cachedPath != null;
    }
    final initialBrightness = _customBrightness ?? await getScreenBrightness();
    final initialVolume = handle != null ? handle.getVolume() : _volume;
    if (!mounted) return;
    await showPlaybackOptionsSheet(
      context: context,
      isLandscape: _isLandscape,
      currentRate: _playbackRate,
      onSelectRate: (rate) {
        setState(() {
          _playbackRate = rate;
          if ((rate - 1.0).abs() < 0.01) {
            _isSpeedLocked = false;
          }
        });
        unawaited(handle?.setRate(rate));
      },
      currentFit: activeFit,
      onSelectFit: (fit) {
        if (_isLandscape &&
            _letterboxFitTracker.handleLandscapeFitSelected(item.id, fit)) {
          setState(() {
            if (fit != VideoFitMode.contain) {
              _zoomItemId = item.id;
              _zoomScale = 1.0;
            }
          });
          return;
        }
        final notifier = ref.read(appPreferencesProvider.notifier);
        if (_isLandscape) {
          notifier.setLandscapeVideoFit(fit);
        } else {
          notifier.setPortraitVideoFit(fit);
        }
      },
      currentZoomScale: _zoomScaleFor(item.id),
      onZoomScaleChanged: (scale) => _setZoomScale(item.id, scale),
      currentMode: _playbackMode,
      onSelectMode: (mode) {
        if (mode == FeedPlaybackMode.smartRecommend &&
            !ref.read(proEntitlementProvider).canUseAiSuite) {
          final l10n = AppLocalizations.of(context);
          unawaited(
            showProFeatureDialog(
              context,
              featureName: l10n.s.feedProSmartRecommendTitle,
              description: l10n.s.feedProSmartRecommendDesc,
            ),
          );
          return;
        }
        setState(() => _playbackMode = mode);
      },
      isAudioOnly: audioOnly,
      onToggleAudioOnly: (enabled) {
        ref.read(audioOnlyModeProvider.notifier).setAudioOnly(enabled);
      },
      isClearScreen: _clearScreenMode,
      onToggleClearScreen: _setClearScreen,
      isAutoPlayNext: ref.read(appPreferencesProvider).autoPlayNext,
      onToggleAutoPlayNext: (enabled) => ref
          .read(appPreferencesProvider.notifier)
          .setAutoPlayNext(enabled),
      onCastTap: () async {
        final opened = await openSystemCastSettings();
        if (!mounted || opened) return;
        _showFeedback(
          AppLocalizations.of(context).s.feedCastSystemHint,
          duration: kDefaultFeedbackDuration,
        );
      },
      onDeleteTap: () => _handleDeleteItem(item),
      isDisliked: item.isDisliked,
      onToggleDislikeTap: () => _handleToggleDisliked(item),
      isFavorite: ref.read(appPreferencesProvider).favoriteIconStyle ==
              FavoriteIconStyle.hidden
          ? item.isFavorite
          : null,
      onToggleFavoriteTap: ref.read(appPreferencesProvider).favoriteIconStyle ==
              FavoriteIconStyle.hidden
          ? () => _handleToggleFavorite(item)
          : null,
      currentTags: item.tags,
      onEditTagsTap: () => _handleEditTags(item),
      isNetworkCached: isNetworkCached,
      onToggleNetworkCacheTap: isNetworkCached == null
          ? null
          : () => _handleToggleManualNetworkCache(
                item,
                currentlyCached: isNetworkCached!,
              ),
      isNetworkDownloaded: isNetworkDownloaded,
      isNetworkDownloading: isNetworkDownloading,
      onDownloadToLocalTap: isNetworkDownloaded == null
          ? null
          : () => _handleDownloadNetworkItem(
                item,
                alreadyDownloaded: isNetworkDownloaded!,
                currentlyCached: isNetworkCached ?? false,
              ),
      onUploadToNasTap: item.sourceType == MediaSourceType.local
          ? () {
              final rawName = p.basename(item.uri);
              final fileName =
                  rawName.isNotEmpty &&
                          rawName.contains('.') &&
                          !item.uri.startsWith('phasset://')
                      ? rawName
                      : '${item.title.replaceAll(RegExp(r'[/\\:*?"<>|]'), '_')}.mp4';
              unawaited(
                openNasUploadFlow(
                  context,
                  ref,
                  items: [
                    NasUploadInputItem(
                      localUri: item.uri,
                      fileName: fileName,
                      localMediaItem: item,
                      sizeBytes: item.sizeBytes,
                    ),
                  ],
                ),
              );
            }
          : null,
      showUploadToNasProBadge:
          !ref.read(proEntitlementProvider).canUploadToNas,
      onAiEnrichTap: () => _handleAiEnrich(item, handle),
      onShowVideoDetailsTap: () => showVideoDetailsDialog(
        context: context,
        item: item,
        loadDetails: () =>
            handle?.getVideoDetails() ?? Future.value(const VideoDetails()),
      ),
      initialBrightness: _customBrightness ?? initialBrightness,
      onBrightnessChanged: (value) {
        setState(() => _customBrightness = value < 0 ? null : value);
        unawaited(setScreenBrightness(value));
      },
      currentVolume: (_volume - 100.0).abs() > 0.5 ? _volume : initialVolume,
      onVolumeChanged: (value) {
        setState(() => _volume = value);
        unawaited(handle?.setVolume(value));
      },
      onToggleLandscapeTap: () => _setLandscape(!_isLandscape),
    );
  }

  void _showFeedback(
    String message, {
    SnackBarAction? action,
    Duration duration = kQuickUndoDuration,
  }) {
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: message,
      action: action,
      duration: duration,
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<PlayerBufferPreset>(
      appPreferencesProvider.select((p) => p.playerBufferPreset),
      (_, next) {
        final item = _currentItem;
        final tuning = item != null
            ? evaluateAndApplyStreamPolicy(ref, item).steadyTuning
            : next.toBufferTuning();
        unawaited(_pool.updateActiveBufferTuning(tuning));
      },
    );
    ref.listen<FeedPreloadMode>(
      appPreferencesProvider.select((p) => p.feedPreloadMode),
      (_, next) => _pool.updatePreloadPolicy(
        enabled: next.isEnabled,
        bidirectional: next.isBidirectional,
      ),
    );
    final isAudioOnly = ref.watch(audioOnlyModeProvider);
    final prefs = ref.watch(appPreferencesProvider);
    final gesturePreset = _isLandscape
        ? prefs.landscapeGesturePreset
        : prefs.portraitGesturePreset;
    final videoFitMode = _isLandscape
        ? prefs.landscapeVideoFit
        : prefs.portraitVideoFit;

    if (_items.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          title: widget.title != null ? Text(widget.title!) : null,
        ),
        body: Center(
          child: Text(
            AppLocalizations.of(context).s.feedNoPlayableVideo,
            style: const TextStyle(color: Colors.white70),
          ),
        ),
      );
    }

    return PopScope(
      canPop: !_isLandscape && !_clearScreenMode && !_isScreenLocked,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          _notifyLastViewedChanged();
          _disposing = true;
          _setThumbPlaybackPriority(false);
          try {
            _persistCurrentPositionNow();
          } catch (_) {}
          _networkStallCheckTimer?.cancel();
          _networkVideoCache.pauseAutoCacheTasks();
          _restoreSystemUiOnExit();
          // Keep the frozen last frame visible during the route exit animation;
          // State.dispose() calls _pool.dispose() once popped.
          unawaited(_pool.muteAndPauseAll());
          return;
        }
        if (_isScreenLocked) return;
        if (_isLandscape) {
          _setLandscape(false);
        } else if (_clearScreenMode) {
          _setClearScreen(false);
        }
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: kDarkPlayerOverlayStyle,
        child: Scaffold(
          backgroundColor: Colors.black,
        body: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              scrollDirection: Axis.vertical,
              allowImplicitScrolling: true,
              physics: (_isScreenLocked || _isMultiTouchZooming)
                  ? const NeverScrollableScrollPhysics()
                  : null,
              itemCount: _items.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) {
                final item = _items[index];
                final handle = _pool.handleAt(index);
                final slideVideoFit = _isLandscape
                    ? _letterboxFitTracker.resolveLandscapeFit(
                        item.id,
                        globalFit: prefs.landscapeVideoFit,
                        autoDetectedFit: VideoFitMode.contain,
                      )
                    : videoFitMode;
                return FeedItemSlide(
                  key: ValueKey(item.id),
                  item: item,
                  handle: handle,
                  isActive: index == _currentIndex,
                  expectAutoPlay: true,
                  resolveCachedThumbnail:
                      ref.read(thumbnailServiceProvider).getCachedPath,
                  peekCachedThumbnail:
                      ref.read(thumbnailServiceProvider).peekCachedPathSync,
                  onLetterboxDetected: () {
                    if (!_letterboxFitTracker.isDetected(item.id)) {
                      setState(() => _letterboxFitTracker.markDetected(item.id));
                    }
                  },
                  zoomScale: _zoomScaleFor(item.id),
                  onZoomScaleChanged: (scale) => _setZoomScale(item.id, scale),
                  externalError: _playbackErrorItemId == item.id
                      ? _playbackErrorMessage
                      : null,
                  isStandalone: true,
                  playbackRate: _playbackRate,
                  isSpeedLocked: _isSpeedLocked,
                  isAudioOnly: isAudioOnly,
                  isClearScreen: _clearScreenMode,
                  isAutoOverlayHidden: _autoOverlayHidden,
                  isLandscape: _isLandscape,
                  isScreenLocked: _isScreenLocked,
                  gesturePreset: gesturePreset,
                  videoFitMode: slideVideoFit,
                  longPressSpeed: prefs.longPressSpeed,
                  speedBarStyle: prefs.edgeSpeedBarStyle,
                  leftEdgeAction: prefs.leftEdgeLongPressAction,
                  rightEdgeAction: prefs.rightEdgeLongPressAction,
                  enableLeftSwipeBrightness: prefs.leftVerticalSwipeBrightness,
                  enableRightSwipeVolume: prefs.rightVerticalSwipeVolume,
                  currentVolume: _volume,
                  currentBrightness: _customBrightness ?? 0.5,
                  onVolumeChange: (v) {
                    setState(() => _volume = v);
                    unawaited(handle?.setVolume(v));
                  },
                  onBrightnessChange: (b) {
                    setState(() => _customBrightness = b);
                    unawaited(setScreenBrightness(b));
                  },
                  onDeleteCurrentVideo: () => _handleDeleteItem(item),
                  favoriteIconStyle: prefs.favoriteIconStyle,
                  customFavoriteIconPath: prefs.customFavoriteIconPath,
                  showResolutionBadge: prefs.showVideoResolutionBadge,
                  showZoomResetButton: prefs.showZoomResetButton,
                  streamSpeedBps: _streamSpeedBps,
                  onToggleFavorite: () => _handleToggleFavorite(item),
                  onOpenLongPressMenu: () =>
                      _openPlaybackOptionsSheet(item, handle),
                  onLockSpeed: (speed) {
                    setState(() {
                      _playbackRate = speed;
                      _isSpeedLocked = true;
                    });
                    unawaited(handle?.setRate(speed));
                  },
                  onUnlockSpeed: () {
                    setState(() {
                      _playbackRate = 1.0;
                      _isSpeedLocked = false;
                    });
                    unawaited(handle?.setRate(1.0));
                  },
                  onMultiTouchChanged: (active) {
                    if (mounted && _isMultiTouchZooming != active) {
                      setState(() => _isMultiTouchZooming = active);
                    }
                  },
                  onExitClearScreen: () => _setClearScreen(false),
                  onExitAudioOnly: () => ref
                      .read(audioOnlyModeProvider.notifier)
                      .setAudioOnly(false),
                  onToggleLandscape: () => _setLandscape(!_isLandscape),
                  onToggleScreenLock: () =>
                      setState(() => _isScreenLocked = !_isScreenLocked),
                  onWakeAutoOverlay: _wakeAutoOverlay,
                  onResetAutoClear: _scheduleAutoClearTimer,
                  onRebufferStall: () => ref
                      .read(adaptiveStreamPolicyProvider)
                      .recordRebufferEvent(),
                  onRetry: () {
                    if (handle == null) return;
                    unawaited(() async {
                      try {
                        if (item.sourceType.isNetworkSource) {
                          await ref
                              .read(mediaSourceRegistryProvider)
                              .ensureLoopbackProxyAlive();
                        }
                        final resolved = await _resolvePlayableStream(item);
                        if (!mounted) return;
                        await handle.open(
                          resolved.uri,
                          play: true,
                          httpHeaders: resolved.headers,
                        );
                      } catch (e) {
                        debugPrint('[StandalonePlayer] retry open failed: $e');
                      }
                    }());
                  },
                );
              },
            ),
            if (!_clearScreenMode &&
                !_autoOverlayHidden &&
                !_isScreenLocked &&
                !_isLandscape)
              Positioned(
                top: math.max(
                      MediaQuery.paddingOf(context).top,
                      MediaQuery.viewPaddingOf(context).top,
                    ) +
                    8,
                left: 12,
                right: 12,
                child: Row(
                  children: [
                    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS)
                      Material(
                        color: Colors.black.withValues(alpha: 0.48),
                        shape: const CircleBorder(
                          side: BorderSide(color: Colors.white24, width: 0.7),
                        ),
                        child: IconButton(
                          key: const Key('standalone_player_back_button'),
                          tooltip: AppLocalizations.of(context).s.commonBack,
                          visualDensity: VisualDensity.compact,
                          constraints: const BoxConstraints.tightFor(
                            width: 38,
                            height: 38,
                          ),
                          padding: EdgeInsets.zero,
                          onPressed: () => Navigator.of(context).pop(_currentItem),
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    if (widget.title != null &&
                        widget.title!.trim().isNotEmpty) ...[
                      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS)
                        const SizedBox(width: 8),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.42),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            widget.title!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            if (_playbackErrorMessage != null &&
                _playbackErrorItemId == _currentItem?.id)
              Center(
                child: Container(
                  key: const Key('standalone_network_error_overlay'),
                  margin: const EdgeInsets.symmetric(horizontal: 28),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.78),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white24, width: 0.8),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.wifi_off_rounded,
                        size: 38,
                        color: Colors.white70,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _playbackErrorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13.5,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          OutlinedButton(
                            onPressed: () => Navigator.of(context).pop(_currentItem),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white30),
                            ),
                            child: Text(AppLocalizations.of(context).s.commonBack),
                          ),
                          const SizedBox(width: 12),
                          FilledButton.icon(
                            onPressed: _retryCurrentVideo,
                            icon: const Icon(Icons.refresh_rounded, size: 18),
                            label: Text(AppLocalizations.of(context).s.commonRetry),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            if (_resumeTipText != null)
              Positioned(
                right: 14,
                bottom: MediaQuery.paddingOf(context).bottom + 76,
                child: IgnorePointer(
                  child: Container(
                    key: const Key('standalone_resume_tip'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      _resumeTipText!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        fontFeatures: [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        ),
      ),
    );
  }
}
