import 'dart:io';

import 'package:aix_player/core/config/pro_features.dart';
import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/core/upload/nas_upload_manager.dart';
import 'package:aix_player/core/upload/nas_upload_task.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeUploadableSource implements UploadableMediaSource {
  _FakeUploadableSource({
    this.existingRelPaths = const {},
    this.failOnceForNames = const {},
    this.delayPerChunk = Duration.zero,
  }) : _existing = Set<String>.from(existingRelPaths),
       _failOnce = Set<String>.from(failOnceForNames);

  final Set<String> existingRelPaths;
  final Set<String> failOnceForNames;
  final Duration delayPerChunk;

  final Set<String> _existing;
  final Set<String> _failOnce;
  final List<String> uploadedRelPaths = [];

  @override
  Future<List<String>> listSubdirectories(String relativeDir) async =>
      const ['Movies', 'PhoneBackup'];

  @override
  Future<void> ensureDirectory(String relativeDir) async {}

  @override
  Future<bool> remoteFileExists(String relativePath) async =>
      _existing.contains(normalizeRemoteRelativeDir(relativePath));

  @override
  Future<RemoteUploadResult> uploadFile({
    required String localFilePath,
    required String targetRelativeDir,
    required String fileName,
    UploadConflictPolicy conflictPolicy = UploadConflictPolicy.autoRename,
    void Function(int sentBytes, int totalBytes)? onProgress,
    bool Function()? isCancelled,
  }) async {
    final file = File(localFilePath);
    final total = await file.length();
    final dir = normalizeRemoteRelativeDir(targetRelativeDir);
    String joinRel(String name) => dir.isEmpty ? name : '$dir/$name';

    if (_failOnce.remove(fileName)) {
      throw StateError('模拟网络抖动');
    }

    var finalName = fileName;
    final initialRel = joinRel(fileName);
    if (_existing.contains(initialRel)) {
      switch (conflictPolicy) {
        case UploadConflictPolicy.skip:
          return RemoteUploadResult(
            relativePath: initialRel,
            uri: '/share/$initialRel',
            finalFileName: finalName,
            sizeBytes: total,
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

    if (delayPerChunk > Duration.zero) {
      onProgress?.call(total ~/ 2, total);
      await Future<void>.delayed(delayPerChunk);
    }
    if (isCancelled?.call() == true) {
      throw const UploadCancelledException();
    }
    onProgress?.call(total, total);
    final finalRel = joinRel(finalName);
    _existing.add(finalRel);
    uploadedRelPaths.add(finalRel);
    return RemoteUploadResult(
      relativePath: finalRel,
      uri: '/share/$finalRel',
      finalFileName: finalName,
      sizeBytes: total,
      wasSkipped: false,
      uploadedAt: DateTime.now(),
    );
  }
}

void main() {
  late Directory tempDir;
  late File videoA;
  late File videoB;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('aix_nas_upload_test_');
    videoA = File('${tempDir.path}/clip_a.mp4');
    videoB = File('${tempDir.path}/clip_b.mp4');
    await videoA.writeAsBytes(List<int>.filled(4096, 1));
    await videoB.writeAsBytes(List<int>.filled(8192, 2));
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  const targetNas = SourceConfig(
    id: 'smb_nas_1',
    name: 'HomeNAS',
    type: MediaSourceType.smb,
    rootPath: '',
    host: '192.168.1.10',
    shareName: 'Videos',
  );

  Future<void> waitUntilIdle(NasUploadManager manager) async {
    for (var i = 0; i < 100; i++) {
      if (manager.activeCount == 0) return;
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    fail('NasUploadManager did not finish within timeout');
  }

  test('uploads batch, auto-indexes into repository, and cleans up only uploaded items once', () async {
    final repo = InMemoryMediaStatsRepository();
    final fakeSource = _FakeUploadableSource(
      existingRelPaths: {'PhoneBackup/clip_b.mp4'},
    );
    var networkRefreshBumps = 0;
    final cleanupBatches = <List<String>>[];

    final manager = NasUploadManager(
      repository: repo,
      resolveTargetSource: (_) async => fakeSource,
      enableForegroundBridge: false,
      onRemoteLibraryUpdated: () => networkRefreshBumps++,
      onCleanupLocalItems: (items) async {
        cleanupBatches.add(items.map((e) => e.id).toList());
        return items.map((e) => e.id).toSet();
      },
    );

    final localA = MediaItem(
      id: 'local_a',
      sourceId: kDefaultDeviceMediaSourceId,
      sourceType: MediaSourceType.local,
      relativePath: 'DCIM/clip_a.mp4',
      title: 'clip_a',
      uri: videoA.path,
      sizeBytes: 4096,
      tags: const ['旅行'],
      aiSummary: '海边日落',
      updatedAt: DateTime.now(),
    );
    final localB = MediaItem(
      id: 'local_b',
      sourceId: kDefaultDeviceMediaSourceId,
      sourceType: MediaSourceType.local,
      relativePath: 'DCIM/clip_b.mp4',
      title: 'clip_b',
      uri: videoB.path,
      sizeBytes: 8192,
      updatedAt: DateTime.now(),
    );

    manager.enqueueBatch(
      targetSource: targetNas,
      targetRelativeDir: 'PhoneBackup',
      conflictPolicy: UploadConflictPolicy.skip,
      deleteLocalAfterUpload: true,
      items: [
        NasUploadInputItem(
          localUri: videoA.path,
          fileName: 'clip_a.mp4',
          localMediaItem: localA,
          sizeBytes: 4096,
        ),
        NasUploadInputItem(
          localUri: videoB.path,
          fileName: 'clip_b.mp4',
          localMediaItem: localB,
          sizeBytes: 8192,
        ),
      ],
    );

    await waitUntilIdle(manager);

    final tasks = manager.tasks;
    expect(tasks.length, 2);
    final taskA = tasks.firstWhere((t) => t.fileName == 'clip_a.mp4');
    final taskB = tasks.firstWhere((t) => t.fileName == 'clip_b.mp4');
    expect(taskA.status, NasUploadStatus.completed);
    expect(taskA.localCleanedUp, isTrue);
    expect(taskB.status, NasUploadStatus.skipped);
    expect(taskB.localCleanedUp, isFalse);

    // Auto-indexed into repository with inherited metadata.
    final remoteItems = await repo.queryLibrary(sourceId: targetNas.id);
    expect(remoteItems.length, 1);
    expect(remoteItems.first.relativePath, 'PhoneBackup/clip_a.mp4');
    expect(remoteItems.first.tags, ['旅行']);
    expect(remoteItems.first.aiSummary, '海边日落');
    expect(networkRefreshBumps, 1);

    // Local cleanup triggered once for the whole batch and only for non-skipped item A.
    expect(cleanupBatches, [
      ['local_a'],
    ]);
    manager.dispose();
  });

  test('supports autoRename conflict policy, retry after failure, and cancel', () async {
    final repo = InMemoryMediaStatsRepository();
    final fakeSource = _FakeUploadableSource(
      existingRelPaths: {'clip_a.mp4'},
      failOnceForNames: {'clip_a.mp4'},
      delayPerChunk: const Duration(milliseconds: 60),
    );
    final manager = NasUploadManager(
      repository: repo,
      resolveTargetSource: (_) async => fakeSource,
      enableForegroundBridge: false,
    );

    final ids = manager.enqueueBatch(
      targetSource: targetNas,
      targetRelativeDir: '',
      conflictPolicy: UploadConflictPolicy.autoRename,
      items: [
        NasUploadInputItem(
          localUri: videoA.path,
          fileName: 'clip_a.mp4',
          sizeBytes: 4096,
        ),
        NasUploadInputItem(
          localUri: videoB.path,
          fileName: 'clip_b.mp4',
          sizeBytes: 8192,
        ),
      ],
    );

    // Cancel second queued item immediately.
    manager.cancelTask(ids[1]);
    await waitUntilIdle(manager);

    expect(
      manager.tasks.firstWhere((t) => t.taskId == ids[0]).status,
      NasUploadStatus.failed,
    );
    expect(
      manager.tasks.firstWhere((t) => t.taskId == ids[1]).status,
      NasUploadStatus.cancelled,
    );

    // Retry the failed task -> succeeds with autoRename `clip_a (1).mp4`.
    manager.retryTask(ids[0]);
    await waitUntilIdle(manager);

    final retried = manager.tasks.firstWhere((t) => t.taskId == ids[0]);
    expect(retried.status, NasUploadStatus.completed);
    expect(retried.finalFileName, 'clip_a (1).mp4');
    expect(fakeSource.uploadedRelPaths, ['clip_a (1).mp4']);
    manager.dispose();
  });

  test('ProEntitlement gates canUploadToNas for Free vs Pro', () {
    const free = ProEntitlement.free();
    const pro = ProEntitlement.pro();
    expect(free.canUploadToNas, isFalse);
    expect(pro.canUploadToNas, isTrue);
  });
}
