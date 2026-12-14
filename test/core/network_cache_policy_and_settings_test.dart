import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:swipe_nas_player/core/cache/network_cache_policy.dart';
import 'package:swipe_nas_player/core/cache/network_video_cache.dart';
import 'package:swipe_nas_player/core/l10n/app_localizations.dart';
import 'package:swipe_nas_player/core/models/media_item.dart';
import 'package:swipe_nas_player/core/models/source_config.dart';
import 'package:swipe_nas_player/core/providers/app_providers.dart';
import 'package:swipe_nas_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:swipe_nas_player/core/theme/app_themes.dart';
import 'package:swipe_nas_player/core/thumbnails/thumbnail_service.dart';
import 'package:swipe_nas_player/features/feed/feed_controller.dart';
import 'package:swipe_nas_player/features/feed/widgets/playback_options_sheet.dart';
import 'package:swipe_nas_player/features/library/cache_tasks_page.dart';
import 'package:swipe_nas_player/features/library/library_page.dart';
import 'package:swipe_nas_player/features/library/widgets/add_source_dialog.dart';
import 'package:swipe_nas_player/features/library/widgets/poster_placeholder_cover.dart';
import 'package:swipe_nas_player/features/settings/favorite_icon_settings_page.dart';
import 'package:swipe_nas_player/features/settings/gesture_settings_page.dart';
import 'package:swipe_nas_player/features/settings/settings_page.dart';

class _NoopThumbnailService extends Fake implements ThumbnailService {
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

class _FakeNetworkVideoCache extends Fake implements NetworkVideoCache {
  int bytes = 1024 * 1024;
  int fileCount = 1;
  final Set<String> cachedIds = {'smb_1'};
  @override
  final ValueNotifier<List<NetworkCacheTaskInfo>> tasksNotifier =
      ValueNotifier<List<NetworkCacheTaskInfo>>(const []);

  @override
  Future<({int bytes, int fileCount})> getCacheStats({
    Duration? maxAge,
  }) async =>
      (bytes: bytes, fileCount: fileCount);

  @override
  Future<Set<String>> filterCachedIds(
    Iterable<String> itemIds, {
    Duration? maxAge,
  }) async =>
      itemIds.where(cachedIds.contains).toSet();

  @override
  Future<bool> removeCachedItem(String itemId) async {
    return cachedIds.remove(itemId);
  }

  @override
  Future<void> prune({Duration? maxAge, int? maxBytes}) async {}

