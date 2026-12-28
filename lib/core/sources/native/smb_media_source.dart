// ignore_for_file: implementation_imports

import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:smb_connect/smb_connect.dart';
import 'package:smb_connect/src/connect/impl/base_configuration.dart';
import 'package:smb_connect/src/connect/impl/smb1/smb1_connect.dart';
import 'package:smb_connect/src/connect/impl/smb2/create/smb2_close_request.dart';
import 'package:smb_connect/src/connect/impl/smb2/create/smb2_close_response.dart';
import 'package:smb_connect/src/connect/impl/smb2/io/smb2_read_request.dart';
import 'package:smb_connect/src/connect/impl/smb2/io/smb2_read_response.dart';
import 'package:smb_connect/src/connect/impl/smb2/io/smb2_write_request.dart';
import 'package:smb_connect/src/connect/impl/smb2/io/smb2_write_response.dart';
import 'package:smb_connect/src/connect/impl/smb2/nego/smb2_negotiate_response.dart';
import 'package:smb_connect/src/connect/impl/smb2/smb2_connect.dart';
import 'package:smb_connect/src/connect/smb_tree.dart';
import 'package:smb_connect/src/connect/smb_util.dart';
import 'package:smb_connect/src/configuration.dart';
import 'package:smb_connect/src/dialect_version.dart';
import 'package:smb_connect/src/exceptions.dart';
import 'package:smb_connect/src/smb/authentication_type.dart';
import 'package:smb_connect/src/smb/nt_status.dart';
import 'package:smb_connect/src/smb/ntlm_password_authenticator.dart';
import 'package:smb_connect/src/smb/request_param.dart';
import 'package:smb_connect/src/smb_constants.dart';

import '../../metadata/nfo_parser.dart';
import '../../models/media_item.dart';
import '../../models/source_config.dart';
import '../../thumbnails/remote_thumbnail_matcher.dart';
import '../media_source.dart';
import 'fast_smb_transport.dart';
import 'random_access_byte_source.dart';
import 'smb_stream_proxy.dart';

/// Exception wrapper that preserves the actual `message` field from
/// `smb_connect`'s [SmbException] / [SmbAuthException] / [SmbConnectException]
/// (which extend `Error` without overriding `toString()`).
class SmbReadableException implements Exception {
  const SmbReadableException(this.message, {this.original});

  final String message;
  final Object? original;

  @override
  String toString() => message;
}

/// Extracts a human-readable diagnostic string from raw `smb_connect` errors.
String extractSmbErrorMessage(Object error) {
  if (error is SmbReadableException) return error.message;
  if (error is SmbAuthException) {
    final msg = error.message.trim();
    return msg.isEmpty ? 'SmbAuthException' : 'SmbAuthException: $msg';
  }
  if (error is SmbException) {
    final msg = error.message.trim();
    return msg.isEmpty ? 'SmbException' : 'SmbException: $msg';
  }
  if (error is SmbConnectException) {
    final msg = error.message.trim();
    return msg.isEmpty ? 'SmbConnectException' : 'SmbConnectException: $msg';
  }
  return error.toString().trim();
}

