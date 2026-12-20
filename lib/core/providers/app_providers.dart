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
import '../metadata/hybrid_metadata_service.dart';
import '../metadata/tmdb_scraper_client.dart';
import '../models/media_item.dart';
import '../models/source_config.dart';
import '../models/tag_category.dart';
import '../player/media_kit_video_engine.dart';
import '../player/video_engine.dart';
import '../privacy/credential_vault.dart';
import '../privacy/privacy_guard.dart';
import '../sources/media_source.dart';
import '../sources/source_factory.dart';
import '../storage/media_stats_repository.dart';
import '../theme/app_themes.dart';
import '../thumbnails/thumbnail_service.dart';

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
}

/// Built-in & custom favorite button icon styles in the feed player.
enum FavoriteIconStyle {
  star,
  heart,
  bookmark,
  diamond,
  sparkle,
  custom,
}

extension FavoriteIconStyleX on FavoriteIconStyle {
  String get label => switch (this) {
        FavoriteIconStyle.star => '圆润星标',
        FavoriteIconStyle.heart => '柔和爱心',
        FavoriteIconStyle.bookmark => '书签丝带',
        FavoriteIconStyle.diamond => '璀璨菱钻',
        FavoriteIconStyle.sparkle => '星芒闪烁',
        FavoriteIconStyle.custom => '自定义图标',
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
    if (!_isAndroid) {
      return FolderVisibilityStatus(
        ok: true,
        resolvedPath: normalized,
        message: hidden ? '已标记为隐藏（非 Android 平台模拟成功）' : '已取消隐藏',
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
    if (normalized.isEmpty || !_isAndroid) return const [];
    try {
      final rawList = await _channel.invokeListMethod<Map<dynamic, dynamic>>(
        'scanHiddenFolderVideos',
        {'folderPath': normalized},
      );
      if (rawList == null || rawList.isEmpty) return const [];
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
    } on MissingPluginException {
      return const [];
    } on PlatformException {
      return const [];
    }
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
    this.longPressSpeed = 2.0,
    this.edgeSpeedBarStyle = EdgeSpeedBarStyle.tiered,
    this.portraitVideoFit = VideoFitMode.contain,
    this.landscapeVideoFit = VideoFitMode.cover,
    this.networkCacheStrategy = NetworkCacheStrategy.deepWatch,
    this.networkCacheRetention = NetworkCacheRetention.sevenDays,
    this.networkCacheMaxSize = NetworkCacheMaxSize.gb2,
    this.favoriteIconStyle = FavoriteIconStyle.star,
    this.customFavoriteIconPath,
    this.tmdbApiKey = '',
    this.llmConfig = const LocalLlmConfig(),
    this.aiClassificationMode = AiClassificationMode.preferExisting,
    this.tagTaxonomy,
    this.localBrowseMode = LibraryBrowseMode.folder,
    this.networkBrowseMode = LibraryBrowseMode.grid2,
    this.networkFeedSettings = const NetworkFeedSettings(),
    this.hiddenFolderPaths = const [],
    this.feedSourceMode = FeedSourceMode.all,
    this.feedSelectedSourceIds = const [],
    this.feedSelectedFolderPrefixes = const [],
    this.feedIntroDismissed = false,
    this.dailyDownloadDate = '',
    this.dailyDownloadCount = 0,
    this.verifiedProLicense,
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
  final double longPressSpeed;
  final EdgeSpeedBarStyle edgeSpeedBarStyle;
  final VideoFitMode portraitVideoFit;
  final VideoFitMode landscapeVideoFit;
  final NetworkCacheStrategy networkCacheStrategy;
  final NetworkCacheRetention networkCacheRetention;
  final NetworkCacheMaxSize networkCacheMaxSize;
  final FavoriteIconStyle favoriteIconStyle;
  final String? customFavoriteIconPath;
  final String tmdbApiKey;
  final LocalLlmConfig llmConfig;
  final AiClassificationMode aiClassificationMode;
  final TagTaxonomy? tagTaxonomy;
  final LibraryBrowseMode localBrowseMode;
  final LibraryBrowseMode networkBrowseMode;
  final NetworkFeedSettings networkFeedSettings;
  final List<String> hiddenFolderPaths;
  final FeedSourceMode feedSourceMode;
  final List<String> feedSelectedSourceIds;

  /// Optional per-source folder filters formatted as `sourceId::folderRelPath`.
  /// When a source has one or more folder entries here, only videos inside
  /// those folders (or their subfolders) are included in the feed queue.
  final List<String> feedSelectedFolderPrefixes;

  /// Whether the user clicked "不再提示" on the first-visit Feed intro dialog.
  final bool feedIntroDismissed;

  final String dailyDownloadDate;
  final int dailyDownloadCount;
  final VerifiedProLicense? verifiedProLicense;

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
    double? longPressSpeed,
    EdgeSpeedBarStyle? edgeSpeedBarStyle,
    VideoFitMode? portraitVideoFit,
    VideoFitMode? landscapeVideoFit,
    NetworkCacheStrategy? networkCacheStrategy,
    NetworkCacheRetention? networkCacheRetention,
    NetworkCacheMaxSize? networkCacheMaxSize,
    FavoriteIconStyle? favoriteIconStyle,
    String? customFavoriteIconPath,
    bool clearCustomFavoriteIcon = false,
    String? tmdbApiKey,
    LocalLlmConfig? llmConfig,
    AiClassificationMode? aiClassificationMode,
    TagTaxonomy? tagTaxonomy,
    LibraryBrowseMode? localBrowseMode,
    LibraryBrowseMode? networkBrowseMode,
    NetworkFeedSettings? networkFeedSettings,
    List<String>? hiddenFolderPaths,
    FeedSourceMode? feedSourceMode,
    List<String>? feedSelectedSourceIds,
    List<String>? feedSelectedFolderPrefixes,
    bool? feedIntroDismissed,
    String? dailyDownloadDate,
    int? dailyDownloadCount,
    VerifiedProLicense? verifiedProLicense,
    bool clearVerifiedProLicense = false,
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
      longPressSpeed: longPressSpeed ?? this.longPressSpeed,
      edgeSpeedBarStyle: edgeSpeedBarStyle ?? this.edgeSpeedBarStyle,
      portraitVideoFit: portraitVideoFit ?? this.portraitVideoFit,
      landscapeVideoFit: landscapeVideoFit ?? this.landscapeVideoFit,
      networkCacheStrategy:
          networkCacheStrategy ?? this.networkCacheStrategy,
      networkCacheRetention:
          networkCacheRetention ?? this.networkCacheRetention,
      networkCacheMaxSize: networkCacheMaxSize ?? this.networkCacheMaxSize,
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
      networkFeedSettings: networkFeedSettings ?? this.networkFeedSettings,
      hiddenFolderPaths: hiddenFolderPaths ?? this.hiddenFolderPaths,
      feedSourceMode: feedSourceMode ?? this.feedSourceMode,
      feedSelectedSourceIds:
          feedSelectedSourceIds ?? this.feedSelectedSourceIds,
      feedSelectedFolderPrefixes:
          feedSelectedFolderPrefixes ?? this.feedSelectedFolderPrefixes,
      feedIntroDismissed: feedIntroDismissed ?? this.feedIntroDismissed,
      dailyDownloadDate: dailyDownloadDate ?? this.dailyDownloadDate,
      dailyDownloadCount: dailyDownloadCount ?? this.dailyDownloadCount,
      verifiedProLicense: clearVerifiedProLicense
          ? null
          : (verifiedProLicense ?? this.verifiedProLicense),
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
    final savedLongPressSpeed = await vault.readAppPref('long_press_speed');
    final savedEdgeSpeedBarStyle =
        await vault.readAppPref('edge_speed_bar_style');
    final savedPortraitFit = await vault.readAppPref('portrait_video_fit');
    final savedLandscapeFit = await vault.readAppPref('landscape_video_fit');
    final savedCacheStrategy =
        await vault.readAppPref('network_cache_strategy');
    final savedCacheRetention =
        await vault.readAppPref('network_cache_retention');
    final savedCacheMaxSize = await vault.readAppPref('network_cache_max_size');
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
    final savedFeedSettings = await vault.readAppPref('network_feed_settings');
    final savedHiddenFolders = await vault.readAppPref('hidden_folder_paths');
    final savedFeedSourceMode = await vault.readAppPref('feed_source_mode');
    final savedFeedSourceIds =
        await vault.readAppPref('feed_selected_source_ids');
    final savedFeedFolders =
        await vault.readAppPref('feed_selected_folder_prefixes');
    final savedFeedIntroDismissed =
        await vault.readAppPref('feed_intro_dismissed');
    final savedDailyDownloadDate =
        await vault.readAppPref('daily_download_date');
    final savedDailyDownloadCount =
        await vault.readAppPref('daily_download_count');
    final savedLicenseKey = await vault.readAppPref('pro_license_key');
    final verifiedLicense = (savedLicenseKey != null &&
            savedLicenseKey.trim().isNotEmpty)
        ? await ProLicenseVerifier.verify(savedLicenseKey)
        : null;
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
      longPressSpeed:
          (parsedLongPressSpeed != null && parsedLongPressSpeed >= 1.25)
              ? parsedLongPressSpeed
              : prefs.longPressSpeed,
      edgeSpeedBarStyle: EdgeSpeedBarStyle.values
              .where((e) => e.name == savedEdgeSpeedBarStyle)
              .firstOrNull ??
          prefs.edgeSpeedBarStyle,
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
      networkFeedSettings:
          NetworkFeedSettings.fromJsonString(savedFeedSettings),
      hiddenFolderPaths: parseStringList(savedHiddenFolders),
      feedSourceMode: FeedSourceMode.values
              .where((e) => e.name == savedFeedSourceMode)
              .firstOrNull ??
          prefs.feedSourceMode,
      feedSelectedSourceIds: parseStringList(savedFeedSourceIds),
      feedSelectedFolderPrefixes: parseStringList(savedFeedFolders),
      feedIntroDismissed: savedFeedIntroDismissed == 'true',
      dailyDownloadDate: savedDailyDownloadDate ?? '',
      dailyDownloadCount: int.tryParse(savedDailyDownloadCount ?? '') ?? 0,
      verifiedProLicense: verifiedLicense,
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
    state = state.copyWith(portraitAutoClearDelay: delay);
    unawaited(_savePref('portrait_auto_clear_delay', delay.name));
  }

  void setLongPressSpeed(double speed) {
    state = state.copyWith(longPressSpeed: speed);
    unawaited(_savePref('long_press_speed', speed.toString()));
  }

  void setEdgeSpeedBarStyle(EdgeSpeedBarStyle style) {
    state = state.copyWith(edgeSpeedBarStyle: style);
    unawaited(_savePref('edge_speed_bar_style', style.name));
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
    final verified = await ProLicenseVerifier.verify(rawLicenseKey);
    if (verified == null) return null;
    state = state.copyWith(verifiedProLicense: verified);
    await _savePref('pro_license_key', verified.rawKey);
    return verified;
  }

  /// Removes any saved offline Pro license key.
  Future<void> clearProLicense() async {
    state = state.copyWith(clearVerifiedProLicense: true);
    await _savePref('pro_license_key', '');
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
  return LocalLlmClient();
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
  final service = ThumbnailService(engine: engine);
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
    final relPath = 'Movies/AIxPlayer/${res.fileName}';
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
  );
  ref.onDispose(registry.dispose);
  return registry;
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
