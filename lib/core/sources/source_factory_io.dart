import '../models/media_item.dart';
import '../models/source_config.dart';
import '../privacy/credential_vault.dart';
import 'media_source.dart';
import 'native/local_folder_source.dart';
import 'native/random_access_byte_source.dart';
import 'native/smb_media_source.dart';
import 'native/smb_stream_proxy.dart';
import 'remote/remote_feed_source.dart';
import 'remote/webdav_media_source.dart';
import 'script/script_media_source.dart';
import 'script/script_sandbox.dart';

/// Native (Android / iOS / Desktop) source registry managing [MediaSource]
/// instances and the shared singleton [SmbStreamProxy].
class MediaSourceRegistry {
  MediaSourceRegistry({
    required this.vault,
    this.scriptPolicyProvider,
    this.feedHeadersProvider,
  }) {
    _proxy = SmbStreamProxy(resolver: _resolveSmbByteSource);
  }

  final CredentialVault vault;
  final ScriptSandboxPolicy Function()? scriptPolicyProvider;
  final Map<String, String> Function()? feedHeadersProvider;
  late final SmbStreamProxy _proxy;
  final Map<String, MediaSource> _instances = {};

  /// Real-time SMB proxy transfer speed in bytes/sec.
  Stream<int> get streamSpeedBytesPerSecond => _proxy.speedBytesPerSecondStream;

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
        );
      case MediaSourceType.webdav:
        final password = await vault.readSourcePassword(config.id) ?? '';
        created = WebDavMediaSource(config, password: password);
      case MediaSourceType.remoteFeed:
        created = RemoteFeedSource(
          config,
          defaultHeaders: feedHeadersProvider?.call() ?? const {},
        );
      case MediaSourceType.script:
        created = ScriptMediaSource(
          config,
          policy: scriptPolicyProvider?.call() ?? const ScriptSandboxPolicy(),
        );
    }
    _instances[config.id] = created;
    return created;
  }

  Future<RandomAccessByteSource?> _resolveSmbByteSource(
    String sourceId,
    String relativePath,
  ) async {
    final source = _instances[sourceId];
    if (source is SmbMediaSource) {
      return source.openByteSource(relativePath);
    }
    return null;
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
      return '$e';
    } finally {
      await temp.dispose();
    }
  }

  /// Opens a sequential byte stream for [item] if it belongs to an SMB source,
  /// enabling background disk caching without exposing `dart:io` to UI layers.
  Future<Stream<List<int>>?> openDownloadStream(
    SourceConfig config,
    MediaItem item,
  ) async {
    if (config.type != MediaSourceType.smb) return null;
    final source = await getOrCreate(config);
    if (source is! SmbMediaSource) return null;
    final byteSource = await source.openByteSource(item.relativePath);
    if (byteSource == null) return null;
    final length = await byteSource.getLength();
    if (length <= 0) return null;
    return byteSource.openRange(0, length);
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
    await _proxy.stop();
  }
}
