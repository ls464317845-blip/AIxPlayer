import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

import '../../core/ai/local_llm_client.dart';
import '../../core/browser/hls_downloader.dart';
import '../../core/cache/network_cache_policy.dart';
import '../../core/config/pro_features.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/models/media_item.dart';
import '../../core/player/player_pool_controller.dart';
import '../../core/player/screen_brightness_bridge.dart';
import '../../core/player/video_engine.dart';
import '../../core/providers/app_providers.dart';
import '../../core/sources/local_file_probe.dart';
import '../../core/sources/media_source.dart';
import '../../core/sources/system_cast_bridge.dart';
import '../../core/ui/quick_snackbar.dart';
import 'feed_controller.dart';
import 'playback_view_tracker.dart';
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
  final shouldJump = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      key: const Key('ai_not_configured_dialog'),
      title: const Text('尚未配置 AI'),
      content: const Text('尚未配置 AI，请先前往设置配置'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('取消'),
        ),
        FilledButton(
          key: const Key('ai_go_to_settings_button'),
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: const Text('去配置'),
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
  Timer? _viewTickTimer;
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
  bool _autoOverlayHidden = false;
  bool _isLandscape = false;
  bool _isScreenLocked = false;

  @override
  void initState() {
    super.initState();
    final initialIndex = ref.read(feedControllerProvider).currentIndex;
    _pageController = PageController(initialPage: initialIndex);
    _pool = PlayerPoolController(
      engine: ref.read(videoEngineProvider),
      uriResolver: _resolvePlayableUri,
      streamResolver: _resolvePlayableStream,
      preloadDelay: const Duration(milliseconds: 900),
    );
    _speedSub = ref
        .read(mediaSourceRegistryProvider)
        .streamSpeedBytesPerSecond
        .listen((bps) {
      if (mounted && bps != _streamSpeedBps) {
        setState(() => _streamSpeedBps = bps);
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(immersiveFeedProvider.notifier).setImmersive(false);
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
    unawaited(
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.touch_app_outlined),
              SizedBox(width: 8),
              Expanded(child: Text('刷片小提示')),
            ],
          ),
          content: const Text(
            '· 长按屏幕可随时设置「刷片内容来源」（支持精确到本地或 NAS 文件夹）、倍速、视频详情、亮度与 200% 音量增益。\n'
            '· 按住加速并下滑至底部锁区可锁定/解锁倍速。',
            style: TextStyle(fontSize: 13.5, height: 1.5),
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
              child: const Text('不再提示'),
            ),
            FilledButton(
              key: const Key('feed_intro_confirm'),
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('确认'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _viewTickTimer?.cancel();
    _autoClearTimer?.cancel();
    unawaited(_completedSub?.cancel());
    unawaited(_trackingBufferingSub?.cancel());
    unawaited(_speedSub?.cancel());
    if (_isLandscape || _clearScreenMode) {
      unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
      unawaited(SystemChrome.setPreferredOrientations(const []));
    }
    _pageController.dispose();
    unawaited(_pool.dispose());
    super.dispose();
  }

  void _syncImmersiveProvider() {
    ref
        .read(immersiveFeedProvider.notifier)
        .setImmersive(_clearScreenMode || _isLandscape || _isHoldSpeeding);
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
    final delay = prefs.portraitAutoClearDelay.duration;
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
    _syncImmersiveProvider();
    if (enabled) {
      _cancelAutoClearTimer();
    } else {
      _scheduleAutoClearTimer();
    }
  }

  void _setLandscape(bool landscape) {
    setState(() {
      _isLandscape = landscape;
      if (!landscape) _isScreenLocked = false;
    });
    _syncImmersiveProvider();
    if (landscape) {
      unawaited(
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky),
      );
      unawaited(
        SystemChrome.setPreferredOrientations(const [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]),
      );
    } else {
      unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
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
      return Uri.tryParse(item.uri) ?? Uri.file(item.uri);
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
        uri: Uri.tryParse(item.uri) ?? Uri.file(item.uri),
        headers: item.httpHeaders,
      );
    }
    final source =
        await ref.read(mediaSourceRegistryProvider).getOrCreate(config);
    return source.resolvePlayableStream(item);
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
    if (currentlyCached) {
      await ref.read(networkVideoCacheProvider).removeCachedItem(item.id);
      if (!mounted) return;
      _showFeedback('已删除本地缓存');
      return;
    }
    _showFeedback('已开始后台缓存到本地');
    unawaited(_triggerBackgroundNetworkCache(item, forceManual: true));
  }

  Future<void> _handleDownloadNetworkItem(
    MediaItem item, {
    required bool alreadyDownloaded,
    required bool currentlyCached,
  }) async {
    if (alreadyDownloaded) {
      _showFeedback('该视频已永久下载到 Movies/AIxPlayer');
      return;
    }
    final cache = ref.read(networkVideoCacheProvider);
    if (currentlyCached) {
      _showFeedback('正在将本地缓存转存为永久下载…');
      final res = await cache.promoteCacheToDownload(
        item.id,
        title: item.title,
      );
      if (!mounted) return;
      _showFeedback(
        res != null ? '已转存到 Movies/AIxPlayer' : '转存失败，请重试',
      );
      return;
    }

    _showFeedback('已开始永久下载到 Movies/AIxPlayer');
    unawaited(
      cache.enqueueNetworkItemDownload(
        item: item,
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
    final shouldAutoPlay =
        isFeedTab &&
        (hasReturnTab || ref.read(appPreferencesProvider).autoPlayOnEnterFeed);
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

  void _bindViewTracker(
    MediaItem? item,
    VideoPlayerHandle? handle, {
    required bool reset,
  }) {
    const tickInterval = Duration(milliseconds: 250);
    if (reset || item?.id != _trackedItemId) {
      _viewTracker = PlaybackViewTracker();
      _trackedItemId = item?.id;
      _cacheActivePlayMs = 0;
      _cacheTriggeredForItem = false;
      _isTrackingBuffering = false;
      _lastCacheTickPosition = Duration.zero;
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

      if (activeHandle.isPlaying) {
        if (!_wasPlayingForAutoClear) {
          _wasPlayingForAutoClear = true;
          _scheduleAutoClearTimer();
        }
      } else if (_wasPlayingForAutoClear) {
        _wasPlayingForAutoClear = false;
        _cancelAutoClearTimer();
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
    if (_autoOverlayHidden) {
      setState(() => _autoOverlayHidden = false);
    }
    final feedNotifier = ref.read(feedControllerProvider.notifier);
    feedNotifier.setCurrentIndex(index);
    await _pool.activateIndex(index);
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
    final activeFit =
        _isLandscape ? prefs.landscapeVideoFit : prefs.portraitVideoFit;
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
        final notifier = ref.read(appPreferencesProvider.notifier);
        if (_isLandscape) {
          notifier.setLandscapeVideoFit(fit);
        } else {
          notifier.setPortraitVideoFit(fit);
        }
      },
      currentMode: currentMode,
      onSelectMode: (mode) {
        if (mode == FeedPlaybackMode.smartRecommend &&
            !ref.read(proEntitlementProvider).canUseAiSuite) {
          unawaited(
            showProFeatureDialog(
              context,
              featureName: 'AI 智能推荐流',
              description:
                  'AI 智能推荐流将在 Pro 版本中开放。当前顺序、列表循环、单片循环与无重复随机播放均免费可用。',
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
          '请在系统设置中打开“无线投屏 / 屏幕镜像”进行投屏',
          duration: kDefaultFeedbackDuration,
        );
      },
      onDeleteTap: () => _handleDeleteItem(item),
      isDisliked: item.isDisliked,
      onToggleDislikeTap: () => _handleToggleDisliked(item),
      currentTags: item.tags,
      currentFeedSourceLabel:
          formatFeedSourceSummary(ref.read(appPreferencesProvider)),
      onSelectFeedSourceTap: () => showFeedSourcePickerSheet(
        context: context,
        ref: ref,
      ),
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
    if (!ref.read(proEntitlementProvider).canUseAiSuite) {
      await showProFeatureDialog(
        context,
        featureName: 'AI 识片与自动打标',
        description:
            '多模态 AI 关键帧识片与自动打标将在 Pro 版本中开放。手动标签与本地 .nfo 解析均保持免费使用。',
      );
      return;
    }
    final prefs = ref.read(appPreferencesProvider);
    if (!isAiLlmConfigured(prefs.llmConfig)) {
      await showAiNotConfiguredDialog(context, ref);
      return;
    }
    _showFeedback('正在识别并生成标签…');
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
        '${outcome.sourceLabel}完成：已生成 ${outcome.tags.length} 个标签',
        duration: kDefaultFeedbackDuration,
      );
    } catch (e) {
      if (!mounted) return;
      _showFeedback(
        '识片/刮削失败：$e',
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
          title: const Text('确认彻底物理删除？'),
          content: Text('将永久删除“${item.title}”，SMB 远程删除不会进入回收站，操作不可恢复。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('取消'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('彻底删除'),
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
              await feed.deleteItemRecords([item.id]);
              ref.read(localLibraryRevisionProvider.notifier).bump();
              _showFeedback('文件已不存在，已清理残留记录：${item.title}');
              return;
            }
            _showFeedback('删除失败：文件不存在或没有权限');
            return;
          }
        }
        await feed.deleteItemRecords([item.id]);
        ref.read(localLibraryRevisionProvider.notifier).bump();
        _showFeedback('已彻底删除：${item.title}');
      } catch (e) {
        _showFeedback('删除失败：$e');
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
      _showFeedback('已取消清理，视频未被移动');
      return;
    } catch (e) {
      _showFeedback('清理失败：$e');
      return;
    }
    await repo.setTrashed(
      itemId: item.id,
      isTrashed: true,
      trashedUri: trashedUri,
    );
    feed.removeFromFeed(item.id);

    _showFeedback(
      '已移入待清理箱：${item.title}',
      action: SnackBarAction(
        label: '撤销',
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
            await feed.reloadFromRepository(focusItemId: item.id);
          } on MediaTrashCancelledException {
            // User dismissed the system dialog; keep it in the trash bin.
          } catch (e) {
            _showFeedback('撤销失败：$e');
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(navigationTabProvider, (prev, next) {
      if (prev == 0 && next != 0 && !ref.read(audioOnlyModeProvider)) {
        unawaited(_pool.pauseActive());
      } else if (prev != 0 && next == 0) {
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

    return PopScope(
      canPop: !isFeedTabActive ||
          (!_isLandscape &&
              !_clearScreenMode &&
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
              } else if (returnTab != null) {
                ref.read(navigationTabProvider.notifier).returnFromFeed();
              }
            }
          : null,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              scrollDirection: Axis.vertical,
              physics: (_isScreenLocked || _isLandscape)
                  ? const NeverScrollableScrollPhysics()
                  : null,
              itemCount: feedState.items.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) {
                final item = feedState.items[index];
                final handle = _pool.handleAt(index);
                return FeedItemSlide(
                  key: ValueKey(item.id),
                  item: item,
                  handle: handle,
                  playbackRate: _playbackRate,
                  isSpeedLocked: _isSpeedLocked,
                  isAudioOnly: isAudioOnly,
                  isClearScreen: _clearScreenMode,
                  isAutoOverlayHidden: _autoOverlayHidden,
                  isLandscape: _isLandscape,
                  isScreenLocked: _isScreenLocked,
                  gesturePreset: gesturePreset,
                  videoFitMode: videoFitMode,
                  longPressSpeed: prefs.longPressSpeed,
                  speedBarStyle: prefs.edgeSpeedBarStyle,
                  favoriteIconStyle: prefs.favoriteIconStyle,
                  customFavoriteIconPath: prefs.customFavoriteIconPath,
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
                  onHoldSpeedActiveChanged: (active) {
                    if (_isHoldSpeeding == active) return;
                    setState(() => _isHoldSpeeding = active);
                    _syncImmersiveProvider();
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
                );
              },
            ),
          ],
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
    required this.favoriteIconStyle,
    this.customFavoriteIconPath,
    required this.streamSpeedBps,
    required this.onToggleFavorite,
    required this.onOpenLongPressMenu,
    this.onLockSpeed,
    this.onUnlockSpeed,
    this.onHoldSpeedActiveChanged,
    required this.onExitClearScreen,
    required this.onExitAudioOnly,
    required this.onToggleLandscape,
    required this.onToggleScreenLock,
    this.aiRecommendReason,
    this.onWakeAutoOverlay,
    this.onResetAutoClear,
    this.isStandalone = false,
  });

  final MediaItem item;
  final VideoPlayerHandle? handle;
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
  final FavoriteIconStyle favoriteIconStyle;
  final String? customFavoriteIconPath;
  final int streamSpeedBps;
  final String? aiRecommendReason;
  final VoidCallback onToggleFavorite;
  final VoidCallback onOpenLongPressMenu;
  final ValueChanged<double>? onLockSpeed;
  final VoidCallback? onUnlockSpeed;
  final ValueChanged<bool>? onHoldSpeedActiveChanged;
  final VoidCallback onExitClearScreen;
  final VoidCallback onExitAudioOnly;
  final VoidCallback onToggleLandscape;
  final VoidCallback onToggleScreenLock;
  final VoidCallback? onWakeAutoOverlay;
  final VoidCallback? onResetAutoClear;
  final bool isStandalone;

  @override
  State<FeedItemSlide> createState() => _FeedItemSlideState();
}

class _FeedItemSlideState extends State<FeedItemSlide> {
  bool _playing = true;
  bool _buffering = false;
  bool _controlsVisible = false;
  bool _lockHintVisible = false;
  bool _isHoldSpeeding = false;
  Timer? _controlsHideTimer;
  Timer? _lockHintTimer;
  Timer? _stallHintTimer;
  int _bufferingStallCount = 0;
  bool _stallHintShown = false;
  bool _sawPlaybackOnce = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  Duration _buffer = Duration.zero;
  int _videoWidth = 0;
  int _videoHeight = 0;

  StreamSubscription<Duration>? _posSub;
  StreamSubscription<Duration>? _durSub;
  StreamSubscription<Duration>? _bufPosSub;
  StreamSubscription<bool>? _playSub;
  StreamSubscription<bool>? _bufSub;
  StreamSubscription<({int width, int height})>? _sizeSub;

  @override
  void initState() {
    super.initState();
    _attachHandleStreams();
  }

  @override
  void didUpdateWidget(covariant FeedItemSlide oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.handle != widget.handle) {
      _detachHandleStreams();
      _attachHandleStreams();
    }
    if (oldWidget.isLandscape != widget.isLandscape) {
      _controlsHideTimer?.cancel();
      _lockHintTimer?.cancel();
      _controlsVisible = false;
      _lockHintVisible = false;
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
    _detachHandleStreams();
    super.dispose();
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

  bool get _isNearPlaybackEnd {
    final totalMs = widget.item.durationMs > 0
        ? widget.item.durationMs
        : _duration.inMilliseconds;
    if (totalMs <= 0) return false;
    return _position.inMilliseconds >= (totalMs * 0.90).round();
  }

  void _handleBufferingTelemetry(bool buffering) {
    if (widget.item.sourceType == MediaSourceType.local || _stallHintShown) {
      return;
    }
    if (!buffering || _isNearPlaybackEnd) {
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
      if (mounted && _buffering && !_stallHintShown && !_isNearPlaybackEnd) {
        _showEstimatedSpeedHint();
      }
    });
  }

  void _showEstimatedSpeedHint() {
    if (_stallHintShown || !mounted || _isNearPlaybackEnd) return;
    _stallHintShown = true;
    _stallHintTimer?.cancel();
    final durationMs = widget.item.durationMs > 0
        ? widget.item.durationMs
        : _duration.inMilliseconds;
    final recommended = _estimateSmoothSpeedLabel(
      widget.item.sizeBytes,
      durationMs,
    );
    final msg = recommended != null
        ? '网络加载较慢，该片流畅播放预估需要 $recommended 网速，可长按手动缓存'
        : '网络加载较慢，建议切换稳定网络或长按手动缓存';
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: msg,
      duration: const Duration(seconds: 4),
      maxLines: 2,
    );
  }

  static String? _estimateSmoothSpeedLabel(int sizeBytes, int durationMs) {
    if (sizeBytes <= 0 || durationMs <= 0) return null;
    final bytesPerSec = (sizeBytes / (durationMs / 1000.0)) * 1.3;
    final mbps = (bytesPerSec * 8) / (1000 * 1000);
    if (bytesPerSec >= 1024 * 1024) {
      return '${(bytesPerSec / (1024 * 1024)).toStringAsFixed(1)} MB/s（约 ${mbps.toStringAsFixed(1)} Mbps）';
    }
    return '${(bytesPerSec / 1024).toStringAsFixed(0)} KB/s（约 ${mbps.toStringAsFixed(1)} Mbps）';
  }

  void _scheduleControlsAutoHide() {
    _controlsHideTimer?.cancel();
    _controlsHideTimer = Timer(const Duration(seconds: 4), () {
      if (mounted && _controlsVisible) {
        setState(() => _controlsVisible = false);
      }
    });
  }

  void _toggleControlsVisibility() {
    final next = !_controlsVisible;
    setState(() => _controlsVisible = next);
    if (next) {
      _scheduleControlsAutoHide();
    } else {
      _controlsHideTimer?.cancel();
    }
  }

  void _attachHandleStreams() {
    final handle = widget.handle;
    if (handle == null) {
      _videoWidth = 0;
      _videoHeight = 0;
      _buffer = Duration.zero;
      _buffering = true;
      return;
    }
    _playing = handle.isPlaying;
    _buffering = false;
    _position = handle.currentPosition;
    _duration = handle.currentDuration;
    _buffer = handle.currentBuffer;
    _videoWidth = handle.videoWidth;
    _videoHeight = handle.videoHeight;

    _posSub = handle.positionStream.listen((pos) {
      if (mounted) setState(() => _position = pos);
    });
    _durSub = handle.durationStream.listen((dur) {
      if (mounted) setState(() => _duration = dur);
    });
    _bufPosSub = handle.bufferStream.listen((buf) {
      if (mounted && _buffer != buf) setState(() => _buffer = buf);
    });
    _playSub = handle.playingStream.listen((playing) {
      if (playing) _sawPlaybackOnce = true;
      if (mounted) setState(() => _playing = playing);
    });
    _bufSub = handle.bufferingStream.listen((buffering) {
      if (mounted && _buffering != buffering) {
        setState(() => _buffering = buffering);
      }
      _handleBufferingTelemetry(buffering);
    });
    _sizeSub = handle.videoSizeStream.listen((size) {
      if (!mounted) return;
      if (size.width != _videoWidth || size.height != _videoHeight) {
        setState(() {
          _videoWidth = size.width;
          _videoHeight = size.height;
        });
      }
    });
  }

  void _detachHandleStreams() {
    _stallHintTimer?.cancel();
    _stallHintTimer = null;
    _bufferingStallCount = 0;
    _stallHintShown = false;
    _sawPlaybackOnce = false;
    unawaited(_posSub?.cancel());
    unawaited(_durSub?.cancel());
    unawaited(_bufPosSub?.cancel());
    unawaited(_playSub?.cancel());
    unawaited(_bufSub?.cancel());
    unawaited(_sizeSub?.cancel());
    _posSub = null;
    _durSub = null;
    _bufPosSub = null;
    _playSub = null;
    _bufSub = null;
    _sizeSub = null;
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
        _videoWidth > 0 && _videoHeight > 0 && _videoWidth > _videoHeight;

    final mediaContent = widget.isAudioOnly
        ? _AudioOnlyStage(
            title: widget.item.title,
            isPlaying: isPlaying,
            position: currentPos,
            duration: totalDur,
            formatClock: _formatClock,
            onExitAudioOnly: widget.onExitAudioOnly,
          )
        : (handle != null
            ? handle.buildVideoWidget(fit: widget.videoFitMode.boxFit)
            : Container(
                color: Colors.black,
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.movie_outlined,
                      size: 56,
                      color: Colors.white54,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.item.title,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ));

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
            child: mediaContent,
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
            onTogglePlayPause: () {
              if (widget.isClearScreen) {
                widget.onExitClearScreen();
                return;
              }
              if (widget.isAutoOverlayHidden) {
                widget.onWakeAutoOverlay?.call();
                if (handle != null && handle.isPlaying) {
                  unawaited(handle.pause());
                  setState(() => _playing = false);
                } else if (isPlaying) {
                  setState(() => _playing = false);
                }
                return;
              }
              if (handle != null) {
                if (handle.isPlaying) {
                  unawaited(handle.pause());
                } else {
                  unawaited(handle.play());
                }
              }
              setState(() => _playing = !isPlaying);
              widget.onResetAutoClear?.call();
            },
            onDoubleTapFavorite: widget.onToggleFavorite,
            onSeek: (target) {
              unawaited(handle?.seek(target));
              setState(() => _position = target);
              widget.onResetAutoClear?.call();
            },
            onLongPressMenu: widget.onOpenLongPressMenu,
            child: mediaContent,
          ),
        if (!widget.isAudioOnly && (handle == null || _buffering))
          _BufferingSpeedOverlay(
            speedBytesPerSec: widget.streamSpeedBps,
            isSmb: widget.item.sourceType == MediaSourceType.smb,
          ),
        if (widget.isLandscape &&
            ((widget.isScreenLocked && _lockHintVisible) ||
                (!widget.isScreenLocked &&
                    !widget.isClearScreen &&
                    (widget.gesturePreset == GesturePreset.classicSwipe ||
                        _controlsVisible))))
          Positioned(
            right: 20,
            top: 0,
            bottom: 0,
            child: Center(
              child: Material(
                color: Colors.black.withValues(alpha: 0.56),
                shape: const CircleBorder(
                  side: BorderSide(color: Colors.white24, width: 0.8),
                ),
                child: IconButton(
                  key: const Key('feed_screen_lock_button'),
                  tooltip: widget.isScreenLocked ? '解锁屏幕' : '锁定屏幕',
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
        if (!widget.isScreenLocked &&
            widget.isLandscape &&
            !widget.isClearScreen &&
            ((widget.gesturePreset == GesturePreset.douyinSelected &&
                    _controlsVisible) ||
                (widget.gesturePreset == GesturePreset.classicSwipe &&
                    !isPlaying))) ...[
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
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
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
                      formatClock: _formatClock,
                      onSeek: (target) {
                        _scheduleControlsAutoHide();
                        unawaited(handle?.seek(target));
                        setState(() => _position = target);
                      },
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        IconButton(
                          key: const Key('feed_favorite_button'),
                          onPressed: () {
                            _scheduleControlsAutoHide();
                            widget.onToggleFavorite();
                          },
                          icon: FavoriteIconWidget(
                            style: widget.favoriteIconStyle,
                            customPath: widget.customFavoriteIconPath,
                            isFavorite: widget.item.isFavorite,
                            size: 24,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            _scheduleControlsAutoHide();
                            widget.onOpenLongPressMenu();
                          },
                          child: Text(
                            (widget.playbackRate - 1.0).abs() < 0.01
                                ? '倍速'
                                : '${widget.playbackRate}x',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            _scheduleControlsAutoHide();
                            widget.onOpenLongPressMenu();
                          },
                          icon: const Icon(
                            Icons.more_horiz_rounded,
                            color: Colors.white,
                          ),
                        ),
                        const Spacer(),
                        Material(
                          color: Colors.black.withValues(alpha: 0.56),
                          shape: const CircleBorder(
                            side: BorderSide(color: Colors.white24, width: 0.8),
                          ),
                          child: IconButton(
                            key: const Key('feed_landscape_button'),
                            tooltip: AppLocalizations.of(context).exitFullscreen,
                            visualDensity: VisualDensity.compact,
                            constraints: const BoxConstraints.tightFor(
                              width: 40,
                              height: 40,
                            ),
                            padding: EdgeInsets.zero,
                            onPressed: widget.onToggleLandscape,
                            icon: const Icon(
                              Icons.fullscreen_exit_rounded,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ),
                      ],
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
            bottom: widget.isStandalone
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
                                  'AI 推荐 · ${widget.aiRecommendReason!}',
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
                    final videoBottomY = (viewportH + renderedH) / 2;
                    final bottomSafe = widget.isStandalone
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
                          child: OutlinedButton.icon(
                            key: const Key('feed_landscape_button'),
                            style: OutlinedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF1A1A1E).withValues(alpha: 0.78),
                              foregroundColor: Colors.white,
                              side: const BorderSide(
                                color: Colors.white24,
                                width: 0.8,
                              ),
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              visualDensity: VisualDensity.compact,
                            ),
                            onPressed: widget.onToggleLandscape,
                            icon: const Icon(
                              Icons.screen_rotation_rounded,
                              size: 16,
                            ),
                            label: Text(
                              l10n.enterFullscreen,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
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
              bottom: widget.isStandalone
                  ? MediaQuery.paddingOf(context).bottom + 14
                  : 0,
              child: _FeedProgressScrubber(
                key: const Key('feed_progress_scrubber'),
                position: currentPos,
                duration: totalDur,
                bufferedPosition: currentBuf,
                alignBottom: !widget.isStandalone,
                formatClock: _formatClock,
                onSeek: (target) {
                  unawaited(handle?.seek(target));
                  setState(() => _position = target);
                },
              ),
            ),
        ] else if (!widget.isScreenLocked &&
            (widget.isLandscape || widget.isClearScreen))
          // Minimal corner control so the user can always exit fullscreen or clear-screen mode
          Positioned(
            right: 16,
            bottom: 28,
            child: Opacity(
              opacity: 0.72,
              child: widget.isLandscape
                  ? Material(
                      color: Colors.black.withValues(alpha: 0.56),
                      shape: const CircleBorder(
                        side: BorderSide(color: Colors.white24, width: 0.8),
                      ),
                      child: IconButton(
                        key: const Key('feed_landscape_button'),
                        tooltip: AppLocalizations.of(context).exitFullscreen,
                        visualDensity: VisualDensity.compact,
                        constraints: const BoxConstraints.tightFor(
                          width: 40,
                          height: 40,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: widget.onToggleLandscape,
                        icon: const Icon(
                          Icons.fullscreen_exit_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    )
                  : FilledButton.tonalIcon(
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
          const Text(
            '听视频模式 · 后台持续播放',
            style: TextStyle(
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
            label: const Text('切回画面'),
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
    required this.formatClock,
    required this.onSeek,
  });

  final Duration position;
  final Duration duration;
  final Duration bufferedPosition;
  final bool alignBottom;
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
          height: 52,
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

  String _formatSpeed(int bps) {
    if (bps >= 1024 * 1024) {
      return '${(bps / (1024 * 1024)).toStringAsFixed(1)} MB/s';
    }
    if (bps >= 1024) {
      return '${(bps / 1024).toStringAsFixed(0)} KB/s';
    }
    return '$bps B/s';
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Center(
        child: Container(
          key: const Key('feed_buffering_hud'),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.68),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white12, width: 0.8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isSmb ? '正在缓冲 NAS 视频...' : '正在加载...',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (isSmb && speedBytesPerSec > 0) ...[
                    const SizedBox(height: 2),
                    Text(
                      _formatSpeed(speedBytesPerSec),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
