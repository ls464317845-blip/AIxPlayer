import 'dart:collection';
import 'dart:math' as math;

import '../l10n/app_localizations.dart';

/// Strategy controlling when a streaming network (SMB) video is persisted to
/// local `.nomedia` disk cache.
enum NetworkCacheStrategy {
  /// Cache immediately as soon as playback starts.
  instant,

  /// Default balanced policy: cache once active play time >= 5s or >= 30%.
  balanced,

  /// Conservative policy: cache once active play time >= 15s or >= 60%.
  deepWatch,

  /// Stream-only mode: never persist network videos to disk cache.
  disabled,
}

extension NetworkCacheStrategyX on NetworkCacheStrategy {
  Duration get minActiveDuration => switch (this) {
        NetworkCacheStrategy.instant => Duration.zero,
        NetworkCacheStrategy.balanced => const Duration(seconds: 5),
        NetworkCacheStrategy.deepWatch => const Duration(seconds: 15),
        NetworkCacheStrategy.disabled => const Duration(days: 36500),
      };

  double get minProgressRatio => switch (this) {
        NetworkCacheStrategy.instant => 0.0,
        NetworkCacheStrategy.balanced => 0.30,
        NetworkCacheStrategy.deepWatch => 0.60,
        NetworkCacheStrategy.disabled => 2.0,
      };

  String get title => switch (this) {
        NetworkCacheStrategy.instant => '立即缓存',
        NetworkCacheStrategy.balanced => '智能均衡',
        NetworkCacheStrategy.deepWatch => '深度观看后缓存（默认）',
        NetworkCacheStrategy.disabled => '仅流式不缓存',
      };

  String get subtitle => switch (this) {
        NetworkCacheStrategy.instant => '起播即后台缓存整片，适合高速 Wi-Fi 下反复刷片',
        NetworkCacheStrategy.balanced => '观看 ≥ 5 秒或进度 ≥ 30% 时缓存，避免误划浪费空间',
        NetworkCacheStrategy.deepWatch => '观看 ≥ 15 秒或进度 ≥ 60% 时缓存，更省存储空间',
        NetworkCacheStrategy.disabled => '仅实时流式播放，不占用本地视频缓存空间',
      };

  String localizedTitle(AppLocalizations l10n) => switch (this) {
        NetworkCacheStrategy.instant => l10n.s.cacheStrategyInstant,
        NetworkCacheStrategy.balanced => l10n.s.cacheStrategyBalanced,
        NetworkCacheStrategy.deepWatch => l10n.s.cacheStrategyDeepWatch,
        NetworkCacheStrategy.disabled => l10n.s.cacheStrategyDisabled,
      };

  String localizedSubtitle(AppLocalizations l10n) => switch (this) {
        NetworkCacheStrategy.instant => l10n.s.cacheStrategyInstantDesc,
        NetworkCacheStrategy.balanced => l10n.s.cacheStrategyBalancedDesc,
        NetworkCacheStrategy.deepWatch => l10n.s.cacheStrategyDeepWatchDesc,
        NetworkCacheStrategy.disabled => l10n.s.cacheStrategyDisabledDesc,
      };

  bool shouldTrigger({
    required int activePlayMs,
    required double progressRatio,
  }) {
    if (this == NetworkCacheStrategy.disabled) return false;
    if (this == NetworkCacheStrategy.instant) return true;
    return activePlayMs >= minActiveDuration.inMilliseconds ||
        progressRatio >= minProgressRatio;
  }
}

/// Retention duration for cached network videos before automatic expiration.
enum NetworkCacheRetention {
  oneDay,
  threeDays,
  sevenDays,
  thirtyDays,
  forever,
}

extension NetworkCacheRetentionX on NetworkCacheRetention {
  Duration? get maxAge => switch (this) {
        NetworkCacheRetention.oneDay => const Duration(days: 1),
        NetworkCacheRetention.threeDays => const Duration(days: 3),
        NetworkCacheRetention.sevenDays => const Duration(days: 7),
        NetworkCacheRetention.thirtyDays => const Duration(days: 30),
        NetworkCacheRetention.forever => null,
      };

