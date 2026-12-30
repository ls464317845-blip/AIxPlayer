import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/player/video_engine.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/sources/remote/webdav_media_source.dart';
import 'package:aix_player/core/thumbnails/remote_thumbnail_matcher.dart';
import 'package:aix_player/core/thumbnails/thumbnail_service_io.dart';
import 'package:aix_player/features/library/widgets/poster_placeholder_cover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

class _StaleDimsMockPlayer implements VideoPlayerHandle {
  final _posCtrl = StreamController<Duration>.broadcast();
  final _durCtrl = StreamController<Duration>.broadcast();
  final _bufCtrl = StreamController<Duration>.broadcast();
  final _sizeCtrl = StreamController<({int width, int height})>.broadcast();
  final _playingCtrl = StreamController<bool>.broadcast();
  final _bufferingCtrl = StreamController<bool>.broadcast();
  final _completedCtrl = StreamController<bool>.broadcast();

  Duration _pos = Duration.zero;
  Duration _dur = Duration.zero;
  final int _width = 1927;
  final int _height = 1040;
  bool _playing = false;
  bool _disposed = false;
  bool _freshFrameReady = false;
  int screenshotCalls = 0;

  @override
  Future<void> open(
    Uri uri, {
    bool play = false,
    Map<String, String> httpHeaders = const {},
  }) async {
    // Simulate media_kit retaining previous video's 1927x1040 dimensions while
    // the new video stream has not yet emitted duration/position.
    _freshFrameReady = false;
    _dur = Duration.zero;
    _pos = Duration.zero;
    _playing = play;
    Future<void>.delayed(const Duration(milliseconds: 60), () {
      if (_disposed) return;
      _dur = const Duration(seconds: 2);
      _pos = const Duration(milliseconds: 120);
      _freshFrameReady = true;
      _durCtrl.add(_dur);
      _posCtrl.add(_pos);
      _sizeCtrl.add((width: _width, height: _height));
    });
  }

  @override
  Future<void> play() async => _playing = true;

  @override
  Future<void> pause() async => _playing = false;

  @override
  Future<void> stop() async {
    _playing = false;
    _dur = Duration.zero;
    _pos = Duration.zero;
    _freshFrameReady = false;
    // Deliberately keep _width/_height non-zero (media_kit behavior).
  }

  @override
  Future<void> seek(Duration position) async => _pos = position;

  @override
  Future<void> setRate(double rate) async {}

  @override
  Future<void> setVolume(double volume) async {}

  @override
  Future<Uint8List?> screenshot() async {
    screenshotCalls++;
    if (!_freshFrameReady) return null;
    return Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xD9]);
  }

  @override
  Duration get currentPosition => _pos;
  @override
  Duration get currentDuration => _dur;
  @override
  Duration get currentBuffer => Duration.zero;
  @override
  int get videoWidth => _width;
  @override
  int get videoHeight => _height;
  @override
  bool get isPlaying => _playing;
  @override
  bool get isDisposed => _disposed;

  @override
  Stream<Duration> get positionStream => _posCtrl.stream;
  @override
  Stream<Duration> get durationStream => _durCtrl.stream;
  @override
  Stream<Duration> get bufferStream => _bufCtrl.stream;
  @override
  Stream<({int width, int height})> get videoSizeStream => _sizeCtrl.stream;
  @override
  Stream<bool> get playingStream => _playingCtrl.stream;
  @override
  Stream<bool> get bufferingStream => _bufferingCtrl.stream;
  @override
  Stream<bool> get completedStream => _completedCtrl.stream;

  @override
  Widget buildVideoWidget({BoxFit fit = BoxFit.contain}) =>
      const SizedBox.shrink();

  @override
  Future<void> dispose() async {
    _disposed = true;
    await _posCtrl.close();
    await _durCtrl.close();
    await _bufCtrl.close();
    await _sizeCtrl.close();
    await _playingCtrl.close();
    await _bufferingCtrl.close();
    await _completedCtrl.close();
  }
}

class _SingleMockEngine implements VideoEngine {
  _SingleMockEngine(this.player);
  final VideoPlayerHandle player;

  @override
  Future<VideoPlayerHandle> createPlayer() async => player;
}

