import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import 'favorite_icon_settings_page.dart';
import 'video_fit_settings_page.dart';

/// Sub-page under Settings -> 高级功能 -> 播放与显示设置.
///
/// Aggregates portrait auto clear-screen timeout (custom seconds or never)
/// and auto-resume from last playback position (enabled switch, minimum
/// duration threshold in minutes, and optional toast hint).
class PlaybackDisplaySettingsPage extends ConsumerStatefulWidget {
  const PlaybackDisplaySettingsPage({super.key});

  @override
  ConsumerState<PlaybackDisplaySettingsPage> createState() =>
      _PlaybackDisplaySettingsPageState();
}

class _PlaybackDisplaySettingsPageState
    extends ConsumerState<PlaybackDisplaySettingsPage> {
  late final TextEditingController _clearSecondsCtrl;
  late final TextEditingController _resumeMinMinutesCtrl;
  int _lastPositiveClearSeconds = 3;

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(appPreferencesProvider);
    final currentClear = prefs.effectivePortraitAutoClearDuration?.inSeconds;
    if (currentClear != null && currentClear > 0) {
      _lastPositiveClearSeconds = currentClear;
    }
    _clearSecondsCtrl = TextEditingController(
      text: '$_lastPositiveClearSeconds',
    );
    _resumeMinMinutesCtrl = TextEditingController(
      text: '${prefs.autoResumeMinDurationMinutes}',
    );
  }

  @override
  void dispose() {
    _clearSecondsCtrl.dispose();
    _resumeMinMinutesCtrl.dispose();
    super.dispose();
  }

  void _applyClearSeconds(String raw) {
    final parsed = int.tryParse(raw.trim());
    if (parsed == null) return;
    final clamped = parsed.clamp(1, 600);
    _lastPositiveClearSeconds = clamped;
    ref
        .read(appPreferencesProvider.notifier)
        .setPortraitAutoClearSeconds(clamped);
  }

  void _applyResumeMinMinutes(String raw) {
    final parsed = int.tryParse(raw.trim());
    if (parsed == null) return;
    ref
        .read(appPreferencesProvider.notifier)
        .setAutoResumeMinDurationMinutes(parsed.clamp(0, 999));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final tokens = AppThemeTokens.of(context);
    final isNeverHide = prefs.effectivePortraitAutoClearDuration == null;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.s.setPlaybackTitle)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          12,
          16,
          36 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          _SectionLabel(
            label: l10n.s.setPlaybackImmersiveSection,
            color: tokens.mutedText,
          ),
          _SettingsCard(
            tokens: tokens,
            children: [
              SwitchListTile(
                key: const Key('playback_immersive_hide_status_bar_switch'),
                title: Text(
                  l10n.s.setPlaybackImmersiveTitle,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                subtitle: Text(
                  l10n.s.setPlaybackImmersiveSub,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                value: prefs.immersivePlaybackHideStatusBar,
                onChanged: notifier.setImmersivePlaybackHideStatusBar,
              ),
            ],
          ),
          const SizedBox(height: 22),
          _SectionLabel(
            label: l10n.s.setPlaybackAutoClearSection,
            color: tokens.mutedText,
          ),
          _SettingsCard(
            tokens: tokens,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Text(
                  l10n.s.setPlaybackAutoClearDesc,
                  style: TextStyle(fontSize: 13, color: tokens.mutedText),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      key: const Key('playback_auto_clear_custom'),
                      label: Text(l10n.s.setPlaybackAutoClearCustomChip),
                      selected: !isNeverHide,
                      onSelected: (_) {
                        final parsed = int.tryParse(_clearSecondsCtrl.text.trim());
                        final target = (parsed != null && parsed > 0)
                            ? parsed.clamp(1, 600)
                            : _lastPositiveClearSeconds;
                        _lastPositiveClearSeconds = target;
                        _clearSecondsCtrl.text = '$target';
                        notifier.setPortraitAutoClearSeconds(target);
                      },
                    ),
                    ChoiceChip(
                      key: const Key('playback_auto_clear_never'),
                      label: Text(l10n.s.portraitAutoClearNever),
                      selected: isNeverHide,
                      onSelected: (_) =>
                          notifier.setPortraitAutoClearSeconds(0),
                    ),
                  ],
                ),
              ),
              if (!isNeverHide)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: TextField(
                    key: const Key('playback_auto_clear_seconds_input'),
                    controller: _clearSecondsCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3),
                    ],
                    decoration: InputDecoration(
                      labelText: l10n.s.setPlaybackAutoClearDelayLabel,
                      hintText: l10n.s.setPlaybackAutoClearDelayHint,
                      suffixText: l10n.s.setPlaybackSecondsSuffix,
                      helperText: l10n.s.setPlaybackAutoClearDelayHelper,
                      border: const OutlineInputBorder(),
                      isDense: true,
                    ),
                    onChanged: _applyClearSeconds,
                  ),
                ),
              Divider(height: 1, indent: 16, color: tokens.hairlineSeparator),
              SwitchListTile(
                key: const Key('playback_auto_hide_bottom_bar_switch'),
                title: Text(
                  l10n.s.setPlaybackHideBottomBarTitle,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                subtitle: Text(
                  l10n.s.setPlaybackHideBottomBarSub,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                value: prefs.autoHideFeedBottomBar,
                onChanged: notifier.setAutoHideFeedBottomBar,
              ),
              if (prefs.autoHideFeedBottomBar)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.s.setPlaybackBottomBarWakeLabel,
                        style: TextStyle(fontSize: 12.5, color: tokens.mutedText),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ChoiceChip(
                            key: const Key('bottom_bar_wake_back_only'),
                            label: Text(l10n.s.setPlaybackWakeBackOnly),
                            selected: prefs.feedBottomBarWakeMode ==
                                FeedBottomBarWakeMode.backOnly,
                            onSelected: (_) => notifier.setFeedBottomBarWakeMode(
                              FeedBottomBarWakeMode.backOnly,
                            ),
                          ),
                          ChoiceChip(
                            key: const Key('bottom_bar_wake_tap_or_back'),
                            label: Text(l10n.s.setPlaybackWakeTapOrBack),
                            selected: prefs.feedBottomBarWakeMode ==
                                FeedBottomBarWakeMode.tapOrBack,
                            onSelected: (_) => notifier.setFeedBottomBarWakeMode(
                              FeedBottomBarWakeMode.tapOrBack,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        prefs.feedBottomBarWakeMode ==
                                FeedBottomBarWakeMode.backOnly
                            ? l10n.s.setPlaybackWakeBackOnlyDesc
                            : l10n.s.setPlaybackWakeTapOrBackDesc,
                        style: TextStyle(fontSize: 12, color: tokens.mutedText),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 22),
          _SectionLabel(
            label: l10n.s.setPlaybackAutoResumeSection,
            color: tokens.mutedText,
          ),
          _SettingsCard(
            tokens: tokens,
            children: [
              SwitchListTile(
                key: const Key('playback_auto_resume_switch'),
                title: Text(
                  l10n.s.setPlaybackAutoResumeTitle,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                subtitle: Text(
                  l10n.s.setPlaybackAutoResumeSub,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                value: prefs.autoResumeEnabled,
                onChanged: notifier.setAutoResumeEnabled,
              ),
              if (prefs.autoResumeEnabled) ...[
                Divider(height: 1, indent: 16, color: tokens.hairlineSeparator),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                  child: TextField(
                    key: const Key('playback_auto_resume_min_minutes_input'),
                    controller: _resumeMinMinutesCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3),
                    ],
                    decoration: InputDecoration(
                      labelText: l10n.s.setPlaybackResumeMinLabel,
                      hintText: l10n.s.setPlaybackAutoClearDelayHint,
                      suffixText: l10n.s.setPlaybackMinutesSuffix,
                      helperText: l10n.s.setPlaybackResumeMinHelper,
                      border: const OutlineInputBorder(),
                      isDense: true,
                    ),
                    onChanged: _applyResumeMinMinutes,
                  ),
                ),
                Divider(height: 1, indent: 16, color: tokens.hairlineSeparator),
                SwitchListTile(
                  key: const Key('playback_auto_resume_toast_switch'),
                  title: Text(
                    l10n.s.setPlaybackResumeToastTitle,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    l10n.s.setPlaybackResumeToastSub,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                  value: prefs.autoResumeShowToast,
                  onChanged: notifier.setAutoResumeShowToast,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Text(
                    l10n.s.setPlaybackResumeSafeRule,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 22),
          _SectionLabel(
            label: l10n.s.setPlaybackInfoSection,
            color: tokens.mutedText,
          ),
          _SettingsCard(
            tokens: tokens,
            children: [
              SwitchListTile(
                key: const Key('playback_resolution_badge_switch'),
                title: Text(
                  l10n.s.setPlaybackResBadgeTitle,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                subtitle: Text(
                  l10n.s.setPlaybackResBadgeSub,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                value: prefs.showVideoResolutionBadge,
                onChanged: notifier.setShowVideoResolutionBadge,
              ),
              Divider(height: 1, indent: 16, color: tokens.hairlineSeparator),
              SwitchListTile(
                key: const Key('playback_zoom_reset_button_switch'),
                title: Text(
                  l10n.s.setPlaybackZoomResetTitle,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                subtitle: Text(
                  l10n.s.setPlaybackZoomResetSub,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                value: prefs.showZoomResetButton,
                onChanged: notifier.setShowZoomResetButton,
              ),
            ],
          ),
          const SizedBox(height: 22),
          _SectionLabel(
            label: l10n.s.setPlaybackVisualSection,
            color: tokens.mutedText,
          ),
          _SettingsCard(
            tokens: tokens,
            children: [
              InkWell(
                key: const Key('settings_video_fit_entry'),
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const VideoFitSettingsPage(),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.aspect_ratio_rounded,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.s.setVideoFitTitle,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.s.setPlaybackVideoFitSub(
                                prefs.portraitVideoFit.localizedLabel(l10n),
                                prefs.landscapeVideoFit.localizedLabel(l10n),
                              ),
                              style: TextStyle(
                                fontSize: 12,
                                color: tokens.mutedText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: tokens.mutedText,
                      ),
                    ],
                  ),
                ),
              ),
              Divider(height: 1, indent: 48, color: tokens.hairlineSeparator),
              InkWell(
                key: const Key('settings_favorite_icon_entry'),
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const FavoriteIconSettingsPage(),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        prefs.favoriteIconStyle == FavoriteIconStyle.hidden
                            ? Icons.visibility_off_outlined
                            : Icons.favorite_outline_rounded,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.s.setFavIconTitle,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              prefs.favoriteIconStyle.localizedLabel(l10n),
                              style: TextStyle(
                                fontSize: 12,
                                color: tokens.mutedText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: tokens.mutedText,
                      ),
                    ],
                  ),
                ),
              ),
            ],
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

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.tokens, required this.children});

  final AppThemeTokens tokens;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: tokens.cardBackground,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}
