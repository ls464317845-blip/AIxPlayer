import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/core/theme/app_themes.dart';
import 'package:aix_player/core/thumbnails/thumbnail_service.dart';
import 'package:aix_player/features/feed/feed_controller.dart';
import 'package:aix_player/features/library/library_page.dart';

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

class _DynamicHiddenFolderVisibilityService extends FolderVisibilityService {
  _DynamicHiddenFolderVisibilityService(this.itemsByFolder);

  final Map<String, List<MediaItem>> itemsByFolder;

  @override
  Future<List<MediaItem>> scanHiddenFolderVideos({
    required String sourceId,
    required String folderPath,
  }) async {
    return itemsByFolder[folderPath] ?? const [];
  }
}

void main() {
  group('Incremental local & Telegram folder sync', () {
    test(
      'syncLocalMediaIncremental discovers newly added Telegram hidden videos and bumps revision',
      () async {
        const telegramDir = '/storage/emulated/0/Movies/Telegram';
        final repo = InMemoryMediaStatsRepository();
        await repo.upsertSource(
          const SourceConfig(
            id: kDefaultDeviceMediaSourceId,
            name: '本机媒体库 (默认)',
            type: MediaSourceType.local,
            rootPath: kDefaultDeviceMediaRoot,
          ),
        );
        final dynamicHidden = <String, List<MediaItem>>{
          telegramDir: const [
            MediaItem(
              id: 'tg_clip_1',
              sourceId: kDefaultDeviceMediaSourceId,
              sourceType: MediaSourceType.local,
              relativePath: 'Movies/Telegram/clip1.mp4',
              title: 'TG 视频 1',
              uri: '/storage/emulated/0/Movies/Telegram/clip1.mp4',
              sizeBytes: 1024 * 1024,
            ),
          ],
        };

        final container = ProviderContainer(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            folderVisibilityServiceProvider.overrideWithValue(
              _DynamicHiddenFolderVisibilityService(dynamicHidden),
            ),
            initialAppPreferencesProvider.overrideWithValue(
              const AppPreferences(hiddenFolderPaths: [telegramDir]),
            ),
          ],
        );
        addTearDown(container.dispose);

        final first = await container
            .read(feedControllerProvider.notifier)
            .syncLocalMediaIncremental(force: true);
        expect(first.skipped, isFalse);
        expect(first.addedCount, 1);
        expect(container.read(localLibraryRevisionProvider), 1);

        // Throttled rapid re-trigger is skipped cleanly.
        final throttled = await container
            .read(feedControllerProvider.notifier)
            .syncLocalMediaIncremental(
              force: false,
              minInterval: const Duration(seconds: 10),
            );
        expect(throttled.skipped, isTrue);

        // Simulate Telegram downloading a second video into the locked directory.
        dynamicHidden[telegramDir] = const [
          MediaItem(
            id: 'tg_clip_1',
            sourceId: kDefaultDeviceMediaSourceId,
            sourceType: MediaSourceType.local,
            relativePath: 'Movies/Telegram/clip1.mp4',
            title: 'TG 视频 1',
            uri: '/storage/emulated/0/Movies/Telegram/clip1.mp4',
            sizeBytes: 1024 * 1024,
          ),
          MediaItem(
            id: 'tg_clip_2',
            sourceId: kDefaultDeviceMediaSourceId,
            sourceType: MediaSourceType.local,
            relativePath: 'Movies/Telegram/clip2.mp4',
            title: 'TG 视频 2',
            uri: '/storage/emulated/0/Movies/Telegram/clip2.mp4',
            sizeBytes: 2 * 1024 * 1024,
          ),
        ];

        final second = await container
            .read(feedControllerProvider.notifier)
            .syncLocalMediaIncremental(force: true);
        expect(second.skipped, isFalse);
        expect(second.addedCount, 1);
        expect(container.read(localLibraryRevisionProvider), 2);

        final saved = await repo.queryLibrary(sourceType: MediaSourceType.local);
        expect(saved.map((e) => e.id).toSet(), {'tg_clip_1', 'tg_clip_2'});
      },
    );

    testWidgets(
      'LibraryPage exposes RefreshIndicator and silently reloads when localLibraryRevisionProvider bumps',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(420, 820);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final repo = InMemoryMediaStatsRepository();
        await repo.upsertSource(
          const SourceConfig(
            id: kDefaultDeviceMediaSourceId,
            name: '本机媒体库 (默认)',
            type: MediaSourceType.local,
            rootPath: kDefaultDeviceMediaRoot,
          ),
        );
        await repo.upsertDiscoveredItems(const [
          MediaItem(
            id: 'tg_1',
            sourceId: kDefaultDeviceMediaSourceId,
            sourceType: MediaSourceType.local,
            relativePath: 'Telegram/old_clip.mp4',
            title: '旧视频',
            uri: '/storage/emulated/0/Movies/Telegram/old_clip.mp4',
          ),
        ]);

        final container = ProviderContainer(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(repo),
            thumbnailServiceProvider.overrideWithValue(_NoopThumbnailService()),
            initialAppPreferencesProvider.overrideWithValue(
              const AppPreferences(localBrowseMode: LibraryBrowseMode.list),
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

        expect(
          find.byKey(const Key('library_refresh_indicator')),
          findsOneWidget,
        );
        expect(find.text('旧视频'), findsOneWidget);
        expect(find.text('电报新视频'), findsNothing);

        // Simulate background incremental sync writing a new Telegram video
        // and bumping localLibraryRevisionProvider.
        await repo.upsertDiscoveredItems(const [
          MediaItem(
            id: 'tg_2',
            sourceId: kDefaultDeviceMediaSourceId,
            sourceType: MediaSourceType.local,
            relativePath: 'Telegram/new_clip.mp4',
            title: '电报新视频',
            uri: '/storage/emulated/0/Movies/Telegram/new_clip.mp4',
          ),
        ]);
        container.read(localLibraryRevisionProvider.notifier).bump();
        await tester.pumpAndSettle();

        expect(find.text('电报新视频'), findsOneWidget);
      },
    );
  });
}
