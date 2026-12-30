import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../theme/app_themes.dart';
import 'generated/app_strings.dart';

export 'generated/app_strings.dart';

/// Official GitHub Issues URL used by non-Chinese locales to request a Pro
/// license key (no personal email is ever exposed in the app or README).
const String kGithubLicenseContactUrl =
    'https://github.com/youppos/AIxPlayer/issues';

/// Represents a selectable language option backed by a standard [Locale].
class LanguageOption {
  const LanguageOption({
    required this.code,
    required this.locale,
    required this.nativeName,
    required this.englishName,
    required this.chineseName,
    this.isRtl = false,
  });

  final String code;
  final Locale locale;
  final String nativeName;
  final String englishName;
  final String chineseName;
  final bool isRtl;
}

/// Top 20 major global languages prioritized for full proofread ARB coverage.
///
/// Covers East Asia, South Asia, Southeast Asia, Europe, Americas, and MENA (RTL).
const List<LanguageOption> kTop20Languages = [
  LanguageOption(
    code: 'zh_CN',
    locale: Locale('zh', 'CN'),
    nativeName: '简体中文',
    englishName: 'Chinese (Simplified)',
    chineseName: '简体中文',
  ),
  LanguageOption(
    code: 'zh_TW',
    locale: Locale('zh', 'TW'),
    nativeName: '繁體中文',
    englishName: 'Chinese (Traditional)',
    chineseName: '繁体中文',
  ),
  LanguageOption(
    code: 'en_US',
    locale: Locale('en', 'US'),
    nativeName: 'English',
    englishName: 'English',
    chineseName: '英语',
  ),
  LanguageOption(
    code: 'es_ES',
    locale: Locale('es', 'ES'),
    nativeName: 'Español',
    englishName: 'Spanish',
    chineseName: '西班牙语',
  ),
  LanguageOption(
    code: 'ja_JP',
    locale: Locale('ja', 'JP'),
    nativeName: '日本語',
    englishName: 'Japanese',
    chineseName: '日语',
  ),
  LanguageOption(
    code: 'ko_KR',
    locale: Locale('ko', 'KR'),
    nativeName: '한국어',
    englishName: 'Korean',
    chineseName: '韩语',
  ),
  LanguageOption(
    code: 'fr_FR',
    locale: Locale('fr', 'FR'),
    nativeName: 'Français',
    englishName: 'French',
    chineseName: '法语',
  ),
  LanguageOption(
    code: 'de_DE',
    locale: Locale('de', 'DE'),
    nativeName: 'Deutsch',
    englishName: 'German',
    chineseName: '德语',
  ),
  LanguageOption(
    code: 'pt_BR',
    locale: Locale('pt', 'BR'),
    nativeName: 'Português',
    englishName: 'Portuguese',
    chineseName: '葡萄牙语',
  ),
  LanguageOption(
    code: 'ru_RU',
    locale: Locale('ru', 'RU'),
    nativeName: 'Русский',
    englishName: 'Russian',
    chineseName: '俄语',
  ),
  LanguageOption(
    code: 'it_IT',
    locale: Locale('it', 'IT'),
    nativeName: 'Italiano',
    englishName: 'Italian',
    chineseName: '意大利语',
  ),
  LanguageOption(
    code: 'tr_TR',
    locale: Locale('tr', 'TR'),
    nativeName: 'Türkçe',
    englishName: 'Turkish',
    chineseName: '土耳其语',
  ),
  LanguageOption(
    code: 'vi_VN',
    locale: Locale('vi', 'VN'),
    nativeName: 'Tiếng Việt',
    englishName: 'Vietnamese',
    chineseName: '越南语',
  ),
  LanguageOption(
    code: 'id_ID',
    locale: Locale('id', 'ID'),
    nativeName: 'Bahasa Indonesia',
    englishName: 'Indonesian',
    chineseName: '印度尼西亚语',
  ),
  LanguageOption(
    code: 'ar_SA',
    locale: Locale('ar', 'SA'),
    nativeName: 'العربية',
    englishName: 'Arabic',
    chineseName: '阿拉伯语',
    isRtl: true,
  ),
  LanguageOption(
    code: 'hi_IN',
    locale: Locale('hi', 'IN'),
    nativeName: 'हिन्दी',
    englishName: 'Hindi',
    chineseName: '印地语',
  ),
  LanguageOption(
    code: 'th_TH',
    locale: Locale('th', 'TH'),
    nativeName: 'ไทย',
    englishName: 'Thai',
    chineseName: '泰语',
  ),
  LanguageOption(
    code: 'pl_PL',
    locale: Locale('pl', 'PL'),
    nativeName: 'Polski',
    englishName: 'Polish',
    chineseName: '波兰语',
  ),
  LanguageOption(
    code: 'nl_NL',
    locale: Locale('nl', 'NL'),
    nativeName: 'Nederlands',
    englishName: 'Dutch',
    chineseName: '荷兰语',
  ),
  LanguageOption(
    code: 'uk_UA',
    locale: Locale('uk', 'UA'),
    nativeName: 'Українська',
    englishName: 'Ukrainian',
    chineseName: '乌克兰语',
  ),
];

