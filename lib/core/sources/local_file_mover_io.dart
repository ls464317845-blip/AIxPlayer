import 'dart:io';

import 'package:path/path.dart' as p;

import '../models/media_item.dart';
import 'media_source.dart';
import 'native/local_media_bridge.dart';

/// Result of moving a local video file to another directory.
class LocalMoveOutcome {
  const LocalMoveOutcome({
    required this.ok,
    this.skipped = false,
    this.needsPermission = false,
    this.destPath = '',
    this.relativePath = '',
    this.finalFileName = '',
    this.errorMessage = '',
  });

  final bool ok;
  final bool skipped;
  final bool needsPermission;
  final String destPath;
  final String relativePath;
  final String finalFileName;
  final String errorMessage;
}

/// Checks whether the platform has permission to move local videos across
/// folders (`MANAGE_EXTERNAL_STORAGE` on Android 11+).
Future<bool> hasLocalMovePermission() => LocalMediaBridge.hasAllFilesAccess();

/// Requests permission to move local videos across folders on Android 11+.
Future<bool> requestLocalMovePermission() =>
    LocalMediaBridge.requestAllFilesAccess();

/// Returns a sensible default root directory for local folder browsing.
String resolveLocalMoveRoot(String sourceRootPath) {
  final trimmed = sourceRootPath.trim();
  if (trimmed.isEmpty || trimmed == kDefaultDeviceMediaRoot) {
    if (Platform.isAndroid) return '/storage/emulated/0';
    return Directory.current.path;
  }
  if (trimmed.startsWith('content://') && trimmed.contains('/tree/')) {
    final decoded = Uri.decodeFull(trimmed);
    final docId = decoded.substring(decoded.indexOf('/tree/') + 6);
    final colonIdx = docId.indexOf(':');
    if (colonIdx != -1) {
      final volume = docId.substring(0, colonIdx);
      final sub = docId.substring(colonIdx + 1).replaceAll(RegExp(r'^/+|/+$'), '');
      if (volume.toLowerCase() == 'primary') {
        return sub.isEmpty ? '/storage/emulated/0' : '/storage/emulated/0/$sub';
      }
      return sub.isEmpty ? '/storage/$volume' : '/storage/$volume/$sub';
    }
  }
  return trimmed;
}

/// Lists direct non-hidden subdirectories inside [dirPath].
Future<List<String>> listLocalSubdirectories(String dirPath) async {
  final dir = Directory(dirPath);
  if (!await dir.exists()) return const <String>[];
  final names = <String>[];
  try {
    await for (final entity in dir.list(followLinks: false)) {
      if (entity is! Directory) continue;
      final name = p.basename(entity.path);
      if (name.isEmpty ||
          name.startsWith('.') ||
          isIgnoredNasSystemFolderName(name)) {
        continue;
      }
      names.add(name);
    }
  } on FileSystemException {
    // Return what could be read or empty list.
  }
  names.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  return names;
}

/// Ensures [dirPath] exists on disk.
Future<void> ensureLocalDirectory(String dirPath) async {
  final dir = Directory(dirPath);
  if (!await dir.exists()) {
    await dir.create(recursive: true);
  }
}

/// Computes a relative path from [rootDir] to [fullPath] using `/` separators.
String computeLocalRelativePath(String rootDir, String fullPath) {
  final normRoot = p.normalize(rootDir);
  final normFull = p.normalize(fullPath);
  if (p.isWithin(normRoot, normFull)) {
    return p.relative(normFull, from: normRoot).replaceAll('\\', '/');
  }
  return p.basename(normFull);
}

String _resolveLocalFileName(MediaItem item) {
  final rel = item.relativePath.replaceAll('\\', '/');
  final fromRel = rel.contains('/') ? rel.split('/').last : rel;
  if (fromRel.contains('.') && !fromRel.endsWith('.')) {
    return fromRel;
  }
  final uriPath = item.uri.startsWith('file://')
      ? Uri.parse(item.uri).path
      : item.uri;
  final fromUri = p.basename(uriPath);
  if (fromUri.contains('.') && !fromUri.endsWith('.') && !item.uri.startsWith('content://')) {
    return fromUri;
  }
  final safeTitle = item.title.replaceAll(RegExp(r'[/\\:*?"<>|]'), '_').trim();
  return safeTitle.isEmpty ? 'video_${item.id.substring(0, 8)}.mp4' : '$safeTitle.mp4';
}

