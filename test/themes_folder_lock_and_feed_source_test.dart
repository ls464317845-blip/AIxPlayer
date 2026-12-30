import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'package:aix_player/core/config/pro_features.dart';
import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/sources/native/local_folder_source.dart';
import 'package:aix_player/core/sources/native/local_media_bridge.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/core/theme/app_themes.dart';
import 'package:aix_player/core/thumbnails/thumbnail_service.dart';
import 'package:aix_player/features/feed/feed_controller.dart';
import 'package:aix_player/features/library/library_page.dart';
import 'package:aix_player/features/library/widgets/folder_browser_view.dart';
import 'package:aix_player/features/settings/settings_page.dart';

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

class _FakeFolderVisibilityService extends FolderVisibilityService {
  _FakeFolderVisibilityService({
    this.allFilesAccessGranted = true,
    this.grantOnRequest = true,
    this.hiddenScanResults = const {},
  });

  bool allFilesAccessGranted;
  final bool grantOnRequest;
  final Map<String, List<MediaItem>> hiddenScanResults;
  final List<({String path, bool hidden})> calls = [];
  int requestAllFilesAccessCount = 0;

  @override
  Future<bool> hasAllFilesAccess() async => allFilesAccessGranted;

  @override
  Future<bool> requestAllFilesAccess() async {
    requestAllFilesAccessCount++;
    if (grantOnRequest) {
      allFilesAccessGranted = true;
    }
    return allFilesAccessGranted;
  }

  @override
  Future<FolderVisibilityStatus> setFolderHiddenFromGallery({
    required String folderPath,
    required bool hidden,
  }) async {
    calls.add((path: folderPath, hidden: hidden));
    if (!allFilesAccessGranted) {
      return FolderVisibilityStatus(
        ok: false,
        errorCode: kNeedAllFilesAccessErrorCode,
        resolvedPath: folderPath,
        needsPermission: true,
        message: '首次隐藏文件夹需要开启「所有文件访问权限」。',
      );
    }
    return FolderVisibilityStatus(
      ok: true,
      resolvedPath: folderPath,
      message: hidden ? '已隐藏' : '已取消隐藏',
    );
  }

  @override
  Future<List<MediaItem>> scanHiddenFolderVideos({
    required String sourceId,
    required String folderPath,
  }) async {
    return hiddenScanResults[folderPath] ?? const [];
  }
}

