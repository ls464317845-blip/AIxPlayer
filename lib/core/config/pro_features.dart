import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import '../theme/app_themes.dart';
import '../ui/quick_snackbar.dart';
import '../../features/settings/pro_purchase_page.dart';
import 'app_update_service.dart';
import 'pro_license.dart';

/// Master compile-time flag to enable Pro-only features in release builds
/// (`--dart-define=ENABLE_PRO_FEATURES=true` or via `.env.local`).
const bool kEnableProFeatures = bool.fromEnvironment(
  'ENABLE_PRO_FEATURES',
  defaultValue: false,
);

/// Compile-time flag to disable automatic Debug-mode Pro unlocking so
/// developers can test the exact Free -> Pro license activation flow on a
/// debug build (`--dart-define=FORCE_FREE_TIER=true`).
const bool kForceFreeTier = bool.fromEnvironment(
  'FORCE_FREE_TIER',
  defaultValue: false,
);

/// Fine-grained compile-time flag for the `.nomedia` hidden folder lock feature.
/// Falls back to [kEnableProFeatures] when omitted.
const bool kEnableFolderLockFlag = bool.fromEnvironment(
  'ENABLE_FOLDER_LOCK',
  defaultValue: kEnableProFeatures,
);

/// Default daily browser/stream download quota for Free release builds.
/// Override via `--dart-define=FREE_DAILY_DOWNLOAD_LIMIT=5` (0 disables free downloads).
const int kFreeDailyDownloadLimit = int.fromEnvironment(
  'FREE_DAILY_DOWNLOAD_LIMIT',
  defaultValue: 3,
);

/// Official community QQ group for after-sales support, discussion, feedback,
/// and custom feature requests.
const String kCommunityQqGroup = String.fromEnvironment(
  'COMMUNITY_QQ_GROUP',
  defaultValue: '1080525648',
);

/// Master compile-time switch for showing an external storefront purchase
/// button. Defaults to `false` (official QQ group flow) until a reliable
/// storefront URL is supplied via `--dart-define=ENABLE_MALL_PURCHASE=true`
/// and `--dart-define=MALL_PRODUCT_URL=<url>`.
const bool kEnableMallPurchase = bool.fromEnvironment(
  'ENABLE_MALL_PURCHASE',
  defaultValue: false,
);

/// Optional external storefront URL for automated offline Pro key delivery.
const String kMallProductUrl = String.fromEnvironment(
  'MALL_PRODUCT_URL',
  defaultValue: '',
);

/// Returns `true` when external storefront purchase links are enabled and
/// configured.
bool get hasStorePurchaseLink =>
    kEnableMallPurchase && kMallProductUrl.trim().isNotEmpty;

/// Built-in themes always available in the Free release (4 presets).
const Set<AppThemePreset> kFreeThemePresets = {
  AppThemePreset.iosDark,
  AppThemePreset.iosLight,
  AppThemePreset.auroraTeal,
  AppThemePreset.obsidianGold, // Nebula Violet (星云紫曜)
};

/// Returns `true` when [preset] requires Pro entitlement.
bool isProThemePreset(AppThemePreset preset) =>
    !kFreeThemePresets.contains(preset);

