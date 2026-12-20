import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../theme/app_themes.dart';

/// Represents a selectable language option backed by a standard [Locale].
class LanguageOption {
  const LanguageOption({
    required this.code,
    required this.locale,
    required this.nativeName,
    required this.englishName,
    required this.chineseName,
  });

  final String code;
  final Locale locale;
  final String nativeName;
  final String englishName;
  final String chineseName;
}

/// Top 100 country/region languages supported across Material & Cupertino widgets.
const List<LanguageOption> kTop100Languages = [
  LanguageOption(
    code: 'zh_CN',
    locale: Locale('zh', 'CN'),
    nativeName: '简体中文',
    englishName: 'Chinese (Simplified)',
    chineseName: '简体中文 (中国)',
  ),
  LanguageOption(
    code: 'zh_TW',
    locale: Locale('zh', 'TW'),
    nativeName: '繁體中文（台灣）',
    englishName: 'Chinese (Traditional, Taiwan)',
    chineseName: '繁体中文 (中国台湾)',
  ),
  LanguageOption(
    code: 'zh_HK',
    locale: Locale('zh', 'HK'),
    nativeName: '繁體中文（香港）',
    englishName: 'Chinese (Traditional, Hong Kong)',
    chineseName: '繁体中文 (中国香港)',
  ),
  LanguageOption(
    code: 'en_US',
    locale: Locale('en', 'US'),
    nativeName: 'English (US)',
    englishName: 'English (United States)',
    chineseName: '英语 (美国)',
  ),
  LanguageOption(
    code: 'en_GB',
    locale: Locale('en', 'GB'),
    nativeName: 'English (UK)',
    englishName: 'English (United Kingdom)',
    chineseName: '英语 (英国)',
  ),
  LanguageOption(
    code: 'ja_JP',
    locale: Locale('ja', 'JP'),
    nativeName: '日本語',
    englishName: 'Japanese (Japan)',
    chineseName: '日语 (日本)',
  ),
  LanguageOption(
    code: 'ko_KR',
    locale: Locale('ko', 'KR'),
    nativeName: '한국어',
    englishName: 'Korean (South Korea)',
    chineseName: '韩语 (韩国)',
  ),
  LanguageOption(
    code: 'fr_FR',
    locale: Locale('fr', 'FR'),
    nativeName: 'Français',
    englishName: 'French (France)',
    chineseName: '法语 (法国)',
  ),
  LanguageOption(
    code: 'de_DE',
    locale: Locale('de', 'DE'),
    nativeName: 'Deutsch',
    englishName: 'German (Germany)',
    chineseName: '德语 (德国)',
  ),
  LanguageOption(
    code: 'es_ES',
    locale: Locale('es', 'ES'),
    nativeName: 'Español (España)',
    englishName: 'Spanish (Spain)',
    chineseName: '西班牙语 (西班牙)',
  ),
  LanguageOption(
    code: 'es_MX',
    locale: Locale('es', 'MX'),
    nativeName: 'Español (México)',
    englishName: 'Spanish (Mexico)',
    chineseName: '西班牙语 (墨西哥)',
  ),
  LanguageOption(
    code: 'pt_BR',
    locale: Locale('pt', 'BR'),
    nativeName: 'Português (Brasil)',
    englishName: 'Portuguese (Brazil)',
    chineseName: '葡萄牙语 (巴西)',
  ),
  LanguageOption(
    code: 'pt_PT',
    locale: Locale('pt', 'PT'),
    nativeName: 'Português (Portugal)',
    englishName: 'Portuguese (Portugal)',
    chineseName: '葡萄牙语 (葡萄牙)',
  ),
  LanguageOption(
    code: 'ru_RU',
    locale: Locale('ru', 'RU'),
    nativeName: 'Русский',
    englishName: 'Russian (Russia)',
    chineseName: '俄语 (俄罗斯)',
  ),
  LanguageOption(
    code: 'it_IT',
    locale: Locale('it', 'IT'),
    nativeName: 'Italiano',
    englishName: 'Italian (Italy)',
    chineseName: '意大利语 (意大利)',
  ),
  LanguageOption(
    code: 'nl_NL',
    locale: Locale('nl', 'NL'),
    nativeName: 'Nederlands',
    englishName: 'Dutch (Netherlands)',
    chineseName: '荷兰语 (荷兰)',
  ),
  LanguageOption(
    code: 'pl_PL',
    locale: Locale('pl', 'PL'),
    nativeName: 'Polski',
    englishName: 'Polish (Poland)',
    chineseName: '波兰语 (波兰)',
  ),
  LanguageOption(
    code: 'tr_TR',
    locale: Locale('tr', 'TR'),
    nativeName: 'Türkçe',
    englishName: 'Turkish (Turkey)',
    chineseName: '土耳其语 (土耳其)',
  ),
  LanguageOption(
    code: 'ar_SA',
    locale: Locale('ar', 'SA'),
    nativeName: 'العربية (السعودية)',
    englishName: 'Arabic (Saudi Arabia)',
    chineseName: '阿拉伯语 (沙特)',
  ),
  LanguageOption(
    code: 'ar_EG',
    locale: Locale('ar', 'EG'),
    nativeName: 'العربية (مصر)',
    englishName: 'Arabic (Egypt)',
    chineseName: '阿拉伯语 (埃及)',
  ),
  LanguageOption(
    code: 'hi_IN',
    locale: Locale('hi', 'IN'),
    nativeName: 'हिन्दी',
    englishName: 'Hindi (India)',
    chineseName: '印地语 (印度)',
  ),
  LanguageOption(
    code: 'bn_BD',
    locale: Locale('bn', 'BD'),
    nativeName: 'বাংলা',
    englishName: 'Bengali (Bangladesh)',
    chineseName: '孟加拉语 (孟加拉国)',
  ),
  LanguageOption(
    code: 'id_ID',
    locale: Locale('id', 'ID'),
    nativeName: 'Bahasa Indonesia',
    englishName: 'Indonesian (Indonesia)',
    chineseName: '印度尼西亚语',
  ),
  LanguageOption(
    code: 'ms_MY',
    locale: Locale('ms', 'MY'),
    nativeName: 'Bahasa Melayu',
    englishName: 'Malay (Malaysia)',
    chineseName: '马来语 (马来西亚)',
  ),
  LanguageOption(
    code: 'vi_VN',
    locale: Locale('vi', 'VN'),
    nativeName: 'Tiếng Việt',
    englishName: 'Vietnamese (Vietnam)',
    chineseName: '越南语 (越南)',
  ),
  LanguageOption(
    code: 'th_TH',
    locale: Locale('th', 'TH'),
    nativeName: 'ไทย',
    englishName: 'Thai (Thailand)',
    chineseName: '泰语 (泰国)',
  ),
  LanguageOption(
    code: 'fil_PH',
    locale: Locale('fil', 'PH'),
    nativeName: 'Filipino',
    englishName: 'Filipino (Philippines)',
    chineseName: '菲律宾语',
  ),
  LanguageOption(
    code: 'uk_UA',
    locale: Locale('uk', 'UA'),
    nativeName: 'Українська',
    englishName: 'Ukrainian (Ukraine)',
    chineseName: '乌克兰语',
  ),
  LanguageOption(
    code: 'ro_RO',
    locale: Locale('ro', 'RO'),
    nativeName: 'Română',
    englishName: 'Romanian (Romania)',
    chineseName: '罗马尼亚语',
  ),
  LanguageOption(
    code: 'cs_CZ',
    locale: Locale('cs', 'CZ'),
    nativeName: 'Čeština',
    englishName: 'Czech (Czechia)',
    chineseName: '捷克语',
  ),
  LanguageOption(
    code: 'el_GR',
    locale: Locale('el', 'GR'),
    nativeName: 'Ελληνικά',
    englishName: 'Greek (Greece)',
    chineseName: '希腊语',
  ),
  LanguageOption(
    code: 'hu_HU',
    locale: Locale('hu', 'HU'),
    nativeName: 'Magyar',
    englishName: 'Hungarian (Hungary)',
    chineseName: '匈牙利语',
  ),
  LanguageOption(
    code: 'sv_SE',
    locale: Locale('sv', 'SE'),
    nativeName: 'Svenska',
    englishName: 'Swedish (Sweden)',
    chineseName: '瑞典语',
  ),
  LanguageOption(
    code: 'da_DK',
    locale: Locale('da', 'DK'),
    nativeName: 'Dansk',
    englishName: 'Danish (Denmark)',
    chineseName: '丹麦语',
  ),
  LanguageOption(
    code: 'fi_FI',
    locale: Locale('fi', 'FI'),
    nativeName: 'Suomi',
    englishName: 'Finnish (Finland)',
    chineseName: '芬兰语',
  ),
  LanguageOption(
    code: 'nb_NO',
    locale: Locale('nb', 'NO'),
    nativeName: 'Norsk Bokmål',
    englishName: 'Norwegian Bokmal (Norway)',
    chineseName: '挪威语',
  ),
  LanguageOption(
    code: 'he_IL',
    locale: Locale('he', 'IL'),
    nativeName: 'עברית',
    englishName: 'Hebrew (Israel)',
    chineseName: '希伯来语',
  ),
  LanguageOption(
    code: 'fa_IR',
    locale: Locale('fa', 'IR'),
    nativeName: 'فارسی',
    englishName: 'Persian (Iran)',
    chineseName: '波斯语',
  ),
  LanguageOption(
    code: 'ur_PK',
    locale: Locale('ur', 'PK'),
    nativeName: 'اردو',
    englishName: 'Urdu (Pakistan)',
    chineseName: '乌尔都语',
  ),
  LanguageOption(
    code: 'sw_KE',
    locale: Locale('sw', 'KE'),
    nativeName: 'Kiswahili',
    englishName: 'Swahili (Kenya)',
    chineseName: '斯瓦希里语',
  ),
  LanguageOption(
    code: 'ta_IN',
    locale: Locale('ta', 'IN'),
    nativeName: 'தமிழ்',
    englishName: 'Tamil (India)',
    chineseName: '泰米尔语',
  ),
  LanguageOption(
    code: 'te_IN',
    locale: Locale('te', 'IN'),
    nativeName: 'తెలుగు',
    englishName: 'Telugu (India)',
    chineseName: '泰卢固语',
  ),
  LanguageOption(
    code: 'mr_IN',
    locale: Locale('mr', 'IN'),
    nativeName: 'मराठी',
    englishName: 'Marathi (India)',
    chineseName: '马拉地语',
  ),
  LanguageOption(
    code: 'pa_IN',
    locale: Locale('pa', 'IN'),
    nativeName: 'ਪੰਜਾਬੀ',
    englishName: 'Punjabi (India)',
    chineseName: '旁遮普语',
  ),
  LanguageOption(
    code: 'sk_SK',
    locale: Locale('sk', 'SK'),
    nativeName: 'Slovenčina',
    englishName: 'Slovak (Slovakia)',
    chineseName: '斯洛伐克语',
  ),
  LanguageOption(
    code: 'bg_BG',
    locale: Locale('bg', 'BG'),
    nativeName: 'Български',
    englishName: 'Bulgarian (Bulgaria)',
    chineseName: '保加利亚语',
  ),
  LanguageOption(
    code: 'hr_HR',
    locale: Locale('hr', 'HR'),
    nativeName: 'Hrvatski',
    englishName: 'Croatian (Croatia)',
    chineseName: '克罗地亚语',
  ),
  LanguageOption(
    code: 'sr_RS',
    locale: Locale('sr', 'RS'),
    nativeName: 'Српски',
    englishName: 'Serbian (Serbia)',
    chineseName: '塞尔维亚语',
  ),
  LanguageOption(
    code: 'ca_ES',
    locale: Locale('ca', 'ES'),
    nativeName: 'Català',
    englishName: 'Catalan (Spain)',
    chineseName: '加泰罗尼亚语',
  ),
  LanguageOption(
    code: 'kk_KZ',
    locale: Locale('kk', 'KZ'),
    nativeName: 'Қазақ тілі',
    englishName: 'Kazakh (Kazakhstan)',
    chineseName: '哈萨克语',
  ),
  LanguageOption(
    code: 'af_ZA',
    locale: Locale('af', 'ZA'),
    nativeName: 'Afrikaans',
    englishName: 'Afrikaans (South Africa)',
    chineseName: '南非荷兰语',
  ),
  LanguageOption(
    code: 'am_ET',
    locale: Locale('am', 'ET'),
    nativeName: 'አማርኛ',
    englishName: 'Amharic (Ethiopia)',
    chineseName: '阿姆哈拉语',
  ),
  LanguageOption(
    code: 'as_IN',
    locale: Locale('as', 'IN'),
    nativeName: 'অসমীয়া',
    englishName: 'Assamese (India)',
    chineseName: '阿萨姆语',
  ),
  LanguageOption(
    code: 'az_AZ',
    locale: Locale('az', 'AZ'),
    nativeName: 'Azərbaycan dili',
    englishName: 'Azerbaijani (Azerbaijan)',
    chineseName: '阿塞拜疆语',
  ),
  LanguageOption(
    code: 'be_BY',
    locale: Locale('be', 'BY'),
    nativeName: 'Беларуская',
    englishName: 'Belarusian (Belarus)',
    chineseName: '白俄罗斯语',
  ),
  LanguageOption(
    code: 'bo_CN',
    locale: Locale('bo', 'CN'),
    nativeName: 'བོད་སྐད།',
    englishName: 'Tibetan (China)',
    chineseName: '藏语',
  ),
  LanguageOption(
    code: 'bs_BA',
    locale: Locale('bs', 'BA'),
    nativeName: 'Bosanski',
    englishName: 'Bosnian (Bosnia and Herzegovina)',
    chineseName: '波斯尼亚语',
  ),
  LanguageOption(
    code: 'cy_GB',
    locale: Locale('cy', 'GB'),
    nativeName: 'Cymraeg',
    englishName: 'Welsh (United Kingdom)',
    chineseName: '威尔士语',
  ),
  LanguageOption(
    code: 'et_EE',
    locale: Locale('et', 'EE'),
    nativeName: 'Eesti',
    englishName: 'Estonian (Estonia)',
    chineseName: '爱沙尼亚语',
  ),
  LanguageOption(
    code: 'eu_ES',
    locale: Locale('eu', 'ES'),
    nativeName: 'Euskara',
    englishName: 'Basque (Spain)',
    chineseName: '巴斯克语',
  ),
  LanguageOption(
    code: 'ga_IE',
    locale: Locale('ga', 'IE'),
    nativeName: 'Gaeilge',
    englishName: 'Irish (Ireland)',
    chineseName: '爱尔兰语',
  ),
  LanguageOption(
    code: 'gl_ES',
    locale: Locale('gl', 'ES'),
    nativeName: 'Galego',
    englishName: 'Galician (Spain)',
    chineseName: '加利西亚语',
  ),
  LanguageOption(
    code: 'gsw_CH',
    locale: Locale('gsw', 'CH'),
    nativeName: 'Schwiizertüütsch',
    englishName: 'Swiss German (Switzerland)',
    chineseName: '瑞士德语',
  ),
  LanguageOption(
    code: 'gu_IN',
    locale: Locale('gu', 'IN'),
    nativeName: 'ગુજરાતી',
    englishName: 'Gujarati (India)',
    chineseName: '古吉拉特语',
  ),
  LanguageOption(
    code: 'hy_AM',
    locale: Locale('hy', 'AM'),
    nativeName: 'Հայերեն',
    englishName: 'Armenian (Armenia)',
    chineseName: '亚美尼亚语',
  ),
  LanguageOption(
    code: 'is_IS',
    locale: Locale('is', 'IS'),
    nativeName: 'Íslenska',
    englishName: 'Icelandic (Iceland)',
    chineseName: '冰岛语',
  ),
  LanguageOption(
    code: 'ka_GE',
    locale: Locale('ka', 'GE'),
    nativeName: 'ქართული',
    englishName: 'Georgian (Georgia)',
    chineseName: '格鲁吉亚语',
  ),
  LanguageOption(
    code: 'km_KH',
    locale: Locale('km', 'KH'),
    nativeName: 'ខ្មែរ',
    englishName: 'Khmer (Cambodia)',
    chineseName: '高棉语',
  ),
  LanguageOption(
    code: 'kn_IN',
    locale: Locale('kn', 'IN'),
    nativeName: 'ಕನ್ನಡ',
    englishName: 'Kannada (India)',
    chineseName: '卡纳达语',
  ),
  LanguageOption(
    code: 'ky_KG',
    locale: Locale('ky', 'KG'),
    nativeName: 'Кыргызча',
    englishName: 'Kyrgyz (Kyrgyzstan)',
    chineseName: '吉尔吉斯语',
  ),
  LanguageOption(
    code: 'lo_LA',
    locale: Locale('lo', 'LA'),
    nativeName: 'ລາວ',
    englishName: 'Lao (Laos)',
    chineseName: '老挝语',
  ),
  LanguageOption(
    code: 'lt_LT',
    locale: Locale('lt', 'LT'),
    nativeName: 'Lietuvių',
    englishName: 'Lithuanian (Lithuania)',
    chineseName: '立陶宛语',
  ),
  LanguageOption(
    code: 'lv_LV',
    locale: Locale('lv', 'LV'),
    nativeName: 'Latviešu',
    englishName: 'Latvian (Latvia)',
    chineseName: '拉脱维亚语',
  ),
  LanguageOption(
    code: 'mk_MK',
    locale: Locale('mk', 'MK'),
    nativeName: 'Македонски',
    englishName: 'Macedonian (North Macedonia)',
    chineseName: '马其顿语',
  ),
  LanguageOption(
    code: 'ml_IN',
    locale: Locale('ml', 'IN'),
    nativeName: 'മലയാളം',
    englishName: 'Malayalam (India)',
    chineseName: '马拉雅拉姆语',
  ),
  LanguageOption(
    code: 'mn_MN',
    locale: Locale('mn', 'MN'),
    nativeName: 'Монгол',
    englishName: 'Mongolian (Mongolia)',
    chineseName: '蒙古语',
  ),
  LanguageOption(
    code: 'my_MM',
    locale: Locale('my', 'MM'),
    nativeName: 'မြန်မာ',
    englishName: 'Burmese (Myanmar)',
    chineseName: '缅甸语',
  ),
  LanguageOption(
    code: 'ne_NP',
    locale: Locale('ne', 'NP'),
    nativeName: 'नेपाली',
    englishName: 'Nepali (Nepal)',
    chineseName: '尼泊尔语',
  ),
  LanguageOption(
    code: 'or_IN',
    locale: Locale('or', 'IN'),
    nativeName: 'ଓଡ଼ିଆ',
    englishName: 'Odia (India)',
    chineseName: '奥里亚语',
  ),
  LanguageOption(
    code: 'es_CL',
    locale: Locale('es', 'CL'),
    nativeName: 'Español (Chile)',
    englishName: 'Spanish (Chile)',
    chineseName: '西班牙语 (智利)',
  ),
  LanguageOption(
    code: 'si_LK',
    locale: Locale('si', 'LK'),
    nativeName: 'සිංහල',
    englishName: 'Sinhala (Sri Lanka)',
    chineseName: '僧伽罗语',
  ),
  LanguageOption(
    code: 'sl_SI',
    locale: Locale('sl', 'SI'),
    nativeName: 'Slovenščina',
    englishName: 'Slovenian (Slovenia)',
    chineseName: '斯洛文尼亚语',
  ),
  LanguageOption(
    code: 'sq_AL',
    locale: Locale('sq', 'AL'),
    nativeName: 'Shqip',
    englishName: 'Albanian (Albania)',
    chineseName: '阿尔巴尼亚语',
  ),
  LanguageOption(
    code: 'ug_CN',
    locale: Locale('ug', 'CN'),
    nativeName: 'ئۇيغۇرچە',
    englishName: 'Uyghur (China)',
    chineseName: '维吾尔语',
  ),
  LanguageOption(
    code: 'uz_UZ',
    locale: Locale('uz', 'UZ'),
    nativeName: 'Oʻzbekcha',
    englishName: 'Uzbek (Uzbekistan)',
    chineseName: '乌兹别克语',
  ),
  LanguageOption(
    code: 'zu_ZA',
    locale: Locale('zu', 'ZA'),
    nativeName: 'isiZulu',
    englishName: 'Zulu (South Africa)',
    chineseName: '祖鲁语',
  ),
  LanguageOption(
    code: 'tl_PH',
    locale: Locale('tl', 'PH'),
    nativeName: 'Tagalog',
    englishName: 'Tagalog (Philippines)',
    chineseName: '他加禄语',
  ),
  LanguageOption(
    code: 'no_NO',
    locale: Locale('no', 'NO'),
    nativeName: 'Norsk',
    englishName: 'Norwegian (Norway)',
    chineseName: '挪威语 (通用)',
  ),
  LanguageOption(
    code: 'en_AU',
    locale: Locale('en', 'AU'),
    nativeName: 'English (Australia)',
    englishName: 'English (Australia)',
    chineseName: '英语 (澳大利亚)',
  ),
  LanguageOption(
    code: 'en_CA',
    locale: Locale('en', 'CA'),
    nativeName: 'English (Canada)',
    englishName: 'English (Canada)',
    chineseName: '英语 (加拿大)',
  ),
  LanguageOption(
    code: 'en_IN',
    locale: Locale('en', 'IN'),
    nativeName: 'English (India)',
    englishName: 'English (India)',
    chineseName: '英语 (印度)',
  ),
  LanguageOption(
    code: 'en_SG',
    locale: Locale('en', 'SG'),
    nativeName: 'English (Singapore)',
    englishName: 'English (Singapore)',
    chineseName: '英语 (新加坡)',
  ),
  LanguageOption(
    code: 'fr_CA',
    locale: Locale('fr', 'CA'),
    nativeName: 'Français (Canada)',
    englishName: 'French (Canada)',
    chineseName: '法语 (加拿大)',
  ),
  LanguageOption(
    code: 'fr_CH',
    locale: Locale('fr', 'CH'),
    nativeName: 'Français (Suisse)',
    englishName: 'French (Switzerland)',
    chineseName: '法语 (瑞士)',
  ),
  LanguageOption(
    code: 'de_AT',
    locale: Locale('de', 'AT'),
    nativeName: 'Deutsch (Österreich)',
    englishName: 'German (Austria)',
    chineseName: '德语 (奥地利)',
  ),
  LanguageOption(
    code: 'de_CH',
    locale: Locale('de', 'CH'),
    nativeName: 'Deutsch (Schweiz)',
    englishName: 'German (Switzerland)',
    chineseName: '德语 (瑞士)',
  ),
  LanguageOption(
    code: 'es_AR',
    locale: Locale('es', 'AR'),
    nativeName: 'Español (Argentina)',
    englishName: 'Spanish (Argentina)',
    chineseName: '西班牙语 (阿根廷)',
  ),
  LanguageOption(
    code: 'es_CO',
    locale: Locale('es', 'CO'),
    nativeName: 'Español (Colombia)',
    englishName: 'Spanish (Colombia)',
    chineseName: '西班牙语 (哥伦比亚)',
  ),
  LanguageOption(
    code: 'ar_AE',
    locale: Locale('ar', 'AE'),
    nativeName: 'العربية (الإمارات)',
    englishName: 'Arabic (UAE)',
    chineseName: '阿拉伯语 (阿联酋)',
  ),
  LanguageOption(
    code: 'nl_BE',
    locale: Locale('nl', 'BE'),
    nativeName: 'Nederlands (België)',
    englishName: 'Dutch (Belgium)',
    chineseName: '荷兰语 (比利时)',
  ),
];

