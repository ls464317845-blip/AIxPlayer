import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

import '../../models/media_item.dart';
import '../../models/source_config.dart';
import '../../thumbnails/remote_thumbnail_matcher.dart';
import '../media_source.dart';
import 'webdav_stream_uploader.dart';

/// Snapshot reported periodically while scanning a large WebDAV library.
class WebDavScanProgress {
  const WebDavScanProgress({
    required this.scannedDirs,
    required this.discoveredVideos,
    required this.skippedDirs,
    required this.concurrency,
    required this.currentDir,
  });

  final int scannedDirs;
  final int discoveredVideos;
  final int skippedDirs;
  final int concurrency;
  final String currentDir;
}

/// WebDAV media source supporting `PROPFIND` directory discovery and
/// Basic-authenticated HTTP Range streaming.
class WebDavMediaSource
    with SequentialBatchTrash
    implements
        MediaSource,
        SidecarThumbnailReadable,
        UploadableMediaSource,
        MovableMediaSource {
  WebDavMediaSource(
    this.config, {
    this.password = '',
    http.Client? httpClient,
    this.maxDepth = 20,
    this.maxItems = 50000,
    this.initialConcurrency = 3,
    this.minConcurrency = 1,
    this.maxConcurrency = 8,
  }) : _http = httpClient ?? http.Client();

  @override
  final SourceConfig config;
  final String password;
  final http.Client _http;
  final int maxDepth;
  final int maxItems;
  final int initialConcurrency;
  final int minConcurrency;
  final int maxConcurrency;

  /// Non-fatal subdirectory scan errors encountered during the most recent
  /// [scanMedia] call (e.g. HTTP 403/404 or timeout on a nested folder).
  final List<String> lastScanErrors = <String>[];

  /// Normalized relative directory prefixes that failed during the most recent
  /// scan and must be preserved during stale-record pruning.
  final Set<String> lastSkippedDirPrefixes = <String>{};

  /// Whether the most recent scan stopped early because of [maxItems].
  bool lastScanReachedLimit = false;

  @override
  String get id => config.id;

  @override
  String get displayName => config.name;

  @override
  MediaSourceType get type => MediaSourceType.webdav;

  @override
  bool get isReadOnly => false;

  @override
  bool get supportsPagination => false;

  Map<String, String> get _authHeaders {
    final headers = <String, String>{};
    if (config.username.isNotEmpty || password.isNotEmpty) {
      final token = base64Encode(utf8.encode('${config.username}:$password'));
      headers['Authorization'] = 'Basic $token';
    }
    return headers;
  }

  Uri _buildRootUri() {
    final rawRoot = config.rootPath.trim();
    if (rawRoot.startsWith('http://') || rawRoot.startsWith('https://')) {
      return Uri.parse(rawRoot.endsWith('/') ? rawRoot : '$rawRoot/');
    }
    final scheme = config.port == 443 ? 'https' : 'http';
    final path = rawRoot.isEmpty
        ? '/'
        : (rawRoot.startsWith('/') ? rawRoot : '/$rawRoot');
    final normalizedPath = path.endsWith('/') ? path : '$path/';
    return Uri(
      scheme: scheme,
      host: config.host,
      port: config.port > 0 ? config.port : (scheme == 'https' ? 443 : 80),
      path: normalizedPath,
    );
  }

  /// Verifies WebDAV endpoint reachability and credentials.
  Future<void> testConnection() async {
    final root = _buildRootUri();
    final req = http.Request('PROPFIND', root)
      ..headers.addAll({
        ..._authHeaders,
        'Depth': '0',
        'Content-Type': 'application/xml; charset=utf-8',
      })
      ..body = _propfindBody;
    final streamed = await _http.send(req).timeout(const Duration(seconds: 8));
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode >= 400) {
      throw StateError('WebDAV 连接失败 (HTTP ${resp.statusCode})');
    }
  }

  @override
  Future<List<MediaItem>> scanMedia() async {
    return scanMediaWithProgress();
  }

  /// Scans the WebDAV tree using adaptive-concurrency BFS:
  /// - Measures each `PROPFIND` response latency to scale concurrency up on
  ///   fast LAN servers (`< 150ms` -> +1 up to [maxConcurrency]) and back off
  ///   on slow or throttled responses (`> 800ms` / HTTP 429 / 502 / 503 / 504).
  /// - Retries transient subdirectory errors once before skipping.
  /// - Emits incremental batches via [onBatch] so large libraries persist
  ///   progress even if cancelled early.
  Future<List<MediaItem>> scanMediaWithProgress({
    void Function(WebDavScanProgress progress)? onProgress,
    Future<void> Function(List<MediaItem> batch)? onBatch,
    bool Function()? isCancelled,
    int batchSize = 200,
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
    final root = _buildRootUri();
    final results = <MediaItem>[];
    final pendingBatch = <MediaItem>[];
    final visited = <String>{_normalizedDirKey(root)};
    final queue = Queue<({Uri uri, int depth})>()..add((uri: root, depth: 0));

    var scannedDirs = 0;
    var activeWorkers = 0;
    var targetConcurrency = initialConcurrency.clamp(minConcurrency, maxConcurrency);
    var fastStreak = 0;
    Object? rootError;
    Future<void>? batchFlushChain;

    Future<void> flushBatch({bool force = false}) async {
      if (onBatch == null || pendingBatch.isEmpty) return;
      if (!force && pendingBatch.length < batchSize) return;
      final chunk = List<MediaItem>.of(pendingBatch);
      pendingBatch.clear();
      final prev = batchFlushChain;
      final next = () async {
        if (prev != null) await prev;
        await onBatch(chunk);
      }();
      batchFlushChain = next;
      await next;
    }

    void adjustConcurrency({required int elapsedMs, required bool throttledOrSlow}) {
      if (throttledOrSlow) {
        fastStreak = 0;
        targetConcurrency = math.max(minConcurrency, (targetConcurrency / 2).floor());
        return;
      }
      if (elapsedMs < 150) {
        fastStreak++;
        if (fastStreak >= 3 && targetConcurrency < maxConcurrency) {
          targetConcurrency++;
          fastStreak = 0;
        }
      } else {
        fastStreak = 0;
      }
    }

    Future<http.Response> sendPropfind(Uri dirUri) async {
      final req = http.Request('PROPFIND', dirUri)
        ..headers.addAll({
          ..._authHeaders,
          'Depth': '1',
          'Content-Type': 'application/xml; charset=utf-8',
        })
        ..body = _propfindBody;
      final streamed = await _http.send(req).timeout(const Duration(seconds: 12));
      return http.Response.fromStream(streamed);
    }

    bool isTransientStatus(int code) =>
        code == 429 || code == 502 || code == 503 || code == 504;

    Future<void> processDir(Uri dirUri, int depth) async {
      http.Response? resp;
      Object? lastErr;
      var throttled = false;
      final sw = Stopwatch()..start();

      for (var attempt = 0; attempt < 2; attempt++) {
        if (isCancelled?.call() == true) return;
        try {
          final r = await sendPropfind(dirUri);
          if (r.statusCode >= 400) {
            throttled = isTransientStatus(r.statusCode);
            lastErr = StateError('WebDAV PROPFIND 失败 (HTTP ${r.statusCode})');
            if (throttled && attempt == 0) {
              await Future<void>.delayed(const Duration(milliseconds: 300));
              continue;
            }
            break;
          }
          resp = r;
          break;
        } catch (e) {
          throttled = true;
          lastErr = e;
          if (attempt == 0) {
            await Future<void>.delayed(const Duration(milliseconds: 300));
            continue;
          }
        }
      }
      sw.stop();

      if (resp == null) {
        adjustConcurrency(elapsedMs: sw.elapsedMilliseconds, throttledOrSlow: true);
        if (depth == 0) {
          rootError = lastErr ?? StateError('WebDAV 根目录扫描失败');
          return;
        }
        final msg = 'WebDAV 跳过子目录 ${dirUri.path}: $lastErr';
        lastScanErrors.add(msg);
        lastSkippedDirPrefixes.add(_relativePathFrom(root.path, dirUri.path));
        debugPrint(msg);
        return;
      }

      adjustConcurrency(
        elapsedMs: sw.elapsedMilliseconds,
        throttledOrSlow: throttled || sw.elapsedMilliseconds > 800,
      );

      final List<WebDavEntry> entries;
      try {
        final body = utf8.decode(resp.bodyBytes, allowMalformed: true);
        entries = parseWebDavPropfindXml(body, baseUri: dirUri);
      } catch (e) {
        if (depth == 0) {
          rootError = e;
          return;
        }
        final msg = 'WebDAV 解析子目录 XML 失败 ${dirUri.path}: $e';
        lastScanErrors.add(msg);
        lastSkippedDirPrefixes.add(_relativePathFrom(root.path, dirUri.path));
        debugPrint(msg);
        return;
      }

      scannedDirs++;
      for (final entry in entries) {
        if (results.length >= maxItems) {
          lastScanReachedLimit = true;
          break;
        }
        if (isCancelled?.call() == true) break;
        final entryPath = entry.uri.path;
        if (_normalizeDirPath(entryPath) == _normalizeDirPath(dirUri.path)) {
          continue;
        }
        if (entryPath.contains('/$kSwipeTrashFolderName')) continue;

        if (entry.isDirectory) {
          if (depth + 1 > maxDepth) continue;
          final subUri = entry.uri.path.endsWith('/')
              ? entry.uri
              : entry.uri.replace(
                  pathSegments: [
                    ...entry.uri.pathSegments.where((s) => s.isNotEmpty),
                    '',
                  ],
                );
          if (visited.add(_normalizedDirKey(subUri))) {
            queue.add((uri: subUri, depth: depth + 1));
          }
          continue;
        }

        final ext = p.extension(entry.uri.path).toLowerCase();
        final rel = _relativePathFrom(root.path, entry.uri.path);
        if (collectSidecars && kSupportedThumbnailImageExtensions.contains(ext)) {
          sidecarIndex.addImage(
            relativePath: rel,
            remoteRef: entry.uri.toString(),
          );
          continue;
        }
        if (!kSupportedVideoExtensions.contains(ext)) continue;

        final title =
            _safeDecodeComponent(p.basenameWithoutExtension(entry.uri.path));
        final item = MediaItem(
          id: computeMediaId(config.id, rel),
          sourceId: config.id,
          sourceType: MediaSourceType.webdav,
          relativePath: rel,
          title: title.isEmpty ? rel : title,
          uri: entry.uri.toString(),
          sizeBytes: entry.sizeBytes,
          headersJson: jsonEncode(_authHeaders),
          fileModifiedAt: entry.lastModified,
          updatedAt: entry.lastModified ?? DateTime.now(),
        );
        results.add(item);
        pendingBatch.add(item);
      }

      onProgress?.call(
        WebDavScanProgress(
          scannedDirs: scannedDirs,
          discoveredVideos: results.length,
          skippedDirs: lastScanErrors.length,
          concurrency: targetConcurrency,
          currentDir: _safeDecodeComponent(dirUri.path),
        ),
      );
      await flushBatch();
    }

    final running = <Future<void>>{};
    while (true) {
      if (results.length >= maxItems) {
        lastScanReachedLimit = true;
        break;
      }
      if (isCancelled?.call() == true || rootError != null) {
        break;
      }
      while (queue.isNotEmpty &&
          activeWorkers < targetConcurrency &&
          results.length < maxItems &&
          isCancelled?.call() != true) {
        final next = queue.removeFirst();
        activeWorkers++;
        late final Future<void> task;
        task = processDir(next.uri, next.depth).whenComplete(() {
          activeWorkers--;
          running.remove(task);
        });
        running.add(task);
      }
      if (running.isEmpty) break;
      await Future.any(running);
    }

    if (running.isNotEmpty) {
      await Future.wait(running);
    }
    await flushBatch(force: true);
    if (rootError != null) {
      throw rootError!;
    }
    if (collectSidecars && !sidecarIndex.isEmpty && results.isNotEmpty) {
      final attached = sidecarIndex.attachToItems(
        results,
        previewFolderNames: effectivePreviewFolders,
      );
      if (attached.updated.isNotEmpty) {
        if (onBatch != null) {
          await onBatch(attached.updated);
        }
        return attached.all;
      }
    }
    return results;
  }

  @override
  Future<Uint8List?> readSidecarThumbnailBytes(
    String remoteRef, {
    int maxBytes = 10 * 1024 * 1024,
  }) async {
    final uri = Uri.tryParse(remoteRef);
    if (uri == null || (!uri.isScheme('http') && !uri.isScheme('https'))) {
      return null;
    }
    try {
      final resp = await _http
          .get(uri, headers: _authHeaders)
          .timeout(const Duration(seconds: 10));
      if (resp.statusCode < 200 || resp.statusCode >= 300) return null;
      if (resp.bodyBytes.isEmpty || resp.bodyBytes.length > maxBytes) {
        return null;
      }
      return resp.bodyBytes;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<MediaItem>> fetchPage({int page = 1, String? query}) async =>
      page == 1 ? scanMedia() : const [];

  @override
  Future<Uri> resolvePlayableUri(MediaItem item) async => Uri.parse(item.uri);

  @override
  Future<({Uri uri, Map<String, String> headers})> resolvePlayableStream(
    MediaItem item,
  ) async {
    return (uri: Uri.parse(item.uri), headers: _authHeaders);
  }

  @override
  Future<String> moveToTrash(MediaItem item) async {
    final root = _buildRootUri();
    final src = Uri.parse(item.uri);
    final rel = item.relativePath.replaceAll('\\', '/');
    final trashUri = root.resolve('$kSwipeTrashFolderName/$rel');
    await _ensureParentCollections(trashUri, root);
    final req = http.Request('MOVE', src)
      ..headers.addAll({
        ..._authHeaders,
        'Destination': trashUri.toString(),
        'Overwrite': 'T',
      });
    final streamed = await _http.send(req).timeout(const Duration(seconds: 15));
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode >= 400) {
      throw StateError('WebDAV 移入回收站失败 (HTTP ${resp.statusCode})');
    }
    return trashUri.toString();
  }

  @override
  Future<String> restoreFromTrash(MediaItem item) async {
    final root = _buildRootUri();
    final src = Uri.parse(item.uri);
    final rel = item.relativePath.replaceAll('\\', '/');
    final destUri = root.resolve(rel);
    await _ensureParentCollections(destUri, root);
    final req = http.Request('MOVE', src)
      ..headers.addAll({
        ..._authHeaders,
        'Destination': destUri.toString(),
        'Overwrite': 'T',
      });
    final streamed = await _http.send(req).timeout(const Duration(seconds: 15));
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode >= 400) {
      throw StateError('WebDAV 恢复失败 (HTTP ${resp.statusCode})');
    }
    return destUri.toString();
  }

  @override
  Future<int> emptyTrash() async {
    final trashRoot = _buildRootUri().resolve('$kSwipeTrashFolderName/');
    final req = http.Request('DELETE', trashRoot)..headers.addAll(_authHeaders);
    final streamed = await _http.send(req).timeout(const Duration(seconds: 15));
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode == 404) return 0;
    if (resp.statusCode >= 400) {
      throw StateError('WebDAV 清空回收站失败 (HTTP ${resp.statusCode})');
    }
    return 1;
  }

  @override
  Future<bool> deletePermanently(MediaItem item) async {
    final req = http.Request('DELETE', Uri.parse(item.uri))
      ..headers.addAll(_authHeaders);
    final streamed = await _http.send(req).timeout(const Duration(seconds: 15));
    final resp = await http.Response.fromStream(streamed);
    return resp.statusCode >= 200 && resp.statusCode < 300;
  }

  Future<void> _ensureParentCollections(Uri target, Uri root) async {
    final rootSegs = root.pathSegments.where((s) => s.isNotEmpty).toList();
    final targetSegs = target.pathSegments.where((s) => s.isNotEmpty).toList();
    if (targetSegs.length <= rootSegs.length + 1) return;
    for (var i = rootSegs.length + 1; i < targetSegs.length; i++) {
      final colPath = '/${targetSegs.sublist(0, i).join('/')}/';
      final colUri = root.replace(path: colPath);
      final req = http.Request('MKCOL', colUri)..headers.addAll(_authHeaders);
      await _http.send(req).timeout(const Duration(seconds: 8));
    }
  }

  Uri _buildRelativeUri(String relativePath, {bool isDirectory = false}) {
    final root = _buildRootUri();
    final norm = normalizeRemoteRelativeDir(relativePath);
    if (norm.isEmpty) return root;
    final rootSegs = root.pathSegments.where((s) => s.isNotEmpty).toList();
    final relSegs = norm.split('/');
    return root.replace(
      pathSegments: <String>[
        ...rootSegs,
        ...relSegs,
        if (isDirectory) '',
      ],
    );
  }

  @override
  Future<List<String>> listSubdirectories(String relativeDir) async {
    final dirUri = _buildRelativeUri(relativeDir, isDirectory: true);
    final req = http.Request('PROPFIND', dirUri)
      ..headers.addAll({
        ..._authHeaders,
        'Depth': '1',
        'Content-Type': 'application/xml; charset=utf-8',
      })
      ..body = _propfindBody;
    final streamed = await _http.send(req).timeout(const Duration(seconds: 12));
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode >= 400) {
      throw StateError('WebDAV 读取目录失败 (HTTP ${resp.statusCode})');
    }
    final body = utf8.decode(resp.bodyBytes, allowMalformed: true);
    final entries = parseWebDavPropfindXml(body, baseUri: dirUri);
    final names = <String>[];
    final selfNorm = _normalizeDirPath(dirUri.path);
    for (final entry in entries) {
      if (!entry.isDirectory) continue;
      if (_normalizeDirPath(entry.uri.path) == selfNorm) continue;
      final segs = entry.uri.pathSegments.where((s) => s.isNotEmpty).toList();
      if (segs.isEmpty) continue;
      final name = _safeDecodeComponent(segs.last);
      if (name.isEmpty ||
          name.startsWith('.') ||
          isIgnoredNasSystemFolderName(name)) {
        continue;
      }
      names.add(name);
    }
    names.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return names;
  }

  @override
  Future<void> ensureDirectory(String relativeDir) async {
    final norm = normalizeRemoteRelativeDir(relativeDir);
    if (norm.isEmpty) return;
    final root = _buildRootUri();
    final rootSegs = root.pathSegments.where((s) => s.isNotEmpty).toList();
    final relSegs = norm.split('/');
    for (var i = 1; i <= relSegs.length; i++) {
      final colUri = root.replace(
        pathSegments: <String>[...rootSegs, ...relSegs.sublist(0, i), ''],
      );
      final req = http.Request('MKCOL', colUri)..headers.addAll(_authHeaders);
      final streamed =
          await _http.send(req).timeout(const Duration(seconds: 10));
      final resp = await http.Response.fromStream(streamed);
      // 201 Created, 200/204 OK, 405 Method Not Allowed (already exists),
      // 301/302/409 (some servers return 409 when collection already exists).
      if (resp.statusCode >= 400 &&
          resp.statusCode != 405 &&
          resp.statusCode != 409) {
        throw StateError('WebDAV 创建目录失败 (HTTP ${resp.statusCode})');
      }
    }
  }

  @override
  Future<bool> remoteFileExists(String relativePath) async {
    final norm = normalizeRemoteRelativeDir(relativePath);
    if (norm.isEmpty) return false;
    final targetUri = _buildRelativeUri(norm);
    try {
      final resp = await _http
          .head(targetUri, headers: _authHeaders)
          .timeout(const Duration(seconds: 8));
      if (resp.statusCode >= 200 && resp.statusCode < 300) return true;
      if (resp.statusCode == 404) return false;
    } catch (_) {}
    // Fallback to PROPFIND Depth: 0 for servers that disallow HEAD.
    try {
      final req = http.Request('PROPFIND', targetUri)
        ..headers.addAll({
          ..._authHeaders,
          'Depth': '0',
          'Content-Type': 'application/xml; charset=utf-8',
        })
        ..body = _propfindBody;
      final streamed =
          await _http.send(req).timeout(const Duration(seconds: 8));
      final resp = await http.Response.fromStream(streamed);
      return resp.statusCode >= 200 && resp.statusCode < 300;
    } catch (_) {
      return false;
    }
  }

  Future<void> _tryDeleteUri(Uri uri) async {
    try {
      final req = http.Request('DELETE', uri)..headers.addAll(_authHeaders);
      final streamed =
          await _http.send(req).timeout(const Duration(seconds: 8));
      await streamed.stream.drain<void>();
    } catch (_) {}
  }

  @override
  Future<RemoteMoveResult> moveItemToDirectory({
    required MediaItem item,
    required String targetRelativeDir,
    UploadConflictPolicy conflictPolicy = UploadConflictPolicy.autoRename,
  }) async {
    final srcRel = normalizeRemoteRelativeDir(item.relativePath);
    final srcDir = normalizeRemoteRelativeDir(
      srcRel.contains('/') ? srcRel.substring(0, srcRel.lastIndexOf('/')) : '',
    );
    final dstDir = normalizeRemoteRelativeDir(targetRelativeDir);
    final srcUri = item.uri.isNotEmpty
        ? Uri.parse(item.uri)
        : _buildRelativeUri(srcRel);
    final fileName = srcRel.isNotEmpty
        ? srcRel.split('/').last
        : _safeDecodeComponent(
            srcUri.pathSegments.where((s) => s.isNotEmpty).lastOrNull ?? '',
          );

    if (srcDir == dstDir) {
      return RemoteMoveResult(
        relativePath: srcRel,
        uri: srcUri.toString(),
        finalFileName: fileName,
        wasSkipped: true,
      );
    }

    if (dstDir.isNotEmpty) {
      await ensureDirectory(dstDir);
    }

    var finalName = fileName;
    final candidateRel = dstDir.isEmpty ? finalName : '$dstDir/$finalName';
    if (await remoteFileExists(candidateRel)) {
      if (conflictPolicy == UploadConflictPolicy.skip) {
        return RemoteMoveResult(
          relativePath: srcRel,
          uri: srcUri.toString(),
          finalFileName: fileName,
          wasSkipped: true,
        );
      }
      if (conflictPolicy == UploadConflictPolicy.autoRename) {
        finalName = await resolveUniqueRemoteFileName(
          relativeDir: dstDir,
          fileName: fileName,
          exists: remoteFileExists,
        );
      }
    }

    final dstRel = dstDir.isEmpty ? finalName : '$dstDir/$finalName';
    final dstUri = _buildRelativeUri(dstRel);
    final req = http.Request('MOVE', srcUri)
      ..headers.addAll({
        ..._authHeaders,
        'Destination': dstUri.toString(),
        'Overwrite':
            conflictPolicy == UploadConflictPolicy.overwrite ? 'T' : 'F',
      });
    final streamed = await _http.send(req).timeout(const Duration(seconds: 20));
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode == 405 || resp.statusCode == 501) {
      throw UnsupportedError('WEBDAV_MOVE_NOT_SUPPORTED');
    }
    if (resp.statusCode >= 400) {
      throw StateError('WebDAV 移动文件失败 (HTTP ${resp.statusCode})');
    }
    return RemoteMoveResult(
      relativePath: dstRel,
      uri: dstUri.toString(),
      finalFileName: finalName,
    );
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
    final dir = normalizeRemoteRelativeDir(targetRelativeDir);
    if (dir.isNotEmpty) {
      await ensureDirectory(dir);
    }

    String joinRel(String name) => dir.isEmpty ? name : '$dir/$name';
    var finalName = fileName;
    final initialRel = joinRel(fileName);
    final alreadyExists = await remoteFileExists(initialRel);
    if (alreadyExists) {
      switch (conflictPolicy) {
        case UploadConflictPolicy.skip:
          final finalUri = _buildRelativeUri(initialRel);
          return RemoteUploadResult(
            relativePath: initialRel,
            uri: finalUri.toString(),
            finalFileName: finalName,
            sizeBytes: 0,
            wasSkipped: true,
            uploadedAt: DateTime.now(),
          );
        case UploadConflictPolicy.autoRename:
          finalName = await resolveUniqueRemoteFileName(
            relativeDir: dir,
            fileName: fileName,
            exists: remoteFileExists,
          );
        case UploadConflictPolicy.overwrite:
          break;
      }
    }

    final finalRel = joinRel(finalName);
    final finalUri = _buildRelativeUri(finalRel);
    final tempName =
        '.$finalName.${DateTime.now().millisecondsSinceEpoch}.aix_uploading';
    final tempUri = _buildRelativeUri(joinRel(tempName));

    int uploadedBytes = 0;
    try {
      uploadedBytes = await streamPutLocalFileToWebDav(
        targetUri: tempUri,
        localFilePath: localFilePath,
        headers: _authHeaders,
        onProgress: onProgress,
        isCancelled: isCancelled,
      );

      final moveReq = http.Request('MOVE', tempUri)
        ..headers.addAll({
          ..._authHeaders,
          'Destination': finalUri.toString(),
          'Overwrite':
              conflictPolicy == UploadConflictPolicy.overwrite ? 'T' : 'F',
        });
      final moveStreamed =
          await _http.send(moveReq).timeout(const Duration(seconds: 20));
      final moveResp = await http.Response.fromStream(moveStreamed);
      if (moveResp.statusCode == 405 || moveResp.statusCode == 501) {
        // Minimal WebDAV server without MOVE: clean temp and PUT directly.
        await _tryDeleteUri(tempUri);
        uploadedBytes = await streamPutLocalFileToWebDav(
          targetUri: finalUri,
          localFilePath: localFilePath,
          headers: _authHeaders,
          onProgress: onProgress,
          isCancelled: isCancelled,
        );
      } else if (moveResp.statusCode >= 400) {
        throw StateError('WebDAV 重命名落盘失败 (HTTP ${moveResp.statusCode})');
      }
    } catch (_) {
      await _tryDeleteUri(tempUri);
      rethrow;
    }

    return RemoteUploadResult(
      relativePath: finalRel,
      uri: finalUri.toString(),
      finalFileName: finalName,
      sizeBytes: uploadedBytes,
      wasSkipped: false,
      uploadedAt: DateTime.now(),
    );
  }

  @override
  Future<void> dispose() async {
    _http.close();
  }

  static String _normalizeDirPath(String path) =>
      path.endsWith('/') ? path : '$path/';

  static String _normalizedDirKey(Uri uri) {
    final normPath = _normalizeDirPath(uri.path);
    return '${uri.scheme.toLowerCase()}://${uri.host.toLowerCase()}${uri.hasPort ? ':${uri.port}' : ''}$normPath';
  }

  static String _relativePathFrom(String rootPath, String fullPath) {
    final normRoot = _normalizeDirPath(_safeDecodeComponent(rootPath));
    final decodedFull = _safeDecodeComponent(fullPath);
    if (decodedFull.startsWith(normRoot)) {
      return decodedFull.substring(normRoot.length);
    }
    return decodedFull.startsWith('/') ? decodedFull.substring(1) : decodedFull;
  }

  static String _safeDecodeComponent(String raw) {
    try {
      return Uri.decodeComponent(raw);
    } catch (_) {
      return raw;
    }
  }
}