/// SMB v2/v3 [MediaSource] powered by pure-Dart `smb_connect` and backed by
/// [SmbStreamProxy] so `media_kit` streams and seeks smoothly on Android & iOS.
class SmbMediaSource
    with SequentialBatchTrash
    implements
        MediaSource,
        ProgressiveScanMediaSource,
        SidecarThumbnailReadable,
        UploadableMediaSource,
        MovableMediaSource {
  SmbMediaSource({
    required this.config,
    required this.password,
    required this.proxy,
    this.onNetworkBytes,
    this.onTtfbSample,
    this.onBurstTransfer,
    this.maxReadSocketsProvider,
  });

  @override
  final SourceConfig config;

  final String password;
  final SmbStreamProxy proxy;
  final void Function(int bytes)? onNetworkBytes;
  final void Function(int ttfbMs)? onTtfbSample;
  final void Function(int bytes, int elapsedMicroseconds)? onBurstTransfer;
  final int Function()? maxReadSocketsProvider;

  @override
  final List<String> lastScanErrors = <String>[];

  @override
  final Set<String> lastSkippedDirPrefixes = <String>{};

  @override
  bool lastScanReachedLimit = false;

  SmbConnect? _connection;
  Future<SmbConnect>? _connectingFuture;
  final List<SmbConnect> _readWorkers = [];
  Future<void>? _warmingWorkersFuture;
  final Map<String, SmbFile> _fileCache = {};
  final Map<String, DateTime> _warmedFileAt = {};
  // 192 x 128 KB pages = 24 MB in-memory LRU cache so MP4 headers, tail moov
  // atoms, and non-interleaved audio/video regions stay resident across seeks.
  final _SmbBlockCache _blockCache = _SmbBlockCache(maxBlocks: 192);
  final _SmbOpenHandlePool _handlePool = _SmbOpenHandlePool();

  static const int _maxReadSockets = 3;

  @override
  String get id => config.id;

  @override
  String get displayName => config.name;

  @override
  MediaSourceType get type => MediaSourceType.smb;

  List<String> get _configuredShares => config.smbShareNames;

  bool get _isMultiShare => _configuredShares.length > 1;

  String get _baseSmbPath {
    final share = _configuredShares.isEmpty ? '' : _configuredShares.first;
    final sub = config.rootPath
        .replaceAll('\\', '/')
        .replaceAll(RegExp(r'^/+|/+$'), '');
    if (sub.isEmpty) return '/$share';
    return '/$share/$sub';
  }

  String _fullSmbPath(String relativePath) {
    final cleaned =
        relativePath.replaceAll('\\', '/').replaceAll(RegExp(r'^/+'), '');
    if (_isMultiShare) {
      if (cleaned.isEmpty) return '/${_configuredShares.first}';
      final firstSegment = cleaned.split('/').first;
      if (_configuredShares.contains(firstSegment)) {
        return '/$cleaned';
      }
      return '/${_configuredShares.first}/$cleaned';
    }
    return '$_baseSmbPath/$cleaned';
  }

  String get _trashSmbPath => '$_baseSmbPath/$kSwipeTrashFolderName';

  String _trashSmbPathForItem(MediaItem item) {
    if (!_isMultiShare) return _trashSmbPath;
    final candidate = item.relativePath.isNotEmpty ? item.relativePath : item.uri;
    final cleaned =
        candidate.replaceAll('\\', '/').replaceAll(RegExp(r'^/+'), '');
    final firstSegment = cleaned.isEmpty ? '' : cleaned.split('/').first;
    final share = _configuredShares.contains(firstSegment)
        ? firstSegment
        : _configuredShares.first;
    return '/$share/$kSwipeTrashFolderName';
  }

  bool get _isGuestEmptyPassword =>
      config.username.trim().toLowerCase() == 'guest' && password.isEmpty;

  Future<SmbConnect> _openSocketWithCredentials(
    NtlmPasswordAuthenticator creds, {
    required String username,
    required String passwordValue,
  }) async {
    final cfg = BaseConfiguration(
      credentials: creds,
      username: username,
      password: passwordValue,
      domain: config.domain,
      bufferCacheSize: 16,
      maximumVersion: DialectVersion.SMB302,
      // Raise smb_connect's default 64 KB buffer ceiling to 1 MB so SMB 2.1+
      // Large-MTU reads complete in ~8x fewer round-trips.
      maximumBufferSize: 1024 * 1024 + 4096,
      transactionBufferSize: 1024 * 1024 + 4096,
      receiveBufferSize: 1024 * 1024,
      sendBufferSize: 1024 * 1024,
    );
    final port = config.port > 0 ? config.port : 445;
    final transport = FastSmbTransport(cfg, config.host, port);
    try {
      final ok = await transport.ensureConnected();
      if (!ok) {
        await transport.close().catchError((_) {});
        throw SmbConnectException("Can't connect to ${config.host}:$port");
      }
      final SmbConnect created = transport.isSMB2()
          ? _FastSmb2Connect(cfg, transport)
          : Smb1Connect(cfg, transport);
      final session = created.initSession();
      await session.setup();
      transport.onDisconnect = (_) {
        _handlePool.dropConnection(created);
        if (identical(_connection, created)) {
          _connection = null;
        }
        _readWorkers.remove(created);
      };
      return created;
    } catch (_) {
      await transport.close().catchError((_) {});
      rethrow;
    }
  }

  Future<SmbConnect> _createSocketConnection() async {
    final trimmedUser = config.username.trim();
    try {
      if (_isGuestEmptyPassword) {
        // `smb_connect`'s `AuthenticationType.GUEST` triggers an internal null
        // check error on Samba 4.x; anonymous NTLM credentials negotiate guest
        // sessions cleanly on shares with `guest ok = yes`.
        return await _openSocketWithCredentials(
          NtlmPasswordAuthenticator(),
          username: '',
          passwordValue: '',
        );
      }
      final creds = (trimmedUser.isNotEmpty || password.isNotEmpty)
          ? NtlmPasswordAuthenticator(
              type: AuthenticationType.USER,
              domain: config.domain,
              username: trimmedUser,
              password: password,
            )
          : NtlmPasswordAuthenticator();
      return await _openSocketWithCredentials(
        creds,
        username: trimmedUser,
        passwordValue: password,
      );
    } catch (e) {
      if (e is SmbException || e is SmbConnectException) {
        throw SmbReadableException(extractSmbErrorMessage(e), original: e);
      }
      rethrow;
    }
  }

  Future<SmbConnect> _ensureConnected() async {
    if (_connection != null) return _connection!;
    final inflight = _connectingFuture;
    if (inflight != null) return inflight;
    final future = _createSocketConnection();
    _connectingFuture = future;
    try {
      final conn = await future;
      _connection = conn;
      return conn;
    } finally {
      if (identical(_connectingFuture, future)) {
        _connectingFuture = null;
      }
    }
  }

  /// Ensures up to [desiredTotal] distinct `SmbConnect` sockets (including
  /// [primary]) are open so concurrent reads bypass `smb_connect`'s per-socket
  /// `sendrecvMutex`.
  Future<List<SmbConnect>> _ensureReadSocketPool(
    SmbConnect primary,
    int desiredTotal,
  ) async {
    final targetExtras = (desiredTotal - 1).clamp(0, _maxReadSockets - 1);
    if (_readWorkers.length < targetExtras) {
      final existingWarm = _warmingWorkersFuture;
      if (existingWarm != null) {
        await existingWarm;
      } else {
        final missing = targetExtras - _readWorkers.length;
        final warmFuture = Future.wait(
          List.generate(
            missing,
            (_) => _createSocketConnection().then<SmbConnect?>((c) => c).catchError((_) => null),
          ),
        ).then((created) {
          for (final conn in created) {
            if (conn != null && _readWorkers.length < _maxReadSockets - 1) {
              _readWorkers.add(conn);
            } else {
              conn?.close().catchError((_) {});
            }
          }
        });
        _warmingWorkersFuture = warmFuture;
        try {
          await warmFuture;
        } finally {
          if (identical(_warmingWorkersFuture, warmFuture)) {
            _warmingWorkersFuture = null;
          }
        }
      }
    }
    return <SmbConnect>[primary, ..._readWorkers.take(targetExtras)];
  }

  bool _isStaleSessionError(Object error) {
    final lower = error.toString().toLowerCase();
    return lower.contains('network name is no longer available') ||
        lower.contains('0xc00000c9') ||
        lower.contains('0xc0000203') ||
        lower.contains('0xc000035c') ||
        lower.contains('0xc0000128') ||
        lower.contains('streamsink is closed') ||
        lower.contains('stream sink is closed') ||
        lower.contains('socketexception') ||
        lower.contains('timeout') ||
        lower.contains('timed out') ||
        lower.contains('broken pipe') ||
        lower.contains('connection reset') ||
        lower.contains('connection refused') ||
        lower.contains('connection aborted') ||
        lower.contains('software caused connection abort') ||
        lower.contains('eof') ||
        lower.contains('closed');
  }

  Future<T> _withReconnectRetry<T>(
    Future<T> Function(SmbConnect conn) action,
  ) async {
    final conn = await _ensureConnected();
    try {
      return await action(conn);
    } catch (e) {
      if (!_isStaleSessionError(e)) rethrow;
      await dispose();
      final freshConn = await _ensureConnected();
      return await action(freshConn);
    }
  }

  /// Verifies host reachability, authentication, and share directory access.
  Future<void> testConnection() async {
    final shares = _configuredShares;
    if (shares.isEmpty) {
      throw StateError('请至少填写或选择一个共享文件夹');
    }
    try {
      await _withReconnectRetry((conn) async {
        if (!_isMultiShare) {
          final rootFolder = await conn.file(_baseSmbPath);
          if (!rootFolder.isExists) {
            throw StateError('共享目录不存在或无访问权限：$_baseSmbPath');
          }
          return;
        }
        for (final share in shares) {
          final sharePath = '/$share';
          final rootFolder = await conn.file(sharePath);
          if (!rootFolder.isExists) {
            throw StateError('共享目录不存在或无访问权限：$sharePath');
          }
        }
      });
    } catch (e) {
      if (e is SmbException || e is SmbConnectException) {
        throw SmbReadableException(extractSmbErrorMessage(e), original: e);
      }
      rethrow;
    }
  }

  /// Enumerates visible (non-administrative) share names exposed by the SMB
  /// server via `IPC$` / MSRPC ShareEnum.
  Future<List<String>> listShares() async {
    try {
      return await _withReconnectRetry((conn) async {
        final rawShares = await conn.listShares();
        final visible = <String>{};
        for (final share in rawShares) {
          final name = share.name.replaceAll(RegExp(r'^/+|/+$'), '').trim();
          if (name.isEmpty) continue;
          // Skip hidden/administrative shares such as IPC$, ADMIN$, C$, print$.
          if (name.endsWith(r'$')) continue;
          visible.add(name);
        }
        final sorted = visible.toList()
          ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
        return sorted;
      });
    } catch (e) {
      if (e is SmbException || e is SmbConnectException) {
        throw SmbReadableException(extractSmbErrorMessage(e), original: e);
      }
      rethrow;
    }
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

    final shares = _configuredShares;
    if (shares.isEmpty) {
      throw StateError('请至少填写或选择一个共享文件夹');
    }

    late SmbConnect conn;
    final queue = Queue<({SmbFile folder, String prefix, int depth})>();
    final visited = <String>{};

    Future<SmbFile> openFolderWithRetry(String smbPath) async {
      try {
        return await conn.file(smbPath).timeout(const Duration(seconds: 20));
      } catch (e) {
        if (!_isStaleSessionError(e)) rethrow;
        await dispose();
        conn = await _ensureConnected();
        return await conn.file(smbPath).timeout(const Duration(seconds: 20));
      }
    }

    try {
      conn = await _ensureConnected();
      if (!_isMultiShare) {
        final rootFolder = await openFolderWithRetry(_baseSmbPath);
        if (!rootFolder.isExists) {
          throw StateError('共享目录不存在或无访问权限：$_baseSmbPath');
        }
        queue.add((folder: rootFolder, prefix: '', depth: 0));
        visited.add(rootFolder.path);
      } else {
        Object? firstRootError;
        for (final share in shares) {
          final sharePath = '/$share';
          try {
            final shareFolder = await openFolderWithRetry(sharePath);
            if (!shareFolder.isExists) {
              final err = StateError('共享目录不存在或无访问权限：$sharePath');
              firstRootError ??= err;
              lastScanErrors.add('SMB 跳过不可访问共享 $sharePath');
              lastSkippedDirPrefixes.add(share);
              continue;
            }
            if (visited.add(shareFolder.path)) {
              queue.add((folder: shareFolder, prefix: share, depth: 0));
            }
          } catch (e) {
            firstRootError ??= e;
            lastScanErrors.add(
              'SMB 跳过不可访问共享 $sharePath: ${extractSmbErrorMessage(e)}',
            );
            lastSkippedDirPrefixes.add(share);
          }
        }
        if (queue.isEmpty) {
          throw firstRootError ?? StateError('所选共享目录均无法访问');
        }
      }
    } catch (e) {
      if (e is SmbException || e is SmbConnectException) {
        throw SmbReadableException(extractSmbErrorMessage(e), original: e);
      }
      rethrow;
    }

    final results = <MediaItem>[];
    final pendingBatch = <MediaItem>[];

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
          protocolLabel: 'SMB',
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
      List<SmbFile>? entries;
      Object? lastErr;

      for (var attempt = 0; attempt < 2; attempt++) {
        if (isCancelled?.call() == true) break;
        try {
          final targetFolder = attempt == 0
              ? task.folder
              : await conn
                  .file(task.folder.path)
                  .timeout(const Duration(seconds: 20));
          entries = await conn
              .listFiles(targetFolder)
              .timeout(const Duration(seconds: 20));
          lastErr = null;
          break;
        } catch (e) {
          lastErr = e;
          if (attempt == 0 && _isStaleSessionError(e)) {
            await dispose();
            try {
              conn = await _ensureConnected();
              continue;
            } catch (reconnectErr) {
              lastErr = reconnectErr;
              break;
            }
          }
          break;
        }
      }

      if (entries == null) {
        if (task.depth == 0 &&
            (!_isMultiShare || (queue.isEmpty && scannedDirs == 0))) {
          final err = lastErr ?? StateError('SMB 根目录扫描失败');
          if (err is SmbException || err is SmbConnectException) {
            throw SmbReadableException(
              extractSmbErrorMessage(err),
              original: err,
            );
          }
          throw err;
        }
        final errMsg = extractSmbErrorMessage(lastErr ?? 'unknown');
        lastScanErrors.add('SMB 跳过子目录 /${task.prefix}: $errMsg');
        lastSkippedDirPrefixes.add(task.prefix);
        emitProgress(task.prefix);
        continue;
      }

      scannedDirs++;
      final siblingFiles = <String, SmbFile>{};
      final subDirs = <SmbFile>[];

      for (final entry in entries) {
        final allowPreviewHiddenDir = collectSidecars &&
            entry.isDirectory() &&
            isConfiguredPreviewFolderName(entry.name, effectivePreviewFolders);
        if (!allowPreviewHiddenDir &&
            (entry.name.startsWith('.') || entry.isHidden())) {
          continue;
        }
        if (entry.isDirectory()) {
          if (isIgnoredNasSystemFolderName(entry.name)) continue;
          subDirs.add(entry);
        } else if (entry.isFile()) {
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
        if (collectSidecars && kSupportedThumbnailImageExtensions.contains(ext)) {
          _fileCache[entry.path] = entry;
          sidecarIndex.addImage(relativePath: rel, remoteRef: entry.path);
          continue;
        }
        if (!kSupportedVideoExtensions.contains(ext)) continue;
        _fileCache[entry.path] = entry;

        var title = p.basenameWithoutExtension(entry.name);
        var summary = '';
        var tags = const <String>[];
        final nfoName = NfoParser.findNfoFileName(entry.name, siblingFiles.keys);
        if (nfoName != null) {
          final nfoEntry = siblingFiles[nfoName];
          if (nfoEntry != null &&
              nfoEntry.size > 0 &&
              nfoEntry.size <= 512 * 1024) {
            try {
              final stream = await conn
                  .openRead(nfoEntry, 0, nfoEntry.size)
                  .timeout(const Duration(seconds: 10));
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

        final modifiedAt = entry.lastModified > 0
            ? DateTime.fromMillisecondsSinceEpoch(entry.lastModified)
            : null;
        final item = MediaItem(
          id: computeMediaId(id, rel),
          sourceId: id,
          sourceType: MediaSourceType.smb,
          relativePath: rel,
          title: title,
          uri: entry.path,
          sizeBytes: entry.size,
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
          if (visited.add(sub.path)) {
            final rel = task.prefix.isEmpty ? sub.name : '${task.prefix}/${sub.name}';
            queue.add((folder: sub, prefix: rel, depth: task.depth + 1));
          }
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
      return await _withReconnectRetry((conn) async {
        final smbPath =
            remoteRef.startsWith('/') ? remoteRef : _fullSmbPath(remoteRef);
        final cached = _fileCache[smbPath];
        final smbFile = (cached != null && cached.isExists && cached.isFile())
            ? cached
            : await conn.file(smbPath).timeout(const Duration(seconds: 10));
        if (!smbFile.isExists || !smbFile.isFile()) return null;
        if (smbFile.size <= 0 || smbFile.size > maxBytes) return null;
        _fileCache[smbPath] = smbFile;
        final stream = await conn
            .openRead(smbFile, 0, smbFile.size)
            .timeout(const Duration(seconds: 10));
        final builder = BytesBuilder(copy: false);
        await for (final chunk in stream.timeout(const Duration(seconds: 10))) {
          builder.add(chunk);
          if (builder.length > maxBytes) return null;
        }
        final bytes = builder.takeBytes();
        return bytes.isEmpty ? null : bytes;
      });
    } catch (_) {
      return null;
    }
  }

  bool _isNotFoundError(Object error) {
    final lower = extractSmbErrorMessage(error).toLowerCase();
    return lower.contains('0xc0000034') ||
        lower.contains('0xc000003a') ||
        lower.contains('0xc000000f') ||
        lower.contains('object_name_not_found') ||
        lower.contains('object_path_not_found') ||
        lower.contains('no_such_file') ||
        lower.contains('cannot find the file') ||
        lower.contains('cannot find the path');
  }

  bool _isFreshlyWarmed(String smbPath) {
    final ts = _warmedFileAt[smbPath];
    if (ts == null) return false;
    return DateTime.now().difference(ts) < const Duration(seconds: 20);
  }

  /// Pre-resolves and caches SMB file metadata (`SmbFile`) in the background
  /// so an upcoming swipe opens the stream without a cold directory stat RTT.
  Future<void> warmUpFileMetadata(String relativeOrFullPath) async {
    final smbPath = relativeOrFullPath.startsWith('/')
        ? relativeOrFullPath
        : _fullSmbPath(relativeOrFullPath);
    if (_fileCache.containsKey(smbPath) && _isFreshlyWarmed(smbPath)) {
      return;
    }
    try {
      await _withReconnectRetry((conn) async {
        final smbFile = await conn.file(smbPath);
        if (smbFile.isExists && smbFile.isFile()) {
          _fileCache[smbPath] = smbFile;
          _warmedFileAt[smbPath] = DateTime.now();
        }
      });
    } catch (_) {}
  }

  @override
  Future<Uri> resolvePlayableUri(MediaItem item) async {
    final relOrUri = item.isTrashed ? item.uri : item.relativePath;
    final smbPath =
        relOrUri.startsWith('/') ? relOrUri : _fullSmbPath(relOrUri);
    // Seed `_fileCache` directly from persisted `item.sizeBytes` when not yet
    // cached (e.g. cold app start) so the initial HTTP Range request skips a
    // blocking `conn.file()` stat round-trip. Deleted files are still detected
    // immediately on `openFile` (`NT_STATUS_OBJECT_NAME_NOT_FOUND`).
    if (!_fileCache.containsKey(smbPath) && item.sizeBytes > 0) {
      final share = SmbConnect.getShare(smbPath);
      final uncPath = SmbConnect.getUncPath(smbPath);
      _fileCache[smbPath] = SmbFile(
        smbPath,
        uncPath,
        share,
        0,
        item.fileModifiedAt?.millisecondsSinceEpoch ?? 0,
        0,
        SmbConstants.ATTR_NORMAL,
        item.sizeBytes,
        true,
      );
    }
    await proxy.start();
    return proxy.buildStreamUri(
      sourceId: id,
      relativePath: relOrUri,
    );
  }

  /// Opens a [RandomAccessByteSource] for [SmbStreamProxy] to serve HTTP Range
  /// requests directly from the SMB share.
  ///
  /// When [useCache] is `false` (e.g. network speed tests), reads bypass and do
  /// not populate the in-memory block cache.
  Future<RandomAccessByteSource?> openByteSource(
    String relativeOrFullPath, {
    bool useCache = true,
  }) async {
    return _withReconnectRetry((conn) async {
      final smbPath = relativeOrFullPath.startsWith('/')
          ? relativeOrFullPath
          : _fullSmbPath(relativeOrFullPath);
      final cached = _fileCache[smbPath];
      final SmbFile smbFile;
      try {
        smbFile = (cached != null && cached.isExists && cached.isFile())
            ? cached
            : await conn.file(smbPath);
      } catch (e) {
        if (_isNotFoundError(e)) {
          _fileCache.remove(smbPath);
          return null;
        }
        rethrow;
      }
      if (!smbFile.isExists || !smbFile.isFile()) {
        _fileCache.remove(smbPath);
        return null;
      }
      _fileCache[smbPath] = smbFile;
      return _SmbRandomAccessByteSource(
        primaryConn: conn,
        getSocketPool: (desired) => _ensureReadSocketPool(conn, desired),
        file: smbFile,
        contentType: SmbStreamProxy.mimeTypeForPath(smbFile.name),
        blockCache: useCache ? _blockCache : null,
        handlePool: useCache ? _handlePool : null,
        onNetworkBytes: onNetworkBytes,
        onTtfbSample: onTtfbSample,
        onBurstTransfer: onBurstTransfer,
        maxReadSocketsProvider: maxReadSocketsProvider,
        onNotFound: (path) {
          _fileCache.remove(path);
          _warmedFileAt.remove(path);
        },
        onConnectionError: (failedConn, error) {
          if (!_isStaleSessionError(error)) return;
          _handlePool.dropConnection(failedConn);
          if (identical(_connection, failedConn)) {
            _connection = null;
          }
          _readWorkers.remove(failedConn);
          failedConn.close().catchError((_) {});
        },
      );
    });
  }

  @override
  Future<String> moveToTrash(MediaItem item) async {
    final srcPath =
        item.uri.startsWith('/') ? item.uri : _fullSmbPath(item.relativePath);
    await _handlePool.closeForPath(srcPath);
    final conn = await _ensureConnected();
    final trashPath = _trashSmbPathForItem(item);
    final trashFolder = await conn.file(trashPath);
    if (!trashFolder.isExists) {
      await conn.createFolder(trashPath);
    }
    final srcFile = await conn.file(srcPath);
    if (!srcFile.isExists) return srcPath;

    final stamp = DateTime.now().millisecondsSinceEpoch;
    final stem = p.basenameWithoutExtension(srcFile.name);
    final ext = p.extension(srcFile.name);
    final dstPath = '$trashPath/${stem}_$stamp$ext';
    await conn.rename(srcFile, dstPath, replace: true);
    _fileCache.remove(srcPath);
    return dstPath;
  }

  @override
  Future<String> restoreFromTrash(MediaItem item) async {
    await _handlePool.closeForPath(item.uri);
    final conn = await _ensureConnected();
    final trashedFile = await conn.file(item.uri);
    final dstPath = _fullSmbPath(item.relativePath);
    if (!trashedFile.isExists) return dstPath;
    await conn.rename(trashedFile, dstPath, replace: true);
    _fileCache.remove(item.uri);
    return dstPath;
  }

  Future<void> _deleteWithReconnectRetry(SmbConnect conn, SmbFile file) async {
    await _handlePool.closeForPath(file.path);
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
    final trashPaths = _isMultiShare
        ? [for (final share in _configuredShares) '/$share/$kSwipeTrashFolderName']
        : <String>[_trashSmbPath];
    var removed = 0;
    for (final trashPath in trashPaths) {
      final conn = await _ensureConnected();
      final trashFolder = await conn.file(trashPath);
      if (!trashFolder.isExists) continue;
      final entries = await conn.listFiles(trashFolder);
      for (final entry in entries) {
        if (entry.isFile()) {
          await _deleteWithReconnectRetry(await _ensureConnected(), entry);
          _fileCache.remove(entry.path);
          removed++;
        }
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
  Future<List<String>> listSubdirectories(String relativeDir) async {
    final norm = normalizeRemoteRelativeDir(relativeDir);
    if (_isMultiShare && norm.isEmpty) {
      return List<String>.of(_configuredShares);
    }
    final conn = await _ensureConnected();
    final targetPath = norm.isEmpty ? _baseSmbPath : _fullSmbPath(norm);
    final folder = await conn.file(targetPath);
    if (!folder.isExists || !folder.isDirectory()) {
      return const <String>[];
    }
    final entries = await conn.listFiles(folder);
    final names = <String>[];
    for (final entry in entries) {
      if (!entry.isDirectory()) continue;
      final name = entry.name;
      if (name.isEmpty ||
          name == '.' ||
          name == '..' ||
          name.startsWith('.') ||
          isIgnoredNasSystemFolderName(name)) {
        continue;
      }
      names.add(name);
    }
    names.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return names;
  }

  Future<void> _ensureDirectoryOnConn(
    SmbConnect conn,
    String relativeDir,
  ) async {
    final norm = normalizeRemoteRelativeDir(relativeDir);
    if (norm.isEmpty) return;
    final segs = norm.split('/');
    final startIdx = _isMultiShare &&
            segs.isNotEmpty &&
            _configuredShares.contains(segs.first)
        ? 1
        : 0;
    for (var i = startIdx; i < segs.length; i++) {
      final subRel = segs.sublist(0, i + 1).join('/');
      final fullPath = _fullSmbPath(subRel);
      final existing = await conn.file(fullPath);
      if (!existing.isExists) {
        await conn.createFolder(fullPath);
      }
    }
  }

  @override
  Future<void> ensureDirectory(String relativeDir) async {
    final conn = await _ensureConnected();
    await _ensureDirectoryOnConn(conn, relativeDir);
  }

  @override
  Future<bool> remoteFileExists(String relativePath) async {
    final norm = normalizeRemoteRelativeDir(relativePath);
    if (norm.isEmpty) return false;
    final conn = await _ensureConnected();
    final f = await conn.file(_fullSmbPath(norm));
    return f.isExists;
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
    final fileName = p.posix.basename(srcRel.isNotEmpty ? srcRel : item.uri);
    final srcPath =
        item.uri.startsWith('/') ? item.uri : _fullSmbPath(item.relativePath);

    if (srcDir == dstDir) {
      return RemoteMoveResult(
        relativePath: srcRel,
        uri: srcPath,
        finalFileName: fileName,
        wasSkipped: true,
      );
    }

    if (_isMultiShare) {
      final srcShare = srcRel.split('/').firstOrNull ?? '';
      final dstShare = dstDir.split('/').firstOrNull ?? '';
      if (dstShare.isEmpty ||
          !_configuredShares.contains(dstShare) ||
          (srcShare.isNotEmpty && srcShare != dstShare)) {
        throw UnsupportedError('CROSS_SHARE_MOVE_UNSUPPORTED');
      }
    }

    await _handlePool.closeForPath(srcPath);
    final conn = await _ensureConnected();
    await _ensureDirectoryOnConn(conn, dstDir);

    final srcFile = await conn.file(srcPath);
    if (!srcFile.isExists) {
      throw FileSystemException('源文件不存在', srcPath);
    }

    var finalName = fileName;
    final candidateRel = dstDir.isEmpty ? finalName : '$dstDir/$finalName';
    final exists = await remoteFileExists(candidateRel);
    if (exists) {
      if (conflictPolicy == UploadConflictPolicy.skip) {
        return RemoteMoveResult(
          relativePath: srcRel,
          uri: srcPath,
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
    final dstPath = _fullSmbPath(dstRel);
    await conn.rename(
      srcFile,
      dstPath,
      replace: conflictPolicy == UploadConflictPolicy.overwrite,
    );
    _fileCache.remove(srcPath);
    _fileCache.remove(dstPath);
    return RemoteMoveResult(
      relativePath: dstRel,
      uri: dstPath,
      finalFileName: finalName,
    );
  }

  Future<void> _writeLocalFileViaFastSmb2(
    _FastSmb2Connect conn,
    SmbFile remoteFile,
    File localFile,
    int totalBytes, {
    void Function(int sentBytes, int totalBytes)? onProgress,
    bool Function()? isCancelled,
  }) async {
    final tree = await conn.getShareTree(remoteFile.share);
    final createResp = await conn.openFile(
      remoteFile,
      access: SmbConstants.FILE_WRITE_DATA | SmbConstants.FILE_READ_ATTRIBUTES,
      openFlags: SmbConstants.O_CREAT | SmbConstants.O_TRUNC,
      sharing: SmbConstants.FILE_SHARE_READ,
      attrs: SmbConstants.ATTR_NORMAL,
    );
    if (createResp.status != NtStatus.NT_STATUS_OK) {
      throw SmbReadableException(
        SmbException.getMessageByCode(createResp.status),
      );
    }
    final fileId = createResp.fileId;
    var maxWrite = 512 * 1024;
    final neg = conn.transport.getNegotiatedResponse();
    if (neg is Smb2NegotiateResponse) {
      final negotiated = neg.maxWriteSize;
      if (negotiated > 0) {
        maxWrite = min(maxWrite, negotiated);
      }
    }
    maxWrite = max(64 * 1024, min(maxWrite, 512 * 1024));

    try {
      final raf = await localFile.open(mode: FileMode.read);
      var offset = 0;
      onProgress?.call(0, totalBytes);
      try {
        while (offset < totalBytes) {
          if (isCancelled?.call() == true) {
            throw const UploadCancelledException();
          }
          final remaining = totalBytes - offset;
          final toRead = remaining < maxWrite ? remaining : maxWrite;
          final chunk = await raf.read(toRead);
          if (chunk.isEmpty) break;

          var chunkOff = 0;
          while (chunkOff < chunk.length) {
            if (isCancelled?.call() == true) {
              throw const UploadCancelledException();
            }
            final sliceLen = chunk.length - chunkOff;
            final req = _Smb2FastWriteRequest(
              tree.config,
              fileId,
              data1: chunk,
              dataOffset: chunkOff,
              dataLength: sliceLen,
              offset: offset,
            );
            tree.prepare(req);
            final resp =
                await tree.transport.sendrecv<_Smb2FastWriteResponse>(
              req,
              params: const {RequestParam.NO_RETRY},
            );
            if (resp.status != NtStatus.NT_STATUS_OK) {
              throw SmbReadableException(
                SmbException.getMessageByCode(resp.status),
              );
            }
            final written = resp.count;
            if (written <= 0) {
              throw const SmbReadableException('SMB 服务器返回写入字节数为 0');
            }
            offset += written;
            chunkOff += written;
            onProgress?.call(offset, totalBytes);
          }
        }
      } finally {
        await raf.close();
      }
    } finally {
      try {
        final closeReq = Smb2CloseRequest(
          tree.config,
          fileId: fileId,
          fileName: remoteFile.uncPath,
        );
        closeReq.setCloseFlags(
          Smb2CloseResponse.SMB2_CLOSE_FLAG_POSTQUERY_ATTRIB,
        );
        tree.prepare(closeReq);
        await tree.transport.sendrecv(
          closeReq,
          params: const {RequestParam.NO_RETRY},
        );
      } catch (_) {}
    }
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
    final localFile = File(localFilePath);
    if (!await localFile.exists()) {
      throw FileSystemException('本地文件不存在', localFilePath);
    }
    final totalBytes = await localFile.length();
    // Use a dedicated SMB connection for upload so playback reads stay smooth.
    final conn = await _createSocketConnection();
    try {
      final dir = normalizeRemoteRelativeDir(targetRelativeDir);
      if (dir.isNotEmpty) {
        await _ensureDirectoryOnConn(conn, dir);
      }

      String joinRel(String name) => dir.isEmpty ? name : '$dir/$name';
      Future<bool> existsOnConn(String rel) async {
        final f = await conn.file(_fullSmbPath(rel));
        return f.isExists;
      }

      var finalName = fileName;
      final initialRel = joinRel(fileName);
      if (await existsOnConn(initialRel)) {
        switch (conflictPolicy) {
          case UploadConflictPolicy.skip:
            return RemoteUploadResult(
              relativePath: initialRel,
              uri: _fullSmbPath(initialRel),
              finalFileName: finalName,
              sizeBytes: totalBytes,
              wasSkipped: true,
              uploadedAt: DateTime.now(),
            );
          case UploadConflictPolicy.autoRename:
            finalName = await resolveUniqueRemoteFileName(
              relativeDir: dir,
              fileName: fileName,
              exists: existsOnConn,
            );
          case UploadConflictPolicy.overwrite:
            break;
        }
      }

      final finalRel = joinRel(finalName);
      final finalSmbPath = _fullSmbPath(finalRel);
      final tempName =
          '.$finalName.${DateTime.now().millisecondsSinceEpoch}.aix_uploading';
      final tempSmbPath = _fullSmbPath(joinRel(tempName));
      final tempFile = await conn.createFile(tempSmbPath);

      try {
        if (conn is _FastSmb2Connect) {
          await _writeLocalFileViaFastSmb2(
            conn,
            tempFile,
            localFile,
            totalBytes,
            onProgress: onProgress,
            isCancelled: isCancelled,
          );
        } else {
          final sink = await conn.openWrite(tempFile);
          var sent = 0;
          onProgress?.call(0, totalBytes);
          try {
            await for (final chunk in localFile.openRead()) {
              if (isCancelled?.call() == true) {
                throw const UploadCancelledException();
              }
              sink.add(chunk);
              sent += chunk.length;
              onProgress?.call(sent, totalBytes);
            }
            await sink.flush();
          } finally {
            await sink.close();
          }
        }

        if (isCancelled?.call() == true) {
          throw const UploadCancelledException();
        }

        final freshTemp = await conn.file(tempSmbPath);
        await conn.rename(
          freshTemp,
          finalSmbPath,
          replace: conflictPolicy == UploadConflictPolicy.overwrite,
        );
        _fileCache.remove(finalSmbPath);
        return RemoteUploadResult(
          relativePath: finalRel,
          uri: finalSmbPath,
          finalFileName: finalName,
          sizeBytes: totalBytes,
          wasSkipped: false,
          uploadedAt: DateTime.now(),
        );
      } catch (_) {
        try {
          final leftover = await conn.file(tempSmbPath);
          if (leftover.isExists) {
            await conn.delete(leftover);
          }
        } catch (_) {}
        rethrow;
      }
    } finally {
      await conn.close().catchError((_) {});
    }
  }

  @override
  Future<void> dispose() async {
    await _handlePool.closeAll();
    _fileCache.clear();
    _warmedFileAt.clear();
    _blockCache.clear();
    _connectingFuture = null;
    _warmingWorkersFuture = null;
    final conn = _connection;
    _connection = null;
    final workers = List<SmbConnect>.of(_readWorkers);
    _readWorkers.clear();
    await Future.wait([
      if (conn != null) conn.close().catchError((_) {}),
      for (final w in workers) w.close().catchError((_) {}),
    ]);
  }
}

class _SmbBlockCache {
  _SmbBlockCache({required this.maxBlocks});

  final int maxBlocks;
  final LinkedHashMap<String, Uint8List> _blocks =
      LinkedHashMap<String, Uint8List>();

  static String _key(String filePath, int blockStart) => '$filePath#$blockStart';

  Uint8List? get(String filePath, int blockStart) {
    final key = _key(filePath, blockStart);
    final value = _blocks.remove(key);
    if (value != null) {
      _blocks[key] = value;
    }
    return value;
  }

  void put(String filePath, int blockStart, Uint8List data) {
    if (data.isEmpty) return;
    final key = _key(filePath, blockStart);
    _blocks.remove(key);
    _blocks[key] = data;
    while (_blocks.length > maxBlocks) {
      _blocks.remove(_blocks.keys.first);
    }
  }

  void clear() => _blocks.clear();
}

class _SmbLeasedHandle {
  _SmbLeasedHandle({
    required this.conn,
    required this.tree,
    required this.fileId,
    required this.filePath,
    required this.uncPath,
  });

  final _FastSmb2Connect conn;
  final SmbTree tree;
  final Uint8List fileId;
  final String filePath;
  final String uncPath;
  int inUseCount = 0;
  bool invalidated = false;
  Timer? idleTimer;
}

/// Short-lived LRU lease pool for read-only SMB2 `fileId` handles so consecutive
/// HTTP Range seeks (`ftyp` -> tail `moov` -> `mdat`) reuse the already-open
/// handle in 0 RTT instead of paying `SMB2_CREATE` + `SMB2_CLOSE` per seek.
class _SmbOpenHandlePool {
  static const int maxIdleEntries = 9;
  static const Duration idleTtl = Duration(seconds: 12);
  final LinkedHashMap<String, List<_SmbLeasedHandle>> _byKey =
      LinkedHashMap<String, List<_SmbLeasedHandle>>();

  static String _key(_FastSmb2Connect conn, String path) =>
      '${identityHashCode(conn)}::$path';

  _SmbLeasedHandle? takeIdle(_FastSmb2Connect conn, String filePath) {
    final key = _key(conn, filePath);
    final bucket = _byKey[key];
    if (bucket == null || bucket.isEmpty) return null;
    for (final entry in bucket) {
      if (!entry.invalidated && entry.inUseCount == 0) {
        entry.idleTimer?.cancel();
        entry.idleTimer = null;
        entry.inUseCount = 1;
        // Refresh LRU position.
        _byKey.remove(key);
        _byKey[key] = bucket;
        return entry;
      }
    }
    return null;
  }

  _SmbLeasedHandle registerOpened({
    required _FastSmb2Connect conn,
    required SmbTree tree,
    required Uint8List fileId,
    required String filePath,
    required String uncPath,
  }) {
    final entry = _SmbLeasedHandle(
      conn: conn,
      tree: tree,
      fileId: fileId,
      filePath: filePath,
      uncPath: uncPath,
    )..inUseCount = 1;
    final key = _key(conn, filePath);
    final bucket = _byKey.remove(key) ?? <_SmbLeasedHandle>[];
    bucket.add(entry);
    _byKey[key] = bucket;
    _evictExcessIdle();
    return entry;
  }

  void release(_SmbLeasedHandle entry, {bool invalidate = false}) {
    if (entry.inUseCount > 0) {
      entry.inUseCount--;
    }
    if (invalidate) {
      entry.invalidated = true;
    }
    if (entry.inUseCount > 0) return;
    if (entry.invalidated) {
      _removeEntry(entry);
      unawaited(_sendClose(entry));
      return;
    }
    entry.idleTimer?.cancel();
    entry.idleTimer = Timer(idleTtl, () {
      if (entry.inUseCount == 0) {
        _removeEntry(entry);
        unawaited(_sendClose(entry));
      }
    });
    _evictExcessIdle();
  }

  void _evictExcessIdle() {
    var idleTotal = 0;
    for (final bucket in _byKey.values) {
      for (final e in bucket) {
        if (e.inUseCount == 0 && !e.invalidated) idleTotal++;
      }
    }
    if (idleTotal <= maxIdleEntries) return;

    final keys = _byKey.keys.toList(growable: false);
    for (final k in keys) {
      if (idleTotal <= maxIdleEntries) break;
      final bucket = _byKey[k];
      if (bucket == null) continue;
      final idleInBucket = bucket
          .where((e) => e.inUseCount == 0 && !e.invalidated)
          .toList(growable: false);
      for (final victim in idleInBucket) {
        if (idleTotal <= maxIdleEntries) break;
        idleTotal--;
        victim.idleTimer?.cancel();
        bucket.remove(victim);
        unawaited(_sendClose(victim));
      }
      if (bucket.isEmpty) {
        _byKey.remove(k);
      }
    }
  }

  void _removeEntry(_SmbLeasedHandle entry) {
    entry.idleTimer?.cancel();
    entry.idleTimer = null;
    final key = _key(entry.conn, entry.filePath);
    final bucket = _byKey[key];
    if (bucket != null) {
      bucket.remove(entry);
      if (bucket.isEmpty) {
        _byKey.remove(key);
      }
    }
  }

  void dropConnection(SmbConnect conn) {
    if (conn is! _FastSmb2Connect) return;
    final prefix = '${identityHashCode(conn)}::';
    final keys =
        _byKey.keys.where((k) => k.startsWith(prefix)).toList(growable: false);
    for (final k in keys) {
      final bucket = _byKey.remove(k);
      if (bucket != null) {
        for (final e in bucket) {
          e.invalidated = true;
          e.idleTimer?.cancel();
          e.idleTimer = null;
        }
      }
    }
  }

  Future<void> closeForPath(String filePath) async {
    final toClose = <_SmbLeasedHandle>[];
    final suffix = '::$filePath';
    final keys =
        _byKey.keys.where((k) => k.endsWith(suffix)).toList(growable: false);
    for (final k in keys) {
      final bucket = _byKey.remove(k);
      if (bucket != null) {
        for (final e in bucket) {
          e.invalidated = true;
          e.idleTimer?.cancel();
          e.idleTimer = null;
          toClose.add(e);
        }
      }
    }
    if (toClose.isNotEmpty) {
      await Future.wait(toClose.map(_sendClose));
    }
  }

  Future<void> closeAll() async {
    final toClose = <_SmbLeasedHandle>[];
    for (final bucket in _byKey.values) {
      for (final e in bucket) {
        e.invalidated = true;
        e.idleTimer?.cancel();
        e.idleTimer = null;
        toClose.add(e);
      }
    }
    _byKey.clear();
    if (toClose.isNotEmpty) {
      await Future.wait(toClose.map(_sendClose));
    }
  }

  static Future<void> _sendClose(_SmbLeasedHandle h) async {
    try {
      final closeReq = Smb2CloseRequest(
        h.tree.config,
        fileId: h.fileId,
        fileName: h.uncPath,
      );
      closeReq.setCloseFlags(
        Smb2CloseResponse.SMB2_CLOSE_FLAG_POSTQUERY_ATTRIB,
      );
      h.tree.prepare(closeReq);
      await h.tree.transport.sendrecv(
        closeReq,
        params: const {RequestParam.NO_RETRY},
      );
    } catch (_) {}
  }
}

class _SmbRandomAccessByteSource implements RandomAccessByteSource {
  _SmbRandomAccessByteSource({
    required this.primaryConn,
    required this.getSocketPool,
    required this.file,
    required this.contentType,
    required this.blockCache,
    this.handlePool,
    this.onNetworkBytes,
    this.onTtfbSample,
    this.onBurstTransfer,
    this.maxReadSocketsProvider,
    this.onNotFound,
    this.onConnectionError,
  });

  final SmbConnect primaryConn;
  final Future<List<SmbConnect>> Function(int desiredTotal) getSocketPool;
  final SmbFile file;
  final _SmbBlockCache? blockCache;
  final _SmbOpenHandlePool? handlePool;
  final void Function(int bytes)? onNetworkBytes;
  final void Function(int ttfbMs)? onTtfbSample;
  final void Function(int bytes, int elapsedMicroseconds)? onBurstTransfer;
  final int Function()? maxReadSocketsProvider;
  final void Function(String smbPath)? onNotFound;
  final void Function(SmbConnect conn, Object error)? onConnectionError;

  @override
  final String contentType;

  @override
  Future<int> getLength() async => file.size;

  @override
  Stream<Uint8List> openRange(int start, int end) {
    if (primaryConn is _FastSmb2Connect && primaryConn.transport.isSMB2()) {
      return _openSmb2FastRange(start, end);
    }
    return _openLegacyRange(start, end);
  }

  Stream<Uint8List> _openSmb2FastRange(int start, int end) async* {
    final total = end - start;
    if (total <= 0) return;

    final nego = primaryConn.transport.getNegotiatedResponse();
    final negoMaxRead =
        nego is Smb2NegotiateResponse ? nego.maxReadSize : 65535;
    // Fixed 128 KB cache page granularity; multi-page bursts scale dynamically
    // from 1 page (128 KB initial probe) -> 2 pages (256 KB) -> 4 pages (512 KB)
    // so short header/moov probes never trigger 3 MB of wasted read-ahead.
    final pageSize = negoMaxRead >= 131072
        ? 131072
        : (negoMaxRead >= 64936 ? 64936 : max(4096, negoMaxRead & ~0x7));
    final maxBurstPages =
        (pageSize == 131072 && negoMaxRead >= 524288) ? 4 : 1;

    var yieldOffset = start;

    void putPagesInCache(int alignedStart, Uint8List data) {
      final cache = blockCache;
      if (cache == null || data.isEmpty) return;
      var off = 0;
      while (off < data.length) {
        final take = min(pageSize, data.length - off);
        // Copy or slice cleanly into page-sized chunks for O(1) page lookup.
        final slice = (off == 0 && take == data.length)
            ? data
            : Uint8List.fromList(Uint8List.sublistView(data, off, off + take));
        cache.put(file.path, alignedStart + off, slice);
        off += take;
      }
    }

    // Fast path: serve any already-cached 128 KB pages from RAM with zero SMB
    // round-trips.
    while (yieldOffset < end) {
      final pageStart = (yieldOffset ~/ pageSize) * pageSize;
      final cached = blockCache?.get(file.path, pageStart);
      if (cached == null) break;
      final inPage = yieldOffset - pageStart;
      if (inPage >= cached.length) break;
      final take = min(end - yieldOffset, cached.length - inPage);
      yield Uint8List.sublistView(cached, inPage, inPage + take);
      yieldOffset += take;
    }
    if (yieldOffset >= end) return;

    final leasedHandles = <_SmbLeasedHandle>[];
    final ephemeralHandles =
        <({_FastSmb2Connect conn, SmbTree tree, Uint8List fileId})>[];
    final inFlightFutures = <Future<void>>{};
    var closed = false;
    var hadHandleError = false;

    Future<({_FastSmb2Connect conn, SmbTree tree, Uint8List fileId})?>
        acquireOne(_FastSmb2Connect conn, {bool reportTtfb = false}) async {
      final reused = handlePool?.takeIdle(conn, file.path);
      if (reused != null) {
        leasedHandles.add(reused);
        return (conn: reused.conn, tree: reused.tree, fileId: reused.fileId);
      }
      try {
        final tree = await conn.getShareTree(file.share);
        final createSw = Stopwatch()..start();
        final createResp = await conn.openFile(
          file,
          access: SmbConstants.O_RDONLY,
          openFlags: 0,
          sharing: SmbConstants.DEFAULT_SHARING,
          attrs: SmbConstants.ATTR_NORMAL,
        );
        createSw.stop();
        if (reportTtfb && createResp.status == NtStatus.NT_STATUS_OK) {
          onTtfbSample?.call(createSw.elapsedMilliseconds);
        }
        if (createResp.status != NtStatus.NT_STATUS_OK) {
          final err =
              SmbException(SmbException.getMessageByCode(createResp.status));
          if (createResp.status == NtStatus.NT_STATUS_OBJECT_NAME_NOT_FOUND ||
              createResp.status == NtStatus.NT_STATUS_OBJECT_PATH_NOT_FOUND ||
              createResp.status == NtStatus.NT_STATUS_NO_SUCH_FILE) {
            onNotFound?.call(file.path);
          }
          throw err;
        }
        final pool = handlePool;
        if (pool != null) {
          final leased = pool.registerOpened(
            conn: conn,
            tree: tree,
            fileId: createResp.fileId,
            filePath: file.path,
            uncPath: file.uncPath,
          );
          leasedHandles.add(leased);
        } else {
          ephemeralHandles.add(
            (conn: conn, tree: tree, fileId: createResp.fileId),
          );
        }
        return (conn: conn, tree: tree, fileId: createResp.fileId);
      } catch (e) {
        onConnectionError?.call(conn, e);
        return null;
      }
    }

    Future<Uint8List> readSpanOnHandle(
      ({_FastSmb2Connect conn, SmbTree tree, Uint8List fileId}) slot,
      int spanStart,
      int spanLen,
    ) async {
      final readSw = Stopwatch()..start();
      var got = 0;
      Uint8List? firstPiece;
      BytesBuilder? assembled;
      while (got < spanLen && !closed) {
        final curOff = spanStart + got;
        final curLen = spanLen - got;
        final req = _Smb2FastReadRequest(
          slot.tree.config,
          slot.fileId,
          readLength: curLen,
          offset: curOff,
          remainingBytes: max(0, end - (curOff + curLen)),
        );
        slot.tree.prepare(req);
        final resp = await slot.tree.transport.sendrecv<_Smb2FastReadResponse>(
          req,
          params: const {RequestParam.NO_RETRY},
        );
        if (resp.status == NtStatus.NT_STATUS_END_OF_FILE) {
          break;
        }
        if (resp.status != NtStatus.NT_STATUS_OK &&
            resp.status != NtStatus.NT_STATUS_BUFFER_OVERFLOW) {
          throw SmbException(SmbException.getMessageByCode(resp.status));
        }
        final piece = resp.payloadChunk;
        if (piece == null || piece.isEmpty) break;
        onNetworkBytes?.call(piece.length);
        if (got == 0 && piece.length == spanLen) {
          firstPiece = piece;
          got = spanLen;
          break;
        }
        assembled ??= BytesBuilder(copy: false);
        if (firstPiece != null) {
          assembled.add(firstPiece);
          firstPiece = null;
        }
        assembled.add(piece);
        got += piece.length;
      }
      readSw.stop();
      final result = firstPiece ??
          (assembled != null ? assembled.takeBytes() : Uint8List(0));
      if (result.length >= 64 * 1024) {
        onBurstTransfer?.call(result.length, readSw.elapsedMicroseconds);
      }
      return result;
    }

    try {
      final primary = primaryConn as _FastSmb2Connect;
      var firstHandle = await acquireOne(primary, reportTtfb: true);
      if (firstHandle == null) {
        throw SmbIOException('Failed to open SMB file ${file.path}');
      }

      // Stage 1: Nimble 1-page (128 KB) probe read. If `mpv` only needed the
      // 32-byte `ftyp` header before jumping to EOF for `moov`, it closes the
      // loopback socket right after this yield and `SmbStreamProxy` cancels us
      // immediately with zero wasted multi-megabyte read-ahead!
      final firstPageStart = (yieldOffset ~/ pageSize) * pageSize;
      final firstPageLen = min(pageSize, file.size - firstPageStart);
      if (firstPageLen <= 0) return;

      Uint8List firstPage;
      try {
        firstPage =
            await readSpanOnHandle(firstHandle, firstPageStart, firstPageLen);
      } catch (_) {
        // A leased fileId may have expired server-side; invalidate and retry once.
        hadHandleError = true;
        for (final l in leasedHandles) {
          handlePool?.release(l, invalidate: true);
        }
        leasedHandles.clear();
        firstHandle = await acquireOne(primary, reportTtfb: true);
        if (firstHandle == null) rethrow;
        hadHandleError = false;
        firstPage =
            await readSpanOnHandle(firstHandle, firstPageStart, firstPageLen);
      }

      if (firstPage.isEmpty) return;
      putPagesInCache(firstPageStart, firstPage);
      final firstInPage = yieldOffset - firstPageStart;
      if (firstInPage < firstPage.length) {
        final take = min(end - yieldOffset, firstPage.length - firstInPage);
        yield Uint8List.sublistView(
          firstPage,
          firstInPage,
          firstInPage + take,
        );
        yieldOffset += take;
      }

      // Drain any subsequent cached 128 KB pages.
      while (yieldOffset < end) {
        final pStart = (yieldOffset ~/ pageSize) * pageSize;
        final cached = blockCache?.get(file.path, pStart);
        if (cached == null) break;
        final inPage = yieldOffset - pStart;
        if (inPage >= cached.length) break;
        final take = min(end - yieldOffset, cached.length - inPage);
        yield Uint8List.sublistView(cached, inPage, inPage + take);
        yieldOffset += take;
      }
      if (yieldOffset >= end || closed) return;

      // Stage 2: 2-page (256 KB) intermediate ramp read on the primary handle
      // to deliver initial video keyframes fast while confirming sequential play.
      if (maxBurstPages >= 2) {
        final secondStart = (yieldOffset ~/ pageSize) * pageSize;
        final secondSpan = pageSize * 2;
        final secondLen = min(secondSpan, file.size - secondStart);
        if (secondLen > 0) {
          final secondData =
              await readSpanOnHandle(firstHandle, secondStart, secondLen);
          if (secondData.isEmpty) return;
          putPagesInCache(secondStart, secondData);
          final inSpan = yieldOffset - secondStart;
          if (inSpan < secondData.length) {
            final take = min(end - yieldOffset, secondData.length - inSpan);
            yield Uint8List.sublistView(secondData, inSpan, inSpan + take);
            yieldOffset += take;
          }
          while (yieldOffset < end) {
            final pStart = (yieldOffset ~/ pageSize) * pageSize;
            final cached = blockCache?.get(file.path, pStart);
            if (cached == null) break;
            final inPage = yieldOffset - pStart;
            if (inPage >= cached.length) break;
            final take = min(end - yieldOffset, cached.length - inPage);
            yield Uint8List.sublistView(cached, inPage, inPage + take);
            yieldOffset += take;
          }
        }
      }
      if (yieldOffset >= end || closed) return;

      // Stage 3: Confirmed sequential stream — expand to multi-socket 512 KB
      // pipelined bursts for full 16+ MB/s throughput.
      final burstSize = pageSize * maxBurstPages;
      final remainingAfterRamp = end - yieldOffset;
      final handles =
          <({_FastSmb2Connect conn, SmbTree tree, Uint8List fileId})>[
        firstHandle,
      ];
      final maxAllowedSockets =
          (maxReadSocketsProvider?.call() ?? 3).clamp(1, 3);
      final rawDesired = remainingAfterRamp <= burstSize
          ? 1
          : (remainingAfterRamp <= burstSize * 2 ? 2 : 3);
      final desiredSockets = min(rawDesired, maxAllowedSockets);
      if (desiredSockets > 1) {
        final sockets = await getSocketPool(desiredSockets);
        final extraResults = await Future.wait(
          sockets
              .whereType<_FastSmb2Connect>()
              .where((c) => !identical(c, primary))
              .map((c) => acquireOne(c)),
        );
        for (final r in extraResults) {
          if (r != null) handles.add(r);
        }
      }

      final slots = <({_FastSmb2Connect conn, SmbTree tree, Uint8List fileId})>[
        ...handles,
        if (remainingAfterRamp > burstSize * handles.length) ...handles,
      ];
      final maxWindowBursts = max(handles.length + 1, 4);
      final freeSlots = List.of(slots);
      final readyPages = <int, Uint8List>{};
      var nextPageStart = (yieldOffset ~/ pageSize) * pageSize;
      Object? fatalError;
      Completer<void>? notify;

      void wake() {
        final c = notify;
        if (c != null && !c.isCompleted) {
          notify = null;
          c.complete();
        }
      }

      void scheduleMore() {
        if (closed || fatalError != null) return;
        final windowLimit =
            ((yieldOffset ~/ pageSize) + maxWindowBursts * maxBurstPages) *
                pageSize;
        while (freeSlots.isNotEmpty &&
            nextPageStart < end &&
            nextPageStart < windowLimit) {
          // Skip any leading pages already present in RAM cache.
          final cachedLead = blockCache?.get(file.path, nextPageStart);
          if (cachedLead != null) {
            readyPages[nextPageStart] = cachedLead;
            nextPageStart += pageSize;
            continue;
          }
          final bStart = nextPageStart;
          var pagesToFetch = 1;
          while (pagesToFetch < maxBurstPages &&
              (bStart + pagesToFetch * pageSize) < end &&
              blockCache?.get(file.path, bStart + pagesToFetch * pageSize) ==
                  null) {
            pagesToFetch++;
          }
          nextPageStart += pagesToFetch * pageSize;
          final bLen = min(pagesToFetch * pageSize, file.size - bStart);
          if (bLen <= 0) break;
          final slot = freeSlots.removeLast();

          late final Future<void> job;
          job = () async {
            try {
              final data = await readSpanOnHandle(slot, bStart, bLen);
              if (data.isNotEmpty) {
                putPagesInCache(bStart, data);
                var off = 0;
                while (off < data.length) {
                  final take = min(pageSize, data.length - off);
                  readyPages[bStart + off] = Uint8List.sublistView(
                    data,
                    off,
                    off + take,
                  );
                  off += take;
                }
              } else {
                readyPages[bStart] = data;
              }
            } catch (e) {
              hadHandleError = true;
              onConnectionError?.call(slot.conn, e);
              fatalError ??= e;
            } finally {
              inFlightFutures.remove(job);
              freeSlots.add(slot);
              if (!closed) {
                scheduleMore();
                wake();
              }
            }
          }();
          inFlightFutures.add(job);
        }
      }

      scheduleMore();
      while (yieldOffset < end) {
        if (fatalError != null) throw fatalError!;
        final pStart = (yieldOffset ~/ pageSize) * pageSize;
        final page =
            readyPages.remove(pStart) ?? blockCache?.get(file.path, pStart);
        if (page != null) {
          if (page.isEmpty) break;
          final inPage = yieldOffset - pStart;
          if (inPage >= page.length) break;
          final take = min(end - yieldOffset, page.length - inPage);
          yield Uint8List.sublistView(page, inPage, inPage + take);
          yieldOffset += take;
          scheduleMore();
          continue;
        }
        if (inFlightFutures.isEmpty && nextPageStart >= end) break;
        final c = Completer<void>();
        notify = c;
        await c.future;
      }
    } finally {
      closed = true;
      // Release leased handles back to the short-lived pool (or close ephemeral
      // handles) asynchronously after any in-flight reads settle, so cancelling
      // an HTTP Range probe returns immediately without blocking the next seek!
      final inflightSnapshot = inFlightFutures.toList(growable: false);
      final leasedSnapshot = List<_SmbLeasedHandle>.of(leasedHandles);
      final ephemeralSnapshot = List.of(ephemeralHandles);
      final invalidateOnRelease = hadHandleError;
      unawaited(() async {
        if (inflightSnapshot.isNotEmpty) {
          await Future.wait(inflightSnapshot).catchError((_) => <void>[]);
        }
        for (final l in leasedSnapshot) {
          handlePool?.release(l, invalidate: invalidateOnRelease);
        }
        if (ephemeralSnapshot.isNotEmpty) {
          await Future.wait(
            ephemeralSnapshot.map((h) async {
              try {
                final closeReq = Smb2CloseRequest(
                  h.tree.config,
                  fileId: h.fileId,
                  fileName: file.uncPath,
                );
                closeReq.setCloseFlags(
                  Smb2CloseResponse.SMB2_CLOSE_FLAG_POSTQUERY_ATTRIB,
                );
                h.tree.prepare(closeReq);
                await h.tree.transport.sendrecv(
                  closeReq,
                  params: const {RequestParam.NO_RETRY},
                );
              } catch (_) {}
            }),
          );
        }
      }());
    }
  }

  Stream<Uint8List> _openLegacyRange(int start, int end) async* {
    const chunkSize = 64936;
    final total = end - start;
    if (total <= 0) return;

    final desiredSockets =
        total <= chunkSize ? 1 : (total <= chunkSize * 4 ? 3 : 6);
    final sockets = desiredSockets <= 1
        ? <SmbConnect>[primaryConn]
        : await getSocketPool(desiredSockets);

    final openPairs = <({SmbConnect conn, RandomAccessFile raf})>[];
    try {
      final results = await Future.wait(
        sockets.map((conn) async {
          try {
            final raf = await conn.open(file, mode: FileMode.read);
            return (conn: conn, raf: raf);
          } catch (e) {
            onConnectionError?.call(conn, e);
            return null;
          }
        }),
      );
      for (final r in results) {
        if (r != null) openPairs.add(r);
      }
      if (openPairs.isEmpty) {
        final fallbackRaf = await primaryConn.open(file, mode: FileMode.read);
        openPairs.add((conn: primaryConn, raf: fallbackRaf));
      }
    } catch (e) {
      onConnectionError?.call(primaryConn, e);
      rethrow;
    }

    final inFlight = <int, Future<Uint8List>>{};
    try {
      final freeSlots = List<({SmbConnect conn, RandomAccessFile raf})>.of(openPairs);
      var nextOffset = start;
      var yieldOffset = start;

      Future<Uint8List> readWithSlot(
        ({SmbConnect conn, RandomAccessFile raf}) slot,
        int offset,
        int len,
      ) async {
        try {
          await slot.raf.setPosition(offset);
          return await slot.raf.read(len);
        } catch (e) {
          onConnectionError?.call(slot.conn, e);
          rethrow;
        } finally {
          freeSlots.add(slot);
        }
      }

      void scheduleMore() {
        while (freeSlots.isNotEmpty && nextOffset < end) {
          final offset = nextOffset;
          final remain = end - offset;
          final len = remain > chunkSize ? chunkSize : remain;
          nextOffset += len;
          final slot = freeSlots.removeLast();
          inFlight[offset] = readWithSlot(slot, offset, len);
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
      // Absorb any remaining in-flight read failures so cancelled sibling
      // futures do not surface as unhandled async exceptions.
      for (final f in inFlight.values) {
        f.catchError((_) => Uint8List(0));
      }
      await Future.wait(
        openPairs.map((s) => s.raf.close().catchError((_) {})),
      );
    }
  }
}

class _FastSmb2Connect extends Smb2Connect {
  _FastSmb2Connect(super.configuration, super.transport);

  Future<SmbTree> getShareTree(String share) => shareTree(share);
}

class _Smb2FastReadRequest extends Smb2ReadRequest {
  _Smb2FastReadRequest(
    Configuration config,
    Uint8List fileId, {
    required super.readLength,
    required super.offset,
    required super.remainingBytes,
  }) : super(config, fileId, _emptyBuf, 0) {
    final cc = ((max(readLength, 1) - 1) ~/ 65536) + 1;
    creditCharge = cc;
    credit = cc < 16 ? 16 : cc;
  }

  static final Uint8List _emptyBuf = Uint8List(0);

  @override
  Smb2ReadResponse createResponse(
    Configuration config,
    covariant dynamic req,
  ) {
    return _Smb2FastReadResponse(config);
  }
}

class _Smb2FastReadResponse extends Smb2ReadResponse {
  _Smb2FastReadResponse(Configuration config) : super(config, _emptyBuf, 0);

  static final Uint8List _emptyBuf = Uint8List(0);
  Uint8List? payloadChunk;

  @override
  int readBytesWireFormat(Uint8List buffer, int bufferIndex) {
    final start = bufferIndex;
    final structureSize = SMBUtil.readInt2(buffer, bufferIndex);
    if (structureSize == 9) {
      return readErrorResponse(buffer, bufferIndex);
    } else if (structureSize != 17) {
      throw SmbProtocolDecodingException('Expected structureSize = 17');
    }

    final dataOffset = buffer[bufferIndex + 2];
    bufferIndex += 4;
    dataLength = SMBUtil.readInt4(buffer, bufferIndex);
    bufferIndex += 4;
    dataRemaining = SMBUtil.readInt4(buffer, bufferIndex);
    bufferIndex += 4;
    bufferIndex += 4; // Reserved2

    final dataStart = getHeaderStart() + dataOffset;
    if (dataStart + dataLength > buffer.length) {
      throw SmbProtocolDecodingException('Read response exceeds packet buffer');
    }
    payloadChunk = Uint8List.sublistView(
      buffer,
      dataStart,
      dataStart + dataLength,
    );
    bufferIndex = max(bufferIndex, dataStart + dataLength);
    return bufferIndex - start;
  }
}

class _Smb2FastWriteRequest extends Smb2WriteRequest {
  _Smb2FastWriteRequest(
    super.config,
    super.fileId, {
    required super.data1,
    required super.dataOffset,
    required super.dataLength,
    required super.offset,
  }) {
    final cc = ((max(dataLength, 1) - 1) ~/ 65536) + 1;
    creditCharge = cc;
    credit = cc < 16 ? 16 : cc;
  }

  @override
  Smb2WriteResponse createResponse(
    Configuration config,
    covariant dynamic req,
  ) {
    return _Smb2FastWriteResponse(config);
  }
}

class _Smb2FastWriteResponse extends Smb2WriteResponse {
  _Smb2FastWriteResponse(super.config);

  @override
  int readBytesWireFormat(Uint8List buffer, int bufferIndex) {
    final structureSize = SMBUtil.readInt2(buffer, bufferIndex);
    if (structureSize == 9) {
      return readErrorResponse(buffer, bufferIndex);
    }
    return super.readBytesWireFormat(buffer, bufferIndex);
  }
}