/// Extended major languages supported with best-effort / English-fallback UI.
const List<LanguageOption> kExtendedLanguages = [
  LanguageOption(code: 'ms_MY', locale: Locale('ms', 'MY'), nativeName: 'Bahasa Melayu', englishName: 'Malay', chineseName: '马来语'),
  LanguageOption(code: 'fil_PH', locale: Locale('fil', 'PH'), nativeName: 'Filipino', englishName: 'Filipino', chineseName: '菲律宾语'),
  LanguageOption(code: 'ro_RO', locale: Locale('ro', 'RO'), nativeName: 'Română', englishName: 'Romanian', chineseName: '罗马尼亚语'),
  LanguageOption(code: 'cs_CZ', locale: Locale('cs', 'CZ'), nativeName: 'Čeština', englishName: 'Czech', chineseName: '捷克语'),
  LanguageOption(code: 'el_GR', locale: Locale('el', 'GR'), nativeName: 'Ελληνικά', englishName: 'Greek', chineseName: '希腊语'),
  LanguageOption(code: 'hu_HU', locale: Locale('hu', 'HU'), nativeName: 'Magyar', englishName: 'Hungarian', chineseName: '匈牙利语'),
  LanguageOption(code: 'sv_SE', locale: Locale('sv', 'SE'), nativeName: 'Svenska', englishName: 'Swedish', chineseName: '瑞典语'),
  LanguageOption(code: 'da_DK', locale: Locale('da', 'DK'), nativeName: 'Dansk', englishName: 'Danish', chineseName: '丹麦语'),
  LanguageOption(code: 'fi_FI', locale: Locale('fi', 'FI'), nativeName: 'Suomi', englishName: 'Finnish', chineseName: '芬兰语'),
  LanguageOption(code: 'nb_NO', locale: Locale('nb', 'NO'), nativeName: 'Norsk Bokmål', englishName: 'Norwegian', chineseName: '挪威语'),
  LanguageOption(code: 'he_IL', locale: Locale('he', 'IL'), nativeName: 'עברית', englishName: 'Hebrew', chineseName: '希伯来语', isRtl: true),
  LanguageOption(code: 'fa_IR', locale: Locale('fa', 'IR'), nativeName: 'فارسی', englishName: 'Persian', chineseName: '波斯语', isRtl: true),
  LanguageOption(code: 'ur_PK', locale: Locale('ur', 'PK'), nativeName: 'اردو', englishName: 'Urdu', chineseName: '乌尔都语', isRtl: true),
  LanguageOption(code: 'bn_BD', locale: Locale('bn', 'BD'), nativeName: 'বাংলা', englishName: 'Bengali', chineseName: '孟加拉语'),
  LanguageOption(code: 'sk_SK', locale: Locale('sk', 'SK'), nativeName: 'Slovenčina', englishName: 'Slovak', chineseName: '斯洛伐克语'),
  LanguageOption(code: 'bg_BG', locale: Locale('bg', 'BG'), nativeName: 'Български', englishName: 'Bulgarian', chineseName: '保加利亚语'),
  LanguageOption(code: 'hr_HR', locale: Locale('hr', 'HR'), nativeName: 'Hrvatski', englishName: 'Croatian', chineseName: '克罗地亚语'),
  LanguageOption(code: 'sr_RS', locale: Locale('sr', 'RS'), nativeName: 'Српски', englishName: 'Serbian', chineseName: '塞尔维亚语'),
  LanguageOption(code: 'ca_ES', locale: Locale('ca', 'ES'), nativeName: 'Català', englishName: 'Catalan', chineseName: '加泰罗尼亚语'),
  LanguageOption(code: 'kk_KZ', locale: Locale('kk', 'KZ'), nativeName: 'Қазақ тілі', englishName: 'Kazakh', chineseName: '哈萨克语'),
  LanguageOption(code: 'lt_LT', locale: Locale('lt', 'LT'), nativeName: 'Lietuvių', englishName: 'Lithuanian', chineseName: '立陶宛语'),
  LanguageOption(code: 'lv_LV', locale: Locale('lv', 'LV'), nativeName: 'Latviešu', englishName: 'Latvian', chineseName: '拉脱维亚语'),
  LanguageOption(code: 'et_EE', locale: Locale('et', 'EE'), nativeName: 'Eesti', englishName: 'Estonian', chineseName: '爱沙尼亚语'),
  LanguageOption(code: 'sl_SI', locale: Locale('sl', 'SI'), nativeName: 'Slovenščina', englishName: 'Slovenian', chineseName: '斯洛文尼亚语'),
  LanguageOption(code: 'sw_KE', locale: Locale('sw', 'KE'), nativeName: 'Kiswahili', englishName: 'Swahili', chineseName: '斯瓦希里语'),
];

