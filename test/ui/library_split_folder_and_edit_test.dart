import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/app.dart';
import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/player/video_engine.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/core/theme/app_themes.dart';
import 'package:aix_player/core/thumbnails/thumbnail_service.dart';
import 'package:aix_player/features/feed/feed_controller.dart';
import 'package:aix_player/features/feed/standalone_player_page.dart';
import 'package:aix_player/features/library/library_page.dart';
import 'package:aix_player/features/library/widgets/add_source_dialog.dart';
import 'package:aix_player/features/library/widgets/folder_browser_view.dart';

class _NoopThumbnailService extends Fake implements ThumbnailService {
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

class _NoopVideoPlayerHandle extends Fake implements VideoPlayerHandle {
  @override
  Duration currentPosition = Duration.zero;
  @override
  Duration currentDuration = Duration.zero;
  @override
  Duration currentBuffer = Duration.zero;
  @override
  int get videoWidth => 0;
  @override
  int get videoHeight => 0;
  @override
  bool get isPlaying => false;
  @override
  bool get isDisposed => true;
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
  }) async {}
  @override
  Future<void> play() async {}
  @override
  Future<void> pause() async {}
  @override
  Future<void> stop() async {}
  @override
  Future<void> seek(Duration position) async {}
  @override
  Future<void> setVolume(double volume) async {}
  @override
  Future<void> setRate(double rate) async {}
  @override
  Widget buildVideoWidget({BoxFit fit = BoxFit.contain}) =>
      const SizedBox.shrink();
  @override
  Future<void> dispose() async {}
}

class _NoopVideoEngine implements VideoEngine {
  @override
  Future<VideoPlayerHandle> createPlayer() async => _NoopVideoPlayerHandle();
}

