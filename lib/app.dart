import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/l10n/app_localizations.dart';
import 'core/layout/responsive_layout.dart';
import 'core/privacy/privacy_curtain.dart';
import 'core/providers/app_providers.dart';
import 'core/theme/app_themes.dart';
import 'features/browser/in_app_browser_page.dart';
import 'features/feed/feed_page.dart';
import 'features/library/resource_hub_page.dart';
import 'features/settings/settings_page.dart';

/// Root application widget with adaptive phone/tablet navigation,
/// curated Apple-inspired / dark-cinema themes, 50-language support, and
/// privacy curtain / app lock protection.
class SwipeNasPlayerApp extends ConsumerWidget {
  const SwipeNasPlayerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appPreferencesProvider);
    final vault = ref.read(credentialVaultProvider);
    final guard = ref.read(privacyGuardProvider);

    return MaterialApp(
      title: 'Swipe NAS Player',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(prefs.themePreset),
      locale: resolvePreferredLocale(prefs.localeCode),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      localeResolutionCallback: resolveSystemFallbackLocale,
      home: PrivacyCurtainWrapper(
        curtainEnabled: prefs.privacyCurtainEnabled,
        appLockEnabled: prefs.appLockEnabled,
        onBackgrounded: () {
          if (ref.read(audioOnlyModeProvider)) {
            // Keep audio playing while "听视频" mode is active.
            return;
          }
          final pauseHook = ref.read(activePauseHookProvider);
          pauseHook?.call();
        },
        onVerifyPin: vault.verifyPin,
        onRequestBiometric: prefs.biometricEnabled
            ? () => guard.authenticateBiometric()
            : null,
        child: const _AdaptiveShell(),
      ),
    );
  }
}

class _AdaptiveShell extends ConsumerStatefulWidget {
  const _AdaptiveShell();

  @override
  ConsumerState<_AdaptiveShell> createState() => _AdaptiveShellState();
}

class _AdaptiveShellState extends ConsumerState<_AdaptiveShell> {
  final Set<int> _visitedTabs = <int>{};

  static const _pages = <Widget>[
    FeedPage(),
    ResourceHubPage(),
    InAppBrowserPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(navigationTabProvider);
    _visitedTabs.add(selectedIndex);
    final onSelect = ref.read(navigationTabProvider.notifier).selectTab;
    final useRail = ResponsiveLayout.isTabletOrLarger(context);
    final isImmersiveFeed =
        (selectedIndex == 0 && ref.watch(immersiveFeedProvider)) ||
        (selectedIndex == 2 && ref.watch(immersiveBrowserProvider));
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: Row(
        children: [
          if (useRail && !isImmersiveFeed) ...[
            NavigationRail(
              selectedIndex: selectedIndex,
              onDestinationSelected: onSelect,
              labelType: NavigationRailLabelType.all,
              destinations: [
                NavigationRailDestination(
                  icon: const Icon(Icons.play_circle_outline_rounded),
                  selectedIcon: const Icon(Icons.play_circle_rounded),
                  label: Text(l10n.tabFeed),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.video_library_outlined),
                  selectedIcon: const Icon(Icons.video_library_rounded),
                  label: const Text('资源库'),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.public_outlined),
                  selectedIcon: const Icon(Icons.public_rounded),
                  label: const Text('浏览器'),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.settings_outlined),
                  selectedIcon: const Icon(Icons.settings_rounded),
                  label: Text(l10n.tabSettings),
                ),
              ],
            ),
            const VerticalDivider(width: 1),
          ],
          Expanded(
            child: IndexedStack(
              index: selectedIndex,
              children: [
                for (var i = 0; i < _pages.length; i++)
                  _visitedTabs.contains(i)
                      ? _pages[i]
                      : const SizedBox.shrink(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: (!useRail && !isImmersiveFeed)
          ? FrostedBottomBarShell(
              child: NavigationBar(
                height: 54,
                selectedIndex: selectedIndex,
                onDestinationSelected: onSelect,
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.play_circle_outline_rounded),
                    selectedIcon: const Icon(Icons.play_circle_rounded),
                    label: l10n.tabFeed,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.video_library_outlined),
                    selectedIcon: const Icon(Icons.video_library_rounded),
                    label: '资源库',
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.public_outlined),
                    selectedIcon: const Icon(Icons.public_rounded),
                    label: '浏览器',
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.settings_outlined),
                    selectedIcon: const Icon(Icons.settings_rounded),
                    label: l10n.tabSettings,
                  ),
                ],
              ),
            )
          : null,
    );
  }
}