/// All selectable languages (Top 20 prioritized first, followed by extended).
const List<LanguageOption> kAllSelectableLanguages = [
  ...kTop20Languages,
  ...kExtendedLanguages,
];

/// Resolves a persisted preference `localeCode` (`'system'` or `'xx_YY'`) into
/// an effective Flutter [Locale], preferring the device system locale.
Locale? resolvePreferredLocale(String localeCode) {
  if (localeCode == 'system' || localeCode.isEmpty) {
    return null;
  }
  final match =
      kAllSelectableLanguages.where((l) => l.code == localeCode).firstOrNull;
  if (match != null) return match.locale;
  // Gracefully map legacy region variants from older versions (e.g., zh_HK, en_GB, es_MX).
  final lang = localeCode.split('_').first.toLowerCase();
  if (localeCode == 'zh_HK' || localeCode == 'zh_MO') {
    return const Locale('zh', 'TW');
  }
  final byLang = kAllSelectableLanguages
      .where((l) => l.locale.languageCode.toLowerCase() == lang)
      .firstOrNull;
  return byLang?.locale;
}

/// Maps the system [deviceLocale] cleanly onto the supported locale list.
Locale resolveSystemFallbackLocale(
  Locale? deviceLocale,
  Iterable<Locale> supportedLocales,
) {
  final target = deviceLocale ?? PlatformDispatcher.instance.locale;
  final targetLang = target.languageCode.toLowerCase();
  final targetCountry = target.countryCode?.toUpperCase();
  final targetScript = target.scriptCode?.toLowerCase();

  if (targetLang == 'zh') {
    final isHant = targetScript == 'hant' ||
        targetCountry == 'TW' ||
        targetCountry == 'HK' ||
        targetCountry == 'MO';
    if (isHant) {
      return supportedLocales.firstWhere(
        (l) => l.languageCode == 'zh' && l.countryCode == 'TW',
        orElse: () => const Locale('zh', 'TW'),
      );
    }
    return supportedLocales.firstWhere(
      (l) => l.languageCode == 'zh' && (l.countryCode == 'CN' || l.countryCode == null),
      orElse: () => const Locale('zh', 'CN'),
    );
  }

  for (final candidate in supportedLocales) {
    if (candidate.languageCode == target.languageCode &&
        candidate.countryCode == target.countryCode) {
      return candidate;
    }
  }
  for (final candidate in supportedLocales) {
    if (candidate.languageCode.toLowerCase() == targetLang) {
      return candidate;
    }
  }
  return const Locale('en', 'US');
}

