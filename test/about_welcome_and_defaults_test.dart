import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/app.dart';
import 'package:aix_player/core/config/app_version_service.dart';
import 'package:aix_player/core/config/pro_features.dart';
import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/storage/in_memory_media_stats_repository.dart';
import 'package:aix_player/core/theme/app_themes.dart';
import 'package:aix_player/features/settings/about_app_page.dart';
import 'package:aix_player/features/settings/pro_purchase_page.dart';

void main() {
  test('4 free themes include iOS Dark/Light, Aurora Cyan, and Nebula Violet', () {
    expect(kFreeThemePresets, {
      AppThemePreset.iosDark,
      AppThemePreset.iosLight,
      AppThemePreset.auroraTeal,
      AppThemePreset.obsidianGold,
    });
    expect(AppThemePreset.values.take(4).toList(), const [
      AppThemePreset.iosDark,
      AppThemePreset.iosLight,
      AppThemePreset.auroraTeal,
      AppThemePreset.obsidianGold,
    ]);
    expect(AppThemePreset.obsidianGold.backgroundColor, const Color(0xFF0D1224));
    expect(AppThemePreset.obsidianGold.accentColor, const Color(0xFFB366FF));
    expect(AppThemePreset.iosDark.accentColor, const Color(0xFF0A84FF));
    expect(AppThemePreset.iosLight.accentColor, const Color(0xFF007AFF));
  });

  test('edge long-press defaults to fixed2xLock on both sides', () {
    const prefs = AppPreferences();
    expect(prefs.leftEdgeLongPressAction, EdgeLongPressAction.fixed2xLock);
    expect(prefs.rightEdgeLongPressAction, EdgeLongPressAction.fixed2xLock);
    expect(prefs.welcomeTrustDismissed, isFalse);
  });

  testWidgets('welcome dialog shows tagline and navigates to AboutAppPage', (tester) async {
    tester.view.physicalSize = const Size(420, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final container = ProviderContainer(
      overrides: [
        mediaStatsRepositoryProvider.overrideWithValue(
          InMemoryMediaStatsRepository(),
        ),
        initialAppPreferencesProvider.overrideWithValue(
          const AppPreferences(
            localeCode: 'zh',
            defaultStartupTab: 1,
            welcomeTrustDismissed: false,
          ),
        ),
        appVersionInfoProvider.overrideWith(
          (ref) async => const AppVersionInfo(
            version: '0.2.22',
            buildNumber: '26',
            platformLabel: 'Android',
            osVersion: 'Android 16',
            buildMode: 'Debug',
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const AIxPlayerApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('欢迎使用 AIxPlayer'), findsOneWidget);
    expect(find.text('一款比抖音还好的本地刷片播放器'), findsOneWidget);

    await tester.tap(find.byKey(const Key('welcome_view_details')));
    await tester.pumpAndSettle();

    expect(container.read(appPreferencesProvider).welcomeTrustDismissed, isTrue);
    expect(find.byType(AboutAppPage), findsOneWidget);
    expect(find.text('关于软件和作者'), findsOneWidget);
    expect(find.byKey(const Key('settings_app_version_tile')), findsOneWidget);
    expect(find.byKey(const Key('settings_check_update_tile')), findsOneWidget);
  });

  testWidgets('ProPurchasePage shows 2-tier pricing and QQ group purchase by default', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          initialAppPreferencesProvider.overrideWithValue(
            const AppPreferences(localeCode: 'zh'),
          ),
        ],
        child: MaterialApp(
          theme: buildAppTheme(AppThemePreset.obsidianGold),
          locale: const Locale('zh', 'CN'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const ProPurchasePage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('¥24.9'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('¥4.9'), findsOneWidget);
    // Current lifetime price (¥9.9) + strikethrough original price for 1-year (¥9.9).
    expect(find.text('¥9.9'), findsNWidgets(2));
    expect(find.text('¥24.9'), findsOneWidget);
    expect(find.text('¥19.9'), findsNothing);
    await tester.scrollUntilVisible(
      find.byKey(const Key('pro_purchase_copy_qq_button')),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('复制 QQ 群号 1080525648 联系购买'), findsOneWidget);
    expect(find.byKey(const Key('pro_purchase_open_mall_button')), findsNothing);
    expect(find.text('https://luhalu.cn/shop/product/30'), findsNothing);

    await tester.tap(find.byKey(const Key('pro_tier_card_lifetime')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('pro_plan_dialog_copy_qq_button')), findsOneWidget);
    expect(find.text('永久会员（¥9.9）'), findsOneWidget);
  });
}
