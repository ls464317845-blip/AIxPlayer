import 'dart:io';

import 'package:flutter/services.dart';

import '../../models/media_item.dart';
import '../media_source.dart';

/// Platform bridge calling Android's `MediaStore`, hardware thumbnail extractor,
/// cast settings, and runtime permission APIs.
///
/// Immediately short-circuits on non-Android platforms and falls back cleanly
/// in headless tests where the Android platform channel is not registered.
class LocalMediaBridge {
  const LocalMediaBridge._();

  static const _channel =
      MethodChannel('dev.aixplayer.app/local_media');

  /// Requests Android runtime video permission (`READ_MEDIA_VIDEO` /
  /// `READ_EXTERNAL_STORAGE`). Returns `true` when granted or unsupported.
  static Future<bool> requestVideoPermission() async {
    if (!Platform.isAndroid) return true;
    try {
      final granted = await _channel.invokeMethod<bool>('requestVideoPermission');
      return granted ?? true;
    } on MissingPluginException {
      return true;
    } on PlatformException {
      return false;
    }
  }

  /// Queries Android `MediaStore.Video` items, optionally filtered to [folderPath].
  static Future<List<MediaItem>> queryMediaStoreVideos({
    required String sourceId,
    String? folderPath,
  }) async {
    if (!Platform.isAndroid) return const [];
    try {
      final rawList = await _channel.invokeListMethod<Map<dynamic, dynamic>>(
        'queryMediaStoreVideos',
        {'folderPath': folderPath},
      );
      if (rawList == null) return const [];

      return rawList.map((entry) {
        final rel = (entry['relativePath'] ?? '').toString();
        final uri = (entry['uri'] ?? '').toString();
        final title = (entry['title'] ?? 'Video').toString();
        final sizeBytes = (entry['sizeBytes'] as num?)?.toInt() ?? 0;
        final durationMs = (entry['durationMs'] as num?)?.toInt() ?? 0;
        final updatedAtMs = (entry['updatedAtMs'] as num?)?.toInt() ?? 0;
        return MediaItem(
          id: computeMediaId(sourceId, rel.isNotEmpty ? rel : uri),
          sourceId: sourceId,
          sourceType: MediaSourceType.local,
          relativePath: rel,
          title: title,
          uri: uri,
          sizeBytes: sizeBytes,
          durationMs: durationMs,
          updatedAt: updatedAtMs > 0
              ? DateTime.fromMillisecondsSinceEpoch(updatedAtMs)
              : null,
        );
      }).toList(growable: false);
    } on MissingPluginException {
      return const [];
    } on PlatformException {
      return const [];
    }
  }

  /// Extracts a local video thumbnail using Android's hardware `ThumbnailUtils`
  /// / `MediaMetadataRetriever` into [outputPath].
  static Future<bool> extractLocalThumbnail({
    required String videoPath,
    required String outputPath,
  }) async {
    if (!Platform.isAndroid) return false;
    try {
      final ok = await _channel.invokeMethod<bool>(
        'extractLocalThumbnail',
        {'videoPath': videoPath, 'outputPath': outputPath},
      );
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Moves [paths] into (or back out of, when [trash] is `false`) the Android
  /// system recycle bin via `MediaStore.createTrashRequest`.
  ///
  /// Returns `true` only if the user confirmed the system dialog. Returns
  /// `null` when the platform cannot do it (non-Android, Android < 11) so the
  /// caller can fall back to a plain file move.
  static Future<bool?> trashMediaItems(
    List<String> paths, {
    bool trash = true,
  }) async {
    if (!Platform.isAndroid) return null;
    try {
      final ok = await _channel.invokeMethod<bool>(
        'trashMediaItems',
        {'paths': paths, 'trash': trash},
      );
      return ok;
    } on MissingPluginException {
      return null;
    }
  }

  /// Permanently deletes [paths] via Android `MediaStore.createDeleteRequest`.
  ///
  /// Returns `true` when confirmed, `false` when cancelled, or `null` when
  /// unsupported / non-MediaStore so callers can fall back to `File.delete`.
  static Future<bool?> deleteMediaItems(List<String> paths) async {
    if (!Platform.isAndroid) return null;
    try {
      final ok = await _channel.invokeMethod<bool>(
        'deleteMediaItems',
        {'paths': paths},
      );
      return ok;
    } on MissingPluginException {
      return null;
    }
  }

  /// Opens the Android system Cast / Wireless Display settings panel.
  static Future<bool> openCastSettings() async {
    if (!Platform.isAndroid) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('openCastSettings');
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}
