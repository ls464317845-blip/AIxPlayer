import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../ai/ai_video_search_service.dart';
import '../ai/hybrid_recommend_service.dart';
import '../ai/local_llm_client.dart';
import '../cache/network_cache_policy.dart';
import '../cache/network_video_cache.dart';
import '../config/pro_features.dart';
import '../config/pro_license.dart';
import '../database/database_factory.dart';
import '../diagnostics/app_debug_logger.dart';
import '../l10n/app_localizations.dart';
import '../metadata/hybrid_metadata_service.dart';
import '../metadata/tmdb_scraper_client.dart';
import '../models/media_item.dart';
import '../models/source_config.dart';
import '../models/tag_category.dart';
import '../player/adaptive_stream_policy.dart';
import '../player/media_kit_video_engine.dart';
import '../player/video_engine.dart';
import '../privacy/credential_vault.dart';
import '../privacy/privacy_guard.dart';
import '../sources/media_source.dart';
import '../sources/source_factory.dart';
import '../storage/media_stats_repository.dart';
import '../theme/app_themes.dart';
import '../thumbnails/remote_thumbnail_matcher.dart';
import '../thumbnails/thumbnail_service.dart';
import '../upload/nas_upload_manager.dart';

/// User deletion behavior when pressing Delete inside the player or library.
enum DeleteBehavior {
  moveToSwipeTrash,
  permanentWithConfirm,
}

/// Gesture interaction preset for feed / fullscreen playback.
enum GesturePreset {
  /// Single-tap play/pause, double-tap favorite, long-press options sheet.
  classicSwipe,

  /// Single-tap toggle controls, double-tap play/pause, long-press speed-up.
  douyinSelected,
}

/// Auto clear-screen delay for portrait classic playback mode while playing.
enum PortraitAutoClearDelay {
  sec1,
  sec3,
  sec5,
  sec10,
  never,
}

/// How the hidden bottom navigation bar on the Feed tab can be revealed.
enum FeedBottomBarWakeMode {
  /// Only pressing the system Back button reveals the bottom bar.
  backOnly,

  /// Tapping to pause/wake controls (or pressing Back) reveals the bottom bar.
  tapOrBack,
}

extension PortraitAutoClearDelayX on PortraitAutoClearDelay {
  Duration? get duration => switch (this) {
        PortraitAutoClearDelay.sec1 => const Duration(seconds: 1),
        PortraitAutoClearDelay.sec3 => const Duration(seconds: 3),
        PortraitAutoClearDelay.sec5 => const Duration(seconds: 5),
        PortraitAutoClearDelay.sec10 => const Duration(seconds: 10),
        PortraitAutoClearDelay.never => null,
      };

  String get label => switch (this) {
        PortraitAutoClearDelay.sec1 => '1 秒',
        PortraitAutoClearDelay.sec3 => '3 秒（默认）',
        PortraitAutoClearDelay.sec5 => '5 秒',
        PortraitAutoClearDelay.sec10 => '10 秒',
        PortraitAutoClearDelay.never => '永不隐藏',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        PortraitAutoClearDelay.sec1 => l10n.s.portraitAutoClear1s,
        PortraitAutoClearDelay.sec3 => l10n.s.portraitAutoClear3s,
        PortraitAutoClearDelay.sec5 => l10n.s.portraitAutoClear5s,
        PortraitAutoClearDelay.sec10 => l10n.s.portraitAutoClear10s,
        PortraitAutoClearDelay.never => l10n.s.portraitAutoClearNever,
      };
}

/// Decides whether playback should automatically seek to [lastPositionMs]
/// following mainstream player rules:
/// - [enabled] must be `true`
/// - [totalDurationMs] must be known and >= [minDurationMinutes] (0 = any)
/// - [lastPositionMs] must be >= 10s (avoid resuming accidental opens)
/// - remaining duration must be >= 15s and progress < 95% (avoid near-end resumes)
bool shouldAutoResumePlayback({
  required bool enabled,
  required int minDurationMinutes,
  required int lastPositionMs,
  required int totalDurationMs,
}) {
  if (!enabled) return false;
  if (totalDurationMs <= 0 || lastPositionMs < 10000) return false;
  final minDurationMs = minDurationMinutes <= 0 ? 0 : minDurationMinutes * 60000;
  if (totalDurationMs < minDurationMs) return false;
  if (lastPositionMs >= totalDurationMs - 15000) return false;
  if (lastPositionMs / totalDurationMs >= 0.95) return false;
  return true;
}

/// Built-in & custom favorite button icon styles in the feed player.
enum FavoriteIconStyle {
  heart,
  star,
  bookmark,
  diamond,
  sparkle,
  custom,
  hidden,
}

extension FavoriteIconStyleX on FavoriteIconStyle {
  String get label => switch (this) {
        FavoriteIconStyle.heart => '柔和爱心',
        FavoriteIconStyle.star => '圆润星标',
        FavoriteIconStyle.bookmark => '书签丝带',
        FavoriteIconStyle.diamond => '璀璨菱钻',
        FavoriteIconStyle.sparkle => '星芒闪烁',
        FavoriteIconStyle.custom => '自定义图标',
        FavoriteIconStyle.hidden => '隐藏图标',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        FavoriteIconStyle.heart => l10n.s.favIconHeart,
        FavoriteIconStyle.star => l10n.s.favIconStar,
        FavoriteIconStyle.bookmark => l10n.s.favIconBookmark,
        FavoriteIconStyle.diamond => l10n.s.favIconDiamond,
        FavoriteIconStyle.sparkle => l10n.s.favIconSparkle,
        FavoriteIconStyle.custom => l10n.s.favIconCustom,
        FavoriteIconStyle.hidden => l10n.s.favIconHidden,
      };
}

/// Visual style of the vertical speed control bar shown while long-pressing
/// the left/right screen edge.
enum EdgeSpeedBarStyle {
  /// Scheme A (default): 5 distinct pills (`2x / 1.5x / 1.25x / 1x / 0.75x`).
  tiered,

  /// Scheme B: Apple Control Center–style translucent capsule slider bar.
  capsule,
}

extension EdgeSpeedBarStyleX on EdgeSpeedBarStyle {
  String get label => switch (this) {
        EdgeSpeedBarStyle.tiered => '分档竖条（推荐）',
        EdgeSpeedBarStyle.capsule => '苹果粗胶囊条',
      };

  String get description => switch (this) {
        EdgeSpeedBarStyle.tiered => '清晰显示 2x / 1.5x / 1.25x / 1x / 0.75x 五档，盲操最直观',
        EdgeSpeedBarStyle.capsule => '半透明窄胶囊填充条，更少遮挡画面，调完 1 秒自动消失',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        EdgeSpeedBarStyle.tiered => l10n.s.edgeSpeedTiered,
        EdgeSpeedBarStyle.capsule => l10n.s.edgeSpeedCapsule,
      };

  String localizedDescription(AppLocalizations l10n) => switch (this) {
        EdgeSpeedBarStyle.tiered => l10n.s.edgeSpeedTieredDesc,
        EdgeSpeedBarStyle.capsule => l10n.s.edgeSpeedCapsuleDesc,
      };
}

/// Action triggered when long-pressing the left or right edge in portrait
/// classic swipe mode.
enum EdgeLongPressAction {
  /// 5-tier vertical speed bar (`2x / 1.5x / 1.25x / 1x / 0.75x`).
  variableSpeed,

  /// Fixed 2x temporary boost with slide-down lock target (classic Douyin style).
  fixed2xLock,

  /// Same as center long-press: open the playback options menu.
  menu,

  /// Hold on edge and slide down to the bottom delete target to remove the
  /// current video following the user's configured delete policy.
  deleteSlide,
}

extension EdgeLongPressActionX on EdgeLongPressAction {
  String get label => switch (this) {
        EdgeLongPressAction.variableSpeed => '多档倍速条',
        EdgeLongPressAction.fixed2xLock => '固定 2 倍速（下滑锁定）',
        EdgeLongPressAction.menu => '打开播放菜单',
        EdgeLongPressAction.deleteSlide => '删除当前视频（下滑确认）',
      };

  String get shortLabel => switch (this) {
        EdgeLongPressAction.variableSpeed => '多档倍速条',
        EdgeLongPressAction.fixed2xLock => '固定 2 倍速',
        EdgeLongPressAction.menu => '播放菜单',
        EdgeLongPressAction.deleteSlide => '下滑删除',
      };

  String get description => switch (this) {
        EdgeLongPressAction.variableSpeed => '长按弹出 5 档竖向倍速条，上下滑选档，松手即生效',
        EdgeLongPressAction.fixed2xLock => '长按临时 2x，滑到底部小锁松手锁定；原地松手恢复原速',
        EdgeLongPressAction.menu => '不区分边缘，统一打开播放选项菜单',
        EdgeLongPressAction.deleteSlide => '长按在拇指旁浮现删除气泡，轻滑进入松手删除；滑开或原地松手取消',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        EdgeLongPressAction.variableSpeed => l10n.s.edgeActionVariableSpeed,
        EdgeLongPressAction.fixed2xLock => l10n.s.edgeActionFixed2xLock,
        EdgeLongPressAction.menu => l10n.s.edgeActionMenu,
        EdgeLongPressAction.deleteSlide => l10n.s.edgeActionDeleteSlide,
      };

  String localizedShortLabel(AppLocalizations l10n) => switch (this) {
        EdgeLongPressAction.variableSpeed => l10n.s.edgeActionVariableSpeed,
        EdgeLongPressAction.fixed2xLock => l10n.s.edgeActionFixed2xLockShort,
        EdgeLongPressAction.menu => l10n.s.edgeActionMenuShort,
        EdgeLongPressAction.deleteSlide => l10n.s.edgeActionDeleteSlideShort,
      };

  String localizedDescription(AppLocalizations l10n) => switch (this) {
        EdgeLongPressAction.variableSpeed => l10n.s.edgeActionVariableSpeedDesc,
        EdgeLongPressAction.fixed2xLock => l10n.s.edgeActionFixed2xLockDesc,
        EdgeLongPressAction.menu => l10n.s.edgeActionMenuDesc,
        EdgeLongPressAction.deleteSlide => l10n.s.edgeActionDeleteSlideDesc,
      };
}

/// Video scaling / aspect-ratio fill mode.
enum VideoFitMode {
  /// Preserve full frame within bounds (may show letterbox/pillarbox bars).
  contain,

  /// Scale uniformly to fill the entire screen, cropping excess edges.
  cover,

  /// Stretch to fill the entire screen without cropping.
  fill,
}

extension VideoFitModeX on VideoFitMode {
  BoxFit get boxFit => switch (this) {
        VideoFitMode.contain => BoxFit.contain,
        VideoFitMode.cover => BoxFit.cover,
        VideoFitMode.fill => BoxFit.fill,
      };

  String get label => switch (this) {
        VideoFitMode.contain => '适应画面',
        VideoFitMode.cover => '铺满全屏',
        VideoFitMode.fill => '拉伸铺满',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        VideoFitMode.contain => l10n.s.videoFitContain,
        VideoFitMode.cover => l10n.s.videoFitCover,
        VideoFitMode.fill => l10n.s.videoFitFill,
      };
}

/// Browse layout modes supported by Local and Network libraries.
enum LibraryBrowseMode {
  folder,
  grid2,
  grid3,
  list,
}

extension LibraryBrowseModeX on LibraryBrowseMode {
  String get label => switch (this) {
        LibraryBrowseMode.folder => '文件夹层级',
        LibraryBrowseMode.grid2 => '双列海报网格',
        LibraryBrowseMode.grid3 => '三列紧凑网格',
        LibraryBrowseMode.list => '详细列表',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        LibraryBrowseMode.folder => l10n.s.libBrowseFolder,
        LibraryBrowseMode.grid2 => l10n.s.libBrowseGrid2,
        LibraryBrowseMode.grid3 => l10n.s.libBrowseGrid3,
        LibraryBrowseMode.list => l10n.s.libBrowseList,
      };
}

/// Content source filtering mode for the vertical swipe Feed tab.
enum FeedSourceMode {
  all,
  localOnly,
  networkOnly,
  customSources,
}

extension FeedSourceModeX on FeedSourceMode {
  String get label => switch (this) {
        FeedSourceMode.all => '全部视频',
        FeedSourceMode.localOnly => '仅本地库',
        FeedSourceMode.networkOnly => '仅网络库',
        FeedSourceMode.customSources => '自定义数据源',
      };

  String get description => switch (this) {
        FeedSourceMode.all => '混合刷取本地库与网络库的全部视频',
        FeedSourceMode.localOnly => '仅刷取本机与本地目录中的视频',
        FeedSourceMode.networkOnly => '仅刷取 SMB / WebDAV / 网络订阅源中的视频',
        FeedSourceMode.customSources => '仅刷取已勾选的具体数据源',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        FeedSourceMode.all => l10n.s.feedSourceAll,
        FeedSourceMode.localOnly => l10n.s.feedSourceLocalOnly,
        FeedSourceMode.networkOnly => l10n.s.feedSourceNetworkOnly,
        FeedSourceMode.customSources => l10n.s.feedSourceCustom,
      };

  String localizedDescription(AppLocalizations l10n) => switch (this) {
        FeedSourceMode.all => l10n.s.feedSourceAllDesc,
        FeedSourceMode.localOnly => l10n.s.feedSourceLocalOnlyDesc,
        FeedSourceMode.networkOnly => l10n.s.feedSourceNetworkOnlyDesc,
        FeedSourceMode.customSources => l10n.s.feedSourceCustomDesc,
      };
}

/// Normalizes a local folder path for consistent hidden-folder comparisons.
String normalizeHiddenFolderPath(String raw) {
  final slash = raw.replaceAll('\\', '/').trim();
  if (slash == '/') return '/';
  return slash.replaceAll(RegExp(r'/+$'), '');
}

