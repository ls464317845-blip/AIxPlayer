import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

/// Platform privacy service controlling Android `FLAG_SECURE` and biometric
/// authentication via `local_auth`.
class PrivacyGuard {
  PrivacyGuard({LocalAuthentication? localAuth})
      : _localAuth = localAuth ?? LocalAuthentication();

  static const _channel = MethodChannel('dev.aixplayer.app/privacy');

  final LocalAuthentication _localAuth;

  /// Enables or disables Android `FLAG_SECURE` to block screenshots and hide
  /// the video preview in the recent apps switcher.
  Future<void> setSecureScreen(bool enabled) async {
    if (kIsWeb) return;
    try {
      await _channel.invokeMethod<void>('setSecureScreen', {
        'enabled': enabled,
      });
    } on MissingPluginException {
      // Non-Android platforms or headless tests.
    } on PlatformException {
      // Ignore unsupported window flags cleanly.
    }
  }

  /// Checks whether device biometrics are available.
  Future<bool> canCheckBiometrics() async {
    if (kIsWeb) return false;
    try {
      return await _localAuth.canCheckBiometrics ||
          await _localAuth.isDeviceSupported();
    } catch (_) {
      return false;
    }
  }

  /// Prompts the user for biometric / device authentication.
  Future<bool> authenticateBiometric({
    String reason = '验证身份以解锁私密媒体库',
  }) async {
    if (kIsWeb) return false;
    try {
      return await _localAuth.authenticate(
        localizedReason: reason,
      );
    } catch (_) {
      return false;
    }
  }
}
