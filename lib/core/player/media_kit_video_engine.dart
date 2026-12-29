import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../diagnostics/app_debug_logger.dart';
import 'video_engine.dart';

/// Resolves the display-oriented video dimensions after applying [rotate]
/// metadata (in degrees) from `VideoParams`.
({int width, int height}) resolveOrientedVideoSize({
  required int rawWidth,
  required int rawHeight,
  int? rotate,
}) {
  if (rawWidth <= 0 || rawHeight <= 0) {
    return (width: 0, height: 0);
  }
  final normalized = ((rotate ?? 0) % 360 + 360) % 360;
  if (normalized == 90 || normalized == 270) {
    return (width: rawHeight, height: rawWidth);
  }
  return (width: rawWidth, height: rawHeight);
}

/// Production [VideoEngine] powered by `media_kit` (`libmpv`).
class MediaKitVideoEngine implements VideoEngine {
  const MediaKitVideoEngine();

  @override
  Future<VideoPlayerHandle> createPlayer() async {
    final player = Player(
      configuration: const PlayerConfiguration(
        // Start with a moderate 16 MB baseline; PlayerPoolController dynamically
        // tunes demuxer-max-bytes down to 4 MB for preloading neighbors and up to
        // the user's configured active ceiling (8-128 MB) once active.
        bufferSize: 16 * 1024 * 1024,
      ),
    );
    final controller = VideoController(player);
    return _MediaKitPlayerHandle(player, controller);
  }
}

