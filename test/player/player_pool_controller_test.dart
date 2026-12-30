import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/player/adaptive_stream_policy.dart';
import 'package:aix_player/core/player/player_pool_controller.dart';
import 'package:aix_player/core/player/video_engine.dart';

class FakePlayerHandle implements VideoPlayerBufferConfigurable {
  Uri? openedUri;
  bool _playing = false;
  bool _disposed = false;
  double volume = 100;
  double rate = 1.0;
  final List<({int maxBytes, int maxBackBytes, int? readaheadSeconds})>
      bufferHistory = [];

  @override
  Future<void> configureBuffer({
    required int maxBytes,
    required int maxBackBytes,
    int? readaheadSeconds,
    bool? cacheOnDisk,
  }) async {
    bufferHistory.add((
      maxBytes: maxBytes,
      maxBackBytes: maxBackBytes,
      readaheadSeconds: readaheadSeconds,
    ));
  }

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
  test('swiping during preload waits for the next video and plays it', () async {
    final started = Completer<void>();
    final ready = Completer<Uri>();
    final pool = PlayerPoolController(
      engine: FakeVideoEngine(),
      uriResolver: (item) async {
        if (item.id == 'next') {
          started.complete();
          return ready.future;
        }
        return Uri.file(item.uri);
      },
    );
    addTearDown(pool.dispose);
    final initial = pool.setPlaylist([
      for (final id in ['first', 'next'])
        MediaItem(
          id: id,
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: '$id.mp4',
          title: id,
          uri: '/$id.mp4',
        ),
    ]);
    await started.future;
    final swipe = pool.activateIndex(1);
    await Future<void>.delayed(Duration.zero);
    ready.complete(Uri.parse('file:///next.mp4'));
    await Future.wait([initial, swipe]);
    expect(pool.handleAt(1)?.isPlaying, isTrue);
    expect(pool.handleAt(0)?.isPlaying, isFalse);
  });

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

