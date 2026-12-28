import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

import '../l10n/app_localizations.dart';
import '../models/media_item.dart';
import '../models/source_config.dart';

/// Common supported video extensions across local and NAS shares.
const Set<String> kSupportedVideoExtensions = {
  '.mp4',
  '.mkv',
  '.avi',
  '.mov',
  '.webm',
  '.flv',
  '.mpg',
  '.mpeg',
  '.m4v',
  '.ts',
};

/// Folder name used inside a source root for safe reversible deletion.
const String kSwipeTrashFolderName = '.swipe_trash';

/// Reserved source ID & root marker for default device-wide local media scan.
const String kDefaultDeviceMediaSourceId = 'local_device_media_default';
const String kDefaultDeviceMediaRoot = 'mediastore://all';

/// Result returned when running a quick latency + throughput speed test
/// against a network [SourceConfig] (SMB / WebDAV / Remote Feed).
class NetworkSpeedTestResult {
  const NetworkSpeedTestResult({
    required this.latencyMs,
    this.throughputMBps,
    this.sampledBytes = 0,
    this.elapsedMs = 0,
    this.error,
  });

  final int latencyMs;
  final double? throughputMBps;
  final int sampledBytes;
  final int elapsedMs;
  final String? error;

  bool get ok => error == null;

  String get qualityLabel {
    final speed = throughputMBps;
    if (speed == null || speed <= 0) return '仅完成延迟测试';
    if (speed >= 20) return '极速（畅播 4K 原盘）';
    if (speed >= 8) return '流畅（轻松 1080p / 4K）';
    if (speed >= 2) return '良好（流畅 1080p）';
    return '偏慢（高码率可能卡顿）';
  }

  String localizedQualityLabel(AppLocalizations l10n) {
    final speed = throughputMBps;
    if (speed == null || speed <= 0) return l10n.s.speedQualityLatencyOnly;
    if (speed >= 20) return l10n.s.speedQualityUltra;
    if (speed >= 8) return l10n.s.speedQualitySmooth;
    if (speed >= 2) return l10n.s.speedQualityGood;
    return l10n.s.speedQualitySlow;
  }
}

/// Maps raw SMB / WebDAV / NFS / network exceptions into a localized,
/// user-friendly message according to [l10n].
String localizeNetworkSourceError(Object error, AppLocalizations l10n) {
  final raw = error.toString();
  final lower = raw.toLowerCase();
  if (lower.contains('timeout') || lower.contains('timed out')) {
    return l10n.s.errSourceTimeout;
  }
  if (lower.contains('401') ||
      lower.contains('403') ||
      lower.contains('logon_failure') ||
      lower.contains('auth')) {
    if (lower.contains('webdav') || lower.contains('propfind')) {
      return l10n.s.errWebdavAuthFailed;
    }
    return l10n.s.errSmbAuthFailed;
  }
  if (lower.contains('404') || lower.contains('not found')) {
    if (lower.contains('webdav') || lower.contains('propfind')) {
      return l10n.s.errWebdavNotFound;
    }
    if (lower.contains('smb') || lower.contains('share')) {
      return l10n.s.errSmbShareNotFound;
    }
  }
  if (lower.contains('mount') && lower.contains('nfs')) {
    return l10n.s.errNfsMountFailed;
  }
  if (lower.contains('nfs')) {
    return l10n.s.errNfsConnectFailed(raw);
  }
  if (lower.contains('webdav')) {
    return l10n.s.errWebdavConnectFailed(raw);
  }
  if (lower.contains('smb')) {
    return l10n.s.errSmbConnectFailed(raw);
  }
  return l10n.s.errGenericFailed(raw);
}

/// Common NAS / OS system folders that contain recycle bins, thumbnail indices,
/// or metadata caches (often hundreds of thousands of tiny files) and should be
/// skipped during recursive media scans.
const Set<String> kIgnoredNasSystemFolders = {
  '#recycle',
  '#snapshot',
  '@eadir',
  '@recycle',
  '@tmp',
  '@snapshot',
  r'$recycle.bin',
  'system volume information',
  'lost+found',
  '__macosx',
  '.trash',
  '.trashes',
  '.spotlight-v100',
  '.fseventsd',
};

