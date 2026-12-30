import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show debugPrint;

import '../models/media_item.dart';
import '../models/source_config.dart';
import '../player/adaptive_stream_policy.dart';
import '../privacy/credential_vault.dart';
import 'media_source.dart';
import 'native/cached_byte_source.dart';
import 'native/http_range_byte_source.dart';
import 'native/local_folder_source.dart';
import 'native/local_media_bridge.dart';
import 'native/nfs_media_source.dart';
import 'native/random_access_byte_source.dart';
import 'native/smb_media_source.dart';
import 'native/smb_stream_proxy.dart';
import 'remote/remote_feed_source.dart';
import 'remote/webdav_media_source.dart';

/// Reserved proxy source ID for cached WebDAV / direct HTTP streams.
const String kHttpCacheProxySourceId = '__http_cache__';

/// Native (Android / iOS / Desktop) source registry managing [MediaSource]
/// instances and the shared singleton [SmbStreamProxy].
class MediaSourceRegistry {
  MediaSourceRegistry({
    required this.vault,
    this.feedHeadersProvider,
    this.rangeCacheBasePathResolver,
    this.isRangeCacheEnabled,
    AdaptiveStreamPolicyEngine? streamPolicyEngine,
  }) : streamPolicyEngine = streamPolicyEngine ?? AdaptiveStreamPolicyEngine() {
    _proxy = SmbStreamProxy(
      resolver: _resolveByteSource,
      useExternalUpstreamMeter: true,
    );
  }

  final CredentialVault vault;
  final Map<String, String> Function()? feedHeadersProvider;
  final Future<String?> Function(String itemId)? rangeCacheBasePathResolver;
  final bool Function()? isRangeCacheEnabled;
  final AdaptiveStreamPolicyEngine streamPolicyEngine;
  late final SmbStreamProxy _proxy;
  int _currentHttpWindowBytes = 8 * 1024 * 1024;
  int _currentSmbMaxSockets = 3;
  final Map<String, MediaSource> _instances = {};
  final Map<String, String> _smbItemIdsByKey = {};
  final Map<String, HttpRangeByteSource> _httpSourcesByItemId = {};
  final Map<String, RangeDiskCache> _diskCachesByItemId = {};
  final HttpClient _sharedRangeHttpClient = HttpClient()
    ..connectionTimeout = const Duration(seconds: 10)
    ..idleTimeout = const Duration(seconds: 15)
    ..maxConnectionsPerHost = 6
    ..autoUncompress = false;

  /// Updates the adaptive upstream window & concurrency ceilings applied to
  /// active HTTP Range and SMB streaming sockets.
  void updateStreamBudget({
    required int httpWindowBytes,
    required int smbMaxSockets,
  }) {
    _currentHttpWindowBytes = httpWindowBytes.clamp(512 * 1024, 32 * 1024 * 1024);
    _currentSmbMaxSockets = smbMaxSockets.clamp(1, 3);
  }

  /// Real-time SMB proxy transfer speed in bytes/sec.
  Stream<int> get streamSpeedBytesPerSecond => _proxy.speedBytesPerSecondStream;

  /// Verifies the local loopback HTTP proxy is still accepting connections
  /// (re-binding if iOS reclaimed the listening socket in background).
  Future<void> ensureLoopbackProxyAlive() => _proxy.ensureAlive();

  /// Forces the local loopback HTTP proxy to rebind on a fresh port.
  Future<void> restartLoopbackProxy() => _proxy.restart();

  Future<MediaSource> getOrCreate(SourceConfig config) async {
    final existing = _instances[config.id];
    if (existing != null) return existing;

    late final MediaSource created;
    switch (config.type) {
      case MediaSourceType.local:
        created = LocalFolderSource(config);
      case MediaSourceType.smb:
        final password = await vault.readSourcePassword(config.id) ?? '';
        created = SmbMediaSource(
          config: config,
          password: password,
          proxy: _proxy,
          onNetworkBytes: _proxy.recordUpstreamBytes,
          onTtfbSample: (ms) => streamPolicyEngine.recordProbeSample(ttfbMs: ms),
          onBurstTransfer: (bytes, us) => streamPolicyEngine.recordBurstTransfer(
            bytes: bytes,
            elapsedMicroseconds: us,
          ),
          maxReadSocketsProvider: () => _currentSmbMaxSockets,
        );
      case MediaSourceType.webdav:
        final password = await vault.readSourcePassword(config.id) ?? '';
        created = WebDavMediaSource(config, password: password);
      case MediaSourceType.nfs:
        created = NfsMediaSource(
          config: config,
          proxy: _proxy,
          onNetworkBytes: _proxy.recordUpstreamBytes,
        );
      case MediaSourceType.remoteFeed:
        created = RemoteFeedSource(
          config,
          defaultHeaders: feedHeadersProvider?.call() ?? const {},
        );
      case MediaSourceType.script:
        throw UnsupportedError('JS 扩展脚本功能已移除');
    }
    _instances[config.id] = created;
    return created;
  }

