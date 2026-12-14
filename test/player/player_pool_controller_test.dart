import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:swipe_nas_player/core/models/media_item.dart';
import 'package:swipe_nas_player/core/player/player_pool_controller.dart';
import 'package:swipe_nas_player/core/player/video_engine.dart';

class FakePlayerHandle implements VideoPlayerHandle {
  Uri? openedUri;
  bool _playing = false;
  bool _disposed = false;
  double volume = 100;
  double rate = 1.0;

  @override
  Duration currentPosition = Duration.zero;
  @override
  Duration currentDuration = const Duration(seconds: 60);
  @override
  Duration currentBuffer = Duration.zero;
  @override
  int get videoWidth => 1920;
  @override
  int get videoHeight => 1080;

  @override
  bool get isPlaying => _playing;
  @override
  bool get isDisposed => _disposed;

  @override
  Stream<Duration> get positionStream => const Stream.empty();
  @override
  Stream<Duration> get durationStream => const Stream.empty();
  @override
  Stream<Duration> get bufferStream => const Stream.empty();
  @override
  Stream<({int width, int height})> get videoSizeStream =>
      const Stream.empty();
  @override
  Stream<bool> get playingStream => const Stream.empty();
  @override
  Stream<bool> get bufferingStream => const Stream.empty();
  @override
  Stream<bool> get completedStream => const Stream.empty();

  Map<String, String> openedHeaders = const {};

  @override
  Future<void> open(
    Uri uri, {
    bool play = false,
    Map<String, String> httpHeaders = const {},
  }) async {
    openedUri = uri;
    openedHeaders = httpHeaders;
    _playing = play;
  }

  @override
  Future<void> play() async => _playing = true;
  @override
  Future<void> pause() async => _playing = false;
  @override
  Future<void> stop() async => _playing = false;
  @override
  Future<void> seek(Duration position) async => currentPosition = position;
  @override
  Future<void> setRate(double nextRate) async => rate = nextRate;
  @override
  Future<void> setVolume(double nextVol) async => volume = nextVol;
  @override
  Future<Uint8List?> screenshot() async => null;

  @override
  Widget buildVideoWidget({BoxFit fit = BoxFit.contain}) =>
      const SizedBox.expand();

  @override
  Future<void> dispose() async {
    _playing = false;
    _disposed = true;
  }
}

class FakeVideoEngine implements VideoEngine {
  final List<FakePlayerHandle> created = [];

  int get aliveCount => created.where((h) => !h.isDisposed).length;

  @override
  Future<VideoPlayerHandle> createPlayer() async {
    final handle = FakePlayerHandle();
    created.add(handle);
    return handle;
  }
}

void main() {
  test('PlayerPoolController caps active instances <= 3 and preloads next', () async {
    final engine = FakeVideoEngine();
    final pool = PlayerPoolController(
      engine: engine,
      uriResolver: (item) async => Uri.parse('file://${item.uri}'),
    );

    final items = List.generate(
      6,
      (i) => MediaItem(
        id: 'vid_$i',
        sourceId: 's1',
        sourceType: MediaSourceType.local,
        relativePath: 'v$i.mp4',
        title: 'Video $i',
        uri: '/v$i.mp4',
      ),
    );

    await pool.setPlaylist(items, initialIndex: 0);
    expect(pool.activeCount, 2); // index 0 (playing) + index 1 (preloaded)
    expect(engine.aliveCount, 2);
    expect(pool.handleAt(0)?.isPlaying, isTrue);
    expect(pool.handleAt(1)?.isPlaying, isFalse);

    for (var i = 1; i < items.length; i++) {
      await pool.activateIndex(i);
      expect(pool.activeCount, lessThanOrEqualTo(3));
      expect(engine.aliveCount, lessThanOrEqualTo(3));
      expect(engine.created.length, lessThanOrEqualTo(3));
      expect(pool.handleAt(i)?.isPlaying, isTrue);

      if (i + 1 < items.length) {
        expect(pool.handleAt(i + 1), isNotNull);
        expect(pool.handleAt(i + 1)?.isPlaying, isFalse);
      }
      if (i - 2 >= 0) {
        expect(pool.handleAt(i - 2), isNull);
      }
    }

    await pool.dispose();
    expect(engine.aliveCount, 0);
  });
}