/// Formats [date] as a local calendar day key (`YYYY-MM-DD`).
String formatDailyQuotaDateKey(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

/// Centralized Pro feature entitlement snapshot.
///
/// Today this is driven by [kDebugMode] (always enabled on developer debug
/// devices) plus compile-time `--dart-define` flags (disabled in public
/// GitHub Releases by default). In the future, license-key / IAP verification
/// can be plugged into [proEntitlementProvider] without changing UI call sites.
@immutable
class ProEntitlement {
  const ProEntitlement({
    required this.isPro,
    required this.canUseFolderLock,
    this.canUseAiSuite = false,
    this.canUseProThemes = false,
    this.canUseCustomFavoriteIcon = false,
    this.canUseCleanupAndDuplicates = false,
    this.canUseViewingStats = false,
    this.canUploadToNas = false,
    this.dailyDownloadLimit,
  });

  /// Default runtime entitlement: enabled in Debug builds or when explicitly
  /// opted in via `--dart-define`, disabled in public Release builds.
  factory ProEntitlement.fromBuildConfig() {
    final debugPro = kDebugMode && !kForceFreeTier;
    final unlockedPro = debugPro || kEnableProFeatures;
    final unlockedFolderLock = debugPro || kEnableFolderLockFlag;
    return ProEntitlement(
      isPro: unlockedPro,
      canUseFolderLock: unlockedFolderLock,
      canUseAiSuite: unlockedPro,
      canUseProThemes: unlockedPro,
      canUseCustomFavoriteIcon: unlockedPro,
      canUseCleanupAndDuplicates: unlockedPro,
      canUseViewingStats: unlockedPro,
      canUploadToNas: unlockedPro,
      dailyDownloadLimit: unlockedPro ? null : kFreeDailyDownloadLimit,
    );
  }

  /// Convenience preset representing a public Free release build.
  const ProEntitlement.free({
    this.dailyDownloadLimit = kFreeDailyDownloadLimit,
  })  : isPro = false,
        canUseFolderLock = false,
        canUseAiSuite = false,
        canUseProThemes = false,
        canUseCustomFavoriteIcon = false,
        canUseCleanupAndDuplicates = false,
        canUseViewingStats = false,
        canUploadToNas = false;

  /// Convenience preset representing an unlocked Pro build.
  const ProEntitlement.pro()
      : isPro = true,
        canUseFolderLock = true,
        canUseAiSuite = true,
        canUseProThemes = true,
        canUseCustomFavoriteIcon = true,
        canUseCleanupAndDuplicates = true,
        canUseViewingStats = true,
        canUploadToNas = true,
        dailyDownloadLimit = null;

  final bool isPro;
  final bool canUseFolderLock;
  final bool canUseAiSuite;
  final bool canUseProThemes;
  final bool canUseCustomFavoriteIcon;
  final bool canUseCleanupAndDuplicates;
  final bool canUseViewingStats;
  final bool canUploadToNas;

  /// Maximum number of browser/stream downloads allowed per local calendar day.
  /// `null` means unlimited (Debug & Pro builds).
  final int? dailyDownloadLimit;

  bool get hasUnlimitedDownloads => dailyDownloadLimit == null;

  bool canUseTheme(AppThemePreset preset) =>
      !isProThemePreset(preset) || canUseProThemes;

  /// Returns whether another download is permitted given [usedToday].
  bool canStartDownload(int usedToday) {
    final limit = dailyDownloadLimit;
    if (limit == null) return true;
    return usedToday < limit;
  }

  /// Remaining downloads for today (`null` when unlimited).
  int? remainingDownloads(int usedToday) {
    final limit = dailyDownloadLimit;
    if (limit == null) return null;
    final left = limit - usedToday;
    return left < 0 ? 0 : left;
  }
}

/// Global provider for checking Pro feature access across the UI.
///
/// Automatically unlocks full Pro features when:
/// - running in Debug mode (`kDebugMode`),
/// - opted in via `--dart-define=ENABLE_PRO_FEATURES=true`, OR
/// - the user has activated a valid offline Ed25519 Pro license key.
final proEntitlementProvider = Provider<ProEntitlement>((ref) {
  final license = ref.watch(
    appPreferencesProvider.select((p) => p.verifiedProLicense),
  );
  if (license != null) {
    return const ProEntitlement.pro();
  }
  return ProEntitlement.fromBuildConfig();
});

/// Standard compact badge marking a Pro-only entry inside Settings / Menus.
class ProBadge extends StatelessWidget {
  const ProBadge({super.key, this.label = 'PRO'});

  final String label;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: accent.withValues(alpha: 0.45),
          width: 0.7,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
          color: accent,
        ),
      ),
    );
  }
}

