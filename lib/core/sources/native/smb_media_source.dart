import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:smb_connect/smb_connect.dart';

import '../../metadata/nfo_parser.dart';
import '../../models/media_item.dart';
import '../../models/source_config.dart';
import '../media_source.dart';
import 'random_access_byte_source.dart';
import 'smb_stream_proxy.dart';

/// SMB v2/v3 [MediaSource] powered by pure-Dart `smb_connect` and backed by
/// [SmbStreamProxy] so `media_kit` streams and seeks smoothly on Android & iOS.
class SmbMediaSource with SequentialBatchTrash implements MediaSource {
  SmbMediaSource({
    required this.config,
    required this.password,
    required this.proxy,
  });

  @override
  final SourceConfig config;

  final String password;
  final SmbStreamProxy proxy;

  SmbConnect? _connection;
  final Map<String, SmbFile> _fileCache = {};

  @override
  String get id => config.id;

  @override
  String get displayName => config.name;

  @override
  MediaSourceType get type => MediaSourceType.smb;

  String get _baseSmbPath {
    final share = config.shareName.replaceAll(RegExp(r'^/+|/+$'), '');
    final sub = config.rootPath.replaceAll('\\', '/').replaceAll(RegExp(r'^/+|/+$'), '');
    if (sub.isEmpty) return '/$share';
    return '/$share/$sub';
  }

  String _fullSmbPath(String relativePath) {
    final cleaned = relativePath.replaceAll('\\', '/').replaceAll(RegExp(r'^/+'), '');
    return '$_baseSmbPath/$cleaned';
  }

  String get _trashSmbPath => '$_baseSmbPath/$kSwipeTrashFolderName';

  Future<SmbConnect> _ensureConnected() async {
    if (_connection != null) return _connection!;
    _connection = await SmbConnect.connectAuth(
      host: config.host,
      username: config.username,
      password: password,
      domain: config.domain,
      onDisconnect: (_) => _connection = null,
    );
    return _connection!;
  }

  /// Verifies host reachability, authentication, and share directory access.
  Future<void> testConnection() async {
    final conn = await _ensureConnected();
    final rootFolder = await conn.file(_baseSmbPath);
    if (!rootFolder.isExists) {
      throw StateError('共享目录不存在或无访问权限：$_baseSmbPath');
    }
  }

  @override
  Future<List<MediaItem>> scanMedia() async {
    final conn = await _ensureConnected();
    _fileCache.clear();
    final rootFolder = await conn.file(_baseSmbPath);
    final results = <MediaItem>[];
    await _walkFolder(conn, rootFolder, '', results);
    return results;
  }

  Future<void> _walkFolder(
    SmbConnect conn,
    SmbFile folder,
    String prefix,
    List<MediaItem> out,
  ) async {
    final entries = await conn.listFiles(folder);
    final siblingFiles = <String, SmbFile>{};
    final subDirs = <SmbFile>[];
    for (final entry in entries) {
      if (entry.name.startsWith('.') || entry.isHidden()) continue;
      if (entry.isDirectory()) {
        subDirs.add(entry);
      } else if (entry.isFile()) {
        siblingFiles[entry.name] = entry;
      }
    }

    for (final entry in siblingFiles.values) {
      final ext = p.extension(entry.name).toLowerCase();
      if (!kSupportedVideoExtensions.contains(ext)) continue;
      final rel = prefix.isEmpty ? entry.name : '$prefix/${entry.name}';
      _fileCache[entry.path] = entry;

      var title = p.basenameWithoutExtension(entry.name);
      var summary = '';
      var tags = const <String>[];
      final nfoName = NfoParser.findNfoFileName(entry.name, siblingFiles.keys);
      if (nfoName != null) {
        final nfoEntry = siblingFiles[nfoName];
        if (nfoEntry != null && nfoEntry.size > 0 && nfoEntry.size <= 512 * 1024) {
          try {
            final stream = await conn.openRead(nfoEntry, 0, nfoEntry.size);
            final chunks = <int>[];
            await for (final chunk in stream) {
              chunks.addAll(chunk);
            }
            final xml = utf8.decode(chunks, allowMalformed: true);
            final parsed = NfoParser.parse(xml);
            if (parsed.title.isNotEmpty) title = parsed.title;
            summary = parsed.summary;
            tags = parsed.tags;
          } catch (_) {}
        }
      }

      out.add(
        MediaItem(
          id: computeMediaId(id, rel),
          sourceId: id,
          sourceType: MediaSourceType.smb,
          relativePath: rel,
          title: title,
          uri: entry.path,
          sizeBytes: entry.size,
          aiSummary: summary,
          tags: tags,
          updatedAt: entry.lastModified > 0
              ? DateTime.fromMillisecondsSinceEpoch(entry.lastModified)
              : null,
        ),
      );
    }

    for (final sub in subDirs) {
      final rel = prefix.isEmpty ? sub.name : '$prefix/${sub.name}';
      await _walkFolder(conn, sub, rel, out);
    }
  }

  @override
  Future<Uri> resolvePlayableUri(MediaItem item) async {
    await proxy.start();
    return proxy.buildStreamUri(
      sourceId: id,
      relativePath: item.isTrashed ? item.uri : item.relativePath,
    );
  }