/// Returns `true` when [folderName] is a well-known NAS / OS system directory
/// that should be skipped during recursive scans.
bool isIgnoredNasSystemFolderName(String folderName) {
  final lower = folderName.trim().toLowerCase();
  if (lower.isEmpty) return true;
  if (lower.startsWith('.trash')) return true;
  return kIgnoredNasSystemFolders.contains(lower);
}

/// Real-time progress snapshot emitted by [ProgressiveScanMediaSource]
/// implementations (such as SMB and WebDAV).
class NetworkScanProgress {
  const NetworkScanProgress({
    required this.protocolLabel,
    required this.scannedDirs,
    required this.discoveredVideos,
    required this.skippedDirs,
    required this.concurrency,
    required this.currentDir,
    this.reachedLimit = false,
  });

  final String protocolLabel;
  final int scannedDirs;
  final int discoveredVideos;
  final int skippedDirs;
  final int concurrency;
  final String currentDir;
  final bool reachedLimit;
}

/// Optional capability interface for [MediaSource] backends that support
/// incremental, cancellable directory scanning with batch persistence.
abstract interface class ProgressiveScanMediaSource {
  /// Non-fatal subdirectory errors recorded during the most recent scan.
  List<String> get lastScanErrors;

  /// Normalized relative directory prefixes (no leading/trailing `/`) that
  /// failed during the most recent scan and must be excluded from stale-record
  /// pruning. An empty string means an unknown/root subtree failed.
  Set<String> get lastSkippedDirPrefixes;

  /// Whether the most recent scan stopped early because of safety caps.
  bool get lastScanReachedLimit;

  /// Scans media incrementally, reporting progress via [onProgress] and
  /// flushing batches of discovered items via [onBatch].
  Future<List<MediaItem>> scanMediaWithProgress({
    bool Function()? isCancelled,
    void Function(NetworkScanProgress progress)? onProgress,
    Future<void> Function(List<MediaItem> batch)? onBatch,
    int maxDepth = 16,
    int maxItems = 50000,
    int batchSize = 60,
    List<String>? previewFolderNames,
  });
}

/// Optional capability interface for remote [MediaSource] backends that can
/// download pre-generated sidecar thumbnail images directly.
abstract interface class SidecarThumbnailReadable {
  Future<Uint8List?> readSidecarThumbnailBytes(
    String remoteRef, {
    int maxBytes = 10 * 1024 * 1024,
  });
}

/// Strategy when uploading a file whose target name already exists on the NAS.
enum UploadConflictPolicy {
  /// Automatically appends ` (1)`, ` (2)`, ... to avoid overwriting.
  autoRename,

  /// Skips uploading when a file with the same name already exists.
  skip,

  /// Replaces the existing remote file atomically after upload completes.
  overwrite,
}

/// Thrown when an in-flight upload is cancelled by the user.
class UploadCancelledException implements Exception {
  const UploadCancelledException();

  @override
  String toString() => 'UploadCancelledException';
}

/// Result metadata returned by [UploadableMediaSource.uploadFile].
class RemoteUploadResult {
  const RemoteUploadResult({
    required this.relativePath,
    required this.uri,
    required this.finalFileName,
    required this.sizeBytes,
    this.wasSkipped = false,
    this.uploadedAt,
  });

  /// Normalized relative path inside the target [MediaSource] (using `/`).
  final String relativePath;

  /// Playable/canonical remote URI for constructing a [MediaItem].
  final String uri;

  /// Final file name on the NAS (may differ from original under `autoRename`).
  final String finalFileName;

  /// File size in bytes.
  final int sizeBytes;

  /// `true` when [UploadConflictPolicy.skip] skipped uploading an existing file.
  final bool wasSkipped;

  /// Server/completion timestamp.
  final DateTime? uploadedAt;
}

/// Optional capability interface for NAS [MediaSource] backends (SMB, WebDAV,
/// NFSv3) that support browsing/creating folders and uploading local files.
abstract interface class UploadableMediaSource {
  /// Lists direct child directory names under [relativeDir] (`''` for root).
  /// Implementations should filter out NAS system folders and hidden temp files.
  Future<List<String>> listSubdirectories(String relativeDir);

  /// Idempotently creates [relativeDir] (and any missing parent directories).
  Future<void> ensureDirectory(String relativeDir);

  /// Checks whether a remote file already exists at [relativePath].
  Future<bool> remoteFileExists(String relativePath);

