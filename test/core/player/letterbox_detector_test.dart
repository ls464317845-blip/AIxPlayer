import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/player/letterbox_detector.dart';
import 'package:aix_player/core/providers/app_providers.dart';

Uint8List _buildRgbaFrame({
  required int width,
  required int height,
  required (int r, int g, int b) Function(int x, int y) colorAt,
}) {
  final bytes = Uint8List(width * height * 4);
  for (var y = 0; y < height; y++) {
    for (var x = 0; x < width; x++) {
      final idx = (y * width + x) * 4;
      final (r, g, b) = colorAt(x, y);
      bytes[idx] = r;
      bytes[idx + 1] = g;
      bytes[idx + 2] = b;
      bytes[idx + 3] = 255;
    }
  }
  return bytes;
}

void main() {
  group('detectHorizontalLetterboxFromRgba', () {
    test('detects 9:16 video with 16:9 horizontal content and top/bottom black bars', () {
      // Simulates 720x1280 video downsampled to 64x114 where middle 36 rows are visible.
      const w = 64;
      const h = 114;
      final topRows = (h * 0.34).round();
      final bottomStart = (h * 0.66).round();
      final bytes = _buildRgbaFrame(
        width: w,
        height: h,
        colorAt: (x, y) {
          if (y < topRows || y >= bottomStart) {
            return (0, 0, 0);
          }
          return (140, 110, 95);
        },
      );

      final res = detectHorizontalLetterboxFromRgba(
        rgbaBytes: bytes,
        width: w,
        height: h,
        sourceVideoWidth: 720,
        sourceVideoHeight: 1280,
      );

      expect(res.isHorizontalContentInPortrait, isTrue);
      expect(res.isAllDarkFrame, isFalse);
      expect(res.topBarFraction, greaterThan(0.30));
      expect(res.bottomBarFraction, greaterThan(0.30));
    });

    test('tolerates compressed near-black bars (RGB 10,10,10)', () {
      const w = 64;
      const h = 114;
      final bytes = _buildRgbaFrame(
        width: w,
        height: h,
        colorAt: (x, y) {
          if (y < 38 || y >= 76) {
            return (10, 10, 10);
          }
          return (160, 150, 130);
        },
      );

      final res = detectHorizontalLetterboxFromRgba(
        rgbaBytes: bytes,
        width: w,
        height: h,
        sourceVideoWidth: 720,
        sourceVideoHeight: 1280,
      );

      expect(res.isHorizontalContentInPortrait, isTrue);
    });

    test('returns false for full-frame portrait video', () {
      const w = 64;
      const h = 114;
      final bytes = _buildRgbaFrame(
        width: w,
        height: h,
        colorAt: (x, y) => (90, 120, 150),
      );

      final res = detectHorizontalLetterboxFromRgba(
        rgbaBytes: bytes,
        width: w,
        height: h,
        sourceVideoWidth: 720,
        sourceVideoHeight: 1280,
      );

      expect(res.isHorizontalContentInPortrait, isFalse);
      expect(res.isAllDarkFrame, isFalse);
    });

    test('returns false and marks all-dark frame for fade-in black screen', () {
      const w = 64;
      const h = 114;
      final bytes = _buildRgbaFrame(
        width: w,
        height: h,
        colorAt: (x, y) => (4, 4, 4),
      );

      final res = detectHorizontalLetterboxFromRgba(
        rgbaBytes: bytes,
        width: w,
        height: h,
        sourceVideoWidth: 720,
        sourceVideoHeight: 1280,
      );

      expect(res.isHorizontalContentInPortrait, isFalse);
      expect(res.isAllDarkFrame, isTrue);
    });

    test('returns false when source video is already landscape', () {
      const w = 64;
      const h = 36;
      final bytes = _buildRgbaFrame(
        width: w,
        height: h,
        colorAt: (x, y) => (y < 10 || y >= 26) ? (0, 0, 0) : (120, 120, 120),
      );

      final res = detectHorizontalLetterboxFromRgba(
        rgbaBytes: bytes,
        width: w,
        height: h,
        sourceVideoWidth: 1280,
        sourceVideoHeight: 720,
      );

      expect(res.isHorizontalContentInPortrait, isFalse);
    });

    test('rejects portrait video with only a single bottom dark bar', () {
      const w = 64;
      const h = 114;
      final bytes = _buildRgbaFrame(
        width: w,
        height: h,
        colorAt: (x, y) => y >= 70 ? (0, 0, 0) : (110, 110, 130),
      );

      final res = detectHorizontalLetterboxFromRgba(
        rgbaBytes: bytes,
        width: w,
        height: h,
        sourceVideoWidth: 720,
        sourceVideoHeight: 1280,
      );

      expect(res.isHorizontalContentInPortrait, isFalse);
    });
  });

  group('detectHorizontalLetterboxFromImageBytes', () {
    Future<Uint8List> encodeLetterboxPng(int width, int height) async {
      final recorder = ui.PictureRecorder();
      final canvas = ui.Canvas(recorder);
      canvas.drawRect(
        Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
        Paint()..color = const Color(0xFF000000),
      );
      canvas.drawRect(
        Rect.fromLTWH(0, height * 0.34, width.toDouble(), height * 0.32),
        Paint()..color = const Color(0xFF3388CC),
      );
      final picture = recorder.endRecording();
      final image = await picture.toImage(width, height);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      picture.dispose();
      return byteData!.buffer.asUint8List();
    }

    test('decodes PNG bytes and detects letterboxed horizontal frame', () async {
      final pngBytes = await encodeLetterboxPng(180, 320);
      final res = await detectHorizontalLetterboxFromImageBytes(
        pngBytes,
        sourceVideoWidth: 720,
        sourceVideoHeight: 1280,
      );
      expect(res.isHorizontalContentInPortrait, isTrue);
      expect(res.topBarFraction, greaterThan(0.25));
      expect(res.bottomBarFraction, greaterThan(0.25));
    });
  });

  group('LetterboxLandscapeFitTracker', () {
    test('defaults landscape fit to contain for detected items and preserves manual override', () {
      final tracker = LetterboxLandscapeFitTracker<VideoFitMode>();

      expect(
        tracker.resolveLandscapeFit(
          'normal-1',
          globalFit: VideoFitMode.cover,
          autoDetectedFit: VideoFitMode.contain,
        ),
        VideoFitMode.cover,
      );

      tracker.markDetected('lb-1');
      expect(
        tracker.resolveLandscapeFit(
          'lb-1',
          globalFit: VideoFitMode.cover,
          autoDetectedFit: VideoFitMode.contain,
        ),
        VideoFitMode.contain,
      );

      // Selecting a fit for a non-letterbox item delegates to global setting.
      expect(
        tracker.handleLandscapeFitSelected('normal-1', VideoFitMode.fill),
        isFalse,
      );

      // Selecting a fit for a detected letterbox item stores a per-item override.
      expect(
        tracker.handleLandscapeFitSelected('lb-1', VideoFitMode.cover),
        isTrue,
      );
      expect(
        tracker.resolveLandscapeFit(
          'lb-1',
          globalFit: VideoFitMode.contain,
          autoDetectedFit: VideoFitMode.contain,
        ),
        VideoFitMode.cover,
      );
    });
  });

  group('computeIdealLandscapeZoomScale', () {
    test('calculates non-cropping height-fill zoom for 4:3 letterboxed 9:16 video on 20:9 screen', () {
      // 720x1280 with 4:3 middle (720x540 -> 42.2% content height -> ~29% top & bottom bars).
      final scale = computeIdealLandscapeZoomScale(
        videoWidth: 720,
        videoHeight: 1280,
        viewportWidth: 2400,
        viewportHeight: 1080,
        topBarFraction: 0.29,
        bottomBarFraction: 0.29,
      );
      // Fill-height = 1 / 0.42 = 2.38, much smaller than fill-width ~3.95 so 4:3 isn't cropped!
      expect(scale, closeTo(2.38, 0.05));
    });

    test('caps 16:9 letterboxed 9:16 video to viewport width on 16:9 screen', () {
      final scale = computeIdealLandscapeZoomScale(
        videoWidth: 720,
        videoHeight: 1280,
        viewportWidth: 1920,
        viewportHeight: 1080,
        topBarFraction: 0.34,
        bottomBarFraction: 0.34,
      );
      // fillHeight = 1 / 0.32 = 3.125, fillWidth = 1.778 / 0.5625 = 3.16 -> ~3.125
      expect(scale, closeTo(3.125, 0.05));
    });
  });
}
