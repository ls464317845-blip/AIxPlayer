import 'package:flutter_test/flutter_test.dart';
import 'package:aix_player/features/feed/playback_view_tracker.dart';

void main() {
  group('PlaybackViewTracker', () {
    test('counts after 5 seconds of active playing and ignores pause time', () {
      final tracker = PlaybackViewTracker();
      const total = Duration(seconds: 60);

      // 4 seconds active play -> not yet counted
      for (var i = 0; i < 16; i++) {
        final triggered = tracker.onTick(
          isPlaying: true,
          elapsedDelta: const Duration(milliseconds: 250),
          position: Duration(milliseconds: (i + 1) * 250),
          totalDuration: total,
        );
        expect(triggered, isFalse);
      }

      // 10 seconds paused -> must NOT tick or count
      for (var i = 0; i < 40; i++) {
        final triggered = tracker.onTick(
          isPlaying: false,
          elapsedDelta: const Duration(milliseconds: 250),
          position: const Duration(seconds: 4),
          totalDuration: total,
        );
        expect(triggered, isFalse);
      }
      expect(tracker.accumulatedActiveMs, 4000);

      // Next 3 ticks = 750ms -> total 4750ms, still false
      for (var i = 0; i < 3; i++) {
        expect(
          tracker.onTick(
            isPlaying: true,
            elapsedDelta: const Duration(milliseconds: 250),
            position: Duration(milliseconds: 4000 + (i + 1) * 250),
            totalDuration: total,
          ),
          isFalse,
        );
      }

      // 4th tick crosses 5000ms -> counts once
      expect(
        tracker.onTick(
          isPlaying: true,
          elapsedDelta: const Duration(milliseconds: 250),
          position: const Duration(seconds: 5),
          totalDuration: total,
        ),
        isTrue,
      );

      // Subsequent ticks in same round never double-count
      expect(
        tracker.onTick(
          isPlaying: true,
          elapsedDelta: const Duration(seconds: 5),
          position: const Duration(seconds: 10),
          totalDuration: total,
        ),
        isFalse,
      );
    });

    test('counts short video at 30% progress even before 5 seconds', () {
      final tracker = PlaybackViewTracker();
      const shortTotal = Duration(seconds: 6);

      // At 1.5s (25%) -> false
      expect(
        tracker.onTick(
          isPlaying: true,
          elapsedDelta: const Duration(milliseconds: 1500),
          position: const Duration(milliseconds: 1500),
          totalDuration: shortTotal,
        ),
        isFalse,
      );

      // At 1.8s (30%) -> true
      expect(
        tracker.onTick(
          isPlaying: true,
          elapsedDelta: const Duration(milliseconds: 300),
          position: const Duration(milliseconds: 1800),
          totalDuration: shortTotal,
        ),
        isTrue,
      );
    });

    test('resets on loop completion so next round counts again', () {
      final tracker = PlaybackViewTracker();
      const total = Duration(seconds: 10);

      expect(
        tracker.onTick(
          isPlaying: true,
          elapsedDelta: const Duration(seconds: 5),
          position: const Duration(seconds: 5),
          totalDuration: total,
        ),
        isTrue,
      );

      tracker.onLoopRestarted();
      expect(tracker.hasCountedInCurrentRound, isFalse);
      expect(tracker.accumulatedActiveMs, 0);

      expect(
        tracker.onTick(
          isPlaying: true,
          elapsedDelta: const Duration(seconds: 3),
          position: const Duration(seconds: 3),
          totalDuration: total,
        ),
        isTrue,
      );
    });
  });
}
