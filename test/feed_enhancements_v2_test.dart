import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/player/screen_brightness_bridge.dart';
import 'package:aix_player/core/player/video_engine.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/features/feed/feed_controller.dart';
import 'package:aix_player/features/feed/feed_page.dart';
import 'package:aix_player/features/feed/standalone_player_page.dart';
import 'package:aix_player/features/feed/widgets/playback_options_sheet.dart';
import 'package:aix_player/features/feed/widgets/swipe_gesture_overlay.dart';

class _RichFakePlayerHandle
    implements VideoPlayerHandle, VideoPlayerDiagnostics {
  _RichFakePlayerHandle();

  final int width = 1920;
  final int height = 1080;
  final VideoDetails details = const VideoDetails(
    containerFormat: 'mp4',
    videoCodec: 'hevc',
    audioCodec: 'aac',
    width: 1920,
    height: 1080,
    fps: 60.0,
    videoBitrateBps: 8500000,
    audioBitrateBps: 192000,
    overallBitrateBps: 8692000,
    audioSampleRate: 48000,
    audioChannels: 'stereo',
    duration: Duration(seconds: 120),
  );

  bool _playing = false;
  bool _disposed = false;
  double rate = 1.0;
  double volume = 100.0;
  Duration? lastSeek;

  @override
  Duration currentPosition = const Duration(seconds: 20);
  @override
  Duration currentDuration = const Duration(seconds: 120);
  @override
  Duration currentBuffer = const Duration(seconds: 40);
  @override
  int get videoWidth => width;
  @override
  int get videoHeight => height;
  @override
  bool get isPlaying => _playing;
  @override
  bool get isDisposed => _disposed;
  @override
  double get currentVolume => volume;
  @override
  bool get isBuffering => false;
  @override
  Stream<String> get errorStream => const Stream.empty();

  @override
  Stream<Duration> get positionStream => const Stream.empty();
  @override
  Stream<Duration> get durationStream => const Stream.empty();
  @override
  Stream<Duration> get bufferStream => const Stream.empty();
  @override
  Stream<({int width, int height})> get videoSizeStream => const Stream.empty();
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
    lastSeek = position;
    currentPosition = position;
  }

  @override
  Future<void> setRate(double nextRate) async => rate = nextRate;

  @override
  Future<void> setVolume(double nextVol) async => volume = nextVol;

  @override
  Future<Uint8List?> screenshot() async => null;

  @override
  Future<VideoDetails> fetchVideoDetails() async => details;

  @override
  Widget buildVideoWidget({BoxFit fit = BoxFit.contain}) =>
      const ColoredBox(color: Colors.black);

  @override
  Future<void> dispose() async {
    _playing = false;
    _disposed = true;
  }
}

class _RichFakeVideoEngine implements VideoEngine {
  final List<_RichFakePlayerHandle> created = [];

  @override
  Future<VideoPlayerHandle> createPlayer() async {
    final handle = _RichFakePlayerHandle();
    created.add(handle);
    return handle;
  }
}

List<MediaItem> _sampleItems() => const [
      MediaItem(
        id: 'vid_1',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: 'DCIM/Camera/clip_one.mp4',
        title: '测试横屏视频 1',
        uri: '/storage/emulated/0/DCIM/Camera/clip_one.mp4',
        sizeBytes: 24 * 1024 * 1024,
        durationMs: 120000,
        codec: 'hevc',
      ),
      MediaItem(
        id: 'vid_2',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: 'DCIM/Camera/clip_two.mp4',
        title: '测试横屏视频 2',
        uri: '/storage/emulated/0/DCIM/Camera/clip_two.mp4',
        sizeBytes: 18 * 1024 * 1024,
        durationMs: 90000,
        codec: 'h264',
      ),
    ];

