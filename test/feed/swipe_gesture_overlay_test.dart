import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/providers/app_providers.dart';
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
      expect(find.byKey(const Key('hold_speed_lock_zone')), findsNothing);
      expect(menuOpenCount, 0);

      // Right edge (x=330 >= 288) -> hold speed
      final rightGesture = await tester.startGesture(const Offset(330, 320));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      expect(holdSpeedStartCount, 2);
      await rightGesture.up();
      await tester.pump();
      expect(menuOpenCount, 0);

      // Center (x=180) -> open menu
      await tester.longPressAt(const Offset(180, 320));
      await tester.pump();
      expect(menuOpenCount, 1);
      expect(holdSpeedStartCount, 2);
    },
  );

  testWidgets(
    'landscape classic mode triggers hold-speed on side edges and menu in center',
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

      // Left 25% edge triggers hold-speed even in landscape mode.
      await tester.longPressAt(const Offset(30, 180));
      await tester.pump();
      expect(holdSpeedStartCount, 1);
      expect(menuOpenCount, 0);

      // Let the 1s hold-speed overlay fade out, then long-press center for menu.
      await tester.pump(const Duration(seconds: 2));
      await tester.longPressAt(const Offset(320, 180));
      await tester.pump();
      expect(menuOpenCount, 1);
    },
  );

  testWidgets(
    'supports independent left volume and right brightness edge long-press',
    (WidgetTester tester) async {
      double? lastVolume;
      double? lastBrightness;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 400,
              height: 800,
              child: SwipeGestureOverlay(
                isPlaying: true,
                currentPosition: const Duration(seconds: 10),
                totalDuration: const Duration(seconds: 60),
                enableLeftSwipeBrightness: true,
                enableRightSwipeVolume: true,
                currentVolume: 100.0,
                currentBrightness: 0.5,
                onVolumeChange: (v) => lastVolume = v,
                onBrightnessChange: (b) => lastBrightness = b,
                onTogglePlayPause: () {},
                onDoubleTapFavorite: () {},
                onSeek: (_) {},
                child: const ColoredBox(color: Colors.black),
              ),
            ),
          ),
        ),
      );

      // Left 1/4 vertical drag down adjusts brightness.
      final leftGesture = await tester.startGesture(const Offset(30, 400));
      await leftGesture.moveBy(const Offset(0, 30));
      await tester.pump();
      await leftGesture.moveBy(const Offset(0, 60));
      await tester.pump();
      expect(find.byKey(const Key('edge_brightness_bar')), findsOneWidget);
      expect(lastBrightness, isNotNull);
      expect(lastBrightness!, lessThan(0.5));
      await leftGesture.up();
      await tester.pump(const Duration(seconds: 2));

      // Right 1/4 vertical drag up adjusts volume.
      final rightGesture = await tester.startGesture(const Offset(370, 400));
      await rightGesture.moveBy(const Offset(0, -30));
      await tester.pump();
      await rightGesture.moveBy(const Offset(0, -55));
      await tester.pump();
      expect(find.byKey(const Key('edge_volume_bar')), findsOneWidget);
      expect(lastVolume, isNotNull);
      expect(lastVolume!, greaterThan(100.0));
      await rightGesture.up();
      await tester.pump(const Duration(seconds: 2));
    },
  );

  testWidgets(
    'fixed2xLock locks 2x when released in bottom lock zone and restores otherwise',
    (WidgetTester tester) async {
      double? lockedSpeed;
      var unlockCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 400,
              height: 800,
              child: SwipeGestureOverlay(
                isPlaying: true,
                currentPosition: const Duration(seconds: 10),
                totalDuration: const Duration(seconds: 60),
                leftEdgeAction: EdgeLongPressAction.fixed2xLock,
                onLockSpeed: (s) => lockedSpeed = s,
                onUnlockSpeed: () => unlockCount++,
                onHoldSpeedChange: (_) {},
                onTogglePlayPause: () {},
                onDoubleTapFavorite: () {},
                onSeek: (_) {},
                child: const ColoredBox(color: Colors.black),
              ),
            ),
          ),
        ),
      );

      // Release outside lock zone -> restores normal speed (unlockCount increments).
      final holdOutside = await tester.startGesture(const Offset(30, 350));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      expect(find.byKey(const Key('hold_speed_lock_zone')), findsOneWidget);
      await holdOutside.up();
      await tester.pump();
      expect(lockedSpeed, isNull);
      expect(unlockCount, 1);

      // Drag into bottom lock zone -> locks 2x.
      final holdToLock = await tester.startGesture(const Offset(30, 350));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      await holdToLock.moveTo(const Offset(30, 740));
      await tester.pump();
      expect(find.text('松手锁定 2 倍速'), findsOneWidget);
      await holdToLock.up();
      await tester.pump(const Duration(seconds: 2));
      expect(lockedSpeed, 2.0);
    },
  );

  testWidgets(
    'deleteSlide triggers onDeleteCurrentVideo only when released in bottom delete zone',
    (WidgetTester tester) async {
      var deleteCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 400,
              height: 800,
              child: SwipeGestureOverlay(
                isPlaying: true,
                currentPosition: const Duration(seconds: 10),
                totalDuration: const Duration(seconds: 60),
                leftEdgeAction: EdgeLongPressAction.deleteSlide,
                onDeleteCurrentVideo: () => deleteCount++,
                onTogglePlayPause: () {},
                onDoubleTapFavorite: () {},
                onSeek: (_) {},
                child: const ColoredBox(color: Colors.black),
              ),
            ),
          ),
        ),
      );

      // Release in place -> cancels without deleting.
      final holdCancel = await tester.startGesture(const Offset(30, 350));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      expect(find.byKey(const Key('hold_delete_zone')), findsOneWidget);
      expect(find.text('滑入删除'), findsOneWidget);
      await holdCancel.up();
      await tester.pump();
      expect(deleteCount, 0);
      expect(find.byKey(const Key('hold_delete_zone')), findsNothing);

      // Short natural slide inward & down into the floating bubble -> deletes.
      final holdShortDelete = await tester.startGesture(const Offset(30, 350));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      await holdShortDelete.moveTo(const Offset(86, 438));
      await tester.pump();
      expect(find.text('松手删除'), findsOneWidget);
      await holdShortDelete.up();
      await tester.pump();
      expect(deleteCount, 1);
      expect(find.byKey(const Key('hold_delete_zone')), findsNothing);

      // Sliding all the way down still stays armed (slide-through compatibility).
      final holdDelete = await tester.startGesture(const Offset(30, 350));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      await holdDelete.moveTo(const Offset(30, 740));
      await tester.pump();
      expect(find.text('松手删除'), findsOneWidget);
      await holdDelete.up();
      await tester.pump();
      expect(deleteCount, 2);
      expect(find.byKey(const Key('hold_delete_zone')), findsNothing);
    },
  );

  testWidgets(
    'switching rightEdgeAction from variableSpeed to deleteSlide immediately triggers delete',
    (WidgetTester tester) async {
      var deleteCount = 0;
      double? heldSpeed;
      final actionNotifier = ValueNotifier<EdgeLongPressAction>(
        EdgeLongPressAction.variableSpeed,
      );
      addTearDown(actionNotifier.dispose);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ValueListenableBuilder<EdgeLongPressAction>(
              valueListenable: actionNotifier,
              builder: (_, rightAction, _) => SizedBox(
                width: 400,
                height: 800,
                child: SwipeGestureOverlay(
                  isPlaying: true,
                  currentPosition: const Duration(seconds: 10),
                  totalDuration: const Duration(seconds: 60),
                  leftEdgeAction: EdgeLongPressAction.variableSpeed,
                  rightEdgeAction: rightAction,
                  onHoldSpeedChange: (s) => heldSpeed = s,
                  onLockSpeed: (_) {},
                  onUnlockSpeed: () {},
                  onDeleteCurrentVideo: () => deleteCount++,
                  onTogglePlayPause: () {},
                  onDoubleTapFavorite: () {},
                  onSeek: (_) {},
                  child: const ColoredBox(color: Colors.black),
                ),
              ),
            ),
          ),
        ),
      );

      // Step 1: right edge is variableSpeed.
      final speedGesture = await tester.startGesture(const Offset(370, 350));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      expect(heldSpeed, isNotNull);
      await speedGesture.up();
      await tester.pump(const Duration(seconds: 2));

      // Step 2: switch right edge to deleteSlide.
      actionNotifier.value = EdgeLongPressAction.deleteSlide;
      await tester.pump();

      final delGesture = await tester.startGesture(const Offset(370, 350));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      expect(find.byKey(const Key('hold_delete_zone')), findsOneWidget);
      await delGesture.moveTo(const Offset(314, 438));
      await tester.pump();
      expect(find.text('松手删除'), findsOneWidget);
      await delGesture.up();
      await tester.pump();
      expect(deleteCount, 1);
    },
  );
}
