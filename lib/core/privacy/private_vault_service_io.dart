import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../browser/local_video_downloader_io.dart';
import '../models/media_item.dart';
import '../sources/media_source.dart';

/// Metadata for a video stored inside the isolated private vault.
class PrivateVaultItem {
  const PrivateVaultItem({
    required this.id,
    required this.title,
    required this.fileName,
    required this.vaultPath,
    required this.sizeBytes,
    this.durationMs = 0,
    required this.importedAt,
  });

  final String id;
  final String title;
  final String fileName;
  final String vaultPath;
  final int sizeBytes;
  final int durationMs;
  final DateTime importedAt;

  MediaItem toMediaItem() => MediaItem(
        id: computeMediaId('private_vault', id),
        sourceId: 'private_vault',
        sourceType: MediaSourceType.local,
        relativePath: fileName,
        title: title,
        uri: vaultPath,
        sizeBytes: sizeBytes,
        durationMs: durationMs,
        updatedAt: importedAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'fileName': fileName,
        'vaultPath': vaultPath,
        'sizeBytes': sizeBytes,
        'durationMs': durationMs,
        'importedAt': importedAt.toIso8601String(),
      };

  factory PrivateVaultItem.fromJson(Map<String, dynamic> map) {
    return PrivateVaultItem(
      id: (map['id'] ?? '').toString(),
      title: (map['title'] ?? '私密视频').toString(),
      fileName: (map['fileName'] ?? '').toString(),
      vaultPath: (map['vaultPath'] ?? '').toString(),
      sizeBytes: (map['sizeBytes'] as num?)?.toInt() ?? 0,
      durationMs: (map['durationMs'] as num?)?.toInt() ?? 0,
      importedAt: DateTime.tryParse((map['importedAt'] ?? '').toString()) ??
          DateTime.now(),
    );
  }
}

/// Manages an isolated private media vault inside `Application Support/PrivateVault/`
/// so imported videos are invisible to the iOS Files app and system Photos.
class PrivateVaultService {
  const PrivateVaultService({this.overrideRoot});

  final Directory? overrideRoot;

  Future<Directory> _ensureVaultDir() async {
    final base = overrideRoot ?? await getApplicationSupportDirectory();
    final dir = Directory(p.join(base.path, 'PrivateVault'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    if (Platform.isAndroid) {
      final nomedia = File(p.join(dir.path, '.nomedia'));
      if (!await nomedia.exists()) {
        try {
          await nomedia.create();
        } catch (_) {}
      }
    }
    return dir;
  }

  Future<File> _manifestFile() async {
    final dir = await _ensureVaultDir();
    return File(p.join(dir.path, 'vault_manifest.json'));
  }

  Future<List<PrivateVaultItem>> listItems() async {
    final file = await _manifestFile();
    if (!await file.exists()) return const [];
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! List) return const [];
      final valid = <PrivateVaultItem>[];
      for (final raw in decoded.whereType<Map>()) {
        final item = PrivateVaultItem.fromJson(Map<String, dynamic>.from(raw));
        if (item.id.isEmpty || item.vaultPath.isEmpty) continue;
        final localPath = p.join(file.parent.path, p.basename(item.vaultPath));
        if (await File(localPath).exists()) {
          valid.add(PrivateVaultItem.fromJson({...item.toJson(), 'vaultPath': localPath}));
        }
      }
      valid.sort((a, b) => b.importedAt.compareTo(a.importedAt));
      return valid;
    } catch (_) {
      return const [];
    }
  }

  // Only migrate on explicit opt-in. The old vault used a separate lock.
  Future<int> migrateToPrivateDownloads() async {
    final items = await listItems();
    final base = overrideRoot ?? await getApplicationSupportDirectory();
    final dest = Directory(p.join(base.path, 'PrivateMedia', '私密下载'));
    await dest.create(recursive: true);
    var moved = 0;
    for (final item in items) {
      final source = File(item.vaultPath);
      if (await FileSystemEntity.type(source.path, followLinks: false) != FileSystemEntityType.file ||
          !p.basename(source.path).startsWith('v_') || await source.length() != item.sizeBytes) {
        continue;
      }
      final target = File(p.join(dest.path, p.basename(source.path)));
      if (await target.exists()) continue;
      await source.rename(target.path);
      moved++;
    }
    await _saveManifest(await listItems());
    return moved;
  }