/// Resolves a persisted preference `localeCode` (`'system'` or `'xx_YY'`) into
/// an effective Flutter [Locale], preferring the device system locale.
Locale? resolvePreferredLocale(String localeCode) {
  if (localeCode == 'system' || localeCode.isEmpty) {
    return null;
  }
  final match = kTop100Languages.where((l) => l.code == localeCode).firstOrNull;
  return match?.locale;
}

/// Maps the system [deviceLocale] cleanly onto the supported locale list.
Locale resolveSystemFallbackLocale(
  Locale? deviceLocale,
  Iterable<Locale> supportedLocales,
) {
  final target = deviceLocale ?? PlatformDispatcher.instance.locale;
  for (final candidate in supportedLocales) {
    if (candidate.languageCode == target.languageCode &&
        candidate.countryCode == target.countryCode) {
      return candidate;
    }
  }
  for (final candidate in supportedLocales) {
    if (candidate.languageCode == target.languageCode) {
      // Distinguish Traditional Chinese by script or region when matching `zh`.
      if (target.languageCode == 'zh' &&
          (target.scriptCode == 'Hant' ||
              target.countryCode == 'TW' ||
              target.countryCode == 'HK' ||
              target.countryCode == 'MO')) {
        return const Locale('zh', 'TW');
      }
      return candidate;
    }
  }
  return const Locale('en', 'US');
}