class _MediaKitPlayerHandle
    implements
        VideoPlayerHandle,
        VideoPlayerDiagnostics,
        VideoPlayerBufferConfigurable,
        VideoPlayerAudioConfigurable,
        VideoPlayerRenderableState {
  _MediaKitPlayerHandle(this._player, this._controller) {
    _controller.notifier.addListener(_onControllerSurfaceChanged);
    _controller.id.addListener(_onControllerSurfaceChanged);
    _controller.rect.addListener(_onControllerSurfaceChanged);
    _surfaceParamsSub = _player.stream.videoParams.listen((p) {
      final oriented = _currentOrientedSize(p);
      if (oriented.width > 0 && oriented.height > 0) {
        _awaitingFreshVideoParams = false;
      }
      _onControllerSurfaceChanged();
    });
    if (!kIsWeb) {
      unawaited(_ensureBasePropertiesConfigured());
    }
  }

  final Player _player;
  final VideoController _controller;
  final StreamController<bool> _surfaceReadyController =
      StreamController<bool>.broadcast();
  StreamSubscription<VideoParams>? _surfaceParamsSub;
  bool _disposed = false;
  bool _basePropertiesConfigured = false;
  bool _awaitingFreshVideoParams = false;
  bool _lastEmittedSurfaceReady = false;
  bool _audioDisabledForPreload = false;
  bool _audioPermanentlyDisabled = false;
  double _volume = 100.0;
  int? _lastMaxBytes;
  int? _lastMaxBackBytes;
  int? _lastReadaheadSeconds;
  bool? _lastCacheOnDisk;
  int _openTraceSeq = 0;

  static bool get _isIos =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  @override
  Future<void> disableAudioOutput() async {
    if (kIsWeb || _disposed || _audioPermanentlyDisabled) return;
    _audioPermanentlyDisabled = true;
    await Future.wait([
      _setMpvProperty('ao', 'null'),
      _setMpvProperty('aid', 'no'),
    ]);
  }

  @override
  bool get isDisposed => _disposed;

  @override
  double get currentVolume => _volume;

  @override
  bool get isRenderSurfaceReady {
    if (_disposed || _awaitingFreshVideoParams) return false;
    final oriented = _currentOrientedSize();
    if (oriented.width <= 0 || oriented.height <= 0) return false;
    if (kIsWeb) return true;
    final rect = _controller.rect.value;
    return _controller.platform.isCompleted &&
        _controller.id.value != null &&
        rect != null &&
        rect.width > 1.0 &&
        rect.height > 1.0;
  }

  @override
  Stream<bool> get renderSurfaceReadyStream => _surfaceReadyController.stream;

  void _onControllerSurfaceChanged() {
    if (_disposed) return;
    final ready = isRenderSurfaceReady;
    if (ready != _lastEmittedSurfaceReady) {
      _lastEmittedSurfaceReady = ready;
      if (!_surfaceReadyController.isClosed) {
        _surfaceReadyController.add(ready);
      }
    }
  }

  Future<void> _ensureControllerReady() async {
    if (_disposed) return;
    if (!_controller.platform.isCompleted) {
      try {
        await _controller.platform.future
            .timeout(const Duration(milliseconds: 500));
      } catch (_) {}
    }
    if (!kIsWeb && !_basePropertiesConfigured) {
      await _ensureBasePropertiesConfigured();
    }
  }

  Future<void> _setMpvProperty(String name, String value) async {
    if (kIsWeb || _disposed) return;
    try {
      final platform = _player.platform;
      if (platform != null) {
        await (platform as dynamic).setProperty(name, value);
      }
    } catch (_) {}
  }

  Future<void> _ensureBasePropertiesConfigured() async {
    if (kIsWeb || _disposed || _basePropertiesConfigured) return;
    _basePropertiesConfigured = true;
    await Future.wait([
      _setMpvProperty('volume-max', '200'),
      // Render and resume as soon as 0.15s is buffered instead of mpv's 1.0s
      // default, cutting ~800ms of post-moov black screen on NAS streams.
      _setMpvProperty('cache-pause-wait', '0.15'),
      _setMpvProperty('demuxer-lavf-probesize', '1048576'),
      _setMpvProperty('demuxer-lavf-analyzeduration', '1'),
    ]);
  }

  @override
  Future<void> configureBuffer({
    required int maxBytes,
    required int maxBackBytes,
    int? readaheadSeconds,
    bool? cacheOnDisk,
  }) async {
    if (kIsWeb || _disposed) return;
    final clampedMax = maxBytes.clamp(1024 * 1024, 512 * 1024 * 1024);
    final clampedBack = maxBackBytes.clamp(512 * 1024, clampedMax);
    final futures = <Future<void>>[];
    if (_lastMaxBytes != clampedMax) {
      _lastMaxBytes = clampedMax;
      futures.add(_setMpvProperty('demuxer-max-bytes', '$clampedMax'));
    }
    if (_lastMaxBackBytes != clampedBack) {
      _lastMaxBackBytes = clampedBack;
      futures.add(_setMpvProperty('demuxer-max-back-bytes', '$clampedBack'));
    }
    if (readaheadSeconds != null && _lastReadaheadSeconds != readaheadSeconds) {
      _lastReadaheadSeconds = readaheadSeconds;
      futures.add(
        _setMpvProperty('demuxer-readahead-secs', '$readaheadSeconds'),
      );
    }
    if (cacheOnDisk != null && _lastCacheOnDisk != cacheOnDisk) {
      _lastCacheOnDisk = cacheOnDisk;
      futures.add(
        _setMpvProperty('cache-on-disk', cacheOnDisk ? 'yes' : 'no'),
      );
    }
    if (futures.isNotEmpty) {
      await Future.wait(futures);
    }
  }

  Future<String?> _getMpvProperty(String name) async {
    if (kIsWeb || _disposed) return null;
    try {
      final platform = _player.platform;
      if (platform == null) return null;
      final dynamic raw = await (platform as dynamic).getProperty(name);
      final text = raw?.toString().trim();
      if (text == null || text.isEmpty) return null;
      return text;
    } catch (_) {
      return null;
    }
  }

  @override
  Duration get currentPosition => _player.state.position;

  @override
  Duration get currentDuration => _player.state.duration;

  @override
  Duration get currentBuffer => _player.state.buffer;

  ({int width, int height}) _currentOrientedSize([VideoParams? params]) {
    final p = params ?? _player.state.videoParams;
    final rawW = p.dw ?? p.w ?? _player.state.width ?? 0;
    final rawH = p.dh ?? p.h ?? _player.state.height ?? 0;
    final oriented = resolveOrientedVideoSize(
      rawWidth: rawW,
      rawHeight: rawH,
      rotate: p.rotate,
    );
    if (oriented.width > 0 && oriented.height > 0) {
      return oriented;
    }
    final rect = _controller.rect.value;
    if (rect != null && rect.width > 0 && rect.height > 0) {
      return (width: rect.width.round(), height: rect.height.round());
    }
    return (width: 0, height: 0);
  }

  @override
  int get videoWidth => _currentOrientedSize().width;

  @override
  int get videoHeight => _currentOrientedSize().height;

  @override
  bool get isPlaying => _player.state.playing;

  @override
  bool get isBuffering => _player.state.buffering;

  @override
  Stream<String> get errorStream => _player.stream.error;

  @override
  Stream<Duration> get positionStream => _player.stream.position;

  @override
  Stream<Duration> get durationStream => _player.stream.duration;

  @override
  Stream<Duration> get bufferStream => _player.stream.buffer;

  @override
  Stream<({int width, int height})> get videoSizeStream =>
      _player.stream.videoParams.map(_currentOrientedSize);

  @override
  Stream<bool> get playingStream => _player.stream.playing;

  @override
  Stream<bool> get bufferingStream => _player.stream.buffering;

  @override
  Stream<bool> get completedStream => _player.stream.completed;

  static bool _shouldUseMpvDiskCache(Uri uri) {
    if (uri.isScheme('file') ||
        uri.isScheme('content') ||
        uri.isScheme('fd')) {
      return false;
    }
    // Loopback proxy URLs are already backed by RangeDiskCache; avoid writing
    // duplicate mpv-cache temp files to app cache storage.
    if ((uri.isScheme('http') || uri.isScheme('https')) &&
        (uri.host == '127.0.0.1' || uri.host == 'localhost')) {
      return false;
    }
    return true;
  }

  @override
  Future<void> open(
    Uri uri, {
    bool play = false,
    Map<String, String> httpHeaders = const {},
  }) async {
    if (_disposed) return;
    final seq = ++_openTraceSeq;
    _awaitingFreshVideoParams = true;
    _onControllerSurfaceChanged();
    final traceEnabled = kDebugMode || AppDebugLogger.instance.enabled;
    final sw = traceEnabled ? (Stopwatch()..start()) : null;
    await _ensureControllerReady();
    if (_disposed || seq != _openTraceSeq) return;
    final wantDiskCache = _shouldUseMpvDiskCache(uri);
    if (!kIsWeb && _lastCacheOnDisk != wantDiskCache) {
      _lastCacheOnDisk = wantDiskCache;
      await _setMpvProperty('cache-on-disk', wantDiskCache ? 'yes' : 'no');
    }
    if (_isIos && !_audioPermanentlyDisabled) {
      if (!play && !_audioDisabledForPreload) {
        // Prevent preloaded neighbor slots on iOS from opening AURemoteIO and
        // deactivating the shared AVAudioSession when paused/recycled.
        _audioDisabledForPreload = true;
        await _setMpvProperty('aid', 'no');
      } else if (play && _audioDisabledForPreload) {
        _audioDisabledForPreload = false;
        await _setMpvProperty('aid', 'auto');
      }
    }
    if (traceEnabled && sw != null) {
      final label = uri.queryParameters['path'] ?? uri.pathSegments.lastOrNull ?? uri.toString();
      StreamSubscription<VideoParams>? sizeSub;
      sizeSub = _player.stream.videoParams.listen((p) {
        if (seq != _openTraceSeq || _disposed) {
          unawaited(sizeSub?.cancel());
          return;
        }
        final w = p.dw ?? p.w ?? 0;
        final h = p.dh ?? p.h ?? 0;
        if (w > 0 && h > 0) {
          debugPrint(
            '[PerfTrace] firstVideoParams play=$play ${w}x$h in ${sw.elapsedMilliseconds}ms ($label)',
          );
          unawaited(sizeSub?.cancel());
        }
      });
    }
    await _player.open(
      Media(
        uri.toString(),
        httpHeaders: httpHeaders.isEmpty ? null : httpHeaders,
      ),
      play: play,
    );
    if (traceEnabled && sw != null) {
      final label = uri.queryParameters['path'] ?? uri.pathSegments.lastOrNull ?? uri.toString();
      debugPrint(
        '[PerfTrace] open_cmd_done play=$play in ${sw.elapsedMilliseconds}ms ($label)',
      );
    }
  }

  @override
  Future<void> play() async {
    if (_disposed) return;
    if (_isIos && _audioDisabledForPreload && !_audioPermanentlyDisabled) {
      _audioDisabledForPreload = false;
      await _setMpvProperty('aid', 'auto');
    }
    await _player.play();
  }

  @override
  Future<void> pause() async {
    if (_disposed) return;
    await _player.pause();
  }

  @override
  Future<void> stop() async {
    if (_disposed) return;
    _awaitingFreshVideoParams = true;
    _onControllerSurfaceChanged();
    await _player.stop();
  }

  @override
  Future<void> seek(Duration position) async {
    if (_disposed) return;
    await _player.seek(position);
  }

  @override
  Future<void> setRate(double rate) async {
    if (_disposed) return;
    await _player.setRate(rate.clamp(0.5, 5.0));
  }

  @override
  Future<void> setVolume(double volume) async {
    if (_disposed) return;
    final clamped = kIsWeb ? volume.clamp(0.0, 100.0) : volume.clamp(0.0, 200.0);
    _volume = clamped;
    if (!kIsWeb && clamped > 100.0) {
      await _ensureBasePropertiesConfigured();
    }
    await _player.setVolume(clamped);
  }

  @override
  Future<VideoDetails> fetchVideoDetails() async {
    if (_disposed) return const VideoDetails();
    final oriented = _currentOrientedSize();
    final state = _player.state;

    VideoTrack? activeVideo = state.track.video;
    if (activeVideo.id == 'auto' || activeVideo.id == 'no') {
      activeVideo = state.tracks.video
          .where((t) => t.id != 'auto' && t.id != 'no')
          .firstOrNull;
    }

    AudioTrack? activeAudio = state.track.audio;
    if (activeAudio.id == 'auto' || activeAudio.id == 'no') {
      activeAudio = state.tracks.audio
          .where((t) => t.id != 'auto' && t.id != 'no')
          .firstOrNull;
    }

    final fileFormat = await _getMpvProperty('file-format');
    final mpvVideoCodec = await _getMpvProperty('video-codec');
    final mpvAudioCodec = await _getMpvProperty('audio-codec');
    final mpvFpsRaw =
        await _getMpvProperty('estimated-vf-fps') ??
        await _getMpvProperty('container-fps');
    final mpvVideoBitrateRaw = await _getMpvProperty('video-bitrate');
    final mpvAudioBitrateRaw = await _getMpvProperty('audio-bitrate');

    final fps = activeVideo?.fps ?? double.tryParse(mpvFpsRaw ?? '');
    final videoBitrate =
        activeVideo?.bitrate ?? double.tryParse(mpvVideoBitrateRaw ?? '')?.round();
    final audioBitrate =
        activeAudio?.bitrate ??
        state.audioBitrate?.round() ??
        double.tryParse(mpvAudioBitrateRaw ?? '')?.round();
    final overallBitrate =
        (videoBitrate != null || audioBitrate != null)
            ? (videoBitrate ?? 0) + (audioBitrate ?? 0)
            : null;

    final audioParams = state.audioParams;
    final audioChannels =
        audioParams.hrChannels ??
        audioParams.channels ??
        activeAudio?.channels ??
        (audioParams.channelCount != null
            ? '${audioParams.channelCount}ch'
            : (activeAudio?.channelscount != null
                ? '${activeAudio!.channelscount}ch'
                : null));

    return VideoDetails(
      containerFormat: fileFormat,
      videoCodec: activeVideo?.codec ?? mpvVideoCodec,
      audioCodec: activeAudio?.codec ?? mpvAudioCodec,
      width: oriented.width > 0 ? oriented.width : (activeVideo?.w ?? 0),
      height: oriented.height > 0 ? oriented.height : (activeVideo?.h ?? 0),
      fps: fps != null && fps > 0 ? fps : null,
      videoBitrateBps: videoBitrate != null && videoBitrate > 0
          ? videoBitrate
          : null,
      audioBitrateBps: audioBitrate != null && audioBitrate > 0
          ? audioBitrate
          : null,
      overallBitrateBps: overallBitrate != null && overallBitrate > 0
          ? overallBitrate
          : null,
      audioSampleRate: audioParams.sampleRate ?? activeAudio?.samplerate,
      audioChannels: audioChannels,
      duration: state.duration,
      pixelFormat: state.videoParams.pixelformat,
    );
  }

  @override
  Future<Uint8List?> screenshot() async {
    if (_disposed) return null;
    return _player.screenshot(format: 'image/jpeg');
  }

  @override
  Widget buildVideoWidget({BoxFit fit = BoxFit.contain}) {
    return Video(
      key: ValueKey(_controller),
      controller: _controller,
      controls: NoVideoControls,
      fit: fit,
    );
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    _controller.notifier.removeListener(_onControllerSurfaceChanged);
    _controller.id.removeListener(_onControllerSurfaceChanged);
    _controller.rect.removeListener(_onControllerSurfaceChanged);
    unawaited(_surfaceParamsSub?.cancel());
    unawaited(_surfaceReadyController.close());
    try {
      await _player.setVolume(0);
    } catch (_) {}
    try {
      await _player.pause();
    } catch (_) {}
    try {
      await _player.stop();
      // Give libmpv's wakeup thread a brief grace window before NativeCallable closes.
      await Future<void>.delayed(const Duration(milliseconds: 50));
    } catch (_) {}
    await _player.dispose();
  }
}
