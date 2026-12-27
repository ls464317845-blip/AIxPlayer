import 'dart:typed_data';

import 'package:flutter/widgets.dart';

/// Structured media container and track telemetry queried from the active
/// [VideoPlayerHandle]. Any unavailable field stays `null` / `0` so callers can
/// fall back to persisted `MediaItem` metadata cleanly.
class VideoDetails {
  const VideoDetails({
    this.containerFormat,
    this.videoCodec,
    this.audioCodec,
    this.width = 0,
    this.height = 0,
    this.fps,
    this.videoBitrateBps,
    this.audioBitrateBps,
    this.overallBitrateBps,
    this.audioSampleRate,
    this.audioChannels,
    this.duration = Duration.zero,
    this.pixelFormat,
  });

  final String? containerFormat;
  final String? videoCodec;
  final String? audioCodec;
  final int width;
  final int height;
  final double? fps;
  final int? videoBitrateBps;
  final int? audioBitrateBps;
  final int? overallBitrateBps;
  final int? audioSampleRate;
  final String? audioChannels;
  final Duration duration;
  final String? pixelFormat;
}

/// Tunable `libmpv` demuxer read-ahead & back-buffer limits for a player slot.
class PlayerBufferTuning {
  const PlayerBufferTuning({
    required this.maxBytes,
    required this.maxBackBytes,
    this.readaheadSeconds,
  });

  final int maxBytes;
  final int maxBackBytes;
  final int? readaheadSeconds;

  /// Lightweight profile for paused neighbor preloading (header + first ~2s).
  static const PlayerBufferTuning preload = PlayerBufferTuning(
    maxBytes: 4 * 1024 * 1024,
    maxBackBytes: 1 * 1024 * 1024,
    readaheadSeconds: 2,
  );

  /// Fast first-frame profile used briefly on cold starts before escalating
  /// to the user's target active buffer ceiling.
  static const PlayerBufferTuning startup = PlayerBufferTuning(
    maxBytes: 8 * 1024 * 1024,
    maxBackBytes: 4 * 1024 * 1024,
    readaheadSeconds: 6,
  );

  /// Balanced default active playback buffer (32 MB).
  static const PlayerBufferTuning defaultActive = PlayerBufferTuning(
    maxBytes: 32 * 1024 * 1024,
    maxBackBytes: 32 * 1024 * 1024,
    readaheadSeconds: 25,
  );

  @override
  bool operator ==(Object other) =>
      other is PlayerBufferTuning &&
      other.maxBytes == maxBytes &&
      other.maxBackBytes == maxBackBytes &&
      other.readaheadSeconds == readaheadSeconds;

  @override
  int get hashCode => Object.hash(maxBytes, maxBackBytes, readaheadSeconds);
}

/// Optional capability interface implemented by concrete player handles
/// (e.g. `MediaKitVideoEngine`) that support runtime demuxer buffer tuning.
abstract interface class VideoPlayerBufferConfigurable
    implements VideoPlayerHandle {
  Future<void> configureBuffer({
    required int maxBytes,
    required int maxBackBytes,
    int? readaheadSeconds,
    bool? cacheOnDisk,
  });
}

/// Optional capability interface implemented by native video player handles
/// that can completely disable audio output (e.g. `ao=null` + `aid=no`) for
/// headless frame extraction without touching the OS shared audio session.
abstract interface class VideoPlayerAudioConfigurable
    implements VideoPlayerHandle {
  Future<void> disableAudioOutput();
}

/// Optional capability interface implemented by concrete player handles
/// (e.g. `MediaKitVideoEngine`) that expose live software volume state and
/// container/track diagnostics without breaking lightweight test mocks that
/// `implements VideoPlayerHandle`.
abstract interface class VideoPlayerDiagnostics implements VideoPlayerHandle {
  double get currentVolume;
  bool get isBuffering;
  Stream<String> get errorStream;
  Future<VideoDetails> fetchVideoDetails();
}

/// Optional capability interface implemented by native video player handles
/// (e.g. `MediaKitVideoEngine`) exposing whether the backing GPU/platform
/// surface texture is attached and sized (`> 1px`) for visible output.
abstract interface class VideoPlayerRenderableState
    implements VideoPlayerHandle {
  bool get isRenderSurfaceReady;
  Stream<bool> get renderSurfaceReadyStream;
}

