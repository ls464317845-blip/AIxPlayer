import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

/// Tracks per-item landscape fit overrides for portrait-container videos
/// detected as containing horizontal letterboxed content, so entering
/// landscape defaults to non-cropping contain mode (paired with auto zoom)
/// without mutating the user's global landscape fit preference.
class LetterboxLandscapeFitTracker<T> {
  final Set<String> _detectedIds = <String>{};
  final Map<String, T> _manualOverrides = <String, T>{};

  void markDetected(String itemId) {
    _detectedIds.add(itemId);
  }

  bool isDetected(String itemId) => _detectedIds.contains(itemId);

  T resolveLandscapeFit(
    String? itemId, {
    required T globalFit,
    required T autoDetectedFit,
  }) {
    if (itemId == null) return globalFit;
    final manual = _manualOverrides[itemId];
    if (manual != null) return manual;
    if (_detectedIds.contains(itemId)) return autoDetectedFit;
    return globalFit;
  }

  /// Records a user's explicit fit selection while in landscape. Returns `true`
  /// if stored as a per-item letterbox override rather than mutating global
  /// settings.
  bool handleLandscapeFitSelected(String? itemId, T fit) {
    if (itemId != null && _detectedIds.contains(itemId)) {
      _manualOverrides[itemId] = fit;
      return true;
    }
    return false;
  }
}

/// Computes a non-cropping landscape zoom multiplier on top of `BoxFit.contain`
/// so the detected middle picture fills viewport height (or width if narrower)
/// without slicing off active picture edges.
double computeIdealLandscapeZoomScale({
  required int videoWidth,
  required int videoHeight,
  required double viewportWidth,
  required double viewportHeight,
  required double topBarFraction,
  required double bottomBarFraction,
}) {
  if (videoWidth <= 0 ||
      videoHeight <= 0 ||
      viewportWidth <= 0 ||
      viewportHeight <= 0) {
    return 1.0;
  }
  final contentHeightRatio =
      (1.0 - topBarFraction - bottomBarFraction).clamp(0.18, 1.0);
  final videoAspect = videoWidth / videoHeight;
  final screenAspect = viewportWidth / viewportHeight;
  final fillHeightScale = 1.0 / contentHeightRatio;
  final fillWidthScale = screenAspect / videoAspect;
  return math.min(fillHeightScale, fillWidthScale).clamp(1.0, 3.8);
}

/// Result of inspecting a portrait-container video frame for horizontal
/// letterboxed content bounded by top and bottom black bars.
class LetterboxDetectionResult {
  const LetterboxDetectionResult({
    required this.isHorizontalContentInPortrait,
    this.topBarFraction = 0.0,
    this.bottomBarFraction = 0.0,
    this.isAllDarkFrame = false,
  });

  final bool isHorizontalContentInPortrait;
  final double topBarFraction;
  final double bottomBarFraction;
  final bool isAllDarkFrame;
}