void main() {
  group('buildDirectorySlice', () {
    const items = [
      MediaItem(
        id: '1',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: 'DCIM/Camera/clip1.mp4',
        title: 'clip1',
        uri: 'file:///DCIM/Camera/clip1.mp4',
        sizeBytes: 1024,
      ),
      MediaItem(
        id: '2',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: r'DCIM\Screenshots\clip2.mp4',
        title: 'clip2',
        uri: 'file:///DCIM/Screenshots/clip2.mp4',
        sizeBytes: 2048,
      ),
      MediaItem(
        id: '3',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: 'WeiXin/wx1.mp4',
        title: 'wx1',
        uri: 'file:///WeiXin/wx1.mp4',
        sizeBytes: 512,
      ),
      MediaItem(
        id: '4',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: 'root_video.mp4',
        title: 'root_video',
        uri: 'file:///root_video.mp4',
        sizeBytes: 256,
      ),
    ];

    test('slices root folders and direct root files accurately', () {
      final rootSlice = buildDirectorySlice(items, '');
      expect(rootSlice.folders.map((f) => f.name).toList(), ['DCIM', 'WeiXin']);
      expect(rootSlice.folders.first.videoCount, 2);
      expect(rootSlice.folders.first.subfolderCount, 2);
      expect(rootSlice.folders.last.videoCount, 1);
      expect(rootSlice.directFiles.map((e) => e.id).toList(), ['4']);

      final dcimSlice = buildDirectorySlice(items, 'DCIM');
      expect(
        dcimSlice.folders.map((f) => f.name).toList(),
        ['Camera', 'Screenshots'],
      );
      expect(dcimSlice.directFiles, isEmpty);

      final cameraSlice = buildDirectorySlice(items, 'DCIM/Camera');
      expect(cameraSlice.folders, isEmpty);
      expect(cameraSlice.directFiles.map((e) => e.id).toList(), ['1']);
    });
  });

  testWidgets(
    'NavigationBar exposes 4 tabs (Feed, Local, Network, Settings)',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(
              InMemoryMediaStatsRepository(),
            ),
          ],
          child: const AIxPlayerApp(),
        ),
      );
      await tester.pumpAndSettle();

      final navBar = tester.widget<NavigationBar>(find.byType(NavigationBar));
      expect(navBar.destinations.length, 4);
    },
  );

  testWidgets(
    'Local Library defaults to folder hierarchy, navigates into subfolder, and toggles to waterfall',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final repo = InMemoryMediaStatsRepository();
      await repo.upsertSource(
        SourceConfig(
          id: 'local_1',
          name: '本机媒体库',
          type: MediaSourceType.local,
          rootPath: 'mediastore://all',
          createdAt: DateTime(2026, 12, 1),
        ),
      );
      await repo.upsertDiscoveredItems(const [
        MediaItem(
          id: 'v1',
          sourceId: 'local_1',
          sourceType: MediaSourceType.local,
          relativePath: 'WeiXin/wx_video.mp4',
          title: '微信视频1',
          uri: '/WeiXin/wx_video.mp4',
          sizeBytes: 4 * 1024 * 1024,
        ),
        MediaItem(
          id: 'v2',
          sourceId: 'local_1',
          sourceType: MediaSourceType.local,
          relativePath: 'Camera/cam_video.mp4',
          title: '相机视频1',
          uri: 'file:///Camera/cam_video.mp4',
          sizeBytes: 6 * 1024 * 1024,
        ),
      ]);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
          ],
          child: MaterialApp(
            theme: buildAppTheme(AppThemePreset.iosDark),
            locale: const Locale('zh'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const LibraryPage(scope: LibraryScope.local),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('WeiXin'), findsOneWidget);
      expect(find.text('Camera'), findsOneWidget);
      expect(find.byType(IosFolderIcon), findsNWidgets(2));
      expect(find.text('微信视频1'), findsNothing);

      // Enter WeiXin folder
      await tester.tap(find.text('WeiXin'));
      await tester.pumpAndSettle();
      expect(find.text('微信视频1'), findsOneWidget);
      expect(find.text('相机视频1'), findsNothing);

      // Toggle to waterfall mode -> shows all local videos flat
      await tester.tap(find.byKey(const Key('library_browse_mode_toggle')));
      await tester.pumpAndSettle();
      expect(find.text('微信视频1'), findsOneWidget);
      expect(find.text('相机视频1'), findsOneWidget);
    },
  );

  testWidgets(
    'AddSourceDialog supports editing existing SMB source and preserves password when blank',
    (WidgetTester tester) async {
      final existing = SourceConfig(
        id: 'smb_1',
        name: '客厅 NAS',
        type: MediaSourceType.smb,
        host: '192.168.1.50',
        port: 445,
        shareName: 'videos',
        rootPath: '/shorts',
        username: 'admin',
        domain: 'WORKGROUP',
        createdAt: DateTime(2026, 12, 1),
      );

      AddSourceResult? submitted;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  submitted = await showDialog<AddSourceResult>(
                    context: context,
                    builder: (_) => AddSourceDialog(initialConfig: existing),
                  );
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      expect(find.text('编辑网络资源'), findsOneWidget);
      expect(find.text('客厅 NAS'), findsOneWidget);
      expect(find.text('192.168.1.50'), findsOneWidget);
      expect(find.text('videos'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextField, '客厅 NAS'),
        '书房 NAS',
      );
      await tester.tap(find.text('保存并扫描'));
      await tester.pumpAndSettle();

      expect(submitted, isNotNull);
      expect(submitted!.config.id, 'smb_1');
      expect(submitted!.config.name, '书房 NAS');
      expect(submitted!.config.host, '192.168.1.50');
      expect(submitted!.password, isNull);
    },
  );

  testWidgets(
    'Opening video from Library plays inside StandaloneVideoPlayerPage without switching to Feed tab or overwriting Feed queue',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final repo = InMemoryMediaStatsRepository();
      await repo.upsertSource(
        SourceConfig(
          id: 'local_1',
          name: '本机媒体库',
          type: MediaSourceType.local,
          rootPath: 'mediastore://all',
          createdAt: DateTime(2026, 12, 1),
        ),
      );
      await repo.upsertDiscoveredItems(const [
        MediaItem(
          id: 'v1',
          sourceId: 'local_1',
          sourceType: MediaSourceType.local,
          relativePath: 'WeiXin/wx_video.mp4',
          title: '微信视频1',
          uri: '/WeiXin/wx_video.mp4',
          sizeBytes: 4 * 1024 * 1024,
        ),
      ]);

      final container = ProviderContainer(
        overrides: [
          initialAppPreferencesProvider.overrideWithValue(
            const AppPreferences(welcomeTrustDismissed: true),
          ),
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
          videoEngineProvider.overrideWithValue(_NoopVideoEngine()),
        ],
      );
      addTearDown(container.dispose);

      // Seed Feed queue with a distinct sentinel item to confirm Library playback doesn't overwrite it.
      container.read(feedControllerProvider.notifier).setQueue(const [
        MediaItem(
          id: 'feed_sentinel',
          sourceId: 'smb_1',
          sourceType: MediaSourceType.smb,
          relativePath: 'nas/sentinel.mp4',
          title: '刷片哨兵视频',
          uri: 'smb://nas/sentinel.mp4',
        ),
      ]);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const AIxPlayerApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Starts on Local Library (tab 1), enter WeiXin folder, tap video -> pushes StandaloneVideoPlayerPage
      expect(container.read(navigationTabProvider), 1);
      await tester.tap(find.text('WeiXin'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('微信视频1'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byType(StandaloneVideoPlayerPage), findsOneWidget);
      expect(container.read(navigationTabProvider), 1);
      expect(
        container.read(feedControllerProvider).items.map((e) => e.id).toList(),
        ['feed_sentinel'],
      );

      // System back pops StandaloneVideoPlayerPage and preserves WeiXin folder in Library tab 1
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(find.byType(StandaloneVideoPlayerPage), findsNothing);
      expect(container.read(navigationTabProvider), 1);
      expect(find.text('微信视频1'), findsOneWidget);
    },
  );

  testWidgets(
    'Library cycles 4 layout modes and Back exits multi-select mode without popping',
    (WidgetTester tester) async {
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertSource(
        SourceConfig(
          id: 'local_1',
          name: '本机',
          type: MediaSourceType.local,
          rootPath: '/storage/emulated/0',
          createdAt: DateTime(2026, 12, 1),
        ),
      );
      await repo.upsertDiscoveredItems(const [
        MediaItem(
          id: 'vid_1',
          sourceId: 'local_1',
          sourceType: MediaSourceType.local,
          relativePath: 'a.mp4',
          title: '测试视频A',
          uri: 'file:///a.mp4',
          sizeBytes: 1024 * 1024,
        ),
      ]);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
          ],
          child: MaterialApp(
            locale: const Locale('zh'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const LibraryPage(scope: LibraryScope.local),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Cycle: folder -> grid2 -> grid3 -> list
      final toggle = find.byKey(const Key('library_browse_mode_toggle'));
      await tester.tap(toggle); // grid2
      await tester.pumpAndSettle();
      await tester.tap(toggle); // grid3
      await tester.pumpAndSettle();
      await tester.tap(toggle); // list
      await tester.pumpAndSettle();
      final listItem = find.text('测试视频A');
      expect(listItem, findsOneWidget);

      // Enter multi-select mode, then press Back -> exits selection mode
      await tester.longPress(listItem);
      await tester.pumpAndSettle();
      expect(find.byType(Checkbox), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(Checkbox), findsNothing);
      expect(listItem, findsOneWidget);
    },
  );

  test(
    'deduplicateLocalMediaItems collapses overlapping local sources by uri and keeps richest item',
    () {
      const fromDefault = MediaItem(
        id: 'id_default',
        sourceId: 'local_default',
        sourceType: MediaSourceType.local,
        relativePath: 'DCIM/Camera/clip.mp4',
        title: 'clip',
        uri: '/storage/emulated/0/DCIM/Camera/clip.mp4',
        playCount: 1,
      );
      const fromFolder = MediaItem(
        id: 'id_dcim',
        sourceId: 'local_dcim',
        sourceType: MediaSourceType.local,
        relativePath: 'Camera/clip.mp4',
        title: 'clip',
        uri: '/storage/emulated/0/DCIM/Camera/clip.mp4',
        playCount: 3,
        isFavorite: true,
        tags: ['精选'],
      );
      const smbItem = MediaItem(
        id: 'id_smb',
        sourceId: 'smb_1',
        sourceType: MediaSourceType.smb,
        relativePath: 'Camera/clip.mp4',
        title: 'clip',
        uri: '/storage/emulated/0/DCIM/Camera/clip.mp4',
      );

      final deduped = deduplicateLocalMediaItems([
        fromDefault,
        fromFolder,
        smbItem,
      ]);

      expect(deduped.length, 2);
      expect(deduped.first.id, 'id_dcim');
      expect(deduped.last.id, 'id_smb');
    },
  );
}
