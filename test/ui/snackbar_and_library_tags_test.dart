import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/player/video_engine.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/core/theme/app_themes.dart';
import 'package:aix_player/core/thumbnails/thumbnail_service.dart';
import 'package:aix_player/core/ui/quick_snackbar.dart';
import 'package:aix_player/features/library/library_page.dart';

class _NoopVideoPlayerHandle implements VideoPlayerHandle {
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
  Future<Uint8List?> screenshot() async => null;
  @override
  Future<void> dispose() async {}
}

class _NoopVideoEngine implements VideoEngine {
  @override
  Future<VideoPlayerHandle> createPlayer() async => _NoopVideoPlayerHandle();
}

class _NoopThumbnailService extends ThumbnailService {
  _NoopThumbnailService() : super(engine: _NoopVideoEngine());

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

Widget _buildSnackHarness({bool accessibleNavigation = false}) {
  return MaterialApp(
    home: MediaQuery(
      data: MediaQueryData(accessibleNavigation: accessibleNavigation),
      child: Scaffold(
        body: Builder(
          builder: (context) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: () {
                    showQuickFeedbackSnackBar(
                      ScaffoldMessenger.of(context),
                      message: '已标记不感兴趣',
                      action: SnackBarAction(
                        label: '撤销',
                        onPressed: () {},
                      ),
                    );
                  },
                  child: const Text('触发不感兴趣'),
                ),
                ElevatedButton(
                  onPressed: () {
                    showQuickFeedbackSnackBar(
                      ScaffoldMessenger.of(context),
                      message: '已移入待清理箱：demo_video.mp4',
                      action: SnackBarAction(
                        label: '撤销',
                        onPressed: () {},
                      ),
                    );
                  },
                  child: const Text('触发待清理箱'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  group('showQuickFeedbackSnackBar auto-dismiss', () {
    testWidgets(
      'dismisses snackbars with undo action after 1s in normal mode',
      (WidgetTester tester) async {
        await tester.pumpWidget(_buildSnackHarness());

        await tester.tap(find.text('触发不感兴趣'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.text('已标记不感兴趣'), findsOneWidget);

        await tester.pump(kQuickUndoDuration);
        await tester.pumpAndSettle();
        expect(find.byType(SnackBar), findsNothing);

        await tester.tap(find.text('触发待清理箱'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.text('已移入待清理箱：demo_video.mp4'), findsOneWidget);

        await tester.pump(kQuickUndoDuration);
        await tester.pumpAndSettle();
        expect(find.byType(SnackBar), findsNothing);
      },
    );

    testWidgets(
      'dismisses snackbars with undo action after 1s even with accessibleNavigation=true',
      (WidgetTester tester) async {
        await tester.pumpWidget(_buildSnackHarness(accessibleNavigation: true));

        await tester.tap(find.text('触发不感兴趣'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(SnackBar), findsOneWidget);

        await tester.pump(kQuickUndoDuration);
        await tester.pumpAndSettle();
        expect(find.byType(SnackBar), findsNothing);
      },
    );
  });

  testWidgets(
    'LibraryPage renders tag filter on a dedicated row below status pills and filters by tag',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final repo = InMemoryMediaStatsRepository();
      await repo.upsertSource(
        SourceConfig(
          id: 'local_1',
          name: 'DCIM',
          type: MediaSourceType.local,
          rootPath: '/storage/emulated/0/DCIM',
          createdAt: DateTime(2026, 12, 1),
        ),
      );
      await repo.upsertDiscoveredItems(const [
        MediaItem(
          id: 'vid_1',
          sourceId: 'local_1',
          sourceType: MediaSourceType.local,
          relativePath: 'a.mp4',
          title: '山顶日出',
          uri: 'file:///a.mp4',
          sizeBytes: 12 * 1024 * 1024,
          tags: ['风景', '旅行'],
        ),
        MediaItem(
          id: 'vid_2',
          sourceId: 'local_1',
          sourceType: MediaSourceType.local,
          relativePath: 'b.mp4',
          title: '办公室记录',
          uri: 'file:///b.mp4',
          sizeBytes: 8 * 1024 * 1024,
          tags: ['日常'],
        ),
      ]);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
          ],
          child: MaterialApp(
            theme: buildAppTheme(AppThemePreset.auroraTeal),
            locale: const Locale('zh'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const LibraryPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final statusRowFinder = find.byKey(const Key('library_status_filter_row'));
      final tagRowFinder = find.byKey(const Key('library_tag_filter_row'));
      final tagButtonFinder = find.byKey(const Key('library_tag_filter_button'));

      expect(statusRowFinder, findsOneWidget);
      expect(tagRowFinder, findsOneWidget);
      expect(tagButtonFinder, findsOneWidget);

      final statusRect = tester.getRect(statusRowFinder);
      final tagRect = tester.getRect(tagRowFinder);
      expect(tagRect.top, greaterThanOrEqualTo(statusRect.bottom - 0.5));

      expect(find.text('山顶日出'), findsOneWidget);
      expect(find.text('办公室记录'), findsOneWidget);

      // Inline #tag chips were removed from the filter row; tags live in the sheet.
      expect(
        find.descendant(of: tagRowFinder, matching: find.text('#风景')),
        findsNothing,
      );

      await tester.tap(tagButtonFinder);
      await tester.pumpAndSettle();
      expect(find.text('分类与标签筛选'), findsOneWidget);
      final sheetFinder = find.byType(BottomSheet);
      expect(
        find.descendant(of: sheetFinder, matching: find.text('#风景')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: sheetFinder, matching: find.text('#旅行')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: sheetFinder, matching: find.text('#日常')),
        findsOneWidget,
      );

      await tester.tap(
        find.descendant(of: sheetFinder, matching: find.text('#风景')),
      );
      await tester.pumpAndSettle();

      // Dismiss bottom sheet, confirm filter applied, then reset and test search bar.
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();
      expect(find.text('山顶日出'), findsOneWidget);
      expect(find.text('办公室记录'), findsNothing);

      // Clear tag filter via sheet so search bar test runs against all items.
      await tester.tap(tagButtonFinder);
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(of: find.byType(BottomSheet), matching: find.text('#风景')),
      );
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();

      final searchField = find.byKey(const Key('library_search_field'));
      expect(searchField, findsOneWidget);
      await tester.enterText(searchField, '山顶');
      await tester.pumpAndSettle();
      expect(find.text('山顶日出'), findsOneWidget);
      expect(find.text('办公室记录'), findsNothing);

      final clearBtn = find.byKey(const Key('library_search_clear_button'));
      expect(clearBtn, findsOneWidget);
      await tester.tap(clearBtn);
      await tester.pumpAndSettle();
      expect(find.text('山顶日出'), findsOneWidget);
    },
  );
}
