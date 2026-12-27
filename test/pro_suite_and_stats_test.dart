import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/config/pro_features.dart';
import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/player/video_engine.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/core/theme/app_themes.dart';
import 'package:aix_player/features/feed/standalone_player_page.dart';
import 'package:aix_player/features/settings/settings_page.dart';
import 'package:aix_player/features/settings/viewing_stats_page.dart';

class _NoopPlayerHandle extends Fake implements VideoPlayerHandle {
  @override
  bool get isPlaying => false;
  @override
  bool get isDisposed => false;
  @override
  Duration get currentPosition => Duration.zero;
  @override
  Duration get currentDuration => Duration.zero;
  @override
  Duration get currentBuffer => Duration.zero;
  @override
  int get videoWidth => 0;
  @override
  int get videoHeight => 0;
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
  }) async {}
  @override
  Future<void> play() async {}
  @override
  Future<void> pause() async {}
  @override
  Future<void> stop() async {}
  @override
  Future<void> setVolume(double volume) async {}
  @override
  Future<void> setRate(double rate) async {}
  @override
  Future<void> dispose() async {}
  @override
  Widget buildVideoWidget({BoxFit fit = BoxFit.contain}) =>
      const SizedBox.expand();
}

class _NoopVideoEngine implements VideoEngine {
  @override
  Future<VideoPlayerHandle> createPlayer() async => _NoopPlayerHandle();
}