/// Error code returned when Android 11+ `MANAGE_EXTERNAL_STORAGE` is required
/// to automatically create/delete `.nomedia` files in shared storage folders.
const String kNeedAllFilesAccessErrorCode = 'NEED_ALL_FILES_ACCESS';

/// Result returned when hiding or revealing a local folder from the system gallery.
class FolderVisibilityStatus {
  const FolderVisibilityStatus({
    required this.ok,
    this.errorCode = '',
    this.message = '',
    this.resolvedPath = '',
    this.needsPermission = false,
  });

  final bool ok;
  final String errorCode;
  final String message;
  final String resolvedPath;
  final bool needsPermission;

  bool get requiresAllFilesAccess =>
      errorCode == kNeedAllFilesAccessErrorCode || needsPermission;
}

/// Web-safe service bridging `.nomedia` folder hiding and hidden-folder scanning
/// to Android's `dev.aixplayer.app/local_media` MethodChannel.
class FolderVisibilityService {
  const FolderVisibilityService();

  static const MethodChannel _channel =
      MethodChannel('dev.aixplayer.app/local_media');

  bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  bool get _isIos =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  Future<bool> hasAllFilesAccess() async {
    if (kIsWeb) return false;
    if (!_isAndroid) return true;
    try {
      final granted = await _channel.invokeMethod<bool>('hasAllFilesAccess');
      return granted ?? true;
    } on MissingPluginException {
      return true;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> requestAllFilesAccess() async {
    if (kIsWeb) return false;
    if (!_isAndroid) return true;
    try {
      final granted =
          await _channel.invokeMethod<bool>('requestAllFilesAccess');
      return granted ?? false;
    } on MissingPluginException {
      return true;
    } on PlatformException {
      return false;
    }
  }

  Future<FolderVisibilityStatus> setFolderHiddenFromGallery({
    required String folderPath,
    required bool hidden,
  }) async {
    final normalized = normalizeHiddenFolderPath(folderPath);
    if (normalized.isEmpty) {
      return const FolderVisibilityStatus(
        ok: false,
        errorCode: 'INVALID_PATH',
        message: '无效的文件夹路径',
      );
    }
    if (kIsWeb) {
      return FolderVisibilityStatus(
        ok: false,
        resolvedPath: normalized,
        message: 'Web 预览模式不支持操作本机系统相册可见性',
      );
    }
    if (!_isAndroid && !_isIos) {
      return FolderVisibilityStatus(
        ok: true,
        resolvedPath: normalized,
        message: hidden ? '已标记为隐藏（非移动平台模拟成功）' : '已取消隐藏',
      );
    }
    if (_isIos &&
        !hidden &&
        (normalized == '/storage/emulated/0/相册' ||
            normalized.startsWith('phasset-album://'))) {
      return FolderVisibilityStatus(
        ok: true,
        resolvedPath: normalized,
        message: '已清理隐藏状态',
      );
    }
    try {
      final raw = await _channel.invokeMapMethod<String, dynamic>(
        'setFolderHiddenFromGallery',
        {'folderPath': normalized, 'hidden': hidden},
      );
      if (raw == null) {
        return FolderVisibilityStatus(
          ok: false,
          resolvedPath: normalized,
          message: '原生通道未返回结果',
        );
      }
      return FolderVisibilityStatus(
        ok: raw['ok'] == true,
        errorCode: (raw['errorCode'] ?? '').toString(),
        message: (raw['message'] ?? '').toString(),
        resolvedPath: normalizeHiddenFolderPath(
          (raw['resolvedPath'] ?? normalized).toString(),
        ),
        needsPermission: raw['needsPermission'] == true,
      );
    } on MissingPluginException {
      if (_isIos) {
        return FolderVisibilityStatus(
          ok: false,
          errorCode: 'IOS_GALLERY_LOCK_UNSUPPORTED',
          resolvedPath: normalized,
          message: 'iOS 暂不支持通过 .nomedia 隐藏系统相册，请在「设置」开启应用隐私锁 (Face ID)',
        );
      }
      return FolderVisibilityStatus(
        ok: true,
        resolvedPath: normalized,
        message: hidden ? '已记录隐藏目录' : '已取消隐藏目录',
      );
    } on PlatformException catch (e) {
      return FolderVisibilityStatus(
        ok: false,
        errorCode: e.code,
        resolvedPath: normalized,
        needsPermission: true,
        message: e.message ?? '无法修改文件夹隐藏状态',
      );
    }
  }

  Future<List<MediaItem>> scanHiddenFolderVideos({
    required String sourceId,
    required String folderPath,
  }) async {
    final normalized = normalizeHiddenFolderPath(folderPath);
    if (normalized.isEmpty || (!_isAndroid && !_isIos)) return const [];
    try {
      final rawList = await _channel.invokeListMethod<Map<dynamic, dynamic>>(
        'scanHiddenFolderVideos',
        {'folderPath': normalized},
      );
      if (rawList == null || rawList.isEmpty) return const [];
      return _parseNativeMediaItems(sourceId, rawList);
    } on MissingPluginException {
      return const [];
    } on PlatformException {
      return const [];
    }
  }

  Future<Map<String, String>> moveIosVideos(List<String> uris, {required bool restore}) async {
    if (!_isIos || uris.isEmpty) throw StateError('未找到可迁移的视频');
    final paths = await _channel.invokeMapMethod<String, String>(
      'movePrivateVideos', {'uris': uris, 'restore': restore},
    );
    if (paths == null || paths.length != uris.length || uris.any((uri) => paths[uri]?.isNotEmpty != true)) throw StateError('迁移未完成，请刷新资源库');
    return paths;
  }

  static List<MediaItem> _parseNativeMediaItems(
    String sourceId,
    List<Map<dynamic, dynamic>> rawList,
  ) {
    return rawList.map((entry) {
      final rel = (entry['relativePath'] ?? '').toString();
      final uri = (entry['uri'] ?? '').toString();
      final title = (entry['title'] ?? 'Video').toString();
      final sizeBytes = (entry['sizeBytes'] as num?)?.toInt() ?? 0;
      final durationMs = (entry['durationMs'] as num?)?.toInt() ?? 0;
      final updatedAtMs = (entry['updatedAtMs'] as num?)?.toInt() ?? 0;
      return MediaItem(
        id: computeMediaId(sourceId, rel.isNotEmpty ? rel : uri),
        sourceId: sourceId,
        sourceType: MediaSourceType.local,
        relativePath: rel,
        title: title,
        uri: uri,
        sizeBytes: sizeBytes,
        durationMs: durationMs,
        updatedAt: updatedAtMs > 0
            ? DateTime.fromMillisecondsSinceEpoch(updatedAtMs)
            : null,
      );
    }).toList(growable: false);
  }

  Future<bool> openAppSettings() async {
    if (!_isAndroid) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('openAppSettings');
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}

/// Global settings for WebDAV & M3U/JSON remote feed subscriptions.
class NetworkFeedSettings {
  const NetworkFeedSettings({
    this.defaultUserAgent = '',
    this.defaultReferer = '',
    this.autoRefreshHours = 12,
  });

  final String defaultUserAgent;
  final String defaultReferer;
  final int autoRefreshHours;

  Map<String, String> toDefaultHeaders() {
    final headers = <String, String>{};
    if (defaultUserAgent.trim().isNotEmpty) {
      headers['User-Agent'] = defaultUserAgent.trim();
    }
    if (defaultReferer.trim().isNotEmpty) {
      headers['Referer'] = defaultReferer.trim();
    }
    return headers;
  }

  NetworkFeedSettings copyWith({
    String? defaultUserAgent,
    String? defaultReferer,
    int? autoRefreshHours,
  }) {
    return NetworkFeedSettings(
      defaultUserAgent: defaultUserAgent ?? this.defaultUserAgent,
      defaultReferer: defaultReferer ?? this.defaultReferer,
      autoRefreshHours: autoRefreshHours ?? this.autoRefreshHours,
    );
  }

  String toJsonString() => jsonEncode({
        'defaultUserAgent': defaultUserAgent,
        'defaultReferer': defaultReferer,
        'autoRefreshHours': autoRefreshHours,
      });

  static NetworkFeedSettings fromJsonString(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const NetworkFeedSettings();
    try {
      final map = jsonDecode(raw);
      if (map is! Map) return const NetworkFeedSettings();
      return NetworkFeedSettings(
        defaultUserAgent: map['defaultUserAgent']?.toString() ?? '',
        defaultReferer: map['defaultReferer']?.toString() ?? '',
        autoRefreshHours:
            ((map['autoRefreshHours'] as num?)?.toInt() ?? 12).clamp(1, 168),
      );
    } catch (_) {
      return const NetworkFeedSettings();
    }
  }
}

/// Where iOS downloads from the built-in browser / NAS should be saved.
String downloadRelativePath(String uri, String name) {
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
    if (uri.contains('/PrivateMedia/私密下载/')) return '私密下载/$name';
    if (uri.startsWith('phasset://')) return '相册/$name';
    return 'AIxPlayer/$name';
  }
  return 'Movies/AIxPlayer/$name';
}

enum IosDownloadSaveLocation {
  ask('每次下载时询问', '每次下载前选择保存位置'),
  photos('系统相册', '保存后可在 iPhone「照片」App 中直接查看'),
  files('文件 App · AIxPlayer', '仅保存在应用沙盒目录，不自动添加到系统相册'),
  privateMedia('仅 AIxPlayer 可见', '保存在应用私有目录，卸载应用将删除视频');

  const IosDownloadSaveLocation(this.label, this.subtitle);

  final String label;
  final String subtitle;

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        IosDownloadSaveLocation.ask => l10n.s.iosDestAsk,
        IosDownloadSaveLocation.photos => l10n.s.iosDestPhotos,
        IosDownloadSaveLocation.files => l10n.s.iosDestFiles,
        IosDownloadSaveLocation.privateMedia => l10n.s.iosDestPrivate,
      };

  String localizedSubtitle(AppLocalizations l10n) => switch (this) {
        IosDownloadSaveLocation.ask => l10n.s.iosDestAskDesc,
        IosDownloadSaveLocation.photos => l10n.s.iosDestPhotosDesc,
        IosDownloadSaveLocation.files => l10n.s.iosDestFilesDesc,
        IosDownloadSaveLocation.privateMedia => l10n.s.iosDestPrivateDesc,
      };
}

/// Policy controlling automatic thumbnail extraction for network videos.
enum NetworkThumbnailPolicy {
  always,
  cachedOnly,
  disabled,
}

extension NetworkThumbnailPolicyX on NetworkThumbnailPolicy {
  String get label => switch (this) {
        NetworkThumbnailPolicy.always => '始终自动抽取',
        NetworkThumbnailPolicy.cachedOnly => '按需抽取（推荐）',
        NetworkThumbnailPolicy.disabled => '关闭网络封面',
      };

  String get description => switch (this) {
        NetworkThumbnailPolicy.always => '浏览网络库时自动抽取可见视频封面，播放时也会自动补抽',
        NetworkThumbnailPolicy.cachedOnly =>
          '浏览时不后台拉流，已缓存/已下载或播放满 3 秒自动保存封面，省流量且不卡播放',
        NetworkThumbnailPolicy.disabled => '不自动抽取或保存网络视频封面，仅显示海报占位图',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        NetworkThumbnailPolicy.always => l10n.s.netThumbAlways,
        NetworkThumbnailPolicy.cachedOnly => l10n.s.netThumbCachedOnly,
        NetworkThumbnailPolicy.disabled => l10n.s.netThumbDisabled,
      };

  String localizedDescription(AppLocalizations l10n) => switch (this) {
        NetworkThumbnailPolicy.always => l10n.s.netThumbAlwaysDesc,
        NetworkThumbnailPolicy.cachedOnly => l10n.s.netThumbCachedOnlyDesc,
        NetworkThumbnailPolicy.disabled => l10n.s.netThumbDisabledDesc,
      };
}

/// Active playback `libmpv` demuxer buffer cap presets.
///
/// Preloaded neighbor slots are always kept lightweight (4 MB / 2 s) so they
/// do not contend with the active video; once active, the player escalates
/// to the selected ceiling.
enum PlayerBufferPreset {
  adaptiveAuto(32 * 1024 * 1024, 32 * 1024 * 1024, 25),
  light8Mb(8 * 1024 * 1024, 4 * 1024 * 1024, 8),
  balanced32Mb(32 * 1024 * 1024, 32 * 1024 * 1024, 25),
  large64Mb(64 * 1024 * 1024, 64 * 1024 * 1024, 45),
  ultra128Mb(128 * 1024 * 1024, 64 * 1024 * 1024, 60);

  const PlayerBufferPreset(
    this.maxBytes,
    this.maxBackBytes,
    this.readaheadSeconds,
  );

  final int maxBytes;
  final int maxBackBytes;
  final int readaheadSeconds;

  bool get isAdaptive => this == PlayerBufferPreset.adaptiveAuto;

  PlayerBufferTuning toBufferTuning() => PlayerBufferTuning(
        maxBytes: maxBytes,
        maxBackBytes: maxBackBytes,
        readaheadSeconds: readaheadSeconds,
      );

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        PlayerBufferPreset.adaptiveAuto => l10n.s.playerBufferAdaptiveAuto,
        PlayerBufferPreset.light8Mb => l10n.s.playerBufferLight8Mb,
        PlayerBufferPreset.balanced32Mb => l10n.s.playerBufferBalanced32Mb,
        PlayerBufferPreset.large64Mb => l10n.s.playerBufferLarge64Mb,
        PlayerBufferPreset.ultra128Mb => l10n.s.playerBufferUltra128Mb,
      };