  /// Streams [localFilePath] to [targetRelativeDir]/[fileName] on the NAS.
  Future<RemoteUploadResult> uploadFile({
    required String localFilePath,
    required String targetRelativeDir,
    required String fileName,
    UploadConflictPolicy conflictPolicy = UploadConflictPolicy.autoRename,
    void Function(int sentBytes, int totalBytes)? onProgress,
    bool Function()? isCancelled,
  });
}

/// Result metadata returned by [MovableMediaSource.moveItemToDirectory].
class RemoteMoveResult {
  const RemoteMoveResult({
    required this.relativePath,
    required this.uri,
    required this.finalFileName,
    this.wasSkipped = false,
  });

  /// Normalized relative path inside the target [MediaSource] (using `/`).
  final String relativePath;

  /// Canonical URI for the moved file.
  final String uri;

  /// Final file name (may differ from original under `autoRename`).
  final String finalFileName;

  /// `true` when already in the target folder or skipped by conflict policy.
  final bool wasSkipped;
}

/// Optional capability interface for [MediaSource] backends (SMB, WebDAV,
/// NFSv3, local folders) that support moving items into another directory
/// within the same source.
abstract interface class MovableMediaSource {
  /// Moves [item] into [targetRelativeDir] within this source.
  Future<RemoteMoveResult> moveItemToDirectory({
    required MediaItem item,
    required String targetRelativeDir,
    UploadConflictPolicy conflictPolicy = UploadConflictPolicy.autoRename,
  });
}

/// Normalizes a relative NAS directory path (no leading/trailing `/`, `/` sep).
String normalizeRemoteRelativeDir(String raw) {
  return raw
      .replaceAll('\\', '/')
      .split('/')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty && s != '.' && s != '..')
      .join('/');
}

/// Resolves a unique file name inside [relativeDir] using `name (1).ext`
/// numbering when [exists] reports a collision.
Future<String> resolveUniqueRemoteFileName({
  required String relativeDir,
  required String fileName,
  required Future<bool> Function(String candidateRelativePath) exists,
  int maxAttempts = 200,
}) async {
  final dir = normalizeRemoteRelativeDir(relativeDir);
  String joinRel(String name) => dir.isEmpty ? name : '$dir/$name';
  if (!await exists(joinRel(fileName))) return fileName;

  final dotIdx = fileName.lastIndexOf('.');
  final hasExt = dotIdx > 0 && dotIdx < fileName.length - 1;
  final stem = hasExt ? fileName.substring(0, dotIdx) : fileName;
  final ext = hasExt ? fileName.substring(dotIdx) : '';

  for (var i = 1; i <= maxAttempts; i++) {
    final candidate = '$stem ($i)$ext';
    if (!await exists(joinRel(candidate))) return candidate;
  }
  final stamp = DateTime.now().millisecondsSinceEpoch;
  return '${stem}_$stamp$ext';
}

/// Deterministic SHA-256 media ID derived from [sourceId] and [relativePath].
String computeMediaId(String sourceId, String relativePath) {
  final normalized = relativePath.replaceAll('\\', '/');
  return sha256.convert(utf8.encode('$sourceId::$normalized')).toString();
}

/// Translates common raw SMB / `smb_connect` error messages into actionable
/// Chinese diagnostics without hiding the underlying message when unknown.
String formatSmbErrorMessage(Object error) {
  final raw = error.toString().trim();
  final lower = raw.toLowerCase();
  if (lower.contains('network name is no longer available') ||
      lower.contains('0xc00000c9')) {
    return '共享会话已断开或共享名不可用。请点「浏览」确认一级共享名（勿含 /），并确保设备与 NAS 在同一局域网。';
  }
  if (lower.contains('network name cannot be found') ||
      lower.contains('0xc00000cc') ||
      lower.contains('bad_network_name')) {
    return '找不到指定的共享名。请点「浏览」选择准确的共享文件夹名称（勿把子目录填进共享名）。';
  }
  if (lower.contains('smbauthexception') ||
      lower.contains('logon failure') ||
      lower.contains('0xc000006d') ||
      lower.contains('access is denied') ||
      lower.contains('0xc0000022') ||
      lower.contains('network access is denied') ||
      lower.contains('bad password') ||
      lower.contains('account')) {
    return '账号或密码校验失败；匿名访问请留空用户名和密码，若连接使用手机号/微软账号登录的 Windows 电脑，请改用本地账户名。';
  }
  if (lower.contains('not compatible') ||
      lower.contains('invalid dialect') ||
      lower.contains('dialect') ||
      lower.contains('encrypt') ||
      lower.contains('0xc00000bb') ||
      lower.contains('does not support smb2')) {
    return 'SMB 协议或加密方式不兼容：若 NAS 开启了「强制 SMB 加密」或仅允许 SMB1，请在 NAS 设置中关闭强制加密并开启 SMB2/SMB3 自动协商。';
  }
  if (lower.contains('connection refused') ||
      lower.contains('socketexception') ||
      lower.contains('timed out') ||
      lower.contains("can't connect to")) {
    return '无法连接到服务器 SMB 端口（默认 445）。请检查 IP 地址、端口号、NAS SMB 开关及防火墙设置。';
  }
  return raw;
}

