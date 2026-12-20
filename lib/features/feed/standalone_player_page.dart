import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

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
  });

  final List<MediaItem> items;
  final int initialIndex;
  final String? title;

  static Future<void> open(
    BuildContext context, {
    required List<MediaItem> items,
    int initialIndex = 0,
    String? title,
  }) =>
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => StandaloneVideoPlayerPage(
            items: items,
            initialIndex: initialIndex,
            title: title,
          ),
        ),
      );

  @override
  ConsumerState<StandaloneVideoPlayerPage> createState() =>
      _StandaloneVideoPlayerPageState();
}

class _StandaloneVideoPlayerPageState
    extends ConsumerState<StandaloneVideoPlayerPage> {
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
  Timer? _viewTickTimer;
  Timer? _autoClearTimer;
  bool _wasPlayingForAutoClear = false;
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

  MediaItem? get _currentItem {
    if (_items.isEmpty || _currentIndex < 0 || _currentIndex >= _items.length) {
      return null;
    }
    return _items[_currentIndex];
  }

  @override
  void initState() {
    super.initState();
    _items = List<MediaItem>.of(widget.items);
    _currentIndex = _items.isEmpty
        ? 0
        : widget.initialIndex.clamp(0, _items.length - 1);
    _pageController = PageController(initialPage: _currentIndex);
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
      if (_items.isEmpty) return;
      unawaited(
        _pool
            .setPlaylist(
              _items,
              initialIndex: _currentIndex,
              autoPlay: true,
            )
            .then((_) {
          if (!mounted) return;
          final handle = _pool.handleAt(_currentIndex);
          if ((_playbackRate - 1.0).abs() > 0.01) {
            unawaited(handle?.setRate(_playbackRate));
          }
          if ((_volume - 100.0).abs() > 0.5) {
            unawaited(handle?.setVolume(_volume));
          }
          _bindViewTracker(_currentItem, handle, reset: true);
          setState(() {});
        }),
      );
    });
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
          final req = http.Request('GET', uri)
            ..headers.addAll(item.httpHeaders);
          final streamed = await http.Client().send(req);
          return streamed.stream;
        },
      ),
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

  Future<void> _onPageChanged(int index) async {
    if (_autoOverlayHidden) {
      setState(() => _autoOverlayHidden = false);
    }
    setState(() => _currentIndex = index);
    await _pool.activateIndex(index);
    if (!mounted) return;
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
  }

  void _removeItemLocally(String itemId) {
    final idx = _items.indexWhere((e) => e.id == itemId);
    if (idx < 0) return;
    setState(() {
      _items.removeAt(idx);
      if (_items.isEmpty) {
        _currentIndex = 0;
      } else {
        _currentIndex = _currentIndex.clamp(0, _items.length - 1);
      }
    });
    if (_items.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    unawaited(
      _pool.setPlaylist(
        _items,
        initialIndex: _currentIndex,
        autoPlay: true,
      ),
    );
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
      await showAiNotConfiguredDialog(
        context,
        ref,
        popCurrentRouteFirst: true,
      );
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
      _replaceItemLocally(
        item.copyWith(
          tags: outcome.tags,
          aiSummary: outcome.summary.isNotEmpty ? outcome.summary : item.aiSummary,
        ),
      );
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

  Future<void> _handleDeleteItem(MediaItem item) async {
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
              await ref
                  .read(feedControllerProvider.notifier)
                  .deleteItemRecords([item.id]);
              ref.read(localLibraryRevisionProvider.notifier).bump();
              _showFeedback('文件已不存在，已清理残留记录：${item.title}');
              _removeItemLocally(item.id);
              return;
            }
            _showFeedback('删除失败：文件不存在或没有权限');
            return;
          }
        }
        await ref
            .read(feedControllerProvider.notifier)
            .deleteItemRecords([item.id]);
        ref.read(localLibraryRevisionProvider.notifier).bump();
        _showFeedback('已彻底删除：${item.title}');
        _removeItemLocally(item.id);
      } catch (e) {
        _showFeedback('删除失败：$e');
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
    _showFeedback('已移入待清理箱：${item.title}');
    _removeItemLocally(item.id);
  }

  Future<void> _openPlaybackOptionsSheet(
    MediaItem item,
    VideoPlayerHandle? handle,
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
    final initialVolume = handle != null ? handle.getVolume() : _volume;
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
      currentMode: _playbackMode,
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
          '请在系统设置中打开“无线投屏 / 屏幕镜像”进行投屏',
          duration: kDefaultFeedbackDuration,
        );
      },
      onDeleteTap: () => _handleDeleteItem(item),
      isDisliked: item.isDisliked,
      onToggleDislikeTap: () => _handleToggleDisliked(item),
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
        body: const Center(
          child: Text(
            '暂无可播放视频',
            style: TextStyle(color: Colors.white70),
          ),
        ),
      );
    }

    return PopScope(
      canPop: !_isLandscape && !_clearScreenMode && !_isScreenLocked,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_isScreenLocked) return;
        if (_isLandscape) {
          _setLandscape(false);
        } else if (_clearScreenMode) {
          _setClearScreen(false);
        }
      },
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
              itemCount: _items.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) {
                final item = _items[index];
                final handle = _pool.handleAt(index);
                return FeedItemSlide(
                  key: ValueKey(item.id),
                  item: item,
                  handle: handle,
                  isStandalone: true,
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
                  favoriteIconStyle: prefs.favoriteIconStyle,
                  customFavoriteIconPath: prefs.customFavoriteIconPath,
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
            if (!_clearScreenMode &&
                !_autoOverlayHidden &&
                !_isScreenLocked &&
                !_isLandscape)
              Positioned(
                top: MediaQuery.paddingOf(context).top + 8,
                left: 12,
                right: 12,
                child: Row(
                  children: [
                    Material(
                      color: Colors.black.withValues(alpha: 0.48),
                      shape: const CircleBorder(
                        side: BorderSide(color: Colors.white24, width: 0.7),
                      ),
                      child: IconButton(
                        key: const Key('standalone_player_back_button'),
                        tooltip: '返回',
                        visualDensity: VisualDensity.compact,
                        constraints: const BoxConstraints.tightFor(
                          width: 38,
                          height: 38,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    if (widget.title != null &&
                        widget.title!.trim().isNotEmpty) ...[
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
          ],
        ),
      ),
    );
  }
}