  Future<RangeDiskCache?> _getOrCreateDiskCache(String itemId) async {
    final resolver = rangeCacheBasePathResolver;
    if (resolver == null || !(isRangeCacheEnabled?.call() ?? true)) {
      return null;
    }
    final existing = _diskCachesByItemId[itemId];
    if (existing != null) {
      // Refresh insertion order for lightweight LRU eviction.
      _diskCachesByItemId.remove(itemId);
      _diskCachesByItemId[itemId] = existing;
      return existing;
    }
    final basePath = await resolver(itemId);
    if (basePath == null || basePath.isEmpty) return null;
    if (_diskCachesByItemId.length >= 64) {
      _diskCachesByItemId.remove(_diskCachesByItemId.keys.first);
    }
    final created = RangeDiskCache(basePath: basePath);
    _diskCachesByItemId[itemId] = created;
    return created;
  }

  Future<RandomAccessByteSource> _wrapWithRangeCache(
    String itemId,
    RandomAccessByteSource inner,
  ) async {
    final diskCache = await _getOrCreateDiskCache(itemId);
    if (diskCache == null) return inner;
    return CachingRandomAccessByteSource(
      inner: inner,
      diskCache: diskCache,
      isCacheEnabled: isRangeCacheEnabled,
    );
  }

  /// Routes a network [item] through the local loopback range-cache proxy when
  /// caching is enabled and the underlying server supports byte-range requests.
  ///
  /// Returns `null` when caching is disabled, the URL is an HLS playlist, or
  /// the remote HTTP/WebDAV server does not support HTTP `Range` (`206`).
  Future<Uri?> resolveCachedProxyUri(
    MediaItem item, {
    required Uri directUri,
    required Map<String, String> headers,
  }) async {
    if (!(isRangeCacheEnabled?.call() ?? false) ||
        rangeCacheBasePathResolver == null) {
      return null;
    }

    if (item.sourceType == MediaSourceType.smb ||
        item.sourceType == MediaSourceType.nfs) {
      final pathKey = item.isTrashed ? item.uri : item.relativePath;
      _smbItemIdsByKey['${item.sourceId}::$pathKey'] = item.id;
      return directUri;
    }

    if (!HttpRangeByteSource.isDirectHttpVideoUri(directUri)) {
      return null;
    }

    var httpSource = _httpSourcesByItemId[item.id];
    if (httpSource == null || httpSource.uri != directUri) {
      httpSource = HttpRangeByteSource(
        uri: directUri,
        headers: headers,
        httpClient: _sharedRangeHttpClient,
        windowBytesProvider: () => _currentHttpWindowBytes,
        onNetworkBytes: _proxy.recordUpstreamBytes,
        onTtfbSample: (ms) => streamPolicyEngine.recordProbeSample(ttfbMs: ms),
        onBurstTransfer: (bytes, us) => streamPolicyEngine.recordBurstTransfer(
          bytes: bytes,
          elapsedMicroseconds: us,
        ),
      );
      final probe = await httpSource.probe();
      if (!probe.supportsRange || probe.length <= 0) {
        return null;
      }
      if (_httpSourcesByItemId.length >= 64) {
        _httpSourcesByItemId.remove(_httpSourcesByItemId.keys.first);
      }
      _httpSourcesByItemId[item.id] = httpSource;
    } else if (!httpSource.supportsRange) {
      return null;
    }

    await _proxy.start();
    return _proxy.buildStreamUri(
      sourceId: kHttpCacheProxySourceId,
      relativePath: item.id,
    );
  }