void main() {
  group('Pro suite entitlements', () {
    test('free preset keeps 4 base themes and gates Pro suite capabilities', () {
      const free = ProEntitlement.free();
      expect(free.isPro, isFalse);
      expect(free.canUseFolderLock, isFalse);
      expect(free.canUseAiSuite, isFalse);
      expect(free.canUseProThemes, isFalse);
      expect(free.canUseCustomFavoriteIcon, isFalse);
      expect(free.canUseCleanupAndDuplicates, isFalse);
      expect(free.canUseViewingStats, isFalse);

      expect(free.canUseTheme(AppThemePreset.iosDark), isTrue);
      expect(free.canUseTheme(AppThemePreset.iosLight), isTrue);
      expect(free.canUseTheme(AppThemePreset.auroraTeal), isTrue);
      expect(free.canUseTheme(AppThemePreset.obsidianGold), isTrue);

      for (final preset in AppThemePreset.values) {
        if (!kFreeThemePresets.contains(preset)) {
          expect(free.canUseTheme(preset), isFalse);
        }
      }

      const pro = ProEntitlement.pro();
      expect(pro.canUseAiSuite, isTrue);
      expect(pro.canUseViewingStats, isTrue);
      expect(pro.canUseCleanupAndDuplicates, isTrue);
      expect(pro.canUseCustomFavoriteIcon, isTrue);
      for (final preset in AppThemePreset.values) {
        expect(pro.canUseTheme(preset), isTrue);
      }
    });

    testWidgets(
      'SettingsPage blocks Pro theme and ViewingStats in Free build with Pro dialog',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(420, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final container = ProviderContainer(
          overrides: [
            proEntitlementProvider.overrideWithValue(
              const ProEntitlement.free(),
            ),
            mediaStatsRepositoryProvider.overrideWithValue(
              InMemoryMediaStatsRepository(),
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
              home: const SettingsPage(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Free base theme works (auroraTeal & Nebula Violet / obsidianGold)
        await tester.tap(find.byKey(const Key('theme_tile_auroraTeal')));
        await tester.pumpAndSettle();
        expect(
          container.read(appPreferencesProvider).themePreset,
          AppThemePreset.auroraTeal,
        );

        await tester.drag(
          find.byKey(const Key('theme_tile_auroraTeal')),
          const Offset(-160, 0),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('theme_tile_obsidianGold')));
        await tester.pumpAndSettle();
        expect(
          container.read(appPreferencesProvider).themePreset,
          AppThemePreset.obsidianGold,
        );

        // Pro theme shows dialog and does NOT change preset
        await tester.drag(
          find.byKey(const Key('theme_tile_obsidianGold')),
          const Offset(-250, 0),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('theme_tile_sakuraVelvet')));
        await tester.pumpAndSettle();
        expect(find.textContaining('Pro 功能'), findsOneWidget);
        expect(
          container.read(appPreferencesProvider).themePreset,
          AppThemePreset.obsidianGold,
        );
        await tester.tap(find.text('知道了'));
        await tester.pumpAndSettle();

        // Viewing stats entry shows PRO badge and dialog
        final statsTile = find.text('观影偏好与时长报告');
        await tester.scrollUntilVisible(
          statsTile,
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(statsTile);
        await tester.pumpAndSettle();
        expect(find.textContaining('Pro 功能'), findsOneWidget);
        expect(find.byType(ViewingStatsPage), findsNothing);
      },
    );
  });

  group('ViewingStatsPage interactive report', () {
    testWidgets(
      'switches rank tabs and opens StandaloneVideoPlayerPage when tapping a video',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(420, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final repo = InMemoryMediaStatsRepository();
        await repo.upsertDiscoveredItems([
          MediaItem(
            id: 'v_short',
            sourceId: 'local_1',
            sourceType: MediaSourceType.local,
            relativePath: 'a.mp4',
            title: '高频短视频',
            uri: '/storage/emulated/0/a.mp4',
            durationMs: 60000,
            playCount: 5,
            completionRate: 1.0,
            sizeBytes: 10 * 1024 * 1024,
            lastPlayedAt: DateTime(2026, 12, 18),
          ),
          MediaItem(
            id: 'v_long',
            sourceId: 'local_1',
            sourceType: MediaSourceType.local,
            relativePath: 'b.mp4',
            title: '超长大片',
            uri: '/storage/emulated/0/b.mp4',
            durationMs: 3600000,
            playCount: 2,
            completionRate: 0.8,
            sizeBytes: 1024 * 1024 * 1024,
            isFavorite: true,
            lastPlayedAt: DateTime(2026, 12, 20),
          ),
        ]);

        final container = ProviderContainer(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            videoEngineProvider.overrideWithValue(_NoopVideoEngine()),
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
              home: const ViewingStatsPage(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('高频短视频'), findsOneWidget);
        expect(find.text('超长大片'), findsOneWidget);

        // Switch ranking tab to longest watch
        await tester.tap(find.byKey(const Key('stats_rank_tab_longestWatch')));
        await tester.pumpAndSettle();

        final longY = tester.getTopLeft(find.byKey(const ValueKey('stats_video_row_v_long'))).dy;
        final shortY = tester.getTopLeft(find.byKey(const ValueKey('stats_video_row_v_short'))).dy;
        expect(longY, lessThan(shortY));

        // Tapping a video row opens StandaloneVideoPlayerPage directly
        await tester.tap(find.byKey(const ValueKey('stats_video_row_v_long')));
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpAndSettle();
        expect(find.byType(StandaloneVideoPlayerPage), findsOneWidget);
      },
    );

    testWidgets(
      'filters viewing stats by day, week, month, year, and all',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(420, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        // Fixed Sunday: 2026-12-20
        final fixedNow = DateTime(2026, 12, 20, 19, 0);
        final repo = InMemoryMediaStatsRepository();
        await repo.upsertDiscoveredItems([
          MediaItem(
            id: 'today_vid',
            sourceId: 'local_1',
            sourceType: MediaSourceType.local,
            relativePath: 'd.mp4',
            title: '今日影片',
            uri: '/storage/emulated/0/d.mp4',
            durationMs: 600000,
            playCount: 1,
            completionRate: 1.0,
            lastPlayedAt: DateTime(2026, 12, 20, 10, 0),
          ),
          MediaItem(
            id: 'week_vid',
            sourceId: 'local_1',
            sourceType: MediaSourceType.local,
            relativePath: 'w.mp4',
            title: '本周影片',
            uri: '/storage/emulated/0/w.mp4',
            durationMs: 600000,
            playCount: 1,
            completionRate: 1.0,
            lastPlayedAt: DateTime(2026, 12, 16, 12, 0),
          ),
          MediaItem(
            id: 'month_vid',
            sourceId: 'local_1',
            sourceType: MediaSourceType.local,
            relativePath: 'm.mp4',
            title: '本月影片',
            uri: '/storage/emulated/0/m.mp4',
            durationMs: 600000,
            playCount: 1,
            completionRate: 1.0,
            lastPlayedAt: DateTime(2026, 12, 3, 12, 0),
          ),
          MediaItem(
            id: 'year_vid',
            sourceId: 'local_1',
            sourceType: MediaSourceType.local,
            relativePath: 'y.mp4',
            title: '今年影片',
            uri: '/storage/emulated/0/y.mp4',
            durationMs: 600000,
            playCount: 1,
            completionRate: 1.0,
            lastPlayedAt: DateTime(2026, 6, 1, 12, 0),
          ),
          MediaItem(
            id: 'old_vid',
            sourceId: 'local_1',
            sourceType: MediaSourceType.local,
            relativePath: 'o.mp4',
            title: '去年影片',
            uri: '/storage/emulated/0/o.mp4',
            durationMs: 600000,
            playCount: 1,
            completionRate: 1.0,
            lastPlayedAt: DateTime(2025, 11, 1, 12, 0),
          ),
        ]);

        final container = ProviderContainer(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            videoEngineProvider.overrideWithValue(_NoopVideoEngine()),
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
              home: ViewingStatsPage(clock: () => fixedNow),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // All: all 5 videos visible
        expect(find.text('去年影片'), findsOneWidget);
        expect(find.text('今日影片'), findsOneWidget);

        // Day
        await tester.tap(find.byKey(const Key('stats_period_day')));
        await tester.pumpAndSettle();
        expect(find.text('今日影片'), findsOneWidget);
        expect(find.text('本周影片'), findsNothing);
        expect(find.text('本月影片'), findsNothing);

        // Week
        await tester.tap(find.byKey(const Key('stats_period_week')));
        await tester.pumpAndSettle();
        expect(find.text('今日影片'), findsOneWidget);
        expect(find.text('本周影片'), findsOneWidget);
        expect(find.text('本月影片'), findsNothing);

        // Month
        await tester.tap(find.byKey(const Key('stats_period_month')));
        await tester.pumpAndSettle();
        expect(find.text('本月影片'), findsOneWidget);
        expect(find.text('今年影片'), findsNothing);

        // Year
        await tester.tap(find.byKey(const Key('stats_period_year')));
        await tester.pumpAndSettle();
        expect(find.text('今年影片'), findsOneWidget);
        expect(find.text('去年影片'), findsNothing);
      },
    );
  });
}
