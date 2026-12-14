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
      errorMessage: errorMessage ?? this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUri: localUri ?? this.localUri,
      isLocalDownload: isLocalDownload ?? this.isLocalDownload,
    );
  }
}