  Future<void> _saveManifest(List<PrivateVaultItem> items) async {
    final file = await _manifestFile();
    final payload = items.map((e) => e.toJson()).toList(growable: false);
    await file.writeAsString(jsonEncode(payload));
  }

  Future<List<PrivateVaultItem>> importPickedVideos() async {
    final result = await FilePicker.pickFiles(
      dialogTitle: '选择导入私密保险箱的视频',
      type: FileType.video,
    );
    if (result.isEmpty) return const [];

    final vaultDir = await _ensureVaultDir();
    final existing = await listItems();
    final added = <PrivateVaultItem>[];

    for (var i = 0; i < result.length; i++) {
      final picked = result[i];
      final origName = picked.name.trim().isNotEmpty
          ? picked.name.trim()
          : 'video_${DateTime.now().millisecondsSinceEpoch}.mp4';
      final ext = p.extension(origName).trim().isNotEmpty
          ? p.extension(origName).trim().toLowerCase()
          : '.mp4';
      final id =
          'v_${DateTime.now().microsecondsSinceEpoch}_$i';
      final destFile = File(p.join(vaultDir.path, '$id$ext'));

      if (picked.path != null && picked.path!.isNotEmpty) {
        final src = File(picked.path!);
        if (await src.exists()) {
          await src.copy(destFile.path);
        }
      }
      if (!await destFile.exists()) {
        final bytes = await picked.xFile.readAsBytes();
        if (bytes.isEmpty) continue;
        await destFile.writeAsBytes(bytes, flush: true);
      }
      final sizeBytes = await destFile.length();
      if (sizeBytes <= 0) {
        try {
          await destFile.delete();
        } catch (_) {}
        continue;
      }
      added.add(
        PrivateVaultItem(
          id: id,
          title: p.basenameWithoutExtension(origName),
          fileName: origName,
          vaultPath: destFile.path,
          sizeBytes: sizeBytes,
          importedAt: DateTime.now(),
        ),
      );
    }

    if (added.isNotEmpty) {
      await _saveManifest([...added, ...existing]);
    }
    return added;
  }

  Future<List<PrivateVaultItem>> importFilePaths(
    List<String> paths, {
    bool deleteOriginals = false,
  }) async {
    if (paths.isEmpty) return const [];
    final vaultDir = await _ensureVaultDir();
    final existing = await listItems();
    final added = <PrivateVaultItem>[];

    for (var i = 0; i < paths.length; i++) {
      final src = File(paths[i]);
      if (!await src.exists()) continue;
      final origName = p.basename(src.path);
      final ext = p.extension(origName).trim().isNotEmpty
          ? p.extension(origName).trim().toLowerCase()
          : '.mp4';
      final id = 'v_${DateTime.now().microsecondsSinceEpoch}_$i';
      final destFile = File(p.join(vaultDir.path, '$id$ext'));
      await src.copy(destFile.path);
      final sizeBytes = await destFile.length();
      if (sizeBytes <= 0) {
        try {
          await destFile.delete();
        } catch (_) {}
        continue;
      }
      if (deleteOriginals) {
        try {
          await src.delete();
        } catch (_) {}
      }
      added.add(
        PrivateVaultItem(
          id: id,
          title: p.basenameWithoutExtension(origName),
          fileName: origName,
          vaultPath: destFile.path,
          sizeBytes: sizeBytes,
          importedAt: DateTime.now(),
        ),
      );
    }

    if (added.isNotEmpty) {
      await _saveManifest([...added, ...existing]);
    }
    return added;
  }

  Future<({String uri, String fileName, int sizeBytes})> exportItem(
    PrivateVaultItem item, {
    bool toPhotos = false,
  }) async {
    final src = File(item.vaultPath);
    if (!await src.exists()) {
      throw StateError('保险箱文件不存在：${item.fileName}');
    }
    return LocalVideoDownloader.saveLocalFileToMovies(
      sourceFile: src,
      title: item.title,
      extensionHint: p.extension(item.fileName),
      saveToPhotos: toPhotos,
    );
  }

  Future<void> deleteItem(String id) async {
    final items = await listItems();
    final next = <PrivateVaultItem>[];
    for (final item in items) {
      if (item.id == id) {
        try {
          final f = File(item.vaultPath);
          if (await f.exists()) await f.delete();
        } catch (_) {}
      } else {
        next.add(item);
      }
    }
    await _saveManifest(next);
  }
}
