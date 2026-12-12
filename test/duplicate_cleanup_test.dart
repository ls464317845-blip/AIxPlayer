import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:swipe_nas_player/core/models/media_item.dart';
import 'package:swipe_nas_player/core/storage/duplicate_video_finder.dart';
import 'package:swipe_nas_player/features/library/widgets/cold_cleanup_sheet.dart';

void main() {
  group('DuplicateVideoFinder', () {
    test('detects exact duplicates by size+name and suspected by normalized title', () async {
      final items = [
        const MediaItem(
          id: 'exact_keep',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: 'Camera/travel.mp4',
          title: 'travel.mp4',
          uri: 'file:///Camera/travel.mp4',
          sizeBytes: 50 * 1024 * 1024,
          isFavorite: true,
        ),
        const MediaItem(
          id: 'exact_dup',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: 'WeiXin/travel.mp4',
          title: 'travel.mp4',
          uri: 'file:///WeiXin/travel.mp4',
          sizeBytes: 50 * 1024 * 1024,
        ),
        const MediaItem(
          id: 'sus_1',
          sourceId: 'nas',
          sourceType: MediaSourceType.smb,
          relativePath: 'movies/Inception.1080p.x264.mp4',
          title: 'Inception.1080p.x264.mp4',
          uri: 'smb://movies/Inception.1080p.x264.mp4',
          sizeBytes: 1200 * 1024 * 1024,
        ),
        const MediaItem(
          id: 'sus_2',
          sourceId: 'nas',
          sourceType: MediaSourceType.smb,
          relativePath: 'movies/Inception.4K.HEVC.mkv',
          title: 'Inception.4K.HEVC.mkv',
          uri: 'smb://movies/Inception.4K.HEVC.mkv',
          sizeBytes: 3800 * 1024 * 1024,
          playCount: 2,
        ),
      ];

      final groups = await DuplicateVideoFinder.findDuplicates(
        items,
        readLocalFingerprints: false,
      );
      expect(groups.length, 2);
      expect(groups[0].confidence, DuplicateConfidence.exact);
      expect(groups[0].recommendedKeepId, 'exact_keep');
      expect(groups[1].confidence, DuplicateConfidence.suspected);
      expect(groups[1].recommendedKeepId, 'sus_2');
    });
  });

  group('ColdCleanupSheet safety & duplicates tab', () {
    testWidgets('defaults to 0 selected, selects extra exact dups, and requires confirmation', (tester) async {
      var movedCount = 0;
      const items = [
        MediaItem(
          id: 'a1',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: 'a1.mp4',
          title: 'movie.mp4',
          uri: 'file:///a1.mp4',
          sizeBytes: 20 * 1024 * 1024,
          isFavorite: true,
        ),
        MediaItem(
          id: 'a2',
          sourceId: 'local',
          sourceType: MediaSourceType.local,
          relativePath: 'copy/a2.mp4',
          title: 'movie.mp4',
          uri: 'file:///copy/a2.mp4',
          sizeBytes: 20 * 1024 * 1024,
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ColdCleanupSheet(
              coldItems: items,
              allItems: items,
              readLocalFingerprints: false,
              onMoveSelectedToTrash: (selected) async {
                movedCount = selected.length;
              },
              onEmptyAllTrash: () async {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Default 0 pre-selected in cold tab!
      expect(find.text('移入待清理箱 (0)'), findsOneWidget);

      // Switch to 重复视频 tab
      await tester.tap(find.textContaining('重复视频 ('));
      await tester.pumpAndSettle();
      expect(find.text('精确重复'), findsOneWidget);
      expect(find.text('建议保留'), findsOneWidget);

      // Tap 一键勾选多余副本 -> selects only a2 (1 item)
      await tester.tap(find.byKey(const Key('dup_select_extra_button')));
      await tester.pumpAndSettle();
      expect(find.text('移入待清理箱 (1)'), findsOneWidget);

      // Tapping move opens secondary confirmation dialog first
      await tester.tap(find.byKey(const Key('cleanup_move_to_trash_button')));
      await tester.pumpAndSettle();
      expect(find.text('确认移入待清理箱'), findsOneWidget);
      expect(movedCount, 0);

      // Confirm -> executes move
      await tester.tap(find.text('确认移入'));
      await tester.pumpAndSettle();
      expect(movedCount, 1);
    });
  });
}
