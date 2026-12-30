import 'dart:async';
import 'dart:typed_data';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/player/video_engine.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/features/feed/feed_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakePlayerHandle implements VideoPlayerHandle {
  final _posController = StreamController<Duration>.broadcast();
  final _durController = StreamController<Duration>.broadcast();
  final _bufPosController = StreamController<Duration>.broadcast();
  final _playController = StreamController<bool>.broadcast();
  final _bufController = StreamController<bool>.broadcast();
  final _errController = StreamController<String>.broadcast();
  final _sizeController =
      StreamController<({int width, int height})>.broadcast();
  final _completedController = StreamController<bool>.broadcast();

  bool _buffering = false;
  bool _disposed = false;
  Duration _position = Duration.zero;
  final Duration _duration = const Duration(minutes: 6);

  void emitPosition(Duration pos) {
    _position = pos;
    _posController.add(pos);
  }

  void emitBuffering(bool buffering) {
    _buffering = buffering;
    _bufController.add(buffering);
  }

  @override
  bool get isPlaying => true;

  @override
  bool get isDisposed => _disposed;

  bool get isBuffering => _buffering;

  double get currentVolume => 100.0;

  @override
  Duration get currentPosition => _position;

  @override
  Duration get currentDuration => _duration;

  @override
  Duration get currentBuffer => Duration.zero;

  @override
  int get videoWidth => 1920;

  @override
  int get videoHeight => 1080;

  @override
  Stream<Duration> get positionStream => _posController.stream;

  @override
  Stream<Duration> get durationStream => _durController.stream;

  @override
  Stream<Duration> get bufferStream => _bufPosController.stream;

  @override
  Stream<bool> get playingStream => _playController.stream;

  @override
  Stream<bool> get bufferingStream => _bufController.stream;

  Stream<String> get errorStream => _errController.stream;

  @override
  Stream<({int width, int height})> get videoSizeStream =>
      _sizeController.stream;

  @override
  Stream<bool> get completedStream => _completedController.stream;

  @override
  Widget buildVideoWidget({BoxFit fit = BoxFit.contain}) =>
      const ColoredBox(color: Colors.black);

  @override
  Future<void> open(
    Uri uri, {
    bool play = false,
    Map<String, String> httpHeaders = const {},
  }) async {}

  @override
  Future<void> play() async {}

  @override
  Future<void> pause() async {}

  @override
  Future<void> stop() async {}

  @override
  Future<void> seek(Duration position) async {
    _position = position;
  }

  @override
  Future<void> setVolume(double volume) async {}

  @override
  Future<void> setRate(double rate) async {}

  @override
  Future<Uint8List?> screenshot() async => null;

  Future<VideoDetails> fetchVideoDetails() async => const VideoDetails(
        width: 1920,
        height: 1080,
      );

  @override
  Future<void> dispose() async {
    _disposed = true;
    await _posController.close();
    await _durController.close();
    await _bufPosController.close();
    await _playController.close();
    await _bufController.close();
    await _errController.close();
    await _sizeController.close();
    await _completedController.close();
  }
}

void main() {
  MediaItem smbItem() => const MediaItem(
        id: 'smb-1',
        title: 'Test SMB Video',
        uri: 'smb://nas/video.mp4',
        relativePath: 'video.mp4',
        sourceType: MediaSourceType.smb,
        sourceId: 'src-smb',
        durationMs: 360000, // 6 min
        sizeBytes: 738 * 1024 * 1024,
      );

  Widget wrapSlide(MediaItem item, _FakePlayerHandle handle) {
    return MaterialApp(
      home: Scaffold(
        body: FeedItemSlide(
          item: item,
          handle: handle,
          isActive: true,
          isAudioOnly: false,
          isLandscape: false,
          isScreenLocked: false,
          isClearScreen: false,
          playbackRate: 1.0,
          gesturePreset: GesturePreset.classicSwipe,
          videoFitMode: VideoFitMode.contain,
          longPressSpeed: 2.0,
          favoriteIconStyle: FavoriteIconStyle.heart,
          streamSpeedBps: 0,
          showResolutionBadge: false,
          showZoomResetButton: false,
          onToggleFavorite: () {},
          onOpenLongPressMenu: () {},
          onExitClearScreen: () {},
          onExitAudioOnly: () {},
          onToggleLandscape: () {},
          onToggleScreenLock: () {},
        ),
      ),
    );
  }

  testWidgets('Stall hint shows at top in first half and not as bottom SnackBar',
      (tester) async {
    final handle = _FakePlayerHandle();
    addTearDown(handle.dispose);

    await tester.pumpWidget(wrapSlide(smbItem(), handle));
    handle.emitPosition(const Duration(seconds: 30)); // < 50%
    handle.emitBuffering(true);

    // Wait for 5s stall timer.
    await tester.pump(const Duration(seconds: 5));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byKey(const Key('feed_top_stall_hint')), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(find.textContaining('网络较慢'), findsOneWidget);

    // Auto-hides after display duration.
    await tester.pump(const Duration(milliseconds: 3600));
    await tester.pump(const Duration(milliseconds: 300));
    final opacity = tester.widget<AnimatedOpacity>(
      find.ancestor(
        of: find.byKey(const Key('feed_top_stall_hint')),
        matching: find.byType(AnimatedOpacity),
      ),
    );
    expect(opacity.opacity, 0.0);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Stall hint does NOT trigger in second half of video',
      (tester) async {
    final handle = _FakePlayerHandle();
    addTearDown(handle.dispose);

    await tester.pumpWidget(wrapSlide(smbItem(), handle));
    handle.emitPosition(const Duration(seconds: 200)); // > 50% of 360s
    handle.emitBuffering(true);

    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byKey(const Key('feed_top_stall_hint')), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
