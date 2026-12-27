import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_update_service.dart';
import '../../core/config/app_version_service.dart';
import '../../core/config/pro_features.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import '../../core/ui/quick_snackbar.dart';
import 'pro_purchase_page.dart';
import 'widgets/app_update_dialog.dart';

/// Dedicated "关于软件和作者" page highlighting AIxPlayer's local-only privacy
/// guarantees, the indie author's story, app version/update checks, and
/// community contact channels.
class AboutAppPage extends ConsumerStatefulWidget {
  const AboutAppPage({super.key});

  @override
  ConsumerState<AboutAppPage> createState() => _AboutAppPageState();
}

class _AboutAppPageState extends ConsumerState<AboutAppPage> {
  bool _checkingUpdate = false;

  Future<void> _handleManualUpdateCheck() async {
    if (_checkingUpdate) return;
    setState(() => _checkingUpdate = true);

    final currentInfo = await ref.read(appVersionInfoProvider.future);
    final result = await checkForAppUpdate(currentInfo: currentInfo);

    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _checkingUpdate = false);

    ref
        .read(appPreferencesProvider.notifier)
        .setLastUpdateCheckAtMs(DateTime.now().millisecondsSinceEpoch);

    switch (result.status) {
      case AppUpdateCheckStatus.updateAvailable:
        final update = result.update!;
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
      case AppUpdateCheckStatus.upToDate:
        showQuickFeedbackSnackBar(
          ScaffoldMessenger.of(context),
          message: l10n.s.setUpdateUpToDateSnack(currentInfo.displayVersion),
        );
      case AppUpdateCheckStatus.failed:
        await showAppUpdateFailedDialog(
          context: context,
          message: result.errorMessage ?? l10n.s.setUpdateNetworkRetryFallback,
          onRetry: _handleManualUpdateCheck,
          ref: ref,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final s = l10n.s;
    final tokens = AppThemeTokens.of(context);
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final accent = Theme.of(context).colorScheme.primary;
    final prefs = ref.watch(appPreferencesProvider);
    final versionAsync = ref.watch(appVersionInfoProvider);
    final info = versionAsync.asData?.value;
    final versionSubtitle = info != null
        ? info.summarySubtitle
        : (versionAsync.isLoading
            ? s.setVersionLoading
            : s.updateUnknownVersion);
    final licenseLabel = prefs.verifiedProLicense != null
        ? s.setLicenseProLabel(
            prefs.verifiedProLicense!.localizedTierDisplayName(l10n),
          )
        : (ref.watch(proEntitlementProvider).isPro
            ? s.setLicenseProDebug
            : s.setLicenseFree);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.aboutAppTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
        children: [
          // Brand Hero Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
                colors: [
                  const Color(0xFF00D1C1).withValues(alpha: 0.16),
                  const Color(0xFFB366FF).withValues(alpha: 0.18),
                  surfaceColor,
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFB366FF).withValues(alpha: 0.35),
              ),
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    'assets/images/app_logo.png',
                    width: 68,
                    height: 68,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Icon(
                        Icons.play_arrow_rounded,
                        size: 36,
                        color: accent,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'AIxPlayer',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  s.welcomeTagline,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  versionSubtitle,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: tokens.secondaryFill,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    s.aboutTrustBadges,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: tokens.mutedText,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // App Version & Check Update (moved from SettingsPage)
          Material(
            color: surfaceColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: tokens.hairlineSeparator),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                ListTile(
                  key: const Key('settings_app_version_tile'),
                  leading: const Icon(Icons.info_outline_rounded),
                  title: Text(s.setAppVersionTitle),
                  subtitle: Text(
                    versionSubtitle,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                  trailing: const Icon(Icons.copy_rounded, size: 18),
                  onTap: info == null
                      ? null
                      : () {
                          Clipboard.setData(
                            ClipboardData(
                              text: info.formatDiagnosticText(
                                licenseLabel: licenseLabel,
                                l10n: l10n,
                              ),
                            ),
                          );
                          showQuickFeedbackSnackBar(
                            ScaffoldMessenger.of(context),
                            message: s.setVersionCopiedSnack,
                          );
                        },
                ),
                Divider(
                  height: 1,
                  indent: 56,
                  color: tokens.hairlineSeparator,
                ),
                ListTile(
                  key: const Key('settings_check_update_tile'),
                  leading: const Icon(Icons.system_update_rounded),
                  title: Text(s.setCheckUpdateTitle),
                  subtitle: Text(
                    _checkingUpdate
                        ? s.setCheckUpdateChecking
                        : s.setCheckUpdateIdle,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                  trailing: _checkingUpdate
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.chevron_right_rounded),
                  onTap: _checkingUpdate ? null : _handleManualUpdateCheck,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Privacy & Security Commitments
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: tokens.hairlineSeparator),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.verified_user_outlined,
                      size: 19,
                      color: Color(0xFF00D1C1),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        s.aboutPrivacyTitle,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _PromiseRow(
                  icon: Icons.cloud_off_outlined,
                  text: s.aboutPrivacyPoint1,
                ),
                const SizedBox(height: 10),
                _PromiseRow(
                  icon: Icons.security_outlined,
                  text: s.aboutPrivacyPoint2,
                ),
                const SizedBox(height: 10),
                _PromiseRow(
                  icon: Icons.block_outlined,
                  text: s.aboutPrivacyPoint3,
                ),
                const SizedBox(height: 10),
                _PromiseRow(
                  icon: Icons.code_rounded,
                  text: s.aboutPrivacyPoint4,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Author Story
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: tokens.hairlineSeparator),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.favorite_outline_rounded,
                      size: 19,
                      color: Color(0xFFB366FF),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        s.aboutAuthorTitle,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  s.aboutAuthorParagraph1,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.65,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  s.aboutAuthorParagraph2,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.65,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.amber.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Text(
                    s.aboutAuthorParagraph3,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.6,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Quick Actions
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: tokens.hairlineSeparator),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  s.aboutLinksTitle,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  key: const Key('about_open_pro_button'),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ProPurchasePage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.workspace_premium_rounded, size: 18),
                  label: Text(s.aboutViewProBtn),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  key: const Key('about_copy_qq_button'),
                  onPressed: () {
                    Clipboard.setData(
                      const ClipboardData(text: kCommunityQqGroup),
                    );
                    showQuickFeedbackSnackBar(
                      ScaffoldMessenger.of(context),
                      message: s.proCopiedQqGroup(kCommunityQqGroup),
                    );
                  },
                  icon: const Icon(Icons.forum_outlined, size: 18),
                  label: Text(s.aboutCopyQqBtn(kCommunityQqGroup)),
                ),
                const SizedBox(height: 6),
                Text(
                  s.aboutCopyQqSub,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  key: const Key('about_copy_github_button'),
                  onPressed: () {
                    Clipboard.setData(
                      const ClipboardData(text: kGithubLicenseContactUrl),
                    );
                    showQuickFeedbackSnackBar(
                      ScaffoldMessenger.of(context),
                      message:
                          s.proCopiedGithubGuide(kGithubLicenseContactUrl),
                    );
                  },
                  icon: const Icon(Icons.code_rounded, size: 18),
                  label: Text(s.aboutCopyGithubBtn),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PromiseRow extends StatelessWidget {
  const _PromiseRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 17, color: accent),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 13, height: 1.5),
          ),
        ),
      ],
    );
  }
}
