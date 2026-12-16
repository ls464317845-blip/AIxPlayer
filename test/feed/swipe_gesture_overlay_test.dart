import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/features/feed/widgets/swipe_gesture_overlay.dart';

void main() {
  testWidgets(
    'supports tap pause, double-tap favorite, horizontal seek, and long-press menu',
    (WidgetTester tester) async {
      var tapCount = 0;
      var favCount = 0;
      var menuOpenCount = 0;
      Duration? lastSeek;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 360,
              height: 640,
              child: SwipeGestureOverlay(
                isPlaying: true,
                currentPosition: const Duration(seconds: 30),
                totalDuration: const Duration(seconds: 120),
                onTogglePlayPause: () => tapCount++,
                onDoubleTapFavorite: () => favCount++,
                onSeek: (d) => lastSeek = d,
                onLongPressMenu: () => menuOpenCount++,
                child: const ColoredBox(color: Colors.black),
              ),
            ),
          ),
        ),
      );

      final detector = find.byKey(const Key('swipe_gesture_detector'));

      // 1. Single tap -> play/pause
      await tester.tap(detector);
      await tester.pump(kDoubleTapTimeout + const Duration(milliseconds: 50));
      expect(tapCount, 1);

      // 2. Double tap -> favorite heart burst
      await tester.tap(detector);
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tap(detector);
      await tester.pump();
      expect(favCount, 1);
      expect(find.byKey(const Key('heart_burst_icon')), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 600));

      // 3. Horizontal drag -> seek forward
      await tester.drag(detector, const Offset(120, 0));
      await tester.pump();
      expect(lastSeek, isNotNull);
      expect(lastSeek!.inSeconds, greaterThan(30));

      // 4. Long press anywhere -> open playback options sheet callback
      await tester.longPress(detector);
      await tester.pump();
      expect(menuOpenCount, 1);
    },
  );
}