  String localizedDescription(AppLocalizations l10n) => switch (this) {
        PlayerBufferPreset.adaptiveAuto => l10n.s.playerBufferAdaptiveAutoDesc,
        PlayerBufferPreset.light8Mb => l10n.s.playerBufferLight8MbDesc,
        PlayerBufferPreset.balanced32Mb => l10n.s.playerBufferBalanced32MbDesc,
        PlayerBufferPreset.large64Mb => l10n.s.playerBufferLarge64MbDesc,
        PlayerBufferPreset.ultra128Mb => l10n.s.playerBufferUltra128MbDesc,
      };
}

/// Strategy controlling adjacent video preloading inside Feed / Standalone players.
enum FeedPreloadMode {
  off,
  light,
  aggressive;

  bool get isEnabled => this != FeedPreloadMode.off;
  bool get isBidirectional => this == FeedPreloadMode.aggressive;

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        FeedPreloadMode.off => l10n.s.feedPreloadOff,
        FeedPreloadMode.light => l10n.s.feedPreloadLight,
        FeedPreloadMode.aggressive => l10n.s.feedPreloadAggressive,
      };

  String localizedDescription(AppLocalizations l10n) => switch (this) {
        FeedPreloadMode.off => l10n.s.feedPreloadOffDesc,
        FeedPreloadMode.light => l10n.s.feedPreloadLightDesc,
        FeedPreloadMode.aggressive => l10n.s.feedPreloadAggressiveDesc,
      };
}

/// Disk LRU cap for cached video thumbnails under `thumbnails/`.
enum ThumbnailCacheMaxSize {
  mb500(500 * 1024 * 1024, '500 MB'),
  gb1(1024 * 1024 * 1024, '1 GB（默认）'),
  gb2(2 * 1024 * 1024 * 1024, '2 GB'),
  gb5(5 * 1024 * 1024 * 1024, '5 GB');

  const ThumbnailCacheMaxSize(this.maxBytes, this.label);

  final int maxBytes;
  final String label;

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        ThumbnailCacheMaxSize.mb500 => '500 MB',
        ThumbnailCacheMaxSize.gb1 => l10n.s.thumbCacheCap1GbDefault,
        ThumbnailCacheMaxSize.gb2 => '2 GB',
        ThumbnailCacheMaxSize.gb5 => '5 GB',
      };
}

/// Application preferences state managed by [AppPreferencesNotifier].
class AppPreferences {
  const AppPreferences({
    this.deleteBehavior = DeleteBehavior.moveToSwipeTrash,
    this.privacyCurtainEnabled = true,
    this.secureScreenEnabled = true,
    this.appLockEnabled = false,
    this.biometricEnabled = false,
    this.themePreset = AppThemePreset.iosDark,
    this.localeCode = 'system',
    this.autoPlayNext = false,
    this.defaultStartupTab = 1,
    this.autoPlayOnEnterFeed = false,
    this.portraitGesturePreset = GesturePreset.classicSwipe,
    this.landscapeGesturePreset = GesturePreset.douyinSelected,
    this.portraitAutoClearDelay = PortraitAutoClearDelay.sec3,
    this.autoHideFeedBottomBar = false,
    this.immersivePlaybackHideStatusBar = false,
    this.feedBottomBarWakeMode = FeedBottomBarWakeMode.backOnly,
    this.portraitAutoClearSeconds,
    this.autoResumeEnabled = true,
    this.autoResumeShowToast = true,
    this.autoResumeMinDurationMinutes = 3,
    this.showVideoResolutionBadge = false,
    this.showZoomResetButton = true,
    this.longPressSpeed = 2.0,
    this.edgeSpeedBarStyle = EdgeSpeedBarStyle.capsule,
    this.leftEdgeLongPressAction = EdgeLongPressAction.fixed2xLock,
    this.rightEdgeLongPressAction = EdgeLongPressAction.fixed2xLock,
    this.leftVerticalSwipeBrightness = false,
    this.rightVerticalSwipeVolume = false,
    this.portraitVideoFit = VideoFitMode.contain,
    this.landscapeVideoFit = VideoFitMode.contain,
    this.networkCacheStrategy = NetworkCacheStrategy.deepWatch,
    this.networkCacheRetention = NetworkCacheRetention.sevenDays,
    this.networkCacheMaxSize = NetworkCacheMaxSize.gb2,
    this.networkThumbnailPolicy = NetworkThumbnailPolicy.cachedOnly,
    this.preferRemoteSidecarThumbnails = true,
    this.remoteThumbnailFolderNames = kDefaultRemoteThumbnailFolders,
    this.thumbnailCacheMaxSize = ThumbnailCacheMaxSize.gb1,
    this.playerBufferPreset = PlayerBufferPreset.adaptiveAuto,
    this.feedPreloadMode = FeedPreloadMode.light,
    this.favoriteIconStyle = FavoriteIconStyle.heart,
    this.customFavoriteIconPath,
    this.tmdbApiKey = '',
    this.llmConfig = const LocalLlmConfig(),
    this.aiClassificationMode = AiClassificationMode.preferExisting,
    this.tagTaxonomy,
    this.localBrowseMode = LibraryBrowseMode.folder,
    this.networkBrowseMode = LibraryBrowseMode.grid2,
    this.lastLibraryScope = 'local',
    this.lastLocalFolderPath = '',
    this.lastNetworkFolderPath = '',
    this.networkFeedSettings = const NetworkFeedSettings(),
    this.hiddenFolderPaths = const [],
    this.appHiddenFolderKeys = const [],
    this.feedSourceMode = FeedSourceMode.all,
    this.feedSelectedSourceIds = const [],
    this.feedSelectedFolderPrefixes = const [],
    this.feedIntroDismissed = false,
    this.welcomeTrustDismissed = false,
    this.lastNasUploadSourceId = '',
    this.lastNasUploadDir = '',
    this.lastNasUploadConflictPolicy = UploadConflictPolicy.autoRename,
    this.ignoredUpdateVersion = '',
    this.lastUpdateCheckAtMs = 0,
    this.dailyDownloadDate = '',
    this.dailyDownloadCount = 0,
    this.iosDownloadSaveLocation = IosDownloadSaveLocation.ask,
    this.verifiedProLicense,
    this.proClockHighWaterSec = 0,
    this.proLicenseClockTampered = false,
    this.debugLoggingEnabled = false,
    this.debugLogMaxLines = AppDebugLogger.defaultMaxLines,
  });

  final DeleteBehavior deleteBehavior;
  final bool privacyCurtainEnabled;
  final bool secureScreenEnabled;
  final bool appLockEnabled;
  final bool biometricEnabled;
  final AppThemePreset themePreset;
  final String localeCode;

  /// When `true`, the feed advances to the next video after one finishes.
  final bool autoPlayNext;

  /// Default tab index on app launch (0 = Feed, 1 = Library, 2 = Browser, 3 = Settings).
  final int defaultStartupTab;

  /// When `true`, entering or switching to the Feed tab automatically starts playback.
  final bool autoPlayOnEnterFeed;
  final GesturePreset portraitGesturePreset;
  final GesturePreset landscapeGesturePreset;
  final PortraitAutoClearDelay portraitAutoClearDelay;
  final bool autoHideFeedBottomBar;
  /// When `true`, hides the top system status bar across Feed, standalone
  /// player (Library/Downloads/Stats), and browser video fullscreen.
  final bool immersivePlaybackHideStatusBar;
  final FeedBottomBarWakeMode feedBottomBarWakeMode;

  /// Optional custom portrait auto-clear delay in seconds.
  /// When non-null, overrides [portraitAutoClearDelay]: `<= 0` means never hide.
  final int? portraitAutoClearSeconds;

  /// Whether playback automatically jumps to the saved position.
  final bool autoResumeEnabled;

  /// Whether to show a transient snackbar with a "从头播放" action after resuming.
  final bool autoResumeShowToast;

  /// Minimum video duration (in minutes) required to trigger auto-resume. `0` = any.
  final int autoResumeMinDurationMinutes;

  /// Whether to briefly show the video resolution (e.g. `1920 x 1080`) at the
  /// top when playback starts or switches videos (auto-hides after 3 seconds).
  final bool showVideoResolutionBadge;

  /// Whether to display the floating reset button (`↻ 还原`) when zoomed in.
  final bool showZoomResetButton;

  Duration? get effectivePortraitAutoClearDuration {
    final custom = portraitAutoClearSeconds;
    if (custom != null) {
      return custom <= 0 ? null : Duration(seconds: custom);
    }
    return portraitAutoClearDelay.duration;
  }

  String get portraitAutoClearLabel {
    final d = effectivePortraitAutoClearDuration;
    return d == null ? '永不隐藏' : '${d.inSeconds} 秒';
  }
  final double longPressSpeed;
  final EdgeSpeedBarStyle edgeSpeedBarStyle;
  final EdgeLongPressAction leftEdgeLongPressAction;
  final EdgeLongPressAction rightEdgeLongPressAction;
  final bool leftVerticalSwipeBrightness;
  final bool rightVerticalSwipeVolume;
  final VideoFitMode portraitVideoFit;
  final VideoFitMode landscapeVideoFit;
  final NetworkCacheStrategy networkCacheStrategy;
  final NetworkCacheRetention networkCacheRetention;
  final NetworkCacheMaxSize networkCacheMaxSize;
  final NetworkThumbnailPolicy networkThumbnailPolicy;
  final bool preferRemoteSidecarThumbnails;
  final String remoteThumbnailFolderNames;
  final ThumbnailCacheMaxSize thumbnailCacheMaxSize;
  final PlayerBufferPreset playerBufferPreset;
  final FeedPreloadMode feedPreloadMode;
  final FavoriteIconStyle favoriteIconStyle;
  final String? customFavoriteIconPath;
  final String tmdbApiKey;
  final LocalLlmConfig llmConfig;
  final AiClassificationMode aiClassificationMode;
  final TagTaxonomy? tagTaxonomy;
  final LibraryBrowseMode localBrowseMode;
  final LibraryBrowseMode networkBrowseMode;

  /// Persisted active library scope (`'local'` or `'network'`).
  final String lastLibraryScope;

  /// Persisted last opened folder path inside Local Library.
  final String lastLocalFolderPath;

  /// Persisted last opened folder path inside Network Library.
  final String lastNetworkFolderPath;
  final NetworkFeedSettings networkFeedSettings;
  final List<String> hiddenFolderPaths;
  final List<String> appHiddenFolderKeys;
  final FeedSourceMode feedSourceMode;
  final List<String> feedSelectedSourceIds;

  /// Optional per-source folder filters formatted as `sourceId::folderRelPath`.
  /// When a source has one or more folder entries here, only videos inside
  /// those folders (or their subfolders) are included in the feed queue.
  final List<String> feedSelectedFolderPrefixes;

  /// Whether the user clicked "不再提示" on the first-visit Feed intro dialog.
  final bool feedIntroDismissed;

  /// Remembered NAS target source ID for local-to-NAS uploads.
  final String lastNasUploadSourceId;

  /// Remembered relative directory inside [lastNasUploadSourceId].
  final String lastNasUploadDir;

  /// Remembered file collision policy for local-to-NAS uploads.
  final UploadConflictPolicy lastNasUploadConflictPolicy;

  /// Tag/version string the user chose to ignore in the update prompt.
  final String ignoredUpdateVersion;

  /// Epoch milliseconds of the last background/manual update check attempt.
  final int lastUpdateCheckAtMs;

  final String dailyDownloadDate;
  final int dailyDownloadCount;
  final IosDownloadSaveLocation iosDownloadSaveLocation;
  final VerifiedProLicense? verifiedProLicense;
  final int proClockHighWaterSec;
  final bool proLicenseClockTampered;
  final bool welcomeTrustDismissed;

  /// When `true`, [AppDebugLogger] records detailed local logs to memory and
  /// rotating disk storage for troubleshooting. Defaults to `false`.
  final bool debugLoggingEnabled;

  /// Maximum number of log entries retained by [AppDebugLogger].
  final int debugLogMaxLines;

  /// Number of browser/stream downloads already started on [date] (defaults to today).
  int downloadsUsedOn([DateTime? date]) {
    final todayKey = formatDailyQuotaDateKey(date ?? DateTime.now());
    return dailyDownloadDate == todayKey ? dailyDownloadCount : 0;
  }

  TagTaxonomy get effectiveTagTaxonomy =>
      tagTaxonomy ?? TagTaxonomy.defaultPreset();

  bool isFolderHidden(String folderPath) {
    final target = normalizeHiddenFolderPath(folderPath).toLowerCase();
    if (target.isEmpty) return false;
    for (final path in hiddenFolderPaths) {
      if (normalizeHiddenFolderPath(path).toLowerCase() == target) {
        return true;
      }
    }
    return false;
  }

  bool isAppHiddenFolder(String folderKey) {
    final target = normalizeHiddenFolderPath(folderKey).toLowerCase();
    if (target.isEmpty) return false;
    for (final path in appHiddenFolderKeys) {
      if (normalizeHiddenFolderPath(path).toLowerCase() == target) {
        return true;
      }
    }
    return false;
  }

