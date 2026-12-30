import 'package:flutter/foundation.dart';

import '../models/media_item.dart';
import '../sources/media_source.dart';

/// Lifecycle state for a single local-to-NAS upload task.
enum NasUploadStatus {
  queued,
  uploading,
  completed,
  skipped,
  failed,
  cancelled,
}

/// Input specification for enqueueing a local file/video upload to NAS.
@immutable
class NasUploadInputItem {
  const NasUploadInputItem({
    required this.localUri,
    required this.fileName,
    this.localMediaItem,
    this.subRelativeDir = '',
    this.sizeBytes = 0,
  });

  /// Local file path (or `phasset://` on iOS).
  final String localUri;

  /// Target file name (including extension, e.g. `clip.mp4`).
  final String fileName;

  /// Optional originating [MediaItem] from the local library (used to inherit
  /// metadata on auto-index and to clean up the local item after upload).
  final MediaItem? localMediaItem;

  /// Optional subdirectory appended under the chosen target directory
  /// (used when uploading an entire local folder while preserving hierarchy).
  final String subRelativeDir;

  /// Known local file size in bytes (0 if unknown before stat).
  final int sizeBytes;
}

/// Immutable UI snapshot for an upload task shown in `CacheTasksPage`.
@immutable
class NasUploadTaskInfo {
  const NasUploadTaskInfo({
    required this.taskId,
    required this.batchId,
    required this.localUri,
    required this.fileName,
    required this.targetSourceId,
    required this.targetSourceName,
    required this.targetSourceType,
    required this.targetRelativeDir,
    required this.conflictPolicy,
    required this.deleteLocalAfterUpload,
    required this.status,
    this.localMediaItem,
    this.sentBytes = 0,
    this.totalBytes = 0,
    this.bytesPerSecond = 0,
    this.errorMessage,
    this.remoteUri,
    this.remoteRelativePath,
    this.finalFileName,
    this.localCleanedUp = false,
    required this.createdAt,
    this.completedAt,
  });

  final String taskId;
  final String batchId;
  final String localUri;
  final String fileName;
  final String targetSourceId;
  final String targetSourceName;
  final MediaSourceType targetSourceType;
  final String targetRelativeDir;
  final UploadConflictPolicy conflictPolicy;
  final bool deleteLocalAfterUpload;
  final NasUploadStatus status;
  final MediaItem? localMediaItem;
  final int sentBytes;
  final int totalBytes;
  final double bytesPerSecond;
  final String? errorMessage;
  final String? remoteUri;
  final String? remoteRelativePath;
  final String? finalFileName;
  final bool localCleanedUp;
  final DateTime createdAt;
  final DateTime? completedAt;

  bool get isActive =>
      status == NasUploadStatus.queued || status == NasUploadStatus.uploading;

  bool get isTerminal => !isActive;

  double? get progress {
    if (status == NasUploadStatus.completed ||
        status == NasUploadStatus.skipped) {
      return 1.0;
    }
    if (totalBytes <= 0) return null;
    return (sentBytes / totalBytes).clamp(0.0, 1.0);
  }

  String get displayTargetPath {
    final name = finalFileName ?? fileName;
    if (targetRelativeDir.isEmpty) return '$targetSourceName / $name';
    return '$targetSourceName / $targetRelativeDir / $name';
  }

  NasUploadTaskInfo copyWith({
    NasUploadStatus? status,
    int? sentBytes,
    int? totalBytes,
    double? bytesPerSecond,
    String? errorMessage,
    bool clearError = false,
    String? remoteUri,
    String? remoteRelativePath,
    String? finalFileName,
    bool? localCleanedUp,
    DateTime? completedAt,
  }) {
    return NasUploadTaskInfo(
      taskId: taskId,
      batchId: batchId,
      localUri: localUri,
      fileName: fileName,
      targetSourceId: targetSourceId,
      targetSourceName: targetSourceName,
      targetSourceType: targetSourceType,
      targetRelativeDir: targetRelativeDir,
      conflictPolicy: conflictPolicy,
      deleteLocalAfterUpload: deleteLocalAfterUpload,
      status: status ?? this.status,
      localMediaItem: localMediaItem,
      sentBytes: sentBytes ?? this.sentBytes,
      totalBytes: totalBytes ?? this.totalBytes,
      bytesPerSecond: bytesPerSecond ?? this.bytesPerSecond,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      remoteUri: remoteUri ?? this.remoteUri,
      remoteRelativePath: remoteRelativePath ?? this.remoteRelativePath,
      finalFileName: finalFileName ?? this.finalFileName,
      localCleanedUp: localCleanedUp ?? this.localCleanedUp,
      createdAt: createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