/// Parsed WebDAV `PROPFIND` entry.
class WebDavEntry {
  const WebDavEntry({
    required this.uri,
    required this.isDirectory,
    required this.sizeBytes,
    this.lastModified,
  });

  final Uri uri;
  final bool isDirectory;
  final int sizeBytes;
  final DateTime? lastModified;
}

const String _propfindBody = '''<?xml version="1.0" encoding="utf-8" ?>
<D:propfind xmlns:D="DAV:">
  <D:prop>
    <D:resourcetype/>
    <D:getcontentlength/>
    <D:getlastmodified/>
    <D:creationdate/>
  </D:prop>
</D:propfind>''';

/// Decodes standard XML named entities (`&amp;`, `&lt;`, `&gt;`, `&quot;`,
/// `&apos;`) and numeric character references (`&#39;`, `&#x26;`, etc.) in a
/// single pass so double-escaped strings are never over-decoded.
String decodeXmlEntities(String input) {
  if (!input.contains('&')) return input;
  final entityRegex = RegExp(
    r'&(amp|lt|gt|quot|apos|#\d+|#x[0-9a-fA-F]+);',
  );
  return input.replaceAllMapped(entityRegex, (m) {
    final token = m.group(1)!;
    switch (token) {
      case 'amp':
        return '&';
      case 'lt':
        return '<';
      case 'gt':
        return '>';
      case 'quot':
        return '"';
      case 'apos':
        return "'";
      default:
        final code = token.startsWith('#x') || token.startsWith('#X')
            ? int.tryParse(token.substring(2), radix: 16)
            : int.tryParse(token.substring(1));
        if (code != null && code > 0 && code <= 0x10FFFF) {
          return String.fromCharCode(code);
        }
        return m.group(0)!;
    }
  });
}