  AppPreferences copyWith({
    DeleteBehavior? deleteBehavior,
    bool? privacyCurtainEnabled,
    bool? secureScreenEnabled,
    bool? appLockEnabled,
    bool? biometricEnabled,
    AppThemePreset? themePreset,
    String? localeCode,
    bool? autoPlayNext,
    int? defaultStartupTab,
    bool? autoPlayOnEnterFeed,
    GesturePreset? portraitGesturePreset,
    GesturePreset? landscapeGesturePreset,
    PortraitAutoClearDelay? portraitAutoClearDelay,
    bool? autoHideFeedBottomBar,
    bool? immersivePlaybackHideStatusBar,
    FeedBottomBarWakeMode? feedBottomBarWakeMode,
    int? portraitAutoClearSeconds,
    bool clearPortraitAutoClearSeconds = false,
    bool? autoResumeEnabled,
    bool? autoResumeShowToast,
    int? autoResumeMinDurationMinutes,
    bool? showVideoResolutionBadge,
    bool? showZoomResetButton,
    double? longPressSpeed,
    EdgeSpeedBarStyle? edgeSpeedBarStyle,
    EdgeLongPressAction? leftEdgeLongPressAction,
    EdgeLongPressAction? rightEdgeLongPressAction,
    bool? leftVerticalSwipeBrightness,
    bool? rightVerticalSwipeVolume,
    VideoFitMode? portraitVideoFit,
    VideoFitMode? landscapeVideoFit,
    NetworkCacheStrategy? networkCacheStrategy,
    NetworkCacheRetention? networkCacheRetention,
    NetworkCacheMaxSize? networkCacheMaxSize,
    NetworkThumbnailPolicy? networkThumbnailPolicy,
    bool? preferRemoteSidecarThumbnails,
    String? remoteThumbnailFolderNames,
    ThumbnailCacheMaxSize? thumbnailCacheMaxSize,
    PlayerBufferPreset? playerBufferPreset,
    FeedPreloadMode? feedPreloadMode,
    FavoriteIconStyle? favoriteIconStyle,
    String? customFavoriteIconPath,
    bool clearCustomFavoriteIcon = false,
    String? tmdbApiKey,
    LocalLlmConfig? llmConfig,
    AiClassificationMode? aiClassificationMode,
    TagTaxonomy? tagTaxonomy,
    LibraryBrowseMode? localBrowseMode,
    LibraryBrowseMode? networkBrowseMode,
    String? lastLibraryScope,
    String? lastLocalFolderPath,
    String? lastNetworkFolderPath,
    NetworkFeedSettings? networkFeedSettings,
    List<String>? hiddenFolderPaths,
    List<String>? appHiddenFolderKeys,
    FeedSourceMode? feedSourceMode,
    List<String>? feedSelectedSourceIds,
    List<String>? feedSelectedFolderPrefixes,
    bool? feedIntroDismissed,
    bool? welcomeTrustDismissed,
    String? lastNasUploadSourceId,
    String? lastNasUploadDir,
    UploadConflictPolicy? lastNasUploadConflictPolicy,
    String? ignoredUpdateVersion,
    int? lastUpdateCheckAtMs,
    String? dailyDownloadDate,
    int? dailyDownloadCount,
    IosDownloadSaveLocation? iosDownloadSaveLocation,
    VerifiedProLicense? verifiedProLicense,
    bool clearVerifiedProLicense = false,
    int? proClockHighWaterSec,
    bool? proLicenseClockTampered,
    bool? debugLoggingEnabled,
    int? debugLogMaxLines,
  }) {
    return AppPreferences(
      deleteBehavior: deleteBehavior ?? this.deleteBehavior,
      privacyCurtainEnabled:
          privacyCurtainEnabled ?? this.privacyCurtainEnabled,
      secureScreenEnabled: secureScreenEnabled ?? this.secureScreenEnabled,
      appLockEnabled: appLockEnabled ?? this.appLockEnabled,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      themePreset: themePreset ?? this.themePreset,
      localeCode: localeCode ?? this.localeCode,
      autoPlayNext: autoPlayNext ?? this.autoPlayNext,
      defaultStartupTab: defaultStartupTab ?? this.defaultStartupTab,
      autoPlayOnEnterFeed: autoPlayOnEnterFeed ?? this.autoPlayOnEnterFeed,
      portraitGesturePreset:
          portraitGesturePreset ?? this.portraitGesturePreset,
      landscapeGesturePreset:
          landscapeGesturePreset ?? this.landscapeGesturePreset,
      portraitAutoClearDelay:
          portraitAutoClearDelay ?? this.portraitAutoClearDelay,
      autoHideFeedBottomBar:
          autoHideFeedBottomBar ?? this.autoHideFeedBottomBar,
      immersivePlaybackHideStatusBar:
          immersivePlaybackHideStatusBar ?? this.immersivePlaybackHideStatusBar,
      feedBottomBarWakeMode:
          feedBottomBarWakeMode ?? this.feedBottomBarWakeMode,
      portraitAutoClearSeconds: clearPortraitAutoClearSeconds
          ? null
          : (portraitAutoClearSeconds ?? this.portraitAutoClearSeconds),
      autoResumeEnabled: autoResumeEnabled ?? this.autoResumeEnabled,
      autoResumeShowToast: autoResumeShowToast ?? this.autoResumeShowToast,
      autoResumeMinDurationMinutes:
          autoResumeMinDurationMinutes ?? this.autoResumeMinDurationMinutes,
      showVideoResolutionBadge:
          showVideoResolutionBadge ?? this.showVideoResolutionBadge,
      showZoomResetButton: showZoomResetButton ?? this.showZoomResetButton,
      longPressSpeed: longPressSpeed ?? this.longPressSpeed,
      edgeSpeedBarStyle: edgeSpeedBarStyle ?? this.edgeSpeedBarStyle,
      leftEdgeLongPressAction:
          leftEdgeLongPressAction ?? this.leftEdgeLongPressAction,
      rightEdgeLongPressAction:
          rightEdgeLongPressAction ?? this.rightEdgeLongPressAction,
      leftVerticalSwipeBrightness:
          leftVerticalSwipeBrightness ?? this.leftVerticalSwipeBrightness,
      rightVerticalSwipeVolume:
          rightVerticalSwipeVolume ?? this.rightVerticalSwipeVolume,
      portraitVideoFit: portraitVideoFit ?? this.portraitVideoFit,
      landscapeVideoFit: landscapeVideoFit ?? this.landscapeVideoFit,
      networkCacheStrategy:
          networkCacheStrategy ?? this.networkCacheStrategy,
      networkCacheRetention:
          networkCacheRetention ?? this.networkCacheRetention,
      networkCacheMaxSize: networkCacheMaxSize ?? this.networkCacheMaxSize,
      networkThumbnailPolicy:
          networkThumbnailPolicy ?? this.networkThumbnailPolicy,
      preferRemoteSidecarThumbnails:
          preferRemoteSidecarThumbnails ?? this.preferRemoteSidecarThumbnails,
      remoteThumbnailFolderNames:
          remoteThumbnailFolderNames ?? this.remoteThumbnailFolderNames,
      thumbnailCacheMaxSize:
          thumbnailCacheMaxSize ?? this.thumbnailCacheMaxSize,
      playerBufferPreset: playerBufferPreset ?? this.playerBufferPreset,
      feedPreloadMode: feedPreloadMode ?? this.feedPreloadMode,
      favoriteIconStyle: favoriteIconStyle ?? this.favoriteIconStyle,
      customFavoriteIconPath: clearCustomFavoriteIcon
          ? null
          : (customFavoriteIconPath ?? this.customFavoriteIconPath),
      tmdbApiKey: tmdbApiKey ?? this.tmdbApiKey,
      llmConfig: llmConfig ?? this.llmConfig,
      aiClassificationMode: aiClassificationMode ?? this.aiClassificationMode,
      tagTaxonomy: tagTaxonomy ?? this.tagTaxonomy,
      localBrowseMode: localBrowseMode ?? this.localBrowseMode,
      networkBrowseMode: networkBrowseMode ?? this.networkBrowseMode,
      lastLibraryScope: lastLibraryScope ?? this.lastLibraryScope,
      lastLocalFolderPath: lastLocalFolderPath ?? this.lastLocalFolderPath,
      lastNetworkFolderPath:
          lastNetworkFolderPath ?? this.lastNetworkFolderPath,
      networkFeedSettings: networkFeedSettings ?? this.networkFeedSettings,
      hiddenFolderPaths: hiddenFolderPaths ?? this.hiddenFolderPaths,
      appHiddenFolderKeys: appHiddenFolderKeys ?? this.appHiddenFolderKeys,
      feedSourceMode: feedSourceMode ?? this.feedSourceMode,
      feedSelectedSourceIds:
          feedSelectedSourceIds ?? this.feedSelectedSourceIds,
      feedSelectedFolderPrefixes:
          feedSelectedFolderPrefixes ?? this.feedSelectedFolderPrefixes,
      feedIntroDismissed: feedIntroDismissed ?? this.feedIntroDismissed,
      welcomeTrustDismissed:
          welcomeTrustDismissed ?? this.welcomeTrustDismissed,
      lastNasUploadSourceId:
          lastNasUploadSourceId ?? this.lastNasUploadSourceId,
      lastNasUploadDir: lastNasUploadDir ?? this.lastNasUploadDir,
      lastNasUploadConflictPolicy:
          lastNasUploadConflictPolicy ?? this.lastNasUploadConflictPolicy,
      ignoredUpdateVersion: ignoredUpdateVersion ?? this.ignoredUpdateVersion,
      lastUpdateCheckAtMs: lastUpdateCheckAtMs ?? this.lastUpdateCheckAtMs,
      dailyDownloadDate: dailyDownloadDate ?? this.dailyDownloadDate,
      dailyDownloadCount: dailyDownloadCount ?? this.dailyDownloadCount,
      iosDownloadSaveLocation:
          iosDownloadSaveLocation ?? this.iosDownloadSaveLocation,
      verifiedProLicense: clearVerifiedProLicense
          ? null
          : (verifiedProLicense ?? this.verifiedProLicense),
      proClockHighWaterSec: proClockHighWaterSec ?? this.proClockHighWaterSec,
      proLicenseClockTampered:
          proLicenseClockTampered ?? this.proLicenseClockTampered,
      debugLoggingEnabled: debugLoggingEnabled ?? this.debugLoggingEnabled,
      debugLogMaxLines: debugLogMaxLines ?? this.debugLogMaxLines,
    );
  }
}

final initialAppPreferencesProvider = Provider<AppPreferences?>((ref) => null);

