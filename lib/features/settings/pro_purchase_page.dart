import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_update_service.dart';
import '../../core/config/pro_features.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import '../../core/ui/quick_snackbar.dart';

/// Dedicated overview page showing AIxPlayer Pro advantages, 2-tier pricing
/// (1-Year / Lifetime), and how to obtain an offline license key
/// (authorized storefront for Chinese locales, GitHub Issues for other locales).
class ProPurchasePage extends ConsumerWidget {
  const ProPurchasePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final s = l10n.s;
    final tokens = AppThemeTokens.of(context);
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final accent = Theme.of(context).colorScheme.primary;
    final prefs = ref.watch(appPreferencesProvider);
    final license = prefs.verifiedProLicense;
    final expireDate = license?.formattedExpireDate();
    final remainingDays = license?.remainingDaysAt(DateTime.now());
    final isChinese = l10n.isChinese;

    return Scaffold(
      appBar: AppBar(
        title: Text(s.proTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
        children: [
          // Hero Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
                colors: [
                  Colors.amber.withValues(alpha: 0.22),
                  accent.withValues(alpha: 0.12),
                  surfaceColor,
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.amber.withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.workspace_premium_rounded,
                        color: Colors.amber,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.proLifetimeMember,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            s.proHeroSubtitle,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  license != null
                      ? ((expireDate != null && remainingDays != null)
                          ? s.proActivatedStatusWithExpiry(
                              license.localizedTierDisplayName(l10n),
                              license.id,
                              expireDate,
                              remainingDays,
                            )
                          : s.proActivatedStatus(
                              license.localizedTierDisplayName(l10n),
                              license.id,
                            ))
                      : s.proPromoBanner,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: license != null ? accent : Colors.amber,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Pro Advantages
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
                Text(
                  s.proBenefitsTitle,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                _BenefitRow(
                  icon: Icons.folder_off_outlined,
                  title: s.proBenefitVaultTitle,
                  subtitle: s.proBenefitVaultSub,
                ),
                const SizedBox(height: 12),
                _BenefitRow(
                  icon: Icons.auto_awesome_outlined,
                  title: s.proBenefitAiTitle,
                  subtitle: s.proBenefitAiSub,
                ),
                const SizedBox(height: 12),
                _BenefitRow(
                  icon: Icons.palette_outlined,
                  title: s.proBenefitThemesTitle,
                  subtitle: s.proBenefitThemesSub,
                ),
                const SizedBox(height: 12),
                _BenefitRow(
                  icon: Icons.bolt_rounded,
                  title: s.proBenefitDownloadsTitle,
                  subtitle: s.proBenefitDownloadsSub,
                ),
                const SizedBox(height: 12),
                _BenefitRow(
                  icon: Icons.cloud_upload_outlined,
                  title: s.proBenefitNasUploadTitle,
                  subtitle: s.proBenefitNasUploadSub,
                ),
                const SizedBox(height: 12),
                _BenefitRow(
                  icon: Icons.analytics_outlined,
                  title: s.proBenefitStatsTitle,
                  subtitle: s.proBenefitStatsSub,
                ),
                const SizedBox(height: 12),
                _BenefitRow(
                  icon: Icons.groups_outlined,
                  title: s.proBenefitPriorityTitle,
                  subtitle: s.proBenefitPrioritySub,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 2-Tier Pricing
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
                Text(
                  s.proPromoSectionTitle,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  s.proPromoSectionSub,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                const SizedBox(height: 12),
                _PricingTierCard(
                  key: const Key('pro_tier_card_year1'),
                  title: s.proPlanYear1Title,
                  subtitle: s.proPlanYear1Sub,
                  price: '¥4.9',
                  originalPrice: '¥9.9',
                  highlighted: false,
                  onTap: () => _showPlanPurchaseGuideDialog(
                    context,
                    planTitle: s.proPlanYear1Title,
                    price: '¥4.9',
                  ),
                ),
                const SizedBox(height: 10),
                _PricingTierCard(
                  key: const Key('pro_tier_card_lifetime'),
                  title: s.proPlanLifetimeTitle,
                  subtitle: s.proPlanLifetimeSub,
                  price: '¥9.9',
                  originalPrice: '¥24.9',
                  badge: s.proPlanRecommendedBadge,
                  highlighted: true,
                  onTap: () => _showPlanPurchaseGuideDialog(
                    context,
                    planTitle: s.proPlanLifetimeTitle,
                    price: '¥9.9',
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  s.proFreeAlwaysAvailableNote,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.45,
                    color: tokens.mutedText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Purchase channel (Mall for Chinese, GitHub Issues for other locales)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: accent.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isChinese
                          ? (hasStorePurchaseLink
                              ? Icons.storefront_outlined
                              : Icons.forum_outlined)
                          : Icons.code_rounded,
                      size: 18,
                      color: accent,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        s.proHowToBuyTitle,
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
                  isChinese
                      ? (hasStorePurchaseLink
                          ? s.proHowToBuyStepsZh
                          : s.proHowToBuyStepsQqZh)
                      : s.proHowToBuyStepsIntl,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.55,
                    color: tokens.mutedText,
                  ),
                ),
                const SizedBox(height: 14),
                if (isChinese && !hasStorePurchaseLink)
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      key: const Key('pro_purchase_copy_qq_button'),
                      onPressed: () {
                        Clipboard.setData(
                          const ClipboardData(text: kCommunityQqGroup),
                        );
                        showQuickFeedbackSnackBar(
                          ScaffoldMessenger.of(context),
                          message: s.proCopiedQqGroupGuide(kCommunityQqGroup),
                        );
                      },
                      icon: const Icon(Icons.copy_rounded, size: 18),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          s.proCopyQqGroupBuyBtn(kCommunityQqGroup),
                          maxLines: 1,
                        ),
                      ),
                    ),
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      key: const Key('pro_purchase_open_mall_button'),
                      onPressed: () async {
                        final url = isChinese
                            ? kMallProductUrl.trim()
                            : kGithubLicenseContactUrl;
                        final opened = await openExternalUpdateUrl(url);
                        if (opened || !context.mounted) return;
                        await Clipboard.setData(ClipboardData(text: url));
                        if (!context.mounted) return;
                        showQuickFeedbackSnackBar(
                          ScaffoldMessenger.of(context),
                          message: isChinese
                              ? s.proCopiedMallUrlGuide
                              : s.proCopiedGithubGuide(
                                  kGithubLicenseContactUrl,
                                ),
                        );
                      },
                      icon: const Icon(Icons.open_in_new_rounded, size: 18),
                      label: Text(
                        isChinese ? s.proOpenMallBuyBtn : s.proOpenGithubBtn,
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    key: const Key('pro_purchase_enter_code_button'),
                    onPressed: () => showProActivationDialog(context),
                    icon: const Icon(Icons.vpn_key_outlined, size: 18),
                    label: Text(s.proEnterExistingKeyBtn),
                  ),
                ),
                if (isChinese && hasStorePurchaseLink) ...[
                  const SizedBox(height: 10),
                  InkWell(
                    borderRadius: BorderRadius.circular(10),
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
                        vertical: 6,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.forum_outlined,
                            size: 16,
                            color: tokens.mutedText,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              s.proSupportQqFooter(kCommunityQqGroup),
                              style: TextStyle(
                                fontSize: 12,
                                color: tokens.mutedText,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.copy_rounded,
                            size: 14,
                            color: tokens.mutedText,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _showPlanPurchaseGuideDialog(
  BuildContext context, {
  required String planTitle,
  required String price,
}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) {
      final l10n = AppLocalizations.of(ctx);
      final s = l10n.s;
      final isChinese = l10n.isChinese;
      final bodyText = isChinese
          ? (hasStorePurchaseLink
              ? s.proPlanSelectedDialogBodyMall(planTitle)
              : s.proPlanSelectedDialogBodyQq(kCommunityQqGroup, planTitle))
          : s.proPlanSelectedDialogBodyIntl(planTitle);

      return AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.workspace_premium_rounded, color: Colors.amber),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                s.proPlanSelectedDialogTitle(planTitle, price),
              ),
            ),
          ],
        ),
        content: Text(
          bodyText,
          style: const TextStyle(fontSize: 13.5, height: 1.55),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(s.commonCancel),
          ),
          if (isChinese && !hasStorePurchaseLink)
            FilledButton.icon(
              key: const Key('pro_plan_dialog_copy_qq_button'),
              onPressed: () {
                Clipboard.setData(
                  const ClipboardData(text: kCommunityQqGroup),
                );
                Navigator.of(ctx).pop();
                showQuickFeedbackSnackBar(
                  ScaffoldMessenger.of(context),
                  message: s.proCopiedQqGroupGuide(kCommunityQqGroup),
                );
              },
              icon: const Icon(Icons.copy_rounded, size: 17),
              label: Text(s.proCopyQqGroupBuyBtn(kCommunityQqGroup)),
            )
          else
            FilledButton.icon(
              key: const Key('pro_plan_dialog_open_url_button'),
              onPressed: () async {
                final url = isChinese
                    ? kMallProductUrl.trim()
                    : kGithubLicenseContactUrl;
                Navigator.of(ctx).pop();
                final opened = await openExternalUpdateUrl(url);
                if (opened || !context.mounted) return;
                await Clipboard.setData(ClipboardData(text: url));
                if (!context.mounted) return;
                showQuickFeedbackSnackBar(
                  ScaffoldMessenger.of(context),
                  message: isChinese
                      ? s.proCopiedMallUrlGuide
                      : s.proCopiedGithubGuide(kGithubLicenseContactUrl),
                );
              },
              icon: const Icon(Icons.open_in_new_rounded, size: 17),
              label: Text(
                isChinese ? s.proOpenMallBuyBtn : s.proOpenGithubBtn,
              ),
            ),
        ],
      );
    },
  );
}

