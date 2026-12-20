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

  group('Top 100 languages & system fallback', () {
    test('contains 100 distinct languages supported by Material & Cupertino delegates', () {
      expect(kTop100Languages.length, 100);
      final codes = kTop100Languages.map((e) => e.code).toSet();
      expect(codes.length, 100);

      for (final option in kTop100Languages) {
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
    });

    test('prioritizes system locale when preference is system', () {
      expect(resolvePreferredLocale('system'), isNull);
      expect(resolvePreferredLocale('ja_JP'), const Locale('ja', 'JP'));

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
    });
  });
}