  test(
    'activateIndex seeks cached slot to zero when restartIfCached is true',
    () async {
      final engine = FakeVideoEngine();
      final pool = PlayerPoolController(
        engine: engine,
        uriResolver: (item) async => Uri.parse('file://${item.uri}'),
      );
      addTearDown(pool.dispose);

      final items = List.generate(
        3,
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
      final first = pool.handleAt(0)!;
      await first.seek(const Duration(seconds: 12));

      // Swipe down to video 1 (video 0 remains cached inside the window).
      await pool.activateIndex(1, restartIfCached: true);
      expect(first.isPlaying, isFalse);
      expect(first.currentPosition, const Duration(seconds: 12));

      // Default behavior keeps in-session position.
      await pool.activateIndex(0, restartIfCached: false);
      expect(first.currentPosition, const Duration(seconds: 12));

      // With restartIfCached: true, swiping back up resets to Duration.zero.
      await pool.activateIndex(1, restartIfCached: true);
      await pool.activateIndex(0, restartIfCached: true);
      expect(first.currentPosition, Duration.zero);
      expect(first.isPlaying, isTrue);
    },
  );

  test(
    'local next item preloads immediately while network item uses preloadDelay and notifies',
    () async {
      final engine = FakeVideoEngine();
      final notified = <int>[];
      final pool = PlayerPoolController(
        engine: engine,
        uriResolver: (item) async => Uri.parse('file://${item.uri}'),
        preloadDelay: const Duration(milliseconds: 40),
        onSlotChanged: notified.add,
      );
      addTearDown(pool.dispose);

      await pool.setPlaylist([
        MediaItem(
          id: 'l0',
          sourceId: 's1',
          sourceType: MediaSourceType.local,
          relativePath: 'l0.mp4',
          title: 'Local 0',
          uri: '/l0.mp4',
        ),
        MediaItem(
          id: 'l1',
          sourceId: 's1',
          sourceType: MediaSourceType.local,
          relativePath: 'l1.mp4',
          title: 'Local 1',
          uri: '/l1.mp4',
        ),
        MediaItem(
          id: 'n2',
          sourceId: 's2',
          sourceType: MediaSourceType.smb,
          relativePath: 'n2.mp4',
          title: 'SMB 2',
          uri: 'smb://host/share/n2.mp4',
        ),
      ]);

      // Local index 1 is preloaded synchronously without waiting for preloadDelay.
      expect(pool.handleAt(1), isNotNull);

      // Moving to index 1 schedules delayed preload for network index 2.
      await pool.activateIndex(1);
      expect(pool.handleAt(2), isNull);

      await Future<void>.delayed(const Duration(milliseconds: 90));
      expect(pool.handleAt(2), isNotNull);
      expect(notified, contains(2));
    },
  );

  test(
    'swiping backward preloads index - 1 while strictly keeping <= 3 instances',
    () async {
      final engine = FakeVideoEngine();
      final notified = <int>[];
      final pool = PlayerPoolController(
        engine: engine,
        uriResolver: (item) async => Uri.parse('file://${item.uri}'),
        onSlotChanged: notified.add,
      );
      addTearDown(pool.dispose);

      final items = List.generate(
        4,
        (i) => MediaItem(
          id: 'vid_$i',
          sourceId: 's1',
          sourceType: MediaSourceType.local,
          relativePath: 'v$i.mp4',
          title: 'Video $i',
          uri: '/v$i.mp4',
        ),
      );

      // Swipe forward: 0 -> 1 -> 2 (index 0 gets evicted at index 2).
      await pool.setPlaylist(items, initialIndex: 0);
      await pool.activateIndex(1);
      await pool.activateIndex(2);
      expect(pool.handleAt(0), isNull);
      expect(pool.activeCount, 3); // 1, 2, 3

      // Swipe backward: 2 -> 1 must immediately preload index 0 (paused & muted).
      notified.clear();
      await pool.activateIndex(1);
      expect(pool.handleAt(0), isNotNull);
      expect(pool.handleAt(0)?.isPlaying, isFalse);
      expect(pool.handleAt(1)?.isPlaying, isTrue);
      expect(pool.handleAt(2), isNotNull);
      expect(pool.handleAt(2)?.isPlaying, isFalse);
      expect(pool.handleAt(3), isNull);
      expect(pool.activeCount, 3);
      expect(engine.aliveCount, lessThanOrEqualTo(3));
      expect(engine.created.length, lessThanOrEqualTo(3));
      expect(notified, contains(0));
    },
  );

  test(
    'starting from initialIndex > 0 preloads both next and previous local items',
    () async {
      final engine = FakeVideoEngine();
      final pool = PlayerPoolController(
        engine: engine,
        uriResolver: (item) async => Uri.parse('file://${item.uri}'),
      );
      addTearDown(pool.dispose);

      final items = List.generate(
        4,
        (i) => MediaItem(
          id: 'vid_$i',
          sourceId: 's1',
          sourceType: MediaSourceType.local,
          relativePath: 'v$i.mp4',
          title: 'Video $i',
          uri: '/v$i.mp4',
        ),
      );

      await pool.setPlaylist(items, initialIndex: 2);
      expect(pool.handleAt(2)?.isPlaying, isTrue);
      expect(pool.handleAt(3), isNotNull);
      expect(pool.handleAt(3)?.isPlaying, isFalse);
      expect(pool.handleAt(1), isNotNull);
      expect(pool.handleAt(1)?.isPlaying, isFalse);
      expect(pool.activeCount, 3);
      expect(engine.aliveCount, 3);
    },
  );

  test(
    'swiping backward on network items schedules only 1 delayed preload for index - 1',
    () async {
      final engine = FakeVideoEngine();
      final notified = <int>[];
      final pool = PlayerPoolController(
        engine: engine,
        uriResolver: (item) async => Uri.parse(item.uri),
        preloadDelay: const Duration(milliseconds: 40),
        onSlotChanged: notified.add,
      );
      addTearDown(pool.dispose);

      final items = List.generate(
        4,
        (i) => MediaItem(
          id: 'net_$i',
          sourceId: 'smb1',
          sourceType: MediaSourceType.smb,
          relativePath: 'n$i.mp4',
          title: 'SMB $i',
          uri: 'smb://host/share/n$i.mp4',
        ),
      );

      await pool.setPlaylist(items, initialIndex: 2);
      // Initially moving forward/neutral: schedules only 1 delayed preload (index 3).
      await Future<void>.delayed(const Duration(milliseconds: 90));
      expect(pool.handleAt(3), isNotNull);
      expect(pool.handleAt(1), isNull);

      // Swipe backward to 1: index 2 stays cached, schedules delayed preload for 0.
      notified.clear();
      await pool.activateIndex(1);
      expect(pool.handleAt(0), isNull);
      await Future<void>.delayed(const Duration(milliseconds: 90));
      expect(pool.handleAt(0), isNotNull);
      expect(pool.handleAt(0)?.isPlaying, isFalse);
      expect(notified, contains(0));
    },
  );

  test(
    'applies lightweight preload buffer (4MB/2s) to neighbors and escalates active slots',
    () async {
      final engine = FakeVideoEngine();
      const targetActive = PlayerBufferTuning(
        maxBytes: 64 * 1024 * 1024,
        maxBackBytes: 64 * 1024 * 1024,
        readaheadSeconds: 45,
      );
      final pool = PlayerPoolController(
        engine: engine,
        uriResolver: (item) async => Uri.parse('file://${item.uri}'),
        activeBufferTuning: targetActive,
      );
      addTearDown(pool.dispose);

      final items = List.generate(
        3,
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
      final active0 = pool.handleAt(0)! as FakePlayerHandle;
      final preload1 = pool.handleAt(1)! as FakePlayerHandle;

      // Cold open starts with startup tuning (8 MB) before escalation.
      expect(active0.bufferHistory.first.maxBytes, PlayerBufferTuning.startup.maxBytes);
      // Preloaded neighbor strictly uses preload tuning (4 MB / 2s).
      expect(preload1.bufferHistory.last.maxBytes, PlayerBufferTuning.preload.maxBytes);
      expect(
        preload1.bufferHistory.last.readaheadSeconds,
        PlayerBufferTuning.preload.readaheadSeconds,
      );

      // Swiping to preloaded index 1 promotes its buffer ceiling immediately.
      await pool.activateIndex(1);
      expect(preload1.bufferHistory.last.maxBytes, targetActive.maxBytes);
      expect(
        preload1.bufferHistory.last.readaheadSeconds,
        targetActive.readaheadSeconds,
      );

      // Runtime buffer preset update reflects immediately on active slot.
      await pool.updateActiveBufferTuning(PlayerBufferTuning.startup);
      expect(preload1.bufferHistory.last.maxBytes, PlayerBufferTuning.startup.maxBytes);
    },
  );

  test(
    'respects enablePreload=false and bidirectionalPreload=false policies',
    () async {
      final engine = FakeVideoEngine();
      final pool = PlayerPoolController(
        engine: engine,
        uriResolver: (item) async => Uri.parse('file://${item.uri}'),
        enablePreload: false,
        bidirectionalPreload: false,
      );
      addTearDown(pool.dispose);

      final items = List.generate(
        4,
        (i) => MediaItem(
          id: 'vid_$i',
          sourceId: 's1',
          sourceType: MediaSourceType.local,
          relativePath: 'v$i.mp4',
          title: 'Video $i',
          uri: '/v$i.mp4',
        ),
      );

      await pool.setPlaylist(items, initialIndex: 1);
      expect(pool.handleAt(1)?.isPlaying, isTrue);
      expect(pool.handleAt(0), isNull);
      expect(pool.handleAt(2), isNull);

      // Enable unidirectional preload only: moving forward to 2 warms 3, not 1.
      pool.updatePreloadPolicy(enabled: true, bidirectional: false);
      await pool.activateIndex(2);
      expect(pool.handleAt(3), isNotNull);
      expect(pool.handleAt(0), isNull);
    },
  );

  test(
    'hintSwipeDirection preloads target before activateIndex and decisionProvider gates lookahead',
    () async {
      final engine = FakeVideoEngine();
      final warmedLookaheads = <String>[];
      var allowPreloadDecision = true;
      final pool = PlayerPoolController(
        engine: engine,
        uriResolver: (item) async => Uri.parse(item.uri),
        preloadDelay: const Duration(milliseconds: 25),
        gateNetworkPreloadOnActiveReady: true,
        decisionProvider: (item) => AdaptiveStreamDecision(
          tier: allowPreloadDecision
              ? NetworkLinkTier.fastLan
              : NetworkLinkTier.constrained,
          startupTuning: PlayerBufferTuning.startup,
          steadyTuning: PlayerBufferTuning.defaultActive,
          preloadTuning: PlayerBufferTuning.preload,
          httpWindowBytes: 8 * 1024 * 1024,
          smbMaxSockets: 2,
          allowNeighborPreload: allowPreloadDecision,
          allowMetadataLookahead: allowPreloadDecision,
          isRapidSwiping: false,
        ),
        lookaheadResolver: (item) async {
          warmedLookaheads.add(item.id);
        },
      );
      addTearDown(pool.dispose);

      final items = List.generate(
        5,
        (i) => MediaItem(
          id: 'net_$i',
          sourceId: 'smb1',
          sourceType: MediaSourceType.smb,
          relativePath: 'n$i.mp4',
          title: 'SMB $i',
          uri: 'smb://host/share/n$i.mp4',
        ),
      );

      // With constrained decision, neighbor preload & lookahead are suppressed.
      allowPreloadDecision = false;
      await pool.setPlaylist(items, initialIndex: 0);
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(pool.handleAt(1), isNull);
      expect(warmedLookaheads, isEmpty);

      // Switch to fastLan decision: drag hint immediately starts preloading 1.
      allowPreloadDecision = true;
      pool.hintSwipeDirection(1);
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(pool.handleAt(1), isNotNull);
      expect(pool.handleAt(1)?.isPlaying, isFalse);

      // Activating 1 warms 2 as neighbor and triggers lookahead for 3.
      await pool.activateIndex(1);
      await Future<void>.delayed(const Duration(milliseconds: 240));
      expect(pool.handleAt(2), isNotNull);
      expect(warmedLookaheads, contains('net_3'));
    },
  );

  test(
    'serializeEvictionBeforePlay waits for evicted stop before playing next slot',
    () async {
      final events = <String>[];
      final engine = _OrderedEvictionFakeEngine(events);
      final pool = PlayerPoolController(
        engine: engine,
        uriResolver: (item) async => Uri.parse(item.uri),
        serializeEvictionBeforePlay: true,
        enablePreload: true,
        bidirectionalPreload: true,
      );
      addTearDown(pool.dispose);

      final items = List.generate(
        5,
        (i) => MediaItem(
          id: 'ios_$i',
          sourceId: 'smb1',
          sourceType: MediaSourceType.smb,
          relativePath: 'v$i.mp4',
          title: 'Video $i',
          uri: 'smb://host/share/v$i.mp4',
        ),
      );

      await pool.setPlaylist(items, initialIndex: 0);
      await pool.activateIndex(1);
      events.clear();

      // Moving from 1 -> 2 evicts slot 0; stop(0) must finish before play(2).
      await pool.activateIndex(2);
      final stopIdx = events.indexOf('stop_done:v0.mp4');
      final playIdx = events.indexOf('play:v2.mp4');
      expect(stopIdx, greaterThanOrEqualTo(0));
      expect(playIdx, greaterThan(stopIdx));
    },
  );
}

class _OrderedEvictionFakeEngine implements VideoEngine {
  _OrderedEvictionFakeEngine(this.events);
  final List<String> events;

  @override
  Future<VideoPlayerHandle> createPlayer() async =>
      _OrderedEvictionHandle(events);
}

class _OrderedEvictionHandle extends FakePlayerHandle {
  _OrderedEvictionHandle(this.events);
  final List<String> events;

  String get _tag => openedUri?.pathSegments.lastOrNull ?? 'none';

  @override
  Future<void> play() async {
    events.add('play:$_tag');
    await super.play();
  }

  @override
  Future<void> stop() async {
    final tag = _tag;
    await Future<void>.delayed(const Duration(milliseconds: 25));
    events.add('stop_done:$tag');
    await super.stop();
  }
}
