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
    test('free preset keeps 3 base themes and gates Pro suite capabilities', () {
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

        // Free base theme works
        await tester.tap(find.byKey(const Key('theme_tile_auroraTeal')));
        await tester.pumpAndSettle();
        expect(
          container.read(appPreferencesProvider).themePreset,
          AppThemePreset.auroraTeal,
        );

        // Pro theme shows dialog and does NOT change preset
        await tester.tap(find.byKey(const Key('theme_tile_obsidianGold')));
        await tester.pumpAndSettle();
        expect(find.textContaining('Pro 功能'), findsOneWidget);
        expect(
          container.read(appPreferencesProvider).themePreset,
          AppThemePreset.auroraTeal,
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
  });
}