/// Parses WebDAV `<D:getlastmodified>` (RFC 1123 / IMF-fixdate) or
/// `<D:creationdate>` (ISO-8601) date strings without relying on `dart:io`.
DateTime? parseWebDavDate(String? raw) {
  if (raw == null) return null;
  final trimmed = decodeXmlEntities(raw).trim();
  if (trimmed.isEmpty) return null;

  final iso = DateTime.tryParse(trimmed);
  if (iso != null) return iso;

  final rfc1123 = RegExp(
    r'^(?:[A-Za-z]{3},\s*)?(\d{1,2})\s+([A-Za-z]{3})\s+(\d{4})\s+'
    r'(\d{2}):(\d{2}):(\d{2})(?:\s+(GMT|UTC|[+-]\d{4}))?$',
    caseSensitive: false,
  ).firstMatch(trimmed);
  if (rfc1123 == null) return null;

  const months = <String, int>{
    'jan': 1,
    'feb': 2,
    'mar': 3,
    'apr': 4,
    'may': 5,
    'jun': 6,
    'jul': 7,
    'aug': 8,
    'sep': 9,
    'oct': 10,
    'nov': 11,
    'dec': 12,
  };
  final day = int.tryParse(rfc1123.group(1)!);
  final month = months[rfc1123.group(2)!.toLowerCase()];
  final year = int.tryParse(rfc1123.group(3)!);
  final hour = int.tryParse(rfc1123.group(4)!);
  final minute = int.tryParse(rfc1123.group(5)!);
  final second = int.tryParse(rfc1123.group(6)!);
  if (day == null ||
      month == null ||
      year == null ||
      hour == null ||
      minute == null ||
      second == null) {
    return null;
  }

  var dt = DateTime.utc(year, month, day, hour, minute, second);
  final tz = rfc1123.group(7);
  if (tz != null && (tz.startsWith('+') || tz.startsWith('-')) && tz.length == 5) {
    final sign = tz.startsWith('+') ? 1 : -1;
    final offHours = int.tryParse(tz.substring(1, 3)) ?? 0;
    final offMins = int.tryParse(tz.substring(3, 5)) ?? 0;
    dt = dt.subtract(Duration(minutes: sign * (offHours * 60 + offMins)));
  }
  return dt;
}

