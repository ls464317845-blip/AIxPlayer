import 'package:path/path.dart' as p;

import '../models/media_item.dart';

/// Prefix marking a `MediaItem.thumbnailPath` that points to a pre-generated
/// sidecar image stored on a remote NAS (SMB / WebDAV / NFS) rather than a
/// local disk path.
const String kRemoteSidecarThumbPrefix = 'aix-remote-thumb://';

/// Default preview subfolder names checked under each video's directory.
const String kDefaultRemoteThumbnailFolders =
    '预览, .thumbnails, thumbs, thumbnails';

/// Image extensions recognized as pre-generated sidecar thumbnails.
const Set<String> kSupportedThumbnailImageExtensions = {
  '.jpg',
  '.jpeg',
  '.png',
  '.webp',
};

const List<String> _kPreferredImageExtOrder = [
  '.jpg',
  '.jpeg',
  '.webp',
  '.png',
];

/// Encodes a protocol-specific remote image reference into `thumbnailPath`.
String encodeRemoteSidecarThumbPath(String remoteRef) {
  if (remoteRef.startsWith(kRemoteSidecarThumbPrefix)) return remoteRef;
  return '$kRemoteSidecarThumbPrefix$remoteRef';
}

/// Returns `true` when [path] is a remote sidecar thumbnail reference.
bool isRemoteSidecarThumbPath(String? path) {
  return path != null && path.startsWith(kRemoteSidecarThumbPrefix);
}

/// Decodes the raw protocol-specific remote image reference from [path].
String decodeRemoteSidecarThumbPath(String path) {
  if (path.startsWith(kRemoteSidecarThumbPrefix)) {
    return path.substring(kRemoteSidecarThumbPrefix.length);
  }
  return path;
}

/// Parses comma / Chinese-comma / semicolon / newline separated preview folder
/// names into a deduplicated list.
List<String> parseRemoteThumbnailFolderNames(String raw) {
  final parts = raw.split(RegExp(r'[,，;\n\r]+'));
  final seen = <String>{};
  final result = <String>[];
  for (final part in parts) {
    final trimmed = part.trim().replaceAll('\\', '/').replaceAll('/', '');
    if (trimmed.isEmpty) continue;
    final key = trimmed.toLowerCase();
    if (seen.add(key)) {
      result.add(trimmed);
    }
  }
  return result;
}

/// Returns whether [folderName] matches any configured preview folder name
/// (case-insensitive).
bool isConfiguredPreviewFolderName(
  String folderName,
  List<String> previewFolderNames,
) {
  final target = folderName.trim().toLowerCase();
  if (target.isEmpty) return false;
  for (final name in previewFolderNames) {
    if (name.toLowerCase() == target) return true;
  }
  return false;
}

/// Lightweight in-memory directory index built during a NAS scan (zero extra
/// network requests) to match videos against pre-generated sibling or
/// preview-subfolder thumbnail images.
class RemoteThumbnailIndex {
  /// Map of normalized parent dir (lowercase, forward slashes, `''` for root)
  /// -> `{ lowerFileName : remoteRef }`.
  final Map<String, Map<String, String>> _imagesByDir = {};

  bool get isEmpty => _imagesByDir.isEmpty;

  static String _normalizeDir(String relPath) {
    final unified = relPath.replaceAll('\\', '/');
    final idx = unified.lastIndexOf('/');
    if (idx <= 0) return '';
    return unified.substring(0, idx).toLowerCase();
  }

  static String _fileName(String relPath) {
    final unified = relPath.replaceAll('\\', '/');
    final idx = unified.lastIndexOf('/');
    return idx < 0 ? unified : unified.substring(idx + 1);
  }

  /// Records a discovered image file during directory traversal.
  void addImage({
    required String relativePath,
    required String remoteRef,
  }) {
    final ext = p.extension(relativePath).toLowerCase();
    if (!kSupportedThumbnailImageExtensions.contains(ext)) return;
    final dirKey = _normalizeDir(relativePath);
    final fileKey = _fileName(relativePath).toLowerCase();
    if (fileKey.isEmpty) return;
    (_imagesByDir[dirKey] ??= <String, String>{})[fileKey] = remoteRef;
  }

  String? _findInDir(String dirKey, String lowerStem) {
    final files = _imagesByDir[dirKey];
    if (files == null || files.isEmpty) return null;
    for (final suffix in const ['', '-poster', '-thumb']) {
      for (final ext in _kPreferredImageExtOrder) {
        final hit = files['$lowerStem$suffix$ext'];
        if (hit != null) return hit;
      }
    }
    return null;
  }

  /// Resolves a matching remote image reference for [videoRelativePath],
  /// checking the video's own directory first, then each configured preview
  /// subfolder (`<videoDir>/<folderName>/`).
  String? resolveForVideo({
    required String videoRelativePath,
    required List<String> previewFolderNames,
  }) {
    if (_imagesByDir.isEmpty) return null;
    final fileName = _fileName(videoRelativePath);
    final lowerStem = p.basenameWithoutExtension(fileName).toLowerCase();
    if (lowerStem.isEmpty) return null;

    final dirKey = _normalizeDir(videoRelativePath);
    final directHit = _findInDir(dirKey, lowerStem);
    if (directHit != null) return encodeRemoteSidecarThumbPath(directHit);

    for (final folder in previewFolderNames) {
      final sub = folder.toLowerCase();
      if (sub.isEmpty) continue;
      final subDirKey = dirKey.isEmpty ? sub : '$dirKey/$sub';
      final subHit = _findInDir(subDirKey, lowerStem);
      if (subHit != null) return encodeRemoteSidecarThumbPath(subHit);
    }
    return null;
  }

  /// Attaches matched remote sidecar thumbnail references to [items] whose
  /// `thumbnailPath` is currently empty. Returns the updated list and the
  /// subset of items that received a new sidecar thumbnail.
  ({List<MediaItem> all, List<MediaItem> updated}) attachToItems(
    List<MediaItem> items, {
    required List<String> previewFolderNames,
  }) {
    if (_imagesByDir.isEmpty || items.isEmpty) {
      return (all: items, updated: const []);
    }
    final updated = <MediaItem>[];
    final out = List<MediaItem>.generate(items.length, (i) {
      final item = items[i];
      if (item.thumbnailPath != null &&
          item.thumbnailPath!.isNotEmpty &&
          !isRemoteSidecarThumbPath(item.thumbnailPath)) {
        return item;
      }
      final match = resolveForVideo(
        videoRelativePath: item.relativePath,
        previewFolderNames: previewFolderNames,
      );
      if (match == null || match == item.thumbnailPath) return item;
      final next = item.copyWith(thumbnailPath: match);
      updated.add(next);
      return next;
    });
    return (all: out, updated: updated);
  }
}