/// Analyzes downsampled RGBA frame bytes to detect portrait videos
/// (`sourceVideoWidth < sourceVideoHeight`) whose effective picture is a
/// centered horizontal frame flanked by top and bottom black bars.
LetterboxDetectionResult detectHorizontalLetterboxFromRgba({
  required Uint8List rgbaBytes,
  required int width,
  required int height,
  required int sourceVideoWidth,
  required int sourceVideoHeight,
}) {
  if (width <= 0 ||
      height <= 0 ||
      sourceVideoWidth <= 0 ||
      sourceVideoHeight <= 0 ||
      sourceVideoWidth >= sourceVideoHeight ||
      rgbaBytes.length < width * height * 4) {
    return const LetterboxDetectionResult(
      isHorizontalContentInPortrait: false,
    );
  }

  final xStart = (width * 0.05).floor().clamp(0, width - 1);
  final xEnd = (width * 0.95).ceil().clamp(xStart + 1, width);
  final sampleCols = xEnd - xStart;

  bool isBlackBarRow(int y) {
    final rowOffset = y * width * 4;
    var lumaSum = 0.0;
    var brightPixels = 0;
    for (var x = xStart; x < xEnd; x++) {
      final i = rowOffset + x * 4;
      final r = rgbaBytes[i];
      final g = rgbaBytes[i + 1];
      final b = rgbaBytes[i + 2];
      final maxC = math.max(r, math.max(g, b));
      final luma = 0.299 * r + 0.587 * g + 0.114 * b;
      lumaSum += luma;
      if (maxC > 32) {
        brightPixels++;
      }
    }
    final meanLuma = lumaSum / sampleCols;
    final brightFraction = brightPixels / sampleCols;
    return meanLuma <= 18.0 && brightFraction <= 0.05;
  }

  var topBarRows = 0;
  while (topBarRows < height && isBlackBarRow(topBarRows)) {
    topBarRows++;
  }

  var bottomBarRows = 0;
  while (bottomBarRows < height - topBarRows &&
      isBlackBarRow(height - 1 - bottomBarRows)) {
    bottomBarRows++;
  }

  final contentRows = height - topBarRows - bottomBarRows;
  if (contentRows <= 2) {
    return const LetterboxDetectionResult(
      isHorizontalContentInPortrait: false,
      isAllDarkFrame: true,
    );
  }

  // Verify the middle content region has visible non-black imagery so an
  // ultra-dim fade-in frame is not misclassified as letterboxed.
  var contentLumaSum = 0.0;
  var contentBrightPixels = 0;
  final contentPixelCount = contentRows * sampleCols;
  for (var y = topBarRows; y < height - bottomBarRows; y++) {
    final rowOffset = y * width * 4;
    for (var x = xStart; x < xEnd; x++) {
      final i = rowOffset + x * 4;
      final r = rgbaBytes[i];
      final g = rgbaBytes[i + 1];
      final b = rgbaBytes[i + 2];
      final maxC = math.max(r, math.max(g, b));
      contentLumaSum += 0.299 * r + 0.587 * g + 0.114 * b;
      if (maxC > 35) {
        contentBrightPixels++;
      }
    }
  }
  final contentMeanLuma = contentLumaSum / contentPixelCount;
  final contentBrightFraction = contentBrightPixels / contentPixelCount;
  if (contentMeanLuma < 14.0 && contentBrightFraction < 0.08) {
    return const LetterboxDetectionResult(
      isHorizontalContentInPortrait: false,
      isAllDarkFrame: true,
    );
  }

  final topFrac = topBarRows / height;
  final bottomFrac = bottomBarRows / height;
  final totalBarFrac = topFrac + bottomFrac;
  if (topFrac < 0.12 || bottomFrac < 0.12 || totalBarFrac < 0.35) {
    return LetterboxDetectionResult(
      isHorizontalContentInPortrait: false,
      topBarFraction: topFrac,
      bottomBarFraction: bottomFrac,
    );
  }

  final contentHeightRatio = contentRows / height;
  final effectiveContentHeight = sourceVideoHeight * contentHeightRatio;
  final effectiveAspect =
      effectiveContentHeight > 0 ? sourceVideoWidth / effectiveContentHeight : 0.0;

  return LetterboxDetectionResult(
    isHorizontalContentInPortrait: effectiveAspect >= 1.20,
    topBarFraction: topFrac,
    bottomBarFraction: bottomFrac,
  );
}

/// Decodes compressed image bytes downsampled to [sampleTargetWidth] and runs
/// [detectHorizontalLetterboxFromRgba]. Returns negative on invalid inputs.
Future<LetterboxDetectionResult> detectHorizontalLetterboxFromImageBytes(
  Uint8List imageBytes, {
  required int sourceVideoWidth,
  required int sourceVideoHeight,
  int sampleTargetWidth = 64,
}) async {
  if (imageBytes.isEmpty ||
      sourceVideoWidth <= 0 ||
      sourceVideoHeight <= 0 ||
      sourceVideoWidth >= sourceVideoHeight) {
    return const LetterboxDetectionResult(
      isHorizontalContentInPortrait: false,
    );
  }
  ui.Codec? codec;
  ui.Image? image;
  try {
    codec = await ui.instantiateImageCodec(
      imageBytes,
      targetWidth: sampleTargetWidth,
    );
    final frame = await codec.getNextFrame();
    image = frame.image;
    final byteData = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    if (byteData == null) {
      return const LetterboxDetectionResult(
        isHorizontalContentInPortrait: false,
      );
    }
    return detectHorizontalLetterboxFromRgba(
      rgbaBytes: byteData.buffer.asUint8List(
        byteData.offsetInBytes,
        byteData.lengthInBytes,
      ),
      width: image.width,
      height: image.height,
      sourceVideoWidth: sourceVideoWidth,
      sourceVideoHeight: sourceVideoHeight,
    );
  } catch (_) {
    return const LetterboxDetectionResult(
      isHorizontalContentInPortrait: false,
    );
  } finally {
    image?.dispose();
    codec?.dispose();
  }
}
