import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

import '../../core/ai/local_llm_client.dart';
import '../../core/browser/hls_downloader.dart';
import '../../core/cache/network_cache_policy.dart';
import '../../core/cache/network_video_cache.dart';
import '../../core/config/pro_features.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/models/media_item.dart';
import '../../core/player/adaptive_stream_policy.dart';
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
import '../../core/thumbnails/local_thumbnail_image.dart';
import '../../core/thumbnails/remote_thumbnail_matcher.dart';
import '../../core/ui/ios_download_destination_dialog.dart';
import '../../core/ui/quick_snackbar.dart';
import '../../core/ui/system_ui_helper.dart';
import '../../core/upload/nas_upload_task.dart';
import '../library/widgets/nas_upload_target_sheet.dart';
import 'feed_controller.dart';
import 'playback_view_tracker.dart';
import 'widgets/buffering_logo_indicator.dart';
import 'widgets/favorite_icon_widget.dart';
import 'widgets/feed_source_picker_sheet.dart';
import 'widgets/playback_options_sheet.dart';
import 'widgets/swipe_gesture_overlay.dart';
import 'widgets/tag_editor_sheet.dart';

export '../../core/ui/quick_snackbar.dart' show kQuickUndoDuration;

/// Returns `true` only when the user has configured all required BYOK LLM
/// fields (Base URL, API Key, and Model Name).
bool isAiLlmConfigured(LocalLlmConfig config) {
  return config.baseUrl.trim().isNotEmpty &&
      config.apiKey.trim().isNotEmpty &&
      config.modelName.trim().isNotEmpty;
}

/// Prompts the user that AI has not been configured yet and offers a shortcut
/// button to jump directly to the Settings tab (index 3).
Future<void> showAiNotConfiguredDialog(
  BuildContext context,
  WidgetRef ref, {
  bool popCurrentRouteFirst = false,
}) async {
  final l10n = AppLocalizations.of(context);
  final shouldJump = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      key: const Key('ai_not_configured_dialog'),
      title: Text(l10n.s.feedAiNotConfiguredTitle),
      content: Text(l10n.s.feedAiNotConfiguredContent),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.s.commonCancel),
        ),
        FilledButton(
          key: const Key('ai_go_to_settings_button'),
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.s.feedAiGoToSettingsBtn),
        ),
      ],
    ),
  );
  if (shouldJump == true) {
    if (popCurrentRouteFirst && context.mounted) {
      Navigator.of(context).pop();
    }
    ref.read(navigationTabProvider.notifier).selectTab(3);
  }
}

/// Evaluates adaptive streaming policy for [item], updates upstream HTTP window
/// and SMB socket concurrency budgets, and returns the resulting decision.
AdaptiveStreamDecision evaluateAndApplyStreamPolicy(
  WidgetRef ref,
  MediaItem item,
) {
  final prefs = ref.read(appPreferencesProvider);
  final registry = ref.read(mediaSourceRegistryProvider);
  final decision = registry.streamPolicyEngine.evaluate(
    item: item,
    autoBufferEnabled: prefs.playerBufferPreset.isAdaptive,
    manualActiveTuning: prefs.playerBufferPreset.toBufferTuning(),
    preloadEnabled: prefs.feedPreloadMode.isEnabled,
  );
  registry.updateStreamBudget(
    httpWindowBytes: decision.httpWindowBytes,
    smbMaxSockets: decision.smbMaxSockets,
  );
  return decision;
}

/// Pre-resolves lookahead metadata/302 redirects for an upcoming [item].
Future<void> warmUpLookaheadItem(WidgetRef ref, MediaItem item) async {
  if (!item.sourceType.isNetworkSource) return;
  try {
    final sources = await ref.read(mediaStatsRepositoryProvider).getSources();
    final config = sources.where((s) => s.id == item.sourceId).firstOrNull;
    if (config == null) return;
    await ref.read(mediaSourceRegistryProvider).warmUpLookahead(item, config);
  } catch (_) {}
}

/// Fullscreen TikTok-style vertical swipe feed backed by [PlayerPoolController]
/// (strictly <= 3 active player instances) and [SwipeGestureOverlay].
class FeedPage extends ConsumerStatefulWidget {
  const FeedPage({super.key});

