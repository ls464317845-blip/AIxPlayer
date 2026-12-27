import '../models/media_item.dart';
import '../models/source_config.dart';
import '../player/adaptive_stream_policy.dart';
import '../privacy/credential_vault.dart';
import 'media_source.dart';
import 'remote/remote_feed_source.dart';
import 'web/mock_web_source.dart';

/// Web preview source registry returning [MockWebSource] without importing `dart:io`.
class MediaSourceRegistry {
  MediaSourceRegistry({
    required CredentialVault vault,
    this.feedHeadersProvider,
    this.rangeCacheBasePathResolver,
    this.isRangeCacheEnabled,
    AdaptiveStreamPolicyEngine? streamPolicyEngine,
  }) : streamPolicyEngine = streamPolicyEngine ?? AdaptiveStreamPolicyEngine();

  final Map<String, String> Function()? feedHeadersProvider;
  final Future<String?> Function(String itemId)? rangeCacheBasePathResolver;
  final bool Function()? isRangeCacheEnabled;
  final AdaptiveStreamPolicyEngine streamPolicyEngine;
  final Map<String, MediaSource> _instances = {};

  void updateStreamBudget({
    required int httpWindowBytes,
    required int smbMaxSockets,
  }) {}

  Future<void> warmUpLookahead(MediaItem item, SourceConfig config) async {}

  /// Web preview does not use the SMB stream proxy.
  Stream<int> get streamSpeedBytesPerSecond => const Stream<int>.empty();

  Future<void> ensureLoopbackProxyAlive() async {}

  Future<void> restartLoopbackProxy() async {}

  Future<MediaSource> getOrCreate(SourceConfig config) async {
    return _instances.putIfAbsent(config.id, () {
      if (config.type == MediaSourceType.remoteFeed) {
        return RemoteFeedSource(
          config,
          defaultHeaders: feedHeadersProvider?.call() ?? const {},
        );
      }
      return MockWebSource(config);
    });
  }

  Future<Uri?> resolveCachedProxyUri(
    MediaItem item, {
    required Uri directUri,
    required Map<String, String> headers,
  }) async =>
      null;

  Future<String?> checkSourceReachable(
    SourceConfig config, {
    Duration timeout = const Duration(seconds: 2),
  }) async =>
      null;

  Future<NetworkSpeedTestResult> testSourceSpeed(
    SourceConfig config, {
    MediaItem? sampleItem,
  }) async =>
      const NetworkSpeedTestResult(
        latencyMs: 0,
        error: 'Web 预览不支持网络测速',
      );

  Future<String?> testSmbConnection(
    SourceConfig config,
    String password,
  ) async =>
      'Web 预览不支持 SMB 直连测试';

  Future<List<String>> listSmbShares(
    SourceConfig config,
    String password,
  ) async =>
      throw UnsupportedError('Web 预览不支持 SMB 共享列表浏览');

  Future<String?> testNfsConnection(SourceConfig config) async =>
      'Web 预览不支持 NFS 直连测试';

  Future<List<String>> listNfsExports(SourceConfig config) async =>
      throw UnsupportedError('Web 预览不支持 NFS 导出列表浏览');

  Future<String?> testWebDavConnection(
    SourceConfig config,
    String password,
  ) async =>
      'Web 预览不支持 WebDAV 直连测试';

  Future<Stream<List<int>>?> openDownloadStream(
    SourceConfig config,
    MediaItem item,
  ) async =>
      null;

  Future<void> remove(String sourceId) async {
    final instance = _instances.remove(sourceId);
    await instance?.dispose();
  }

  Future<void> dispose() async {
    for (final instance in _instances.values) {
      await instance.dispose();
    }
    _instances.clear();
  }
}

/// Web preview fallback for resolving standalone local URIs.
Future<Uri> resolveStandaloneLocalUri(String rawUri) async {
  return Uri.tryParse(rawUri) ?? Uri.file(rawUri);
}
