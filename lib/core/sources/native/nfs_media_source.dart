import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;

import '../../metadata/nfo_parser.dart';
import '../../models/media_item.dart';
import '../../models/source_config.dart';
import '../../thumbnails/remote_thumbnail_matcher.dart';
import '../media_source.dart';
import 'nfs_v3_client.dart';
import 'random_access_byte_source.dart';
import 'smb_stream_proxy.dart';

/// Parsed optional NFS connection parameters stored in `SourceConfig.extraConfigJson`.
class NfsExtraConfig {
  const NfsExtraConfig({
    this.portmapPort = NfsRpcConstants.defaultPortmapPort,
    this.mountPort,
    this.uid,
    this.gid,
  });

  final int portmapPort;
  final int? mountPort;
  final int? uid;
  final int? gid;

  factory NfsExtraConfig.fromJson(String raw) {
    if (raw.trim().isEmpty) return const NfsExtraConfig();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return NfsExtraConfig(
          portmapPort: (decoded['portmapPort'] as num?)?.toInt() ??
              NfsRpcConstants.defaultPortmapPort,
          mountPort: (decoded['mountPort'] as num?)?.toInt(),
          uid: (decoded['uid'] as num?)?.toInt(),
          gid: (decoded['gid'] as num?)?.toInt(),
        );
      }
    } catch (_) {}
    return const NfsExtraConfig();
  }

  static String encode({
    int? portmapPort,
    int? mountPort,
    int? uid,
    int? gid,
  }) {
    final map = <String, dynamic>{};
    if (portmapPort != null && portmapPort != NfsRpcConstants.defaultPortmapPort) {
      map['portmapPort'] = portmapPort;
    }
    if (mountPort != null && mountPort > 0) {
      map['mountPort'] = mountPort;
    }
    if (uid != null) map['uid'] = uid;
    if (gid != null) map['gid'] = gid;
    return map.isEmpty ? '' : jsonEncode(map);
  }
}