  Future<RandomAccessByteSource?> _resolveByteSource(
    String sourceId,
    String relativePath,
  ) async {
    if (sourceId == kHttpCacheProxySourceId) {
      final httpSource = _httpSourcesByItemId[relativePath];
      if (httpSource == null) return null;
      return _wrapWithRangeCache(relativePath, httpSource);
    }

    final source = _instances[sourceId];
    if (source is SmbMediaSource) {
      final inner = await source.openByteSource(relativePath);
      if (inner == null) return null;
      final itemId = _smbItemIdsByKey['$sourceId::$relativePath'] ??
          '$sourceId::$relativePath';
      return _wrapWithRangeCache(itemId, inner);
    }
    if (source is NfsMediaSource) {
      final inner = await source.openByteSource(relativePath);
      if (inner == null) return null;
      final itemId = _smbItemIdsByKey['$sourceId::$relativePath'] ??
          '$sourceId::$relativePath';
      return _wrapWithRangeCache(itemId, inner);
    }
    return null;
  }

  /// Quickly probes whether a network source endpoint is reachable over TCP.
  /// Returns `null` when reachable (or not applicable to local sources), or a
  /// concise, user-friendly Chinese message when unreachable.
  Future<String?> checkSourceReachable(
    SourceConfig config, {
    Duration timeout = const Duration(seconds: 2),
  }) async {
    if (!config.type.isNetworkSource) return null;
    final endpoint = _resolveTcpEndpoint(config);
    if (endpoint == null) return null;
    try {
      final socket = await Socket.connect(
        endpoint.host,
        endpoint.port,
        timeout: timeout,
      );
      socket.destroy();
      return null;
    } on SocketException {
      return '无法连接到「${config.name}」（${endpoint.host}:${endpoint.port}），请检查网络或确认设备与服务器处于同一局域网';
    } on TimeoutException {
      return '连接「${config.name}」（${endpoint.host}:${endpoint.port}）超时，服务器可能已离线或当前网络不通';
    } catch (_) {
      return '无法连接到「${config.name}」，请检查网络设置后再试';
    }
  }

  ({String host, int port})? _resolveTcpEndpoint(SourceConfig config) {
    if (config.type == MediaSourceType.smb) {
      final host = config.host.trim();
      if (host.isEmpty) return null;
      return (host: host, port: config.port > 0 ? config.port : 445);
    }
    if (config.type == MediaSourceType.nfs) {
      final host = config.host.trim();
      if (host.isEmpty) return null;
      return (host: host, port: config.port > 0 ? config.port : 2049);
    }
    final rawRoot = config.rootPath.trim();
    if (rawRoot.startsWith('http://') || rawRoot.startsWith('https://')) {
      final uri = Uri.tryParse(rawRoot);
      if (uri == null || uri.host.isEmpty) return null;
      final defaultPort = uri.isScheme('https') ? 443 : 80;
      return (host: uri.host, port: uri.hasPort ? uri.port : defaultPort);
    }
    final host = config.host.trim();
    if (host.isEmpty) return null;
    final defaultPort = config.port == 443 ? 443 : 80;
    return (host: host, port: config.port > 0 ? config.port : defaultPort);
  }

