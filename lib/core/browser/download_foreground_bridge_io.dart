import 'dart:io';

import 'package:flutter/services.dart';

/// Native bridge to keep Android downloads/caching alive in the background
/// via `DownloadForegroundService`.
class DownloadForegroundBridge {
  const DownloadForegroundBridge._();

  static const MethodChannel _channel =
      MethodChannel('dev.openswipe.swipe_nas_player/download_service');

  static bool _permissionAsked = false;

  static Future<bool> ensureNotificationPermission() async {
    if (!Platform.isAndroid) return true;
    if (_permissionAsked) return true;
    _permissionAsked = true;
    try {
      final granted =
          await _channel.invokeMethod<bool>('ensureNotificationPermission');
      return granted ?? true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> startOrUpdate({
    required String title,
    required int progressPercent,
    required int activeCount,
  }) async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<void>('startOrUpdate', {
        'title': title,
        'progress': progressPercent,
        'activeCount': activeCount,
      });
    } catch (_) {}
  }

  static Future<void> stop() async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<void>('stop');
    } catch (_) {}
  }
}
