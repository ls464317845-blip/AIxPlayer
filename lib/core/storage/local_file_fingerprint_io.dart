import 'dart:io';

/// Computes a fast head+tail byte fingerprint for a local file by reading the
/// first 64 KB and last 64 KB (plus file length). Returns `null` if unreadable.
Future<String?> computeLocalHeadTailFingerprint(String uriOrPath) async {
  try {
    final path = uriOrPath.startsWith('file://')
        ? Uri.parse(uriOrPath).toFilePath()
        : uriOrPath;
    final file = File(path);
    if (!await file.exists()) return null;
    final length = await file.length();
    if (length <= 0) return null;

    const sampleSize = 64 * 1024;
    final raf = await file.open();
    try {
      final headLen = length < sampleSize ? length : sampleSize;
      final headBytes = await raf.read(headLen);

      var hash = length.hashCode;
      for (var i = 0; i < headBytes.length; i += 4) {
        hash = 0x1fffffff & (hash * 31 + headBytes[i]);
      }

      if (length > sampleSize) {
        final tailOffset = length - sampleSize;
        await raf.setPosition(tailOffset);
        final tailBytes = await raf.read(sampleSize);
        for (var i = 0; i < tailBytes.length; i += 4) {
          hash = 0x1fffffff & (hash * 31 + tailBytes[i]);
        }
      }
      return '${length}_$hash';
    } finally {
      await raf.close();
    }
  } catch (_) {
    return null;
  }
}