  @override
  ConsumerState<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends ConsumerState<FeedPage> {
  late final PageController _pageController;
  late final PlayerPoolController _pool;
  String? _lastPlaylistSignature;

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
  bool _wasPlayingForAutoClear = false;
  StreamSubscription<bool>? _completedSub;
  StreamSubscription<bool>? _trackingBufferingSub;
  StreamSubscription<int>? _speedSub;
  int _streamSpeedBps = 0;

  double _playbackRate = 1.0;
  bool _isSpeedLocked = false;
  bool _isHoldSpeeding = false;
  double _volume = 100.0;
  double? _customBrightness;
  bool _clearScreenMode = false;
  bool _hasShownIntroThisSession = false;
  bool _hasSwipedInFeed = false;
  bool _forceAutoPlayNextSync = false;
  bool _autoOverlayHidden = false;
  bool _feedBottomBarRevealed = false;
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

  @override
  void initState() {
    super.initState();
    _statsRepo = ref.read(mediaStatsRepositoryProvider);
    _networkVideoCache = ref.read(networkVideoCacheProvider);
    final initialIndex = ref.read(feedControllerProvider).currentIndex;
    final initialPrefs = ref.read(appPreferencesProvider);
    _pageController = PageController(initialPage: initialIndex);
    _pageController.addListener(_handlePageScrollHint);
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
    if (ref.read(navigationTabProvider) == 0) {
      _setThumbPlaybackPriority(true);
    }
    _speedSub = ref
        .read(mediaSourceRegistryProvider)
        .streamSpeedBytesPerSecond
        .listen((bps) {
      if (!_disposing && mounted && bps != _streamSpeedBps) {
        setState(() => _streamSpeedBps = bps);
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _syncImmersiveProvider();
      _syncSystemUiMode();
      ref.read(activePauseHookProvider.notifier).register(_pool.pauseActive);
      final state = ref.read(feedControllerProvider);
      if (state.items.isEmpty) {
        ref
            .read(feedControllerProvider.notifier)
            .reloadFromRepository(autoInitDefault: true);
      } else {
        _syncPoolIfNeeded(state);
      }
      _maybeShowFirstVisitFeedIntro();
    });
  }

  void _maybeShowFirstVisitFeedIntro() {
    if (_hasShownIntroThisSession || !mounted) return;
    if (ref.read(appPreferencesProvider).feedIntroDismissed) return;
    _hasShownIntroThisSession = true;
    final l10n = AppLocalizations.of(context);
    unawaited(
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.touch_app_outlined),
              const SizedBox(width: 8),
              Expanded(child: Text(l10n.s.feedIntroTitle)),
            ],
          ),
          content: Text(
            l10n.s.feedIntroContent,
            style: const TextStyle(fontSize: 13.5, height: 1.5),
          ),
          actions: [
            TextButton(
              key: const Key('feed_intro_dont_show_again'),
              onPressed: () {
                ref
                    .read(appPreferencesProvider.notifier)
                    .setFeedIntroDismissed(true);
                Navigator.of(ctx).pop();
              },
              child: Text(l10n.s.feedIntroDontShowAgain),
            ),
            FilledButton(
              key: const Key('feed_intro_confirm'),
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.s.feedIntroConfirm),
            ),
          ],
        ),
      ),
    );
  }

  void _handlePageScrollHint() {
    if (_disposing || !mounted || !_pageController.hasClients) return;
    final page = _pageController.page;
    if (page == null) return;
    final current = ref.read(feedControllerProvider).currentIndex;
    final delta = page - current;
    if (delta.abs() >= 0.15 && delta.abs() < 0.95) {
      _pool.hintSwipeDirection(delta > 0 ? current + 1 : current - 1);
    }
  }

  @override
  void dispose() {
    _disposing = true;
    _setThumbPlaybackPriority(false);
    _pageController.removeListener(_handlePageScrollHint);
    try {
      final trackedId = _trackedItemId;
      final activeHandle = _pool.handleAt(_pool.activeIndex);
      if (trackedId != null && activeHandle != null) {
        final posMs = activeHandle.currentPosition.inMilliseconds;
        final durMs = activeHandle.currentDuration.inMilliseconds;
        final normalizedPosMs =
            (durMs > 0 && posMs >= durMs - 5000) ? 0 : posMs;
        if (normalizedPosMs >= 5000 && _lastSavedPositionMs != normalizedPosMs) {
          _lastSavedPositionMs = normalizedPosMs;
          final rate = durMs > 0 ? (normalizedPosMs / durMs).clamp(0.0, 1.0) : 0.0;
          unawaited(
            _statsRepo.recordPlayback(
              itemId: trackedId,
              positionMs: normalizedPosMs,
              completionRate: rate,
              incrementPlayCount: false,
            ),
          );
        }
      }
    } catch (_) {}
    _networkVideoCache.pauseAutoCacheTasks();
    _resumeTipTimer?.cancel();
    _viewTickTimer?.cancel();
    _autoClearTimer?.cancel();
    unawaited(_completedSub?.cancel());
    unawaited(_trackingBufferingSub?.cancel());
    unawaited(_speedSub?.cancel());
    if (_isLandscape || _clearScreenMode) {
      unawaited(applyPlaybackSystemUiMode(immersive: false));
      unawaited(SystemChrome.setPreferredOrientations(const []));
    }
    _pageController.dispose();
    unawaited(_pool.dispose());
    super.dispose();
  }

  void _syncSystemUiMode() {
    if (_disposing || !mounted) return;
    if (ref.read(navigationTabProvider) != 0) return;
    final prefs = ref.read(appPreferencesProvider);
    final bottomBarShown = !_clearScreenMode &&
        !_isLandscape &&
        !_isHoldSpeeding &&
        (!prefs.autoHideFeedBottomBar || _feedBottomBarRevealed);
    unawaited(
      applyPlaybackSystemUiMode(
        immersive: _isLandscape ||
            _clearScreenMode ||
            _isHoldSpeeding ||
            (prefs.immersivePlaybackHideStatusBar && !bottomBarShown),
      ),
    );
  }

  void _syncImmersiveProvider() {
    if (!mounted) return;
    final autoHideBottomBar =
        ref.read(appPreferencesProvider).autoHideFeedBottomBar;
    final target = _clearScreenMode ||
        _isLandscape ||
        _isHoldSpeeding ||
        (autoHideBottomBar && !_feedBottomBarRevealed);
    if (ref.read(immersiveFeedProvider) == target) return;
    if (WidgetsBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref.read(immersiveFeedProvider.notifier).setImmersive(target);
      });
    } else {
      ref.read(immersiveFeedProvider.notifier).setImmersive(target);
    }
  }

  void _setFeedBottomBarRevealed(bool revealed) {
    if (_feedBottomBarRevealed == revealed) return;
    setState(() => _feedBottomBarRevealed = revealed);
    _syncImmersiveProvider();
    _syncSystemUiMode();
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
      final current = ref.read(feedControllerProvider);
      final activeHandle = _pool.handleAt(current.currentIndex);
      if (activeHandle?.isPlaying == true) {
        setState(() => _autoOverlayHidden = true);
        _syncImmersiveProvider();
      }
    });
  }

  void _wakeAutoOverlay() {
    if (_autoOverlayHidden) {
      setState(() => _autoOverlayHidden = false);
      _syncImmersiveProvider();
    }
    _scheduleAutoClearTimer();
  }

  void _setClearScreen(bool enabled) {
    setState(() {
      _clearScreenMode = enabled;
      if (enabled) _autoOverlayHidden = false;
    });
    _syncImmersiveProvider();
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
    _syncImmersiveProvider();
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
            final req = http.Request('GET', uri)..headers.addAll(item.httpHeaders);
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
          final req = http.Request('GET', uri)..headers.addAll(item.httpHeaders);
          final streamed = await http.Client().send(req);
          return streamed.stream;
        },
      ),
    );
  }

  void _syncPoolIfNeeded(FeedState feedState) {
    final sig =
        '${feedState.queueRevision}:${feedState.items.map((e) => e.id).join(',')}';
    if (sig == _lastPlaylistSignature) return;
    _lastPlaylistSignature = sig;
    final isFeedTab = ref.read(navigationTabProvider) == 0;
    final hasReturnTab = ref.read(feedReturnTabProvider) != null;
    final forceContinue = _forceAutoPlayNextSync;
    _forceAutoPlayNextSync = false;
    final shouldAutoPlay =
        isFeedTab &&
        (forceContinue ||
            _hasSwipedInFeed ||
            hasReturnTab ||
            ref.read(appPreferencesProvider).autoPlayOnEnterFeed);
    unawaited(
      _pool
          .setPlaylist(
            feedState.items,
            initialIndex: feedState.currentIndex,
            autoPlay: shouldAutoPlay,
          )
          .then((_) {
        if (!mounted) return;
        final activeState = ref.read(feedControllerProvider);
        final activeHandle = _pool.handleAt(activeState.currentIndex);
        if ((_playbackRate - 1.0).abs() > 0.01) {
          unawaited(activeHandle?.setRate(_playbackRate));
        }
        if ((_volume - 100.0).abs() > 0.5) {
          unawaited(activeHandle?.setVolume(_volume));
        }
        _bindViewTracker(activeState.currentItem, activeHandle, reset: false);
        setState(() {});
      }),
    );
    if (feedState.items.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_pageController.hasClients) return;
        final latest = ref.read(feedControllerProvider);
        if (latest.items.isEmpty) return;
        final target = latest.currentIndex.clamp(0, latest.items.length - 1);
        if ((_pageController.page?.round() ?? -1) != target) {
          _pageController.jumpToPage(target);
        }
      });
    }
    _bindViewTracker(
      feedState.currentItem,
      _pool.handleAt(feedState.currentIndex),
      reset: true,
    );
  }

  void _persistCurrentPositionNow({bool forceZero = false}) {
    final trackedId = _trackedItemId;
    if (trackedId == null) return;
    final state = ref.read(feedControllerProvider);
    final activeHandle = _pool.handleAt(state.currentIndex);
    if (activeHandle == null && !forceZero) return;
    final posMs = forceZero ? 0 : activeHandle!.currentPosition.inMilliseconds;
    final durMs = activeHandle == null
        ? 0
        : (activeHandle.currentDuration > Duration.zero
            ? activeHandle.currentDuration.inMilliseconds
            : (state.currentItem?.durationMs ?? 0));
    final normalizedPosMs =
        (!forceZero && durMs > 0 && posMs >= durMs - 5000) ? 0 : posMs;
    if (!forceZero && normalizedPosMs < 5000) return;
    if (_lastSavedPositionMs == normalizedPosMs) return;
    _lastSavedPositionMs = normalizedPosMs;
    final rate = durMs > 0 ? (normalizedPosMs / durMs).clamp(0.0, 1.0) : 0.0;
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
      _syncImmersiveProvider();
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
        _maybeAutoAdvance();
      });
      _trackingBufferingSub = handle.bufferingStream.listen((buffering) {
        _isTrackingBuffering = buffering;
      });
    }

    _viewTickTimer = Timer.periodic(tickInterval, (_) {
      if (!mounted) return;
      final state = ref.read(feedControllerProvider);
      final active = state.currentItem;
      if (active == null || active.id != item.id) return;
      final activeHandle = _pool.handleAt(state.currentIndex);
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
        unawaited(
          ref.read(feedControllerProvider.notifier).recordPlayback(
                itemId: item.id,
                positionMs: pos.inMilliseconds,
                completionRate: rate,
              ),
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

  /// Auto-play: once the current video finishes, slide to the next one (wrapping
  /// to the first after the last). Skipped for single-loop mode, which is meant
  /// to repeat the same video.
  void _maybeAutoAdvance() {
    if (!mounted) return;
    if (!ref.read(appPreferencesProvider).autoPlayNext) return;
    final state = ref.read(feedControllerProvider);
    if (state.playbackMode == FeedPlaybackMode.singleLoop) return;
    if (state.items.length < 2 || !_pageController.hasClients) return;
    final next = state.currentIndex + 1;
    if (next >= state.items.length) {
      _pageController.jumpToPage(0);
      unawaited(_onPageChanged(0));
    } else {
      unawaited(
        _pageController.nextPage(
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
        ),
      );
    }
  }

  Future<void> _onPageChanged(int index) async {
    _hasSwipedInFeed = true;
    if (_zoomItemId != null || (_zoomScale - 1.0).abs() > 0.005) {
      setState(() {
        _zoomItemId = null;
        _zoomScale = 1.0;
      });
    }
    if (_autoOverlayHidden) {
      setState(() => _autoOverlayHidden = false);
    }
    if (_feedBottomBarRevealed) {
      _setFeedBottomBarRevealed(false);
    }
    final feedNotifier = ref.read(feedControllerProvider.notifier);
    feedNotifier.setCurrentIndex(index);
    final activeItem = ref.read(feedControllerProvider).currentItem;
    if (activeItem != null && activeItem.sourceType.isNetworkSource) {
      ref.read(adaptiveStreamPolicyProvider).recordSwipeTransition();
    }
    if (activeItem != null && _playbackErrorItemId != activeItem.id) {
      _playbackErrorMessage = null;
      _playbackErrorItemId = null;
    }
    final restartIfCached =
        !ref.read(appPreferencesProvider).autoResumeEnabled;
    try {
      await _pool.activateIndex(index, restartIfCached: restartIfCached);
    } catch (e) {
      debugPrint('[FeedPage] activateIndex($index) failed: $e');
      if (!mounted) return;
      final current = ref.read(feedControllerProvider).currentItem;
      if (current != null && current.id == activeItem?.id) {
        setState(() {
          _playbackErrorItemId = current.id;
          _playbackErrorMessage = '$e';
        });
      }
      return;
    }
    if (!mounted) return;
    final activeHandle = _pool.handleAt(index);
    if ((_playbackRate - 1.0).abs() > 0.01) {
      unawaited(activeHandle?.setRate(_playbackRate));
    }
    if ((_volume - 100.0).abs() > 0.5) {
      unawaited(activeHandle?.setVolume(_volume));
    }
    _bindViewTracker(
      ref.read(feedControllerProvider).currentItem,
      activeHandle,
      reset: true,
    );
    setState(() {});
  }

  Future<void> _openPlaybackOptionsSheet(
    MediaItem item,
    VideoPlayerHandle? handle,
    FeedPlaybackMode currentMode,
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
    final initialVolume =
        handle != null ? handle.getVolume() : _volume;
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
      currentMode: currentMode,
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
        ref.read(feedControllerProvider.notifier).setPlaybackMode(mode);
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
          ? () => ref.read(feedControllerProvider.notifier).toggleFavorite(item)
          : null,
      currentTags: item.tags,
      currentFeedSourceLabel: formatFeedSourceSummary(
        ref.read(appPreferencesProvider),
        l10n: AppLocalizations.of(context),
      ),
      onSelectFeedSourceTap: () => showFeedSourcePickerSheet(
        context: context,
        ref: ref,
      ),
      onToggleLandscapeTap: () => _setLandscape(!_isLandscape),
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
    );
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
      await showAiNotConfiguredDialog(context, ref);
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
      await ref.read(feedControllerProvider.notifier).reloadFromRepository();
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

  Future<void> _handleToggleDisliked(MediaItem item) async {
    final nextDisliked = !item.isDisliked;
    await ref
        .read(feedControllerProvider.notifier)
        .setDisliked(item, isDisliked: nextDisliked);
    if (!mounted || !nextDisliked) return;
    final l10n = AppLocalizations.of(context);
    _showFeedback(
      l10n.markedNotInterestedSnack,
      action: SnackBarAction(
        label: l10n.undoAction,
        onPressed: () {
          unawaited(
            ref
                .read(feedControllerProvider.notifier)
                .setDisliked(item, isDisliked: false),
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
    await ref
        .read(feedControllerProvider.notifier)
        .updateItemTags(item.id, updated);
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

  Future<void> _handleDeleteItem(MediaItem item) async {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.read(appPreferencesProvider);
    final repo = ref.read(mediaStatsRepositoryProvider);
    final registry = ref.read(mediaSourceRegistryProvider);
    final feed = ref.read(feedControllerProvider.notifier);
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
              _forceAutoPlayNextSync = prefs.autoPlayNext;
              await feed.deleteItemRecords([item.id]);
              ref.read(localLibraryRevisionProvider.notifier).bump();
              _showFeedback(l10n.s.feedDeleteMissingCleaned(item.title));
              return;
            }
            _showFeedback(l10n.s.feedDeleteMissingOrNoPerm);
            return;
          }
        }
        _forceAutoPlayNextSync = prefs.autoPlayNext;
        await feed.deleteItemRecords([item.id]);
        ref.read(localLibraryRevisionProvider.notifier).bump();
        _showFeedback(l10n.s.feedDeletePermanentDone(item.title));
      } catch (e) {
        _showFeedback(l10n.s.feedDeleteFailed(e.toString()));
      }
      return;
    }

    // Default safe mode: move into the recycle bin, never silently.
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
    _forceAutoPlayNextSync = prefs.autoPlayNext;
    feed.onItemTrashed(item);

    _showFeedback(
      l10n.s.feedMovedToTrash(item.title),
      action: SnackBarAction(
        label: l10n.undoAction,
        onPressed: () async {
          try {
            var restoredUri = item.uri;
            if (config != null) {
              final source = await registry.getOrCreate(config);
              restoredUri = await source.restoreFromTrash(
                item.copyWith(uri: trashedUri, isTrashed: true),
              );
            }
            await repo.setTrashed(
              itemId: item.id,
              isTrashed: false,
              trashedUri: restoredUri,
            );
            if (mounted && item.sourceType == MediaSourceType.local) {
              ref.read(localLibraryRevisionProvider.notifier).bump();
            }
            await feed.reloadFromRepository(focusItemId: item.id);
          } on MediaTrashCancelledException {
            // User dismissed the system dialog; keep it in the trash bin.
          } catch (e) {
            _showFeedback(l10n.s.feedUndoTrashFailed(e.toString()));
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<PlayerBufferPreset>(
      appPreferencesProvider.select((p) => p.playerBufferPreset),
      (_, next) {
        final item = ref.read(feedControllerProvider).currentItem;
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
    ref.listen<int>(navigationTabProvider, (prev, next) {
      if (prev == 0 && next != 0) {
        _setThumbPlaybackPriority(false);
        if (!ref.read(audioOnlyModeProvider)) {
          unawaited(_pool.pauseActive());
          _networkVideoCache.pauseAutoCacheTasks();
        }
      } else if (prev != 0 && next == 0) {
        _setThumbPlaybackPriority(true);
        _feedBottomBarRevealed = false;
        _syncImmersiveProvider();
        final hasReturnTab = ref.read(feedReturnTabProvider) != null;
        if (hasReturnTab ||
            ref.read(appPreferencesProvider).autoPlayOnEnterFeed) {
          unawaited(_pool.resumeActive());
        } else {
          unawaited(_pool.pauseActive());
        }
      }
    });
    final feedState = ref.watch(feedControllerProvider);
    final isAudioOnly = ref.watch(audioOnlyModeProvider);
    final prefs = ref.watch(appPreferencesProvider);
    final gesturePreset = _isLandscape
        ? prefs.landscapeGesturePreset
        : prefs.portraitGesturePreset;
    final videoFitMode = _isLandscape
        ? prefs.landscapeVideoFit
        : prefs.portraitVideoFit;
    final l10n = AppLocalizations.of(context);
    _syncPoolIfNeeded(feedState);

    if (feedState.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (feedState.items.isEmpty) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.swipe_vertical, size: 64),
                const SizedBox(height: 16),
                Text(
                  l10n.emptyFeedTitle,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.emptyFeedSubtitle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: [
                    FilledButton.icon(
                      onPressed: () async {
                        final notifier =
                            ref.read(feedControllerProvider.notifier);
                        await notifier.scanDefaultLocalMedia(force: true);
                        await notifier.reloadFromRepository();
                      },
                      icon: const Icon(Icons.perm_media_outlined),
                      label: Text(l10n.scanLocalNow),
                    ),
                    OutlinedButton.icon(
                      onPressed: () =>
                          ref.read(navigationTabProvider.notifier).selectTab(1),
                      icon: const Icon(Icons.folder_open),
                      label: Text(l10n.goToLibrary),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    final isFeedTabActive = ref.watch(navigationTabProvider) == 0;
    final returnTab = ref.watch(feedReturnTabProvider);

    final hideBottomBarNow =
        prefs.autoHideFeedBottomBar && !_feedBottomBarRevealed;

    return PopScope(
      canPop: !isFeedTabActive ||
          (!_isLandscape &&
              !_clearScreenMode &&
              !hideBottomBarNow &&
              !_isScreenLocked &&
              returnTab == null),
      onPopInvokedWithResult: isFeedTabActive
          ? (didPop, _) {
              if (didPop) return;
              if (_isScreenLocked) {
                return;
              }
              if (_isLandscape) {
                _setLandscape(false);
              } else if (_clearScreenMode) {
                _setClearScreen(false);
              } else if (hideBottomBarNow) {
                _setFeedBottomBarRevealed(true);
              } else if (returnTab != null) {
                ref.read(navigationTabProvider.notifier).returnFromFeed();
              }
            }
          : null,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: isFeedTabActive
            ? kDarkPlayerOverlayStyle
            : (Theme.of(context).brightness == Brightness.light
                ? const SystemUiOverlayStyle(
                    statusBarColor: Colors.transparent,
                    statusBarIconBrightness: Brightness.dark,
                    statusBarBrightness: Brightness.light,
                  )
                : kDarkPlayerOverlayStyle),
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
              itemCount: feedState.items.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) {
                final item = feedState.items[index];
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
                  isActive: index == feedState.currentIndex,
                  expectAutoPlay: _hasSwipedInFeed ||
                      returnTab != null ||
                      prefs.autoPlayOnEnterFeed ||
                      index != feedState.currentIndex,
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
                  playbackRate: _playbackRate,
                  isSpeedLocked: _isSpeedLocked,
                  isAudioOnly: isAudioOnly,
                  isClearScreen: _clearScreenMode,
                  isAutoOverlayHidden: _autoOverlayHidden,
                  isLandscape: _isLandscape,
                  isScreenLocked: _isScreenLocked,
                  isBottomBarHidden: hideBottomBarNow,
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
                  aiRecommendReason:
                      feedState.playbackMode == FeedPlaybackMode.smartRecommend
                          ? feedState.aiRecommendReasons[item.id]
                          : null,
                  onToggleFavorite: () => ref
                      .read(feedControllerProvider.notifier)
                      .toggleFavorite(item),
                  onOpenLongPressMenu: () => _openPlaybackOptionsSheet(
                    item,
                    handle,
                    feedState.playbackMode,
                  ),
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
                  onHoldSpeedActiveChanged: (active) {
                    if (_isHoldSpeeding == active) return;
                    setState(() => _isHoldSpeeding = active);
                    _syncImmersiveProvider();
                    _syncSystemUiMode();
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
                  onBottomBarRevealChanged: (revealed) {
                    if (ref.read(appPreferencesProvider).feedBottomBarWakeMode ==
                        FeedBottomBarWakeMode.backOnly) {
                      return;
                    }
                    _setFeedBottomBarRevealed(revealed);
                  },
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
                        debugPrint('[FeedPage] retry open failed: $e');
                      }
                    }());
                  },
                );
              },
            ),
            if (_resumeTipText != null)
              Positioned(
                right: 14,
                bottom: MediaQuery.paddingOf(context).bottom + 76,
                child: IgnorePointer(
                  child: Container(
                    key: const Key('feed_resume_tip'),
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

class FeedItemSlide extends StatefulWidget {
  const FeedItemSlide({
    super.key,
    required this.item,
    required this.handle,
    required this.playbackRate,
    this.isSpeedLocked = false,
    required this.isAudioOnly,
    required this.isClearScreen,
    this.isAutoOverlayHidden = false,
    required this.isLandscape,
    required this.isScreenLocked,
    required this.gesturePreset,
    required this.videoFitMode,
    required this.longPressSpeed,
    this.speedBarStyle = EdgeSpeedBarStyle.tiered,
    this.leftEdgeAction = EdgeLongPressAction.variableSpeed,
    this.rightEdgeAction = EdgeLongPressAction.variableSpeed,
    this.enableLeftSwipeBrightness = false,
    this.enableRightSwipeVolume = false,
    this.currentVolume = 100.0,
    this.currentBrightness = 0.5,
    this.onVolumeChange,
    this.onBrightnessChange,
    required this.favoriteIconStyle,
    this.customFavoriteIconPath,
    required this.streamSpeedBps,
    required this.onToggleFavorite,
    required this.onOpenLongPressMenu,
    this.onDeleteCurrentVideo,
    this.onLockSpeed,
    this.onUnlockSpeed,
    this.onHoldSpeedActiveChanged,
    this.onMultiTouchChanged,
    required this.onExitClearScreen,
    required this.onExitAudioOnly,
    required this.onToggleLandscape,
    required this.onToggleScreenLock,
    this.aiRecommendReason,
    this.onWakeAutoOverlay,
    this.onResetAutoClear,
    this.onBottomBarRevealChanged,
    this.onRebufferStall,
    this.onRetry,
    this.externalError,
    this.showResolutionBadge = false,
    this.showZoomResetButton = true,
    this.isStandalone = false,
    this.isBottomBarHidden = false,
    this.isActive = true,
    this.expectAutoPlay = false,
    this.resolveCachedThumbnail,
    this.peekCachedThumbnail,
    this.onLetterboxDetected,
    this.zoomScale = 1.0,
    this.onZoomScaleChanged,
  });

  final MediaItem item;
  final VideoPlayerHandle? handle;
  final bool isActive;
  final bool expectAutoPlay;
  final Future<String?> Function(String itemId)? resolveCachedThumbnail;
  final String? Function(String itemId)? peekCachedThumbnail;
  final VoidCallback? onLetterboxDetected;
  final double zoomScale;
  final ValueChanged<double>? onZoomScaleChanged;
  final double playbackRate;
  final bool isSpeedLocked;
  final bool isAudioOnly;
  final bool isClearScreen;
  final bool isAutoOverlayHidden;
  final bool isLandscape;
  final bool isScreenLocked;
  final GesturePreset gesturePreset;
  final VideoFitMode videoFitMode;
  final double longPressSpeed;
  final EdgeSpeedBarStyle speedBarStyle;
  final EdgeLongPressAction leftEdgeAction;
  final EdgeLongPressAction rightEdgeAction;
  final bool enableLeftSwipeBrightness;
  final bool enableRightSwipeVolume;
  final double currentVolume;
  final double currentBrightness;
  final ValueChanged<double>? onVolumeChange;
  final ValueChanged<double>? onBrightnessChange;
  final FavoriteIconStyle favoriteIconStyle;
  final String? customFavoriteIconPath;
  final int streamSpeedBps;
  final String? aiRecommendReason;
  final VoidCallback onToggleFavorite;
  final VoidCallback onOpenLongPressMenu;
  final VoidCallback? onDeleteCurrentVideo;
  final ValueChanged<double>? onLockSpeed;
  final VoidCallback? onUnlockSpeed;
  final ValueChanged<bool>? onHoldSpeedActiveChanged;
  final ValueChanged<bool>? onMultiTouchChanged;
  final VoidCallback onExitClearScreen;
  final VoidCallback onExitAudioOnly;
  final VoidCallback onToggleLandscape;
  final VoidCallback onToggleScreenLock;
  final VoidCallback? onWakeAutoOverlay;
  final VoidCallback? onResetAutoClear;
  final ValueChanged<bool>? onBottomBarRevealChanged;
  final VoidCallback? onRebufferStall;
  final VoidCallback? onRetry;
  final String? externalError;
  final bool showResolutionBadge;
  final bool showZoomResetButton;
  final bool isStandalone;
  final bool isBottomBarHidden;

  @override
  State<FeedItemSlide> createState() => _FeedItemSlideState();
}

class _FeedItemSlideState extends State<FeedItemSlide> {
  bool _playing = true;
  bool _userPaused = false;
  bool _buffering = false;
  bool _controlsVisible = false;
  bool _lockHintVisible = false;
  bool _isHoldSpeeding = false;
  Timer? _controlsHideTimer;
  Timer? _lockHintTimer;
  Timer? _stallHintTimer;
  Timer? _topStallHintHideTimer;
  Timer? _resolutionTagTimer;
  bool _resolutionTagVisible = false;
  bool _resolutionTagArmed = true;
  int _bufferingStallCount = 0;
  int _stallHintCount = 0;
  DateTime? _lastStallHintAt;
  String? _topStallHintText;
  bool _topStallHintVisible = false;
  String? _favoriteFeedbackText;
  bool _favoriteFeedbackIsFav = false;
  bool _favoriteFeedbackVisible = false;
  Timer? _favoriteFeedbackTimer;
  bool _sawPlaybackOnce = false;
  bool _hasProgressedPlayback = false;
  bool _surfaceReady = false;
  bool _surfaceSettled = false;
  Timer? _surfaceSettleTimer;
  bool _autoRetriedLoopbackError = false;
  String? _playbackError;
  String? _resolvedThumbPath;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  Duration _buffer = Duration.zero;
  int _videoWidth = 0;
  int _videoHeight = 0;
  bool _detectedLetterbox = false;
  double _detectedTopBarFrac = 0.0;
  double _detectedBottomBarFrac = 0.0;
  bool _appliedAutoLandscapeZoom = false;
  bool _letterboxCheckFinished = false;
  bool _letterboxCheckInFlight = false;
  int _letterboxAttemptCount = 0;
  int _letterboxEpoch = 0;
  Timer? _letterboxProbeTimer;

  StreamSubscription<Duration>? _posSub;
  StreamSubscription<Duration>? _durSub;
  StreamSubscription<Duration>? _bufPosSub;
  StreamSubscription<bool>? _playSub;
  StreamSubscription<bool>? _bufSub;
  StreamSubscription<String>? _errSub;
  StreamSubscription<({int width, int height})>? _sizeSub;
  StreamSubscription<bool>? _surfaceSub;

  @override
  void initState() {
    super.initState();
    _attachHandleStreams();
    _resolveFallbackThumbnail();
  }

  void _resolveFallbackThumbnail() {
    final inlineThumb = widget.item.thumbnailPath?.trim();
    if (inlineThumb != null && inlineThumb.isNotEmpty) {
      _resolvedThumbPath = inlineThumb;
      return;
    }
    final syncedThumb = widget.peekCachedThumbnail?.call(widget.item.id)?.trim();
    if (syncedThumb != null && syncedThumb.isNotEmpty) {
      _resolvedThumbPath = syncedThumb;
      return;
    }
    _resolvedThumbPath = null;
    final resolver = widget.resolveCachedThumbnail;
    if (resolver == null) return;
    final itemId = widget.item.id;
    unawaited(
      resolver(itemId).then((path) {
        if (!mounted || widget.item.id != itemId) return;
        final trimmed = path?.trim();
        if (trimmed != null && trimmed.isNotEmpty && trimmed != _resolvedThumbPath) {
          setState(() => _resolvedThumbPath = trimmed);
          _scheduleLetterboxProbe();
        }
      }).catchError((_) {}),
    );
  }

  void _resetLetterboxState() {
    _letterboxEpoch++;
    _letterboxProbeTimer?.cancel();
    _letterboxProbeTimer = null;
    _detectedLetterbox = false;
    _detectedTopBarFrac = 0.0;
    _detectedBottomBarFrac = 0.0;
    _appliedAutoLandscapeZoom = false;
    _letterboxCheckFinished = false;
    _letterboxCheckInFlight = false;
    _letterboxAttemptCount = 0;
  }

  void _scheduleLetterboxProbe() {
    if (!mounted ||
        _detectedLetterbox ||
        _letterboxCheckFinished ||
        _letterboxCheckInFlight ||
        !widget.isActive ||
        widget.isAudioOnly ||
        _videoWidth <= 0 ||
        _videoHeight <= 0 ||
        _videoWidth >= _videoHeight) {
      return;
    }

    final itemId = widget.item.id;
    final videoW = _videoWidth;
    final videoH = _videoHeight;
    final thumbPath = (widget.item.thumbnailPath?.trim().isNotEmpty == true)
        ? widget.item.thumbnailPath!.trim()
        : _resolvedThumbPath;
    final canReadLocalThumb = thumbPath != null &&
        thumbPath.isNotEmpty &&
        !isRemoteSidecarThumbPath(thumbPath);

    if (canReadLocalThumb && _letterboxAttemptCount == 0) {
      _letterboxProbeTimer?.cancel();
      unawaited(
        _runLetterboxProbe(
          epoch: _letterboxEpoch,
          itemId: itemId,
          videoW: videoW,
          videoH: videoH,
          localThumbPath: thumbPath,
        ),
      );
      return;
    }

    final handle = widget.handle;
    if (handle == null || !_playing || _buffering || !_sawPlaybackOnce) {
      return;
    }
    if (_letterboxProbeTimer?.isActive == true || _letterboxAttemptCount >= 2) {
      return;
    }
    final delay = _letterboxAttemptCount == 0
        ? const Duration(milliseconds: 800)
        : const Duration(milliseconds: 2200);
    final epoch = _letterboxEpoch;
    _letterboxProbeTimer = Timer(delay, () {
      if (!mounted || epoch != _letterboxEpoch) return;
      unawaited(
        _runLetterboxProbe(
          epoch: epoch,
          itemId: itemId,
          videoW: videoW,
          videoH: videoH,
        ),
      );
    });
  }

  Future<void> _runLetterboxProbe({
    required int epoch,
    required String itemId,
    required int videoW,
    required int videoH,
    String? localThumbPath,
  }) async {
    if (!mounted ||
        epoch != _letterboxEpoch ||
        _letterboxCheckFinished ||
        _letterboxCheckInFlight) {
      return;
    }
    _letterboxCheckInFlight = true;
    _letterboxAttemptCount++;
    try {
      Uint8List? bytes;
      final fromLocalThumb = localThumbPath != null;
      if (fromLocalThumb) {
        bytes = await readLocalThumbnailBytes(localThumbPath);
      } else {
        final handle = widget.handle;
        if (handle == null || handle.isDisposed) return;
        bytes = await handle.screenshot().timeout(const Duration(seconds: 2));
      }

      if (!mounted || epoch != _letterboxEpoch || widget.item.id != itemId) {
        return;
      }
      if (bytes == null || bytes.isEmpty) {
        if (!fromLocalThumb && _letterboxAttemptCount >= 2) {
          _letterboxCheckFinished = true;
        } else {
          _scheduleLetterboxProbe();
        }
        return;
      }

      final result = await detectHorizontalLetterboxFromImageBytes(
        bytes,
        sourceVideoWidth: videoW,
        sourceVideoHeight: videoH,
      );
      if (!mounted || epoch != _letterboxEpoch || widget.item.id != itemId) {
        return;
      }
      if (result.isHorizontalContentInPortrait) {
        setState(() {
          _detectedLetterbox = true;
          _detectedTopBarFrac = result.topBarFraction;
          _detectedBottomBarFrac = result.bottomBarFraction;
          _letterboxCheckFinished = true;
        });
        widget.onLetterboxDetected?.call();
      } else if (result.isAllDarkFrame && _letterboxAttemptCount < 2) {
        _scheduleLetterboxProbe();
      } else {
        _letterboxCheckFinished = true;
      }
    } catch (_) {
      if (mounted && epoch == _letterboxEpoch && _letterboxAttemptCount >= 2) {
        _letterboxCheckFinished = true;
      }
    } finally {
      _letterboxCheckInFlight = false;
    }
  }

  @override
  void didUpdateWidget(covariant FeedItemSlide oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.id != widget.item.id ||
        oldWidget.item.thumbnailPath != widget.item.thumbnailPath) {
      if (oldWidget.item.id != widget.item.id) {
        _userPaused = false;
        _bufferingStallCount = 0;
        _stallHintCount = 0;
        _lastStallHintAt = null;
        _sawPlaybackOnce = false;
        _hasProgressedPlayback = false;
        _stallHintTimer?.cancel();
        _topStallHintHideTimer?.cancel();
        _topStallHintText = null;
        _topStallHintVisible = false;
        _resetLetterboxState();
      }
      _resolveFallbackThumbnail();
      _scheduleLetterboxProbe();
    }
    if (oldWidget.handle != widget.handle) {
      _detachHandleStreams();
      _attachHandleStreams();
    }
    if (oldWidget.isActive != widget.isActive) {
      if (widget.isActive) {
        _resolutionTagArmed = true;
        _maybeShowResolutionTag();
        _scheduleLetterboxProbe();
      } else {
        _userPaused = false;
        _stallHintTimer?.cancel();
        _topStallHintHideTimer?.cancel();
        _letterboxProbeTimer?.cancel();
        _topStallHintVisible = false;
        _hideResolutionTag();
      }
    }
    if (oldWidget.showResolutionBadge != widget.showResolutionBadge) {
      if (!widget.showResolutionBadge) {
        _hideResolutionTag();
      } else {
        _resolutionTagArmed = true;
        _maybeShowResolutionTag();
      }
    }
    if (oldWidget.isLandscape != widget.isLandscape) {
      _controlsHideTimer?.cancel();
      _lockHintTimer?.cancel();
      _controlsVisible = false;
      _lockHintVisible = false;
      _appliedAutoLandscapeZoom = false;
    }
    if (oldWidget.isScreenLocked != widget.isScreenLocked &&
        widget.isScreenLocked) {
      _controlsHideTimer?.cancel();
      _controlsVisible = false;
      _flashLockHint();
    }
  }

  @override
  void dispose() {
    _controlsHideTimer?.cancel();
    _lockHintTimer?.cancel();
    _stallHintTimer?.cancel();
    _topStallHintHideTimer?.cancel();
    _resolutionTagTimer?.cancel();
    _favoriteFeedbackTimer?.cancel();
    _letterboxProbeTimer?.cancel();
    _detachHandleStreams();
    super.dispose();
  }

  void _handleDoubleTapFavorite() {
    final willFavorite = !widget.item.isFavorite;
    widget.onToggleFavorite();
    if (!willFavorite && !widget.isLandscape) {
      _favoriteFeedbackTimer?.cancel();
      setState(() {
        _favoriteFeedbackText =
            AppLocalizations.of(context).s.feedUnfavoritedToast;
        _favoriteFeedbackIsFav = false;
        _favoriteFeedbackVisible = true;
      });
      _favoriteFeedbackTimer = Timer(const Duration(milliseconds: 1200), () {
        if (!mounted) return;
        setState(() => _favoriteFeedbackVisible = false);
      });
    } else if (_favoriteFeedbackVisible) {
      _favoriteFeedbackTimer?.cancel();
      setState(() => _favoriteFeedbackVisible = false);
    }
  }

  void _hideResolutionTag() {
    _resolutionTagTimer?.cancel();
    _resolutionTagTimer = null;
    if (_resolutionTagVisible && mounted) {
      setState(() => _resolutionTagVisible = false);
    } else {
      _resolutionTagVisible = false;
    }
  }

  void _maybeShowResolutionTag() {
    if (!widget.isActive ||
        !widget.showResolutionBadge ||
        !_resolutionTagArmed ||
        !_playing ||
        widget.isAudioOnly ||
        _videoWidth <= 0 ||
        _videoHeight <= 0) {
      return;
    }
    _resolutionTagArmed = false;
    _resolutionTagTimer?.cancel();
    if (mounted) {
      setState(() => _resolutionTagVisible = true);
    } else {
      _resolutionTagVisible = true;
    }
    _resolutionTagTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _resolutionTagVisible) {
        setState(() => _resolutionTagVisible = false);
      }
    });
  }

  void _flashLockHint() {
    _lockHintTimer?.cancel();
    setState(() => _lockHintVisible = true);
    _lockHintTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _lockHintVisible = false);
      }
    });
  }

  void _unlockScreen() {
    _lockHintTimer?.cancel();
    setState(() {
      _lockHintVisible = false;
      _controlsVisible = true;
    });
    _scheduleControlsAutoHide();
    widget.onToggleScreenLock();
  }

  static const int _maxStallHintsPerVideo = 3;
  static const Duration _stallHintCooldown = Duration(seconds: 25);
  static const Duration _stallHintDisplayDuration =
      Duration(milliseconds: 3500);

  bool get _isInFirstHalfOfPlayback {
    final totalMs = widget.item.durationMs > 0
        ? widget.item.durationMs
        : _duration.inMilliseconds;
    if (totalMs <= 0) return true;
    return _position.inMilliseconds < (totalMs * 0.50).round();
  }

  bool get _canShowStallHint {
    if (!widget.isActive ||
        widget.item.sourceType == MediaSourceType.local ||
        _stallHintCount >= _maxStallHintsPerVideo ||
        !_isInFirstHalfOfPlayback) {
      return false;
    }
    final last = _lastStallHintAt;
    if (last != null &&
        DateTime.now().difference(last) < _stallHintCooldown) {
      return false;
    }
    return true;
  }

  void _handleBufferingTelemetry(bool buffering) {
    if (!_canShowStallHint) {
      if (!buffering || !_isInFirstHalfOfPlayback) {
        _stallHintTimer?.cancel();
      }
      return;
    }
    if (!buffering) {
      _stallHintTimer?.cancel();
      return;
    }
    if (_sawPlaybackOnce) {
      _bufferingStallCount++;
      if (_bufferingStallCount >= 2) {
        _showEstimatedSpeedHint();
        return;
      }
    }
    _stallHintTimer?.cancel();
    _stallHintTimer = Timer(const Duration(seconds: 5), () {
      if (mounted && _buffering && _canShowStallHint) {
        _showEstimatedSpeedHint();
      }
    });
  }

  void _showEstimatedSpeedHint() {
    if (!mounted || !_canShowStallHint) return;
    _stallHintCount++;
    _bufferingStallCount = 0;
    _lastStallHintAt = DateTime.now();
    _stallHintTimer?.cancel();
    final durationMs = widget.item.durationMs > 0
        ? widget.item.durationMs
        : _duration.inMilliseconds;
    final recommended = _estimateSmoothSpeedLabel(
      widget.item.sizeBytes,
      durationMs,
    );
    final l10n = AppLocalizations.of(context);
    final msg = recommended != null
        ? l10n.s.feedNetworkSlowWithSpeed(recommended)
        : l10n.s.feedNetworkSlowGeneric;
    _topStallHintHideTimer?.cancel();
    setState(() {
      _topStallHintText = msg;
      _topStallHintVisible = true;
    });
    _topStallHintHideTimer = Timer(_stallHintDisplayDuration, () {
      if (!mounted) return;
      setState(() => _topStallHintVisible = false);
    });
  }

  static String? _estimateSmoothSpeedLabel(int sizeBytes, int durationMs) {
    if (sizeBytes <= 0 || durationMs <= 0) return null;
    final bytesPerSec = (sizeBytes / (durationMs / 1000.0)) * 1.3;
    if (bytesPerSec >= 1024 * 1024) {
      return '${(bytesPerSec / (1024 * 1024)).toStringAsFixed(1)} MB/s';
    }
    return '${(bytesPerSec / 1024).toStringAsFixed(0)} KB/s';
  }

  void _scheduleControlsAutoHide() {
    _controlsHideTimer?.cancel();
    _controlsHideTimer = Timer(const Duration(seconds: 4), () {
      if (mounted && _controlsVisible) {
        setState(() => _controlsVisible = false);
        widget.onBottomBarRevealChanged?.call(false);
      }
    });
  }

  void _toggleControlsVisibility() {
    final next = !_controlsVisible;
    setState(() => _controlsVisible = next);
    widget.onBottomBarRevealChanged?.call(next);
    if (next) {
      _scheduleControlsAutoHide();
    } else {
      _controlsHideTimer?.cancel();
    }
  }

  void _attachHandleStreams() {
    final handle = widget.handle;
    _playbackError = null;
    _autoRetriedLoopbackError = false;
    _resolutionTagArmed = true;
    _hideResolutionTag();
    if (handle == null) {
      _videoWidth = 0;
      _videoHeight = 0;
      _buffer = Duration.zero;
      _buffering = true;
      return;
    }
    _playing = handle.isPlaying;
    if (_playing) {
      _sawPlaybackOnce = true;
    }
    _buffering = handle.isBuffering;
    _position = handle.currentPosition;
    final hasRenderableSurface = handle is VideoPlayerRenderableState;
    _surfaceReady = handle.isRenderSurfaceReady;
    if (!hasRenderableSurface) {
      _surfaceSettled = _surfaceReady;
    } else if (_surfaceReady && !_buffering) {
      _surfaceSettled = true;
    } else {
      _surfaceSettled = false;
    }
    if (_playing &&
        !_buffering &&
        _position >= const Duration(milliseconds: 500)) {
      _hasProgressedPlayback = true;
    }
    _duration = handle.currentDuration;
    _buffer = handle.currentBuffer;
    _videoWidth = handle.videoWidth;
    _videoHeight = handle.videoHeight;
    _maybeShowResolutionTag();
    _scheduleLetterboxProbe();

    _posSub = handle.positionStream.listen((pos) {
      if (_playing &&
          !_buffering &&
          pos >= const Duration(milliseconds: 500)) {
        _hasProgressedPlayback = true;
      }
      if (_playing &&
          !_buffering &&
          _surfaceReady &&
          !_surfaceSettled &&
          pos >= const Duration(milliseconds: 25)) {
        _surfaceSettleTimer?.cancel();
        if (mounted) {
          setState(() => _surfaceSettled = true);
        } else {
          _surfaceSettled = true;
        }
      }
      if (mounted) setState(() => _position = pos);
    });
    _surfaceSub = handle.renderSurfaceReadyStream.listen((ready) {
      if (!mounted) return;
      if (_surfaceReady == ready && (ready || !_surfaceSettled)) return;
      _surfaceSettleTimer?.cancel();
      if (!ready) {
        setState(() {
          _surfaceReady = false;
          _surfaceSettled = false;
        });
        return;
      }
      if (!hasRenderableSurface ||
          (_playing && !_buffering && _position >= const Duration(milliseconds: 25))) {
        setState(() {
          _surfaceReady = true;
          _surfaceSettled = true;
        });
        return;
      }
      setState(() => _surfaceReady = true);
      _surfaceSettleTimer = Timer(const Duration(milliseconds: 95), () {
        if (!mounted || !_surfaceReady) return;
        setState(() => _surfaceSettled = true);
      });
    });
    _durSub = handle.durationStream.listen((dur) {
      if (mounted) setState(() => _duration = dur);
    });
    _bufPosSub = handle.bufferStream.listen((buf) {
      if (mounted && _buffer != buf) setState(() => _buffer = buf);
    });
    _playSub = handle.playingStream.listen((playing) {
      if (playing) {
        _sawPlaybackOnce = true;
        _userPaused = false;
        _playbackError = null;
        _autoRetriedLoopbackError = false;
      }
      if (mounted) setState(() => _playing = playing);
      if (playing) {
        _maybeShowResolutionTag();
        _scheduleLetterboxProbe();
      } else {
        _hideResolutionTag();
      }
    });
    _bufSub = handle.bufferingStream.listen((buffering) {
      final becameBuffering = buffering && !_buffering;
      if (mounted && _buffering != buffering) {
        setState(() => _buffering = buffering);
      }
      if (becameBuffering &&
          _hasProgressedPlayback &&
          widget.item.sourceType.isNetworkSource) {
        widget.onRebufferStall?.call();
      }
      _handleBufferingTelemetry(buffering);
      if (!buffering) {
        _scheduleLetterboxProbe();
      }
    });
    _errSub = handle.errorStream.listen((err) {
      final msg = err.trim();
      if (msg.isEmpty) return;
      debugPrint(
        '[FeedItemSlide] player error (${widget.item.title}): $msg',
      );
      if (msg.contains('127.0.0.1') &&
          !_autoRetriedLoopbackError &&
          widget.onRetry != null) {
        _autoRetriedLoopbackError = true;
        Future<void>.delayed(const Duration(milliseconds: 450), () {
          if (!mounted) return;
          setState(() {
            _playbackError = null;
            _buffering = true;
          });
          widget.onRetry?.call();
        });
        return;
      }
      if (mounted) {
        setState(() {
          _playbackError = msg;
          _buffering = false;
        });
      }
    });
    _sizeSub = handle.videoSizeStream.listen((size) {
      if (!mounted) return;
      if (size.width != _videoWidth || size.height != _videoHeight) {
        setState(() {
          _videoWidth = size.width;
          _videoHeight = size.height;
        });
        _maybeShowResolutionTag();
        _scheduleLetterboxProbe();
      }
    });
  }

  void _detachHandleStreams() {
    _stallHintTimer?.cancel();
    _stallHintTimer = null;
    _letterboxProbeTimer?.cancel();
    _letterboxProbeTimer = null;
    _surfaceSettleTimer?.cancel();
    _surfaceSettleTimer = null;
    _bufferingStallCount = 0;
    _sawPlaybackOnce = false;
    _hasProgressedPlayback = false;
    _surfaceReady = false;
    _surfaceSettled = false;
    unawaited(_posSub?.cancel());
    unawaited(_durSub?.cancel());
    unawaited(_bufPosSub?.cancel());
    unawaited(_playSub?.cancel());
    unawaited(_bufSub?.cancel());
    unawaited(_errSub?.cancel());
    unawaited(_sizeSub?.cancel());
    unawaited(_surfaceSub?.cancel());
    _posSub = null;
    _durSub = null;
    _bufPosSub = null;
    _playSub = null;
    _bufSub = null;
    _errSub = null;
    _sizeSub = null;
    _surfaceSub = null;
  }

  String _formatSize(int bytes) {
    if (bytes >= 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  String _formatClock(Duration d) {
    final total = d.inSeconds.clamp(0, 359999);
    final m = (total ~/ 60).toString().padLeft(2, '0');
    final s = (total % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final handle = widget.handle;
    final currentPos = handle?.currentPosition ?? _position;
    final currentBuf = widget.item.sourceType == MediaSourceType.smb
        ? (handle?.currentBuffer ?? _buffer)
        : Duration.zero;
    final totalDur = _duration > Duration.zero
        ? _duration
        : (handle?.currentDuration ??
            (widget.item.durationMs > 0
                ? Duration(milliseconds: widget.item.durationMs)
                : Duration.zero));
    final isPlaying = handle?.isPlaying ?? _playing;
    final isLandscapeVideo =
        _videoWidth > 0 &&
        _videoHeight > 0 &&
        (_videoWidth > _videoHeight || _detectedLetterbox);

    final effectiveError = _playbackError ?? widget.externalError;
    final thumbPath = (widget.item.thumbnailPath?.trim().isNotEmpty == true)
        ? widget.item.thumbnailPath!.trim()
        : _resolvedThumbPath;
    final hasThumbnail = thumbPath != null && thumbPath.isNotEmpty;
    final isWaitingFirstFrame = handle == null ||
        !_surfaceReady ||
        (!_surfaceSettled && (_playing || !_buffering)) ||
        (!_sawPlaybackOnce &&
            (_videoWidth <= 0 || _videoHeight <= 0 || _buffering));
    final showCoverOverlay = hasThumbnail && isWaitingFirstFrame;
    final showFrostedPlaceholder =
        !hasThumbnail && isWaitingFirstFrame && effectiveError == null;
    final mediaContent = widget.isAudioOnly
        ? _AudioOnlyStage(
            title: widget.item.title,
            isPlaying: isPlaying,
            position: currentPos,
            duration: totalDur,
            formatClock: _formatClock,
            onExitAudioOnly: widget.onExitAudioOnly,
          )
        : Stack(
            fit: StackFit.expand,
            children: [
              if (handle != null)
                handle.buildVideoWidget(fit: widget.videoFitMode.boxFit)
              else
                const ColoredBox(color: Colors.black),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 140),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeOut,
                child: showCoverOverlay
                    ? IgnorePointer(
                        key: ValueKey('cover_${widget.item.id}'),
                        child: ColoredBox(
                          color: Colors.black,
                          child: SizedBox.expand(
                            child: buildLocalThumbnailImage(
                              thumbPath,
                              fit: widget.videoFitMode.boxFit,
                            ),
                          ),
                        ),
                      )
                    : (showFrostedPlaceholder
                        ? const IgnorePointer(
                            key: ValueKey('frosted_loading_stage'),
                            child: _FrostedVideoLoadingStage(),
                          )
                        : const SizedBox.shrink()),
              ),
            ],
          );

    final showCenterPlayButton = widget.isActive &&
        !_buffering &&
        handle != null &&
        (_userPaused || (!widget.expectAutoPlay && !_sawPlaybackOnce));

    final showLandscapeControls = !widget.isScreenLocked &&
        widget.isLandscape &&
        !widget.isClearScreen &&
        ((widget.gesturePreset == GesturePreset.douyinSelected &&
                _controlsVisible) ||
            (widget.gesturePreset == GesturePreset.classicSwipe && !isPlaying));

    return LayoutBuilder(
      builder: (context, rootConstraints) {
        final viewportW = rootConstraints.maxWidth;
        final viewportH = rootConstraints.maxHeight;
        if (widget.isActive &&
            widget.isLandscape &&
            _detectedLetterbox &&
            !_appliedAutoLandscapeZoom &&
            _videoWidth > 0 &&
            _videoHeight > 0 &&
            viewportW > viewportH) {
          _appliedAutoLandscapeZoom = true;
          if ((widget.zoomScale - 1.0).abs() <= 0.02) {
            final ideal = computeIdealLandscapeZoomScale(
              videoWidth: _videoWidth,
              videoHeight: _videoHeight,
              viewportWidth: viewportW,
              viewportHeight: viewportH,
              topBarFraction: _detectedTopBarFrac,
              bottomBarFraction: _detectedBottomBarFrac,
            );
            if ((ideal - 1.0).abs() > 0.02) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted &&
                    widget.isActive &&
                    widget.isLandscape &&
                    _detectedLetterbox &&
                    (widget.zoomScale - 1.0).abs() <= 0.02) {
                  widget.onZoomScaleChanged?.call(ideal);
                }
              });
            }
          }
        }
        return Stack(
      fit: StackFit.expand,
      children: [
        if (widget.isScreenLocked)
          GestureDetector(
            key: const Key('feed_screen_lock_absorber'),
            behavior: HitTestBehavior.opaque,
            onTap: _flashLockHint,
            onDoubleTap: _flashLockHint,
            onLongPress: _flashLockHint,
            child: (widget.zoomScale - 1.0).abs() > 0.015
                ? Transform.scale(
                    scale: widget.zoomScale,
                    alignment: Alignment.center,
                    child: mediaContent,
                  )
                : mediaContent,
          )
        else
          SwipeGestureOverlay(
            isPlaying: isPlaying,
            currentPosition: currentPos,
            totalDuration: totalDur,
            gesturePreset: widget.gesturePreset,
            isLandscape: widget.isLandscape,
            longPressSpeed: widget.longPressSpeed,
            speedBarStyle: widget.speedBarStyle,
            leftEdgeAction: widget.leftEdgeAction,
            rightEdgeAction: widget.rightEdgeAction,
            enableLeftSwipeBrightness: widget.enableLeftSwipeBrightness,
            enableRightSwipeVolume: widget.enableRightSwipeVolume,
            currentVolume: widget.currentVolume,
            currentBrightness: widget.currentBrightness,
            onVolumeChange: widget.onVolumeChange,
            onBrightnessChange: widget.onBrightnessChange,
            onDeleteCurrentVideo: widget.onDeleteCurrentVideo,
            isSpeedLocked: widget.isSpeedLocked,
            lockedSpeed: widget.playbackRate,
            onToggleControls: _toggleControlsVisibility,
            onHoldSpeedStart: () =>
                unawaited(handle?.setRate(widget.longPressSpeed)),
            onHoldSpeedChange: (speed) => unawaited(handle?.setRate(speed)),
            onHoldSpeedEnd: () =>
                unawaited(handle?.setRate(widget.playbackRate)),
            onLockSpeed: widget.onLockSpeed,
            onUnlockSpeed: widget.onUnlockSpeed,
            onHoldSpeedActiveChanged: (active) {
              if (_isHoldSpeeding != active && mounted) {
                setState(() => _isHoldSpeeding = active);
              }
              widget.onHoldSpeedActiveChanged?.call(active);
            },
            onMultiTouchChanged: widget.onMultiTouchChanged,
            showZoomResetButton: widget.showZoomResetButton,
            showCenterPlayButton: showCenterPlayButton,
            zoomScale: widget.zoomScale,
            onZoomScaleChanged: widget.onZoomScaleChanged,
            onTogglePlayPause: () {
              if (widget.isClearScreen) {
                widget.onExitClearScreen();
                return;
              }
              if (widget.isAutoOverlayHidden) {
                widget.onWakeAutoOverlay?.call();
                widget.onBottomBarRevealChanged?.call(true);
                if (handle != null && handle.isPlaying) {
                  unawaited(handle.pause());
                  setState(() {
                    _playing = false;
                    _userPaused = true;
                  });
                } else if (isPlaying) {
                  setState(() {
                    _playing = false;
                    _userPaused = true;
                  });
                }
                return;
              }
              final wasPlaying = handle?.isPlaying ?? isPlaying;
              final nextPlaying = !wasPlaying;
              if (handle != null) {
                if (wasPlaying) {
                  unawaited(handle.pause());
                } else {
                  unawaited(handle.play());
                }
              }
              setState(() {
                _playing = nextPlaying;
                _userPaused = !nextPlaying;
              });
              widget.onBottomBarRevealChanged?.call(!nextPlaying);
              widget.onResetAutoClear?.call();
            },
            onDoubleTapFavorite: _handleDoubleTapFavorite,
            shouldShowHeartBurst: () => !widget.item.isFavorite,
            onSeek: (target) {
              unawaited(handle?.seek(target));
              setState(() => _position = target);
              widget.onResetAutoClear?.call();
            },
            onLongPressMenu: widget.onOpenLongPressMenu,
            child: mediaContent,
          ),
        if (!widget.isAudioOnly && effectiveError != null)
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 28),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white12, width: 0.8),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline_rounded,
                    color: Colors.white70,
                    size: 28,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context).s.feedVideoLoadFailed,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    effectiveError,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 11.5,
                    ),
                  ),
                  if (widget.onRetry != null) ...[
                    const SizedBox(height: 10),
                    TextButton.icon(
                      key: const Key('feed_playback_retry_button'),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.white.withValues(alpha: 0.14),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                      onPressed: () {
                        setState(() {
                          _playbackError = null;
                          _buffering = true;
                        });
                        widget.onRetry!();
                      },
                      icon: const Icon(Icons.refresh_rounded, size: 16),
                      label: Text(
                        AppLocalizations.of(context).s.feedReloadVideo,
                        style: const TextStyle(fontSize: 12.5),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          )
        else if (widget.isActive &&
            !widget.isAudioOnly &&
            (handle == null || _buffering))
          _BufferingSpeedOverlay(
            speedBytesPerSec: widget.streamSpeedBps,
            isSmb: widget.item.sourceType == MediaSourceType.smb,
          ),
        if (widget.showResolutionBadge &&
            !widget.isAudioOnly &&
            !widget.isClearScreen &&
            !widget.isScreenLocked &&
            _videoWidth > 0 &&
            _videoHeight > 0)
          Positioned(
            top: math.max(
                  MediaQuery.paddingOf(context).top,
                  MediaQuery.viewPaddingOf(context).top,
                ) +
                (widget.isLandscape ? 14 : 46),
            left: 24,
            right: 24,
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: _resolutionTagVisible ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 280),
                child: Center(
                  child: Text(
                    '$_videoWidth x $_videoHeight',
                    key: const Key('feed_resolution_badge'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                      shadows: [
                        Shadow(
                          color: Color(0x88000000),
                          blurRadius: 4,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        if (_topStallHintText != null &&
            !widget.isAudioOnly &&
            !widget.isClearScreen &&
            !widget.isScreenLocked)
          Positioned(
            top: math.max(
                  MediaQuery.paddingOf(context).top,
                  MediaQuery.viewPaddingOf(context).top,
                ) +
                (widget.isLandscape ? 54 : (_resolutionTagVisible ? 78 : 52)),
            left: 20,
            right: 20,
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: _topStallHintVisible ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 240),
                child: Center(
                  child: Container(
                    key: const Key('feed_top_stall_hint'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.58),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white12, width: 0.8),
                    ),
                    child: Text(
                      _topStallHintText!,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.90),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        if (_favoriteFeedbackText != null && !widget.isLandscape)
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: _favoriteFeedbackVisible ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 220),
                child: Center(
                  child: Container(
                    key: const Key('feed_favorite_toast'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white24, width: 0.9),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x55000000),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _favoriteFeedbackIsFav
                              ? Icons.favorite_rounded
                              : Icons.favorite_outline_rounded,
                          size: 18,
                          color: _favoriteFeedbackIsFav
                              ? const Color(0xFFFF6B95)
                              : Colors.white70,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          _favoriteFeedbackText!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        if (widget.isLandscape &&
            ((widget.isScreenLocked && _lockHintVisible) ||
                showLandscapeControls))
          Positioned(
            right: 20,
            top: 0,
            bottom: 0,
            child: Center(
              child: Material(
                color: Colors.black.withValues(alpha: 0.48),
                shape: const CircleBorder(
                  side: BorderSide(color: Colors.white24, width: 0.8),
                ),
                child: IconButton(
                  key: const Key('feed_screen_lock_button'),
                  tooltip: widget.isScreenLocked
                      ? AppLocalizations.of(context).s.feedUnlockScreenTooltip
                      : AppLocalizations.of(context).s.feedLockScreenTooltip,
                  onPressed: widget.isScreenLocked
                      ? _unlockScreen
                      : widget.onToggleScreenLock,
                  icon: Icon(
                    widget.isScreenLocked
                        ? Icons.lock_rounded
                        : Icons.lock_open_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
            ),
          ),
        if (showLandscapeControls) ...[
          // Top Douyin-style landscape bar: back + title
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 14, 16, 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.72),
                    Colors.transparent,
                  ],
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Row(
                  children: [
                    IconButton(
                      key: const Key('feed_landscape_back_button'),
                      tooltip: AppLocalizations.of(context).exitFullscreen,
                      onPressed: widget.onToggleLandscape,
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        widget.item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Bottom Douyin-style landscape bar: scrubber + favorite + speed + more + exit
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 2),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.78),
                    Colors.transparent,
                  ],
                ),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _FeedProgressScrubber(
                      key: const Key('feed_progress_scrubber'),
                      position: currentPos,
                      duration: totalDur,
                      bufferedPosition: currentBuf,
                      alignBottom: true,
                      compact: true,
                      formatClock: _formatClock,
                      onSeek: (target) {
                        _scheduleControlsAutoHide();
                        unawaited(handle?.seek(target));
                        setState(() => _position = target);
                      },
                    ),
                    const SizedBox(height: 2),
                    IconTheme(
                      data: const IconThemeData(color: Colors.white, size: 22),
                      child: Row(
                        children: [
                          if (widget.favoriteIconStyle !=
                              FavoriteIconStyle.hidden)
                            IconButton(
                              key: const Key('feed_favorite_button'),
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.all(6),
                              constraints: const BoxConstraints(
                                minWidth: 36,
                                minHeight: 36,
                              ),
                              onPressed: () {
                                _scheduleControlsAutoHide();
                                widget.onToggleFavorite();
                              },
                              icon: FavoriteIconWidget(
                                style: widget.favoriteIconStyle,
                                customPath: widget.customFavoriteIconPath,
                                isFavorite: widget.item.isFavorite,
                                size: 22,
                              ),
                            ),
                          const Spacer(),
                          TextButton(
                            key: const Key('feed_landscape_speed_button'),
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              minimumSize: const Size(36, 34),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            onPressed: () {
                              _scheduleControlsAutoHide();
                              unawaited(
                                showSpeedPickerSheet(
                                  context: context,
                                  isLandscape: widget.isLandscape,
                                  currentRate: widget.playbackRate,
                                  onSelectRate: (rate) {
                                    if ((rate - 1.0).abs() < 0.01 &&
                                        widget.onUnlockSpeed != null) {
                                      widget.onUnlockSpeed!();
                                    } else if (widget.onLockSpeed != null) {
                                      widget.onLockSpeed!(rate);
                                    } else {
                                      unawaited(handle?.setRate(rate));
                                    }
                                  },
                                ),
                              );
                            },
                            child: Text(
                              (widget.playbackRate - 1.0).abs() < 0.01
                                  ? AppLocalizations.of(context).s.feedSpeedLabel
                                  : '${widget.playbackRate}x',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          IconButton(
                            key: const Key('feed_landscape_more_button'),
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.all(6),
                            constraints: const BoxConstraints(
                              minWidth: 36,
                              minHeight: 36,
                            ),
                            onPressed: () {
                              _scheduleControlsAutoHide();
                              widget.onOpenLongPressMenu();
                            },
                            icon: const Icon(
                              Icons.more_horiz_rounded,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ] else if (!widget.isClearScreen &&
            !_isHoldSpeeding &&
            !widget.isAutoOverlayHidden &&
            !widget.isLandscape &&
            (widget.gesturePreset == GesturePreset.classicSwipe ||
                _controlsVisible)) ...[
          // Bottom metadata row with non-obtrusive favorite button on the right
          Positioned(
            left: 16,
            right: 16,
            bottom: (widget.isStandalone || widget.isBottomBarHidden)
                ? MediaQuery.paddingOf(context).bottom + 62
                : 34,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.aiRecommendReason != null &&
                          widget.aiRecommendReason!.isNotEmpty) ...[
                        Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.56),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.tealAccent.withValues(alpha: 0.55),
                              width: 0.8,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.auto_awesome,
                                size: 12,
                                color: Colors.tealAccent,
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  AppLocalizations.of(context)
                                      .s
                                      .feedAiRecommendBadge(
                                        widget.aiRecommendReason!,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.tealAccent,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      Text(
                        widget.item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          shadows: [Shadow(blurRadius: 6, color: Colors.black)],
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          _MetaChip(widget.item.sourceType.name.toUpperCase()),
                          _MetaChip(_formatSize(widget.item.sizeBytes)),
                          _MetaChip(
                            '👁 ${widget.item.playCount} ${AppLocalizations.of(context).viewsUnit}',
                          ),
                          if ((widget.playbackRate - 1.0).abs() > 0.01)
                            _MetaChip('${widget.playbackRate}x'),
                          for (final tag in widget.item.tags.take(5))
                            _MetaChip('#$tag'),
                        ],
                      ),
                    ],
                  ),
                ),
                if (widget.favoriteIconStyle != FavoriteIconStyle.hidden) ...[
                  const SizedBox(width: 12),
                  GestureDetector(
                    key: const Key('feed_favorite_button'),
                    onTap: widget.onToggleFavorite,
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FavoriteIconWidget(
                            style: widget.favoriteIconStyle,
                            customPath: widget.customFavoriteIconPath,
                            isFavorite: widget.item.isFavorite,
                            size: 30,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.item.isFavorite
                                ? AppLocalizations.of(context).favorited
                                : AppLocalizations.of(context).favorite,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.86),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w500,
                              shadows: const [
                                Shadow(blurRadius: 6, color: Colors.black),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          // Center below-video on-demand fullscreen button (left/right hand friendly)
          if (!widget.isAudioOnly && isLandscapeVideo)
            Positioned.fill(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final viewportW = constraints.maxWidth;
                  final viewportH = constraints.maxHeight;
                  double? buttonTop;
                  if (_videoWidth > 0 &&
                      _videoHeight > 0 &&
                      viewportW > 0 &&
                      viewportH > 0) {
                    final videoAspect = _videoWidth / _videoHeight;
                    final viewportAspect = viewportW / viewportH;
                    final renderedH = videoAspect > viewportAspect
                        ? viewportW / videoAspect
                        : viewportH;
                    final containerBottomY = (viewportH + renderedH) / 2;
                    final videoBottomY = _detectedLetterbox &&
                            _detectedBottomBarFrac > 0
                        ? containerBottomY -
                            renderedH * _detectedBottomBarFrac
                        : containerBottomY;
                    final bottomSafe =
                        (widget.isStandalone || widget.isBottomBarHidden)
                            ? MediaQuery.paddingOf(context).bottom + 10.0
                            : 0.0;
                    final maxTop = (viewportH - (148.0 + bottomSafe))
                        .clamp(64.0, viewportH);
                    buttonTop = (videoBottomY + 14.0).clamp(64.0, maxTop);
                  }

                  final l10n = AppLocalizations.of(context);
                  return Stack(
                    children: [
                      Positioned(
                        left: 0,
                        right: 0,
                        top: buttonTop,
                        child: Center(
                          child: Material(
                            color: Colors.black.withValues(alpha: 0.45),
                            shape: StadiumBorder(
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.20),
                                width: 0.8,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              key: const Key('feed_landscape_button'),
                              onTap: widget.onToggleLandscape,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 7,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const _DouyinRotateFullscreenIcon(size: 16),
                                    const SizedBox(width: 6),
                                    Text(
                                      l10n.enterFullscreen,
                                      style: TextStyle(
                                        color:
                                            Colors.white.withValues(alpha: 0.94),
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w500,
                                        height: 1.1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          // Sleek interactive video playback progress scrubber
          if (!widget.isAudioOnly)
            Positioned(
              left: 14,
              right: 14,
              bottom: (widget.isStandalone || widget.isBottomBarHidden)
                  ? MediaQuery.paddingOf(context).bottom + 14
                  : 0,
              child: _FeedProgressScrubber(
                key: const Key('feed_progress_scrubber'),
                position: currentPos,
                duration: totalDur,
                bufferedPosition: currentBuf,
                alignBottom: !(widget.isStandalone || widget.isBottomBarHidden),
                formatClock: _formatClock,
                onSeek: (target) {
                  unawaited(handle?.seek(target));
                  setState(() => _position = target);
                },
              ),
            ),
        ] else if (!widget.isScreenLocked && widget.isClearScreen)
          // Minimal corner control so the user can always exit clear-screen mode
          Positioned(
            right: 16,
            bottom: 28,
            child: Opacity(
              opacity: 0.72,
              child: FilledButton.tonalIcon(
                key: const Key('feed_exit_clear_screen'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.6),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: widget.onExitClearScreen,
                icon: const Icon(Icons.visibility_outlined, size: 16),
                label: Text(
                  AppLocalizations.of(context).exitClearScreen,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ),
          ),
      ],
        );
      },
    );
  }
}

class _AudioOnlyStage extends StatelessWidget {
  const _AudioOnlyStage({
    required this.title,
    required this.isPlaying,
    required this.position,
    required this.duration,
    required this.formatClock,
    required this.onExitAudioOnly,
  });

  final String title;
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final String Function(Duration) formatClock;
  final VoidCallback onExitAudioOnly;

  @override
  Widget build(BuildContext context) {
    final totalMs = duration.inMilliseconds;
    final progress = totalMs > 0
        ? (position.inMilliseconds / totalMs).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      color: const Color(0xFF0A0A0C),
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF00D1C1).withValues(alpha: 0.14),
              border: Border.all(
                color: const Color(0xFF00D1C1).withValues(alpha: 0.55),
                width: 1.5,
              ),
            ),
            child: Icon(
              isPlaying ? Icons.headphones_rounded : Icons.pause_rounded,
              size: 52,
              color: const Color(0xFF00E5D4),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            AppLocalizations.of(context).audioOnlyHeader,
            style: const TextStyle(
              color: Color(0xFF00E5D4),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 4,
              backgroundColor: Colors.white12,
              color: const Color(0xFF00E5D4),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formatClock(position),
                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
              Text(
                formatClock(duration),
                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white24),
            ),
            onPressed: onExitAudioOnly,
            icon: const Icon(Icons.ondemand_video_rounded, size: 18),
            label: Text(AppLocalizations.of(context).switchToVideo),
          ),
        ],
      ),
    );
  }
}

class _FeedProgressScrubber extends StatefulWidget {
  const _FeedProgressScrubber({
    super.key,
    required this.position,
    required this.duration,
    this.bufferedPosition = Duration.zero,
    this.alignBottom = false,
    this.compact = false,
    required this.formatClock,
    required this.onSeek,
  });

  final Duration position;
  final Duration duration;
  final Duration bufferedPosition;
  final bool alignBottom;
  final bool compact;
  final String Function(Duration) formatClock;
  final ValueChanged<Duration> onSeek;

  @override
  State<_FeedProgressScrubber> createState() => _FeedProgressScrubberState();
}

class _FeedProgressScrubberState extends State<_FeedProgressScrubber> {
  bool _dragging = false;
  double _dragRatio = 0.0;

  double _ratioFromDx(double dx, double width) {
    if (width <= 0) return 0.0;
    return (dx / width).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final totalMs = widget.duration.inMilliseconds;
    final liveRatio = totalMs > 0
        ? (widget.position.inMilliseconds / totalMs).clamp(0.0, 1.0)
        : 0.0;
    final bufferedRatio = totalMs > 0
        ? (widget.bufferedPosition.inMilliseconds / totalMs).clamp(0.0, 1.0)
        : 0.0;
    final effectiveRatio = _dragging ? _dragRatio : liveRatio;
    final previewPos = totalMs > 0
        ? Duration(milliseconds: (effectiveRatio * totalMs).round())
        : Duration.zero;
    final accent = Theme.of(context).colorScheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_dragging)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${widget.formatClock(previewPos)} / ${widget.formatClock(widget.duration)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        SizedBox(
          key: const Key('feed_progress_scrubber_hit_area'),
          height: widget.compact ? 36 : 52,
          child: Row(
            crossAxisAlignment: widget.alignBottom
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.center,
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, trackConstraints) {
                    final trackWidth = trackConstraints.maxWidth;
                    final trackHeight = _dragging ? 16.0 : 12.0;
                    final trackRadius = BorderRadius.circular(999);
                    final trackWidget = AnimatedContainer(
                      key: const Key('feed_progress_scrubber_track'),
                      duration: const Duration(milliseconds: 120),
                      curve: Curves.easeOutCubic,
                      height: trackHeight,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.22),
                        borderRadius: trackRadius,
                      ),
                      child: ClipRRect(
                        borderRadius: trackRadius,
                        child: Stack(
                          fit: StackFit.expand,
                          alignment: Alignment.centerLeft,
                          children: [
                            if (bufferedRatio > 0)
                              FractionallySizedBox(
                                alignment: Alignment.centerLeft,
                                widthFactor: bufferedRatio,
                                child: Container(
                                  color: Colors.white.withValues(alpha: 0.32),
                                ),
                              ),
                            FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: effectiveRatio,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: _dragging
                                      ? accent
                                      : Colors.white.withValues(alpha: 0.92),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapDown: totalMs > 0
                          ? (details) {
                              final next = _ratioFromDx(
                                details.localPosition.dx,
                                trackWidth,
                              );
                              widget.onSeek(
                                Duration(milliseconds: (next * totalMs).round()),
                              );
                            }
                          : null,
                      onHorizontalDragStart: totalMs > 0
                          ? (details) {
                              setState(() {
                                _dragging = true;
                                _dragRatio = _ratioFromDx(
                                  details.localPosition.dx,
                                  trackWidth,
                                );
                              });
                            }
                          : null,
                      onHorizontalDragUpdate: totalMs > 0
                          ? (details) {
                              setState(() {
                                _dragRatio = _ratioFromDx(
                                  details.localPosition.dx,
                                  trackWidth,
                                );
                              });
                            }
                          : null,
                      onHorizontalDragEnd: totalMs > 0
                          ? (_) {
                              final target = Duration(
                                milliseconds: (_dragRatio * totalMs).round(),
                              );
                              setState(() => _dragging = false);
                              widget.onSeek(target);
                            }
                          : null,
                      onHorizontalDragCancel: () {
                        if (_dragging) {
                          setState(() => _dragging = false);
                        }
                      },
                      child: SizedBox(
                        height: 52,
                        child: widget.alignBottom
                            ? Align(
                                alignment: Alignment.bottomCenter,
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: trackWidget,
                                ),
                              )
                            : Center(child: trackWidget),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Padding(
                padding: EdgeInsets.only(bottom: widget.alignBottom ? 5 : 0),
                child: Text(
                  '${widget.formatClock(previewPos)}/${widget.formatClock(widget.duration)}',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.84),
                    fontSize: 11,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    shadows: const [
                      Shadow(blurRadius: 4, color: Colors.black),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white70, fontSize: 11),
      ),
    );
  }
}

class _BufferingSpeedOverlay extends StatelessWidget {
  const _BufferingSpeedOverlay({
    required this.speedBytesPerSec,
    required this.isSmb,
  });

  final int speedBytesPerSec;
  final bool isSmb;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Center(
        child: BufferingLogoIndicator(
          key: const Key('feed_buffering_hud'),
          speedBytesPerSec: speedBytesPerSec,
          showSpeed: isSmb,
        ),
      ),
    );
  }
}

class _FrostedVideoLoadingStage extends StatelessWidget {
  const _FrostedVideoLoadingStage();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 0.9,
          colors: [
            Color(0xFF151A26),
            Colors.black,
          ],
        ),
      ),
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: Container(
              width: 108,
              height: 88,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.10),
                  width: 0.9,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DouyinRotateFullscreenIcon extends StatelessWidget {
  const _DouyinRotateFullscreenIcon({this.size = 16});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _DouyinRotateFullscreenPainter(),
    );
  }
}

class _DouyinRotateFullscreenPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 16.0;
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.94)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Upright phone outline on the left
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(2.0 * s, 2.2 * s, 7.6 * s, 11.6 * s),
      Radius.circular(1.6 * s),
    );
    canvas.drawRRect(phoneRect, paint);

    // Rotated landscape frame hint extending to the right-bottom
    final landscapePath = Path()
      ..moveTo(9.6 * s, 7.4 * s)
      ..lineTo(12.6 * s, 7.4 * s)
      ..quadraticBezierTo(14.0 * s, 7.4 * s, 14.0 * s, 8.8 * s)
      ..lineTo(14.0 * s, 12.4 * s)
      ..quadraticBezierTo(14.0 * s, 13.8 * s, 12.6 * s, 13.8 * s)
      ..lineTo(9.6 * s, 13.8 * s);
    canvas.drawPath(landscapePath, paint);

    // Small curved rotation arrow at top-right
    final arrowPath = Path()
      ..moveTo(11.4 * s, 2.4 * s)
      ..quadraticBezierTo(13.8 * s, 2.6 * s, 13.8 * s, 5.0 * s);
    canvas.drawPath(arrowPath, paint);

    final arrowTip = Path()
      ..moveTo(12.4 * s, 4.3 * s)
      ..lineTo(13.8 * s, 5.2 * s)
      ..lineTo(14.7 * s, 3.8 * s);
    canvas.drawPath(arrowTip, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
