import 'package:aix_player/features/library/widgets/file_size_filter_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const int _mb = 1024 * 1024;
const int _gb = 1024 * 1024 * 1024;

void main() {
  group('FileSizeFilter', () {
    test('matches respects unbounded, lower, upper, range, and unknown size', () {
      expect(FileSizeFilter.none.matches(0), isTrue);
      expect(FileSizeFilter.none.matches(500 * _mb), isTrue);
      expect(FileSizeFilter.none.formatShortLabel(), '大小');

      const under20 = FileSizeFilter(maxBytes: 20 * _mb);
      expect(under20.isActive, isTrue);
      expect(under20.matches(0), isFalse);
      expect(under20.matches(10 * _mb), isTrue);
      expect(under20.matches(20 * _mb), isTrue);
      expect(under20.matches(21 * _mb), isFalse);
      expect(under20.formatShortLabel(), '< 20M');

      const over2g = FileSizeFilter(minBytes: 2 * _gb, includeUnknown: true);
      expect(over2g.matches(0), isTrue);
      expect(over2g.matches(1 * _gb), isFalse);
      expect(over2g.matches(2 * _gb), isTrue);
      expect(over2g.matches(5 * _gb), isTrue);
      expect(over2g.formatShortLabel(), '≥ 2G');

      const range = FileSizeFilter(minBytes: 100 * _mb, maxBytes: 1 * _gb);
      expect(range.matches(99 * _mb), isFalse);
      expect(range.matches(100 * _mb), isTrue);
      expect(range.matches(512 * _mb), isTrue);
      expect(range.matches(1 * _gb), isTrue);
      expect(range.matches(2 * _gb), isFalse);
      expect(range.formatShortLabel(), '100M–1G');
    });
  });

  group('FileSizeFilterSheet', () {
    testWidgets('selects preset, updates match count, validates min > max, and resets', (
      WidgetTester tester,
    ) async {
      final candidateSizes = <int>[
        0,
        10 * _mb,
        50 * _mb,
        200 * _mb,
        1 * _gb,
        3 * _gb,
      ];
      FileSizeFilter? result;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (ctx) => ElevatedButton(
                onPressed: () async {
                  result = await showFileSizeFilterSheet(
                    context: ctx,
                    initialFilter: FileSizeFilter.none,
                    candidateSizes: candidateSizes,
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
      expect(find.text('命中 6 / 6'), findsOneWidget);

      // Preset: 20–100 MB matches only 50 MB.
      await tester.tap(find.byKey(const Key('size_preset_20–100 MB')));
      await tester.pump();
      expect(find.text('命中 1 / 6'), findsOneWidget);

      // Invalid manual input: min > max disables Apply.
      await tester.enterText(find.byKey(const Key('size_filter_min_input')), '500');
      await tester.enterText(find.byKey(const Key('size_filter_max_input')), '100');
      await tester.pump();
      expect(find.byKey(const Key('size_filter_error_text')), findsOneWidget);
      final applyDisabled = tester.widget<FilledButton>(
        find.byKey(const Key('size_filter_apply_button')),
      );
      expect(applyDisabled.onPressed, isNull);

      // Fix valid range and enable include unknown.
      await tester.enterText(find.byKey(const Key('size_filter_min_input')), '20');
      await tester.enterText(find.byKey(const Key('size_filter_max_input')), '300');
      await tester.pump();
      expect(find.text('命中 2 / 6'), findsOneWidget);

      await tester.tap(find.byKey(const Key('size_filter_include_unknown_switch')));
      await tester.pump();
      expect(find.text('命中 3 / 6'), findsOneWidget);

      await tester.tap(find.byKey(const Key('size_filter_apply_button')));
      await tester.pumpAndSettle();
      expect(result, isNotNull);
      expect(result!.minBytes, 20 * _mb);
      expect(result!.maxBytes, 300 * _mb);
      expect(result!.includeUnknown, isTrue);

      // Reopen and reset.
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('size_filter_reset_button')));
      await tester.pump();
      expect(find.text('命中 6 / 6'), findsOneWidget);
      await tester.tap(find.byKey(const Key('size_filter_apply_button')));
      await tester.pumpAndSettle();
      expect(result, FileSizeFilter.none);
    });
  });
}