void main() {
  group('10 curated themes (including 5 GitHub palettes)', () {
    test('exposes 10 presets with light/dark balance and valid ThemeData', () {
      expect(AppThemePreset.values.length, 10);
      expect(
        AppThemePreset.values,
        containsAll(const [
          AppThemePreset.catppuccinMocha,
          AppThemePreset.tokyoNight,
          AppThemePreset.nordFrost,
          AppThemePreset.rosePineDawn,
          AppThemePreset.everforestDark,
        ]),
      );

      expect(
        buildAppTheme(AppThemePreset.rosePineDawn).brightness,
        Brightness.light,
      );
      expect(
        buildAppTheme(AppThemePreset.catppuccinMocha).brightness,
        Brightness.dark,
      );
      expect(
        buildAppTheme(AppThemePreset.tokyoNight).brightness,
        Brightness.dark,
      );
      expect(
        buildAppTheme(AppThemePreset.nordFrost).brightness,
        Brightness.dark,
      );
      expect(
        buildAppTheme(AppThemePreset.everforestDark).brightness,
        Brightness.dark,
      );

      final zh = AppLocalizations(const Locale('zh', 'CN'));
      final en = AppLocalizations(const Locale('en', 'US'));
      final ja = AppLocalizations(const Locale('ja', 'JP'));
      final ko = AppLocalizations(const Locale('ko', 'KR'));

      for (final preset in AppThemePreset.values) {
        final theme = buildAppTheme(preset);
        final tokens = theme.extension<AppThemeTokens>();
        expect(tokens, isNotNull);
        expect(tokens!.preset, preset);
        expect(zh.themeName(preset), isNotEmpty);
        expect(en.themeName(preset), isNotEmpty);
        expect(ja.themeName(preset), isNotEmpty);
        expect(ko.themeName(preset), isNotEmpty);
      }
    });

    testWidgets(
      'SettingsPage displays new GitHub theme swatches and switches preset',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(420, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final container = ProviderContainer(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(
              InMemoryMediaStatsRepository(),
            ),
            thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: Consumer(
              builder: (ctx, ref, _) {
                final preset = ref.watch(appPreferencesProvider).themePreset;
                return MaterialApp(
                  theme: buildAppTheme(preset),
                  locale: const Locale('zh', 'CN'),
                  supportedLocales: AppLocalizations.supportedLocales,
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  home: const SettingsPage(),
                );
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        final themeList = find.byWidgetPredicate(
          (w) => w is ListView && w.scrollDirection == Axis.horizontal,
        );
        expect(themeList, findsOneWidget);

        final roseTile = find.byKey(const Key('theme_tile_rosePineDawn'));
        await tester.scrollUntilVisible(
          roseTile,
          160,
          scrollable: find.descendant(
            of: themeList,
            matching: find.byType(Scrollable),
          ),
        );
        await tester.pumpAndSettle();
        expect(roseTile, findsOneWidget);
        await tester.tap(roseTile);
        await tester.pumpAndSettle();

        expect(
          container.read(appPreferencesProvider).themePreset,
          AppThemePreset.rosePineDawn,
        );
      },
    );
  });

  group('Folder gallery lock (.nomedia) & hidden folder scanning', () {
    test(
      'creates/deletes .nomedia and still scans hidden folder videos with URI dedup',
      () async {
        final tempRoot = await Directory.systemTemp.createTemp('aix_hidden_');
        addTearDown(() async {
          if (await tempRoot.exists()) {
            await tempRoot.delete(recursive: true);
          }
        });

        final secretDir = Directory(p.join(tempRoot.path, 'PrivateClips'));
        await secretDir.create(recursive: true);
        final vid1 = File(p.join(secretDir.path, 'clip_one.mp4'));
        final vid2 = File(p.join(secretDir.path, 'sub', 'clip_two.mkv'));
        await vid1.writeAsBytes(const [0, 1, 2, 3]);
        await vid2.parent.create(recursive: true);
        await vid2.writeAsBytes(const [4, 5, 6, 7]);

        // Hide folder -> .nomedia created
        final hideRes = await LocalMediaBridge.setFolderHiddenFromGallery(
          folderPath: secretDir.path,
          hidden: true,
        );
        expect(hideRes.ok, isTrue);
        final nomediaFile = File(p.join(secretDir.path, '.nomedia'));
        expect(await nomediaFile.exists(), isTrue);

        // Hidden folder scan discovers both videos despite .nomedia
        final hiddenItems = await LocalMediaBridge.scanHiddenFolderVideos(
          sourceId: 'local_default',
          folderPath: secretDir.path,
        );
        expect(hiddenItems.length, 2);
        expect(
          hiddenItems.map((e) => e.title).toSet(),
          {'clip_one', 'clip_two'},
        );

        // LocalFolderSource merges hiddenFolderPaths and deduplicates by URI
        final source = LocalFolderSource(
          SourceConfig(
            id: 'local_custom',
            name: 'TempRoot',
            type: MediaSourceType.local,
            rootPath: tempRoot.path,
          ),
          hiddenFolderPaths: [secretDir.path],
        );
        final merged = await source.scanMedia();
        expect(merged.length, 2);
        expect(merged.map((e) => e.uri).toSet().length, 2);

        // Reveal folder -> .nomedia deleted
        final revealRes = await LocalMediaBridge.setFolderHiddenFromGallery(
          folderPath: secretDir.path,
          hidden: false,
        );
        expect(revealRes.ok, isTrue);
        expect(await nomediaFile.exists(), isFalse);
      },
    );

    test('resolveLocalFolderAbsolutePath resolves default and custom folders',
        () {
      const folder = FolderNodeEntry(
        name: 'Secret',
        path: 'DCIM/Secret',
        recursiveItems: [
          MediaItem(
            id: 'a1',
            sourceId: 'local_default',
            sourceType: MediaSourceType.local,
            relativePath: 'DCIM/Secret/sub/v1.mp4',
            title: 'v1',
            uri: '/storage/emulated/0/DCIM/Secret/sub/v1.mp4',
          ),
        ],
        directSubfolderNames: {'sub'},
      );
      expect(
        resolveLocalFolderAbsolutePath(folder, const []),
        '/storage/emulated/0/DCIM/Secret',
      );
    });

    testWidgets(
      'LibraryPage folder menu toggles hide-from-gallery lock badge and updates preferences',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(420, 820);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final repo = InMemoryMediaStatsRepository();
        await repo.upsertSource(
          SourceConfig(
            id: 'local_1',
            name: '本机媒体库',
            type: MediaSourceType.local,
            rootPath: kDefaultDeviceMediaRoot,
            createdAt: DateTime(2026, 12, 1),
          ),
        );
        await repo.upsertDiscoveredItems(const [
          MediaItem(
            id: 'v1',
            sourceId: 'local_1',
            sourceType: MediaSourceType.local,
            relativePath: 'Private/clip1.mp4',
            title: '私密视频1',
            uri: '/storage/emulated/0/Private/clip1.mp4',
            sizeBytes: 5 * 1024 * 1024,
          ),
        ]);

        final fakeVisibility = _FakeFolderVisibilityService();
        final container = ProviderContainer(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
            folderVisibilityServiceProvider.overrideWithValue(fakeVisibility),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
              theme: buildAppTheme(AppThemePreset.catppuccinMocha),
              locale: const Locale('zh', 'CN'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: const LibraryPage(scope: LibraryScope.local),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Private'), findsOneWidget);
        expect(find.byKey(const ValueKey('folder_lock_badge_Private')),
            findsNothing);

        // Open folder context menu and lock-hide
        await tester.tap(find.byKey(const ValueKey('folder_menu_Private')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('锁定隐藏（仅本 App 可见）'));
        await tester.pumpAndSettle();

        expect(fakeVisibility.calls.length, 1);
        expect(fakeVisibility.calls.first.path, '/storage/emulated/0/Private');
        expect(fakeVisibility.calls.first.hidden, isTrue);
        expect(
          container
              .read(appPreferencesProvider)
              .isFolderHidden('/storage/emulated/0/Private'),
          isTrue,
        );
        expect(
          find.byKey(const ValueKey('folder_lock_badge_Private')),
          findsOneWidget,
        );
        expect(find.text('仅本App可见'), findsOneWidget);

        // Unlock / restore gallery visibility
        await tester.tap(find.byKey(const ValueKey('folder_menu_Private')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('取消隐藏（恢复相册可见）'));
        await tester.pumpAndSettle();

        expect(fakeVisibility.calls.length, 2);
        expect(fakeVisibility.calls.last.hidden, isFalse);
        expect(
          container.read(appPreferencesProvider).hiddenFolderPaths,
          isEmpty,
        );
        expect(
          find.byKey(const ValueKey('folder_lock_badge_Private')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'LibraryPage hides folder-lock menu entry in Free release entitlement (Pro gate)',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(420, 820);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final repo = InMemoryMediaStatsRepository();
        await repo.upsertSource(
          const SourceConfig(
            id: 'local_1',
            name: '本机媒体库',
            type: MediaSourceType.local,
            rootPath: kDefaultDeviceMediaRoot,
          ),
        );
        await repo.upsertDiscoveredItems(const [
          MediaItem(
            id: 'v1',
            sourceId: 'local_1',
            sourceType: MediaSourceType.local,
            relativePath: 'Private/clip1.mp4',
            title: '私密视频1',
            uri: '/storage/emulated/0/Private/clip1.mp4',
          ),
        ]);

        final container = ProviderContainer(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
            proEntitlementProvider.overrideWithValue(
              const ProEntitlement.free(),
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

        expect(find.text('Private'), findsOneWidget);
        await tester.tap(find.byKey(const ValueKey('folder_menu_Private')));
        await tester.pumpAndSettle();

        expect(find.text('打开文件夹'), findsOneWidget);
        expect(find.text('上传文件夹到 NAS'), findsOneWidget);
        expect(find.text('锁定隐藏（仅本 App 可见）'), findsOneWidget);
        expect(find.text('PRO'), findsNWidgets(2));

        await tester.tap(find.text('锁定隐藏（仅本 App 可见）'));
        await tester.pumpAndSettle();

        expect(find.text('锁定隐藏文件夹（Pro 功能）'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('folder_lock_badge_Private')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'LibraryPage prompts for All Files Access once and auto-continues hiding folder after user grants it',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(420, 820);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final repo = InMemoryMediaStatsRepository();
        await repo.upsertSource(
          SourceConfig(
            id: 'local_1',
            name: '本机媒体库',
            type: MediaSourceType.local,
            rootPath: kDefaultDeviceMediaRoot,
          ),
        );
        await repo.upsertDiscoveredItems(const [
          MediaItem(
            id: 'v1',
            sourceId: 'local_1',
            sourceType: MediaSourceType.local,
            relativePath: 'Movies/Instagram/v1.mp4',
            title: 'v1',
            uri: '/storage/emulated/0/Movies/Instagram/v1.mp4',
          ),
        ]);

        final gatedVisibility = _FakeFolderVisibilityService(
          allFilesAccessGranted: false,
          grantOnRequest: true,
        );
        final container = ProviderContainer(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            thumbnailServiceProvider
                .overrideWithValue(_NoopThumbnailService()),
            folderVisibilityServiceProvider.overrideWithValue(gatedVisibility),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
              theme: buildAppTheme(AppThemePreset.tokyoNight),
              locale: const Locale('zh', 'CN'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: const LibraryPage(scope: LibraryScope.local),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('folder_menu_Movies')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('锁定隐藏（仅本 App 可见）'));
        await tester.pumpAndSettle();

        expect(find.text('开启「所有文件访问权限」'), findsOneWidget);
        expect(find.textContaining('仅需开启一次'), findsOneWidget);
        expect(find.text('去开启'), findsOneWidget);

        // User taps "去开启", grants permission, and hiding automatically completes!
        await tester.tap(find.text('去开启'));
        await tester.pumpAndSettle();

        expect(gatedVisibility.requestAllFilesAccessCount, 1);
        expect(gatedVisibility.calls.length, 1);
        expect(gatedVisibility.calls.first.path, '/storage/emulated/0/Movies');
        expect(gatedVisibility.calls.first.hidden, isTrue);
        expect(
          container
              .read(appPreferencesProvider)
              .isFolderHidden('/storage/emulated/0/Movies'),
          isTrue,
        );
        expect(
          find.byKey(const ValueKey('folder_lock_badge_Movies')),
          findsOneWidget,
        );
      },
    );

    test(
      'FeedController.scanDefaultLocalMedia merges hiddenFolderPaths videos and deduplicates by URI',
      () async {
        final repo = InMemoryMediaStatsRepository();
        const hiddenPath = '/storage/emulated/0/PrivateVault';
        const hiddenClip = MediaItem(
          id: 'hidden_1',
          sourceId: kDefaultDeviceMediaSourceId,
          sourceType: MediaSourceType.local,
          relativePath: 'PrivateVault/secret.mp4',
          title: 'secret',
          uri: '/storage/emulated/0/PrivateVault/secret.mp4',
          sizeBytes: 1024,
        );
        final fakeVisibility = _FakeFolderVisibilityService(
          hiddenScanResults: {
            hiddenPath: const [hiddenClip, hiddenClip],
          },
        );
        final container = ProviderContainer(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            folderVisibilityServiceProvider.overrideWithValue(fakeVisibility),
            initialAppPreferencesProvider.overrideWithValue(
              const AppPreferences(hiddenFolderPaths: [hiddenPath]),
            ),
          ],
        );
        addTearDown(container.dispose);

        final count = await container
            .read(feedControllerProvider.notifier)
            .scanDefaultLocalMedia(force: true);
        expect(count, greaterThanOrEqualTo(1));
        final saved = await repo.queryLibrary();
        expect(
          saved.where((e) => e.uri == hiddenClip.uri).length,
          1,
        );
      },
    );
  });

  group('Feed content source filtering & settings configuration', () {
    const sampleItems = [
      MediaItem(
        id: 'loc_1',
        sourceId: 'src_local_a',
        sourceType: MediaSourceType.local,
        relativePath: 'a.mp4',
        title: 'Local A',
        uri: '/storage/emulated/0/a.mp4',
      ),
      MediaItem(
        id: 'loc_2',
        sourceId: 'src_local_b',
        sourceType: MediaSourceType.local,
        relativePath: 'b.mp4',
        title: 'Local B',
        uri: '/storage/emulated/0/b.mp4',
      ),
      MediaItem(
        id: 'smb_1',
        sourceId: 'src_smb_1',
        sourceType: MediaSourceType.smb,
        relativePath: 'c.mp4',
        title: 'SMB C',
        uri: 'smb://nas/c.mp4',
      ),
      MediaItem(
        id: 'dav_1',
        sourceId: 'src_webdav_1',
        sourceType: MediaSourceType.webdav,
        relativePath: 'd.mp4',
        title: 'WebDAV D',
        uri: 'https://dav.example.com/d.mp4',
      ),
    ];

    test('filterItemsForFeedSource filters all/local/network/custom accurately',
        () {
      expect(
        filterItemsForFeedSource(
          sampleItems,
          mode: FeedSourceMode.all,
          selectedSourceIds: const [],
        ).length,
        4,
      );
      expect(
        filterItemsForFeedSource(
          sampleItems,
          mode: FeedSourceMode.localOnly,
          selectedSourceIds: const [],
        ).map((e) => e.id).toList(),
        ['loc_1', 'loc_2'],
      );
      expect(
        filterItemsForFeedSource(
          sampleItems,
          mode: FeedSourceMode.networkOnly,
          selectedSourceIds: const [],
        ).map((e) => e.id).toList(),
        ['smb_1', 'dav_1'],
      );
      expect(
        filterItemsForFeedSource(
          sampleItems,
          mode: FeedSourceMode.customSources,
          selectedSourceIds: const ['src_local_b', 'src_webdav_1'],
        ).map((e) => e.id).toList(),
        ['loc_2', 'dav_1'],
      );
      expect(
        filterItemsForFeedSource(
          sampleItems,
          mode: FeedSourceMode.customSources,
          selectedSourceIds: const [],
        ),
        isEmpty,
      );
    });

    test('FeedController.reloadFromRepository honors FeedSourceMode changes',
        () async {
      final repo = InMemoryMediaStatsRepository();
      await repo.upsertDiscoveredItems(sampleItems);

      final container = ProviderContainer(
        overrides: [
          mediaStatsRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);

      // Default: all
      await container
          .read(feedControllerProvider.notifier)
          .reloadFromRepository();
      expect(container.read(feedControllerProvider).items.length, 4);

      // Switch to localOnly
      container
          .read(appPreferencesProvider.notifier)
          .setFeedSourceMode(FeedSourceMode.localOnly);
      await container
          .read(feedControllerProvider.notifier)
          .reloadFromRepository();
      expect(
        container.read(feedControllerProvider).items.map((e) => e.id).toSet(),
        {'loc_1', 'loc_2'},
      );

      // Switch to networkOnly
      container
          .read(appPreferencesProvider.notifier)
          .setFeedSourceMode(FeedSourceMode.networkOnly);
      await container
          .read(feedControllerProvider.notifier)
          .reloadFromRepository();
      expect(
        container.read(feedControllerProvider).items.map((e) => e.id).toSet(),
        {'smb_1', 'dav_1'},
      );

      // Switch to customSources
      container
          .read(appPreferencesProvider.notifier)
          .setFeedSourceMode(FeedSourceMode.customSources);
      container
          .read(appPreferencesProvider.notifier)
          .setFeedSelectedSourceIds(const ['src_smb_1']);
      await container
          .read(feedControllerProvider.notifier)
          .reloadFromRepository();
      expect(
        container.read(feedControllerProvider).items.map((e) => e.id).toList(),
        ['smb_1'],
      );
    });

    testWidgets(
      'SettingsPage lets user pick Feed content source mode and custom sources',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(420, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final repo = InMemoryMediaStatsRepository();
        await repo.upsertSource(
          const SourceConfig(
            id: 'src_local_a',
            name: '相机目录',
            type: MediaSourceType.local,
            rootPath: '/storage/emulated/0/DCIM',
          ),
        );
        await repo.upsertSource(
          const SourceConfig(
            id: 'src_smb_1',
            name: '客厅 NAS',
            type: MediaSourceType.smb,
            host: '192.168.1.10',
            shareName: 'media',
            rootPath: '/',
          ),
        );
        await repo.upsertDiscoveredItems(sampleItems);

        final container = ProviderContainer(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
              theme: buildAppTheme(AppThemePreset.nordFrost),
              locale: const Locale('zh', 'CN'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: const SettingsPage(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final feedSourceEntry =
            find.byKey(const Key('settings_feed_source_entry'));
        await tester.scrollUntilVisible(
          feedSourceEntry,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(feedSourceEntry);
        await tester.pumpAndSettle();

        expect(find.text('刷片内容来源'), findsWidgets);

        await tester.tap(find.byKey(const Key('feed_source_mode_networkOnly')));
        await tester.pumpAndSettle();
        expect(
          container.read(appPreferencesProvider).feedSourceMode,
          FeedSourceMode.networkOnly,
        );

        await tester
            .tap(find.byKey(const Key('feed_source_mode_customSources')));
        await tester.pumpAndSettle();
        expect(
          container.read(appPreferencesProvider).feedSourceMode,
          FeedSourceMode.customSources,
        );
        // Auto-selects all sources initially when switching to customSources with empty selection
        expect(
          container.read(appPreferencesProvider).feedSelectedSourceIds.toSet(),
          {'src_local_a', 'src_smb_1'},
        );

        // Uncheck src_local_a so only src_smb_1 remains
        await tester.tap(find.byKey(const Key('feed_custom_source_src_local_a')));
        await tester.pumpAndSettle();
        expect(
          container.read(appPreferencesProvider).feedSelectedSourceIds,
          ['src_smb_1'],
        );
      },
    );
  });
}
