import 'package:aix_player/features/feed/widgets/buffering_logo_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BufferingLogoIndicator has no text card or fast spinner', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          backgroundColor: Colors.black,
          body: IgnorePointer(
            child: Center(
              child: BufferingLogoIndicator(
                key: Key('feed_buffering_hud'),
                speedBytesPerSec: 17196646, // ~16.4 MB/s
                showSpeed: true,
              ),
            ),
          ),
        ),
      ),
    );

    // Before 180ms delay expires, indicator stays hidden (opacity 0).
    final initialOpacity = tester.widget<AnimatedOpacity>(
      find.byType(AnimatedOpacity),
    );
    expect(initialOpacity.opacity, 0.0);

    // Advance past 180ms debounce delay and fade duration.
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 250));

    final visibleOpacity = tester.widget<AnimatedOpacity>(
      find.byType(AnimatedOpacity),
    );
    expect(visibleOpacity.opacity, 1.0);

    expect(find.byKey(const Key('feed_buffering_hud')), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.textContaining('正在缓冲'), findsNothing);
    expect(find.textContaining('正在加载'), findsNothing);
    expect(find.text('16.4 MB/s'), findsOneWidget);

    // Advance ripple animation cycle and ensure clean disposal.
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('BufferingLogoIndicator hides speed when showSpeed is false', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: BufferingLogoIndicator(
            speedBytesPerSec: 10 * 1024 * 1024,
            showSpeed: false,
            showDelay: Duration.zero,
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    expect(find.textContaining('MB/s'), findsNothing);
    expect(find.byType(CustomPaint), findsWidgets);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
