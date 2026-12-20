import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';

/// Sub-page under Settings -> 高级功能 -> 手势设置, allowing independent
/// gesture presets for portrait feed and landscape fullscreen modes.
class GestureSettingsPage extends ConsumerWidget {
  const GestureSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('手势设置')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
        children: [
          _SectionLabel(label: '竖屏刷片模式', color: tokens.mutedText),
          _PresetCard(
            tokens: tokens,
            accent: accent,
            selected: prefs.portraitGesturePreset,
            onSelect: notifier.setPortraitGesturePreset,
          ),
          const SizedBox(height: 20),
          _SectionLabel(
            label: '竖屏自动清屏（经典刷片模式）',
            color: tokens.mutedText,
          ),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: tokens.cardBackground,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: tokens.hairlineSeparator, width: 0.7),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '经典模式下播放视频无操作达到设定时长后自动隐藏浮层与底部栏，轻点屏幕可唤醒',
                  style: TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: PortraitAutoClearDelay.values.map((delay) {
                    final active = prefs.portraitAutoClearDelay == delay;
                    return ChoiceChip(
                      key: Key('gesture_auto_clear_${delay.name}'),
                      label: Text(delay.label),
                      selected: active,
                      onSelected: (_) =>
                          notifier.setPortraitAutoClearDelay(delay),
                    );
                  }).toList(growable: false),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _SectionLabel(label: '全屏横屏模式', color: tokens.mutedText),
          _PresetCard(
            tokens: tokens,
            accent: accent,
            selected: prefs.landscapeGesturePreset,
            onSelect: notifier.setLandscapeGesturePreset,
          ),
          const SizedBox(height: 20),
          _SectionLabel(label: '长按侧边倍速条样式', color: tokens.mutedText),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: tokens.hairlineSeparator, width: 0.7),
            ),
            child: Material(
              color: tokens.cardBackground,
              borderRadius: BorderRadius.circular(14),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (var i = 0; i < EdgeSpeedBarStyle.values.length; i++) ...[
                    if (i > 0)
                      Divider(
                        height: 1,
                        indent: 14,
                        endIndent: 14,
                        color: tokens.hairlineSeparator,
                      ),
                    Builder(
                      builder: (_) {
                        final style = EdgeSpeedBarStyle.values[i];
                        final active = prefs.edgeSpeedBarStyle == style;
                        return ListTile(
                          key: Key('gesture_speed_bar_style_${style.name}'),
                          dense: true,
                          title: Text(
                            style.label,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                            ),
                          ),
                          subtitle: Text(
                            style.description,
                            style: TextStyle(fontSize: 12, color: tokens.mutedText),
                          ),
                          trailing: Icon(
                            active
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,
                            color: active ? accent : tokens.mutedText,
                            size: 20,
                          ),
                          onTap: () => notifier.setEdgeSpeedBarStyle(style),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _PresetCard extends StatelessWidget {
  const _PresetCard({
    required this.tokens,
    required this.accent,
    required this.selected,
    required this.onSelect,
  });

  final AppThemeTokens tokens;
  final Color accent;
  final GesturePreset selected;
  final ValueChanged<GesturePreset> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: tokens.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: tokens.hairlineSeparator, width: 0.7),
      ),
      child: Column(
        children: [
          _PresetOptionRow(
            title: '经典刷片手势',
            subtitle: '单击暂停/播放 · 双击收藏 · 长按打开播放菜单',
            selected: selected == GesturePreset.classicSwipe,
            accent: accent,
            mutedText: tokens.mutedText,
            onTap: () => onSelect(GesturePreset.classicSwipe),
          ),
          Divider(height: 1, indent: 16, color: tokens.hairlineSeparator),
          _PresetOptionRow(
            title: '抖音精选模式',
            subtitle: '单击显隐进度条与标题 · 双击暂停/播放 · 长按倍速播放',
            selected: selected == GesturePreset.douyinSelected,
            accent: accent,
            mutedText: tokens.mutedText,
            onTap: () => onSelect(GesturePreset.douyinSelected),
          ),
        ],
      ),
    );
  }
}

class _PresetOptionRow extends StatelessWidget {
  const _PresetOptionRow({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.accent,
    required this.mutedText,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final Color accent;
  final Color mutedText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: mutedText),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            if (selected)
              Icon(Icons.check_rounded, size: 20, color: accent)
            else
              const SizedBox(width: 20),
          ],
        ),
      ),
    );
  }
}