/// Provides localized copy across the entire app, prioritizing system locale.
class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('zh', 'CN'));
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
    for (final lang in kTop100Languages) lang.locale,
  ];

  String get _bucket {
    final lang = locale.languageCode.toLowerCase();
    if (lang == 'zh') {
      final cc = locale.countryCode?.toUpperCase();
      final sc = locale.scriptCode?.toLowerCase();
      if (sc == 'hant' || cc == 'TW' || cc == 'HK' || cc == 'MO') {
        return 'zh_Hant';
      }
      return 'zh';
    }
    if (_localizedStrings.containsKey(lang)) {
      return lang;
    }
    return 'en';
  }

  String _tr(String key) {
    final map = _localizedStrings[_bucket] ?? _localizedStrings['en']!;
    return map[key] ?? _localizedStrings['en']![key] ?? key;
  }

  String get tabFeed => _tr('tabFeed');
  String get tabLibrary => _tr('tabLibrary');
  String get tabLocalLibrary => _tr('tabLocalLibrary');
  String get tabNetworkLibrary => _tr('tabNetworkLibrary');
  String get tabSettings => _tr('tabSettings');

  // Settings
  String get settingsTitle => _tr('settingsTitle');
  String get sectionAppearanceLanguage => _tr('sectionAppearanceLanguage');
  String get themeTitle => _tr('themeTitle');
  String get languageTitle => _tr('languageTitle');
  String get followSystem => _tr('followSystem');
  String get followSystemSubtitle => _tr('followSystemSubtitle');
  String get searchLanguageHint => _tr('searchLanguageHint');
  String get languagePickerTitle => _tr('languagePickerTitle');

  String themeName(AppThemePreset preset) => switch (preset) {
        AppThemePreset.iosDark => _tr('themeIosDark'),
        AppThemePreset.iosLight => _tr('themeIosLight'),
        AppThemePreset.obsidianGold => _tr('themeObsidian'),
        AppThemePreset.auroraTeal => _tr('themeAurora'),
        AppThemePreset.sakuraVelvet => _tr('themeSakura'),
        AppThemePreset.catppuccinMocha => _tr('themeCatppuccin'),
        AppThemePreset.tokyoNight => _tr('themeTokyoNight'),
        AppThemePreset.nordFrost => _tr('themeNordFrost'),
        AppThemePreset.rosePineDawn => _tr('themeRosePineDawn'),
        AppThemePreset.everforestDark => _tr('themeEverforest'),
      };

  String get sectionPlaybackStorage => _tr('sectionPlaybackStorage');
  String get deleteMoveToTrashTitle => _tr('deleteMoveToTrashTitle');
  String get deleteMoveToTrashSubtitle => _tr('deleteMoveToTrashSubtitle');
  String get deletePermanentTitle => _tr('deletePermanentTitle');
  String get deletePermanentSubtitle => _tr('deletePermanentSubtitle');
  String get thumbnailCacheTitle => _tr('thumbnailCacheTitle');
  String thumbnailCacheSubtitle(String sizeMb) =>
      _tr('thumbnailCacheSubtitle').replaceAll('{size}', sizeMb);
  String get clearCacheButton => _tr('clearCacheButton');
  String get cacheClearedSnack => _tr('cacheClearedSnack');

  String get sectionPrivacy => _tr('sectionPrivacy');
  String get privacyCurtainTitle => _tr('privacyCurtainTitle');
  String get privacyCurtainSubtitle => _tr('privacyCurtainSubtitle');
  String get secureScreenTitle => _tr('secureScreenTitle');
  String get secureScreenSubtitle => _tr('secureScreenSubtitle');
  String get appLockTitle => _tr('appLockTitle');
  String get appLockSubtitle => _tr('appLockSubtitle');
  String get biometricTitle => _tr('biometricTitle');

  String get sectionAiEngine => _tr('sectionAiEngine');
  String get aiSubtitle => _tr('aiSubtitle');
  String get saveAndTestConnection => _tr('saveAndTestConnection');
  String get testingConnection => _tr('testingConnection');

  // Feed & Options
  String get favorite => _tr('favorite');
  String get favorited => _tr('favorited');
  String get notInterested => _tr('notInterested');
  String get undoNotInterested => _tr('undoNotInterested');
  String get markedNotInterestedSnack => _tr('markedNotInterestedSnack');
  String get undoAction => _tr('undoAction');
  String get manageTags => _tr('manageTags');
  String get tagInputHint => _tr('tagInputHint');
  String get addTagButton => _tr('addTagButton');
  String get saveButton => _tr('saveButton');
  String get existingTagsTitle => _tr('existingTagsTitle');
  String get enterFullscreen => _tr('enterFullscreen');
  String get exitFullscreen => _tr('exitFullscreen');
  String get exitClearScreen => _tr('exitClearScreen');
  String get audioOnlyHeader => _tr('audioOnlyHeader');
  String get switchToVideo => _tr('switchToVideo');
  String get emptyFeedTitle => _tr('emptyFeedTitle');
  String get emptyFeedSubtitle => _tr('emptyFeedSubtitle');
  String get scanLocalNow => _tr('scanLocalNow');
  String get goToLibrary => _tr('goToLibrary');
  String get viewsUnit => _tr('viewsUnit');

  // Library
  String get libraryTitle => _tr('libraryTitle');
  String get localLibraryTitle => _tr('localLibraryTitle');
  String get networkLibraryTitle => _tr('networkLibraryTitle');
  String get allSources => _tr('allSources');
  String get filterAll => _tr('filterAll');
  String get filterFavorites => _tr('filterFavorites');
  String get filterDisliked => _tr('filterDisliked');
  String get filterTrash => _tr('filterTrash');
  String get searchLibraryHint => _tr('searchLibraryHint');
  String get tagMatchAny => _tr('tagMatchAny');
  String get tagMatchAll => _tr('tagMatchAll');
  String get clearTagFilter => _tr('clearTagFilter');
  String get batchSelect => _tr('batchSelect');
  String get exitBatchSelect => _tr('exitBatchSelect');
  String get selectAll => _tr('selectAll');
  String get deselectAll => _tr('deselectAll');
  String get restoreInterested => _tr('restoreInterested');
  String get deleteSelected => _tr('deleteSelected');
  String get autoPlayNext => _tr('autoPlayNext');
  String get autoPlayNextHint => _tr('autoPlayNextHint');
  String get cleanupToTrash => _tr('cleanupToTrash');
  String get tagFilterLabel => _tr('tagFilterLabel');

  String currentLanguageDisplayName(String localeCode) {
    if (localeCode == 'system') {
      final sys = kTop100Languages
          .where((l) => l.locale.languageCode == locale.languageCode)
          .firstOrNull;
      final label = sys?.nativeName ?? locale.toLanguageTag();
      return '${_tr('followSystemShort')} · $label';
    }
    final found =
        kTop100Languages.where((l) => l.code == localeCode).firstOrNull;
    return found?.nativeName ?? localeCode;
  }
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

