import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../ai/ai_video_search_service.dart';
import '../ai/hybrid_recommend_service.dart';
import '../ai/local_llm_client.dart';
import '../cache/network_cache_policy.dart';
import '../cache/network_video_cache.dart';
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
import '../sources/script/script_sandbox.dart';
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

/// Global settings for the QuickJS extension script sandbox engine.
class ScriptEngineSettings {
  const ScriptEngineSettings({
    this.enabled = true,
    this.timeoutSeconds = 10,
    this.maxRequestsPerRun = 15,
    this.allowedDomains = const [],
  });

  final bool enabled;
  final int timeoutSeconds;
  final int maxRequestsPerRun;
  final List<String> allowedDomains;

  ScriptSandboxPolicy toSandboxPolicy() => ScriptSandboxPolicy(
        enabled: enabled,
        executionTimeout: Duration(seconds: timeoutSeconds.clamp(3, 60)),
        maxHttpRequestsPerRun: maxRequestsPerRun.clamp(1, 50),
        allowedDomains: allowedDomains,
      );

  ScriptEngineSettings copyWith({
    bool? enabled,
    int? timeoutSeconds,
    int? maxRequestsPerRun,
    List<String>? allowedDomains,
  }) {
    return ScriptEngineSettings(
      enabled: enabled ?? this.enabled,
      timeoutSeconds: timeoutSeconds ?? this.timeoutSeconds,
      maxRequestsPerRun: maxRequestsPerRun ?? this.maxRequestsPerRun,
      allowedDomains: allowedDomains ?? this.allowedDomains,
    );
  }

  String toJsonString() => jsonEncode({
        'enabled': enabled,
        'timeoutSeconds': timeoutSeconds,
        'maxRequestsPerRun': maxRequestsPerRun,
        'allowedDomains': allowedDomains,
      });

  static ScriptEngineSettings fromJsonString(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const ScriptEngineSettings();
    try {
      final map = jsonDecode(raw);
      if (map is! Map) return const ScriptEngineSettings();
      final domains = (map['allowedDomains'] is List)
          ? (map['allowedDomains'] as List)
              .map((e) => e.toString().trim())
              .where((e) => e.isNotEmpty)
              .toList(growable: false)
          : const <String>[];
      return ScriptEngineSettings(
        enabled: map['enabled'] is bool ? map['enabled'] as bool : true,
        timeoutSeconds:
            ((map['timeoutSeconds'] as num?)?.toInt() ?? 10).clamp(3, 60),
        maxRequestsPerRun:
            ((map['maxRequestsPerRun'] as num?)?.toInt() ?? 15).clamp(1, 50),
        allowedDomains: domains,
      );
    } catch (_) {
      return const ScriptEngineSettings();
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
    this.scriptEngineSettings = const ScriptEngineSettings(),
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
  final ScriptEngineSettings scriptEngineSettings;

  TagTaxonomy get effectiveTagTaxonomy =>
      tagTaxonomy ?? TagTaxonomy.defaultPreset();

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
    ScriptEngineSettings? scriptEngineSettings,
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
      scriptEngineSettings: scriptEngineSettings ?? this.scriptEngineSettings,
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
    final savedScriptSettings =
        await vault.readAppPref('script_engine_settings');
    final hasPin = await vault.hasPin();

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
      scriptEngineSettings:
          ScriptEngineSettings.fromJsonString(savedScriptSettings),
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

  void setScriptEngineSettings(ScriptEngineSettings settings) {
    state = state.copyWith(scriptEngineSettings: settings);
    unawaited(
      _savePref('script_engine_settings', settings.toJsonString()),
    );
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
    final relPath = 'Movies/SwipeNasPlayer/${res.fileName}';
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
    scriptPolicyProvider: () =>
        ref.read(appPreferencesProvider).scriptEngineSettings.toSandboxPolicy(),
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
