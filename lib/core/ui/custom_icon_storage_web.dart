import 'dart:typed_data';

import 'package:flutter/material.dart';

Future<String?> savePosterBytesToCache(String itemId, Uint8List bytes) async =>
    null;

Future<Uint8List?> readLocalImageBytes(String path) async => null;

Future<String?> importCustomFavoriteIcon(String sourceFilePath) async => null;

Widget buildCustomFavoriteIconImage(
  String path, {
  required double size,
  required bool isFavorite,
}) {
  return Icon(
    isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
    color: isFavorite ? const Color(0xFFFFCA5C) : Colors.white70,
    size: size,
  );
}
