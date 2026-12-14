import 'dart:convert';

import 'package:crypto/crypto.dart';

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

/// Deterministic SHA-256 media ID derived from [sourceId] and [relativePath].
String computeMediaId(String sourceId, String relativePath) {
  final normalized = relativePath.replaceAll('\\', '/');
  return sha256.convert(utf8.encode('$sourceId::$normalized')).toString();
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
