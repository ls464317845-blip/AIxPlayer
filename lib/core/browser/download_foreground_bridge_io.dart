import 'dart:io';

import 'package:flutter/services.dart';

/// Native bridge to keep Android downloads/caching alive in the background
/// via `DownloadForegroundService`.
class DownloadForegroundBridge {
  const DownloadForegroundBridge._();

  static const MethodChannel _channel =
      MethodChannel('dev.aixplayer.app/download_service');

  static bool _permissionAsked = false;
  static final Map<String, ({int activeCount, int progressPercent, String title})>
      _channels = {};
  static bool _serviceRunning = false;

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

  /// Coordinates multiple transfer channels (e.g. `download`, `upload`) over
  /// the single Android foreground service so one finishing never stops the
  /// service while another channel still has active tasks.
  static Future<void> updateTransferChannel(
    String channel, {
    required int activeCount,
    required int progressPercent,
    String title = '',
  }) async {
    if (activeCount <= 0) {
      _channels.remove(channel);
    } else {
      _channels[channel] = (
        activeCount: activeCount,
        progressPercent: progressPercent,
        title: title,
      );
    }
    if (_channels.isEmpty) {
      if (_serviceRunning) {
        _serviceRunning = false;
        await stop();
      }
      return;
    }
    var totalActive = 0;
    var bestProgress = -1;
    var bestTitle = '';
    for (final entry in _channels.values) {
      totalActive += entry.activeCount;
      if (bestProgress < 0 && entry.progressPercent >= 0) {
        bestProgress = entry.progressPercent;
      }
      if (bestTitle.isEmpty && entry.title.isNotEmpty) {
        bestTitle = entry.title;
      }
    }
    _serviceRunning = true;
    await startOrUpdate(
      title: bestTitle,
      progressPercent: bestProgress,
      activeCount: totalActive,
    );
  }

  static Future<void> clearTransferChannel(String channel) {
    return updateTransferChannel(channel, activeCount: 0, progressPercent: -1);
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