/// Translates common NFSv3 / ONC-RPC / MOUNT errors into clear, actionable
/// Chinese diagnostics.
String formatNfsErrorMessage(Object error) {
  final raw = error.toString().trim();
  final lower = raw.toLowerCase();
  if (lower.contains('nfs3err_rofs') || lower.contains('read-only file system')) {
    return '当前 NFS 导出为只读模式（ro），无法移入回收站或删除文件。请在 NAS 的 NFS 规则中将权限改为读写（rw）。';
  }
  if (lower.contains('nfs3err_acces') ||
      lower.contains('nfs3err_perm') ||
      lower.contains('permission denied') ||
      lower.contains('mount_err_acces')) {
    return 'NFS 权限不足或服务器拒绝访问。请确认：1) 导出规则已允许「非特权端口」(insecure)；2) 读写操作需开启 rw 并检查 UID/GID 权限。';
  }
  if (lower.contains('nfs3err_noent') ||
      lower.contains('mount_err_noent') ||
      lower.contains('no such file')) {
    return '找不到指定的 NFS 导出路径或目录。请点「浏览」选择 NAS 实际导出的路径。';
  }
  if (lower.contains('nfs3err_exist')) {
    return '目标文件或回收站目录已存在，请重试。';
  }
  if (lower.contains('nfs3err_notempty')) {
    return '目标目录非空，无法删除。';
  }
  if (lower.contains('prog_unavail') ||
      lower.contains('prog_mismatch') ||
      lower.contains('rpc')) {
    return 'NFS 服务未响应兼容的 NFSv3/MOUNT 协议。请确认 NAS 已开启 NFSv3（端口 111 / 2049）。';
  }
  if (lower.contains('connection refused') ||
      lower.contains('socketexception') ||
      lower.contains('timed out')) {
    return '无法连接到 NFS 服务器（默认端口 111 / 2049）。请检查 IP 地址、端口号、NAS NFS 开关及防火墙设置。';
  }
  return raw;
}

/// Translates common WebDAV / OpenList / AList / CloudDrive2 HTTP errors into
/// clear, actionable Chinese diagnostics.
String formatWebDavErrorMessage(Object error) {
  final raw = error.toString().trim();
  final lower = raw.toLowerCase();
  if (lower.contains('401') || lower.contains('unauthorized')) {
    return 'WebDAV 账号或密码校验失败（HTTP 401）。请核对 OpenList / CloudDrive2 的 WebDAV 用户名与密码。';
  }
  if (lower.contains('403') || lower.contains('forbidden')) {
    return '访问被拒绝（HTTP 403）。请检查 WebDAV 权限或网盘直链/UA 限制。';
  }
  if (lower.contains('404') || lower.contains('not found')) {
    return '找不到指定的 WebDAV 路径（HTTP 404）。请确认地址末尾包含正确的 /dav 路径。';
  }
  if (lower.contains('429') || lower.contains('too many requests')) {
    return '网盘请求过于频繁触发限流（HTTP 429），请稍后再试。';
  }
  if (lower.contains('connection refused') ||
      lower.contains('socketexception') ||
      lower.contains('timed out') ||
      lower.contains('failed host lookup')) {
    return '无法连接到 WebDAV 服务器。请检查 IP 地址、端口（如 5244 / 19798）及局域网连接。';
  }
  return raw;
}

/// Thrown when a trash / restore request was declined (e.g. the user dismissed
/// the Android system confirmation dialog), so callers can show feedback
/// instead of failing silently.
class MediaTrashCancelledException implements Exception {
  const MediaTrashCancelledException();

  @override
  String toString() => 'MediaTrashCancelledException';
}

