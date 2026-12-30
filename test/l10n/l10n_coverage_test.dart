import 'package:aix_player/app.dart';
import 'package:aix_player/core/config/pro_features.dart';
import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/features/settings/pro_purchase_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FixedLocalePrefsNotifier extends AppPreferencesNotifier {
  _FixedLocalePrefsNotifier(this._localeCode);
  final String _localeCode;

  @override
  AppPreferences build() => AppPreferences(
        localeCode: _localeCode,
        feedIntroDismissed: true,
      );
}

void main() {
  group('Top 20 ARB parity & quality checks', () {
    test('all Top 20 languages resolve non-empty strings and distinct names', () {
      expect(kTop20Languages.length, 20);
      for (final lang in kTop20Languages) {
        final l10n = AppLocalizations(lang.locale);
        expect(l10n.tabFeed.trim(), isNotEmpty, reason: '${lang.code} tabFeed');
        expect(l10n.tabLibrary.trim(), isNotEmpty, reason: '${lang.code} tabLibrary');
        expect(l10n.tabBrowser.trim(), isNotEmpty, reason: '${lang.code} tabBrowser');
        expect(l10n.tabSettings.trim(), isNotEmpty, reason: '${lang.code} tabSettings');
        expect(
          l10n.s.proFeatureDialogContactIntl(kGithubLicenseContactUrl),
          contains(kGithubLicenseContactUrl),
        );
      }
    });

    test('fixes known Japanese phrasing and punctuation issues', () {
      final ja = AppLocalizations(const Locale('ja', 'JP'));
      expect(ja.languagePickerTitle, contains('（'));
      expect(ja.languagePickerTitle, contains('）'));
      expect(ja.testingConnection, contains('…'));
      expect(ja.testingConnection, isNot(contains('...')));
      expect(ja.favorite, isNot(equals(ja.saveButton)));
      expect(ja.exitBatchSelect, '完了');
    });

    test('extended languages fall back cleanly to English strings', () {
      for (final lang in kExtendedLanguages) {
        final l10n = AppLocalizations(lang.locale);
        expect(l10n.tabFeed, 'Feed', reason: lang.code);
        expect(l10n.tabLibrary, 'Library', reason: lang.code);
        expect(l10n.tabBrowser, 'Browser', reason: lang.code);
        expect(l10n.tabSettings, 'Settings', reason: lang.code);
      }
    });
  });

  group('Localized UI smoke tests', () {
    testWidgets('English locale renders bottom nav with no Chinese labels', (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(InMemoryMediaStatsRepository()),
            appPreferencesProvider.overrideWith(() => _FixedLocalePrefsNotifier('en_US')),
          ],
          child: const AIxPlayerApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Feed'), findsOneWidget);
      expect(find.text('Library'), findsOneWidget);
      expect(find.text('Browser'), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('资源库'), findsNothing);
      expect(find.text('浏览器'), findsNothing);
    });

    testWidgets('Arabic locale enables RTL Directionality', (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaStatsRepositoryProvider.overrideWithValue(InMemoryMediaStatsRepository()),
            appPreferencesProvider.overrideWith(() => _FixedLocalePrefsNotifier('ar_SA')),
          ],
          child: const AIxPlayerApp(),
        ),
      );
      await tester.pumpAndSettle();

      final navBar = tester.element(find.byType(NavigationBar));
      expect(Directionality.of(navBar), TextDirection.rtl);
    });

    testWidgets('ProPurchasePage shows QQ group for zh_CN and GitHub for en_US', (tester) async {
      tester.view.physicalSize = const Size(400, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appPreferencesProvider.overrideWith(() => _FixedLocalePrefsNotifier('zh_CN')),
          ],
          child: MaterialApp(
            locale: const Locale('zh', 'CN'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const ProPurchasePage(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining(kCommunityQqGroup), findsWidgets);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appPreferencesProvider.overrideWith(() => _FixedLocalePrefsNotifier('en_US')),
          ],
          child: MaterialApp(
            locale: const Locale('en', 'US'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const ProPurchasePage(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.textContaining('Open GitHub Repository'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('Open GitHub Repository'), findsWidgets);
    });
  });
}
