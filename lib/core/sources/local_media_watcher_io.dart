import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';

/// Platform bridge observing real-time Android `MediaStore` & watched-folder
/// (`FileObserver`, including hidden `.nomedia` & Telegram folders) changes.
class LocalMediaWatcher {
  const LocalMediaWatcher._();

  static const _methodChannel =
      MethodChannel('dev.aixplayer.app/local_media');
  static const _eventChannel =
      EventChannel('dev.aixplayer.app/local_media_events');

  /// Emits change reasons (`mediastore` / `folder`) when local videos change.
  ///
  /// Returns an empty stream on non-Android platforms or headless tests where
  /// the native channel is unavailable.
  static Stream<String> watchChanges() {
    if (!Platform.isAndroid) {
      return const Stream<String>.empty();
    }
    late final StreamController<String> controller;
    StreamSubscription<dynamic>? sub;
    controller = StreamController<String>(
      onListen: () {
        try {
          sub = _eventChannel.receiveBroadcastStream().listen(
            (event) {
              if (event is Map) {
                final reason = (event['reason'] ?? 'mediastore').toString();
                if (!controller.isClosed) controller.add(reason);
              } else if (!controller.isClosed) {
                controller.add('mediastore');
              }
            },
            onError: (_) {
              // Gracefully ignore MissingPluginException in widget/unit tests.
            },
          );
        } on MissingPluginException {
          // Headless test environment.
        } catch (_) {}
      },
      onCancel: () async {
        await sub?.cancel();
        sub = null;
      },
    );
    return controller.stream;
  }

  /// Registers local/hidden folder paths with native `FileObserver`s so newly
  /// downloaded files (e.g., inside `.nomedia` Telegram folders) emit events.
  static Future<void> updateWatchedFolders(List<String> paths) async {
    if (!Platform.isAndroid) return;
    try {
      await _methodChannel.invokeMethod<bool>(
        'updateWatchedFolders',
        {'paths': paths},
      );
    } on MissingPluginException {
      // No-op in headless tests.
    } on PlatformException {
      // Non-fatal.
    }
  }
}
