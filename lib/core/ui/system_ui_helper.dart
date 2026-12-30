import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// System bar overlay style for full-bleed dark video playback when the status
/// bar remains visible (transparent background with light time/battery icons).
const SystemUiOverlayStyle kDarkPlayerOverlayStyle = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.light,
  statusBarBrightness: Brightness.dark,
);

/// Applies the requested system UI mode for video playback surfaces.
///
/// No-op on Web where system chrome modes are not supported.
Future<void> applyPlaybackSystemUiMode({required bool immersive}) {
  if (kIsWeb) return Future<void>.value();
  return SystemChrome.setEnabledSystemUIMode(
    immersive ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge,
  );
}
