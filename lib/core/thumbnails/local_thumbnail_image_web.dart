import 'dart:typed_data';

import 'package:flutter/widgets.dart';

/// Web placeholder when rendering local thumbnail paths.
Widget buildLocalThumbnailImage(String path, {BoxFit fit = BoxFit.cover}) {
  return const SizedBox.shrink();
}

/// Web no-op thumbnail byte reader.
Future<Uint8List?> readLocalThumbnailBytes(String path) async => null;