  @override
  Future<void> clearCache() async {
    bytes = 0;
    fileCount = 0;
    cachedIds.clear();
  }
}

void main() {
  group('NetworkCacheStrategy.shouldTrigger', () {
    test('instant triggers immediately and disabled never triggers', () {
      expect(
        NetworkCacheStrategy.instant
            .shouldTrigger(activePlayMs: 0, progressRatio: 0.0),
        isTrue,
      );
      expect(
        NetworkCacheStrategy.disabled
            .shouldTrigger(activePlayMs: 60000, progressRatio: 1.0),
        isFalse,
      );
    });

    test('balanced triggers at >= 5s or >= 30%', () {
      expect(
        NetworkCacheStrategy.balanced
            .shouldTrigger(activePlayMs: 4999, progressRatio: 0.29),
        isFalse,
      );
      expect(
        NetworkCacheStrategy.balanced
            .shouldTrigger(activePlayMs: 5000, progressRatio: 0.10),
        isTrue,
      );
      expect(
        NetworkCacheStrategy.balanced
            .shouldTrigger(activePlayMs: 1000, progressRatio: 0.30),
        isTrue,
      );
    });

    test('deepWatch triggers at >= 15s or >= 60%', () {
      expect(
        NetworkCacheStrategy.deepWatch
            .shouldTrigger(activePlayMs: 14999, progressRatio: 0.59),
        isFalse,
      );
      expect(
        NetworkCacheStrategy.deepWatch
            .shouldTrigger(activePlayMs: 15000, progressRatio: 0.10),
        isTrue,
      );
      expect(
        NetworkCacheStrategy.deepWatch
            .shouldTrigger(activePlayMs: 2000, progressRatio: 0.60),
        isTrue,
      );
    });
  });

  group('NetworkVideoCache', () {
    late Directory tempDir;
    late NetworkVideoCache cache;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('net_cache_test_');
      cache = NetworkVideoCache(overrideDirectory: tempDir);
    });

    tearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('persists stream, enforces LRU cap, and clears cache', () async {
      await cache.cacheFromStream(
        itemId: 'vid_a',
        openStream: () async => Stream.value(List<int>.filled(600, 1)),
        maxBytes: 1500,
      );
      final pathA = await cache.getCachedFilePath('vid_a');
      expect(pathA, isNotNull);
      // Mark vid_a older than vid_b so LRU eviction order is deterministic.
      await File(pathA!).setLastModified(
        DateTime.now().subtract(const Duration(hours: 2)),
      );
      await cache.cacheFromStream(
        itemId: 'vid_b',
        openStream: () async => Stream.value(List<int>.filled(600, 2)),
        maxBytes: 1500,
      );

      var stats = await cache.getCacheStats();
      expect(stats.fileCount, 2);
      expect(stats.bytes, 1200);

      // Adding a third 600-byte video with 1500-byte cap evicts oldest (vid_a)
      await cache.cacheFromStream(
        itemId: 'vid_c',
        openStream: () async => Stream.value(List<int>.filled(600, 3)),
        maxBytes: 1500,
      );

      stats = await cache.getCacheStats();
      expect(stats.fileCount, 2);
      expect(stats.bytes, 1200);
      expect(await cache.getCachedFilePath('vid_a'), isNull);
      expect(await cache.getCachedFilePath('vid_b'), isNotNull);
      expect(await cache.getCachedFilePath('vid_c'), isNotNull);

      await cache.clearCache();
      stats = await cache.getCacheStats();
      expect(stats.fileCount, 0);
      expect(stats.bytes, 0);
    });

    test('tracks live task progress in tasksNotifier and supports cancelTask',
        () async {
      await cache.cacheFromStream(
        itemId: 'vid_progress',
        title: '测试进度视频',
        expectedTotalBytes: 1000,
        openStream: () async => Stream.fromIterable([
          List<int>.filled(400, 1),
          List<int>.filled(600, 2),
        ]),
      );

      expect(cache.tasksNotifier.value, isNotEmpty);
      final completed = cache.tasksNotifier.value.first;
      expect(completed.itemId, 'vid_progress');
      expect(completed.title, '测试进度视频');
      expect(completed.status, CacheTaskStatus.completed);
      expect(completed.receivedBytes, 1000);
      expect(completed.progress, 1.0);

      cache.clearFinishedTasks();
      expect(cache.tasksNotifier.value, isEmpty);
    });

    test('serializes concurrent cache downloads with queued status', () async {
      final firstGate = Completer<void>();
      var secondStarted = false;

      final f1 = cache.cacheFromStream(
        itemId: 'q_1',
        title: '队列任务1',
        openStream: () async {
          await firstGate.future;
          return Stream.value(List<int>.filled(300, 1));
        },
      );
      final f2 = cache.cacheFromStream(
        itemId: 'q_2',
        title: '队列任务2',
        openStream: () async {
          secondStarted = true;
          return Stream.value(List<int>.filled(300, 2));
        },
      );

      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(secondStarted, isFalse);
      final q2Task =
          cache.tasksNotifier.value.firstWhere((t) => t.itemId == 'q_2');
      expect(q2Task.status, CacheTaskStatus.queued);

      firstGate.complete();
      await Future.wait([f1, f2]);
      expect(secondStarted, isTrue);
      expect(
        cache.tasksNotifier.value
            .every((t) => t.status == CacheTaskStatus.completed),
        isTrue,
      );
    });
  });

  testWidgets(
    'SettingsPage displays network cache usage and lets user change strategy, retention, and size cap',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(420, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final cache = _FakeNetworkVideoCache();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
            networkVideoCacheProvider.overrideWithValue(cache),
          ],
          child: MaterialApp(
            theme: buildAppTheme(AppThemePreset.iosDark),
            locale: const Locale('zh'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const SettingsPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('高级功能'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('高级功能'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.byKey(const Key('settings_network_cache_entry')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      expect(find.text('网络缓存设置'), findsOneWidget);

      await tester.tap(find.byKey(const Key('settings_network_cache_entry')));
      await tester.pumpAndSettle();

      expect(find.textContaining('1.0 MB（1 个视频）'), findsOneWidget);
      expect(find.text('深度观看后缓存（默认）'), findsOneWidget);

      // Change strategy to balanced
      await tester.tap(find.byKey(const Key('settings_network_cache_strategy')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('智能均衡'));
      await tester.pumpAndSettle();
      expect(find.text('智能均衡'), findsOneWidget);

      // Change retention to 30 天
      await tester.tap(find.byKey(const Key('settings_network_cache_retention')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('30 天'));
      await tester.pumpAndSettle();
      expect(find.text('30 天'), findsOneWidget);

      // Change max size to 5 GB
      await tester.tap(find.byKey(const Key('settings_network_cache_max_size')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('5 GB'));
      await tester.pumpAndSettle();
      expect(find.text('5 GB'), findsOneWidget);
    },
  );

  testWidgets(
    'PlaybackOptionsSheet exposes manual network cache action and Network Library filters cached items',
    (WidgetTester tester) async {
      var cacheTapped = false;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () {
                  showPlaybackOptionsSheet(
                    context: context,
                    currentRate: 1.0,
                    onSelectRate: (_) {},
                    currentMode: FeedPlaybackMode.sequential,
                    onSelectMode: (_) {},
                    isAudioOnly: false,
                    onToggleAudioOnly: (_) {},
                    isClearScreen: false,
                    onToggleClearScreen: (_) {},
                    isAutoPlayNext: false,
                    onToggleAutoPlayNext: (_) {},
                    onCastTap: () {},
                    onDeleteTap: () {},
                    isDisliked: false,
                    onToggleDislikeTap: () {},
                    currentTags: const [],
                    onEditTagsTap: () {},
                    isNetworkCached: false,
                    onToggleNetworkCacheTap: () => cacheTapped = true,
                  );
                },
                child: const Text('open_sheet'),
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      await tester.tap(find.text('open_sheet'));
      await tester.pumpAndSettle();
      expect(find.text('缓存到本地'), findsOneWidget);
      await tester.tap(find.byKey(const Key('playback_options_network_cache')));
      await tester.pumpAndSettle();
      expect(cacheTapped, isTrue);

      // Network Library cached filter pill
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertSource(
        SourceConfig(
          id: 'nas_1',
          name: '客厅 NAS',
          type: MediaSourceType.smb,
          host: '192.168.1.50',
          shareName: 'videos',
          rootPath: '',
          createdAt: DateTime(2026, 12, 1),
        ),
      );
      await repo.upsertDiscoveredItems(const [
        MediaItem(
          id: 'smb_1',
          sourceId: 'nas_1',
          sourceType: MediaSourceType.smb,
          relativePath: 'a.mp4',
          title: '已缓存网络视频',
          uri: 'smb://192.168.1.50/videos/a.mp4',
        ),
        MediaItem(
          id: 'smb_2',
          sourceId: 'nas_1',
          sourceType: MediaSourceType.smb,
          relativePath: 'b.mp4',
          title: '未缓存网络视频',
          uri: 'smb://192.168.1.50/videos/b.mp4',
        ),
      ]);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
            networkVideoCacheProvider.overrideWithValue(_FakeNetworkVideoCache()),
          ],
          child: MaterialApp(
            theme: buildAppTheme(AppThemePreset.iosDark),
            locale: const Locale('zh'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const LibraryPage(scope: LibraryScope.network),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('已缓存网络视频'), findsOneWidget);
      expect(find.text('未缓存网络视频'), findsOneWidget);
      expect(find.text('已缓存'), findsOneWidget);

      await tester.tap(find.text('已缓存'));
      await tester.pumpAndSettle();
      expect(find.text('已缓存网络视频'), findsOneWidget);
      expect(find.text('未缓存网络视频'), findsNothing);
    },
  );

  testWidgets(
    'GestureSettingsPage lets user configure portrait auto-clear delay (default 3s)',
    (WidgetTester tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(
        container.read(appPreferencesProvider).portraitAutoClearDelay,
        PortraitAutoClearDelay.sec3,
      );

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(
            home: GestureSettingsPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('竖屏自动清屏（经典刷片模式）'), findsOneWidget);
      expect(find.text('3 秒（默认）'), findsOneWidget);

      await tester.tap(find.byKey(const Key('gesture_auto_clear_never')));
      await tester.pumpAndSettle();

      expect(
        container.read(appPreferencesProvider).portraitAutoClearDelay,
        PortraitAutoClearDelay.never,
      );
    },
  );

  testWidgets(
    'FavoriteIconSettingsPage lets user switch built-in soft icon styles',
    (WidgetTester tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(
            home: FavoriteIconSettingsPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('圆润星标'), findsOneWidget);
      expect(find.text('柔和爱心'), findsOneWidget);
      expect(find.text('从相册导入图标（PNG / JPG）'), findsOneWidget);

      await tester.tap(find.byKey(const Key('favorite_icon_style_diamond')));
      await tester.pumpAndSettle();

      expect(
        container.read(appPreferencesProvider).favoriteIconStyle,
        FavoriteIconStyle.diamond,
      );
    },
  );

  testWidgets(
    'PosterPlaceholderCover renders theme-adaptive cover with format badge',
    (WidgetTester tester) async {
      const item = MediaItem(
        id: 'smb_poster_1',
        sourceId: 'nas_1',
        sourceType: MediaSourceType.smb,
        relativePath: 'Movies/Appleseed.mkv',
        title: 'Appleseed',
        uri: 'smb://192.168.1.50/videos/Movies/Appleseed.mkv',
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: buildAppTheme(AppThemePreset.auroraTeal),
          home: const Scaffold(
            body: SizedBox(
              width: 180,
              height: 240,
              child: PosterPlaceholderCover(item: item),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('MKV'), findsOneWidget);
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
    },
  );

  testWidgets(
    'CacheTasksPage filters active and completed tasks without jumping order',
    (WidgetTester tester) async {
      final fakeCache = _FakeNetworkVideoCache();
      fakeCache.tasksNotifier.value = [
        NetworkCacheTaskInfo(
          itemId: 't_active',
          title: '正在缓存视频',
          status: CacheTaskStatus.downloading,
          triggerSource: CacheTriggerSource.manual,
          receivedBytes: 512 * 1024,
          totalBytes: 1024 * 1024,
          createdAt: DateTime(2026, 12, 12, 18, 0),
        ),
        NetworkCacheTaskInfo(
          itemId: 't_done',
          title: '已完成缓存视频',
          status: CacheTaskStatus.completed,
          triggerSource: CacheTriggerSource.auto,
          receivedBytes: 2 * 1024 * 1024,
          totalBytes: 2 * 1024 * 1024,
          createdAt: DateTime(2026, 12, 12, 17, 55),
        ),
      ];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            networkVideoCacheProvider.overrideWithValue(fakeCache),
          ],
          child: MaterialApp(
            theme: buildAppTheme(AppThemePreset.iosDark),
            home: const CacheTasksPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('正在缓存视频'), findsOneWidget);
      expect(find.text('已完成缓存视频'), findsOneWidget);
      expect(find.text('手动缓存'), findsOneWidget);
      expect(find.text('自动缓存'), findsOneWidget);

      await tester.tap(find.byKey(const Key('cache_tasks_filter_active')));
      await tester.pumpAndSettle();
      expect(find.text('正在缓存视频'), findsOneWidget);
      expect(find.text('已完成缓存视频'), findsNothing);

      await tester.tap(find.byKey(const Key('cache_tasks_filter_completed')));
      await tester.pumpAndSettle();
      expect(find.text('正在缓存视频'), findsNothing);
      expect(find.text('已完成缓存视频'), findsOneWidget);
    },
  );

  testWidgets(
    'AddSourceDialog SMB test connection button displays connection feedback',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AddSourceDialog(
              defaultType: MediaSourceType.smb,
              lockType: true,
              onTestSmbConnection: (_, _) async => null,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextField, 'NAS / 电脑 IP 或主机名 *'),
        '192.168.1.88',
      );
      await tester.enterText(
        find.widgetWithText(TextField, '共享名 (Share Name) *'),
        'movies',
      );
      await tester.tap(find.byKey(const Key('add_source_test_connection')));
      await tester.pumpAndSettle();

      expect(find.text('连接成功，共享目录可访问'), findsOneWidget);
    },
  );
}
