import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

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
        // 64 MB forward & back demuxer cache so scrubbing back on NAS streams
        // stays in memory longer without re-requesting SMB ranges.
        bufferSize: 64 * 1024 * 1024,
      ),
    );
    final controller = VideoController(player);
    return _MediaKitPlayerHandle(player, controller);
  }
}

class _MediaKitPlayerHandle implements VideoPlayerHandle {
  _MediaKitPlayerHandle(this._player, this._controller);

  final Player _player;
  final VideoController _controller;
  bool _disposed = false;

  @override
  bool get isDisposed => _disposed;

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

  @override
  Future<void> open(
    Uri uri, {
    bool play = false,
    Map<String, String> httpHeaders = const {},
  }) async {
    if (_disposed) return;
    await _player.open(
      Media(
        uri.toString(),
        httpHeaders: httpHeaders.isEmpty ? null : httpHeaders,
      ),
      play: play,
    );
  }

  @override
  Future<void> play() async {
    if (_disposed) return;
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
    await _player.setVolume(volume.clamp(0.0, 100.0));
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
    try {
      await _player.stop();
      // Give libmpv's wakeup thread a brief grace window before NativeCallable closes.
      await Future<void>.delayed(const Duration(milliseconds: 50));
    } catch (_) {}
    await _player.dispose();
  }
}
