/*
 * Copyright (c) 2019-2026 北京简单一点科技有限公司, All rights reserved.
 */

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../models/media_item.dart';
import '../media_source.dart';
import 'local_media_bridge.dart';

/// iOS keeps original URIs until purge. Only older versions moved files.
class IosLocalTrash {
  const IosLocalTrash({
    this.deletePhotos = LocalMediaBridge.deleteMediaItems,
    this.documents = getApplicationDocumentsDirectory,
    this.support = getApplicationSupportDirectory,
  });

  final Future<bool?> Function(List<String>) deletePhotos;
  final Future<Directory> Function() documents;
  final Future<Directory> Function() support;

  Map<String, String> mark(List<MediaItem> items) => {
    for (final item in items) item.id: item.uri,
  };

  // An iOS upgrade can change the UUID of the app's data container.
  Future<String> _path(String uri) async {
    final raw = uri.startsWith('file://') ? Uri.parse(uri).toFilePath() : uri;
    if ((!p.posix.isAbsolute(raw) && !p.isAbsolute(raw)) ||
        p.split(raw).contains('..')) {
      throw const FileSystemException('无法确定本地文件位置');
    }
    final parts = RegExp(
      r'^/(?:private/)?var/mobile/Containers/Data/Application/[^/]+/(Documents|Library/Application Support)/(.+)$',
    ).firstMatch(raw);
    if (parts == null) return raw;
    final base = parts[1] == 'Documents' ? await documents() : await support();
    return p.normalize(p.join(base.path, parts[2]!));
  }

  Future<String> restore(MediaItem item, {String? customRoot}) async {
    if (item.uri.startsWith('phasset://')) return item.uri;
    final path = await _path(item.uri);
    final parent = p.dirname(path);
    if (p.basename(parent) != kSwipeTrashFolderName) return path;

    // Device-wide imports used a sibling bin. Explicit sources used a root bin.
    final root = p.dirname(parent);
    final name = p.basename(item.relativePath);
    if (name.isEmpty ||
        name == '.' ||
        name == '..' ||
        p.isAbsolute(item.relativePath) ||
        p.split(item.relativePath).contains('..')) {
      throw const FileSystemException('无法确定原文件名');
    }
    var target = p.join(root, name);
    if (customRoot != null) {
      if (!p.equals(root, await _path(customRoot))) {
        throw const FileSystemException('无法确定原目录，已保留待清理文件');
      }
      target = p.normalize(p.join(root, item.relativePath));
    }
    if (!await Directory(p.dirname(target)).exists() ||
        await FileSystemEntity.type(path, followLinks: false) !=
            FileSystemEntityType.file ||
        await FileSystemEntity.type(target, followLinks: false) !=
            FileSystemEntityType.notFound) {
      throw const FileSystemException('原目录或文件不可用，或已有同名文件，已保留待清理记录');
    }
    final source = File(path);
    if (item.sizeBytes > 0 && await source.length() != item.sizeBytes) {
      throw const FileSystemException('文件大小已变化，已保留原文件');
    }
    return (await source.rename(target)).path;
  }

  /// Submit every photo ID in one transaction before touching any app files.
  Future<Set<String>> purge(List<MediaItem> items) async {
    final photos = items.where((e) => e.uri.startsWith('phasset://')).toList();
    final removed = <String>{};
    if (photos.isNotEmpty) {
      final ok = await deletePhotos(photos.map((e) => e.uri).toSet().toList());
      if (ok == false) throw const MediaTrashCancelledException();
      if (ok != true) throw StateError('无法确认相册删除结果，已停止清理');
      removed.addAll(photos.map((e) => e.id));
    }
    final deletedPaths = <String>{};
    for (final item in items) {
      if (item.uri.startsWith('phasset://')) continue;
      try {
        final path = await _path(item.uri);
        if (!deletedPaths.contains(path)) {
          if (await FileSystemEntity.type(path, followLinks: false) !=
              FileSystemEntityType.file) {
            continue;
          }
          final file = File(path);
          if (item.isTrashed &&
              item.sizeBytes > 0 &&
              await file.length() != item.sizeBytes) {
            continue;
          }
          await file.delete();
          deletedPaths.add(path);
        }
        removed.add(item.id);
      } on Exception {
        // A failed path lookup must not discard earlier successful deletions.
        continue;
      } on UnsupportedError {
        continue;
      }
    }
    return removed;
  }
}