/// Reads persisted preferences from [CredentialVault] before `runApp` so
/// theme, locale, and app lock state are active on the very first frame.
Future<AppPreferences> loadPersistedAppPreferences(
  CredentialVault vault,
) async {
  var prefs = const AppPreferences();
  try {
    final savedTheme = await vault.readAppPref('theme_preset');
    final savedLocale = await vault.readAppPref('locale_code');
    final savedDeleteBehavior = await vault.readAppPref('delete_behavior');
    final savedAutoPlay = await vault.readAppPref('auto_play_next');
    final savedStartupTab = await vault.readAppPref('default_startup_tab');
    final savedAutoPlayEnter =
        await vault.readAppPref('auto_play_on_enter_feed');
    final savedCurtain = await vault.readAppPref('privacy_curtain_enabled');
    final savedSecure = await vault.readAppPref('secure_screen_enabled');
    final savedAppLock = await vault.readAppPref('app_lock_enabled');
    final savedBiometric = await vault.readAppPref('biometric_enabled');
    final savedPortraitGesture = await vault.readAppPref('portrait_gesture');
    final savedLandscapeGesture = await vault.readAppPref('landscape_gesture');
    final savedAutoClearDelay =
        await vault.readAppPref('portrait_auto_clear_delay');
    final savedAutoHideFeedBottomBar =
        await vault.readAppPref('auto_hide_feed_bottom_bar');
    final savedImmersiveHideStatusBar =
        await vault.readAppPref('immersive_playback_hide_status_bar');
    final savedFeedBottomBarWakeMode =
        await vault.readAppPref('feed_bottom_bar_wake_mode');
    final savedAutoClearSeconds =
        await vault.readAppPref('portrait_auto_clear_seconds');
    final savedAutoResumeEnabled =
        await vault.readAppPref('auto_resume_enabled');
    final savedAutoResumeShowToast =
        await vault.readAppPref('auto_resume_show_toast');
    final savedAutoResumeMinMinutes =
        await vault.readAppPref('auto_resume_min_duration_minutes');
    final savedShowResolutionBadge =
        await vault.readAppPref('show_video_resolution_badge');
    final savedShowZoomResetButton =
        await vault.readAppPref('show_zoom_reset_button');
    final savedLongPressSpeed = await vault.readAppPref('long_press_speed');
    final savedEdgeSpeedBarStyle =
        await vault.readAppPref('edge_speed_bar_style');
    final savedLeftEdgeAction =
        await vault.readAppPref('left_edge_long_press_action');
    final savedLeftSwipeBrightness =
        await vault.readAppPref('left_vertical_swipe_brightness');
    final savedRightSwipeVolume =
        await vault.readAppPref('right_vertical_swipe_volume');
    final savedRightEdgeAction =
        await vault.readAppPref('right_edge_long_press_action');
    final savedPortraitFit = await vault.readAppPref('portrait_video_fit');
    final savedLandscapeFit = await vault.readAppPref('landscape_video_fit');
    final savedCacheStrategy =
        await vault.readAppPref('network_cache_strategy');
    final savedCacheRetention =
        await vault.readAppPref('network_cache_retention');
    final savedCacheMaxSize = await vault.readAppPref('network_cache_max_size');
    final savedNetworkThumbPolicy =
        await vault.readAppPref('network_thumbnail_policy');
    final savedPreferRemoteSidecar =
        await vault.readAppPref('prefer_remote_sidecar_thumbnails');
    final savedRemoteThumbFolders =
        await vault.readAppPref('remote_thumbnail_folder_names');
    final savedThumbCacheMaxSize =
        await vault.readAppPref('thumbnail_cache_max_size');
    final savedPlayerBufferPreset =
        await vault.readAppPref('player_buffer_preset');
    final savedFeedPreloadMode =
        await vault.readAppPref('feed_preload_mode');
    final savedFavStyle = await vault.readAppPref('favorite_icon_style');
    final savedCustomFavPath =
        await vault.readAppPref('custom_favorite_icon_path');
    final savedLlmBaseUrl = await vault.readAppPref('llm_base_url');
    final savedLlmModel = await vault.readAppPref('llm_model_name');
    final savedLlmApiKey = await vault.readAppPref('llm_api_key');
    final savedTmdbApiKey = await vault.readAppPref('tmdb_api_key');
    final savedAiMode = await vault.readAppPref('ai_classification_mode');
    final savedTaxonomyJson = await vault.readAppPref('tag_taxonomy_json');
    final savedLocalBrowse = await vault.readAppPref('local_browse_mode');
    final savedNetworkBrowse = await vault.readAppPref('network_browse_mode');
    final savedLastLibraryScope =
        await vault.readAppPref('last_library_scope');
    final savedLastLocalFolderPath =
        await vault.readAppPref('last_local_folder_path');
    final savedLastNetworkFolderPath =
        await vault.readAppPref('last_network_folder_path');
    final savedFeedSettings = await vault.readAppPref('network_feed_settings');
    final savedHiddenFolders = await vault.readAppPref('hidden_folder_paths');
    final savedAppHiddenFolders =
        await vault.readAppPref('app_hidden_folder_keys');
    final savedFeedSourceMode = await vault.readAppPref('feed_source_mode');
    final savedFeedSourceIds =
        await vault.readAppPref('feed_selected_source_ids');
    final savedFeedFolders =
        await vault.readAppPref('feed_selected_folder_prefixes');
    final savedFeedIntroDismissed =
        await vault.readAppPref('feed_intro_dismissed');
    final savedLastNasUploadSourceId =
        await vault.readAppPref('last_nas_upload_source_id');
    final savedLastNasUploadDir =
        await vault.readAppPref('last_nas_upload_dir');
    final savedLastNasUploadConflict =
        await vault.readAppPref('last_nas_upload_conflict_policy');
    final savedIgnoredUpdateVersion =
        await vault.readAppPref('ignored_update_version');
    final savedLastUpdateCheckAtMs =
        await vault.readAppPref('last_update_check_at_ms');
    final savedDailyDownloadDate =
        await vault.readAppPref('daily_download_date');
    final savedDailyDownloadCount =
        await vault.readAppPref('daily_download_count');
    final savedIosDownloadLocation =
        await vault.readAppPref('ios_download_save_location');
    final savedLicenseKey = await vault.readAppPref('pro_license_key');
    final savedClockHighWater =
        await vault.readAppPref('pro_clock_high_water_sec');
    final savedWelcomeTrustDismissed =
        await vault.readAppPref('welcome_trust_dismissed');
    final savedDebugLoggingEnabled =
        await vault.readAppPref('debug_logging_enabled');
    final savedDebugLogMaxLines =
        await vault.readAppPref('debug_log_max_lines');
    final loadedHighWater = int.tryParse(savedClockHighWater ?? '') ?? 0;
    final nowSec = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
    final rawVerifiedLicense = (savedLicenseKey != null &&
            savedLicenseKey.trim().isNotEmpty)
        ? await ProLicenseVerifier.verify(savedLicenseKey)
        : null;
    final isTermLicense =
        rawVerifiedLicense != null && !rawVerifiedLicense.isLifetime;
    final clockTampered = isTermLicense &&
        ProLicenseClockGuard.isClockRolledBack(
          nowSec: nowSec,
          highWaterSec: loadedHighWater,
        );
    final verifiedLicense = clockTampered ? null : rawVerifiedLicense;
    final nextHighWater = clockTampered
        ? loadedHighWater
        : ProLicenseClockGuard.nextHighWaterSec(
            nowSec: nowSec,
            currentHighWaterSec: loadedHighWater,
          );
    if (!clockTampered && nextHighWater > loadedHighWater) {
      await vault.saveAppPref(
        'pro_clock_high_water_sec',
        nextHighWater.toString(),
      );
    }
    final hasPin = await vault.hasPin();

    List<String> parseStringList(String? raw) {
      if (raw == null || raw.trim().isEmpty) return const [];
      try {
        final decoded = jsonDecode(raw);
        if (decoded is! List) return const [];
        return List<String>.unmodifiable(
          decoded
              .map((e) => e.toString().trim())
              .where((e) => e.isNotEmpty),
        );
      } catch (_) {
        return const [];
      }
    }

    AppThemePreset? parsedTheme;
    if (savedTheme != null) {
      parsedTheme = AppThemePreset.values
          .where((t) => t.name == savedTheme)
          .firstOrNull;
    }

    GesturePreset? parseGesture(String? raw) {
      if (raw == null) return null;
      return GesturePreset.values.where((g) => g.name == raw).firstOrNull;
    }

    VideoFitMode? parseFit(String? raw) {
      if (raw == null) return null;
      return VideoFitMode.values.where((f) => f.name == raw).firstOrNull;
    }

    final parsedLongPressSpeed = double.tryParse(savedLongPressSpeed ?? '');
    final parsedStartupTab = int.tryParse(savedStartupTab ?? '');

    final appLockEnabled =
        hasPin && (savedAppLock == null || savedAppLock == 'true');

    var loadedHiddenFolders = parseStringList(savedHiddenFolders);
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      // Remove stale Android paths (e.g. /storage/emulated/0/相册) left by
      // earlier simulated-success builds.
      final filtered = loadedHiddenFolders
          .where((p) => !p.startsWith('/storage/emulated/'))
          .toList(growable: false);
      if (filtered.length != loadedHiddenFolders.length) {
        loadedHiddenFolders = filtered;
        unawaited(
          vault.saveAppPref('hidden_folder_paths', jsonEncode(filtered)),
        );
      }
    }

    prefs = prefs.copyWith(
      deleteBehavior: DeleteBehavior.values
              .where((d) => d.name == savedDeleteBehavior)
              .firstOrNull ??
          prefs.deleteBehavior,
      themePreset: parsedTheme ?? prefs.themePreset,
      localeCode: (savedLocale != null && savedLocale.isNotEmpty)
          ? savedLocale
          : prefs.localeCode,
      autoPlayNext: savedAutoPlay != null
          ? savedAutoPlay == 'true'
          : prefs.autoPlayNext,
      defaultStartupTab: parsedStartupTab != null
          ? parsedStartupTab.clamp(0, 3)
          : prefs.defaultStartupTab,
      autoPlayOnEnterFeed: savedAutoPlayEnter != null
          ? savedAutoPlayEnter == 'true'
          : prefs.autoPlayOnEnterFeed,
      privacyCurtainEnabled: savedCurtain != null
          ? savedCurtain == 'true'
          : prefs.privacyCurtainEnabled,
      secureScreenEnabled: savedSecure != null
          ? savedSecure == 'true'
          : prefs.secureScreenEnabled,
      appLockEnabled: appLockEnabled,
      biometricEnabled: savedBiometric != null
          ? savedBiometric == 'true'
          : prefs.biometricEnabled,
      portraitGesturePreset:
          parseGesture(savedPortraitGesture) ?? prefs.portraitGesturePreset,
      landscapeGesturePreset:
          parseGesture(savedLandscapeGesture) ?? prefs.landscapeGesturePreset,
      portraitAutoClearDelay: PortraitAutoClearDelay.values
              .where((d) => d.name == savedAutoClearDelay)
              .firstOrNull ??
          prefs.portraitAutoClearDelay,
      autoHideFeedBottomBar: savedAutoHideFeedBottomBar != null
          ? savedAutoHideFeedBottomBar == 'true'
          : prefs.autoHideFeedBottomBar,
      immersivePlaybackHideStatusBar: savedImmersiveHideStatusBar != null
          ? savedImmersiveHideStatusBar == 'true'
          : prefs.immersivePlaybackHideStatusBar,
      feedBottomBarWakeMode: FeedBottomBarWakeMode.values
              .where((m) => m.name == savedFeedBottomBarWakeMode)
              .firstOrNull ??
          prefs.feedBottomBarWakeMode,
      portraitAutoClearSeconds: savedAutoClearSeconds != null
          ? int.tryParse(savedAutoClearSeconds)?.clamp(0, 600)
          : prefs.portraitAutoClearSeconds,
      autoResumeEnabled: savedAutoResumeEnabled != null
          ? savedAutoResumeEnabled == 'true'
          : prefs.autoResumeEnabled,
      autoResumeShowToast: savedAutoResumeShowToast != null
          ? savedAutoResumeShowToast == 'true'
          : prefs.autoResumeShowToast,
      autoResumeMinDurationMinutes: savedAutoResumeMinMinutes != null
          ? (int.tryParse(savedAutoResumeMinMinutes) ??
                  prefs.autoResumeMinDurationMinutes)
              .clamp(0, 999)
          : prefs.autoResumeMinDurationMinutes,
      showVideoResolutionBadge: savedShowResolutionBadge != null
          ? savedShowResolutionBadge == 'true'
          : prefs.showVideoResolutionBadge,
      showZoomResetButton: savedShowZoomResetButton != null
          ? savedShowZoomResetButton == 'true'
          : prefs.showZoomResetButton,
      longPressSpeed:
          (parsedLongPressSpeed != null && parsedLongPressSpeed >= 1.25)
              ? parsedLongPressSpeed
              : prefs.longPressSpeed,
      edgeSpeedBarStyle: EdgeSpeedBarStyle.values
              .where((e) => e.name == savedEdgeSpeedBarStyle)
              .firstOrNull ??
          prefs.edgeSpeedBarStyle,
      leftEdgeLongPressAction: EdgeLongPressAction.values
              .where((e) => e.name == savedLeftEdgeAction)
              .firstOrNull ??
          prefs.leftEdgeLongPressAction,
      rightEdgeLongPressAction: EdgeLongPressAction.values
              .where((e) => e.name == savedRightEdgeAction)
              .firstOrNull ??
          prefs.rightEdgeLongPressAction,
      leftVerticalSwipeBrightness: savedLeftSwipeBrightness != null
          ? savedLeftSwipeBrightness == 'true'
          : prefs.leftVerticalSwipeBrightness,
      rightVerticalSwipeVolume: savedRightSwipeVolume != null
          ? savedRightSwipeVolume == 'true'
          : prefs.rightVerticalSwipeVolume,
      portraitVideoFit: parseFit(savedPortraitFit) ?? prefs.portraitVideoFit,
      landscapeVideoFit:
          parseFit(savedLandscapeFit) ?? prefs.landscapeVideoFit,
      networkCacheStrategy: NetworkCacheStrategy.values
              .where((e) => e.name == savedCacheStrategy)
              .firstOrNull ??
          prefs.networkCacheStrategy,
      networkCacheRetention: NetworkCacheRetention.values
              .where((e) => e.name == savedCacheRetention)
              .firstOrNull ??
          prefs.networkCacheRetention,
      networkCacheMaxSize: NetworkCacheMaxSize.values
              .where((e) => e.name == savedCacheMaxSize)
              .firstOrNull ??
          prefs.networkCacheMaxSize,
      networkThumbnailPolicy: NetworkThumbnailPolicy.values
              .where((e) => e.name == savedNetworkThumbPolicy)
              .firstOrNull ??
          prefs.networkThumbnailPolicy,
      preferRemoteSidecarThumbnails: savedPreferRemoteSidecar != null
          ? savedPreferRemoteSidecar == 'true'
          : prefs.preferRemoteSidecarThumbnails,
      remoteThumbnailFolderNames:
          (savedRemoteThumbFolders != null &&
                  savedRemoteThumbFolders.trim().isNotEmpty)
              ? savedRemoteThumbFolders
              : prefs.remoteThumbnailFolderNames,
      thumbnailCacheMaxSize: ThumbnailCacheMaxSize.values
              .where((e) => e.name == savedThumbCacheMaxSize)
              .firstOrNull ??
          prefs.thumbnailCacheMaxSize,
      playerBufferPreset: PlayerBufferPreset.values
              .where((e) => e.name == savedPlayerBufferPreset)
              .firstOrNull ??
          prefs.playerBufferPreset,
      feedPreloadMode: FeedPreloadMode.values
              .where((e) => e.name == savedFeedPreloadMode)
              .firstOrNull ??
          prefs.feedPreloadMode,
      iosDownloadSaveLocation: IosDownloadSaveLocation.values
              .where((e) => e.name == savedIosDownloadLocation)
              .firstOrNull ??
          prefs.iosDownloadSaveLocation,
      favoriteIconStyle: FavoriteIconStyle.values
              .where((e) => e.name == savedFavStyle)
              .firstOrNull ??
          prefs.favoriteIconStyle,
      customFavoriteIconPath:
          (savedCustomFavPath != null && savedCustomFavPath.isNotEmpty)
              ? savedCustomFavPath
              : null,
      tmdbApiKey: savedTmdbApiKey ?? prefs.tmdbApiKey,
      llmConfig: LocalLlmConfig(
        baseUrl: (savedLlmBaseUrl != null && savedLlmBaseUrl.isNotEmpty)
            ? savedLlmBaseUrl
            : prefs.llmConfig.baseUrl,
        modelName: (savedLlmModel != null && savedLlmModel.isNotEmpty)
            ? savedLlmModel
            : prefs.llmConfig.modelName,
        apiKey: savedLlmApiKey ?? prefs.llmConfig.apiKey,
      ),
      aiClassificationMode: AiClassificationMode.values
              .where((e) => e.name == savedAiMode)
              .firstOrNull ??
          prefs.aiClassificationMode,
      tagTaxonomy: TagTaxonomy.fromJsonString(savedTaxonomyJson),
      localBrowseMode: LibraryBrowseMode.values
              .where((e) => e.name == savedLocalBrowse)
              .firstOrNull ??
          prefs.localBrowseMode,
      networkBrowseMode: LibraryBrowseMode.values
              .where((e) => e.name == savedNetworkBrowse)
              .firstOrNull ??
          prefs.networkBrowseMode,
      lastLibraryScope: savedLastLibraryScope == 'network' ? 'network' : 'local',
      lastLocalFolderPath: savedLastLocalFolderPath ?? prefs.lastLocalFolderPath,
      lastNetworkFolderPath:
          savedLastNetworkFolderPath ?? prefs.lastNetworkFolderPath,
      networkFeedSettings:
          NetworkFeedSettings.fromJsonString(savedFeedSettings),
      hiddenFolderPaths: loadedHiddenFolders,
      appHiddenFolderKeys: parseStringList(savedAppHiddenFolders),
      feedSourceMode: FeedSourceMode.values
              .where((e) => e.name == savedFeedSourceMode)
              .firstOrNull ??
          prefs.feedSourceMode,
      feedSelectedSourceIds: parseStringList(savedFeedSourceIds),
      feedSelectedFolderPrefixes: parseStringList(savedFeedFolders),
      feedIntroDismissed: savedFeedIntroDismissed == 'true',
      welcomeTrustDismissed: savedWelcomeTrustDismissed == 'true',
      lastNasUploadSourceId: savedLastNasUploadSourceId ?? '',
      lastNasUploadDir: savedLastNasUploadDir ?? '',
      lastNasUploadConflictPolicy: UploadConflictPolicy.values.firstWhere(
        (e) => e.name == savedLastNasUploadConflict,
        orElse: () => UploadConflictPolicy.autoRename,
      ),
      ignoredUpdateVersion: savedIgnoredUpdateVersion ?? '',
      lastUpdateCheckAtMs: int.tryParse(savedLastUpdateCheckAtMs ?? '') ?? 0,
      dailyDownloadDate: savedDailyDownloadDate ?? '',
      dailyDownloadCount: int.tryParse(savedDailyDownloadCount ?? '') ?? 0,
      verifiedProLicense: verifiedLicense,
      proClockHighWaterSec: nextHighWater,
      proLicenseClockTampered: clockTampered,
      debugLoggingEnabled: savedDebugLoggingEnabled == 'true',
      debugLogMaxLines: int.tryParse(savedDebugLogMaxLines ?? '') ??
          AppDebugLogger.defaultMaxLines,
    );
  } catch (_) {
    // Safe no-op in headless widget tests without keystore channels.
  }
  return prefs;
}

