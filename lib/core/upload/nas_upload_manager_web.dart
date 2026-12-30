import 'package:flutter/foundation.dart';

import '../models/media_item.dart';
import '../models/source_config.dart';
import '../sources/media_source.dart';
import '../storage/media_stats_repository.dart';
import 'nas_upload_task.dart';

typedef UploadSourceResolver = Future<UploadableMediaSource?> Function(
  SourceConfig targetSource,
);

typedef LocalPathResolver = Future<String?> Function(String localUri);

typedef BatchLocalCleanupCallback = Future<Set<String>> Function(
  List<MediaItem> uploadedLocalItems,
);

/// Web no-op stub for [NasUploadManager].
class NasUploadManager {
  NasUploadManager({
    required this.resolveTargetSource,
    required this.repository,
    this.resolveLocalFilePath,
    this.onRemoteLibraryUpdated,
    this.onCleanupLocalItems,
    this.enableForegroundBridge = false,
  });

  final UploadSourceResolver resolveTargetSource;
  final MediaStatsRepository repository;
  final LocalPathResolver? resolveLocalFilePath;
  final VoidCallback? onRemoteLibraryUpdated;
  final BatchLocalCleanupCallback? onCleanupLocalItems;
  final bool enableForegroundBridge;

  final ValueNotifier<List<NasUploadTaskInfo>> tasksNotifier =
      ValueNotifier<List<NasUploadTaskInfo>>(const <NasUploadTaskInfo>[]);

  List<NasUploadTaskInfo> get tasks => tasksNotifier.value;

  int get activeCount => 0;

  List<String> enqueueBatch({
    required SourceConfig targetSource,
    required String targetRelativeDir,
    required List<NasUploadInputItem> items,
    UploadConflictPolicy conflictPolicy = UploadConflictPolicy.autoRename,
    bool deleteLocalAfterUpload = false,
  }) {
    return const <String>[];
  }

  void cancelTask(String taskId) {}

  void retryTask(String taskId) {}

  void clearFinishedTasks() {}

  void dispose() {
    tasksNotifier.dispose();
  }
}
