import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/pro_features.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import '../../core/ui/quick_snackbar.dart';

/// Dedicated overview page showing AIxPlayer Pro advantages, 5-tier early-bird
/// pricing, and how to purchase an offline license key via the official QQ group.
class ProPurchasePage extends ConsumerWidget {
  const ProPurchasePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = AppThemeTokens.of(context);
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final accent = Theme.of(context).colorScheme.primary;
    final license = ref.watch(appPreferencesProvider).verifiedProLicense;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AIxPlayer Pro'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
        children: [
          // Hero Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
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
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AIxPlayer Pro 永久会员',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            '一次买断 · 多端离线通用 · 后续新功能免补差价',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  license != null
                      ? '当前已激活：${license.tierDisplayName}（编号 ${license.id}）'
                      : '早鸟限时特惠：最低 ¥4.9 起，满额即涨，永久有效。',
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
                const Text(
                  'Pro 专属权益',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                const _BenefitRow(
                  icon: Icons.folder_off_outlined,
                  title: '隐私文件夹锁定隐藏',
                  subtitle: '写入 .nomedia 仅在 AIxPlayer 内可见，不出现在手机系统相册',
                ),
                const SizedBox(height: 12),
                const _BenefitRow(
                  icon: Icons.auto_awesome_outlined,
                  title: 'AI 智能整理与搜片套件',
                  subtitle: '关键帧识片自动打标、自然语言语义搜片、智能推荐流与 AI 分类模板',
                ),
                const SizedBox(height: 12),
                const _BenefitRow(
                  icon: Icons.palette_outlined,
                  title: '10 套精选主题与个性外观',
                  subtitle: '解锁 Catppuccin、Tokyo Night、Nord、Rosé Pine 等主题与自定义收藏图标',
                ),
                const SizedBox(height: 12),
                const _BenefitRow(
                  icon: Icons.bolt_rounded,
                  title: '流媒体无限高速下载',
                  subtitle: '解除免费版每日 3 次下载限制，畅享多线程并发与断点续传',
                ),
                const SizedBox(height: 12),
                const _BenefitRow(
                  icon: Icons.analytics_outlined,
                  title: '深度报告与硬盘瘦身',
                  subtitle: '重复视频指纹查重、冷门大文件清理及日/周/月/年观影统计报告',
                ),
                const SizedBox(height: 12),
                const _BenefitRow(
                  icon: Icons.groups_outlined,
                  title: '优先需求通道与抢先内测',
                  subtitle: '合理共性需求优先排期评估，新版本功能第一时间体验',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 5-tier early-bird pricing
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
                const Text(
                  '早鸟阶梯买断价（限前 500 名）',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  '每档售罄即上调，已购用户后续永久免补差价',
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                const SizedBox(height: 12),
                const _TierRow(
                  badge: '首发特惠',
                  quota: '第 1 ~ 50 名',
                  price: '¥4.9',
                  highlight: true,
                ),
                const SizedBox(height: 8),
                const _TierRow(
                  badge: '创世早鸟',
                  quota: '第 51 ~ 100 名',
                  price: '¥9.9',
                ),
                const SizedBox(height: 8),
                const _TierRow(
                  badge: '早鸟价',
                  quota: '第 101 ~ 300 名',
                  price: '¥14.9',
                ),
                const SizedBox(height: 8),
                const _TierRow(
                  badge: '抢先价',
                  quota: '第 301 ~ 500 名',
                  price: '¥19.9',
                ),
                const SizedBox(height: 8),
                const _TierRow(
                  badge: '正式价',
                  quota: '第 501 名起',
                  price: '¥24.9',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // How to buy via QQ group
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
                    Icon(Icons.forum_outlined, size: 18, color: accent),
                    const SizedBox(width: 8),
                    const Text(
                      '如何获取激活码',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  '1. 复制下方官方 QQ 群号并申请入群\n'
                  '2. 联系群主核对当前早鸟档位并获取专属激活码（AIX-...）\n'
                  '3. 返回 App 粘贴激活码，离线秒解锁全部 Pro 功能',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.55,
                    color: tokens.mutedText,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: tokens.secondaryFill,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          '官方 QQ 群：$kCommunityQqGroup',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        key: const Key('pro_purchase_copy_qq_inline'),
                        onPressed: () {
                          Clipboard.setData(
                            const ClipboardData(text: kCommunityQqGroup),
                          );
                          showQuickFeedbackSnackBar(
                            ScaffoldMessenger.of(context),
                            message: '已复制 QQ 群号：$kCommunityQqGroup',
                          );
                        },
                        icon: const Icon(Icons.copy_rounded, size: 16),
                        label: const Text('复制'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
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
                        message: '已复制 QQ 群号 $kCommunityQqGroup，去 QQ 搜索加群联系群主吧',
                      );
                    },
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    label: const Text('复制 QQ 群号联系群主购买'),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    key: const Key('pro_purchase_enter_code_button'),
                    onPressed: () => showProActivationDialog(context),
                    icon: const Icon(Icons.vpn_key_outlined, size: 18),
                    label: const Text('我已有激活码，立即激活'),
                  ),
                ),
              ],
            ),
          ),
        ],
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

class _TierRow extends StatelessWidget {
  const _TierRow({
    required this.badge,
    required this.quota,
    required this.price,
    this.highlight = false,
  });

  final String badge;
  final String quota;
  final String price;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: highlight
            ? Colors.amber.withValues(alpha: 0.12)
            : tokens.secondaryFill.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: highlight
              ? Colors.amber.withValues(alpha: 0.55)
              : Colors.transparent,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: highlight
                  ? Colors.amber.withValues(alpha: 0.24)
                  : accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              badge,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: highlight ? Colors.amber : accent,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              quota,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            price,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: highlight ? Colors.amber : null,
            ),
          ),
        ],
      ),
    );
  }
}