  /// Opens a [RandomAccessByteSource] for [SmbStreamProxy] to serve HTTP Range
  /// requests directly from the SMB share.
  Future<RandomAccessByteSource?> openByteSource(String relativeOrFullPath) async {
    final conn = await _ensureConnected();
    final smbPath = relativeOrFullPath.startsWith('/')
        ? relativeOrFullPath
        : _fullSmbPath(relativeOrFullPath);
    final cached = _fileCache[smbPath];
    final smbFile = (cached != null && cached.isExists && cached.isFile())
        ? cached
        : await conn.file(smbPath);
    if (!smbFile.isExists || !smbFile.isFile()) return null;
    _fileCache[smbPath] = smbFile;
    return _SmbRandomAccessByteSource(
      conn: conn,
      file: smbFile,
      contentType: SmbStreamProxy.mimeTypeForPath(smbFile.name),
    );
  }

  @override
  Future<String> moveToTrash(MediaItem item) async {
    final conn = await _ensureConnected();
    final trashFolder = await conn.file(_trashSmbPath);
    if (!trashFolder.isExists) {
      await conn.createFolder(_trashSmbPath);
    }
    final srcPath = item.uri.startsWith('/') ? item.uri : _fullSmbPath(item.relativePath);
    final srcFile = await conn.file(srcPath);
    if (!srcFile.isExists) return srcPath;

    final stamp = DateTime.now().millisecondsSinceEpoch;
    final stem = p.basenameWithoutExtension(srcFile.name);
    final ext = p.extension(srcFile.name);
    final dstPath = '$_trashSmbPath/${stem}_$stamp$ext';
    await conn.rename(srcFile, dstPath, replace: true);
    _fileCache.remove(srcPath);
    return dstPath;
  }

  @override
  Future<String> restoreFromTrash(MediaItem item) async {
    final conn = await _ensureConnected();
    final trashedFile = await conn.file(item.uri);
    final dstPath = _fullSmbPath(item.relativePath);
    if (!trashedFile.isExists) return dstPath;
    await conn.rename(trashedFile, dstPath, replace: true);
    _fileCache.remove(item.uri);
    return dstPath;
  }

  Future<void> _deleteWithReconnectRetry(SmbConnect conn, SmbFile file) async {
    try {
      await conn.delete(file);
    } catch (_) {
      // `smb_connect`'s `smbOpenRead` can leak an SMB2 fileId when an HTTP
      // Range stream is cancelled early (e.g. seek/stop), causing Windows SMB
      // to reject delete with a sharing violation until the session closes.
      final targetPath = file.path;
      await dispose();
      final freshConn = await _ensureConnected();
      final freshFile = await freshConn.file(targetPath);
      if (!freshFile.isExists) return;
      await freshConn.delete(freshFile);
    }
  }

  @override
  Future<int> emptyTrash() async {
    final conn = await _ensureConnected();
    final trashFolder = await conn.file(_trashSmbPath);
    if (!trashFolder.isExists) return 0;
    final entries = await conn.listFiles(trashFolder);
    var removed = 0;
    for (final entry in entries) {
      if (entry.isFile()) {
        await _deleteWithReconnectRetry(await _ensureConnected(), entry);
        _fileCache.remove(entry.path);
        removed++;
      }
    }
    return removed;
  }

  @override
  Future<bool> deletePermanently(MediaItem item) async {
    final conn = await _ensureConnected();
    final targetPath = item.uri.startsWith('/') ? item.uri : _fullSmbPath(item.relativePath);
    final file = await conn.file(targetPath);
    if (!file.isExists) return false;
    await _deleteWithReconnectRetry(conn, file);
    _fileCache.remove(targetPath);
    return true;
  }

  @override
  Future<void> dispose() async {
    _fileCache.clear();
    final conn = _connection;
    _connection = null;
    if (conn != null) {
      await conn.close();
    }
  }
}

class _SmbRandomAccessByteSource implements RandomAccessByteSource {
  _SmbRandomAccessByteSource({
    required this.conn,
    required this.file,
    required this.contentType,
  });

  final SmbConnect conn;
  final SmbFile file;

  @override
  final String contentType;

  @override
  Future<int> getLength() async => file.size;

  @override
  Stream<Uint8List> openRange(int start, int end) async* {
    // Pipeline up to 3 concurrent 64 KB RandomAccessFile reads over SMB2 so
    // Wi-Fi RTT does not bottleneck high-bitrate video playback.
    const chunkSize = 0xFFFF;
    final total = end - start;
    if (total <= 0) return;

    final concurrency = total <= chunkSize * 4 ? 1 : 3;
    final handles = await Future.wait(
      List.generate(concurrency, (_) => conn.open(file, mode: FileMode.read)),
    );
    try {
      final freeHandles = List<RandomAccessFile>.of(handles);
      final inFlight = <int, Future<Uint8List>>{};
      var nextOffset = start;
      var yieldOffset = start;

      Future<Uint8List> readWithHandle(
        RandomAccessFile raf,
        int offset,
        int len,
      ) async {
        try {
          await raf.setPosition(offset);
          return await raf.read(len);
        } finally {
          freeHandles.add(raf);
        }
      }

      void scheduleMore() {
        while (freeHandles.isNotEmpty && nextOffset < end) {
          final offset = nextOffset;
          final remain = end - offset;
          final len = remain > chunkSize ? chunkSize : remain;
          nextOffset += len;
          final raf = freeHandles.removeLast();
          inFlight[offset] = readWithHandle(raf, offset, len);
        }
      }

      scheduleMore();
      while (yieldOffset < end && inFlight.isNotEmpty) {
        final future = inFlight.remove(yieldOffset);
        if (future == null) break;
        final chunk = await future;
        scheduleMore();
        if (chunk.isEmpty) break;
        yield chunk;
        yieldOffset += chunk.length;
      }
    } finally {
      await Future.wait(
        handles.map((r) => r.close().catchError((_) {})),
      );
    }
  }
}