/// Moves a local [item] into [targetDirPath], honoring [conflictPolicy].
Future<LocalMoveOutcome> moveLocalVideoFile({
  required MediaItem item,
  required String targetDirPath,
  required String sourceRootPath,
  UploadConflictPolicy conflictPolicy = UploadConflictPolicy.autoRename,
}) async {
  final rootDir = resolveLocalMoveRoot(sourceRootPath);
  final fileName = _resolveLocalFileName(item);
  var finalName = fileName;

  final destDir = Directory(targetDirPath);
  if (!await destDir.exists()) {
    try {
      await destDir.create(recursive: true);
    } on FileSystemException catch (e) {
      return LocalMoveOutcome(
        ok: false,
        errorMessage: e.message,
      );
    }
  }

  final rawSrcPath = item.uri.startsWith('file://')
      ? Uri.parse(item.uri).path
      : item.uri;
  if (!rawSrcPath.startsWith('content://') &&
      p.normalize(p.dirname(rawSrcPath)) == p.normalize(targetDirPath)) {
    return LocalMoveOutcome(
      ok: true,
      skipped: true,
      destPath: rawSrcPath,
      relativePath: item.relativePath,
      finalFileName: fileName,
    );
  }

  final candidatePath = p.join(targetDirPath, fileName);
  if (await File(candidatePath).exists()) {
    if (conflictPolicy == UploadConflictPolicy.skip) {
      return LocalMoveOutcome(
        ok: true,
        skipped: true,
        destPath: rawSrcPath,
        relativePath: item.relativePath,
        finalFileName: fileName,
      );
    }
    if (conflictPolicy == UploadConflictPolicy.autoRename) {
      finalName = await resolveUniqueRemoteFileName(
        relativeDir: '',
        fileName: fileName,
        exists: (rel) => File(p.join(targetDirPath, rel)).exists(),
      );
    }
  }

  if (Platform.isAndroid) {
    final nativeRes = await LocalMediaBridge.moveLocalVideo(
      sourcePath: item.uri,
      targetDir: targetDirPath,
      fileName: finalName,
      overwrite: conflictPolicy == UploadConflictPolicy.overwrite,
    );
    if (nativeRes != null) {
      if (!nativeRes.ok) {
        return LocalMoveOutcome(
          ok: false,
          needsPermission: nativeRes.needsPermission,
          errorMessage: nativeRes.message,
        );
      }
      final dest = nativeRes.destPath;
      return LocalMoveOutcome(
        ok: true,
        skipped: nativeRes.skipped,
        destPath: dest,
        relativePath: computeLocalRelativePath(rootDir, dest),
        finalFileName: nativeRes.finalFileName.isNotEmpty
            ? nativeRes.finalFileName
            : finalName,
      );
    }
  }

  // Desktop / unit test direct filesystem fallback.
  final srcFile = File(rawSrcPath);
  if (!await srcFile.exists()) {
    return LocalMoveOutcome(
      ok: false,
      errorMessage: 'Source file does not exist: $rawSrcPath',
    );
  }
  final dstPath = p.join(targetDirPath, finalName);
  final dstFile = File(dstPath);
  if (p.normalize(srcFile.path) == p.normalize(dstFile.path)) {
    return LocalMoveOutcome(
      ok: true,
      skipped: true,
      destPath: dstPath,
      relativePath: computeLocalRelativePath(rootDir, dstPath),
      finalFileName: finalName,
    );
  }
  try {
    if (await dstFile.exists() &&
        conflictPolicy == UploadConflictPolicy.overwrite) {
      await dstFile.delete();
    }
    try {
      await srcFile.rename(dstPath);
    } on FileSystemException {
      await srcFile.copy(dstPath);
      await srcFile.delete();
    }
    return LocalMoveOutcome(
      ok: true,
      destPath: dstPath,
      relativePath: computeLocalRelativePath(rootDir, dstPath),
      finalFileName: finalName,
    );
  } on FileSystemException catch (e) {
    return LocalMoveOutcome(
      ok: false,
      errorMessage: e.message,
    );
  }
}
