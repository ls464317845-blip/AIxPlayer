import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../metadata/nfo_parser.dart';
import '../../models/media_item.dart';
import '../../models/source_config.dart';
import '../media_source.dart';
import 'ios_local_trash.dart';
import 'local_media_bridge.dart';

/// Local filesystem [MediaSource] scanning either the whole device's default
/// media library (`mediastore://all`) or a user-selected directory (e.g. `DCIM`).
///
/// Combines Android `MediaStore` + runtime `READ_MEDIA_VIDEO` permission with
/// resilient recursive directory walking, and skips hidden folders & `.swipe_trash`.
class LocalFolderSource implements MediaSource {
  LocalFolderSource(
    this.config, {
    this.hiddenFolderPaths = const [],
  });

  @override
  final SourceConfig config;

  /// Optional list of hidden folders (containing `.nomedia`) that should be
  /// scanned directly and merged even if Android MediaStore omits them.
  final List<String> hiddenFolderPaths;

  @override
  String get id => config.id;

  @override
  String get displayName => config.name;

  @override
  MediaSourceType get type => MediaSourceType.local;

  @override
  bool get isReadOnly => false;

  @override
  bool get supportsPagination => false;

  @override
  Future<List<MediaItem>> fetchPage({int page = 1, String? query}) async =>
      page == 1 ? scanMedia() : const [];

  @override
  Future<({Uri uri, Map<String, String> headers})> resolvePlayableStream(
    MediaItem item,
  ) async {
    final uri = await resolvePlayableUri(item);
    return (uri: uri, headers: const <String, String>{});
  }

  bool get _isDeviceDefault => config.rootPath == kDefaultDeviceMediaRoot;

