import '../models/media_item.dart';
import '../models/source_config.dart';
import '../privacy/credential_vault.dart';
import 'media_source.dart';
import 'remote/remote_feed_source.dart';
import 'script/script_sandbox.dart';
import 'web/mock_web_source.dart';

/// Web preview source registry returning [MockWebSource] without importing `dart:io`.
class MediaSourceRegistry {
  MediaSourceRegistry({
    required CredentialVault vault,
    this.scriptPolicyProvider,
    this.feedHeadersProvider,
  });

  final ScriptSandboxPolicy Function()? scriptPolicyProvider;
  final Map<String, String> Function()? feedHeadersProvider;
  final Map<String, MediaSource> _instances = {};

  /// Web preview does not use the SMB stream proxy.
  Stream<int> get streamSpeedBytesPerSecond => const Stream<int>.empty();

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

  Future<String?> testSmbConnection(
    SourceConfig config,
    String password,
  ) async =>
      'Web 预览不支持 SMB 直连测试';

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