/// Pure-Dart NFSv3 [MediaSource] backed by [SmbStreamProxy] so `media_kit`
/// streams, seeks, and caches NFS media smoothly across Android, iOS & Desktop.
class NfsMediaSource
    with SequentialBatchTrash
    implements
        MediaSource,
        ProgressiveScanMediaSource,
        SidecarThumbnailReadable,
        UploadableMediaSource,
        MovableMediaSource {
  NfsMediaSource({
    required this.config,
    required this.proxy,
    this.onNetworkBytes,
  });

  @override
  final SourceConfig config;

  final SmbStreamProxy proxy;
  final void Function(int bytes)? onNetworkBytes;

  @override
  final List<String> lastScanErrors = <String>[];

  @override
  final Set<String> lastSkippedDirPrefixes = <String>{};

  @override
  bool lastScanReachedLimit = false;

  NfsV3Client? _client;
  Uint8List? _mountedExportFh;
  final Map<String, ({Uint8List fh, int size})> _fileCache = {};

  @override
  String get id => config.id;

  @override
  String get displayName => config.name;

  @override
  MediaSourceType get type => MediaSourceType.nfs;

  NfsExtraConfig get _extra => NfsExtraConfig.fromJson(config.extraConfigJson);

  String get _exportPath {
    final raw = config.shareName.trim().replaceAll('\\', '/');
    if (raw.isEmpty) return '/';
    final withLeading = raw.startsWith('/') ? raw : '/$raw';
    return withLeading.length > 1 && withLeading.endsWith('/')
        ? withLeading.substring(0, withLeading.length - 1)
        : withLeading;
  }

  String get _subDir {
    return config.rootPath
        .trim()
        .replaceAll('\\', '/')
        .replaceAll(RegExp(r'^/+|/+$'), '');
  }

  NfsV3Client _createClient() {
    final extra = _extra;
    return NfsV3Client(
      host: config.host.trim(),
      nfsPort: config.port > 0 ? config.port : NfsRpcConstants.defaultNfsPort,
      portmapPort: extra.portmapPort,
      mountPort: extra.mountPort,
      auth: NfsAuthCredentials(uid: extra.uid, gid: extra.gid),
    );
  }

  Future<({NfsV3Client client, Uint8List exportFh})> _ensureMounted() async {
    final existingClient = _client;
    final existingFh = _mountedExportFh;
    if (existingClient != null && existingFh != null) {
      return (client: existingClient, exportFh: existingFh);
    }
    final client = _createClient();
    try {
      final fh = await client.mount(_exportPath);
      _client = client;
      _mountedExportFh = fh;
      return (client: client, exportFh: fh);
    } catch (_) {
      await client.dispose().catchError((_) {});
      rethrow;
    }
  }

  Future<Uint8List> _resolveBaseDirHandle(
    NfsV3Client client,
    Uint8List exportFh,
  ) async {
    if (_subDir.isEmpty) return exportFh;
    final res = await client.resolvePath(exportFh, _subDir);
    return res.fileHandle;
  }

  String _relativeToExport(String rel) {
    final cleaned = rel.replaceAll('\\', '/').replaceAll(RegExp(r'^/+'), '');
    if (_subDir.isEmpty) return cleaned;
    if (cleaned.isEmpty) return _subDir;
    return '$_subDir/$cleaned';
  }

  String _buildItemUri(String relativePath) {
    final normalized = _relativeToExport(relativePath);
    final export = _exportPath == '/' ? '' : _exportPath;
    final portPart = config.port > 0 && config.port != NfsRpcConstants.defaultNfsPort
        ? ':${config.port}'
        : '';
    return 'nfs://${config.host.trim()}$portPart$export/$normalized';
  }

  String _extractExportRelativeFromUri(String uri, String fallbackRel) {
    if (uri.startsWith('nfs://')) {
      final parsed = Uri.tryParse(uri);
      if (parsed != null) {
        final decodedPath = Uri.decodeComponent(parsed.path);
        final prefix = _exportPath == '/' ? '/' : '$_exportPath/';
        if (decodedPath.startsWith(prefix)) {
          return decodedPath.substring(prefix.length);
        }
      }
    }
    return _relativeToExport(fallbackRel);
  }

  /// Enumerates visible NFS export paths via `MOUNT3 EXPORT`.
  Future<List<String>> listExports() async {
    final client = _createClient();
    try {
      return await client.listExports();
    } finally {
      await client.dispose().catchError((_) {});
    }
  }

  /// Verifies NFS server reachability, export mounting, and optional subdirectory access.
  Future<void> testConnection() async {
    final mounted = await _ensureMounted();
    final baseFh = await _resolveBaseDirHandle(mounted.client, mounted.exportFh);
    await mounted.client.getAttr(baseFh);
  }

  @override
  Future<List<MediaItem>> scanMedia() => scanMediaWithProgress();

  @override
  Future<List<MediaItem>> scanMediaWithProgress({
    bool Function()? isCancelled,
    void Function(NetworkScanProgress progress)? onProgress,
    Future<void> Function(List<MediaItem> batch)? onBatch,
    int maxDepth = 16,
    int maxItems = 50000,
    int batchSize = 60,
    List<String>? previewFolderNames,
  }) async {
    final effectivePreviewFolders = previewFolderNames ??
        parseRemoteThumbnailFolderNames(kDefaultRemoteThumbnailFolders);
    final collectSidecars =
        previewFolderNames == null || effectivePreviewFolders.isNotEmpty;
    final sidecarIndex = RemoteThumbnailIndex();
    lastScanErrors.clear();
    lastSkippedDirPrefixes.clear();
    lastScanReachedLimit = false;
    _fileCache.clear();

    var mounted = await _ensureMounted();
    final baseFh = await _resolveBaseDirHandle(mounted.client, mounted.exportFh);

    final results = <MediaItem>[];
    final pendingBatch = <MediaItem>[];
    final queue = Queue<({Uint8List fh, String prefix, int depth})>()
      ..add((fh: baseFh, prefix: '', depth: 0));

    var scannedDirs = 0;
    var lastProgressMs = 0;
    var lastFlushMs = DateTime.now().millisecondsSinceEpoch;
    Future<void>? batchFlushChain;

    void emitProgress(String currentDir, {bool force = false}) {
      if (onProgress == null) return;
      final now = DateTime.now().millisecondsSinceEpoch;
      if (!force && now - lastProgressMs < 150) return;
      lastProgressMs = now;
      onProgress(
        NetworkScanProgress(
          protocolLabel: 'NFS',
          scannedDirs: scannedDirs,
          discoveredVideos: results.length,
          skippedDirs: lastScanErrors.length,
          concurrency: 1,
          currentDir: currentDir.isEmpty ? '/' : '/$currentDir',
          reachedLimit: lastScanReachedLimit,
        ),
      );
    }

    Future<void> flushBatch({bool force = false}) async {
      if (onBatch == null || pendingBatch.isEmpty) return;
      final now = DateTime.now().millisecondsSinceEpoch;
      if (!force &&
          pendingBatch.length < batchSize &&
          now - lastFlushMs < 2000) {
        return;
      }
      final chunk = List<MediaItem>.of(pendingBatch);
      pendingBatch.clear();
      lastFlushMs = now;
      final prev = batchFlushChain;
      final next = () async {
        if (prev != null) await prev;
        await onBatch(chunk);
      }();
      batchFlushChain = next;
      await next;
    }

    emitProgress('', force: true);

    while (queue.isNotEmpty) {
      if (isCancelled?.call() == true) break;
      if (results.length >= maxItems) {
        lastScanReachedLimit = true;
        break;
      }

      final task = queue.removeFirst();
      List<NfsDirEntry>? entries;
      Object? lastErr;

      for (var attempt = 0; attempt < 2; attempt++) {
        if (isCancelled?.call() == true) break;
        try {
          entries = await mounted.client
              .listDir(task.fh)
              .timeout(const Duration(seconds: 20));
          lastErr = null;
          break;
        } catch (e) {
          lastErr = e;
          if (attempt == 0) {
            await dispose();
            try {
              mounted = await _ensureMounted();
            } catch (reconnectErr) {
              lastErr = reconnectErr;
              break;
            }
          }
        }
      }

      if (entries == null) {
        if (task.depth == 0) {
          throw lastErr ?? StateError('NFS 根目录扫描失败');
        }
        lastScanErrors.add('NFS 跳过子目录 /${task.prefix}: $lastErr');
        lastSkippedDirPrefixes.add(task.prefix);
        emitProgress(task.prefix);
        continue;
      }

      scannedDirs++;
      final siblingFiles = <String, NfsDirEntry>{};
      final subDirs = <NfsDirEntry>[];

      for (final entry in entries) {
        final attr = entry.attr;
        if (attr == null) continue;
        final allowPreviewHiddenDir = collectSidecars &&
            attr.isDirectory &&
            isConfiguredPreviewFolderName(entry.name, effectivePreviewFolders);
        if (!allowPreviewHiddenDir && entry.name.startsWith('.')) continue;
        if (attr.isDirectory) {
          if (isIgnoredNasSystemFolderName(entry.name)) continue;
          subDirs.add(entry);
        } else if (attr.isFile) {
          siblingFiles[entry.name] = entry;
        }
      }

      for (final entry in siblingFiles.values) {
        if (isCancelled?.call() == true) break;
        if (results.length >= maxItems) {
          lastScanReachedLimit = true;
          break;
        }
        final ext = p.extension(entry.name).toLowerCase();
        final rel =
            task.prefix.isEmpty ? entry.name : '${task.prefix}/${entry.name}';
        final attr = entry.attr!;
        if (collectSidecars && kSupportedThumbnailImageExtensions.contains(ext)) {
          if (entry.fileHandle != null) {
            _fileCache[rel] = (fh: entry.fileHandle!, size: attr.size);
          }
          sidecarIndex.addImage(relativePath: rel, remoteRef: rel);
          continue;
        }
        if (!kSupportedVideoExtensions.contains(ext)) continue;

        final uri = _buildItemUri(rel);
        if (entry.fileHandle != null) {
          _fileCache[rel] = (fh: entry.fileHandle!, size: attr.size);
        }

        var title = p.basenameWithoutExtension(entry.name);
        var summary = '';
        var tags = const <String>[];
        final nfoName = NfoParser.findNfoFileName(entry.name, siblingFiles.keys);
        if (nfoName != null) {
          final nfoEntry = siblingFiles[nfoName];
          final nfoFh = nfoEntry?.fileHandle;
          final nfoSize = nfoEntry?.attr?.size ?? 0;
          if (nfoFh != null && nfoSize > 0 && nfoSize <= 512 * 1024) {
            try {
              final readRes = await mounted.client
                  .read(nfoFh, 0, nfoSize)
                  .timeout(const Duration(seconds: 10));
              final xml = utf8.decode(readRes.data, allowMalformed: true);
              final parsed = NfoParser.parse(xml);
              if (parsed.title.isNotEmpty) title = parsed.title;
              summary = parsed.summary;
              tags = parsed.tags;
            } catch (_) {}
          }
        }

        final modifiedAt = attr.mtimeMillis > 0
            ? DateTime.fromMillisecondsSinceEpoch(attr.mtimeMillis)
            : null;
        final item = MediaItem(
          id: computeMediaId(id, rel),
          sourceId: id,
          sourceType: MediaSourceType.nfs,
          relativePath: rel,
          title: title,
          uri: uri,
          sizeBytes: attr.size,
          aiSummary: summary,
          tags: tags,
          fileModifiedAt: modifiedAt,
          updatedAt: modifiedAt,
        );
        results.add(item);
        pendingBatch.add(item);
      }

      if (task.depth < maxDepth && !lastScanReachedLimit) {
        for (final sub in subDirs) {
          final fh = sub.fileHandle;
          if (fh == null) continue;
          final rel = task.prefix.isEmpty ? sub.name : '${task.prefix}/${sub.name}';
          queue.add((fh: fh, prefix: rel, depth: task.depth + 1));
        }
      }

      emitProgress(task.prefix);
      await flushBatch();
    }

    await flushBatch(force: true);
    if (batchFlushChain != null) {
      await batchFlushChain;
    }
    var finalResults = results;
    if (collectSidecars && !sidecarIndex.isEmpty && results.isNotEmpty) {
      final attached = sidecarIndex.attachToItems(
        results,
        previewFolderNames: effectivePreviewFolders,
      );
      if (attached.updated.isNotEmpty) {
        if (onBatch != null) {
          await onBatch(attached.updated);
        }
        finalResults = attached.all;
      }
    }
    emitProgress('', force: true);
    return finalResults;
  }

  @override
  Future<Uint8List?> readSidecarThumbnailBytes(
    String remoteRef, {
    int maxBytes = 10 * 1024 * 1024,
  }) async {
    try {
      final source = await openByteSource(remoteRef)
          .timeout(const Duration(seconds: 10));
      if (source == null) return null;
      final totalLength =
          await source.getLength().timeout(const Duration(seconds: 10));
      if (totalLength <= 0 || totalLength > maxBytes) return null;
      final builder = BytesBuilder(copy: false);
      await for (final chunk in source
          .openRange(0, totalLength)
          .timeout(const Duration(seconds: 10))) {
        builder.add(chunk);
        if (builder.length > maxBytes) return null;
      }
      final bytes = builder.takeBytes();
      return bytes.isEmpty ? null : bytes;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<Uri> resolvePlayableUri(MediaItem item) async {
    final key = item.isTrashed ? item.uri : item.relativePath;
    _fileCache.remove(key);
    await proxy.start();
    return proxy.buildStreamUri(
      sourceId: id,
      relativePath: key,
    );
  }

  /// Opens a [RandomAccessByteSource] for [SmbStreamProxy] to serve HTTP Range
  /// requests directly from the NFSv3 export.
  Future<RandomAccessByteSource?> openByteSource(String relativeOrUri) async {
    final mounted = await _ensureMounted();
    final exportRel = relativeOrUri.startsWith('nfs://')
        ? _extractExportRelativeFromUri(relativeOrUri, relativeOrUri)
        : _relativeToExport(relativeOrUri);
    final cached = _fileCache[relativeOrUri];
    Uint8List fh;
    int size;
    if (cached != null) {
      fh = cached.fh;
      size = cached.size;
    } else {
      try {
        final resolved =
            await mounted.client.resolvePath(mounted.exportFh, exportRel);
        fh = resolved.fileHandle;
        final attr = resolved.attr ?? await mounted.client.getAttr(fh);
        if (!attr.isFile) return null;
        size = attr.size;
      } on NfsException catch (e) {
        if (e.statusCode == NfsRpcConstants.nfsErrNoEnt ||
            e.statusCode == NfsRpcConstants.nfsErrStale) {
          _fileCache.remove(relativeOrUri);
          return null;
        }
        rethrow;
      }
    }
    return _NfsRandomAccessByteSource(
      client: mounted.client,
      fileHandle: fh,
      length: size,
      contentType: SmbStreamProxy.mimeTypeForPath(exportRel),
      onNetworkBytes: onNetworkBytes,
    );
  }

  Future<Uint8List> _ensureTrashDirHandle(
    NfsV3Client client,
    Uint8List exportFh,
  ) async {
    final baseFh = await _resolveBaseDirHandle(client, exportFh);
    try {
      final existing = await client.lookup(baseFh, kSwipeTrashFolderName);
      return existing.fileHandle;
    } on NfsException catch (e) {
      if (e.statusCode != NfsRpcConstants.nfsErrNoEnt) rethrow;
      return client.mkdir(baseFh, kSwipeTrashFolderName);
    }
  }

  ({String parentRel, String fileName}) _splitParentAndName(String exportRel) {
    final cleaned = exportRel.replaceAll('\\', '/').replaceAll(RegExp(r'^/+'), '');
    final idx = cleaned.lastIndexOf('/');
    if (idx < 0) return (parentRel: '', fileName: cleaned);
    return (
      parentRel: cleaned.substring(0, idx),
      fileName: cleaned.substring(idx + 1),
    );
  }

  Future<T> _withFriendlyErrors<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on NfsException catch (e) {
      final friendly = formatNfsErrorMessage(e);
      throw NfsException(
        friendly,
        statusCode: e.statusCode,
        operation: e.operation,
      );
    }
  }

  @override
  Future<String> moveToTrash(MediaItem item) async {
    return _withFriendlyErrors(() async {
      final mounted = await _ensureMounted();
      final trashFh = await _ensureTrashDirHandle(mounted.client, mounted.exportFh);
      final exportRel = _extractExportRelativeFromUri(item.uri, item.relativePath);
      final parts = _splitParentAndName(exportRel);
      final srcDirFh = parts.parentRel.isEmpty
          ? mounted.exportFh
          : (await mounted.client.resolvePath(mounted.exportFh, parts.parentRel))
              .fileHandle;

      final stamp = DateTime.now().millisecondsSinceEpoch;
      final stem = p.basenameWithoutExtension(parts.fileName);
      final ext = p.extension(parts.fileName);
      final dstName = '${stem}_$stamp$ext';
      await mounted.client.rename(srcDirFh, parts.fileName, trashFh, dstName);
      _fileCache.remove(item.relativePath);

      final trashRel = _subDir.isEmpty
          ? '$kSwipeTrashFolderName/$dstName'
          : '$_subDir/$kSwipeTrashFolderName/$dstName';
      final export = _exportPath == '/' ? '' : _exportPath;
      final portPart = config.port > 0 && config.port != NfsRpcConstants.defaultNfsPort
          ? ':${config.port}'
          : '';
      return 'nfs://${config.host.trim()}$portPart$export/$trashRel';
    });
  }

  @override
  Future<String> restoreFromTrash(MediaItem item) async {
    return _withFriendlyErrors(() async {
      final mounted = await _ensureMounted();
      final trashRel = _extractExportRelativeFromUri(item.uri, item.relativePath);
      final trashParts = _splitParentAndName(trashRel);
      final trashDirFh = trashParts.parentRel.isEmpty
          ? mounted.exportFh
          : (await mounted.client.resolvePath(mounted.exportFh, trashParts.parentRel))
              .fileHandle;

      final dstExportRel = _relativeToExport(item.relativePath);
      final dstParts = _splitParentAndName(dstExportRel);
      final dstDirFh = dstParts.parentRel.isEmpty
          ? mounted.exportFh
          : (await mounted.client.resolvePath(mounted.exportFh, dstParts.parentRel))
              .fileHandle;

      await mounted.client.rename(
        trashDirFh,
        trashParts.fileName,
        dstDirFh,
        dstParts.fileName,
      );
      return _buildItemUri(item.relativePath);
    });
  }

  @override
  Future<int> emptyTrash() async {
    return _withFriendlyErrors(() async {
      final mounted = await _ensureMounted();
      final baseFh = await _resolveBaseDirHandle(mounted.client, mounted.exportFh);
      Uint8List trashFh;
      try {
        final looked = await mounted.client.lookup(baseFh, kSwipeTrashFolderName);
        trashFh = looked.fileHandle;
      } on NfsException catch (e) {
        if (e.statusCode == NfsRpcConstants.nfsErrNoEnt) return 0;
        rethrow;
      }
      final entries = await mounted.client.listDir(trashFh);
      var removed = 0;
      for (final entry in entries) {
        if (entry.attr?.isFile == true) {
          await mounted.client.remove(trashFh, entry.name);
          removed++;
        }
      }
      return removed;
    });
  }

  @override
  Future<bool> deletePermanently(MediaItem item) async {
    return _withFriendlyErrors(() async {
      final mounted = await _ensureMounted();
      final exportRel = _extractExportRelativeFromUri(item.uri, item.relativePath);
      final parts = _splitParentAndName(exportRel);
      final dirFh = parts.parentRel.isEmpty
          ? mounted.exportFh
          : (await mounted.client.resolvePath(mounted.exportFh, parts.parentRel))
              .fileHandle;
      try {
        await mounted.client.remove(dirFh, parts.fileName);
        _fileCache.remove(item.relativePath);
        return true;
      } on NfsException catch (e) {
        if (e.statusCode == NfsRpcConstants.nfsErrNoEnt) return false;
        rethrow;
      }
    });
  }

  @override
  Future<List<String>> listSubdirectories(String relativeDir) async {
    return _withFriendlyErrors(() async {
      final mounted = await _ensureMounted();
      final baseFh =
          await _resolveBaseDirHandle(mounted.client, mounted.exportFh);
      final norm = normalizeRemoteRelativeDir(relativeDir);
      final dirFh = norm.isEmpty
          ? baseFh
          : (await mounted.client.resolvePath(baseFh, norm)).fileHandle;
      final entries = await mounted.client.listDir(dirFh);
      final names = <String>[];
      for (final entry in entries) {
        if (entry.attr?.isDirectory != true) continue;
        final name = entry.name;
        if (name.isEmpty ||
            name.startsWith('.') ||
            isIgnoredNasSystemFolderName(name)) {
          continue;
        }
        names.add(name);
      }
      names.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
      return names;
    });
  }

  Future<Uint8List> _ensureDirHandle(
    NfsV3Client client,
    Uint8List baseFh,
    String relativeDir,
  ) async {
    final norm = normalizeRemoteRelativeDir(relativeDir);
    if (norm.isEmpty) return baseFh;
    var curFh = baseFh;
    for (final seg in norm.split('/')) {
      try {
        final looked = await client.lookup(curFh, seg);
        curFh = looked.fileHandle;
      } on NfsException catch (e) {
        if (e.statusCode != NfsRpcConstants.nfsErrNoEnt) rethrow;
        curFh = await client.mkdir(curFh, seg);
      }
    }
    return curFh;
  }

  @override
  Future<void> ensureDirectory(String relativeDir) async {
    await _withFriendlyErrors(() async {
      final mounted = await _ensureMounted();
      final baseFh =
          await _resolveBaseDirHandle(mounted.client, mounted.exportFh);
      await _ensureDirHandle(mounted.client, baseFh, relativeDir);
    });
  }

  @override
  Future<bool> remoteFileExists(String relativePath) async {
    final norm = normalizeRemoteRelativeDir(relativePath);
    if (norm.isEmpty) return false;
    try {
      final mounted = await _ensureMounted();
      final baseFh =
          await _resolveBaseDirHandle(mounted.client, mounted.exportFh);
      await mounted.client.resolvePath(baseFh, norm);
      return true;
    } on NfsException catch (e) {
      if (e.statusCode == NfsRpcConstants.nfsErrNoEnt) return false;
      rethrow;
    }
  }

  @override
  Future<RemoteMoveResult> moveItemToDirectory({
    required MediaItem item,
    required String targetRelativeDir,
    UploadConflictPolicy conflictPolicy = UploadConflictPolicy.autoRename,
  }) async {
    return _withFriendlyErrors(() async {
      final srcRel = normalizeRemoteRelativeDir(item.relativePath);
      final srcDir = normalizeRemoteRelativeDir(
        srcRel.contains('/') ? srcRel.substring(0, srcRel.lastIndexOf('/')) : '',
      );
      final dstDir = normalizeRemoteRelativeDir(targetRelativeDir);
      final exportRel =
          _extractExportRelativeFromUri(item.uri, item.relativePath);
      final parts = _splitParentAndName(exportRel);

      if (srcDir == dstDir) {
        return RemoteMoveResult(
          relativePath: srcRel,
          uri: item.uri.isNotEmpty ? item.uri : _buildItemUri(srcRel),
          finalFileName: parts.fileName,
          wasSkipped: true,
        );
      }

      final mounted = await _ensureMounted();
      final baseFh =
          await _resolveBaseDirHandle(mounted.client, mounted.exportFh);
      final srcDirFh = parts.parentRel.isEmpty
          ? mounted.exportFh
          : (await mounted.client.resolvePath(mounted.exportFh, parts.parentRel))
              .fileHandle;
      final dstDirFh = await _ensureDirHandle(mounted.client, baseFh, dstDir);

      var finalName = parts.fileName;
      final candidateRel = dstDir.isEmpty ? finalName : '$dstDir/$finalName';
      if (await remoteFileExists(candidateRel)) {
        if (conflictPolicy == UploadConflictPolicy.skip) {
          return RemoteMoveResult(
            relativePath: srcRel,
            uri: item.uri.isNotEmpty ? item.uri : _buildItemUri(srcRel),
            finalFileName: parts.fileName,
            wasSkipped: true,
          );
        }
        if (conflictPolicy == UploadConflictPolicy.autoRename) {
          finalName = await resolveUniqueRemoteFileName(
            relativeDir: dstDir,
            fileName: parts.fileName,
            exists: remoteFileExists,
          );
        }
      }

      await mounted.client.rename(srcDirFh, parts.fileName, dstDirFh, finalName);
      _fileCache.remove(item.relativePath);
      final dstRel = dstDir.isEmpty ? finalName : '$dstDir/$finalName';
      return RemoteMoveResult(
        relativePath: dstRel,
        uri: _buildItemUri(dstRel),
        finalFileName: finalName,
      );
    });
  }

  @override
  Future<RemoteUploadResult> uploadFile({
    required String localFilePath,
    required String targetRelativeDir,
    required String fileName,
    UploadConflictPolicy conflictPolicy = UploadConflictPolicy.autoRename,
    void Function(int sentBytes, int totalBytes)? onProgress,
    bool Function()? isCancelled,
  }) async {
    return _withFriendlyErrors(() async {
      final file = File(localFilePath);
      if (!await file.exists()) {
        throw FileSystemException('本地文件不存在', localFilePath);
      }
      final totalBytes = await file.length();

      // Use a dedicated NFSv3 client socket for upload so streaming playback
      // on the primary connection is never blocked.
      final uploadClient = _createClient();
      try {
        final exportFh = await uploadClient.mount(_exportPath);
        final baseFh = await _resolveBaseDirHandle(uploadClient, exportFh);
        final dir = normalizeRemoteRelativeDir(targetRelativeDir);
        final targetDirFh = await _ensureDirHandle(uploadClient, baseFh, dir);

        Future<bool> existsInUploadClient(String rel) async {
          try {
            await uploadClient.resolvePath(baseFh, rel);
            return true;
          } on NfsException catch (e) {
            if (e.statusCode == NfsRpcConstants.nfsErrNoEnt) return false;
            rethrow;
          }
        }

        String joinRel(String name) => dir.isEmpty ? name : '$dir/$name';
        var finalName = fileName;
        final initialRel = joinRel(fileName);
        if (await existsInUploadClient(initialRel)) {
          switch (conflictPolicy) {
            case UploadConflictPolicy.skip:
              return RemoteUploadResult(
                relativePath: initialRel,
                uri: _buildItemUri(initialRel),
                finalFileName: finalName,
                sizeBytes: totalBytes,
                wasSkipped: true,
                uploadedAt: DateTime.now(),
              );
            case UploadConflictPolicy.autoRename:
              finalName = await resolveUniqueRemoteFileName(
                relativeDir: dir,
                fileName: fileName,
                exists: existsInUploadClient,
              );
            case UploadConflictPolicy.overwrite:
              break;
          }
        }

        final tempName =
            '.$finalName.${DateTime.now().millisecondsSinceEpoch}.aix_uploading';
        final tempFh = await uploadClient.createFile(targetDirFh, tempName);
        var needsCommit = false;
        var stableMode = NfsRpcConstants.nfsWriteUnstable;

        try {
          final raf = await file.open(mode: FileMode.read);
          const chunkSize = 128 * 1024;
          var offset = 0;
          onProgress?.call(0, totalBytes);
          try {
            while (offset < totalBytes) {
              if (isCancelled?.call() == true) {
                throw const UploadCancelledException();
              }
              final remaining = totalBytes - offset;
              final toRead = remaining < chunkSize ? remaining : chunkSize;
              final chunk = await raf.read(toRead);
              if (chunk.isEmpty) break;

              var chunkOff = 0;
              while (chunkOff < chunk.length) {
                if (isCancelled?.call() == true) {
                  throw const UploadCancelledException();
                }
                final slice = chunkOff == 0
                    ? chunk
                    : Uint8List.sublistView(chunk, chunkOff);
                final res = await uploadClient.write(
                  tempFh,
                  offset,
                  slice,
                  stable: stableMode,
                );
                if (res.count <= 0) {
                  throw const NfsException(
                    'NFS 服务器返回写入字节数为 0',
                    operation: 'WRITE',
                  );
                }
                if (res.committed == NfsRpcConstants.nfsWriteUnstable) {
                  needsCommit = true;
                }
                offset += res.count;
                chunkOff += res.count;
                onProgress?.call(offset, totalBytes);
              }
            }
          } finally {
            await raf.close();
          }

          if (isCancelled?.call() == true) {
            throw const UploadCancelledException();
          }

          if (needsCommit) {
            try {
              await uploadClient.commit(tempFh);
            } on NfsException catch (e) {
              if (e.statusCode != NfsRpcConstants.nfsErrNotSupp) rethrow;
            }
          }

          await uploadClient.rename(targetDirFh, tempName, targetDirFh, finalName);
          final finalRel = joinRel(finalName);
          _fileCache.remove(finalRel);
          return RemoteUploadResult(
            relativePath: finalRel,
            uri: _buildItemUri(finalRel),
            finalFileName: finalName,
            sizeBytes: totalBytes,
            wasSkipped: false,
            uploadedAt: DateTime.now(),
          );
        } catch (_) {
          try {
            await uploadClient.remove(targetDirFh, tempName);
          } catch (_) {}
          rethrow;
        }
      } finally {
        await uploadClient.dispose().catchError((_) {});
      }
    });
  }

  @override
  Future<void> dispose() async {
    _fileCache.clear();
    _mountedExportFh = null;
    final client = _client;
    _client = null;
    await client?.dispose().catchError((_) {});
  }
}

class _NfsRandomAccessByteSource implements RandomAccessByteSource {
  _NfsRandomAccessByteSource({
    required this.client,
    required this.fileHandle,
    required this.length,
    required this.contentType,
    this.onNetworkBytes,
  });

  final NfsV3Client client;
  final Uint8List fileHandle;
  final int length;
  final void Function(int bytes)? onNetworkBytes;

  @override
  final String contentType;

  static const int _chunkSize = 512 * 1024;

  @override
  Future<int> getLength() async => length;

  @override
  Stream<Uint8List> openRange(int start, int endExclusive) async* {
    var cursor = start;
    while (cursor < endExclusive) {
      final remaining = endExclusive - cursor;
      final reqCount = remaining < _chunkSize ? remaining : _chunkSize;
      final result = await client.read(fileHandle, cursor, reqCount);
      if (result.data.isEmpty) break;
      onNetworkBytes?.call(result.data.length);
      yield result.data;
      cursor += result.data.length;
      if (result.eof) break;
    }
  }
}