/// Parses standard WebDAV `<D:multistatus>` XML responses without external XML deps.
List<WebDavEntry> parseWebDavPropfindXml(
  String xml, {
  required Uri baseUri,
}) {
  final responseRegex = RegExp(
    r'<(?:\w+:)?response\b[^>]*>([\s\S]*?)<\/(?:\w+:)?response>',
    caseSensitive: false,
  );
  final hrefRegex = RegExp(
    r'<(?:\w+:)?href\b[^>]*>([\s\S]*?)<\/(?:\w+:)?href>',
    caseSensitive: false,
  );
  final collectionRegex = RegExp(
    r'<(?:\w+:)?collection\b',
    caseSensitive: false,
  );
  final sizeRegex = RegExp(
    r'<(?:\w+:)?getcontentlength\b[^>]*>(\d+)<\/(?:\w+:)?getcontentlength>',
    caseSensitive: false,
  );
  final lastModifiedRegex = RegExp(
    r'<(?:\w+:)?getlastmodified\b[^>]*>([\s\S]*?)<\/(?:\w+:)?getlastmodified>',
    caseSensitive: false,
  );
  final creationDateRegex = RegExp(
    r'<(?:\w+:)?creationdate\b[^>]*>([\s\S]*?)<\/(?:\w+:)?creationdate>',
    caseSensitive: false,
  );

  final entries = <WebDavEntry>[];
  for (final match in responseRegex.allMatches(xml)) {
    final block = match.group(1) ?? '';
    final hrefMatch = hrefRegex.firstMatch(block);
    final rawHref = hrefMatch?.group(1)?.trim();
    if (rawHref == null || rawHref.isEmpty) continue;
    final decodedHref = decodeXmlEntities(rawHref);
    final resolved = baseUri.resolve(decodedHref);
    final isDir = collectionRegex.hasMatch(block) || decodedHref.endsWith('/');
    final sizeMatch = sizeRegex.firstMatch(block);
    final sizeBytes = int.tryParse(sizeMatch?.group(1) ?? '') ?? 0;
    final lastModified = parseWebDavDate(lastModifiedRegex.firstMatch(block)?.group(1)) ??
        parseWebDavDate(creationDateRegex.firstMatch(block)?.group(1));
    entries.add(
      WebDavEntry(
        uri: resolved,
        isDirectory: isDir,
        sizeBytes: sizeBytes,
        lastModified: lastModified,
      ),
    );
  }
  return entries;
}