class AppPreferencesNotifier extends Notifier<AppPreferences> {
  bool _hydrated = false;

  @override
  AppPreferences build() {
    final initial = ref.read(initialAppPreferencesProvider);
    if (initial != null) {
      _hydrated = true;
      return initial;
    }
    if (!_hydrated) {
      _hydrated = true;
      unawaited(_hydratePersisted());
    }
    return const AppPreferences();
  }

  Future<void> _hydratePersisted() async {
    final loaded = await loadPersistedAppPreferences(
      ref.read(credentialVaultProvider),
    );
    state = loaded;
  }

  Future<void> _savePref(String key, String value) async {
    try {
      await ref.read(credentialVaultProvider).saveAppPref(key, value);
    } catch (_) {}
  }

  void setDeleteBehavior(DeleteBehavior behavior) {
    state = state.copyWith(deleteBehavior: behavior);
    unawaited(_savePref('delete_behavior', behavior.name));
  }

  void setPrivacyCurtainEnabled(bool enabled) {
    state = state.copyWith(privacyCurtainEnabled: enabled);
    unawaited(_savePref('privacy_curtain_enabled', enabled.toString()));
  }

  void setSecureScreenEnabled(bool enabled) {
    state = state.copyWith(secureScreenEnabled: enabled);
    ref.read(privacyGuardProvider).setSecureScreen(enabled);
    unawaited(_savePref('secure_screen_enabled', enabled.toString()));
  }

  void setAppLockEnabled(bool enabled) {
    state = state.copyWith(appLockEnabled: enabled);
    unawaited(_savePref('app_lock_enabled', enabled.toString()));
  }

  void setBiometricEnabled(bool enabled) {
    state = state.copyWith(biometricEnabled: enabled);
    unawaited(_savePref('biometric_enabled', enabled.toString()));
  }

  void setThemePreset(AppThemePreset preset) {
    state = state.copyWith(themePreset: preset);
    unawaited(_savePref('theme_preset', preset.name));
  }

  void setAutoPlayNext(bool enabled) {
    state = state.copyWith(autoPlayNext: enabled);
    unawaited(_savePref('auto_play_next', enabled.toString()));
  }

  void setDefaultStartupTab(int tabIndex) {
    final clamped = tabIndex.clamp(0, 3);
    state = state.copyWith(defaultStartupTab: clamped);
    unawaited(_savePref('default_startup_tab', clamped.toString()));
  }

  void setAutoPlayOnEnterFeed(bool enabled) {
    state = state.copyWith(autoPlayOnEnterFeed: enabled);
    unawaited(_savePref('auto_play_on_enter_feed', enabled.toString()));
  }

  void setLocaleCode(String localeCode) {
    state = state.copyWith(localeCode: localeCode);
    unawaited(_savePref('locale_code', localeCode));
  }

  void setPortraitGesturePreset(GesturePreset preset) {
    state = state.copyWith(portraitGesturePreset: preset);
    unawaited(_savePref('portrait_gesture', preset.name));
  }

  void setLandscapeGesturePreset(GesturePreset preset) {
    state = state.copyWith(landscapeGesturePreset: preset);
    unawaited(_savePref('landscape_gesture', preset.name));
  }

  void setPortraitAutoClearDelay(PortraitAutoClearDelay delay) {
    state = state.copyWith(
      portraitAutoClearDelay: delay,
      clearPortraitAutoClearSeconds: true,
    );
    unawaited(_savePref('portrait_auto_clear_delay', delay.name));
    unawaited(_savePref('portrait_auto_clear_seconds', ''));
  }

  void setAutoHideFeedBottomBar(bool enabled) {
    state = state.copyWith(autoHideFeedBottomBar: enabled);
    unawaited(
      _savePref('auto_hide_feed_bottom_bar', enabled ? 'true' : 'false'),
    );
  }

  void setImmersivePlaybackHideStatusBar(bool enabled) {
    state = state.copyWith(immersivePlaybackHideStatusBar: enabled);
    unawaited(
      _savePref(
        'immersive_playback_hide_status_bar',
        enabled ? 'true' : 'false',
      ),
    );
  }

  void setFeedBottomBarWakeMode(FeedBottomBarWakeMode mode) {
    state = state.copyWith(feedBottomBarWakeMode: mode);
    unawaited(_savePref('feed_bottom_bar_wake_mode', mode.name));
  }

  void setPortraitAutoClearSeconds(int seconds) {
    final clamped = seconds.clamp(0, 600);
    final legacy = switch (clamped) {
      0 => PortraitAutoClearDelay.never,
      1 => PortraitAutoClearDelay.sec1,
      3 => PortraitAutoClearDelay.sec3,
      5 => PortraitAutoClearDelay.sec5,
      10 => PortraitAutoClearDelay.sec10,
      _ => PortraitAutoClearDelay.sec3,
    };
    state = state.copyWith(
      portraitAutoClearDelay: legacy,
      portraitAutoClearSeconds: clamped,
    );
    unawaited(_savePref('portrait_auto_clear_seconds', clamped.toString()));
    unawaited(_savePref('portrait_auto_clear_delay', legacy.name));
  }

  void setAutoResumeEnabled(bool enabled) {
    state = state.copyWith(autoResumeEnabled: enabled);
    unawaited(_savePref('auto_resume_enabled', enabled.toString()));
  }

  void setAutoResumeShowToast(bool show) {
    state = state.copyWith(autoResumeShowToast: show);
    unawaited(_savePref('auto_resume_show_toast', show.toString()));
  }

  void setAutoResumeMinDurationMinutes(int minutes) {
    final clamped = minutes.clamp(0, 999);
    state = state.copyWith(autoResumeMinDurationMinutes: clamped);
    unawaited(_savePref('auto_resume_min_duration_minutes', clamped.toString()));
  }

  void setShowVideoResolutionBadge(bool show) {
    state = state.copyWith(showVideoResolutionBadge: show);
    unawaited(_savePref('show_video_resolution_badge', show.toString()));
  }

  void setShowZoomResetButton(bool show) {
    state = state.copyWith(showZoomResetButton: show);
    unawaited(_savePref('show_zoom_reset_button', show.toString()));
  }

  void setLongPressSpeed(double speed) {
    state = state.copyWith(longPressSpeed: speed);
    unawaited(_savePref('long_press_speed', speed.toString()));
  }

  void setEdgeSpeedBarStyle(EdgeSpeedBarStyle style) {
    state = state.copyWith(edgeSpeedBarStyle: style);
    unawaited(_savePref('edge_speed_bar_style', style.name));
  }

  void setLeftEdgeLongPressAction(EdgeLongPressAction action) {
    state = state.copyWith(leftEdgeLongPressAction: action);
    unawaited(_savePref('left_edge_long_press_action', action.name));
  }

  void setRightEdgeLongPressAction(EdgeLongPressAction action) {
    state = state.copyWith(rightEdgeLongPressAction: action);
    unawaited(_savePref('right_edge_long_press_action', action.name));
  }

  void setLeftVerticalSwipeBrightness(bool enabled) {
    state = state.copyWith(leftVerticalSwipeBrightness: enabled);
    unawaited(
      _savePref('left_vertical_swipe_brightness', enabled ? 'true' : 'false'),
    );
  }

  void setRightVerticalSwipeVolume(bool enabled) {
    state = state.copyWith(rightVerticalSwipeVolume: enabled);
    unawaited(
      _savePref('right_vertical_swipe_volume', enabled ? 'true' : 'false'),
    );
  }

  void setPortraitVideoFit(VideoFitMode mode) {
    state = state.copyWith(portraitVideoFit: mode);
    unawaited(_savePref('portrait_video_fit', mode.name));
  }

  void setLandscapeVideoFit(VideoFitMode mode) {
    state = state.copyWith(landscapeVideoFit: mode);
    unawaited(_savePref('landscape_video_fit', mode.name));
  }

  void setNetworkCacheStrategy(NetworkCacheStrategy strategy) {
    state = state.copyWith(networkCacheStrategy: strategy);
    unawaited(_savePref('network_cache_strategy', strategy.name));
  }

  void setNetworkCacheRetention(NetworkCacheRetention retention) {
    state = state.copyWith(networkCacheRetention: retention);
    unawaited(_savePref('network_cache_retention', retention.name));
  }

  void setNetworkCacheMaxSize(NetworkCacheMaxSize maxSize) {
    state = state.copyWith(networkCacheMaxSize: maxSize);
    unawaited(_savePref('network_cache_max_size', maxSize.name));
  }

  void setNetworkThumbnailPolicy(NetworkThumbnailPolicy policy) {
    state = state.copyWith(networkThumbnailPolicy: policy);
    unawaited(_savePref('network_thumbnail_policy', policy.name));
  }

  void setPreferRemoteSidecarThumbnails(bool enabled) {
    state = state.copyWith(preferRemoteSidecarThumbnails: enabled);
    unawaited(
      _savePref('prefer_remote_sidecar_thumbnails', enabled ? 'true' : 'false'),
    );
  }

  void setRemoteThumbnailFolderNames(String raw) {
    final normalized =
        raw.trim().isEmpty ? kDefaultRemoteThumbnailFolders : raw.trim();
    state = state.copyWith(remoteThumbnailFolderNames: normalized);
    unawaited(_savePref('remote_thumbnail_folder_names', normalized));
  }

  void setThumbnailCacheMaxSize(ThumbnailCacheMaxSize maxSize) {
    state = state.copyWith(thumbnailCacheMaxSize: maxSize);
    unawaited(_savePref('thumbnail_cache_max_size', maxSize.name));
  }

  void setPlayerBufferPreset(PlayerBufferPreset preset) {
    state = state.copyWith(playerBufferPreset: preset);
    unawaited(_savePref('player_buffer_preset', preset.name));
  }

  void setFeedPreloadMode(FeedPreloadMode mode) {
    state = state.copyWith(feedPreloadMode: mode);
    unawaited(_savePref('feed_preload_mode', mode.name));
  }

  void setIosDownloadSaveLocation(IosDownloadSaveLocation location) {
    state = state.copyWith(iosDownloadSaveLocation: location);
    unawaited(_savePref('ios_download_save_location', location.name));
  }

  void setFavoriteIconStyle(FavoriteIconStyle style) {
    state = state.copyWith(favoriteIconStyle: style);
    unawaited(_savePref('favorite_icon_style', style.name));
  }

  void setCustomFavoriteIconPath(String? path) {
    if (path == null || path.isEmpty) {
      state = state.copyWith(clearCustomFavoriteIcon: true);
      unawaited(_savePref('custom_favorite_icon_path', ''));
    } else {
      state = state.copyWith(
        favoriteIconStyle: FavoriteIconStyle.custom,
        customFavoriteIconPath: path,
      );
      unawaited(_savePref('favorite_icon_style', FavoriteIconStyle.custom.name));
      unawaited(_savePref('custom_favorite_icon_path', path));
    }
  }

  void updateLlmConfig(LocalLlmConfig config) {
    state = state.copyWith(llmConfig: config);
    unawaited(_savePref('llm_base_url', config.baseUrl));
    unawaited(_savePref('llm_model_name', config.modelName));
    unawaited(_savePref('llm_api_key', config.apiKey));
  }

  void setTmdbApiKey(String apiKey) {
    final trimmed = apiKey.trim();
    state = state.copyWith(tmdbApiKey: trimmed);
    unawaited(_savePref('tmdb_api_key', trimmed));
  }

