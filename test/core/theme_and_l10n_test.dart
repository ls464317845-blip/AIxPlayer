import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/theme/app_themes.dart';

void main() {
  group('AppThemePreset & buildAppTheme', () {
    test('provides 10 curated themes including iOS and GitHub presets with compact bottom bar', () {
      expect(AppThemePreset.values.length, 10);
      expect(AppThemePreset.values, contains(AppThemePreset.iosDark));
      expect(AppThemePreset.values, contains(AppThemePreset.iosLight));
      expect(AppThemePreset.values, contains(AppThemePreset.catppuccinMocha));
      expect(AppThemePreset.values, contains(AppThemePreset.tokyoNight));
      expect(AppThemePreset.values, contains(AppThemePreset.nordFrost));
      expect(AppThemePreset.values, contains(AppThemePreset.rosePineDawn));
      expect(AppThemePreset.values, contains(AppThemePreset.everforestDark));

      for (final preset in AppThemePreset.values) {
        final theme = buildAppTheme(preset);
        expect(theme.navigationBarTheme.height, lessThanOrEqualTo(56));
        expect(theme.extension<AppThemeTokens>(), isNotNull);
      }
      expect(buildAppTheme(AppThemePreset.iosLight).brightness, Brightness.light);
      expect(buildAppTheme(AppThemePreset.rosePineDawn).brightness, Brightness.light);
      expect(buildAppTheme(AppThemePreset.iosDark).brightness, Brightness.dark);
    });
  });

  group('Top 20 + extended languages & system fallback', () {
    test('contains 20 priority languages plus extended languages supported by Material & Cupertino delegates', () {
      expect(kTop20Languages.length, 20);
      expect(kAllSelectableLanguages.length, greaterThan(20));
      final codes = kAllSelectableLanguages.map((e) => e.code).toSet();
      expect(codes.length, kAllSelectableLanguages.length);

      for (final option in kAllSelectableLanguages) {
        expect(
          GlobalMaterialLocalizations.delegate.isSupported(option.locale),
          isTrue,
          reason: '${option.code} must be supported by GlobalMaterialLocalizations',
        );
        expect(
          GlobalCupertinoLocalizations.delegate.isSupported(option.locale),
          isTrue,
          reason: '${option.code} must be supported by GlobalCupertinoLocalizations',
        );
      }

      expect(AppLocalizations(const Locale('ar', 'SA')).isRtl, isTrue);
      expect(AppLocalizations(const Locale('zh', 'CN')).isChinese, isTrue);
      expect(AppLocalizations(const Locale('zh', 'TW')).isChinese, isTrue);
      expect(AppLocalizations(const Locale('en', 'US')).isChinese, isFalse);
    });

    test('prioritizes system locale when preference is system', () {
      expect(resolvePreferredLocale('system'), isNull);
      expect(resolvePreferredLocale('ja_JP'), const Locale('ja', 'JP'));
      expect(resolvePreferredLocale('zh_HK'), const Locale('zh', 'TW'));

      final resolvedJa = resolveSystemFallbackLocale(
        const Locale('ja', 'JP'),
        AppLocalizations.supportedLocales,
      );
      expect(resolvedJa, const Locale('ja', 'JP'));

      final resolvedHant = resolveSystemFallbackLocale(
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
        AppLocalizations.supportedLocales,
      );
      expect(resolvedHant, const Locale('zh', 'TW'));

      final resolvedUnknown = resolveSystemFallbackLocale(
        const Locale('xx', 'ZZ'),
        AppLocalizations.supportedLocales,
      );
      expect(resolvedUnknown, const Locale('en', 'US'));
    });
  });
}
