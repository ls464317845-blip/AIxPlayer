import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';

/// Renders a local disk-cached thumbnail JPEG without leaking `dart:io` to Web.
Widget buildLocalThumbnailImage(String path, {BoxFit fit = BoxFit.cover}) {
  return Image.file(
    File(path),
    fit: fit,
    cacheWidth: 480,
    errorBuilder: (_, _, _) => const SizedBox.shrink(),
  );
}

/// Reads a local cached thumbnail file as bytes, or returns `null` if missing.
Future<Uint8List?> readLocalThumbnailBytes(String path) async {
  try {
    final file = File(path);
    if (!await file.exists()) return null;
    final len = await file.length();
    if (len <= 0) return null;
    return await file.readAsBytes();
  } catch (_) {
    return null;
  }
}