Future<InMemoryMediaStatsRepository> _buildRepo(List<MediaItem> items) async {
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
  await repo.upsertDiscoveredItems(items);
  return repo;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'Req #1: SwipeGestureOverlay supports slide-down to lock speed and repeat slide-down to unlock',
    (WidgetTester tester) async {
      double? lockedValue;
      var unlockCount = 0;
      var holdStartCount = 0;
      var holdEndCount = 0;
      var isLocked = false;

      Widget buildOverlay() {
        return MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 360,
              height: 640,
              child: SwipeGestureOverlay(
                isPlaying: true,
                currentPosition: const Duration(seconds: 10),
                totalDuration: const Duration(seconds: 120),
                longPressSpeed: 2.0,
                leftEdgeAction: EdgeLongPressAction.variableSpeed,
                rightEdgeAction: EdgeLongPressAction.variableSpeed,
                isSpeedLocked: isLocked,
                lockedSpeed: lockedValue ?? 2.0,
                onTogglePlayPause: () {},
                onDoubleTapFavorite: () {},
                onSeek: (_) {},
                onHoldSpeedStart: () => holdStartCount++,
                onHoldSpeedEnd: () => holdEndCount++,
                onLockSpeed: (speed) {
                  lockedValue = speed;
                  isLocked = true;
                },
                onUnlockSpeed: () {
                  unlockCount++;
                  isLocked = false;
                },
                child: const ColoredBox(color: Colors.black),
              ),
            ),
          ),
        );
      }

      await tester.pumpWidget(buildOverlay());

      // Long-press on left edge -> enters hold speed + shows 5-tier bar & bottom hint
      final gesture1 = await tester.startGesture(const Offset(30, 320));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      expect(holdStartCount, 1);
      expect(find.byKey(const Key('hold_speed_tier_bar')), findsOneWidget);
      expect(find.byKey(const Key('hold_speed_lock_zone')), findsOneWidget);
      expect(find.text('上下滑选档 · 松手生效 2x'), findsOneWidget);

      // Slide down slightly to 1.5x -> updates live prompt
      await gesture1.moveTo(const Offset(30, 255));
      await tester.pump();
      expect(find.text('上下滑选档 · 松手生效 1.5x'), findsOneWidget);

      // Release directly -> keeps 1.5x immediately (no slide-down lock conflict),
      // hides bottom hint immediately, keeps bar for 1s then auto-hides it.
      await gesture1.up();
      await tester.pump();
      expect(lockedValue, 1.5);
      expect(isLocked, isTrue);
      expect(holdEndCount, 0);
      expect(find.byKey(const Key('hold_speed_tier_bar')), findsOneWidget);
      expect(find.byKey(const Key('hold_speed_lock_zone')), findsNothing);
      expect(find.text('已切换为 1.5x'), findsOneWidget);

      // After 1.1s, vertical bar auto-disappears
      await tester.pump(const Duration(milliseconds: 1100));
      expect(find.byKey(const Key('hold_speed_tier_bar')), findsNothing);

      // Rebuild with locked 1.5x state -> transient toast auto-disappears
      await tester.pumpWidget(buildOverlay());
      await tester.pump(const Duration(milliseconds: 800));
      expect(find.byKey(const Key('speed_locked_badge')), findsNothing);

      // Long-press again while locked at 1.5x WITHOUT moving -> stays 1.5x
      final gesture2 = await tester.startGesture(const Offset(330, 320));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      await gesture2.up();
      await tester.pump();
      expect(lockedValue, 1.5);
      expect(unlockCount, 0);

      // Long-press again while locked at 1.5x and slide to 1x -> unlocks to 1.0x
      final gesture3 = await tester.startGesture(const Offset(330, 320));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      await gesture3.moveTo(const Offset(330, 340));
      await tester.pump();
      expect(find.text('上下滑选档 · 松手生效 1x'), findsOneWidget);
      await gesture3.up();
      await tester.pump();
      expect(unlockCount, 1);
      expect(isLocked, isFalse);
      expect(find.text('已恢复 1 倍速'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 1900));
      expect(find.byKey(const Key('speed_locked_badge')), findsNothing);
    },
  );

  testWidgets(
    'Req #2, #3, #5, #7: portrait hides return button, scrubber is widened/thickened, landscape uses icon-only exit and allows vertical swipe',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final items = _sampleItems();
      final repo = await _buildRepo(items);
      final engine = _RichFakeVideoEngine();

      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          videoEngineProvider.overrideWithValue(engine),
          initialAppPreferencesProvider.overrideWithValue(
            const AppPreferences(
              portraitAutoClearDelay: PortraitAutoClearDelay.never,
              landscapeGesturePreset: GesturePreset.classicSwipe,
              defaultStartupTab: 0,
              feedIntroDismissed: true,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      // Simulate returnTab being set from Library
      container.read(feedReturnTabProvider.notifier).setReturnTab(1);
      container
          .read(feedControllerProvider.notifier)
          .setQueue(items, initialIndex: 0);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('zh', 'CN'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const FeedPage(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      // Req #7: top-left return button is removed in portrait
      expect(
        find.byKey(const Key('feed_return_to_library_button')),
        findsNothing,
      );

      // Req #5: widened 52px scrubber hit area + Apple-style thick capsule track (12px), no circular dot
      final hitArea = find.byKey(const Key('feed_progress_scrubber_hit_area'));
      expect(hitArea, findsOneWidget);
      expect(tester.getSize(hitArea).height, greaterThanOrEqualTo(52.0));

      final track = find.byKey(const Key('feed_progress_scrubber_track'));
      expect(tester.getSize(track).height, closeTo(12.0, 0.1));
      expect(find.byKey(const Key('feed_progress_scrubber_dot')), findsNothing);

      // Enter landscape mode via fullscreen button
      final enterLandscape = find.byKey(const Key('feed_landscape_button'));
      expect(enterLandscape, findsOneWidget);
      await tester.tap(enterLandscape);
      await tester.pumpAndSettle();

      // Douyin-style landscape: no bottom-right exit button, and lock button is hidden while playing
      expect(find.byIcon(Icons.fullscreen_exit_rounded), findsNothing);
      expect(find.byKey(const Key('feed_screen_lock_button')), findsNothing);
      expect(find.text('退出全屏'), findsNothing);

      // Landscape allows vertical swipe switching when unlocked and not zoomed.
      final pageView = tester.widget<PageView>(find.byType(PageView));
      expect(pageView.physics, isNull);
      await tester.drag(find.byType(PageView), const Offset(0, -600));
      await tester.pumpAndSettle();
      expect(container.read(feedControllerProvider).currentIndex, 1);

      // Swipe back to index 0, then tap to pause -> back & lock buttons appear.
      await tester.drag(find.byType(PageView), const Offset(0, 600));
      await tester.pumpAndSettle();
      expect(container.read(feedControllerProvider).currentIndex, 0);

      // Tap to pause -> top-left back button & lock button appear; tap back to exit landscape
      await tester.tap(find.byType(PageView));
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      final backFromLandscape =
          find.byKey(const Key('feed_landscape_back_button'));
      expect(backFromLandscape, findsOneWidget);
      expect(find.byKey(const Key('feed_screen_lock_button')), findsOneWidget);

      await tester.tap(backFromLandscape);
      await tester.pumpAndSettle();
      final restoredPageView = tester.widget<PageView>(find.byType(PageView));
      expect(restoredPageView.physics, isNull);
    },
  );

  testWidgets(
    'Req #6 & #9: long-press sheet exposes video details, brightness bridge, 200% volume boost, and AI unconfigured dialog jumping to Settings',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(420, 880);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      const channel = MethodChannel('dev.aixplayer.app/local_media');
      final brightnessCalls = <double>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'getScreenBrightness') {
          return 0.6;
        }
        if (call.method == 'setScreenBrightness') {
          final args = call.arguments as Map<dynamic, dynamic>;
          brightnessCalls.add((args['brightness'] as num).toDouble());
          return true;
        }
        return null;
      });
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null);
      });

      final items = _sampleItems();
      final repo = await _buildRepo(items);
      final engine = _RichFakeVideoEngine();

      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          videoEngineProvider.overrideWithValue(engine),
          initialAppPreferencesProvider.overrideWithValue(
            const AppPreferences(
              portraitAutoClearDelay: PortraitAutoClearDelay.never,
              defaultStartupTab: 0,
              feedIntroDismissed: true,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      container
          .read(feedControllerProvider.notifier)
          .setQueue(items, initialIndex: 0);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('zh', 'CN'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const FeedPage(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      // Open long-press menu from center of screen
      await tester.longPressAt(const Offset(210, 440));
      await tester.pumpAndSettle();

      // Brightness slider -> invoke channel & reset to -1.0
      final sheetScrollable = find.descendant(
        of: find.byKey(const Key('playback_options_scroll_view')),
        matching: find.byWidgetPredicate(
          (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
        ),
      );
      final brightnessSlider =
          find.byKey(const Key('playback_options_brightness_slider'));
      await tester.scrollUntilVisible(
        brightnessSlider,
        120,
        scrollable: sheetScrollable,
      );
      await tester.pumpAndSettle();
      await tester.tapAt(
        tester.getTopRight(brightnessSlider) - const Offset(16, -12),
      );
      await tester.pumpAndSettle();
      expect(brightnessCalls, isNotEmpty);
      expect(brightnessCalls.last, greaterThan(0.5));

      final brightnessReset =
          find.byKey(const Key('playback_options_brightness_reset'));
      expect(brightnessReset, findsOneWidget);
      await tester.ensureVisible(brightnessReset);
      await tester.pumpAndSettle();
      await tester.tap(brightnessReset);
      await tester.pumpAndSettle();
      expect(brightnessCalls.last, -1.0);

      // Volume slider -> supports >100% software gain (up to 200%)
      final volumeSlider =
          find.byKey(const Key('playback_options_volume_slider'));
      await tester.scrollUntilVisible(
        volumeSlider,
        120,
        scrollable: sheetScrollable,
      );
      await tester.pumpAndSettle();
      final sliderWidget = tester.widget<AppleCapsuleSlider>(volumeSlider);
      expect(sliderWidget.max, 200.0);
      sliderWidget.onChanged(175.0);
      await tester.pumpAndSettle();
      expect(engine.created.first.getVolume(), closeTo(175.0, 0.1));

      // Scroll back up to tap "视频详情"
      final detailsRow =
          find.byKey(const Key('playback_options_video_details'));
      await tester.scrollUntilVisible(
        detailsRow,
        -120,
        scrollable: sheetScrollable,
      );
      await tester.pumpAndSettle();
      await tester.tap(detailsRow);
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('video_details_dialog')), findsOneWidget);
      expect(find.text('MP4'), findsOneWidget);
      expect(find.text('HEVC'), findsOneWidget);
      expect(find.textContaining('AAC'), findsOneWidget);
      expect(find.text('1920 × 1080'), findsOneWidget);
      expect(find.text('60.00 fps'), findsOneWidget);
      await tester.tap(find.text('关闭'));
      await tester.pumpAndSettle();

      // Req #9: Open long-press sheet again & tap AI enrich -> unconfigured dialog -> jump to Settings (tab 3)
      await tester.longPressAt(const Offset(210, 440));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('playback_options_ai_enrich')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('ai_not_configured_dialog')), findsOneWidget);
      expect(find.text('尚未配置 AI，请先前往设置配置'), findsOneWidget);
      await tester.tap(find.byKey(const Key('ai_go_to_settings_button')));
      await tester.pumpAndSettle();
      expect(container.read(navigationTabProvider), 3);
    },
  );

  test('screen_brightness_bridge silently falls back when plugin is missing', () async {
    const channel = MethodChannel('dev.aixplayer.app/local_media');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);

    expect(await getScreenBrightness(), isNull);
    expect(await setScreenBrightness(0.8), isFalse);
  });

  testWidgets(
    'Req #10: StandaloneVideoPlayerPage plays in-place without switching bottom tab or overwriting Feed queue',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final feedOnlyItem = const MediaItem(
        id: 'feed_keep',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: 'Feed/keep.mp4',
        title: '刷片原有队列视频',
        uri: '/storage/emulated/0/Feed/keep.mp4',
      );
      final libraryItems = _sampleItems();
      final repo = await _buildRepo([feedOnlyItem, ...libraryItems]);
      final engine = _RichFakeVideoEngine();

      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
          videoEngineProvider.overrideWithValue(engine),
          initialAppPreferencesProvider.overrideWithValue(
            const AppPreferences(
              defaultStartupTab: 1,
              portraitAutoClearDelay: PortraitAutoClearDelay.never,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      // Seed feedControllerProvider with a separate playlist
      container
          .read(feedControllerProvider.notifier)
          .setQueue([feedOnlyItem], initialIndex: 0);
      container.read(navigationTabProvider.notifier).selectTab(1);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('zh', 'CN'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Builder(
                builder: (ctx) => Center(
                  child: ElevatedButton(
                    onPressed: () {
                      StandaloneVideoPlayerPage.open(
                        ctx,
                        items: libraryItems,
                        initialIndex: 1,
                        title: '资源库',
                      );
                    },
                    child: const Text('PlayInLibrary'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('PlayInLibrary'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      // Playing library item #2 in-place
      expect(find.text('测试横屏视频 2'), findsOneWidget);
      expect(find.text('资源库'), findsOneWidget);

      // Bottom tab remains 1, Feed queue remains untouched!
      expect(container.read(navigationTabProvider), 1);
      expect(
        container.read(feedControllerProvider).items.map((e) => e.id).toList(),
        ['feed_keep'],
      );

      // On Android, the redundant top-left back button is hidden; system back pops.
      expect(
        find.byKey(const Key('standalone_player_back_button')),
        findsNothing,
      );
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(find.text('PlayInLibrary'), findsOneWidget);
      expect(container.read(navigationTabProvider), 1);
      expect(
        container.read(feedControllerProvider).items.map((e) => e.id).toList(),
        ['feed_keep'],
      );
    },
  );

  testWidgets(
    'Landscape double-tap pause mode: single-tapping center play button immediately resumes playback',
    (WidgetTester tester) async {
      var togglePlayCount = 0;
      var toggleControlsCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SwipeGestureOverlay(
              isPlaying: false,
              isLandscape: true,
              gesturePreset: GesturePreset.douyinSelected,
              currentPosition: const Duration(seconds: 4),
              totalDuration: const Duration(seconds: 10),
              onTogglePlayPause: () => togglePlayCount++,
              onToggleControls: () => toggleControlsCount++,
              onDoubleTapFavorite: () {},
              onSeek: (_) {},
              child: const SizedBox.expand(),
            ),
          ),
        ),
      );

      final centerPlay = find.byKey(const Key('center_play_button'));
      expect(centerPlay, findsOneWidget);

      await tester.tap(centerPlay);
      await tester.pump(const Duration(milliseconds: 350));

      expect(togglePlayCount, 1);
      expect(toggleControlsCount, 0);
    },
  );

  testWidgets(
    'Landscape single-tap pause (classicSwipe) mode shows thick progress scrubber when paused',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final handle = _RichFakePlayerHandle();
      const item = MediaItem(
        id: 'land_classic_1',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: 'demo/land_classic_1.mp4',
        title: '横屏测试视频',
        uri: '/storage/emulated/0/demo/land_classic_1.mp4',
        sizeBytes: 24 * 1024 * 1024,
        durationMs: 120000,
      );
      await handle.pause();

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh', 'CN'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: FeedItemSlide(
              item: item,
              handle: handle,
              playbackRate: 1.0,
              isAudioOnly: false,
              isClearScreen: false,
              isLandscape: true,
              isScreenLocked: false,
              gesturePreset: GesturePreset.classicSwipe,
              videoFitMode: VideoFitMode.contain,
              longPressSpeed: 2.0,
              favoriteIconStyle: FavoriteIconStyle.heart,
              streamSpeedBps: 0,
              onToggleFavorite: () {},
              onOpenLongPressMenu: () {},
              onExitClearScreen: () {},
              onExitAudioOnly: () {},
              onToggleLandscape: () {},
              onToggleScreenLock: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Paused in landscape classicSwipe -> scrubber, lock button & controls are visible
      final scrubber = find.byKey(const Key('feed_progress_scrubber'));
      expect(scrubber, findsOneWidget);
      expect(find.byKey(const Key('feed_screen_lock_button')), findsOneWidget);
      expect(find.byIcon(Icons.fullscreen_exit_rounded), findsNothing);
      final track = find.byKey(const Key('feed_progress_scrubber_track'));
      expect(tester.getSize(track).height, closeTo(12.0, 0.1));

      // Tapping center play button resumes playback and hides classic landscape scrubber & lock button
      await tester.tap(find.byKey(const Key('center_play_button')));
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      expect(handle.isPlaying, isTrue);
      expect(find.byKey(const Key('feed_progress_scrubber')), findsNothing);
      expect(find.byKey(const Key('feed_screen_lock_button')), findsNothing);
    },
  );

  testWidgets(
    'FeedItemSlide hides center play button on preloaded inactive slide and during autoPlay transition',
    (WidgetTester tester) async {
      final handle = _RichFakePlayerHandle();
      await handle.pause();
      const item = MediaItem(
        id: 'swipe_hide_play_1',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        relativePath: 'demo/swipe_hide_play_1.mp4',
        title: '切页防闪测试视频',
        uri: '/storage/emulated/0/demo/swipe_hide_play_1.mp4',
        sizeBytes: 12 * 1024 * 1024,
        durationMs: 60000,
      );

      Widget buildSlide({required bool isActive, required bool expectAutoPlay}) {
        return MaterialApp(
          locale: const Locale('zh', 'CN'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: FeedItemSlide(
              item: item,
              handle: handle,
              isActive: isActive,
              expectAutoPlay: expectAutoPlay,
              playbackRate: 1.0,
              isAudioOnly: false,
              isClearScreen: false,
              isLandscape: false,
              isScreenLocked: false,
              gesturePreset: GesturePreset.classicSwipe,
              videoFitMode: VideoFitMode.contain,
              longPressSpeed: 2.0,
              favoriteIconStyle: FavoriteIconStyle.heart,
              streamSpeedBps: 0,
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

      // 1. Preloaded neighbor slide (isActive: false) never shows center play button.
      await tester.pumpWidget(buildSlide(isActive: false, expectAutoPlay: false));
      await tester.pump();
      expect(find.byKey(const Key('center_play_button')), findsNothing);

      // 2. Active slide awaiting async autoPlay start does not flash center play button.
      await tester.pumpWidget(buildSlide(isActive: true, expectAutoPlay: true));
      await tester.pump();
      expect(find.byKey(const Key('center_play_button')), findsNothing);

      // 3. Once playback starts and the user explicitly pauses, center play button shows.
      await handle.play();
      await tester.pump();
      expect(find.byKey(const Key('center_play_button')), findsNothing);

      await tester.tap(find.byKey(const Key('swipe_gesture_detector')));
      await tester.pump(const Duration(milliseconds: 350));
      expect(handle.isPlaying, isFalse);
      expect(find.byKey(const Key('center_play_button')), findsOneWidget);

      // Tapping center play button resumes playback and hides it again.
      await tester.tap(find.byKey(const Key('center_play_button')));
      await tester.pump(const Duration(milliseconds: 350));
      expect(handle.isPlaying, isTrue);
      expect(find.byKey(const Key('center_play_button')), findsNothing);
    },
  );

  testWidgets(
    'Landscape classicSwipe long-press uses 1/4 left, 2/4 center, 1/4 right zones like portrait',
    (WidgetTester tester) async {
      var menuCount = 0;
      var holdStartCount = 0;
      var deleteTriggeredCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 800,
              height: 400,
              child: SwipeGestureOverlay(
                isPlaying: true,
                isLandscape: true,
                gesturePreset: GesturePreset.classicSwipe,
                leftEdgeAction: EdgeLongPressAction.deleteSlide,
                rightEdgeAction: EdgeLongPressAction.variableSpeed,
                currentPosition: const Duration(seconds: 5),
                totalDuration: const Duration(seconds: 60),
                onTogglePlayPause: () {},
                onDoubleTapFavorite: () {},
                onSeek: (_) {},
                onLongPressMenu: () => menuCount++,
                onHoldSpeedStart: () => holdStartCount++,
                onDeleteCurrentVideo: () => deleteTriggeredCount++,
                child: const ColoredBox(color: Colors.black),
              ),
            ),
          ),
        ),
      );

      // Left 1/4 (x = 180 <= 200) -> leftEdgeAction (deleteSlide), NOT menu
      final leftGesture = await tester.startGesture(const Offset(180, 200));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      expect(menuCount, 0);
      expect(find.byKey(const Key('hold_delete_zone')), findsOneWidget);
      await leftGesture.up();
      await tester.pump();
      expect(deleteTriggeredCount, 0);

      // Center 2/4 (x = 220 > 200) -> playback menu
      final centerLeftGesture = await tester.startGesture(const Offset(220, 200));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      await centerLeftGesture.up();
      await tester.pump();
      expect(menuCount, 1);

      // Right 1/4 (x = 620 >= 600) -> rightEdgeAction (variableSpeed), NOT menu
      final rightGesture = await tester.startGesture(const Offset(620, 200));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      expect(menuCount, 1);
      expect(holdStartCount, 1);
      await rightGesture.up();
      await tester.pump(const Duration(milliseconds: 1200));
    },
  );

  testWidgets(
    'Playback options sheet exposes rotate screen action in portrait and landscape drawer',
    (WidgetTester tester) async {
      var toggleCount = 0;

      Future<void> openSheet({required bool isLandscape}) async {
        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('zh', 'CN'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: ElevatedButton(
                    onPressed: () {
                      showPlaybackOptionsSheet(
                        context: context,
                        isLandscape: isLandscape,
                        currentRate: 1.0,
                        onSelectRate: (_) {},
                        currentMode: FeedPlaybackMode.sequential,
                        onSelectMode: (_) {},
                        isAudioOnly: false,
                        onToggleAudioOnly: (_) {},
                        isClearScreen: false,
                        onToggleClearScreen: (_) {},
                        isAutoPlayNext: true,
                        onToggleAutoPlayNext: (_) {},
                        onCastTap: () {},
                        onDeleteTap: () {},
                        isDisliked: false,
                        onToggleDislikeTap: () {},
                        currentTags: const [],
                        onEditTagsTap: () {},
                        onToggleLandscapeTap: () => toggleCount++,
                      );
                    },
                    child: const Text('Open'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
      }

      await openSheet(isLandscape: false);
      final portraitRow = find.byKey(const Key('playback_options_rotate_screen'));
      await tester.ensureVisible(portraitRow);
      expect(portraitRow, findsOneWidget);
      expect(find.text('旋转屏幕'), findsOneWidget);
      expect(find.text('全屏观看'), findsOneWidget);
      await tester.tap(portraitRow);
      await tester.pumpAndSettle();
      expect(toggleCount, 1);

      await openSheet(isLandscape: true);
      final landscapeRow = find.byKey(const Key('playback_options_rotate_screen'));
      await tester.ensureVisible(landscapeRow);
      expect(landscapeRow, findsOneWidget);
      expect(find.text('退出全屏'), findsOneWidget);
      await tester.tap(landscapeRow);
      await tester.pumpAndSettle();
      expect(toggleCount, 2);
    },
  );

  testWidgets(
    'FeedItemSlide auto-detects letterboxed portrait video and reveals fullscreen button',
    (WidgetTester tester) async {
      final letterboxPng = await tester.runAsync(() async {
        final recorder = ui.PictureRecorder();
        final canvas = ui.Canvas(recorder);
        canvas.drawRect(
          const Rect.fromLTWH(0, 0, 180, 320),
          Paint()..color = const Color(0xFF000000),
        );
        canvas.drawRect(
          const Rect.fromLTWH(0, 108, 180, 104),
          Paint()..color = const Color(0xFF44AAEE),
        );
        final picture = recorder.endRecording();
        final image = await picture.toImage(180, 320);
        final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
        image.dispose();
        picture.dispose();
        return byteData!.buffer.asUint8List();
      });

      final handle = _PortraitPlayableFakeHandle(
        width: 720,
        height: 1280,
        screenshotBytes: letterboxPng,
      );
      final item = MediaItem(
        id: 'lb_vid_1',
        sourceId: 'local_1',
        sourceType: MediaSourceType.local,
        title: 'Letterboxed Clip',
        uri: 'file:///tmp/lb.ts',
        relativePath: 'lb.ts',
        durationMs: 60000,
        sizeBytes: 1024 * 1024,
        updatedAt: DateTime(2026, 1, 1),
      );

      var detectedNotified = 0;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: FeedItemSlide(
              item: item,
              handle: handle,
              isActive: true,
              expectAutoPlay: true,
              playbackRate: 1.0,
              isAudioOnly: false,
              isClearScreen: false,
              isLandscape: false,
              isScreenLocked: false,
              gesturePreset: GesturePreset.classicSwipe,
              videoFitMode: VideoFitMode.contain,
              longPressSpeed: 2.0,
              favoriteIconStyle: FavoriteIconStyle.heart,
              streamSpeedBps: 0,
              onToggleFavorite: () {},
              onOpenLongPressMenu: () {},
              onExitClearScreen: () {},
              onExitAudioOnly: () {},
              onToggleLandscape: () {},
              onToggleScreenLock: () {},
              onLetterboxDetected: () => detectedNotified++,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      await handle.play();
      await tester.pump();
      expect(find.byKey(const Key('feed_landscape_button')), findsNothing);

      // Wait past the 800ms probe delay and let async image decoding settle.
      await tester.pump(const Duration(milliseconds: 900));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 120)));
      await tester.pumpAndSettle();

      expect(detectedNotified, 1);
      expect(find.byKey(const Key('feed_landscape_button')), findsOneWidget);
    },
  );

  testWidgets(
    'Playback options sheet exposes video zoom slider (50%~400%) and reset action',
    (WidgetTester tester) async {
      double latestZoom = 1.5;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh', 'CN'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () {
                    showPlaybackOptionsSheet(
                      context: context,
                      isLandscape: false,
                      currentRate: 1.0,
                      onSelectRate: (_) {},
                      currentMode: FeedPlaybackMode.sequential,
                      onSelectMode: (_) {},
                      isAudioOnly: false,
                      onToggleAudioOnly: (_) {},
                      isClearScreen: false,
                      onToggleClearScreen: (_) {},
                      isAutoPlayNext: true,
                      onToggleAutoPlayNext: (_) {},
                      onCastTap: () {},
                      onDeleteTap: () {},
                      isDisliked: false,
                      onToggleDislikeTap: () {},
                      currentTags: const [],
                      onEditTagsTap: () {},
                      currentZoomScale: latestZoom,
                      onZoomScaleChanged: (v) => latestZoom = v,
                    );
                  },
                  child: const Text('OpenZoom'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('OpenZoom'));
      await tester.pumpAndSettle();

      final zoomRow = find.byKey(const Key('playback_options_zoom_row'));
      await tester.ensureVisible(zoomRow);
      expect(zoomRow, findsOneWidget);
      expect(find.text('画面缩放'), findsOneWidget);
      expect(find.text('150%'), findsNWidgets(2));

      final slider = find.byKey(const Key('playback_options_zoom_slider'));
      // Drag right to zoom in above 150%.
      await tester.drag(slider, const Offset(80, 0));
      await tester.pumpAndSettle();
      expect(latestZoom, greaterThan(1.5));

      // Tap reset button -> restores 1.0.
      final resetBtn = find.byKey(const Key('playback_options_zoom_reset'));
      expect(resetBtn, findsOneWidget);
      await tester.tap(resetBtn);
      await tester.pumpAndSettle();
      expect(latestZoom, 1.0);
    },
  );

  testWidgets(
    'SwipeGestureOverlay supports <100% zoom-out and external zoom reset sync',
    (WidgetTester tester) async {
      double reportedScale = 0.6;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh', 'CN'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SizedBox(
              width: 800,
              height: 400,
              child: SwipeGestureOverlay(
                isPlaying: true,
                isLandscape: true,
                zoomScale: 0.6,
                onZoomScaleChanged: (s) => reportedScale = s,
                currentPosition: Duration.zero,
                totalDuration: const Duration(seconds: 60),
                onTogglePlayPause: () {},
                onDoubleTapFavorite: () {},
                onSeek: (_) {},
                child: const ColoredBox(color: Colors.blue),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final resetBtn = find.byKey(const Key('zoom_reset_button'));
      expect(resetBtn, findsOneWidget);
      await tester.tap(resetBtn);
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      expect(reportedScale, 1.0);
      expect(find.byKey(const Key('zoom_reset_button')), findsNothing);
    },
  );

  testWidgets(
    'SwipeGestureOverlay allows two-finger pinch-shrink below 100% from 1.0x',
    (WidgetTester tester) async {
      double reportedScale = 1.0;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh', 'CN'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SizedBox(
              width: 800,
              height: 400,
              child: StatefulBuilder(
                builder: (context, setState) => SwipeGestureOverlay(
                  isPlaying: true,
                  isLandscape: true,
                  zoomScale: reportedScale,
                  onZoomScaleChanged: (s) => setState(() => reportedScale = s),
                  currentPosition: Duration.zero,
                  totalDuration: const Duration(seconds: 60),
                  onTogglePlayPause: () {},
                  onDoubleTapFavorite: () {},
                  onSeek: (_) {},
                  child: const ColoredBox(color: Colors.blue),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Pinch two fingers inward from 260px apart to 130px apart (~0.5x).
      final f1 = await tester.startGesture(const Offset(270, 200));
      final f2 = await tester.startGesture(const Offset(530, 200));
      await tester.pump();
      await f1.moveBy(const Offset(65, 0));
      await f2.moveBy(const Offset(-65, 0));
      await tester.pump();
      await f1.up();
      await f2.up();
      await tester.pumpAndSettle();

      expect(reportedScale, lessThan(0.75));
      expect(reportedScale, greaterThanOrEqualTo(0.5));
      expect(find.byKey(const Key('zoom_reset_button')), findsOneWidget);
    },
  );
}

class _PortraitPlayableFakeHandle implements VideoPlayerHandle {
  _PortraitPlayableFakeHandle({
    required this.width,
    required this.height,
    this.screenshotBytes,
  });

  final int width;
  final int height;
  final Uint8List? screenshotBytes;
  bool _playing = false;
  bool _disposed = false;
  final _playingController = StreamController<bool>.broadcast();

  @override
  Duration get currentPosition => const Duration(seconds: 2);
  @override
  Duration get currentDuration => const Duration(seconds: 60);
  @override
  Duration get currentBuffer => Duration.zero;
  @override
  int get videoWidth => width;
  @override
  int get videoHeight => height;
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
  Stream<({int width, int height})> get videoSizeStream => const Stream.empty();
  @override
  Stream<bool> get playingStream => _playingController.stream;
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
    _playingController.add(_playing);
  }

  @override
  Future<void> play() async {
    _playing = true;
    _playingController.add(true);
  }

  @override
  Future<void> pause() async {
    _playing = false;
    _playingController.add(false);
  }

  @override
  Future<void> stop() async {
    _playing = false;
    _playingController.add(false);
  }

  @override
  Future<void> seek(Duration position) async {}

  @override
  Future<void> setRate(double rate) async {}

  @override
  Future<void> setVolume(double volume) async {}

  @override
  Future<Uint8List?> screenshot() async => screenshotBytes;

  @override
  Widget buildVideoWidget({BoxFit fit = BoxFit.contain}) =>
      const ColoredBox(color: Colors.black);

  @override
  Future<void> dispose() async {
    _disposed = true;
    await _playingController.close();
  }
}