  void setAiClassificationMode(AiClassificationMode mode) {
    state = state.copyWith(aiClassificationMode: mode);
    unawaited(_savePref('ai_classification_mode', mode.name));
  }

  void setLibraryBrowseMode({
    required bool isLocal,
    required LibraryBrowseMode mode,
  }) {
    if (isLocal) {
      state = state.copyWith(localBrowseMode: mode);
      unawaited(_savePref('local_browse_mode', mode.name));
    } else {
      state = state.copyWith(networkBrowseMode: mode);
      unawaited(_savePref('network_browse_mode', mode.name));
    }
  }

  void setLastLibraryScope(String scope) {
    final normalized = scope == 'network' ? 'network' : 'local';
    state = state.copyWith(lastLibraryScope: normalized);
    unawaited(_savePref('last_library_scope', normalized));
  }

  void setLastLibraryFolderPath(String scope, String path) {
    if (scope == 'network') {
      state = state.copyWith(lastNetworkFolderPath: path);
      unawaited(_savePref('last_network_folder_path', path));
    } else {
      state = state.copyWith(lastLocalFolderPath: path);
      unawaited(_savePref('last_local_folder_path', path));
    }
  }

  void updateTagTaxonomy(TagTaxonomy taxonomy) {
    state = state.copyWith(tagTaxonomy: taxonomy);
    unawaited(_savePref('tag_taxonomy_json', taxonomy.toJsonString()));
  }

  void addCategoriesBatch(List<String> names) {
    final current = state.effectiveTagTaxonomy;
    final existingLower =
        current.categories.map((c) => c.name.toLowerCase()).toSet();
    final nextCategories = [...current.categories];
    var added = false;
    var indexOffset = nextCategories.length;
    for (final raw in names) {
      final name = raw.trim();
      if (name.isEmpty || name == TagTaxonomy.ungroupedName) continue;
      if (!existingLower.add(name.toLowerCase())) continue;
      final color = TagTaxonomy
          .paletteColors[indexOffset % TagTaxonomy.paletteColors.length];
      indexOffset++;
      nextCategories.add(
        TagCategory(
          id: 'cat_${DateTime.now().microsecondsSinceEpoch}_$indexOffset',
          name: name,
          colorValue: color,
          aiEnabled: true,
        ),
      );
      added = true;
    }
    if (added) {
      updateTagTaxonomy(current.copyWith(categories: nextCategories));
    }
  }

  void renameCategory(String categoryId, String newName) {
    final trimmed = newName.trim();
    if (trimmed.isEmpty || trimmed == TagTaxonomy.ungroupedName) return;
    final current = state.effectiveTagTaxonomy;
    final next = current.categories
        .map((c) => c.id == categoryId ? c.copyWith(name: trimmed) : c)
        .toList(growable: false);
    updateTagTaxonomy(current.copyWith(categories: next));
  }

  void deleteCategory(String categoryId) {
    final current = state.effectiveTagTaxonomy;
    final next = current.categories
        .where((c) => c.id != categoryId)
        .toList(growable: false);
    updateTagTaxonomy(current.copyWith(categories: next));
  }

  void toggleCategoryAiEnabled(String categoryId, bool enabled) {
    final current = state.effectiveTagTaxonomy;
    final next = current.categories
        .map((c) => c.id == categoryId ? c.copyWith(aiEnabled: enabled) : c)
        .toList(growable: false);
    updateTagTaxonomy(current.copyWith(categories: next));
  }

  void setCategoryColor(String categoryId, int colorValue) {
    final current = state.effectiveTagTaxonomy;
    final next = current.categories
        .map((c) => c.id == categoryId ? c.copyWith(colorValue: colorValue) : c)
        .toList(growable: false);
    updateTagTaxonomy(current.copyWith(categories: next));
  }

  /// Adds [tags] to [categoryId] and removes them from other categories so
  /// every curated tag belongs to a single category.
  void moveTagsToCategory({
    required List<String> tags,
    required String targetCategoryId,
  }) {
    final cleaned = sanitizeMediaTags(tags);
    if (cleaned.isEmpty) return;
    final moveLower = cleaned.map((t) => t.toLowerCase()).toSet();
    final current = state.effectiveTagTaxonomy;

    final next = current.categories.map((cat) {
      final remaining = cat.tags
          .where((t) => !moveLower.contains(t.toLowerCase()))
          .toList(growable: false);
      if (cat.id == targetCategoryId) {
        return cat.copyWith(tags: sanitizeMediaTags([...remaining, ...cleaned]));
      }
      return cat.copyWith(tags: remaining);
    }).toList(growable: false);

    updateTagTaxonomy(current.copyWith(categories: next));
  }

  void removeTagFromCategories(String tag) {
    final lower = tag.trim().toLowerCase();
    if (lower.isEmpty) return;
    final current = state.effectiveTagTaxonomy;
    final next = current.categories
        .map(
          (cat) => cat.copyWith(
            tags: cat.tags
                .where((t) => t.toLowerCase() != lower)
                .toList(growable: false),
          ),
        )
        .toList(growable: false);
    updateTagTaxonomy(current.copyWith(categories: next));
  }

  void mergeTagsInTaxonomy({
    required List<String> sourceTags,
    required String targetTag,
  }) {
    final cleanedTarget = sanitizeMediaTags([targetTag]);
    if (cleanedTarget.isEmpty) return;
    final target = cleanedTarget.first;
    final sourceLower = sourceTags
        .map((e) => e.trim().toLowerCase())
        .where((e) => e.isNotEmpty)
        .toSet();
    if (sourceLower.isEmpty) return;

    final current = state.effectiveTagTaxonomy;
    final next = current.categories.map((cat) {
      var hadMatch = false;
      final updated = <String>[];
      for (final tag in cat.tags) {
        if (sourceLower.contains(tag.toLowerCase())) {
          updated.add(target);
          hadMatch = true;
        } else {
          updated.add(tag);
        }
      }
      if (!hadMatch) return cat;
      return cat.copyWith(tags: sanitizeMediaTags(updated));
    }).toList(growable: false);

    updateTagTaxonomy(current.copyWith(categories: next));
  }

  void setNetworkFeedSettings(NetworkFeedSettings settings) {
    state = state.copyWith(networkFeedSettings: settings);
    unawaited(
      _savePref('network_feed_settings', settings.toJsonString()),
    );
  }

  void setHiddenFolderPaths(List<String> paths) {
    final seen = <String>{};
    final cleaned = <String>[];
    for (final raw in paths) {
      final norm = normalizeHiddenFolderPath(raw);
      if (norm.isEmpty) continue;
      if (seen.add(norm.toLowerCase())) {
        cleaned.add(norm);
      }
    }
    final next = List<String>.unmodifiable(cleaned);
    state = state.copyWith(hiddenFolderPaths: next);
    unawaited(_savePref('hidden_folder_paths', jsonEncode(next)));
  }

  void setFolderHidden(String folderPath, {required bool hidden}) {
    final norm = normalizeHiddenFolderPath(folderPath);
    if (norm.isEmpty) return;
    final lower = norm.toLowerCase();
    final current = state.hiddenFolderPaths
        .where((p) => normalizeHiddenFolderPath(p).toLowerCase() != lower)
        .toList();
    if (hidden) {
      current.add(norm);
    }
    setHiddenFolderPaths(current);
  }

  void setAppHiddenFolderKey(String folderKey, {required bool hidden}) {
    final norm = normalizeHiddenFolderPath(folderKey);
    if (norm.isEmpty) return;
    final lower = norm.toLowerCase();
    final current = state.appHiddenFolderKeys
        .where((p) => normalizeHiddenFolderPath(p).toLowerCase() != lower)
        .toList();
    if (hidden) {
      current.add(norm);
    }
    final next = List<String>.unmodifiable(current);
    state = state.copyWith(appHiddenFolderKeys: next);
    unawaited(_savePref('app_hidden_folder_keys', jsonEncode(next)));
  }

  /// Records a new browser/stream download against today's local quota.
  void recordDailyDownload([DateTime? now]) {
    final todayKey = formatDailyQuotaDateKey(now ?? DateTime.now());
    final nextCount =
        state.dailyDownloadDate == todayKey ? state.dailyDownloadCount + 1 : 1;
    state = state.copyWith(
      dailyDownloadDate: todayKey,
      dailyDownloadCount: nextCount,
    );
    unawaited(_savePref('daily_download_date', todayKey));
    unawaited(_savePref('daily_download_count', nextCount.toString()));
  }

  /// Verifies [rawLicenseKey] offline using Ed25519 and persists it on success.
  Future<VerifiedProLicense?> activateProLicense(String rawLicenseKey) async {
    final now = DateTime.now().toUtc();
    final nowSec = now.millisecondsSinceEpoch ~/ 1000;
    final verified = await ProLicenseVerifier.verify(rawLicenseKey, now: now);
    if (verified == null) return null;
    final isTerm = !verified.isLifetime;
    final clockTampered = isTerm &&
        ProLicenseClockGuard.isClockRolledBack(
          nowSec: nowSec,
          highWaterSec: state.proClockHighWaterSec,
        );
    if (clockTampered) {
      state = state.copyWith(
        clearVerifiedProLicense: true,
        proLicenseClockTampered: true,
      );
      return null;
    }
    final nextHighWater = ProLicenseClockGuard.nextHighWaterSec(
      nowSec: nowSec,
      currentHighWaterSec: state.proClockHighWaterSec,
    );
    state = state.copyWith(
      verifiedProLicense: verified,
      proClockHighWaterSec: nextHighWater,
      proLicenseClockTampered: false,
    );
    await _savePref('pro_license_key', verified.rawKey);
    if (nextHighWater > 0) {
      await _savePref('pro_clock_high_water_sec', nextHighWater.toString());
    }
    return verified;
  }

  /// Removes any saved offline Pro license key while preserving clock guard.
  Future<void> clearProLicense() async {
    state = state.copyWith(
      clearVerifiedProLicense: true,
      proLicenseClockTampered: false,
    );
    await _savePref('pro_license_key', '');
  }

  /// Lightweight runtime expiry & clock-rollback re-check on app resume.
  void revalidateProLicenseExpiry({DateTime? now}) {
    final license = state.verifiedProLicense;
    if (license == null || license.isLifetime) return;
    final current = (now ?? DateTime.now()).toUtc();
    final nowSec = current.millisecondsSinceEpoch ~/ 1000;
    if (ProLicenseClockGuard.isClockRolledBack(
      nowSec: nowSec,
      highWaterSec: state.proClockHighWaterSec,
    )) {
      state = state.copyWith(
        clearVerifiedProLicense: true,
        proLicenseClockTampered: true,
      );
      return;
    }
    if (license.isExpiredAt(current)) {
      state = state.copyWith(clearVerifiedProLicense: true);
      return;
    }
    final nextHighWater = ProLicenseClockGuard.nextHighWaterSec(
      nowSec: nowSec,
      currentHighWaterSec: state.proClockHighWaterSec,
    );
    if (nextHighWater > state.proClockHighWaterSec) {
      state = state.copyWith(proClockHighWaterSec: nextHighWater);
      unawaited(
        _savePref('pro_clock_high_water_sec', nextHighWater.toString()),
      );
    }
  }

  /// Persists whether the first-launch trust & welcome dialog was dismissed.
  void setWelcomeTrustDismissed(bool dismissed) {
    state = state.copyWith(welcomeTrustDismissed: dismissed);
    unawaited(_savePref('welcome_trust_dismissed', dismissed.toString()));
  }

  /// Updates exact per-source folder filters (`sourceId::folderRelPath`).
  void setFeedSelectedFolderPrefixes(List<String> prefixes) {
    final cleaned = List<String>.unmodifiable(
      prefixes.map((e) => e.trim()).where((e) => e.contains('::')),
    );
    state = state.copyWith(feedSelectedFolderPrefixes: cleaned);
    unawaited(
      _savePref('feed_selected_folder_prefixes', jsonEncode(cleaned)),
    );
  }

  /// Persists whether the first-visit Feed intro tip should stay dismissed.
  void setFeedIntroDismissed(bool dismissed) {
    state = state.copyWith(feedIntroDismissed: dismissed);
    unawaited(_savePref('feed_intro_dismissed', dismissed.toString()));
  }

  /// Remembers the user's most recent NAS upload target and conflict policy.
  void setLastNasUploadTarget({
    required String sourceId,
    required String relativeDir,
    required UploadConflictPolicy conflictPolicy,
  }) {
    final normDir = normalizeRemoteRelativeDir(relativeDir);
    state = state.copyWith(
      lastNasUploadSourceId: sourceId,
      lastNasUploadDir: normDir,
      lastNasUploadConflictPolicy: conflictPolicy,
    );
    unawaited(_savePref('last_nas_upload_source_id', sourceId));
    unawaited(_savePref('last_nas_upload_dir', normDir));
    unawaited(_savePref('last_nas_upload_conflict_policy', conflictPolicy.name));
  }

  /// Persists the release tag ignored by the user during update prompts.
  void setIgnoredUpdateVersion(String versionTag) {
    final cleaned = versionTag.trim();
    state = state.copyWith(ignoredUpdateVersion: cleaned);
    unawaited(_savePref('ignored_update_version', cleaned));
  }

  /// Persists the epoch milliseconds of the most recent update check attempt.
  void setLastUpdateCheckAtMs(int epochMs) {
    state = state.copyWith(lastUpdateCheckAtMs: epochMs);
    unawaited(_savePref('last_update_check_at_ms', epochMs.toString()));
  }

  /// Enables or disables local debug logging and persists the choice.
  void setDebugLoggingEnabled(bool enabled) {
    state = state.copyWith(debugLoggingEnabled: enabled);
    AppDebugLogger.instance.setEnabled(enabled);
    unawaited(_savePref('debug_logging_enabled', enabled ? 'true' : 'false'));
  }