/// Platform- and engine-agnostic handle to a single video player instance.
///
/// Production code wraps `media_kit` (`libmpv`); unit & widget tests inject a
/// deterministic `FakeVideoEngine` so pool eviction and gestures can be verified
/// headlessly without native shared libraries.
abstract interface class VideoPlayerHandle {
  /// Opens [uri] and optionally starts playback immediately.
  Future<void> open(
    Uri uri, {
    bool play = false,
    Map<String, String> httpHeaders = const {},
  });

  Future<void> play();
  Future<void> pause();
  Future<void> stop();
  Future<void> seek(Duration position);
  Future<void> setRate(double rate);

  /// Sets playback volume (`0.0 ~ 200.0`, where `> 100.0` enables software gain
  /// on native `libmpv` backends).
  Future<void> setVolume(double volume);

  /// Captures the current video frame as JPEG bytes if supported.
  Future<Uint8List?> screenshot();

  Duration get currentPosition;
  Duration get currentDuration;
  Duration get currentBuffer;
  int get videoWidth;
  int get videoHeight;
  bool get isPlaying;
  bool get isDisposed;

  Stream<Duration> get positionStream;
  Stream<Duration> get durationStream;
  Stream<Duration> get bufferStream;
  Stream<({int width, int height})> get videoSizeStream;
  Stream<bool> get playingStream;
  Stream<bool> get bufferingStream;
  Stream<bool> get completedStream;

  /// Builds the renderable video widget for this player handle.
  Widget buildVideoWidget({BoxFit fit = BoxFit.contain});

  /// Releases native decoder resources.
  Future<void> dispose();
}

/// Default-backed helpers for volume readback and track diagnostics so all
/// existing `implements VideoPlayerHandle` test mocks remain compatible.
extension VideoPlayerHandleExtras on VideoPlayerHandle {
  /// Returns the current software volume percentage (`0.0 ~ 200.0`).
  double getVolume() {
    final self = this;
    if (self is VideoPlayerDiagnostics) {
      return self.currentVolume;
    }
    return 100.0;
  }

  /// Whether the underlying player is currently buffering.
  bool get isBuffering {
    final self = this;
    if (self is VideoPlayerDiagnostics) {
      return self.isBuffering;
    }
    return false;
  }

  /// Whether the platform video output surface is attached and sized ready to
  /// paint frames (`videoWidth/Height > 0` fallback for test mocks).
  bool get isRenderSurfaceReady {
    final self = this;
    if (self is VideoPlayerRenderableState) {
      return self.isRenderSurfaceReady;
    }
    return videoWidth > 0 && videoHeight > 0;
  }

  /// Broadcasts render-surface readiness changes when supported.
  Stream<bool> get renderSurfaceReadyStream {
    final self = this;
    if (self is VideoPlayerRenderableState) {
      return self.renderSurfaceReadyStream;
    }
    return const Stream<bool>.empty();
  }

  /// Stream of backend error messages (empty stream on mock handles).
  Stream<String> get errorStream {
    final self = this;
    if (self is VideoPlayerDiagnostics) {
      return self.errorStream;
    }
    return const Stream<String>.empty();
  }

  /// Queries live container/track details from the player backend.
  Future<VideoDetails> getVideoDetails() async {
    final self = this;
    if (self is VideoPlayerDiagnostics) {
      return self.fetchVideoDetails();
    }
    return VideoDetails(
      width: videoWidth,
      height: videoHeight,
      duration: currentDuration,
    );
  }

  /// Applies runtime demuxer buffer limits when supported by the backend.
  Future<void> applyBufferTuning(
    PlayerBufferTuning tuning, {
    bool? cacheOnDisk,
  }) async {
    final self = this;
    if (self is VideoPlayerBufferConfigurable) {
      await self.configureBuffer(
        maxBytes: tuning.maxBytes,
        maxBackBytes: tuning.maxBackBytes,
        readaheadSeconds: tuning.readaheadSeconds,
        cacheOnDisk: cacheOnDisk,
      );
    }
  }
}

/// Factory creating [VideoPlayerHandle] instances for [PlayerPoolController]
/// and [ThumbnailService].
abstract interface class VideoEngine {
  Future<VideoPlayerHandle> createPlayer();
}