void main() {
  test('AppPreferences defaults networkThumbnailPolicy to on-demand (cachedOnly)', () {
    const prefs = AppPreferences();
    expect(prefs.networkThumbnailPolicy, NetworkThumbnailPolicy.cachedOnly);
    expect(prefs.preferRemoteSidecarThumbnails, isTrue);
    expect(prefs.thumbnailCacheMaxSize, ThumbnailCacheMaxSize.gb1);
    expect(
      parseRemoteThumbnailFolderNames(prefs.remoteThumbnailFolderNames),
      containsAll(['预览', '.thumbnails', 'thumbs', 'thumbnails']),
    );
  });

  test('RemoteThumbnailIndex matches sibling and preview subfolder images', () {
    final index = RemoteThumbnailIndex()
      ..addImage(relativePath: 'movies/a.jpg', remoteRef: '/movies/a.jpg')
      ..addImage(
        relativePath: 'movies/预览/b.jpg',
        remoteRef: '/movies/预览/b.jpg',
      )
      ..addImage(
        relativePath: 'shows/.thumbnails/ep01-poster.webp',
        remoteRef: '/shows/.thumbnails/ep01-poster.webp',
      );
    final folders = parseRemoteThumbnailFolderNames(
      kDefaultRemoteThumbnailFolders,
    );

    expect(
      index.resolveForVideo(
        videoRelativePath: 'movies/a.mp4',
        previewFolderNames: folders,
      ),
      encodeRemoteSidecarThumbPath('/movies/a.jpg'),
    );
    expect(
      index.resolveForVideo(
        videoRelativePath: 'movies/b.mkv',
        previewFolderNames: folders,
      ),
      encodeRemoteSidecarThumbPath('/movies/预览/b.jpg'),
    );
    expect(
      index.resolveForVideo(
        videoRelativePath: 'shows/ep01.mp4',
        previewFolderNames: folders,
      ),
      encodeRemoteSidecarThumbPath('/shows/.thumbnails/ep01-poster.webp'),
    );
  });

  test(
    'ThumbnailService.requestRemoteSidecarThumbnail debounces rapid fling cancellations and caches hits',
    () async {
      final tempDir = await Directory.systemTemp.createTemp('aix_sidecar_');
      final player = _StaleDimsMockPlayer();
      final service = ThumbnailService(
        engine: _SingleMockEngine(player),
        cacheDirectoryOverride: tempDir,
      );
      try {
        var fetchCalls = 0;
        final flingItem = MediaItem(
          id: 'fling_1',
          sourceId: 'nas1',
          sourceType: MediaSourceType.smb,
          relativePath: 'a.mp4',
          title: 'Fling',
          uri: 'smb://nas/share/a.mp4',
          sizeBytes: 1024,
          thumbnailPath: encodeRemoteSidecarThumbPath('/share/预览/a.jpg'),
        );
        final cancelledFuture = service.requestRemoteSidecarThumbnail(
          flingItem,
          () async {
            fetchCalls++;
            return Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xD9]);
          },
          debounce: const Duration(milliseconds: 80),
        );
        service.cancelPending(flingItem.id);
        expect(await cancelledFuture, isNull);
        await Future<void>.delayed(const Duration(milliseconds: 110));
        expect(fetchCalls, 0);

        final savedPath = await service.requestRemoteSidecarThumbnail(
          flingItem,
          () async {
            fetchCalls++;
            return Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xD9]);
          },
          debounce: const Duration(milliseconds: 20),
        );
        expect(savedPath, isNotNull);
        expect(fetchCalls, 1);
        expect(await File(savedPath!).exists(), isTrue);
      } finally {
        await service.dispose();
        await player.dispose();
        await tempDir.delete(recursive: true);
      }
    },
  );

  test(
    'ThumbnailService waits for fresh frame even when reused player retains stale dimensions',
    () async {
      final tempDir = await Directory.systemTemp.createTemp('aix_thumb_test_');
      final player = _StaleDimsMockPlayer();
      final service = ThumbnailService(
        engine: _SingleMockEngine(player),
        cacheDirectoryOverride: tempDir,
        interJobDelay: Duration.zero,
        frameReadyTimeout: const Duration(seconds: 2),
      );
      try {
        final item = MediaItem(
          id: 'smb_movie_1',
          sourceId: 'nas1',
          sourceType: MediaSourceType.smb,
          relativePath: 'movie.mp4',
          title: '白蛇2',
          uri: 'smb://nas/share/movie.mp4',
          sizeBytes: 2 * 1024 * 1024 * 1024,
        );
        final path = await service.requestThumbnail(
          item,
          (_) async => Uri.parse('http://127.0.0.1:12345/stream/movie.mp4'),
        );
        expect(path, isNotNull);
        expect(await File(path!).exists(), isTrue);
      } finally {
        await service.dispose();
        await tempDir.delete(recursive: true);
      }
    },
  );

  test(
    'ThumbnailService.captureFromActivePlayer saves once and skips when already cached',
    () async {
      final tempDir = await Directory.systemTemp.createTemp('aix_thumb_cap_');
      final player = _StaleDimsMockPlayer().._freshFrameReady = true;
      final service = ThumbnailService(
        engine: _SingleMockEngine(player),
        cacheDirectoryOverride: tempDir,
      );
      try {
        final item = MediaItem(
          id: 'smb_movie_2',
          sourceId: 'nas1',
          sourceType: MediaSourceType.smb,
          relativePath: 'movie2.mp4',
          title: '殊死一搏',
          uri: 'smb://nas/share/movie2.mp4',
          sizeBytes: 1024 * 1024 * 1024,
        );
        final first = await service.captureFromActivePlayer(item, player);
        expect(first, isNotNull);
        expect(player.screenshotCalls, 1);

        // Second call should hit disk cache and not invoke screenshot again.
        final second = await service.captureFromActivePlayer(item, player);
        expect(second, first);
        expect(player.screenshotCalls, 1);
      } finally {
        await service.dispose();
        await player.dispose();
        await tempDir.delete(recursive: true);
      }
    },
  );
  testWidgets(
    'PosterPlaceholderCover strips URL query strings from format badge',
    (tester) async {
      final item = MediaItem(
        id: 'weibo_1',
        sourceId: 'browser',
        sourceType: MediaSourceType.remoteFeed,
        relativePath: 'video.php?foo=0&ORI=0&PS=1',
        title: '微博',
        uri: 'https://example.com/video.php?foo=0&ORI=0&PS=1',
        sizeBytes: 6 * 1024 * 1024,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 160,
              height: 100,
              child: PosterPlaceholderCover(item: item),
            ),
          ),
        ),
      );

      expect(find.textContaining('ORI'), findsNothing);
      expect(find.text('VIDEO'), findsOneWidget);
    },
  );

  test(
    'WebDavMediaSource.scanMediaWithProgress scans BFS with retry, skip, and batches',
    () async {
      String propfindXml(List<({String href, bool isDir, int size})> entries) {
        final buf = StringBuffer(
          '<?xml version="1.0" encoding="utf-8"?><D:multistatus xmlns:D="DAV:">',
        );
        for (final e in entries) {
          buf.write('<D:response><D:href>${e.href}</D:href><D:propstat><D:prop>');
          if (e.isDir) {
            buf.write('<D:resourcetype><D:collection/></D:resourcetype>');
          } else {
            buf.write('<D:resourcetype/><D:getcontentlength>${e.size}</D:getcontentlength>');
          }
          buf.write('</D:prop></D:propstat></D:response>');
        }
        buf.write('</D:multistatus>');
        return buf.toString();
      }

      var badDirHits = 0;
      final client = MockClient((req) async {
        final path = req.url.path;
        if (path == '/dav/') {
          return http.Response.bytes(
            utf8.encode(propfindXml([
              (href: '/dav/', isDir: true, size: 0),
              (href: '/dav/a/', isDir: true, size: 0),
              (href: '/dav/bad/', isDir: true, size: 0),
              (href: '/dav/root.mp4', isDir: false, size: 100),
            ])),
            207,
          );
        }
        if (path == '/dav/a/') {
          return http.Response.bytes(
            utf8.encode(propfindXml([
              (href: '/dav/a/', isDir: true, size: 0),
              (href: '/dav/a/clip1.mp4', isDir: false, size: 200),
              (href: '/dav/a/clip2.mkv', isDir: false, size: 300),
            ])),
            207,
          );
        }
        if (path == '/dav/bad/') {
          badDirHits++;
          return http.Response('Service Unavailable', 503);
        }
        return http.Response('Not Found', 404);
      });

      final source = WebDavMediaSource(
        SourceConfig(
          id: 'wd1',
          name: 'Test DAV',
          type: MediaSourceType.webdav,
          rootPath: 'http://192.168.0.10/dav',
        ),
        httpClient: client,
      );

      final progressEvents = <WebDavScanProgress>[];
      final batches = <List<MediaItem>>[];
      final items = await source.scanMediaWithProgress(
        batchSize: 2,
        onProgress: progressEvents.add,
        onBatch: (batch) async => batches.add(batch),
      );

      expect(items.length, 3);
      expect(badDirHits, 2); // Retried once on 503 then skipped
      expect(source.lastScanErrors.length, 1);
      expect(progressEvents, isNotEmpty);
      expect(batches.fold<int>(0, (sum, b) => sum + b.length), 3);
    },
  );
}