class _PricingTierCard extends StatelessWidget {
  const _PricingTierCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.highlighted,
    required this.onTap,
    this.originalPrice,
    this.badge,
  });

  final String title;
  final String subtitle;
  final String price;
  final String? originalPrice;
  final bool highlighted;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    final accentColor = highlighted ? Colors.amber : tokens.hairlineSeparator;
    final radius = BorderRadius.circular(14);
    return Material(
      color: highlighted
          ? Colors.amber.withValues(alpha: 0.12)
          : tokens.secondaryFill.withValues(alpha: 0.55),
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: highlighted
              ? Colors.amber.withValues(alpha: 0.65)
              : accentColor,
          width: highlighted ? 1.2 : 0.7,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (badge != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 1.5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber.withValues(alpha: 0.24),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              badge!,
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: Colors.amber,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: tokens.mutedText),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    style: TextStyle(
                      fontSize: 22,
                      height: 1.05,
                      fontWeight: FontWeight.w800,
                      color: highlighted
                          ? Colors.amber
                          : Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  if (originalPrice != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      originalPrice!,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: tokens.mutedText,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: tokens.mutedText,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(width: 2),
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: highlighted ? Colors.amber : tokens.mutedText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BenefitRow extends StatelessWidget {
  const _BenefitRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final tokens = AppThemeTokens.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: accent),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: tokens.mutedText),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
