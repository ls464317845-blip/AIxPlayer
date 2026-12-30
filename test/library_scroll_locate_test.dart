import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/player/video_engine.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/core/theme/app_themes.dart';
import 'package:aix_player/core/thumbnails/thumbnail_service.dart';
import 'package:aix_player/features/feed/standalone_player_page.dart';
import 'package:aix_player/features/library/library_page.dart';

class _FakePlayerHandle implements VideoPlayerHandle {
  bool _playing = false;
  bool _disposed = false;
  double rate = 1.0;
  double volume = 100.0;

  @override
  Duration currentPosition = Duration.zero;
  @override
  Duration currentDuration = const Duration(seconds: 60);
  @override
  Duration currentBuffer = const Duration(seconds: 20);
  @override
  int get videoWidth => 1080;
  @override
  int get videoHeight => 1920;
  @override
  bool get isDisposed => _disposed;
  double get currentVolume => volume;
  @override
  bool get isPlaying => _playing;
  bool get isBuffering => false;
  Stream<String> get errorStream => const Stream.empty();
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

  @override
  Future<void> open(
    Uri uri, {
    bool play = false,
    Map<String, String> httpHeaders = const {},
  }) async {
    _playing = play;
  }

  @override
  Future<void> play() async => _playing = true;

  @override
  Future<void> pause() async => _playing = false;

  @override
  Future<void> stop() async => _playing = false;

  @override
  Future<void> seek(Duration position) async {
    currentPosition = position;
  }

  @override
  Future<void> setRate(double nextRate) async => rate = nextRate;

  @override
  Future<void> setVolume(double nextVol) async => volume = nextVol;

  @override
  Future<Uint8List?> screenshot() async => null;

  @override
  Widget buildVideoWidget({BoxFit fit = BoxFit.contain}) =>
      const ColoredBox(color: Colors.black);

  @override
  Future<void> dispose() async {
    _playing = false;
    _disposed = true;
  }
}

class _FakeVideoEngine implements VideoEngine {
  @override
  Future<VideoPlayerHandle> createPlayer() async => _FakePlayerHandle();
}

class _NoopThumbnailService extends Fake implements ThumbnailService {
  @override
  void acquirePlaybackPriority() {}

  @override
  void releasePlaybackPriority() {}

  @override
  String? peekCachedPathSync(String itemId) => null;

  @override
  Future<String?> getCachedPath(String itemId) async => null;

  @override
  Future<String?> requestThumbnail(
    MediaItem item,
    ThumbnailUriResolver uriResolver,
  ) async =>
      null;

  @override
  void cancelPending(String itemId) {}

  @override
  Future<int> getCacheSizeBytes() async => 0;

  @override
  Future<void> clearCache() async {}

  @override
  Future<void> dispose() async {}
}

List<MediaItem> _makeVideos(
  int count, {
  String folder = 'Folder',
  String prefix = 'Video',
}) {
  final now = DateTime(2026, 12, 1);
  return List<MediaItem>.generate(count, (i) {
    final numLabel = i.toString().padLeft(2, '0');
    return MediaItem(
      id: '${prefix}_$numLabel',
      sourceId: kDefaultDeviceMediaSourceId,
      sourceType: MediaSourceType.local,
      relativePath: folder.isEmpty
          ? 'clip_$numLabel.mp4'
          : '$folder/clip_$numLabel.mp4',
      title: '$prefix $numLabel',
      uri: folder.isEmpty
          ? '/storage/emulated/0/clip_$numLabel.mp4'
          : '/storage/emulated/0/$folder/clip_$numLabel.mp4',
      sizeBytes: (10 + i) * 1024 * 1024,
      durationMs: 45000,
      // Descending timestamps so default newestAdded sort matches index order.
      updatedAt: now.subtract(Duration(minutes: i)),
      fileModifiedAt: now.subtract(Duration(minutes: i)),
    );
  });
}

Future<void> _swipePlayerNext(WidgetTester tester, int count) async {
  final pageFinder = find.byType(PageView);
  expect(pageFinder, findsOneWidget);
  for (var i = 0; i < count; i++) {
    await tester.drag(pageFinder, const Offset(0, -520));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 360));
  }
}

