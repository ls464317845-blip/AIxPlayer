import 'package:aix_player/features/feed/widgets/feed_source_picker_sheet.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('buildFolderTree', () {
    test('builds nested hierarchy, creates intermediate nodes, and sums counts', () {
      final roots = buildFolderTree({
        '': 2,
        'DCIM/Camera': 5,
        'DCIM/bili': 3,
        'Download/QuarkDownloads/Cloud': 4,
      });

      expect(roots.map((e) => e.name).toList(), ['（根目录）', 'DCIM', 'Download']);
      expect(roots[0].totalVideoCount, 2);

      final dcim = roots[1];
      expect(dcim.directVideoCount, 0);
      expect(dcim.totalVideoCount, 8);
      expect(dcim.children.map((e) => e.name).toList(), ['bili', 'Camera']);

      final download = roots[2];
      expect(download.children.single.name, 'QuarkDownloads');
      expect(download.children.single.fullPath, 'Download/QuarkDownloads');
      expect(download.children.single.children.single.name, 'Cloud');
      expect(download.totalVideoCount, 4);
    });
  });

  group('resolveFolderCheckState & toggleFolderNodeSelection', () {
    test('supports tri-state parent, multi-select, and branch exclusion', () {
      final roots = buildFolderTree({
        'DCIM/Camera': 5,
        'DCIM/bili': 3,
        'DCIM/douyin': 2,
        'Movies/Clips': 1,
      });
      final dcim = roots[0];
      final bili = dcim.children[0];
      final camera = dcim.children[1];
      final douyin = dcim.children[2];
      final movies = roots[1];

      // Initially unchecked.
      expect(
        resolveFolderCheckState(
          sourceId: 's1',
          node: dcim,
          selectedFolderKeys: const {},
        ),
        isFalse,
      );

      // Select two leaf folders across branches (multi-select).
      var selected = toggleFolderNodeSelection(
        sourceId: 's1',
        treeRoots: roots,
        target: bili,
        currentSelectedKeys: const {},
      );
      selected = toggleFolderNodeSelection(
        sourceId: 's1',
        treeRoots: roots,
        target: movies,
        currentSelectedKeys: selected,
      );
      expect(selected, {'s1::DCIM/bili', 's1::Movies'});
      // Parent DCIM is indeterminate because only bili is selected.
      expect(
        resolveFolderCheckState(
          sourceId: 's1',
          node: dcim,
          selectedFolderKeys: selected,
        ),
        isNull,
      );

      // Selecting parent DCIM collapses redundant child keys.
      selected = toggleFolderNodeSelection(
        sourceId: 's1',
        treeRoots: roots,
        target: dcim,
        currentSelectedKeys: selected,
      );
      expect(selected, {'s1::Movies', 's1::DCIM'});
      expect(
        resolveFolderCheckState(
          sourceId: 's1',
          node: camera,
          selectedFolderKeys: selected,
        ),
        isTrue,
      );

      // Unchecking one child under selected parent keeps siblings selected.
      selected = toggleFolderNodeSelection(
        sourceId: 's1',
        treeRoots: roots,
        target: bili,
        currentSelectedKeys: selected,
      );
      expect(selected, {
        's1::Movies',
        's1::DCIM/Camera',
        's1::DCIM/douyin',
      });
      expect(
        resolveFolderCheckState(
          sourceId: 's1',
          node: bili,
          selectedFolderKeys: selected,
        ),
        isFalse,
      );
      expect(
        resolveFolderCheckState(
          sourceId: 's1',
          node: douyin,
          selectedFolderKeys: selected,
        ),
        isTrue,
      );
    });
  });
}