  String get label => switch (this) {
        NetworkCacheRetention.oneDay => '1 天',
        NetworkCacheRetention.threeDays => '3 天',
        NetworkCacheRetention.sevenDays => '7 天（默认）',
        NetworkCacheRetention.thirtyDays => '30 天',
        NetworkCacheRetention.forever => '永久保留',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        NetworkCacheRetention.oneDay => l10n.s.cacheRetention1Day,
        NetworkCacheRetention.threeDays => l10n.s.cacheRetention3Days,
        NetworkCacheRetention.sevenDays => l10n.s.cacheRetention7Days,
        NetworkCacheRetention.thirtyDays => l10n.s.cacheRetention30Days,
        NetworkCacheRetention.forever => l10n.s.cacheRetentionForever,
      };
}

/// Maximum disk quota for cached network videos (LRU eviction when exceeded).
enum NetworkCacheMaxSize {
  mb500,
  gb1,
  gb2,
  gb5,
}

extension NetworkCacheMaxSizeX on NetworkCacheMaxSize {
  int get maxBytes => switch (this) {
        NetworkCacheMaxSize.mb500 => 500 * 1024 * 1024,
        NetworkCacheMaxSize.gb1 => 1024 * 1024 * 1024,
        NetworkCacheMaxSize.gb2 => 2 * 1024 * 1024 * 1024,
        NetworkCacheMaxSize.gb5 => 5 * 1024 * 1024 * 1024,
      };

  String get label => switch (this) {
        NetworkCacheMaxSize.mb500 => '500 MB',
        NetworkCacheMaxSize.gb1 => '1 GB',
        NetworkCacheMaxSize.gb2 => '2 GB（默认）',
        NetworkCacheMaxSize.gb5 => '5 GB',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        NetworkCacheMaxSize.mb500 => '500 MB',
        NetworkCacheMaxSize.gb1 => '1 GB',
        NetworkCacheMaxSize.gb2 => l10n.s.cacheMaxSize2GbDefault,
        NetworkCacheMaxSize.gb5 => '5 GB',
      };
}

/// Lifecycle state of a single network video cache download task.
enum CacheTaskStatus {
  queued,
  downloading,
  paused,
  completed,
  failed,
  cancelled,
}

/// How a network video cache task was initiated.
enum CacheTriggerSource {
  auto,
  manual,
}

extension CacheTriggerSourceX on CacheTriggerSource {
  String get label => switch (this) {
        CacheTriggerSource.auto => '自动缓存',
        CacheTriggerSource.manual => '手动缓存',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        CacheTriggerSource.auto => l10n.s.cacheTriggerAuto,
        CacheTriggerSource.manual => l10n.s.cacheTriggerManual,
      };
}

/// Thrown when a download/cache task is paused by the user (preserving partial data).
class DownloadPausedException implements Exception {
  const DownloadPausedException();
  @override
  String toString() => '已暂停下载';
}

/// Thrown when a download/cache task is permanently cancelled by the user.
class DownloadCancelledException implements Exception {
  const DownloadCancelledException();
  @override
  String toString() => '已取消下载';
}

/// Snapshot of a network video cache task for live progress UI.
class NetworkCacheTaskInfo {
  const NetworkCacheTaskInfo({
    required this.itemId,
    required this.title,
    required this.status,
    this.triggerSource = CacheTriggerSource.auto,
    this.receivedBytes = 0,
    this.totalBytes = 0,
    this.speedBytesPerSec = 0,
    this.segmentProgress = const [],
    this.errorMessage,
    this.createdAt,
    this.updatedAt,
    this.localUri,
    this.isLocalDownload = false,
  });

  final String itemId;
  final String title;
  final CacheTaskStatus status;
  final CacheTriggerSource triggerSource;
  final int receivedBytes;
  final int totalBytes;
  final double speedBytesPerSec;
  final List<double> segmentProgress;
  final String? errorMessage;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? localUri;
  final bool isLocalDownload;

  bool get isActive =>
      status == CacheTaskStatus.downloading || status == CacheTaskStatus.queued;