/// Abstraction over any media backend (local directory, SMB share, WebDAV).
///
/// Implementations keep platform-specific file access and LAN proxy streaming
/// behind this contract so UI and playback layers remain cross-platform.
abstract interface class MediaSource {
  /// Configuration metadata for this source.
  SourceConfig get config;

  /// Unique identifier for this configured source.
  String get id => config.id;

  /// Human-readable label shown in the library UI.
  String get displayName => config.name;

  /// Backend type of this source.
  MediaSourceType get type => config.type;

  /// Whether this source is read-only (remote feeds / extension scripts).
  bool get isReadOnly => config.type.isReadOnly;

  /// Whether this source supports incremental pagination via [fetchPage].
  bool get supportsPagination => false;

  /// Scans the configured directory or share and returns discovered media items.
  Future<List<MediaItem>> scanMedia();

  /// Fetches a single page of media items (defaults to [scanMedia] on page 1).
  Future<List<MediaItem>> fetchPage({int page = 1, String? query}) async =>
      page == 1 ? scanMedia() : const [];

  /// Resolves a playable URI (local file URI or `127.0.0.1` HTTP Range proxy URL).
  Future<Uri> resolvePlayableUri(MediaItem item);

  /// Resolves both playable URI and optional HTTP headers for remote streams.
  Future<({Uri uri, Map<String, String> headers})> resolvePlayableStream(
    MediaItem item,
  ) async {
    final uri = await resolvePlayableUri(item);
    return (uri: uri, headers: item.httpHeaders);
  }

  /// Safely moves [item] into `<root>/.swipe_trash/` and returns the new URI.
  Future<String> moveToTrash(MediaItem item);

  /// Restores a trashed [item] from `<root>/.swipe_trash/` back to its original path.
  Future<String> restoreFromTrash(MediaItem item);

  /// Permanently deletes all files inside `<root>/.swipe_trash/` and returns count removed.
  Future<int> emptyTrash();

  /// Permanently deletes [item] from underlying storage.
  Future<bool> deletePermanently(MediaItem item);

  /// Moves many [items] into the trash with as few user prompts as possible.
  ///
  /// Returns the new URIs keyed by item id for items that were trashed. Throws
  /// [MediaTrashCancelledException] if the user declined a system prompt.
  Future<Map<String, String>> moveManyToTrash(List<MediaItem> items);

  /// Restores many trashed [items]; mirrors [moveManyToTrash] semantics.
  Future<Map<String, String>> restoreManyFromTrash(List<MediaItem> items);

  /// Permanently deletes many [items] in one go; returns the ids removed.
  Future<Set<String>> deleteManyPermanently(List<MediaItem> items);

  /// Releases any open sockets or handles held by this source.
  Future<void> dispose();
}

/// Default per-item loops for the batch trash API. Mix into sources that have
/// no cheaper bulk path (SMB, WebDAV, web mock); a source with a real bulk
/// primitive (e.g. Android's system recycle bin) overrides these instead.
mixin SequentialBatchTrash {
  SourceConfig get config;
  Future<List<MediaItem>> scanMedia();
  Future<Uri> resolvePlayableUri(MediaItem item);
  Future<String> moveToTrash(MediaItem item);
  Future<String> restoreFromTrash(MediaItem item);
  Future<bool> deletePermanently(MediaItem item);

  bool get isReadOnly => config.type.isReadOnly;

  bool get supportsPagination => false;

  Future<List<MediaItem>> fetchPage({int page = 1, String? query}) async =>
      page == 1 ? scanMedia() : const [];

  Future<({Uri uri, Map<String, String> headers})> resolvePlayableStream(
    MediaItem item,
  ) async {
    final uri = await resolvePlayableUri(item);
    return (uri: uri, headers: item.httpHeaders);
  }

  Future<Map<String, String>> moveManyToTrash(List<MediaItem> items) async {
    final moved = <String, String>{};
    for (final item in items) {
      moved[item.id] = await moveToTrash(item);
    }
    return moved;
  }

  Future<Map<String, String>> restoreManyFromTrash(
    List<MediaItem> items,
  ) async {
    final restored = <String, String>{};
    for (final item in items) {
      restored[item.id] = await restoreFromTrash(item);
    }
    return restored;
  }

  Future<Set<String>> deleteManyPermanently(List<MediaItem> items) async {
    final removed = <String>{};
    for (final item in items) {
      if (await deletePermanently(item)) removed.add(item.id);
    }
    return removed;
  }
}
