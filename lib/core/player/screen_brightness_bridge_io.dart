import 'package:flutter/services.dart';

const MethodChannel _brightnessChannel =
    MethodChannel('dev.aixplayer.app/local_media');

/// Reads the current screen brightness (`0.0 ~ 1.0`) via Android's native
/// `local_media` channel. Returns `null` when unavailable or unsupported.
Future<double?> getScreenBrightness() async {
  try {
    final value =
        await _brightnessChannel.invokeMethod<num>('getScreenBrightness');
    if (value == null) return null;
    final brightness = value.toDouble();
    if (brightness < 0) return null;
    return brightness.clamp(0.0, 1.0);
  } on MissingPluginException {
    return null;
  } on PlatformException {
    return null;
  }
}

/// Sets the window screen brightness (`0.0 ~ 1.0`, or `-1.0` to restore system
/// default). Silently falls back to `false` when the native channel is absent.
Future<bool> setScreenBrightness(double brightness) async {
  final normalized = brightness < 0 ? -1.0 : brightness.clamp(0.0, 1.0);
  try {
    final ok = await _brightnessChannel.invokeMethod<bool>(
      'setScreenBrightness',
      {'brightness': normalized},
    );
    return ok ?? true;
  } on MissingPluginException {
    return false;
  } on PlatformException {
    return false;
  }
}
