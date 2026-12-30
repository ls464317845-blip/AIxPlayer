import '../models/media_item.dart';
import '../sources/media_source.dart';

/// Metadata for a video stored inside the isolated private vault.
class PrivateVaultItem {
  const PrivateVaultItem({
    required this.id,
    required this.title,
    required this.fileName,
    required this.vaultPath,
    required this.sizeBytes,
    this.durationMs = 0,
    required this.importedAt,
  });

  final String id;
  final String title;
  final String fileName;
  final String vaultPath;
  final int sizeBytes;
  final int durationMs;
  final DateTime importedAt;

  MediaItem toMediaItem() => MediaItem(
        id: computeMediaId('private_vault', id),
        sourceId: 'private_vault',
        sourceType: MediaSourceType.local,
        relativePath: fileName,
        title: title,
        uri: vaultPath,
        sizeBytes: sizeBytes,
        durationMs: durationMs,
        updatedAt: importedAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'fileName': fileName,
        'vaultPath': vaultPath,
        'sizeBytes': sizeBytes,
        'durationMs': durationMs,
        'importedAt': importedAt.toIso8601String(),
      };

  factory PrivateVaultItem.fromJson(Map<String, dynamic> map) {
    return PrivateVaultItem(
      id: (map['id'] ?? '').toString(),
      title: (map['title'] ?? '私密视频').toString(),
      fileName: (map['fileName'] ?? '').toString(),
      vaultPath: (map['vaultPath'] ?? '').toString(),
      sizeBytes: (map['sizeBytes'] as num?)?.toInt() ?? 0,
      durationMs: (map['durationMs'] as num?)?.toInt() ?? 0,
      importedAt: DateTime.tryParse((map['importedAt'] ?? '').toString()) ??
          DateTime.now(),
    );
  }
}

/// Web stub for [PrivateVaultService].
class PrivateVaultService {
  const PrivateVaultService();

  Future<int> migrateToPrivateDownloads() async => 0;

  Future<List<PrivateVaultItem>> listItems() async => const [];

  Future<List<PrivateVaultItem>> importPickedVideos() async => const [];

  Future<List<PrivateVaultItem>> importFilePaths(
    List<String> paths, {
    bool deleteOriginals = false,
  }) async =>
      const [];

  Future<({String uri, String fileName, int sizeBytes})> exportItem(
    PrivateVaultItem item, {
    bool toPhotos = false,
  }) async {
    throw UnsupportedError('Web 预览不支持私密保险箱导出');
  }

  Future<void> deleteItem(String id) async {}
}