  /// Updates maximum retained debug log lines and persists the choice.
  void setDebugLogMaxLines(int maxLines) {
    final normalized = maxLines.clamp(100, 20000);
    state = state.copyWith(debugLogMaxLines: normalized);
    AppDebugLogger.instance.setMaxLines(normalized);
    unawaited(_savePref('debug_log_max_lines', normalized.toString()));
  }

  void setFeedSourceMode(FeedSourceMode mode) {
    state = state.copyWith(feedSourceMode: mode);
    unawaited(_savePref('feed_source_mode', mode.name));
  }

  void setFeedSelectedSourceIds(List<String> sourceIds) {
    final cleaned = List<String>.unmodifiable(
      sourceIds.map((e) => e.trim()).where((e) => e.isNotEmpty).toSet(),
    );
    state = state.copyWith(feedSelectedSourceIds: cleaned);
    unawaited(_savePref('feed_selected_source_ids', jsonEncode(cleaned)));
  }

  void toggleFeedSelectedSourceId(String sourceId) {
    final id = sourceId.trim();
    if (id.isEmpty) return;
    final next = state.feedSelectedSourceIds.toList();
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    setFeedSelectedSourceIds(next);
  }
}

/// Tracks which library tab (`1` = Local, `2` = Network) opened the feed so
/// pressing system Back in [FeedPage] returns there instead of exiting the app.
class FeedReturnTabNotifier extends Notifier<int?> {
  @override
  int? build() => null;

  void setReturnTab(int? tabIndex) => state = tabIndex;
}

final feedReturnTabProvider = NotifierProvider<FeedReturnTabNotifier, int?>(
  FeedReturnTabNotifier.new,
);

/// Preserves current folder path per library scope (`local` / `network`)
/// across tab switches between Library and Feed.
class LibraryFolderPathsNotifier extends Notifier<Map<String, String>> {
  @override
  Map<String, String> build() => const {};

  void setPath(String scopeKey, String path) {
    if (state[scopeKey] == path) return;
    state = {...state, scopeKey: path};
  }
}

final libraryFolderPathsProvider =
    NotifierProvider<LibraryFolderPathsNotifier, Map<String, String>>(
  LibraryFolderPathsNotifier.new,
);

/// Queues a URL to be opened inside the built-in Browser tab (tab 2).
class PendingBrowserUrlNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void open(String url) => state = url;

  String? consume() {
    final current = state;
    state = null;
    return current;
  }
}

final pendingBrowserUrlProvider =
    NotifierProvider<PendingBrowserUrlNotifier, String?>(
  PendingBrowserUrlNotifier.new,
);

/// Active navigation tab index (0 = Feed, 1 = Local, 2 = Network, 3 = Settings).
/// Defaults to Local Library (1) so launching the app never auto-plays audio/video.
class NavigationTabNotifier extends Notifier<int> {
  @override
  int build() =>
      ref.read(appPreferencesProvider).defaultStartupTab.clamp(0, 3);

  void selectTab(int index) {
    state = index;
    if (index != 0) {
      ref.read(immersiveFeedProvider.notifier).setImmersive(false);
      ref.read(feedReturnTabProvider.notifier).setReturnTab(null);
    }
    if (index != 2) {
      ref.read(immersiveBrowserProvider.notifier).setImmersive(false);
    }
  }

  /// Switches to Feed (tab 0) while remembering [originTab] for Back return.
  void openFeedFromTab(int originTab) {
    ref.read(feedReturnTabProvider.notifier).setReturnTab(originTab);
    state = 0;
  }

  /// Returns to the originating tab when Back is pressed inside Feed.
  /// Returns `true` if a return tab was active and handled.
  bool returnFromFeed() {
    final target = ref.read(feedReturnTabProvider);
    if (target == null) return false;
    ref.read(feedReturnTabProvider.notifier).setReturnTab(null);
    ref.read(immersiveFeedProvider.notifier).setImmersive(false);
    state = target;
    return true;
  }
}

final mediaStatsRepositoryProvider = Provider<MediaStatsRepository>((ref) {
  return createDefaultMediaStatsRepository();
});

final credentialVaultProvider = Provider<CredentialVault>((ref) {
  return CredentialVault();
});

final privacyGuardProvider = Provider<PrivacyGuard>((ref) {
  return PrivacyGuard();
});

final folderVisibilityServiceProvider = Provider<FolderVisibilityService>((ref) {
  return const FolderVisibilityService();
});

final videoEngineProvider = Provider<VideoEngine>((ref) {
  return const MediaKitVideoEngine();
});

final localLlmClientProvider = Provider<LocalLlmClient>((ref) {
  return LocalLlmClient(
    localeCodeProvider: () => ref.read(appPreferencesProvider).localeCode,
    outputLanguageProvider: () =>
        llmOutputLanguageName(ref.read(appPreferencesProvider).localeCode),
  );
});

final aiVideoSearchServiceProvider = Provider<AiVideoSearchService>((ref) {
  return AiVideoSearchService(
    llmClient: ref.watch(localLlmClientProvider),
    repository: ref.watch(mediaStatsRepositoryProvider),
  );
});

final hybridRecommendServiceProvider = Provider<HybridRecommendService>((ref) {
  return HybridRecommendService(
    llmClient: ref.watch(localLlmClientProvider),
    vault: ref.watch(credentialVaultProvider),
  );
});

final tmdbScraperClientProvider = Provider<TmdbScraperClient>((ref) {
  return TmdbScraperClient();
});

final hybridMetadataServiceProvider = Provider<HybridMetadataService>((ref) {
  return HybridMetadataService(
    llmClient: ref.watch(localLlmClientProvider),
    tmdbClient: ref.watch(tmdbScraperClientProvider),
    repository: ref.watch(mediaStatsRepositoryProvider),
    thumbnailService: ref.watch(thumbnailServiceProvider),
  );
});

final thumbnailServiceProvider = Provider<ThumbnailService>((ref) {
  final engine = ref.watch(videoEngineProvider);
  final initialMaxBytes =
      ref.read(appPreferencesProvider).thumbnailCacheMaxSize.maxBytes;
  final service = ThumbnailService(
    engine: engine,
    maxCacheBytes: initialMaxBytes,
  );
  ref.listen<ThumbnailCacheMaxSize>(
    appPreferencesProvider.select((p) => p.thumbnailCacheMaxSize),
    (_, next) => service.setMaxCacheBytes(next.maxBytes),
  );
  ref.onDispose(service.dispose);
  return service;
});

final networkVideoCacheProvider = Provider<NetworkVideoCache>((ref) {
  final cache = NetworkVideoCache();
  cache.onLocalDownloadCompleted = (res) async {
    final repo = ref.read(mediaStatsRepositoryProvider);
    await repo.upsertSource(
      const SourceConfig(
        id: kDefaultDeviceMediaSourceId,
        name: '本机媒体库（默认）',
        type: MediaSourceType.local,
        rootPath: kDefaultDeviceMediaRoot,
      ),
    );
    final relPath = downloadRelativePath(res.uri, res.fileName);
    final localItem = MediaItem(
      id: computeMediaId(kDefaultDeviceMediaSourceId, relPath),
      sourceId: kDefaultDeviceMediaSourceId,
      sourceType: MediaSourceType.local,
      relativePath: relPath,
      title: res.title,
      uri: res.uri,
      sizeBytes: res.sizeBytes,
      tags: const ['浏览器下载'],
      updatedAt: DateTime.now(),
    );
    await repo.upsertDiscoveredItems([localItem]);
    ref.read(localLibraryRevisionProvider.notifier).bump();
  };
  unawaited(
    cache.restorePersistedDownloads(
      loadKnownItems: () => ref.read(mediaStatsRepositoryProvider).queryLibrary(),
    ),
  );
  return cache;
});

final mediaSourceRegistryProvider = Provider<MediaSourceRegistry>((ref) {
  final vault = ref.watch(credentialVaultProvider);
  final registry = MediaSourceRegistry(
    vault: vault,
    feedHeadersProvider: () =>
        ref.read(appPreferencesProvider).networkFeedSettings.toDefaultHeaders(),
    rangeCacheBasePathResolver: (itemId) =>
        ref.read(networkVideoCacheProvider).rangeCacheBasePath(itemId),
    isRangeCacheEnabled: () =>
        ref.read(appPreferencesProvider).networkCacheStrategy !=
        NetworkCacheStrategy.disabled,
  );
  ref.onDispose(registry.dispose);
  return registry;
});

final adaptiveStreamPolicyProvider = Provider<AdaptiveStreamPolicyEngine>((ref) {
  return ref.watch(mediaSourceRegistryProvider).streamPolicyEngine;
});

/// Optional callback invoked by [PrivacyCurtainWrapper] when the app enters
/// background so active playback pauses immediately.
class ActivePauseHookNotifier extends Notifier<Future<void> Function()?> {
  @override
  Future<void> Function()? build() => null;

  void register(Future<void> Function()? hook) => state = hook;
}

final activePauseHookProvider =
    NotifierProvider<ActivePauseHookNotifier, Future<void> Function()?>(
  ActivePauseHookNotifier.new,
);

/// Controls whether the feed is currently in immersive fullscreen (clear-screen
/// or landscape playback), hiding the app's bottom NavigationBar / rail.
class ImmersiveFeedNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setImmersive(bool value) => state = value;
}

final immersiveFeedProvider = NotifierProvider<ImmersiveFeedNotifier, bool>(
  ImmersiveFeedNotifier.new,
);

/// Controls whether the in-app browser is currently in HTML5 video fullscreen.
final immersiveBrowserProvider = NotifierProvider<ImmersiveFeedNotifier, bool>(
  ImmersiveFeedNotifier.new,
);

/// Controls whether "听视频" (audio-only power-saving & background listening)
/// is active. When enabled, backgrounding the app keeps audio playing.
class AudioOnlyModeNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setAudioOnly(bool value) => state = value;
}

final audioOnlyModeProvider = NotifierProvider<AudioOnlyModeNotifier, bool>(
  AudioOnlyModeNotifier.new,
);

final appPreferencesProvider =
    NotifierProvider<AppPreferencesNotifier, AppPreferences>(
  AppPreferencesNotifier.new,
);

final navigationTabProvider = NotifierProvider<NavigationTabNotifier, int>(
  NavigationTabNotifier.new,
);

/// Monotonic revision counter bumped whenever local media items change
/// (e.g. foreground resume incremental scan, native MediaStore/FileObserver
/// update, or completed browser download) so open local library views refresh
/// silently without flashing a loading spinner.
class LocalLibraryRevisionNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state = state + 1;
}

final localLibraryRevisionProvider =
    NotifierProvider<LocalLibraryRevisionNotifier, int>(
  LocalLibraryRevisionNotifier.new,
);

/// Monotonic revision counter bumped whenever network NAS items change
/// (e.g. after a local-to-NAS upload completes and auto-indexes) so open
/// network library views refresh silently.
final networkLibraryRevisionProvider =
    NotifierProvider<LocalLibraryRevisionNotifier, int>(
  LocalLibraryRevisionNotifier.new,
);

/// Global local-to-NAS upload queue manager (SMB / WebDAV / NFSv3).
final nasUploadManagerProvider = Provider<NasUploadManager>((ref) {
  final repo = ref.watch(mediaStatsRepositoryProvider);
  final registry = ref.watch(mediaSourceRegistryProvider);
  final manager = NasUploadManager(
    repository: repo,
    resolveTargetSource: (targetConfig) async {
      final src = await registry.getOrCreate(targetConfig);
      return src is UploadableMediaSource ? src as UploadableMediaSource : null;
    },
    onRemoteLibraryUpdated: () {
      ref.read(networkLibraryRevisionProvider.notifier).bump();
    },
    onCleanupLocalItems: (uploadedLocalItems) async {
      if (uploadedLocalItems.isEmpty) return const <String>{};
      final behavior = ref.read(appPreferencesProvider).deleteBehavior;
      final sources = await repo.getSources();
      final byId = {for (final s in sources) s.id: s};
      final bySource = <String, List<MediaItem>>{};
      for (final item in uploadedLocalItems) {
        bySource.putIfAbsent(item.sourceId, () => <MediaItem>[]).add(item);
      }
      final cleanedIds = <String>{};
      final thumbs = ref.read(thumbnailServiceProvider);
      for (final entry in bySource.entries) {
        final cfg = byId[entry.key] ??
            const SourceConfig(
              id: kDefaultDeviceMediaSourceId,
              name: '本机视频',
              type: MediaSourceType.local,
              rootPath: kDefaultDeviceMediaRoot,
            );
        final source = await registry.getOrCreate(cfg);
        try {
          if (behavior == DeleteBehavior.permanentWithConfirm) {
            final removed = await source.deleteManyPermanently(entry.value);
            if (removed.isNotEmpty) {
              for (final id in removed) {
                await repo.removeItem(id);
              }
              unawaited(thumbs.deleteThumbnails(removed));
              cleanedIds.addAll(removed);
            }
          } else {
            final moved = await source.moveManyToTrash(entry.value);
            if (moved.isNotEmpty) {
              for (final m in moved.entries) {
                await repo.setTrashed(
                  itemId: m.key,
                  isTrashed: true,
                  trashedUri: m.value,
                );
              }
              cleanedIds.addAll(moved.keys);
            }
          }
        } on MediaTrashCancelledException {
          // User dismissed Android system trash confirmation: keep local files.
        }
      }
      if (cleanedIds.isNotEmpty) {
        ref.read(localLibraryRevisionProvider.notifier).bump();
      }
      return cleanedIds;
    },
  );
  ref.onDispose(manager.dispose);
  return manager;
});