const Map<String, Map<String, String>> _localizedStrings = {
  'zh': {
    'tabFeed': '刷片',
    'tabLibrary': '媒体库',
    'tabLocalLibrary': '本地库',
    'tabNetworkLibrary': '网络库',
    'tabSettings': '设置',
    'settingsTitle': '设置',
    'sectionAppearanceLanguage': '外观与语言',
    'themeTitle': '界面主题',
    'languageTitle': '应用语言',
    'followSystem': '跟随系统（优先）',
    'followSystemShort': '跟随系统',
    'followSystemSubtitle': '自动匹配设备系统语言，也可从前 100 种国家/地区语言中选择',
    'searchLanguageHint': '搜索国家或语言名称…',
    'languagePickerTitle': '选择语言 (前 100 国家/地区)',
    'themeIosDark': 'iOS 深色',
    'themeIosLight': 'iOS 浅色',
    'themeObsidian': '影院黑金',
    'themeAurora': '极光青曜',
    'themeSakura': '柔雾绯樱',
    'themeCatppuccin': 'Catppuccin 摩卡',
    'themeTokyoNight': '东京夜色',
    'themeNordFrost': '北欧冰霜',
    'themeRosePineDawn': '玫瑰松晨曦',
    'themeEverforest': '常青森林',
    'sectionPlaybackStorage': '删除策略与缓存',
    'deleteMoveToTrashTitle': '移入 .swipe_trash（推荐防误删）',
    'deleteMoveToTrashSubtitle': '清理后可前往待清理箱恢复或统一清空',
    'deletePermanentTitle': '二次确认后彻底删除',
    'deletePermanentSubtitle': '直接从本地存储或 NAS 物理删除，不可恢复',
    'thumbnailCacheTitle': '封面缩略图缓存',
    'thumbnailCacheSubtitle': '.nomedia 隔离 · 上限 500 MB · 已占用 {size} MB',
    'clearCacheButton': '清理',
    'cacheClearedSnack': '已清空封面缩略图缓存',
    'sectionPrivacy': '隐私与安全保护',
    'privacyCurtainTitle': '切后台模糊遮罩并暂停',
    'privacyCurtainSubtitle': '离开应用瞬间模糊屏幕，防止旁人窥屏',
    'secureScreenTitle': '防截屏与隐藏后台预览',
    'secureScreenSubtitle': 'Android 多任务卡片不显示当前画面',
    'appLockTitle': '应用隐私锁（PIN 码）',
    'appLockSubtitle': '冷启动或返回前台时要求解锁',
    'biometricTitle': '允许指纹 / 面容生物识别',
    'sectionAiEngine': '本地 AI 识片配置',
    'aiSubtitle': '仅连接局域网 Ollama / LM Studio，私密视频绝不上传公网。',
    'saveAndTestConnection': '保存并测试连接',
    'testingConnection': '测试中...',
    'favorite': '收藏',
    'favorited': '已收藏',
    'notInterested': '不感兴趣',
    'undoNotInterested': '取消不感兴趣',
    'markedNotInterestedSnack': '已标记不感兴趣',
    'undoAction': '撤销',
    'manageTags': '管理标签',
    'tagInputHint': '输入标签（可用逗号分隔）…',
    'addTagButton': '添加',
    'saveButton': '保存',
    'existingTagsTitle': '已有标签',
    'enterFullscreen': '全屏观看',
    'exitFullscreen': '退出全屏',
    'exitClearScreen': '退出清屏',
    'audioOnlyHeader': '听视频模式 · 后台持续播放',
    'switchToVideo': '切回画面',
    'emptyFeedTitle': '还没有可刷的视频',
    'emptyFeedSubtitle': '前往“媒体库”添加本地文件夹或局域网 NAS (SMB) 共享，即可流畅刷片。',
    'scanLocalNow': '一键加载本机视频',
    'goToLibrary': '前往媒体库',
    'viewsUnit': '次',
    'libraryTitle': '媒体库',
    'localLibraryTitle': '本地库',
    'networkLibraryTitle': '网络库',
    'allSources': '全部源',
    'filterAll': '全部',
    'filterFavorites': '收藏',
    'filterDisliked': '不感兴趣',
    'filterTrash': '待清理箱',
    'searchLibraryHint': '搜索片名或标签…',
    'tagMatchAny': '满足任一',
    'tagMatchAll': '同时满足',
    'clearTagFilter': '清除标签筛选',
    'batchSelect': '批量选择',
    'exitBatchSelect': '退出多选',
    'selectAll': '全选',
    'deselectAll': '取消全选',
    'restoreInterested': '恢复推荐',
    'deleteSelected': '删除所选',
    'autoPlayNext': '自动播放',
    'autoPlayNextHint': '播完自动切换到下一个视频',
    'cleanupToTrash': '清理 / 移至待清理箱',
    'tagFilterLabel': '标签',
  },
  'zh_Hant': {
    'tabFeed': '刷片',
    'tabLibrary': '媒體庫',
    'tabSettings': '設定',
    'settingsTitle': '設定',
    'sectionAppearanceLanguage': '外觀與語言',
    'themeTitle': '介面主題',
    'languageTitle': '應用程式語言',
    'followSystem': '跟隨系統（優先）',
    'followSystemShort': '跟隨系統',
    'followSystemSubtitle': '自動符合裝置語言，或從前 100 個國家/地區語言中選擇',
    'searchLanguageHint': '搜尋國家或語言…',
    'languagePickerTitle': '選擇語言 (前 100 國家/地區)',
    'themeIosDark': 'iOS 深色',
    'themeIosLight': 'iOS 淺色',
    'themeObsidian': '劇院黑金',
    'themeAurora': '極光青曜',
    'themeSakura': '柔霧緋櫻',
    'themeCatppuccin': 'Catppuccin 摩卡',
    'themeTokyoNight': '東京夜色',
    'themeNordFrost': '北歐冰霜',
    'themeRosePineDawn': '玫瑰松晨曦',
    'themeEverforest': '常青森林',
    'sectionPlaybackStorage': '刪除原則與快取',
    'deleteMoveToTrashTitle': '移至 .swipe_trash（建議防誤刪）',
    'deleteMoveToTrashSubtitle': '清除後可於待清理區復原或統一清除',
    'deletePermanentTitle': '二次確認後永久刪除',
    'deletePermanentSubtitle': '直接從本機或 NAS 永久刪除，無法復原',
    'thumbnailCacheTitle': '影片縮圖快取',
    'thumbnailCacheSubtitle': '.nomedia 隔離 · 上限 500 MB · 已使用 {size} MB',
    'clearCacheButton': '清理',
    'cacheClearedSnack': '已清空縮圖快取',
    'sectionPrivacy': '隱私與安全保護',
    'privacyCurtainTitle': '切換背景模糊遮罩並暫停',
    'privacyCurtainSubtitle': '切換應用瞬間模糊畫面，防止窺視',
    'secureScreenTitle': '禁止截圖與隱藏多工預覽',
    'secureScreenSubtitle': 'Android 最近工作卡片不顯示影片畫面',
    'appLockTitle': '應用隱私鎖（PIN 碼）',
    'appLockSubtitle': '開啟或返回前景時需要驗證解鎖',
    'biometricTitle': '允許指紋 / 臉部辨識解鎖',
    'sectionAiEngine': '本機 AI 標記設定',
    'aiSubtitle': '僅連線區域網路 Ollama / LM Studio，絕不上傳公網。',
    'saveAndTestConnection': '儲存並測試連線',
    'testingConnection': '測試中...',
    'favorite': '收藏',
    'favorited': '已收藏',
    'notInterested': '不感興趣',
    'undoNotInterested': '取消不感興趣',
    'markedNotInterestedSnack': '已標記不感興趣',
    'undoAction': '復原',
    'manageTags': '管理標籤',
    'tagInputHint': '輸入標籤（可用逗號分隔）…',
    'addTagButton': '新增',
    'saveButton': '儲存',
    'existingTagsTitle': '現有標籤',
    'enterFullscreen': '全螢幕觀看',
    'exitFullscreen': '結束全螢幕',
    'exitClearScreen': '結束清屏',
    'audioOnlyHeader': '聽影片模式 · 背景持續播放',
    'switchToVideo': '切回畫面',
    'emptyFeedTitle': '尚無可播放的影片',
    'emptyFeedSubtitle': '前往「媒體庫」新增本機資料夾或 NAS (SMB) 共享來源。',
    'scanLocalNow': '一鍵載入本機影片',
    'goToLibrary': '前往媒體庫',
    'viewsUnit': '次',
    'libraryTitle': '媒體庫',
    'allSources': '全部來源',
    'filterAll': '全部',
    'filterFavorites': '收藏',
    'filterDisliked': '不感興趣',
    'filterTrash': '待清理區',
    'searchLibraryHint': '搜尋片名或標籤…',
    'tagMatchAny': '符合任一',
    'tagMatchAll': '全部符合',
    'clearTagFilter': '清除標籤篩選',
    'batchSelect': '批次選取',
    'exitBatchSelect': '結束多選',
    'selectAll': '全選',
    'deselectAll': '取消全選',
    'restoreInterested': '恢復推薦',
    'deleteSelected': '刪除所選',
    'autoPlayNext': '自動播放',
    'autoPlayNextHint': '播完自動切換到下一個影片',
    'cleanupToTrash': '清理 / 移至待清理區',
    'tagFilterLabel': '標籤',
  },
  'en': {
    'tabFeed': 'Feed',
    'tabLibrary': 'Library',
    'tabLocalLibrary': 'Local',
    'tabNetworkLibrary': 'Network',
    'tabSettings': 'Settings',
    'settingsTitle': 'Settings',
    'sectionAppearanceLanguage': 'Appearance & Language',
    'themeTitle': 'Theme',
    'languageTitle': 'Language',
    'followSystem': 'Follow System (Default)',
    'followSystemShort': 'System',
    'followSystemSubtitle':
        'Prioritizes device language, or pick from top 100 country languages',
    'searchLanguageHint': 'Search country or language...',
    'languagePickerTitle': 'Choose Language (Top 100)',
    'themeIosDark': 'iOS Dark',
    'themeIosLight': 'iOS Light',
    'themeObsidian': 'Cinema Gold',
    'themeAurora': 'Aurora Teal',
    'themeSakura': 'Sakura Velvet',
    'themeCatppuccin': 'Catppuccin Mocha',
    'themeTokyoNight': 'Tokyo Night',
    'themeNordFrost': 'Nord Frost',
    'themeRosePineDawn': 'Rosé Pine Dawn',
    'themeEverforest': 'Everforest Dark',
    'sectionPlaybackStorage': 'Cleanup & Cache',
    'deleteMoveToTrashTitle': 'Move to .swipe_trash (Safe)',
    'deleteMoveToTrashSubtitle': 'Recoverable inside Trash bin before purging',
    'deletePermanentTitle': 'Delete Permanently',
    'deletePermanentSubtitle':
        'Immediately removes from disk or SMB with confirmation',
    'thumbnailCacheTitle': 'Thumbnail Cache',
    'thumbnailCacheSubtitle': '.nomedia isolated · 500 MB cap · {size} MB used',
    'clearCacheButton': 'Clear',
    'cacheClearedSnack': 'Thumbnail cache cleared',
    'sectionPrivacy': 'Privacy & Security',
    'privacyCurtainTitle': 'Blur Curtain & Auto Pause',
    'privacyCurtainSubtitle': 'Covers screen instantly when switching apps',
    'secureScreenTitle': 'Block Screenshots (FLAG_SECURE)',
    'secureScreenSubtitle': 'Hides video preview in Android recent apps',
    'appLockTitle': 'App Privacy Lock (PIN)',
    'appLockSubtitle': 'Require unlock on cold start or resume',
    'biometricTitle': 'Allow Fingerprint / Face Unlock',
    'sectionAiEngine': 'Local AI Tagging (BYOK)',
    'aiSubtitle':
        'Connects to LAN Ollama / LM Studio; videos never leave your network.',
    'saveAndTestConnection': 'Save & Test Connection',
    'testingConnection': 'Testing...',
    'favorite': 'Save',
    'favorited': 'Saved',
    'notInterested': 'Not Interested',
    'undoNotInterested': 'Restore to Feed',
    'markedNotInterestedSnack': 'Marked not interested',
    'undoAction': 'Undo',
    'manageTags': 'Manage Tags',
    'tagInputHint': 'Add tag (comma-separated)...',
    'addTagButton': 'Add',
    'saveButton': 'Save',
    'existingTagsTitle': 'Existing Tags',
    'enterFullscreen': 'Fullscreen',
    'exitFullscreen': 'Exit Full',
    'exitClearScreen': 'Show UI',
    'audioOnlyHeader': 'Audio Mode · Plays in background',
    'switchToVideo': 'Back to Video',
    'emptyFeedTitle': 'No Videos Ready Yet',
    'emptyFeedSubtitle':
        'Scan device folders or add a LAN NAS (SMB) share in Library.',
    'scanLocalNow': 'Scan Device Media',
    'goToLibrary': 'Open Library',
    'viewsUnit': 'views',
    'libraryTitle': 'Library',
    'localLibraryTitle': 'Local Library',
    'networkLibraryTitle': 'Network Library',
    'allSources': 'All Sources',
    'filterAll': 'All',
    'filterFavorites': 'Saved',
    'filterDisliked': 'Disliked',
    'filterTrash': 'Trash',
    'searchLibraryHint': 'Search title or tags...',
    'tagMatchAny': 'Match Any',
    'tagMatchAll': 'Match All',
    'clearTagFilter': 'Clear Tag Filter',
    'batchSelect': 'Select',
    'exitBatchSelect': 'Done',
    'selectAll': 'Select All',
    'deselectAll': 'Deselect All',
    'restoreInterested': 'Restore',
    'deleteSelected': 'Delete Selected',
    'autoPlayNext': 'Auto-play next',
    'autoPlayNextHint': 'Move to the next video when one ends',
    'cleanupToTrash': 'Clean up / Move to trash',
    'tagFilterLabel': 'Tags',
  },
  'ja': {
    'tabFeed': 'フィード',
    'tabLibrary': 'ライブラリ',
    'tabSettings': '設定',
    'settingsTitle': '設定',
    'sectionAppearanceLanguage': '外観と言語',
    'themeTitle': 'テーマ',
    'languageTitle': '言語',
    'followSystem': 'システム設定に従う',
    'followSystemShort': 'システム',
    'followSystemSubtitle': '端末の言語を優先（上位100言語から選択可能）',
    'searchLanguageHint': '国または言語を検索…',
    'languagePickerTitle': '言語を選択 (上位100)',
    'themeIosDark': 'iOS ダーク',
    'themeIosLight': 'iOS ライト',
    'themeObsidian': 'シネマゴールド',
    'themeAurora': 'オーロラティール',
    'themeSakura': 'サクラベルベット',
    'themeCatppuccin': 'Catppuccin モカ',
    'themeTokyoNight': 'Tokyo Night',
    'themeNordFrost': 'Nord フロスト',
    'themeRosePineDawn': 'Rosé Pine Dawn',
    'themeEverforest': 'Everforest',
    'sectionPlaybackStorage': '削除とキャッシュ',
    'deleteMoveToTrashTitle': '.swipe_trash へ移動（推奨）',
    'deleteMoveToTrashSubtitle': 'ゴミ箱から復元または一括削除できます',
    'deletePermanentTitle': '確認後に完全削除',
    'deletePermanentSubtitle': '端末・NASから直接削除（復元不可）',
    'thumbnailCacheTitle': 'サムネイルキャッシュ',
    'thumbnailCacheSubtitle': '.nomedia 隔離 · 上限 500 MB · 使用中 {size} MB',
    'clearCacheButton': '消去',
    'cacheClearedSnack': 'キャッシュを消去しました',
    'sectionPrivacy': 'プライバシー保護',
    'privacyCurtainTitle': 'バックグラウンド時にぼかし＆停止',
    'privacyCurtainSubtitle': 'アプリ切替時に即座に画面を隠します',
    'secureScreenTitle': 'スクショ禁止 (FLAG_SECURE)',
    'secureScreenSubtitle': 'アプリ履歴のプレビューを非表示にします',
    'appLockTitle': 'アプリロック (PIN)',
    'appLockSubtitle': '起動や復帰時にロック解除を要求',
    'biometricTitle': '生体認証ロック解除',
    'sectionAiEngine': 'ローカル AI 設定',
    'aiSubtitle': 'LAN内の Ollama / LM Studio にのみ接続します。',
    'saveAndTestConnection': '保存して接続テスト',
    'testingConnection': 'テスト中...',
    'favorite': '保存',
    'favorited': '保存済み',
    'notInterested': '興味なし',
    'undoNotInterested': '興味なしを解除',
    'markedNotInterestedSnack': '興味なしに設定しました',
    'undoAction': '元に戻す',
    'manageTags': 'タグ管理',
    'tagInputHint': 'タグを入力（カンマ区切り）…',
    'addTagButton': '追加',
    'saveButton': '保存',
    'existingTagsTitle': '既存のタグ',
    'enterFullscreen': '全画面表示',
    'exitFullscreen': '全画面終了',
    'exitClearScreen': 'UIを表示',
    'audioOnlyHeader': '音声のみ · バックグラウンド再生対応',
    'switchToVideo': '映像に戻る',
    'emptyFeedTitle': '動画がありません',
    'emptyFeedSubtitle': 'ライブラリから端末フォルダまたはNASを追加してください。',
    'scanLocalNow': '端末動画を読み込む',
    'goToLibrary': 'ライブラリへ',
    'viewsUnit': '回',
    'libraryTitle': 'ライブラリ',
    'allSources': 'すべて',
    'filterAll': 'すべて',
    'filterFavorites': 'お気に入り',
    'filterDisliked': '興味なし',
    'filterTrash': 'ゴミ箱',
    'searchLibraryHint': 'タイトルやタグを検索…',
    'tagMatchAny': 'いずれかに一致',
    'tagMatchAll': 'すべてに一致',
    'clearTagFilter': 'タグ絞り込みを解除',
    'batchSelect': '複数選択',
    'exitBatchSelect': '選択終了',
    'selectAll': 'すべて選択',
    'deselectAll': '選択解除',
    'restoreInterested': 'おすすめに復元',
    'deleteSelected': '選択を削除',
    'autoPlayNext': '自動再生',
    'autoPlayNextHint': '再生が終わると次の動画へ移動',
    'cleanupToTrash': '整理 / ゴミ箱へ移動',
    'tagFilterLabel': 'タグ',
  },
  'ko': {
    'tabFeed': '피드',
    'tabLibrary': '보관함',
    'tabSettings': '설정',
    'settingsTitle': '설정',
    'sectionAppearanceLanguage': '테마 및 언어',
    'themeTitle': '테마',
    'languageTitle': '언어',
    'followSystem': '시스템 언어 따르기',
    'followSystemShort': '시스템',
    'followSystemSubtitle': '기기 언어를 우선 사용 (상위 100개 언어 선택 가능)',
    'searchLanguageHint': '국가 또는 언어 검색…',
    'languagePickerTitle': '언어 선택 (상위 100개)',
    'themeIosDark': 'iOS 다크',
    'themeIosLight': 'iOS 라이트',
    'themeObsidian': '시네마 골드',
    'themeAurora': '오로라 틸',
    'themeSakura': '사쿠라 벨벳',
    'themeCatppuccin': 'Catppuccin 모카',
    'themeTokyoNight': 'Tokyo Night',
    'themeNordFrost': 'Nord 프로스트',
    'themeRosePineDawn': 'Rosé Pine Dawn',
    'themeEverforest': 'Everforest',
    'sectionPlaybackStorage': '삭제 및 캐시',
    'deleteMoveToTrashTitle': '.swipe_trash로 이동 (안전)',
    'deleteMoveToTrashSubtitle': '휴지통에서 복원하거나 한 번에 비울 수 있음',
    'deletePermanentTitle': '확인 후 영구 삭제',
    'deletePermanentSubtitle': '저장소나 NAS에서 즉시 삭제 (복구 불가)',
    'thumbnailCacheTitle': '썸네일 캐시',
    'thumbnailCacheSubtitle': '.nomedia 격리 · 500 MB 한도 · {size} MB 사용',
    'clearCacheButton': '비우기',
    'cacheClearedSnack': '캐시가 삭제되었습니다',
    'sectionPrivacy': '개인정보 보호',
    'privacyCurtainTitle': '백그라운드 블러 및 일시정지',
    'privacyCurtainSubtitle': '앱 전환 시 화면을 즉시 가립니다',
    'secureScreenTitle': '화면 캡처 방지 (FLAG_SECURE)',
    'secureScreenSubtitle': '최근 앱 미리보기에 화면을 숨깁니다',
    'appLockTitle': '앱 잠금 (PIN)',
    'appLockSubtitle': '실행 또는 복귀 시 잠금 해제 요구',
    'biometricTitle': '생체 인증 사용',
    'sectionAiEngine': '로컬 AI 태그 엔진',
    'aiSubtitle': '로컬 네트워크 Ollama / LM Studio에만 연결됩니다.',
    'saveAndTestConnection': '저장 및 연결 테스트',
    'testingConnection': '테스트 중...',
    'favorite': '즐겨찾기',
    'favorited': '저장됨',
    'notInterested': '관심 없음',
    'undoNotInterested': '관심 없음 해제',
    'markedNotInterestedSnack': '관심 없음으로 표시됨',
    'undoAction': '실행 취소',
    'manageTags': '태그 관리',
    'tagInputHint': '태그 입력(쉼표로 구분)…',
    'addTagButton': '추가',
    'saveButton': '저장',
    'existingTagsTitle': '기존 태그',
    'enterFullscreen': '전체화면',
    'exitFullscreen': '나가기',
    'exitClearScreen': 'UI 표시',
    'audioOnlyHeader': '오디오 전용 · 백그라운드 재생',
    'switchToVideo': '화면으로 전환',
    'emptyFeedTitle': '재생할 동영상이 없습니다',
    'emptyFeedSubtitle': '보관함에서 기기 폴더 또는 NAS(SMB)를 추가하세요.',
    'scanLocalNow': '기기 동영상 불러오기',
    'goToLibrary': '보관함 열기',
    'viewsUnit': '회',
    'libraryTitle': '보관함',
    'allSources': '전체 소스',
    'filterAll': '전체',
    'filterFavorites': '즐겨찾기',
    'filterDisliked': '관심 없음',
    'filterTrash': '휴지통',
    'searchLibraryHint': '제목 또는 태그 검색…',
    'tagMatchAny': '하나라도 일치',
    'tagMatchAll': '모두 일치',
    'clearTagFilter': '태그 필터 지우기',
    'batchSelect': '일괄 선택',
    'exitBatchSelect': '선택 종료',
    'selectAll': '전체 선택',
    'deselectAll': '선택 해제',
    'restoreInterested': '추천 복원',
    'deleteSelected': '선택 삭제',
    'autoPlayNext': '자동 재생',
    'autoPlayNextHint': '재생이 끝나면 다음 영상으로 이동',
    'cleanupToTrash': '정리 / 휴지통으로 이동',
    'tagFilterLabel': '태그',
  },
  'fr': {
    'tabFeed': 'Flux',
    'tabLibrary': 'Bibliothèque',
    'tabSettings': 'Réglages',
    'settingsTitle': 'Réglages',
    'sectionAppearanceLanguage': 'Apparence et langue',
    'themeTitle': 'Thème',
    'languageTitle': 'Langue',
    'followSystem': 'Système (par défaut)',
    'favorite': 'Favori',
    'favorited': 'Enregistré',
    'enterFullscreen': 'Plein écran',
    'exitFullscreen': 'Quitter',
    'libraryTitle': 'Bibliothèque',
    'allSources': 'Toutes sources',
    'filterAll': 'Tout',
    'filterFavorites': 'Favoris',
    'filterTrash': 'Corbeille',
  },
  'de': {
    'tabFeed': 'Feed',
    'tabLibrary': 'Mediathek',
    'tabSettings': 'Einstellungen',
    'settingsTitle': 'Einstellungen',
    'sectionAppearanceLanguage': 'Design & Sprache',
    'themeTitle': 'Design',
    'languageTitle': 'Sprache',
    'followSystem': 'Systemsprache (Standard)',
    'favorite': 'Merken',
    'favorited': 'Gemerkt',
    'enterFullscreen': 'Vollbild',
    'exitFullscreen': 'Beenden',
    'libraryTitle': 'Mediathek',
    'allSources': 'Alle Quellen',
    'filterAll': 'Alle',
    'filterFavorites': 'Favoriten',
    'filterTrash': 'Papierkorb',
  },
  'es': {
    'tabFeed': 'Inicio',
    'tabLibrary': 'Biblioteca',
    'tabSettings': 'Ajustes',
    'settingsTitle': 'Ajustes',
    'sectionAppearanceLanguage': 'Apariencia e idioma',
    'themeTitle': 'Tema',
    'languageTitle': 'Idioma',
    'followSystem': 'Idioma del sistema',
    'favorite': 'Guardar',
    'favorited': 'Guardado',
    'enterFullscreen': 'Pantalla completa',
    'exitFullscreen': 'Salir',
    'libraryTitle': 'Biblioteca',
    'allSources': 'Todas',
    'filterAll': 'Todo',
    'filterFavorites': 'Favoritos',
    'filterTrash': 'Papelera',
  },
};
