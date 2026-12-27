import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import '../theme/app_themes.dart';
import '../ui/quick_snackbar.dart';
import '../../features/settings/pro_purchase_page.dart';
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

/// Official authorized storefront URL for automated offline Pro key delivery.
const String kMallProductUrl = String.fromEnvironment(
  'MALL_PRODUCT_URL',
  defaultValue: 'https://luhalu.cn/shop/product/30',
);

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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final s = l10n.s;
    final prefs = ref.watch(appPreferencesProvider);
    final existing = prefs.verifiedProLicense;
    final clockTampered = prefs.proLicenseClockTampered;
    final expireDate = existing?.formattedExpireDate();
    final remainingDays = existing?.remainingDaysAt(DateTime.now());
    return AlertDialog(
      title: Text(s.proActivateDialogTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (clockTampered)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.redAccent.withValues(alpha: 0.45),
                    width: 0.8,
                  ),
                ),
                child: Text(
                  s.proClockRollbackWarning,
                  style: const TextStyle(fontSize: 12, height: 1.4),
                ),
              ),
            ),
          if (existing != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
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
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          Text(
            s.proActivateDesc,
            style: const TextStyle(fontSize: 12.5),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.amber.withValues(alpha: 0.35),
                width: 0.8,
              ),
            ),
            child: Text(
              l10n.isChinese
                  ? s.proActivatePromoHintZh(kCommunityQqGroup)
                  : s.proActivatePromoHintIntl(kGithubLicenseContactUrl),
              style: const TextStyle(fontSize: 12, height: 1.4),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('pro_license_input'),
            controller: _ctrl,
            minLines: 2,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'AIX-...',
              errorText: _error,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              key: const Key('pro_activation_buy_button'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                side: BorderSide(
                  color: Theme.of(context)
                      .colorScheme
                      .primary
                      .withValues(alpha: 0.45),
                ),
                backgroundColor: Theme.of(context)
                    .colorScheme
                    .primary
                    .withValues(alpha: 0.08),
              ),
              onPressed: () {
                final navigator = Navigator.of(context);
                navigator.pop();
                navigator.push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ProPurchasePage(),
                  ),
                );
              },
              child: Row(
                children: [
                  const Icon(
                    Icons.workspace_premium_rounded,
                    size: 18,
                    color: Colors.amber,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      s.proActivateBuyRowBtn,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, size: 18),
                ],
              ),
            ),
          ),
        ],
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