  String get _resolvedRootPath {
    final raw = config.rootPath.trim();
    if (raw.startsWith('content://') && raw.contains('/tree/')) {
      final decoded = Uri.decodeFull(raw);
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
    return raw;
  }

  Directory get _rootDir => Directory(_resolvedRootPath);
  Directory get _trashDir => _isDeviceDefault
      ? Directory('/storage/emulated/0/$kSwipeTrashFolderName')
      : Directory(p.join(_resolvedRootPath, kSwipeTrashFolderName));

  @override
  Future<List<MediaItem>> scanMedia() async {
    await LocalMediaBridge.requestVideoPermission();

    final seenUris = <String>{};
    final results = <MediaItem>[];

    // 1. Query Android MediaStore first (handles Scoped Storage & DCIM/Movies/Download).
    // The PhotoKit channel returns the entire library, irrespective of folder.
    final mediaStoreItems = Platform.isIOS && !_isDeviceDefault
        ? const <MediaItem>[]
        : await LocalMediaBridge.queryMediaStoreVideos(
            sourceId: id,
            folderPath: _isDeviceDefault ? null : _resolvedRootPath,
          );
    for (final item in mediaStoreItems) {
      if (seenUris.add(item.uri)) {
        results.add(item);
      }
    }

    // 2. Also walk filesystem directly when scanning an explicit folder path
    //    (covers desktop platforms, unit tests, and non-indexed files).
    if (!_isDeviceDefault && await _rootDir.exists()) {
      await _walkDirectory(_rootDir, results, seenUris, baseRoot: _resolvedRootPath);
    } else if (_isDeviceDefault && Platform.isIOS) {
      // On iOS, scan the app's user-visible Documents/ sandbox folder
      // (Files app -> On My iPhone -> AIxPlayer, plus browser downloads).
      try {
        final docsDir = await getApplicationDocumentsDirectory();
        if (await docsDir.exists()) {
          await _walkDirectory(
            docsDir,
            results,
            seenUris,
            baseRoot: docsDir.path,
          );
        }
      } catch (_) {}
    }

    // 3. Merge videos from hidden (`.nomedia`) folders that MediaStore omits.
    for (final hiddenPath in hiddenFolderPaths) {
      final hiddenItems = await LocalMediaBridge.scanHiddenFolderVideos(
        sourceId: id,
        folderPath: hiddenPath,
      );
      for (final item in hiddenItems) {
        if (seenUris.add(item.uri)) {
          results.add(item);
        }
      }
    }

    return results;
  }

  Future<void> _walkDirectory(
    Directory dir,
    List<MediaItem> out,
    Set<String> seenUris, {
    required String baseRoot,
  }) async {
    try {
      final entities = await dir.list(followLinks: false).toList();
      final siblingFiles = <String, File>{};
      final subDirs = <Directory>[];
      for (final entity in entities) {
        final base = p.basename(entity.path);
        if (base.startsWith('.')) continue;
        if (entity is Directory) {
          subDirs.add(entity);
        } else if (entity is File) {
          siblingFiles[base] = entity;
        }
      }

      for (final entry in siblingFiles.entries) {
        final base = entry.key;
        final file = entry.value;
        final ext = p.extension(base).toLowerCase();
        if (!kSupportedVideoExtensions.contains(ext)) continue;
        if (!seenUris.add(file.path)) continue;
        try {
          final stat = await file.stat();
          final relativePath = p.relative(file.path, from: baseRoot);

          var title = p.basenameWithoutExtension(base);
          var summary = '';
          var tags = const <String>[];
          final nfoName = NfoParser.findNfoFileName(base, siblingFiles.keys);
          if (nfoName != null) {
            final nfoFile = siblingFiles[nfoName];
            if (nfoFile != null && (await nfoFile.length()) <= 512 * 1024) {
              try {
                final xml = await nfoFile.readAsString(encoding: utf8);
                final parsed = NfoParser.parse(xml);
                if (parsed.title.isNotEmpty) title = parsed.title;
                summary = parsed.summary;
                tags = parsed.tags;
              } catch (_) {}
            }
          }

          final posterName =
              NfoParser.findPosterFileName(base, siblingFiles.keys);
          final posterPath =
              posterName != null ? siblingFiles[posterName]?.path : null;

          out.add(
            MediaItem(
              id: computeMediaId(id, relativePath),
              sourceId: id,
              sourceType: MediaSourceType.local,
              relativePath: relativePath.replaceAll('\\', '/'),
              title: title,
              uri: file.path,
              sizeBytes: stat.size,
              aiSummary: summary,
              tags: tags,
              thumbnailPath: posterPath,
              fileModifiedAt: stat.modified,
              updatedAt: stat.modified,
            ),
          );
        } on FileSystemException {
          // Skip unreadable entry without aborting the directory scan.
        }
      }

      for (final sub in subDirs) {
        await _walkDirectory(sub, out, seenUris, baseRoot: baseRoot);
      }
    } on FileSystemException {
      // Skip restricted subdirectory (e.g. Android/data or .tmfs).
    }
  }

  @override
  Future<Uri> resolvePlayableUri(MediaItem item) async {
    if (item.uri.startsWith('content://')) {
      return Uri.parse(item.uri);
    }
    if (item.uri.startsWith('phasset://')) {
      final resolved = await LocalMediaBridge.resolvePhotoAssetPath(item.uri);
      if (resolved != null && resolved.isNotEmpty) {
        return Uri.file(resolved);
      }
    }
    return Uri.file(item.uri);
  }

  @override
  Future<String> moveToTrash(MediaItem item) async {
    final moved = await moveManyToTrash([item]);
    return moved[item.id] ?? item.uri;
  }

  @override
  Future<Map<String, String>> moveManyToTrash(List<MediaItem> items) async {
    if (items.isEmpty) return const {};
    if (Platform.isIOS) return const IosLocalTrash().mark(items);
    // Android 11+: scoped storage forbids renaming media owned by other apps,
    // so batch via MediaStore.createTrashRequest (1 system confirmation dialog).
    final system = await LocalMediaBridge.trashMediaItems(
      items.map((e) => e.uri).toList(growable: false),
      trash: true,
    );
    if (system == true) {
      return {for (final item in items) item.id: item.uri};
    }
    if (system == false) {
      throw const MediaTrashCancelledException();
    }

    final result = <String, String>{};
    for (final item in items) {
      result[item.id] = await _moveSingleFileToTrash(item);
    }
    return result;
  }

  Future<String> _moveSingleFileToTrash(MediaItem item) async {
    final sourceFile = File(item.uri);
    if (!await sourceFile.exists()) {
      return item.uri;
    }
    final trashDir = _isDeviceDefault
        ? Directory(p.join(p.dirname(item.uri), kSwipeTrashFolderName))
        : _trashDir;
    if (!await trashDir.exists()) {
      await trashDir.create(recursive: true);
    }
    final nomedia = File(p.join(trashDir.path, '.nomedia'));
    if (!await nomedia.exists()) {
      await nomedia.create();
    }

    var targetPath = p.join(trashDir.path, p.basename(sourceFile.path));
    if (await File(targetPath).exists()) {
      final stamp = DateTime.now().millisecondsSinceEpoch;
      final stem = p.basenameWithoutExtension(sourceFile.path);
      final ext = p.extension(sourceFile.path);
      targetPath = p.join(trashDir.path, '${stem}_$stamp$ext');
    }

    final moved = await sourceFile.rename(targetPath);
    return moved.path;
  }

  @override
  Future<String> restoreFromTrash(MediaItem item) async {
    if (Platform.isIOS) {
      return const IosLocalTrash().restore(item,
          customRoot: _isDeviceDefault ? null : _resolvedRootPath);
    }
    final restored = await restoreManyFromTrash([item]);
    return restored[item.id] ?? item.uri;
  }

  @override
  Future<Map<String, String>> restoreManyFromTrash(
    List<MediaItem> items,
  ) async {
    if (items.isEmpty) return const {};
    if (Platform.isIOS) {
      final restored = <String, String>{};
      for (final item in items) {
        try {
          restored[item.id] = await restoreFromTrash(item);
        } on FileSystemException {
          // Preserve failed rows without losing already restored files.
        }
      }
      return restored;
    }
    final system = await LocalMediaBridge.trashMediaItems(
      items.map((e) => e.uri).toList(growable: false),
      trash: false,
    );
    if (system == true) {
      return {for (final item in items) item.id: item.uri};
    }
    if (system == false) {
      throw const MediaTrashCancelledException();
    }

    final result = <String, String>{};
    for (final item in items) {
      result[item.id] = await _restoreSingleFileFromTrash(item);
    }
    return result;
  }

  Future<String> _restoreSingleFileFromTrash(MediaItem item) async {
    final trashedFile = File(item.uri);
    final baseRoot = _isDeviceDefault ? '/storage/emulated/0' : _resolvedRootPath;
    final originalPath = p.join(baseRoot, item.relativePath);
    if (!await trashedFile.exists()) {
      return originalPath;
    }
    final parent = Directory(p.dirname(originalPath));
    if (!await parent.exists()) {
      await parent.create(recursive: true);
    }
    final restored = await trashedFile.rename(originalPath);
    return restored.path;
  }

  @override
  Future<int> emptyTrash() async {
    if (Platform.isIOS) return 0; // Purge only the confirmed database selection.
    if (!await _trashDir.exists()) return 0;
    var removed = 0;
    await for (final entity in _trashDir.list(followLinks: false)) {
      if (p.basename(entity.path) == '.nomedia') continue;
      if (entity is File) {
        await entity.delete();
        removed++;
      }
    }
    return removed;
  }

  @override
  Future<bool> deletePermanently(MediaItem item) async {
    final deleted = await deleteManyPermanently([item]);
    return deleted.contains(item.id);
  }

  @override
  Future<Set<String>> deleteManyPermanently(List<MediaItem> items) async {
    if (items.isEmpty) return const {};
    if (Platform.isIOS) return const IosLocalTrash().purge(items);
    final system = await LocalMediaBridge.deleteMediaItems(
      items.map((e) => e.uri).toList(growable: false),
    );
    if (system == true) {
      return {for (final item in items) item.id};
    }
    if (system == false) {
      throw const MediaTrashCancelledException();
    }

    final removed = <String>{};
    for (final item in items) {
      final file = File(item.uri);
      if (!await file.exists()) continue;
      await file.delete();
      removed.add(item.id);
    }
    return removed;
  }

  @override
  Future<void> dispose() async {}
}