/// Maps any [Locale] onto the canonical locale accepted by `lookupAppStrings`.
Locale _resolveArbLocale(Locale locale) {
  final lang = locale.languageCode.toLowerCase();
  if (lang == 'zh') {
    final cc = locale.countryCode?.toUpperCase();
    final sc = locale.scriptCode?.toLowerCase();
    if (sc == 'hant' || cc == 'TW' || cc == 'HK' || cc == 'MO') {
      return const Locale('zh', 'TW');
    }
    return const Locale('zh');
  }
  const supportedLangs = {
    'en', 'es', 'ja', 'ko', 'fr', 'de', 'pt', 'ru', 'it', 'tr',
    'vi', 'id', 'ar', 'hi', 'th', 'pl', 'nl', 'uk',
  };
  if (supportedLangs.contains(lang)) {
    return Locale(lang);
  }
  return const Locale('en');
}

/// Returns a human-readable language name instruction for LLM output prompts.
String llmOutputLanguageName(String localeCode) {
  final resolved = resolvePreferredLocale(localeCode) ??
      resolveSystemFallbackLocale(null, AppLocalizations.supportedLocales);
  final lang = resolved.languageCode.toLowerCase();
  if (lang == 'zh') {
    final cc = resolved.countryCode?.toUpperCase();
    final sc = resolved.scriptCode?.toLowerCase();
    if (sc == 'hant' || cc == 'TW' || cc == 'HK' || cc == 'MO') {
      return 'Traditional Chinese (繁體中文)';
    }
    return 'Simplified Chinese (简体中文)';
  }
  return switch (lang) {
    'en' => 'English',
    'es' => 'Spanish (Español)',
    'ja' => 'Japanese (日本語)',
    'ko' => 'Korean (한국어)',
    'fr' => 'French (Français)',
    'de' => 'German (Deutsch)',
    'pt' => 'Portuguese (Português)',
    'ru' => 'Russian (Русский)',
    'it' => 'Italian (Italiano)',
    'tr' => 'Turkish (Türkçe)',
    'vi' => 'Vietnamese (Tiếng Việt)',
    'id' => 'Indonesian (Bahasa Indonesia)',
    'ar' => 'Arabic (العربية)',
    'hi' => 'Hindi (हिन्दी)',
    'th' => 'Thai (ไทย)',
    'pl' => 'Polish (Polski)',
    'nl' => 'Dutch (Nederlands)',
    'uk' => 'Ukrainian (Українська)',
    'ms' => 'Malay (Bahasa Melayu)',
    'fil' => 'Filipino',
    'ro' => 'Romanian (Română)',
    'cs' => 'Czech (Čeština)',
    'el' => 'Greek (Ελληνικά)',
    'hu' => 'Hungarian (Magyar)',
    'sv' => 'Swedish (Svenska)',
    'da' => 'Danish (Dansk)',
    'fi' => 'Finnish (Suomi)',
    'nb' => 'Norwegian Bokmål',
    'he' => 'Hebrew (עברית)',
    'fa' => 'Persian (فارسی)',
    'ur' => 'Urdu (اردو)',
    'bn' => 'Bengali (বাংলা)',
    'sk' => 'Slovak (Slovenčina)',
    'bg' => 'Bulgarian (Български)',
    'hr' => 'Croatian (Hrvatski)',
    'sr' => 'Serbian (Српски)',
    'ca' => 'Catalan (Català)',
    'kk' => 'Kazakh (Қазақ тілі)',
    'lt' => 'Lithuanian (Lietuvių)',
    'lv' => 'Latvian (Latviešu)',
    'et' => 'Estonian (Eesti)',
    'sl' => 'Slovenian (Slovenščina)',
    'sw' => 'Swahili (Kiswahili)',
    _ => 'English',
  };
}

