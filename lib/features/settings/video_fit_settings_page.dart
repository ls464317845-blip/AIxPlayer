import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';

/// Sub-page under Settings -> 高级功能 -> 画面比例, allowing independent
/// scaling / fill mode selection for portrait feed and fullscreen modes.
class VideoFitSettingsPage extends ConsumerWidget {
  const VideoFitSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.s.setVideoFitTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: Text(
              l10n.s.setVideoFitLandscapeSection,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: tokens.mutedText,
              ),
            ),
          ),
          _FitCard(
            l10n: l10n,
            tokens: tokens,
            accent: accent,
            selected: prefs.landscapeVideoFit,
            onSelect: notifier.setLandscapeVideoFit,
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: Text(
              l10n.s.setVideoFitPortraitSection,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: tokens.mutedText,
              ),
            ),
          ),
          _FitCard(
            l10n: l10n,
            tokens: tokens,
            accent: accent,
            selected: prefs.portraitVideoFit,
            onSelect: notifier.setPortraitVideoFit,
          ),
        ],
      ),
    );
  }
}

class _FitCard extends StatelessWidget {
  const _FitCard({
    required this.l10n,
    required this.tokens,
    required this.accent,
    required this.selected,
    required this.onSelect,
  });

  final AppLocalizations l10n;
  final AppThemeTokens tokens;
  final Color accent;
  final VideoFitMode selected;
  final ValueChanged<VideoFitMode> onSelect;

  @override
  Widget build(BuildContext context) {
    final options = [
      (
        mode: VideoFitMode.contain,
        title: l10n.s.setVideoFitContainTitle,
        subtitle: l10n.s.setVideoFitContainSub,
      ),
      (
        mode: VideoFitMode.cover,
        title: l10n.s.setVideoFitCoverTitle,
        subtitle: l10n.s.setVideoFitCoverSub,
      ),
      (
        mode: VideoFitMode.fill,
        title: l10n.s.setVideoFitFillTitle,
        subtitle: l10n.s.setVideoFitFillSub,
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: tokens.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: tokens.hairlineSeparator, width: 0.7),
      ),
      child: Column(
        children: [
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0)
              Divider(height: 1, indent: 16, color: tokens.hairlineSeparator),
            InkWell(
              onTap: () => onSelect(options[i].mode),
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 13,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            options[i].title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            options[i].subtitle,
                            style: TextStyle(
                              fontSize: 12,
                              color: tokens.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    if (selected == options[i].mode)
                      Icon(Icons.check_rounded, size: 20, color: accent)
                    else
                      const SizedBox(width: 20),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
