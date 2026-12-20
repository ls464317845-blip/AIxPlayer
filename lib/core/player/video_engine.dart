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

/// Optional capability interface implemented by concrete player handles
/// (e.g. `MediaKitVideoEngine`) that expose live software volume state and
/// container/track diagnostics without breaking lightweight test mocks that
/// `implements VideoPlayerHandle`.
abstract interface class VideoPlayerDiagnostics implements VideoPlayerHandle {
  double get currentVolume;
  Future<VideoDetails> fetchVideoDetails();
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
}

/// Factory creating [VideoPlayerHandle] instances for [PlayerPoolController]
/// and [ThumbnailService].
abstract interface class VideoEngine {
  Future<VideoPlayerHandle> createPlayer();
}
