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

      // 4. Long press in center -> open playback options sheet callback
      await tester.longPress(detector);
      await tester.pump();
      expect(menuOpenCount, 1);
    },
  );

  testWidgets(
    'portrait classic mode triggers hold-to-speed on left/right 20% edges and menu in center',
    (WidgetTester tester) async {
      var menuOpenCount = 0;
      var holdSpeedStartCount = 0;
      var holdSpeedEndCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 360,
              height: 640,
              child: SwipeGestureOverlay(
                isPlaying: true,
                currentPosition: const Duration(seconds: 10),
                totalDuration: const Duration(seconds: 120),
                onTogglePlayPause: () {},
                onDoubleTapFavorite: () {},
                onSeek: (_) {},
                onLongPressMenu: () => menuOpenCount++,
                onHoldSpeedStart: () => holdSpeedStartCount++,
                onHoldSpeedEnd: () => holdSpeedEndCount++,
                onLockSpeed: (_) {},
                child: const ColoredBox(color: Colors.black),
              ),
            ),
          ),
        ),
      );

      // Left edge (x=30 <= 72) -> hold speed
      final leftGesture = await tester.startGesture(const Offset(30, 320));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      expect(holdSpeedStartCount, 1);
      expect(find.byKey(const Key('hold_speed_lock_zone')), findsOneWidget);
      await leftGesture.up();
      await tester.pump();
      expect(holdSpeedEndCount, 1);
      expect(find.byKey(const Key('hold_speed_lock_zone')), findsNothing);
      expect(menuOpenCount, 0);

      // Right edge (x=330 >= 288) -> hold speed
      final rightGesture = await tester.startGesture(const Offset(330, 320));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      expect(holdSpeedStartCount, 2);
      await rightGesture.up();
      await tester.pump();
      expect(holdSpeedEndCount, 2);
      expect(menuOpenCount, 0);

      // Center (x=180) -> open menu
      await tester.longPressAt(const Offset(180, 320));
      await tester.pump();
      expect(menuOpenCount, 1);
      expect(holdSpeedStartCount, 2);
    },
  );

  testWidgets(
    'landscape classic mode opens menu even when long-pressing side edges',
    (WidgetTester tester) async {
      var menuOpenCount = 0;
      var holdSpeedStartCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 640,
              height: 360,
              child: SwipeGestureOverlay(
                isPlaying: true,
                isLandscape: true,
                currentPosition: const Duration(seconds: 10),
                totalDuration: const Duration(seconds: 120),
                onTogglePlayPause: () {},
                onDoubleTapFavorite: () {},
                onSeek: (_) {},
                onLongPressMenu: () => menuOpenCount++,
                onHoldSpeedStart: () => holdSpeedStartCount++,
                child: const ColoredBox(color: Colors.black),
              ),
            ),
          ),
        ),
      );

      await tester.longPressAt(const Offset(30, 180));
      await tester.pump();
      expect(menuOpenCount, 1);
      expect(holdSpeedStartCount, 0);
    },
  );
}
