import 'dart:typed_data';

import 'package:flutter/widgets.dart';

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

/// Factory creating [VideoPlayerHandle] instances for [PlayerPoolController]
/// and [ThumbnailService].
abstract interface class VideoEngine {
  Future<VideoPlayerHandle> createPlayer();
}