  /// Runs a lightweight TCP latency check followed by an optional throughput
  /// sample (up to 8 MB or 3 seconds) using [sampleItem] when available.
  Future<NetworkSpeedTestResult> testSourceSpeed(
    SourceConfig config, {
    MediaItem? sampleItem,
  }) async {
    if (!config.type.isNetworkSource) {
      return const NetworkSpeedTestResult(
        latencyMs: 0,
        error: '本地目录无需网络测速',
      );
    }
    final endpoint = _resolveTcpEndpoint(config);
    if (endpoint == null) {
      return const NetworkSpeedTestResult(
        latencyMs: 0,
        error: '未配置有效的主机地址',
      );
    }

    final latencySw = Stopwatch()..start();
    try {
      final socket = await Socket.connect(
        endpoint.host,
        endpoint.port,
        timeout: const Duration(seconds: 3),
      );
      latencySw.stop();
      socket.destroy();
    } on SocketException {
      return NetworkSpeedTestResult(
        latencyMs: 0,
        error: '无法连接到 ${endpoint.host}:${endpoint.port}，请检查网络或防火墙设置',
      );
    } on TimeoutException {
      return NetworkSpeedTestResult(
        latencyMs: 0,
        error: '连接 ${endpoint.host}:${endpoint.port} 超时，服务器可能离线',
      );
    } catch (e) {
      return NetworkSpeedTestResult(
        latencyMs: 0,
        error: formatSmbErrorMessage(e),
      );
    }

    final latencyMs = latencySw.elapsedMilliseconds;
    if (sampleItem == null) {
      return NetworkSpeedTestResult(latencyMs: latencyMs);
    }

    const maxSampleBytes = 12 * 1024 * 1024;
    const maxSampleDuration = Duration(seconds: 3);
    final dlSw = Stopwatch();
    var sampledBytes = 0;

    try {
      if (config.type == MediaSourceType.smb ||
          config.type == MediaSourceType.nfs) {
        final source = await getOrCreate(config);
        final byteSource = switch (source) {
          SmbMediaSource s =>
            await s.openByteSource(sampleItem.relativePath, useCache: false),
          NfsMediaSource n => await n.openByteSource(sampleItem.relativePath),
          _ => null,
        };
        if (byteSource != null) {
          final len = await byteSource.getLength();
          final targetEnd = len < maxSampleBytes ? len : maxSampleBytes;
          if (targetEnd > 0) {
            await for (final chunk in byteSource.openRange(0, targetEnd)) {
              if (!dlSw.isRunning) dlSw.start();
              sampledBytes += chunk.length;
              if (sampledBytes >= maxSampleBytes ||
                  dlSw.elapsed >= maxSampleDuration) {
                break;
              }
            }
          }
        }
      } else {
        final uri = Uri.tryParse(sampleItem.uri);
        if (uri != null && (uri.isScheme('http') || uri.isScheme('https'))) {
          final client = HttpClient()
            ..connectionTimeout = const Duration(seconds: 3);
          try {
            final req = await client.getUrl(uri);
            sampleItem.httpHeaders.forEach(req.headers.set);
            req.headers.set(
              HttpHeaders.rangeHeader,
              'bytes=0-${maxSampleBytes - 1}',
            );
            final resp = await req.close().timeout(const Duration(seconds: 4));
            await for (final chunk in resp) {
              if (!dlSw.isRunning) dlSw.start();
              sampledBytes += chunk.length;
              if (sampledBytes >= maxSampleBytes ||
                  dlSw.elapsed >= maxSampleDuration) {
                break;
              }
            }
          } finally {
            client.close(force: true);
          }
        }
      }
    } catch (e, st) {
      debugPrint('[SpeedTest] $config error: $e\n$st');
      if (sampledBytes == 0) {
        return NetworkSpeedTestResult(
          latencyMs: latencyMs,
          error: config.type == MediaSourceType.smb
              ? formatSmbErrorMessage(e)
              : '吞吐测速失败：$e',
        );
      }
    }
    dlSw.stop();
    final elapsedMs = dlSw.elapsedMilliseconds;
    final elapsedUs = dlSw.elapsedMicroseconds;
    final throughputMBps = (sampledBytes > 0 && elapsedUs > 0)
        ? (sampledBytes / (1024 * 1024)) / (elapsedUs / 1000000.0)
        : null;
    if (latencyMs > 0) {
      streamPolicyEngine.recordProbeSample(ttfbMs: latencyMs);
    }
    if (sampledBytes > 0 && elapsedUs > 0) {
      streamPolicyEngine.recordBurstTransfer(
        bytes: sampledBytes,
        elapsedMicroseconds: elapsedUs,
      );
    }
    return NetworkSpeedTestResult(
      latencyMs: latencyMs,
      throughputMBps: throughputMBps,
      sampledBytes: sampledBytes,
      elapsedMs: elapsedMs,
    );
  }

  /// Tests SMB connectivity and share accessibility; returns `null` on success
  /// or a concise error description on failure.
  Future<String?> testSmbConnection(
    SourceConfig config,
    String password,
  ) async {
    final temp = SmbMediaSource(
      config: config,
      password: password,
      proxy: _proxy,
    );
    try {
      await temp.testConnection().timeout(const Duration(seconds: 8));
      return null;
    } catch (e) {
      return extractSmbErrorMessage(e);
    } finally {
      await temp.dispose();
    }
  }