void main() {
  testWidgets(
    'StandaloneVideoPlayerPage.open returns the active MediaItem on both system back and top-left back button',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(420, 820);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final items = _makeVideos(6, prefix: 'Item');
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertSource(
        const SourceConfig(
          id: kDefaultDeviceMediaSourceId,
          name: '本机媒体库 (默认)',
          type: MediaSourceType.local,
          rootPath: kDefaultDeviceMediaRoot,
        ),
      );
      await repo.upsertDiscoveredItems(items);

      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          videoEngineProvider.overrideWithValue(_FakeVideoEngine()),
          thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
          initialAppPreferencesProvider.overrideWithValue(
            const AppPreferences(
              portraitAutoClearDelay: PortraitAutoClearDelay.never,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      MediaItem? returned;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('zh', 'CN'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: Scaffold(
              body: Builder(
                builder: (ctx) => Center(
                  child: ElevatedButton(
                    onPressed: () async {
                      returned = await StandaloneVideoPlayerPage.open(
                        ctx,
                        items: items,
                        initialIndex: 0,
                      );
                    },
                    child: const Text('LaunchPlayer'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 1. System back gesture after swiping to Item 03.
      await tester.tap(find.text('LaunchPlayer'));
      await tester.pumpAndSettle();
      await _swipePlayerNext(tester, 3);
      expect(find.text('Item 03'), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(returned?.id, 'Item_03');

      // 2. Explicit back button (iOS presentation) after swiping to Item 04.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        returned = null;
        await tester.tap(find.text('LaunchPlayer'));
        await tester.pumpAndSettle();
        await _swipePlayerNext(tester, 4);
        expect(find.text('Item 04'), findsOneWidget);

        await tester.tap(find.byKey(const Key('standalone_player_back_button')));
        await tester.pumpAndSettle();
        expect(returned?.id, 'Item_04');
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    },
  );

  testWidgets(
    'LibraryPage grid mode scrolls to the video exited after swiping in StandaloneVideoPlayerPage',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(420, 820);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final items = _makeVideos(40, prefix: 'GridVid');
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertSource(
        const SourceConfig(
          id: kDefaultDeviceMediaSourceId,
          name: '本机媒体库 (默认)',
          type: MediaSourceType.local,
          rootPath: kDefaultDeviceMediaRoot,
        ),
      );
      await repo.upsertDiscoveredItems(items);

      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          videoEngineProvider.overrideWithValue(_FakeVideoEngine()),
          thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
          initialAppPreferencesProvider.overrideWithValue(
            const AppPreferences(
              localBrowseMode: LibraryBrowseMode.grid2,
              portraitAutoClearDelay: PortraitAutoClearDelay.never,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: buildAppTheme(AppThemePreset.iosDark),
            locale: const Locale('zh', 'CN'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const LibraryPage(scope: LibraryScope.local),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('GridVid 00'), findsOneWidget);
      expect(find.text('GridVid 28'), findsNothing);

      await tester.tap(find.text('GridVid 00'));
      await tester.pumpAndSettle();
      await _swipePlayerNext(tester, 28);
      expect(find.text('GridVid 28'), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      // Grid list has scrolled far down so GridVid 28 is visible and GridVid 00 is off-screen.
      expect(find.text('GridVid 28'), findsOneWidget);
      expect(find.text('GridVid 00'), findsNothing);

      // Allow highlight fade timer (1.6s) to expire cleanly.
      await tester.pump(const Duration(seconds: 2));
    },
  );

  testWidgets(
    'LibraryPage list mode scrolls to the video exited after swiping in StandaloneVideoPlayerPage',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(420, 820);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final items = _makeVideos(40, prefix: 'ListVid');
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertSource(
        const SourceConfig(
          id: kDefaultDeviceMediaSourceId,
          name: '本机媒体库 (默认)',
          type: MediaSourceType.local,
          rootPath: kDefaultDeviceMediaRoot,
        ),
      );
      await repo.upsertDiscoveredItems(items);

      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          videoEngineProvider.overrideWithValue(_FakeVideoEngine()),
          thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
          initialAppPreferencesProvider.overrideWithValue(
            const AppPreferences(
              localBrowseMode: LibraryBrowseMode.list,
              portraitAutoClearDelay: PortraitAutoClearDelay.never,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: buildAppTheme(AppThemePreset.iosDark),
            locale: const Locale('zh', 'CN'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const LibraryPage(scope: LibraryScope.local),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('ListVid 00'), findsOneWidget);
      expect(find.text('ListVid 30'), findsNothing);

      await tester.tap(find.text('ListVid 00'));
      await tester.pumpAndSettle();
      await _swipePlayerNext(tester, 30);
      expect(find.text('ListVid 30'), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(find.text('ListVid 30'), findsOneWidget);
      expect(find.text('ListVid 00'), findsNothing);

      await tester.pump(const Duration(seconds: 2));
    },
  );

  testWidgets(
    'LibraryPage folder mode navigates into subfolder and scrolls to item after Play All exit',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(420, 820);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final rootItems = _makeVideos(2, folder: '', prefix: 'RootVid');
      final subItems = _makeVideos(26, folder: 'AlbumA', prefix: 'SubVid');
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertSource(
        const SourceConfig(
          id: kDefaultDeviceMediaSourceId,
          name: '本机媒体库 (默认)',
          type: MediaSourceType.local,
          rootPath: kDefaultDeviceMediaRoot,
        ),
      );
      await repo.upsertDiscoveredItems([...rootItems, ...subItems]);

      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          videoEngineProvider.overrideWithValue(_FakeVideoEngine()),
          thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
          initialAppPreferencesProvider.overrideWithValue(
            const AppPreferences(
              localBrowseMode: LibraryBrowseMode.folder,
              portraitAutoClearDelay: PortraitAutoClearDelay.never,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: buildAppTheme(AppThemePreset.iosDark),
            locale: const Locale('zh', 'CN'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const LibraryPage(scope: LibraryScope.local),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('AlbumA'), findsOneWidget);
      expect(find.text('SubVid 20'), findsNothing);

      await tester.tap(find.byKey(const Key('folder_menu_AlbumA')));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.play_circle_outline_rounded));
      await tester.pumpAndSettle();

      await _swipePlayerNext(tester, 20);
      expect(find.text('SubVid 20'), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(find.text('SubVid 20'), findsOneWidget);
      expect(container.read(libraryFolderPathsProvider)['local'], 'AlbumA');

      await tester.pump(const Duration(seconds: 2));
    },
  );
}