/// Unified dialog shown when a Free build user taps a Pro-gated feature.
Future<void> showProFeatureDialog(
  BuildContext context, {
  required String featureName,
  String? description,
}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) {
      final l10n = AppLocalizations.of(ctx);
      final s = l10n.s;
      return AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.workspace_premium_rounded, color: Colors.amber),
            const SizedBox(width: 8),
            Expanded(child: Text(s.proFeatureDialogTitle(featureName))),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                description ?? s.proFeatureDialogDefaultDesc(featureName),
              ),
              const SizedBox(height: 12),
              Text(
                s.proFeatureDialogPromo,
                style: const TextStyle(fontSize: 12.5, height: 1.45),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.isChinese
                    ? s.proFeatureDialogContactZh(kCommunityQqGroup)
                    : s.proFeatureDialogContactIntl(kGithubLicenseContactUrl),
                style: const TextStyle(fontSize: 12.5, height: 1.45),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              showProActivationDialog(context);
            },
            child: Text(s.proEnterCodeBtn),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ProPurchasePage(),
                ),
              );
            },
            child: Text(s.proBuyCodeBtn),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(s.commonGotIt),
          ),
        ],
      );
    },
  );
}

/// Opens a standalone dialog where users can enter and verify an offline
/// Ed25519 Pro license key (`AIX-...`).
Future<VerifiedProLicense?> showProActivationDialog(BuildContext context) {
  return showDialog<VerifiedProLicense>(
    context: context,
    builder: (_) => const _ProActivationDialog(),
  );
}

class _ProActivationDialog extends ConsumerStatefulWidget {
  const _ProActivationDialog();

  @override
  ConsumerState<_ProActivationDialog> createState() =>
      _ProActivationDialogState();
}