  /// Enumerates visible SMB share names exposed by the host.
  Future<List<String>> listSmbShares(
    SourceConfig config,
    String password,
  ) async {
    final temp = SmbMediaSource(
      config: config,
      password: password,
      proxy: _proxy,
    );
    try {
      return await temp.listShares().timeout(const Duration(seconds: 10));
    } catch (e) {
      throw SmbReadableException(extractSmbErrorMessage(e), original: e);
    } finally {
      await temp.dispose();
    }
  }

  /// Tests NFSv3 connectivity and export mount accessibility; returns `null`
  /// on success or a concise error description on failure.
  Future<String?> testNfsConnection(SourceConfig config) async {
    final temp = NfsMediaSource(config: config, proxy: _proxy);
    try {
      await temp.testConnection().timeout(const Duration(seconds: 10));
      return null;
    } catch (e) {
      return formatNfsErrorMessage(e);
    } finally {
      await temp.dispose();
    }
  }

  /// Enumerates visible NFS export paths exposed by the server via `MOUNT3 EXPORT`.
  Future<List<String>> listNfsExports(SourceConfig config) async {
    final temp = NfsMediaSource(config: config, proxy: _proxy);
    try {
      return await temp.listExports().timeout(const Duration(seconds: 10));
    } finally {
      await temp.dispose();
    }
  }

  /// Tests WebDAV connectivity and credentials via `PROPFIND Depth: 0`.
  Future<String?> testWebDavConnection(
    SourceConfig config,
    String password,
  ) async {
    final temp = WebDavMediaSource(config, password: password);
    try {
      await temp.testConnection().timeout(const Duration(seconds: 10));
      return null;
    } catch (e) {
      return formatWebDavErrorMessage(e);
    } finally {
      await temp.dispose();
    }
  }

  /// Opens a sequential byte stream for [item] if it belongs to an SMB or NFS
  /// source, enabling background disk caching without exposing `dart:io` to UI.
  Future<Stream<List<int>>?> openDownloadStream(
    SourceConfig config,
    MediaItem item,
  ) async {
    if (config.type != MediaSourceType.smb &&
        config.type != MediaSourceType.nfs) {
      return null;
    }
    final source = await getOrCreate(config);
    final byteSource = switch (source) {
      SmbMediaSource s => await s.openByteSource(item.relativePath),
      NfsMediaSource n => await n.openByteSource(item.relativePath),
      _ => null,
    };
    if (byteSource == null) return null;
    final length = await byteSource.getLength();
    if (length <= 0) return null;
    return byteSource.openRange(0, length);
  }

  /// Pre-resolves metadata, 302 redirects, or SMB file handles for an upcoming
  /// network item without pulling video payload bytes.
  Future<void> warmUpLookahead(MediaItem item, SourceConfig config) async {
    if (!item.sourceType.isNetworkSource) return;
    try {
      final source = await getOrCreate(config);
      if (source is SmbMediaSource) {
        final relOrUri = item.isTrashed ? item.uri : item.relativePath;
        await source.warmUpFileMetadata(relOrUri);
        return;
      }
      final resolved = await source.resolvePlayableStream(item);
      await resolveCachedProxyUri(
        item,
        directUri: resolved.uri,
        headers: resolved.headers,
      );
    } catch (_) {}
  }

  Future<void> remove(String sourceId) async {
    final instance = _instances.remove(sourceId);
    await instance?.dispose();
  }

  Future<void> dispose() async {
    for (final instance in _instances.values) {
      await instance.dispose();
    }
    _instances.clear();
    _sharedRangeHttpClient.close(force: true);
    await _proxy.stop();
  }
}

/// Resolves a standalone local URI (including iOS `phasset://` identifiers) into
/// a playable `Uri` without leaking `dart:io` into UI layers.
Future<Uri> resolveStandaloneLocalUri(String rawUri) async {
  if (rawUri.startsWith('phasset://')) {
    final resolved = await LocalMediaBridge.resolvePhotoAssetPath(rawUri);
    if (resolved != null && resolved.isNotEmpty) {
      return Uri.file(resolved);
    }
  }
  return Uri.tryParse(rawUri) ?? Uri.file(rawUri);
}