/// Backwards-compatible localization facade backed by Flutter `gen-l10n` ARB
/// generated [AppStrings].
class AppLocalizations {
  AppLocalizations(this.locale) : s = lookupAppStrings(_resolveArbLocale(locale));

  final Locale locale;

  /// Strongly-typed generated strings instance backing this locale.
  final AppStrings s;

  /// True when the active UI language is Simplified or Traditional Chinese.
  bool get isChinese => locale.languageCode.toLowerCase() == 'zh';

  /// True when the active UI language uses right-to-left script (e.g. Arabic).
  bool get isRtl => const {'ar', 'he', 'fa', 'ur', 'ug'}
      .contains(locale.languageCode.toLowerCase());

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('zh', 'CN'));
  }

  /// Resolves an [AppLocalizations] from a persisted `localeCode` preference
  /// (`'system'` or `'xx_YY'`) for non-Widget layers when needed.
  static AppLocalizations fromLocaleCode(String localeCode) {
    final preferred = resolvePreferredLocale(localeCode);
    final effective = preferred ??
        resolveSystemFallbackLocale(null, supportedLocales);
    return AppLocalizations(effective);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static final List<Locale> supportedLocales = [
    for (final lang in kAllSelectableLanguages) lang.locale,
  ];

  // Navigation
  String get tabFeed => s.tabFeed;
  String get tabLibrary => s.tabLibrary;
  String get tabLocalLibrary => s.tabLocalLibrary;
  String get tabNetworkLibrary => s.tabNetworkLibrary;
  String get tabBrowser => s.tabBrowser;
  String get tabSettings => s.tabSettings;

  // Settings
  String get settingsTitle => s.settingsTitle;
  String get sectionAppearanceLanguage => s.sectionAppearanceLanguage;
  String get themeTitle => s.themeTitle;
  String get languageTitle => s.languageTitle;
  String get followSystem => s.followSystem;
  String get followSystemSubtitle => s.followSystemSubtitle;
  String get searchLanguageHint => s.searchLanguageHint;
  String get languagePickerTitle => s.languagePickerTitle;

  String themeName(AppThemePreset preset) => switch (preset) {
        AppThemePreset.iosDark => s.themeIosDark,
        AppThemePreset.iosLight => s.themeIosLight,
        AppThemePreset.obsidianGold => s.themeObsidian,
        AppThemePreset.auroraTeal => s.themeAurora,
        AppThemePreset.sakuraVelvet => s.themeSakura,
        AppThemePreset.catppuccinMocha => s.themeCatppuccin,
        AppThemePreset.tokyoNight => s.themeTokyoNight,
        AppThemePreset.nordFrost => s.themeNordFrost,
        AppThemePreset.rosePineDawn => s.themeRosePineDawn,
        AppThemePreset.everforestDark => s.themeEverforest,
      };

  String get sectionPlaybackStorage => s.sectionPlaybackStorage;
  String get deleteMoveToTrashTitle => s.deleteMoveToTrashTitle;
  String get deleteMoveToTrashSubtitle => s.deleteMoveToTrashSubtitle;
  String get deletePermanentTitle => s.deletePermanentTitle;
  String get deletePermanentSubtitle => s.deletePermanentSubtitle;
  String get thumbnailCacheTitle => s.thumbnailCacheTitle;
  String thumbnailCacheSubtitle(String sizeMb, [String cap = '1 GB']) =>
      s.thumbnailCacheSubtitle(cap, sizeMb);
  String get clearCacheButton => s.clearCacheButton;
  String get cacheClearedSnack => s.cacheClearedSnack;

  String get sectionPrivacy => s.sectionPrivacy;
  String get privacyCurtainTitle => s.privacyCurtainTitle;
  String get privacyCurtainSubtitle => s.privacyCurtainSubtitle;
  String get secureScreenTitle => s.secureScreenTitle;
  String get secureScreenSubtitle => s.secureScreenSubtitle;
  String get appLockTitle => s.appLockTitle;
  String get appLockSubtitle => s.appLockSubtitle;
  String get biometricTitle => s.biometricTitle;

  String get sectionAiEngine => s.sectionAiEngine;
  String get aiSubtitle => s.aiSubtitle;
  String get saveAndTestConnection => s.saveAndTestConnection;
  String get testingConnection => s.testingConnection;

  // Feed & Options
  String get favorite => s.favorite;
  String get favorited => s.favorited;
  String get notInterested => s.notInterested;
  String get undoNotInterested => s.undoNotInterested;
  String get markedNotInterestedSnack => s.markedNotInterestedSnack;
  String get undoAction => s.undoAction;
  String get manageTags => s.manageTags;
  String get tagInputHint => s.tagInputHint;
  String get addTagButton => s.addTagButton;
  String get saveButton => s.saveButton;
  String get existingTagsTitle => s.existingTagsTitle;
  String get enterFullscreen => s.enterFullscreen;
  String get exitFullscreen => s.exitFullscreen;
  String get exitClearScreen => s.exitClearScreen;
  String get audioOnlyHeader => s.audioOnlyHeader;
  String get switchToVideo => s.switchToVideo;
  String get emptyFeedTitle => s.emptyFeedTitle;
  String get emptyFeedSubtitle => s.emptyFeedSubtitle;
  String get scanLocalNow => s.scanLocalNow;
  String get goToLibrary => s.goToLibrary;
  String get viewsUnit => s.viewsUnit;

  // Library
  String get libraryTitle => s.libraryTitle;
  String get localLibraryTitle => s.localLibraryTitle;
  String get networkLibraryTitle => s.networkLibraryTitle;
  String get allSources => s.allSources;
  String get filterAll => s.filterAll;
  String get filterFavorites => s.filterFavorites;
  String get filterDisliked => s.filterDisliked;
  String get filterTrash => s.filterTrash;
  String get searchLibraryHint => s.searchLibraryHint;
  String get tagMatchAny => s.tagMatchAny;
  String get tagMatchAll => s.tagMatchAll;
  String get clearTagFilter => s.clearTagFilter;
  String get batchSelect => s.batchSelect;
  String get exitBatchSelect => s.exitBatchSelect;
  String get selectAll => s.selectAll;
  String get deselectAll => s.deselectAll;
  String get restoreInterested => s.restoreInterested;
  String get deleteSelected => s.deleteSelected;
  String get autoPlayNext => s.autoPlayNext;
  String get autoPlayNextHint => s.autoPlayNextHint;
  String get cleanupToTrash => s.cleanupToTrash;
  String get tagFilterLabel => s.tagFilterLabel;

  String currentLanguageDisplayName(String localeCode) {
    if (localeCode == 'system') {
      final sys = kAllSelectableLanguages
          .where((l) => l.locale.languageCode == locale.languageCode)
          .firstOrNull;
      final label = sys?.nativeName ?? locale.toLanguageTag();
      return '${s.followSystemShort} · $label';
    }
    final resolved = resolvePreferredLocale(localeCode);
    final found = kAllSelectableLanguages
        .where((l) => l.code == localeCode || l.locale == resolved)
        .firstOrNull;
    return found?.nativeName ?? localeCode;
  }
}

/// Concise shorthand for accessing [AppLocalizations] from any [BuildContext].
extension AppLocalizationsContextX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}
