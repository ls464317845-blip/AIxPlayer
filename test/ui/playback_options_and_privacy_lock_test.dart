import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/privacy/credential_vault.dart';
import 'package:aix_player/core/privacy/privacy_curtain.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/theme/app_themes.dart';
import 'package:aix_player/features/feed/feed_controller.dart';
import 'package:aix_player/features/feed/widgets/playback_options_sheet.dart';
import 'package:aix_player/features/settings/settings_page.dart';

class _InMemoryCredentialVault extends CredentialVault {
  final Map<String, String> _store = {};

  @override
  Future<void> savePin(String pin) async {
    _store['pin'] = pin;
  }

  @override
  Future<bool> hasPin() async => _store.containsKey('pin');

  @override
  Future<bool> verifyPin(String pin) async => _store['pin'] == pin;

  @override
  Future<void> clearPin() async {
    _store.remove('pin');
  }

  @override
  Future<void> saveAppPref(String key, String value) async {
    _store['pref_$key'] = value;
  }

  @override
  Future<String?> readAppPref(String key) async => _store['pref_$key'];
}

void main() {
  testWidgets(
    'playback options auto-play switch keeps updated visual state when parent theme rebuilds',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            credentialVaultProvider.overrideWithValue(_InMemoryCredentialVault()),
          ],
          child: Consumer(
            builder: (context, ref, _) {
              final prefs = ref.watch(appPreferencesProvider);
              return MaterialApp(
                theme: buildAppTheme(prefs.themePreset),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: Scaffold(
                  body: Builder(
                    builder: (btnContext) => Center(
                      child: ElevatedButton(
                        onPressed: () {
                          showPlaybackOptionsSheet(
                            context: btnContext,
                            currentRate: 1.0,
                            onSelectRate: (_) {},
                            currentMode: FeedPlaybackMode.sequential,
                            onSelectMode: (_) {},
                            isAudioOnly: false,
                            onToggleAudioOnly: (_) {},
                            isClearScreen: false,
                            onToggleClearScreen: (_) {},
                            isAutoPlayNext:
                                ref.read(appPreferencesProvider).autoPlayNext,
                            onToggleAutoPlayNext: (enabled) => ref
                                .read(appPreferencesProvider.notifier)
                                .setAutoPlayNext(enabled),
                            onCastTap: () {},
                            onDeleteTap: () {},
                            isDisliked: false,
                            onToggleDislikeTap: () {},
                            currentTags: const [],
                            onEditTagsTap: () {},
                          );
                        },
                        child: const Text('Open'),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );

      await tester.pumpAndSettle();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final sheetContainer = find.byKey(
        const Key('playback_options_sheet_container'),
      );
      expect(sheetContainer, findsOneWidget);
      expect(tester.getSize(sheetContainer).height, closeTo(300.0, 0.5));

      final switchFinder = find.byType(Switch);
      expect(switchFinder, findsOneWidget);
      expect(tester.widget<Switch>(switchFinder).value, isFalse);

      await tester.ensureVisible(switchFinder);
      await tester.pumpAndSettle();
      await tester.tap(switchFinder);
      await tester.pumpAndSettle();

      expect(tester.widget<Switch>(switchFinder).value, isTrue);

      // Scroll back to top, then pull down via drag handle to dismiss
      final topRow = find.byIcon(Icons.heart_broken_outlined);
      await tester.ensureVisible(topRow);
      await tester.pumpAndSettle();
      expect(sheetContainer, findsOneWidget);
      await tester.drag(
        find.byKey(const Key('playback_options_drag_handle')),
        const Offset(0, 140),
      );
      await tester.pumpAndSettle();
      expect(sheetContainer, findsNothing);
    },
  );

  testWidgets(
    'enabling app privacy lock saves PIN without TextEditingController disposal errors',
    (WidgetTester tester) async {
      final vault = _InMemoryCredentialVault();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            credentialVaultProvider.overrideWithValue(vault),
          ],
          child: MaterialApp(
            theme: buildAppTheme(AppThemePreset.iosDark),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('zh', 'CN'),
            home: const Scaffold(body: SettingsPage()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final appLockTitle = find.text('应用隐私锁（PIN 码）');
      final mainScrollable = find.byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
      );
      await tester.scrollUntilVisible(
        appLockTitle,
        200,
        scrollable: mainScrollable.first,
      );
      await tester.pumpAndSettle();

      final appLockRow = find.ancestor(
        of: appLockTitle,
        matching: find.byType(Row),
      );
      final appLockSwitch = find.descendant(
        of: appLockRow.first,
        matching: find.byType(Switch),
      );

      expect(tester.widget<Switch>(appLockSwitch).value, isFalse);

      await tester.tap(appLockSwitch);
      await tester.pumpAndSettle();

      expect(find.text('设置应用隐私 PIN 码'), findsOneWidget);

      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        '1234',
      );
      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(await vault.hasPin(), isTrue);
      expect(tester.widget<Switch>(appLockSwitch).value, isTrue);

      // Simulate cold restart with persisted preferences.
      final reloadedPrefs = await loadPersistedAppPreferences(vault);
      expect(reloadedPrefs.appLockEnabled, isTrue);
    },
  );

  testWidgets(
    'cold start with persisted app lock shows lock screen and requires PIN',
    (WidgetTester tester) async {
      final vault = _InMemoryCredentialVault();
      await vault.savePin('1234');
      await vault.saveAppPref('app_lock_enabled', 'true');
      final initialPrefs = await loadPersistedAppPreferences(vault);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            credentialVaultProvider.overrideWithValue(vault),
            initialAppPreferencesProvider.overrideWithValue(initialPrefs),
          ],
          child: Consumer(
            builder: (context, ref, _) {
              final prefs = ref.watch(appPreferencesProvider);
              return MaterialApp(
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                locale: const Locale('zh', 'CN'),
                home: PrivacyCurtainWrapper(
                  appLockEnabled: prefs.appLockEnabled,
                  onVerifyPin: vault.verifyPin,
                  child: const Scaffold(body: Text('Unlocked Home')),
                ),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('privacy_lock_overlay')), findsOneWidget);
      expect(find.text('AIxPlayer 已锁定'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '0000');
      await tester.tap(find.text('解锁'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('privacy_lock_overlay')), findsOneWidget);
      expect(find.text('PIN 码错误，请重试'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '1234');
      await tester.tap(find.text('解锁'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('privacy_lock_overlay')), findsNothing);
      expect(find.text('Unlocked Home'), findsOneWidget);
    },
  );
}