class _ProActivationDialogState extends ConsumerState<_ProActivationDialog> {
  final TextEditingController _ctrl = TextEditingController();
  bool _verifying = false;
  String? _error;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final raw = _ctrl.text.trim();
    if (raw.isEmpty) {
      setState(() => _error = l10n.s.proActivateEmptyErr);
      return;
    }
    setState(() {
      _verifying = true;
      _error = null;
    });
    final verified = await ref
        .read(appPreferencesProvider.notifier)
        .activateProLicense(raw);
    if (!mounted) return;
    if (verified == null) {
      setState(() {
        _verifying = false;
        _error = l10n.s.proActivateInvalidErr;
      });
      return;
    }
    final messenger = ScaffoldMessenger.maybeOf(context);
    Navigator.of(context).pop(verified);
    if (messenger != null) {
      showQuickFeedbackSnackBar(
        messenger,
        message: l10n.s.proActivatedSnack(
          verified.localizedTierDisplayName(l10n),
          verified.id,
        ),
      );
    }
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim() ?? '';
    if (!mounted || text.isEmpty) return;
    _ctrl.text = text;
    _ctrl.selection = TextSelection.collapsed(offset: text.length);
    if (_error != null) {
      setState(() => _error = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final s = l10n.s;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = AppThemeTokens.of(context);
    final prefs = ref.watch(appPreferencesProvider);
    final existing = prefs.verifiedProLicense;
    final clockTampered = prefs.proLicenseClockTampered;
    final expireDate = existing?.formattedExpireDate();
    final remainingDays = existing?.remainingDaysAt(DateTime.now());

    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      titlePadding: const EdgeInsets.fromLTRB(22, 22, 22, 8),
      contentPadding: const EdgeInsets.fromLTRB(22, 8, 22, 12),
      actionsPadding: const EdgeInsets.fromLTRB(16, 4, 20, 16),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.workspace_premium_rounded,
              color: Colors.amber,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              s.proActivateDialogTitle,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (clockTampered)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.redAccent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.redAccent.withValues(alpha: 0.45),
                        width: 0.8,
                      ),
                    ),
                    child: Text(
                      s.proClockRollbackWarning,
                      style: const TextStyle(fontSize: 12, height: 1.45),
                    ),
                  ),
                ),
              if (existing != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: colorScheme.primary.withValues(alpha: 0.35),
                        width: 0.8,
                      ),
                    ),
                    child: Text(
                      (expireDate != null && remainingDays != null)
                          ? s.proActivatedStatusWithExpiry(
                              existing.localizedTierDisplayName(l10n),
                              existing.id,
                              expireDate,
                              remainingDays,
                            )
                          : s.proActivatedStatus(
                              existing.localizedTierDisplayName(l10n),
                              existing.id,
                            ),
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.45,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              Text(
                s.proActivateDesc,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: tokens.mutedText,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('pro_license_input'),
                controller: _ctrl,
                minLines: 2,
                maxLines: 3,
                style: const TextStyle(fontSize: 13.5, height: 1.4),
                decoration: InputDecoration(
                  hintText: 'AIX-...',
                  errorText: _error,
                  filled: true,
                  fillColor: tokens.secondaryFill.withValues(alpha: 0.65),
                  contentPadding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: tokens.hairlineSeparator,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: tokens.hairlineSeparator,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: colorScheme.primary,
                      width: 1.4,
                    ),
                  ),
                  suffixIcon: IconButton(
                    tooltip: s.proPasteKeyTooltip,
                    onPressed: _verifying ? null : _pasteFromClipboard,
                    icon: const Icon(Icons.content_paste_rounded, size: 18),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Material(
                color: Colors.amber.withValues(alpha: 0.10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(
                    color: Colors.amber.withValues(alpha: 0.38),
                    width: 0.9,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  key: const Key('pro_activation_buy_button'),
                  onTap: () {
                    final navigator = Navigator.of(context);
                    navigator.pop();
                    navigator.push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ProPurchasePage(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.storefront_outlined,
                          size: 20,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.proActivateBuyCardTitle,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.isChinese
                                    ? s.proActivateBuyCardSubZh
                                    : s.proActivateBuyCardSubIntl,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  height: 1.35,
                                  color: tokens.mutedText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.chevron_right_rounded,
                          size: 20,
                          color: Colors.amber,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (!l10n.isChinese || hasStorePurchaseLink) ...[
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    key: const Key('pro_activation_open_mall_button'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(
                        color: colorScheme.primary.withValues(alpha: 0.45),
                      ),
                    ),
                    onPressed: () async {
                      final url = l10n.isChinese
                          ? kMallProductUrl.trim()
                          : kGithubLicenseContactUrl;
                      final opened = await openExternalUpdateUrl(url);
                      if (opened || !context.mounted) return;
                      await Clipboard.setData(ClipboardData(text: url));
                      if (!context.mounted) return;
                      showQuickFeedbackSnackBar(
                        ScaffoldMessenger.of(context),
                        message: l10n.isChinese
                            ? s.proCopiedMallUrlGuide
                            : s.proCopiedGithubGuide(kGithubLicenseContactUrl),
                      );
                    },
                    icon: const Icon(Icons.open_in_new_rounded, size: 17),
                    label: Text(
                      l10n.isChinese ? s.proOpenMallBuyBtn : s.proOpenGithubBtn,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
              if (l10n.isChinese) ...[
                const SizedBox(height: 10),
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () {
                    Clipboard.setData(
                      const ClipboardData(text: kCommunityQqGroup),
                    );
                    showQuickFeedbackSnackBar(
                      ScaffoldMessenger.of(context),
                      message: s.proCopiedQqGroup(kCommunityQqGroup),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 4,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.forum_outlined,
                          size: 13.5,
                          color: tokens.mutedText,
                        ),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            hasStorePurchaseLink
                                ? s.proActivateSupportQqLine(kCommunityQqGroup)
                                : s.proActivateSupportQqBuyLine(
                                    kCommunityQqGroup,
                                  ),
                            style: TextStyle(
                              fontSize: 11.5,
                              color: tokens.mutedText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        if (existing != null)
          TextButton(
            onPressed: _verifying
                ? null
                : () async {
                    await ref
                        .read(appPreferencesProvider.notifier)
                        .clearProLicense();
                    if (mounted && context.mounted) {
                      Navigator.of(context).pop();
                    }
                  },
            child: Text(s.proClearLicenseBtn),
          ),
        TextButton(
          onPressed: _verifying ? null : () => Navigator.of(context).pop(),
          child: Text(s.commonCancel),
        ),
        FilledButton(
          key: const Key('pro_license_submit'),
          onPressed: _verifying ? null : _submit,
          child: _verifying
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(s.proActivateNowBtn),
        ),
      ],
    );
  }
}
