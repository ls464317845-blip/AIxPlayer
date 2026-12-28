import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;

import '../../models/media_item.dart';
import '../media_source.dart';

/// Error code returned when Android 11+ All Files Access (`MANAGE_EXTERNAL_STORAGE`)
/// has not been granted yet.
const String kNeedAllFilesAccessCode = 'NEED_ALL_FILES_ACCESS';

/// Result returned when toggling `.nomedia` gallery visibility on a local folder.
class FolderGalleryVisibilityResult {
  const FolderGalleryVisibilityResult({
    required this.ok,
    this.errorCode = '',
    this.message = '',
    this.resolvedPath = '',
    this.needsPermission = false,
  });

  final bool ok;
  final String errorCode;
  final String message;
  final String resolvedPath;
  final bool needsPermission;
}

/// Result returned when moving a local video file to another directory.
class LocalVideoMoveResult {
  const LocalVideoMoveResult({
    required this.ok,
    this.skipped = false,
    this.needsPermission = false,
    this.errorCode = '',
    this.message = '',
    this.destPath = '',
    this.finalFileName = '',
  });

  final bool ok;
  final bool skipped;
  final bool needsPermission;
  final String errorCode;
  final String message;
  final String destPath;
  final String finalFileName;
}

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
    if (!Platform.isAndroid && !Platform.isIOS) return true;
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
    if (!Platform.isAndroid && !Platform.isIOS) return const [];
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
        final modifiedAt = updatedAtMs > 0
            ? DateTime.fromMillisecondsSinceEpoch(updatedAtMs)
            : null;
        return MediaItem(
          id: computeMediaId(sourceId, entry['identityPath']?.toString() ?? (rel.isNotEmpty ? rel : uri)),
          sourceId: sourceId,
          sourceType: MediaSourceType.local,
          relativePath: rel,
          title: title,
          uri: uri,
          sizeBytes: sizeBytes,
          durationMs: durationMs,
          fileModifiedAt: modifiedAt,
          updatedAt: modifiedAt,
        );
      }).toList(growable: false);
    } on MissingPluginException {
      return const [];
    } on PlatformException {
      return const [];
    }
  }

  /// Resolves an iOS `phasset://` URI to a readable local file path without
  /// copying the asset into the app sandbox.
  static Future<String?> resolvePhotoAssetPath(String uri) async {
    if (!Platform.isIOS || !uri.startsWith('phasset://')) return null;
    try {
      return await _channel.invokeMethod<String>(
        'resolvePhotoAssetUrl',
        {'uri': uri},
      );
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Checks whether an iOS `phasset://` asset still exists in Photos.
  /// Returns `'exists'`, `'missing'`, or `'unknown'`.
  static Future<String> checkPhotoAssetStatus(String uri) async {
    if (!Platform.isIOS || !uri.startsWith('phasset://')) return 'unknown';
    try {
      final status = await _channel.invokeMethod<String>(
        'checkPhotoAssetStatus',
        {'uri': uri},
      );
      return status ?? 'unknown';
    } on MissingPluginException {
      return 'unknown';
    } on PlatformException {
      return 'unknown';
    }
  }

  /// Extracts a local video thumbnail using Android's hardware `ThumbnailUtils`
  /// / `MediaMetadataRetriever` into [outputPath].
  static Future<bool> extractLocalThumbnail({
    required String videoPath,
    required String outputPath,
  }) async {
    if (!Platform.isAndroid && !Platform.isIOS) return false;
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
    if (!Platform.isAndroid && !Platform.isIOS) return null;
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

  /// Checks whether Android 11+ All Files Access (`MANAGE_EXTERNAL_STORAGE`) is granted.
  /// Returns `true` on Android < 11, non-Android platforms, or headless tests.
  static Future<bool> hasAllFilesAccess() async {
    if (!Platform.isAndroid) return true;
    try {
      final granted = await _channel.invokeMethod<bool>('hasAllFilesAccess');
      return granted ?? true;
    } on MissingPluginException {
      return true;
    } on PlatformException {
      return false;
    }
  }

  /// Launches the Android system "All files access" toggle page for AIxPlayer and
  /// resolves with the updated permission state when the user returns.
  static Future<bool> requestAllFilesAccess() async {
    if (!Platform.isAndroid) return true;
    try {
      final granted =
          await _channel.invokeMethod<bool>('requestAllFilesAccess');
      return granted ?? false;
    } on MissingPluginException {
      return true;
    } on PlatformException {
      return false;
    }
  }

  /// Hides or reveals [folderPath] in the system gallery by creating/removing
  /// `.nomedia` and triggering Android's MediaStore / MediaScanner refresh.
  ///
  /// On desktop/test platforms, directly creates or deletes `.nomedia` inside
  /// [folderPath] when it exists on disk.
  static Future<FolderGalleryVisibilityResult> setFolderHiddenFromGallery({
    required String folderPath,
    required bool hidden,
  }) async {
    final trimmed = folderPath.trim();
    if (trimmed.isEmpty) {
      return const FolderGalleryVisibilityResult(
        ok: false,
        errorCode: 'INVALID_PATH',
        message: '无效的文件夹路径',
      );
    }

    if (Platform.isAndroid) {
      try {
        final raw = await _channel.invokeMapMethod<String, dynamic>(
          'setFolderHiddenFromGallery',
          {'folderPath': trimmed, 'hidden': hidden},
        );
        if (raw == null) {
          return FolderGalleryVisibilityResult(
            ok: false,
            resolvedPath: trimmed,
            message: '原生通道未返回结果',
          );
        }
        return FolderGalleryVisibilityResult(
          ok: raw['ok'] == true,
          errorCode: (raw['errorCode'] ?? '').toString(),
          message: (raw['message'] ?? '').toString(),
          resolvedPath: (raw['resolvedPath'] ?? trimmed).toString(),
          needsPermission: raw['needsPermission'] == true,
        );
      } on MissingPluginException {
        return _toggleNomediaDirect(trimmed, hidden: hidden);
      } on PlatformException catch (e) {
        return FolderGalleryVisibilityResult(
          ok: false,
          errorCode: e.code,
          resolvedPath: trimmed,
          needsPermission: true,
          message: e.message ?? '修改文件夹隐藏状态失败',
        );
      }
    }

    return _toggleNomediaDirect(trimmed, hidden: hidden);
  }

  static Future<FolderGalleryVisibilityResult> _toggleNomediaDirect(
    String folderPath, {
    required bool hidden,
  }) async {
    final dir = Directory(folderPath);
    if (!await dir.exists()) {
      return FolderGalleryVisibilityResult(
        ok: false,
        resolvedPath: folderPath,
        message: '未找到本地目录：$folderPath',
      );
    }
    final nomedia = File(p.join(dir.path, '.nomedia'));
    try {
      if (hidden) {
        if (!await nomedia.exists()) {
          await nomedia.create();
        }
        return FolderGalleryVisibilityResult(
          ok: true,
          resolvedPath: dir.path,
          message: '已锁定隐藏（创建 .nomedia）',
        );
      } else {
        if (await nomedia.exists()) {
          await nomedia.delete();
        }
        return FolderGalleryVisibilityResult(
          ok: true,
          resolvedPath: dir.path,
          message: '已取消隐藏（移除 .nomedia）',
        );
      }
    } on FileSystemException catch (e) {
      return FolderGalleryVisibilityResult(
        ok: false,
        resolvedPath: dir.path,
        needsPermission: true,
        message: '权限不足，无法操作 .nomedia：${e.message}',
      );
    }
  }

  /// Directly enumerates video files inside a hidden folder (containing `.nomedia`)
  /// so AIxPlayer keeps discovering and playing them even after MediaStore hides them.
  static Future<List<MediaItem>> scanHiddenFolderVideos({
    required String sourceId,
    required String folderPath,
  }) async {
    final trimmed = folderPath.trim();
    if (trimmed.isEmpty) return const [];

    if (Platform.isAndroid || Platform.isIOS) {
      try {
        final rawList = await _channel.invokeListMethod<Map<dynamic, dynamic>>(
          'scanHiddenFolderVideos',
          {'folderPath': trimmed},
        );
        if (rawList != null && rawList.isNotEmpty) {
          return _parseNativeItems(sourceId, rawList);
        }
      } on MissingPluginException {
        // Fall back to direct Dart directory walking below.
      } on PlatformException {
        // Fall back to direct Dart directory walking below.
      }
    }

    return _walkHiddenFolderDirect(sourceId: sourceId, folderPath: trimmed);
  }

  static List<MediaItem> _parseNativeItems(
    String sourceId,
    List<Map<dynamic, dynamic>> rawList,
  ) {
    return rawList.map((entry) {
      final rel = (entry['relativePath'] ?? '').toString();
      final uri = (entry['uri'] ?? '').toString();
      final title = (entry['title'] ?? 'Video').toString();
      final sizeBytes = (entry['sizeBytes'] as num?)?.toInt() ?? 0;
      final durationMs = (entry['durationMs'] as num?)?.toInt() ?? 0;
      final updatedAtMs = (entry['updatedAtMs'] as num?)?.toInt() ?? 0;
      final modifiedAt = updatedAtMs > 0
          ? DateTime.fromMillisecondsSinceEpoch(updatedAtMs)
          : null;
      return MediaItem(
        id: computeMediaId(sourceId, rel.isNotEmpty ? rel : uri),
        sourceId: sourceId,
        sourceType: MediaSourceType.local,
        relativePath: rel,
        title: title,
        uri: uri,
        sizeBytes: sizeBytes,
        durationMs: durationMs,
        fileModifiedAt: modifiedAt,
        updatedAt: modifiedAt,
      );
    }).toList(growable: false);
  }

  static Future<List<MediaItem>> _walkHiddenFolderDirect({
    required String sourceId,
    required String folderPath,
  }) async {
    final rootDir = Directory(folderPath);
    if (!await rootDir.exists()) return const [];
    final results = <MediaItem>[];
    final seenUris = <String>{};
    final folderName = p.basename(rootDir.path);

    Future<void> walk(Directory dir) async {
      try {
        await for (final entity in dir.list(followLinks: false)) {
          final base = p.basename(entity.path);
          if (base.startsWith('.')) continue;
          if (entity is Directory) {
            await walk(entity);
          } else if (entity is File) {
            final ext = p.extension(base).toLowerCase();
            if (!kSupportedVideoExtensions.contains(ext)) continue;
            if (!seenUris.add(entity.path)) continue;
            try {
              final stat = await entity.stat();
              final subRel = p.relative(entity.path, from: rootDir.path);
              final relativePath =
                  p.posix.join(folderName, subRel.replaceAll('\\', '/'));
              results.add(
                MediaItem(
                  id: computeMediaId(sourceId, relativePath),
                  sourceId: sourceId,
                  sourceType: MediaSourceType.local,
                  relativePath: relativePath,
                  title: p.basenameWithoutExtension(base),
                  uri: entity.path,
                  sizeBytes: stat.size,
                  fileModifiedAt: stat.modified,
                  updatedAt: stat.modified,
                ),
              );
            } on FileSystemException {
              // Skip unreadable file.
            }
          }
        }
      } on FileSystemException {
        // Skip restricted subdirectory.
      }
    }

    await walk(rootDir);
    return results;
  }

  /// Moves a local video file into [targetDir] with Android 11+ permission
  /// checks and MediaScanner indexing. Returns `null` when unsupported so
  /// desktop/test callers can use direct `dart:io` fallback.
  static Future<LocalVideoMoveResult?> moveLocalVideo({
    required String sourcePath,
    required String targetDir,
    required String fileName,
    bool overwrite = false,
  }) async {
    if (!Platform.isAndroid) return null;
    try {
      final raw = await _channel.invokeMapMethod<String, dynamic>(
        'moveLocalVideo',
        {
          'sourcePath': sourcePath,
          'targetDir': targetDir,
          'fileName': fileName,
          'overwrite': overwrite,
        },
      );
      if (raw == null) return null;
      return LocalVideoMoveResult(
        ok: raw['ok'] == true,
        skipped: raw['skipped'] == true,
        needsPermission: raw['needsPermission'] == true,
        errorCode: (raw['errorCode'] ?? '').toString(),
        message: (raw['message'] ?? '').toString(),
        destPath: (raw['destPath'] ?? '').toString(),
        finalFileName: (raw['finalFileName'] ?? fileName).toString(),
      );
    } on MissingPluginException {
      return null;
    } on PlatformException catch (e) {
      return LocalVideoMoveResult(
        ok: false,
        errorCode: e.code,
        message: e.message ?? 'moveLocalVideo failed',
      );
    }
  }

  /// Decodes and resizes raw image [bytes] (JPG/PNG/WebP) to fit within
  /// [maxDim] pixels on Android's native `BitmapFactory` and writes a compact
  /// JPEG to [outputPath]. Returns `false` when unsupported or failed so
  /// callers can fall back to writing raw bytes.
  static Future<bool> resizeImageToJpeg({
    required Uint8List bytes,
    required String outputPath,
    int maxDim = 480,
    int quality = 82,
  }) async {
    if (!Platform.isAndroid || bytes.isEmpty || outputPath.isEmpty) return false;
    try {
      final ok = await _channel.invokeMethod<bool>(
        'resizeImageToJpeg',
        {
          'bytes': bytes,
          'outputPath': outputPath,
          'maxDim': maxDim,
          'quality': quality,
        },
      );
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}
