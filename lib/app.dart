import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/config/app_update_service.dart';
import 'core/config/app_version_service.dart';
import 'core/l10n/app_localizations.dart';
import 'core/layout/responsive_layout.dart';
import 'core/models/media_item.dart';
import 'core/privacy/privacy_curtain.dart';
import 'core/providers/app_providers.dart';
import 'core/sources/local_media_watcher.dart';
import 'core/sources/media_source.dart';
import 'core/theme/app_themes.dart';
import 'core/ui/system_ui_helper.dart';
import 'features/browser/in_app_browser_page.dart';
import 'features/feed/feed_controller.dart';
import 'features/feed/feed_page.dart';
import 'features/library/resource_hub_page.dart';
import 'features/settings/about_app_page.dart';
import 'features/settings/settings_page.dart';
import 'features/settings/widgets/app_update_dialog.dart';

/// Root application widget with adaptive phone/tablet navigation,
/// curated Apple-inspired / dark-cinema themes, 50-language support, and
/// privacy curtain / app lock protection.
class AIxPlayerApp extends ConsumerWidget {
  const AIxPlayerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appPreferencesProvider);
    final vault = ref.read(credentialVaultProvider);
    final guard = ref.read(privacyGuardProvider);

    return MaterialApp(
      title: 'AIxPlayer',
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

class _AdaptiveShellState extends ConsumerState<_AdaptiveShell>
    with WidgetsBindingObserver {
  final Set<int> _visitedTabs = <int>{};
  StreamSubscription<String>? _localMediaWatchSub;
  bool _autoUpdateCheckScheduled = false;
  bool _welcomeDialogShownThisSession = false;

  static const _pages = <Widget>[
    FeedPage(),
    ResourceHubPage(),
    InAppBrowserPage(),
    SettingsPage(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (!kIsWeb) {
      _localMediaWatchSub = LocalMediaWatcher.watchChanges().listen((_) {
        if (!mounted) return;
        unawaited(
          ref.read(feedControllerProvider.notifier).syncLocalMediaIncremental(
                minInterval: const Duration(seconds: 2),
              ),
        );
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        unawaited(_syncWatchedFoldersToNative());
        unawaited(
          ref.read(feedControllerProvider.notifier).syncLocalMediaIncremental(
                minInterval: Duration.zero,
              ),
        );
        final showedWelcome = _maybeShowWelcomeTrustDialog();
        if (!showedWelcome) {
          unawaited(_maybeRunSilentUpdateCheck());
        }
      });
    }
  }

  bool _maybeShowWelcomeTrustDialog() {
    if (_welcomeDialogShownThisSession || !mounted) return false;
    if (ref.read(appPreferencesProvider).welcomeTrustDismissed) return false;
    _welcomeDialogShownThisSession = true;
    final l10n = AppLocalizations.of(context);
    final s = l10n.s;
    final accent = Theme.of(context).colorScheme.primary;
    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(Icons.verified_user_outlined, color: accent),
                  const SizedBox(width: 8),
                  Expanded(child: Text(s.welcomeDialogTitle)),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                s.welcomeTagline,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _WelcomeBullet(
                  icon: Icons.cloud_off_outlined,
                  title: s.welcomePoint1Title,
                  body: s.welcomePoint1Body,
                ),
                const SizedBox(height: 12),
                _WelcomeBullet(
                  icon: Icons.check_circle_outline_rounded,
                  title: s.welcomePoint2Title,
                  body: s.welcomePoint2Body,
                ),
                const SizedBox(height: 12),
                _WelcomeBullet(
                  icon: Icons.favorite_outline_rounded,
                  title: s.welcomePoint3Title,
                  body: s.welcomePoint3Body,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              key: const Key('welcome_view_details'),
              onPressed: () {
                ref
                    .read(appPreferencesProvider.notifier)
                    .setWelcomeTrustDismissed(true);
                Navigator.of(ctx).pop();
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const AboutAppPage(),
                  ),
                );
              },
              child: Text(s.welcomeViewDetailsBtn),
            ),
            FilledButton(
              key: const Key('welcome_confirm_button'),
              onPressed: () {
                ref
                    .read(appPreferencesProvider.notifier)
                    .setWelcomeTrustDismissed(true);
                Navigator.of(ctx).pop();
              },
              child: Text(s.welcomeConfirmBtn),
            ),
          ],
        ),
      ),
    );
    return true;
  }

  Future<void> _maybeRunSilentUpdateCheck() async {
    if (_autoUpdateCheckScheduled || !mounted) return;
    _autoUpdateCheckScheduled = true;

    final prefs = ref.read(appPreferencesProvider);
    final now = DateTime.now();
    if (!shouldRunAutoUpdateCheck(
      lastCheckAtMs: prefs.lastUpdateCheckAtMs,
      now: now,
    )) {
      return;
    }

    // Record attempt immediately so repeated cold starts within 24h stay quiet.
    ref
        .read(appPreferencesProvider.notifier)
        .setLastUpdateCheckAtMs(now.millisecondsSinceEpoch);

    final currentInfo = await loadAppVersionInfo();
    final result = await checkForAppUpdate(currentInfo: currentInfo);
    if (!mounted) return;
    if (result.status != AppUpdateCheckStatus.updateAvailable ||
        result.update == null) {
      // Auto-check stays completely silent on timeout, error, or up-to-date.
      return;
    }

    final update = result.update!;
    final latestPrefs = ref.read(appPreferencesProvider);
    if (latestPrefs.ignoredUpdateVersion == update.tagName) {
      return;
    }

    await showAppUpdateAvailableDialog(
      context: context,
      info: update,
      currentVersionDisplay: currentInfo.displayVersion,
      ref: ref,
      onIgnoreVersion: () {
        ref
            .read(appPreferencesProvider.notifier)
            .setIgnoredUpdateVersion(update.tagName);
      },
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_localMediaWatchSub?.cancel());
    super.dispose();
  }

  void _syncShellSystemUiMode({int? tabIndex}) {
    final selected = tabIndex ?? ref.read(navigationTabProvider);
    final hideStatusBar =
        ref.read(appPreferencesProvider).immersivePlaybackHideStatusBar;
    final browserFullscreen = ref.read(immersiveBrowserProvider);
    if (selected == 1 || selected == 3 || (selected == 2 && !browserFullscreen)) {
      unawaited(applyPlaybackSystemUiMode(immersive: false));
    } else if (selected == 0) {
      final isImmersiveFeed = ref.read(immersiveFeedProvider);
      unawaited(
        applyPlaybackSystemUiMode(immersive: hideStatusBar && isImmersiveFeed),
      );
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      ref.read(appPreferencesProvider.notifier).revalidateProLicenseExpiry();
      if (!kIsWeb) {
        unawaited(
          ref.read(mediaSourceRegistryProvider).ensureLoopbackProxyAlive(),
        );
        unawaited(_syncWatchedFoldersToNative());
        _syncShellSystemUiMode();
        unawaited(
          ref.read(feedControllerProvider.notifier).syncLocalMediaIncremental(
                minInterval: const Duration(seconds: 3),
              ),
        );
      }
    }
  }

  Future<void> _syncWatchedFoldersToNative() async {
    try {
      final hidden = ref.read(appPreferencesProvider).hiddenFolderPaths;
      final sources = await ref.read(mediaStatsRepositoryProvider).getSources();
      final customLocalPaths = sources
          .where(
            (s) =>
                s.type == MediaSourceType.local &&
                s.rootPath.isNotEmpty &&
                s.rootPath != kDefaultDeviceMediaRoot,
          )
          .map((s) => s.rootPath);
      final merged = <String>{...hidden, ...customLocalPaths}.toList();
      await LocalMediaWatcher.updateWatchedFolders(merged);
    } catch (_) {
      // Non-fatal in headless tests or non-Android platforms.
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<List<String>>(
      appPreferencesProvider.select((p) => p.hiddenFolderPaths),
      (_, _) {
        if (!kIsWeb) {
          unawaited(_syncWatchedFoldersToNative());
        }
      },
    );
    ref.listen<int>(
      navigationTabProvider,
      (_, next) => _syncShellSystemUiMode(tabIndex: next),
    );
    ref.listen<bool>(
      immersiveBrowserProvider,
      (_, _) => _syncShellSystemUiMode(),
    );
    final selectedIndex = ref.watch(navigationTabProvider);
    _visitedTabs.add(selectedIndex);
    final onSelect = ref.read(navigationTabProvider.notifier).selectTab;
    final useRail = ResponsiveLayout.isTabletOrLarger(context);
    final isImmersiveFeed =
        (selectedIndex == 0 && ref.watch(immersiveFeedProvider)) ||
        (selectedIndex == 2 && ref.watch(immersiveBrowserProvider));
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      extendBody:
          !useRail && !isImmersiveFeed && (selectedIndex == 1 || selectedIndex == 3),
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
                  label: Text(l10n.tabLibrary),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.public_outlined),
                  selectedIcon: const Icon(Icons.public_rounded),
                  label: Text(l10n.tabBrowser),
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
          ? Builder(
              builder: (context) {
                final screenWidth = MediaQuery.sizeOf(context).width;
                final iconSize = (screenWidth * 0.07).clamp(25.0, 30.0).toDouble();
                final navBar = NavigationBar(
                  height: 56,
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onSelect,
                  destinations: [
                    NavigationDestination(
                      icon: Icon(Icons.play_circle_outline_rounded, size: iconSize),
                      selectedIcon: Icon(Icons.play_circle_rounded, size: iconSize),
                      label: l10n.tabFeed,
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.video_library_outlined, size: iconSize),
                      selectedIcon: Icon(Icons.video_library_rounded, size: iconSize),
                      label: l10n.tabLibrary,
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.public_outlined, size: iconSize),
                      selectedIcon: Icon(Icons.public_rounded, size: iconSize),
                      label: l10n.tabBrowser,
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.settings_outlined, size: iconSize),
                      selectedIcon: Icon(Icons.settings_rounded, size: iconSize),
                      label: l10n.tabSettings,
                    ),
                  ],
                );
                return FrostedBottomBarShell(
                  child: screenWidth >= 390
                      ? Center(
                          heightFactor: 1,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 380),
                            child: navBar,
                          ),
                        )
                      : navBar,
                );
              },
            )
          : null,
    );
  }
}

class _WelcomeBullet extends StatelessWidget {
  const _WelcomeBullet({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final muted = AppThemeTokens.of(context).mutedText;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 18, color: accent),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                body,
                style: TextStyle(fontSize: 12.5, height: 1.5, color: muted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
