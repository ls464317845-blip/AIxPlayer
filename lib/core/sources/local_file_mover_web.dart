import '../models/media_item.dart';
import 'media_source.dart';

/// Result of moving a local video file to another directory (Web stub).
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

Future<bool> hasLocalMovePermission() async => false;

Future<bool> requestLocalMovePermission() async => false;

String resolveLocalMoveRoot(String sourceRootPath) => sourceRootPath;

Future<List<String>> listLocalSubdirectories(String dirPath) async =>
    const <String>[];

Future<void> ensureLocalDirectory(String dirPath) async {
  throw UnsupportedError('Local folder move is not supported on Web.');
}

String computeLocalRelativePath(String rootDir, String fullPath) => fullPath;

Future<LocalMoveOutcome> moveLocalVideoFile({
  required MediaItem item,
  required String targetDirPath,
  required String sourceRootPath,
  UploadConflictPolicy conflictPolicy = UploadConflictPolicy.autoRename,
}) async {
  return const LocalMoveOutcome(
    ok: false,
    errorMessage: 'Local folder move is not supported on Web.',
  );
}