  bool get canResume =>
      status == CacheTaskStatus.paused || status == CacheTaskStatus.failed;

  double? get progress =>
      totalBytes > 0 ? (receivedBytes / totalBytes).clamp(0.0, 1.0) : null;

  NetworkCacheTaskInfo copyWith({
    CacheTaskStatus? status,
    CacheTriggerSource? triggerSource,
    int? receivedBytes,
    int? totalBytes,
    double? speedBytesPerSec,
    List<double>? segmentProgress,
    String? errorMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? localUri,
    bool? isLocalDownload,
  }) {
    return NetworkCacheTaskInfo(
      itemId: itemId,
      title: title,
      status: status ?? this.status,
      triggerSource: triggerSource ?? this.triggerSource,
      receivedBytes: receivedBytes ?? this.receivedBytes,
      totalBytes: totalBytes ?? this.totalBytes,
      speedBytesPerSec: speedBytesPerSec ?? this.speedBytesPerSec,
      segmentProgress: segmentProgress ?? this.segmentProgress,
      errorMessage: errorMessage ?? this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUri: localUri ?? this.localUri,
      isLocalDownload: isLocalDownload ?? this.isLocalDownload,
    );
  }
}

/// Real-time progress snapshot emitted by multi-threaded downloaders.
class DownloadProgressSnapshot {
  const DownloadProgressSnapshot({
    required this.receivedBytes,
    required this.totalBytes,
    this.speedBytesPerSec = 0,
    this.segmentProgress = const [],
  });

  final int receivedBytes;
  final int totalBytes;
  final double speedBytesPerSec;
  final List<double> segmentProgress;
}

/// Sliding-window throughput estimator (bytes/sec) with light EMA smoothing.
class DownloadSpeedTracker {
  DownloadSpeedTracker({this.windowMs = 2000});

  final int windowMs;
  final Queue<({int timeMs, int bytes})> _samples =
      Queue<({int timeMs, int bytes})>();
  int _windowBytes = 0;
  double _smoothedBps = 0;

  double record(int deltaBytes, {int? nowMs}) {
    final ts = nowMs ?? DateTime.now().millisecondsSinceEpoch;
    if (deltaBytes > 0) {
      _samples.addLast((timeMs: ts, bytes: deltaBytes));
      _windowBytes += deltaBytes;
    }
    final cutoff = ts - windowMs;
    while (_samples.isNotEmpty && _samples.first.timeMs < cutoff) {
      _windowBytes -= _samples.removeFirst().bytes;
    }
    if (_samples.isEmpty || _windowBytes <= 0) {
      _smoothedBps = 0;
      return 0;
    }
    final spanMs = math.max(250, ts - _samples.first.timeMs);
    final instant = _windowBytes * 1000.0 / spanMs;
    _smoothedBps = _smoothedBps <= 0
        ? instant
        : (_smoothedBps * 0.65 + instant * 0.35);
    return _smoothedBps;
  }

  double currentSpeed({int? nowMs}) => record(0, nowMs: nowMs);

  void reset() {
    _samples.clear();
    _windowBytes = 0;
    _smoothedBps = 0;
  }
}

/// Maps discrete segment completion ([completedIndices] out of [totalSegments])
/// into a fixed-size visual progress array (`0.0..1.0` per bucket).
List<double> buildBucketedSegmentProgress({
  required Set<int> completedIndices,
  required int totalSegments,
  int maxBuckets = 20,
}) {
  if (totalSegments <= 0) return const [];
  final bucketCount = math.min(totalSegments, maxBuckets);
  final out = List<double>.filled(bucketCount, 0.0, growable: false);
  for (var b = 0; b < bucketCount; b++) {
    final start = (b * totalSegments) ~/ bucketCount;
    final end = math.max(start + 1, ((b + 1) * totalSegments) ~/ bucketCount);
    var done = 0;
    for (var i = start; i < end && i < totalSegments; i++) {
      if (completedIndices.contains(i)) done++;
    }
    final span = math.max(1, math.min(end, totalSegments) - start);
    out[b] = (done / span).clamp(0.0, 1.0);
  }
  return out;
}
