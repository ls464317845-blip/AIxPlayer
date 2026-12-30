import 'dart:io';

/// Returns `true` if [uri] is a local filesystem path whose file exists,
/// `false` if it is a local filesystem path that definitively does not exist,
/// or `null` if [uri] is not a direct filesystem path (e.g. `content://`,
/// `mock://`, `http://`, `smb://`) or cannot be checked safely.
Future<bool?> probeLocalFileExists(String uri) async {
  final trimmed = uri.trim();
  if (trimmed.isEmpty) return null;

  String path;
  if (trimmed.startsWith('file://')) {
    final parsed = Uri.tryParse(trimmed);
    if (parsed == null) return null;
    try {
      path = parsed.toFilePath();
    } catch (_) {
      return null;
    }
  } else if (trimmed.startsWith('content://') ||
      trimmed.startsWith('phasset://') ||
      trimmed.startsWith('http://') ||
      trimmed.startsWith('https://') ||
      trimmed.startsWith('smb://') ||
      trimmed.startsWith('mock://') ||
      trimmed.startsWith('webdav://') ||
      trimmed.startsWith('dav://')) {
    return null;
  } else if (trimmed.startsWith('/') ||
      RegExp(r'^[a-zA-Z]:[\\/]').hasMatch(trimmed)) {
    path = trimmed;
  } else {
    return null;
  }

  try {
    return await File(path).exists();
  } on FileSystemException {
    return null;
  } catch (_) {
    return null;
  }
}
