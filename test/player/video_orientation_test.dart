import 'package:flutter_test/flutter_test.dart';
import 'package:aix_player/core/player/media_kit_video_engine.dart';

void main() {
  group('resolveOrientedVideoSize', () {
    test('keeps dimensions when rotate is 0', () {
      expect(
        resolveOrientedVideoSize(rawWidth: 1920, rawHeight: 1080, rotate: 0),
        (width: 1920, height: 1080),
      );
    });

    test('swaps dimensions when rotate is 90', () {
      expect(
        resolveOrientedVideoSize(rawWidth: 1920, rawHeight: 1080, rotate: 90),
        (width: 1080, height: 1920),
      );
    });

    test('keeps dimensions when rotate is 180', () {
      expect(
        resolveOrientedVideoSize(rawWidth: 1920, rawHeight: 1080, rotate: 180),
        (width: 1920, height: 1080),
      );
    });

    test('swaps dimensions when rotate is 270', () {
      expect(
        resolveOrientedVideoSize(rawWidth: 1920, rawHeight: 1080, rotate: 270),
        (width: 1080, height: 1920),
      );
    });

    test('normalizes negative rotation -90 to 270 and swaps dimensions', () {
      expect(
        resolveOrientedVideoSize(rawWidth: 1920, rawHeight: 1080, rotate: -90),
        (width: 1080, height: 1920),
      );
    });

    test('normalizes rotation 450 to 90 and swaps dimensions', () {
      expect(
        resolveOrientedVideoSize(rawWidth: 1920, rawHeight: 1080, rotate: 450),
        (width: 1080, height: 1920),
      );
    });

    test('treats null rotation as 0', () {
      expect(
        resolveOrientedVideoSize(rawWidth: 1920, rawHeight: 1080, rotate: null),
        (width: 1920, height: 1080),
      );
    });

    test('returns 0x0 for non-positive dimensions', () {
      expect(
        resolveOrientedVideoSize(rawWidth: 0, rawHeight: 0, rotate: 90),
        (width: 0, height: 0),
      );
      expect(
        resolveOrientedVideoSize(rawWidth: 0, rawHeight: 1080, rotate: 0),
        (width: 0, height: 0),
      );
      expect(
        resolveOrientedVideoSize(rawWidth: 1920, rawHeight: 0, rotate: 270),
        (width: 0, height: 0),
      );
      expect(
        resolveOrientedVideoSize(rawWidth: -1920, rawHeight: 1080, rotate: 90),
        (width: 0, height: 0),
      );
    });
  });
}
