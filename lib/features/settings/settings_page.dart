import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ai/local_llm_client.dart';
import '../../core/cache/network_cache_policy.dart';
import '../../core/config/pro_features.dart';
import '../../core/diagnostics/app_debug_logger.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/models/source_config.dart';
import '../../core/models/tag_category.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import '../../core/ui/quick_snackbar.dart';
import '../feed/widgets/feed_source_picker_sheet.dart';
import '../library/tag_category_manager_page.dart';
import 'about_app_page.dart';
import 'debug_log_page.dart';
import 'gesture_settings_page.dart';
import 'network_cache_settings_page.dart';
import 'network_feed_settings_page.dart';
import 'playback_display_settings_page.dart';
import 'viewing_stats_page.dart';

/// Playback preferences, Apple-inspired themes, 100-language picker,
/// privacy/anti-peek lock, thumbnail cache controls, and local-LLM BYOK settings.
class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  late final TextEditingController _baseUrlCtrl;
  late final TextEditingController _modelCtrl;
  late final TextEditingController _apiKeyCtrl;
  late final TextEditingController _tmdbKeyCtrl;

  int _cacheBytes = 0;
  int _networkCacheBytes = 0;
  List<SourceConfig> _knownSources = const [];
  bool _testingLlm = false;
  String? _llmStatus;

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(appPreferencesProvider);
    final llm = prefs.llmConfig;
    _baseUrlCtrl = TextEditingController(text: llm.baseUrl);
    _modelCtrl = TextEditingController(text: llm.modelName);
    _apiKeyCtrl = TextEditingController(text: llm.apiKey);
    _tmdbKeyCtrl = TextEditingController(text: prefs.tmdbApiKey);
    _refreshCacheSize();
    _refreshKnownSources();
  }

  Future<void> _refreshKnownSources() async {
    try {
      final sources = await ref.read(mediaStatsRepositoryProvider).getSources();
      if (mounted) {
        setState(() => _knownSources = sources);
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _baseUrlCtrl.dispose();
    _modelCtrl.dispose();
    _apiKeyCtrl.dispose();
    _tmdbKeyCtrl.dispose();
    super.dispose();
  }

  Future<void> _refreshCacheSize() async {
    final thumbBytes =
        await ref.read(thumbnailServiceProvider).getCacheSizeBytes();
    final prefs = ref.read(appPreferencesProvider);
    final netStats = await ref.read(networkVideoCacheProvider).getCacheStats(
          maxAge: prefs.networkCacheRetention.maxAge,
        );
    if (mounted) {
      setState(() {
        _cacheBytes = thumbBytes;
        _networkCacheBytes = netStats.bytes;
      });
    }
  }

  Future<void> _clearThumbnails(AppLocalizations l10n) async {
    await ref.read(thumbnailServiceProvider).clearCache();
    await _refreshCacheSize();
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: l10n.cacheClearedSnack,
    );
  }

  String _formatCacheSize(int bytes) {
    if (bytes >= 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  Future<void> _configurePin() async {
    final pin = await showDialog<String>(
      context: context,
      builder: (_) => const _PinSetupDialog(),
    );
    if (pin == null || pin.length < 4) return;
    try {
      await ref.read(credentialVaultProvider).savePin(pin);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).s.setPinSaveFailedSnack)),
      );
      return;
    }
    ref.read(appPreferencesProvider.notifier).setAppLockEnabled(true);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).s.setPinSavedSnack)),
    );
  }

  Future<void> _saveAndTestLlm() async {
    final config = LocalLlmConfig(
      baseUrl: _baseUrlCtrl.text.trim(),
      modelName: _modelCtrl.text.trim(),
      apiKey: _apiKeyCtrl.text.trim(),
    );
    ref.read(appPreferencesProvider.notifier).updateLlmConfig(config);
    ref
        .read(appPreferencesProvider.notifier)
        .setTmdbApiKey(_tmdbKeyCtrl.text.trim());
    await ref.read(credentialVaultProvider).saveLlmApiKey(config.apiKey);

    if (!mounted) return;
    setState(() {
      _testingLlm = true;
      _llmStatus = AppLocalizations.of(context).s.setLlmTestingStatus;
    });
    final (ok, msg) = await ref.read(localLlmClientProvider).testConnection(config);
    if (!mounted) return;
    setState(() {
      _testingLlm = false;
      _llmStatus = ok ? '✅ $msg' : '❌ $msg';
    });
  }

  Future<void> _openLanguagePicker(
    AppLocalizations l10n,
    String currentLocaleCode,
    ValueChanged<String> onSelect,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetCtx) {
        var query = '';
        return StatefulBuilder(
          builder: (context, setModalState) {
            final tokens = AppThemeTokens.of(context);
            final accent = Theme.of(context).colorScheme.primary;
            final q = query.trim().toLowerCase();
            final filtered = q.isEmpty
                ? kAllSelectableLanguages
                : kAllSelectableLanguages.where((lang) {
                    return lang.nativeName.toLowerCase().contains(q) ||
                        lang.englishName.toLowerCase().contains(q) ||
                        lang.chineseName.toLowerCase().contains(q) ||
                        lang.code.toLowerCase().contains(q);
                  }).toList();

            return SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.78,
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: tokens.hairlineSeparator,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.languagePickerTitle,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () => Navigator.of(sheetCtx).pop(),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                    child: TextField(
                      onChanged: (v) => setModalState(() => query = v),
                      decoration: InputDecoration(
                        hintText: l10n.searchLanguageHint,
                        prefixIcon: const Icon(Icons.search_rounded, size: 20),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        Widget buildLangTile(LanguageOption lang) {
                          final selected = currentLocaleCode == lang.code;
                          return ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            title: Text(
                              lang.nativeName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                              ),
                            ),
                            subtitle: Text(
                              l10n.isChinese
                                  ? '${lang.chineseName} · ${lang.englishName}'
                                  : lang.englishName,
                              style: TextStyle(
                                fontSize: 12,
                                color: tokens.mutedText,
                              ),
                            ),
                            trailing: selected
                                ? Icon(
                                    Icons.check_circle_rounded,
                                    color: accent,
                                  )
                                : Text(
                                    lang.code,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: tokens.mutedText,
                                    ),
                                  ),
                            onTap: () {
                              onSelect(lang.code);
                              Navigator.of(sheetCtx).pop();
                            },
                          );
                        }

                        Widget buildGroupHeader(String title) {
                          return Padding(
                            padding: const EdgeInsets.fromLTRB(12, 16, 12, 6),
                            child: Text(
                              title,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: tokens.mutedText,
                              ),
                            ),
                          );
                        }

                        if (q.isNotEmpty) {
                          return ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const Divider(indent: 16),
                            itemBuilder: (_, index) =>
                                buildLangTile(filtered[index]),
                          );
                        }

                        final followSelected = currentLocaleCode == 'system';
                        return ListView(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                          children: [
                            ListTile(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              leading: Icon(
                                Icons.phone_iphone_rounded,
                                color:
                                    followSelected ? accent : tokens.mutedText,
                              ),
                              title: Text(
                                l10n.followSystem,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              subtitle: Text(
                                l10n.followSystemSubtitle,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: tokens.mutedText,
                                ),
                              ),
                              trailing: followSelected
                                  ? Icon(
                                      Icons.check_circle_rounded,
                                      color: accent,
                                    )
                                  : null,
                              onTap: () {
                                onSelect('system');
                                Navigator.of(sheetCtx).pop();
                              },
                            ),
                            buildGroupHeader(l10n.s.setLangSectionTop20),
                            for (var i = 0; i < kTop20Languages.length; i++) ...[
                              if (i > 0) const Divider(indent: 16),
                              buildLangTile(kTop20Languages[i]),
                            ],
                            buildGroupHeader(l10n.s.setLangSectionExtended),
                            for (var i = 0;
                                i < kExtendedLanguages.length;
                                i++) ...[
                              if (i > 0) const Divider(indent: 16),
                              buildLangTile(kExtendedLanguages[i]),
                            ],
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  String _gestureLabel(AppLocalizations l10n, GesturePreset preset) {
    return preset == GesturePreset.classicSwipe
        ? l10n.s.setGestureShortClassic
        : l10n.s.setGestureShortDouyin;
  }

  String _startupTabLabel(AppLocalizations l10n, int tabIndex) =>
      switch (tabIndex) {
        0 => l10n.s.tabFeed,
        1 => l10n.s.tabLibrary,
        2 => l10n.s.tabBrowser,
        3 => l10n.s.tabSettings,
        _ => l10n.s.tabLibrary,
      };

  Future<void> _pickDefaultStartupTab(
    BuildContext context,
    AppPreferences prefs,
  ) async {
    final l10n = AppLocalizations.of(context);
    final selected = await showDialog<int>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l10n.s.setStartupTabTitle),
        children: [
          for (final idx in const [0, 1, 2, 3])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(ctx, idx),
              child: Row(
                children: [
                  Icon(
                    prefs.defaultStartupTab == idx
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Text(_startupTabLabel(l10n, idx)),
                ],
              ),
            ),
        ],
      ),
    );
    if (selected != null) {
      ref.read(appPreferencesProvider.notifier).setDefaultStartupTab(selected);
    }
  }

  String _feedSourceSummary(AppLocalizations l10n, AppPreferences prefs) {
    switch (prefs.feedSourceMode) {
      case FeedSourceMode.all:
        return l10n.s.setFeedSourceAllSummary;
      case FeedSourceMode.localOnly:
        return l10n.s.feedSourceLocalOnly;
      case FeedSourceMode.networkOnly:
        return l10n.s.feedSourceNetworkOnly;
      case FeedSourceMode.customSources:
        final ids = prefs.feedSelectedSourceIds;
        if (ids.isEmpty) return l10n.s.setFeedSourceCustomEmpty;
        final folderCount = prefs.feedSelectedFolderPrefixes.length;
        if (folderCount > 0) {
          return l10n.s.setFeedSourceCustomFolders(
            '${ids.length}',
            '$folderCount',
          );
        }
        if (_knownSources.isEmpty) {
          return l10n.s.setFeedSourceCustomCount('${ids.length}');
        }
        final names = _knownSources
            .where((s) => ids.contains(s.id))
            .map((s) => s.name)
            .toList(growable: false);
        if (names.isEmpty) {
          return l10n.s.setFeedSourceCustomCount('${ids.length}');
        }
        final sep = l10n.isChinese ? '、' : ', ';
        return names.length <= 2
            ? l10n.s.setFeedSourceCustomNames(names.join(sep))
            : l10n.s.setFeedSourceCustomNamesMore(
                names.take(2).join(sep),
                '${names.length}',
              );
    }
  }

  Future<void> _openFeedSourcePicker(BuildContext context) async {
    await showFeedSourcePickerSheet(
      context: context,
      ref: ref,
      onSourcesLoaded: (sources) {
        if (mounted) {
          setState(() => _knownSources = sources);
        }
      },
    );
  }

  Future<void> _showAiProtocolHelpSheet(BuildContext context) async {
    final tokens = AppThemeTokens.of(context);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetCtx) {
        final l10n = AppLocalizations.of(sheetCtx);
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20,
            12,
            20,
            24 + MediaQuery.paddingOf(sheetCtx).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: tokens.hairlineSeparator,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.s.setAiHelpTitle,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.of(sheetCtx).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                l10n.s.setAiHelpS1Title,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.s.setAiHelpS1Body,
                style: TextStyle(
                  fontSize: 13,
                  color: tokens.mutedText,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.s.setAiHelpS2Title,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.s.setAiHelpS2Body,
                style: TextStyle(
                  fontSize: 13,
                  color: tokens.mutedText,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.s.setAiHelpS3Title,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.s.setAiHelpS3Body,
                style: TextStyle(
                  fontSize: 13,
                  color: tokens.mutedText,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.s.setAiHelpS4Title,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.s.setAiHelpS4Body,
                style: TextStyle(
                  fontSize: 13,
                  color: tokens.mutedText,
                  height: 1.5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final cacheMb = (_cacheBytes / (1024 * 1024)).toStringAsFixed(1);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          4,
          16,
          28 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          // 1. Appearance & Language (iOS Inset Grouped Style)
          _SettingsSectionHeader(l10n.sectionAppearanceLanguage),
          _GroupedInsetCard(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.palette_outlined, size: 20, color: accent),
                        const SizedBox(width: 10),
                        Text(
                          l10n.themeTitle,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          l10n.themeName(prefs.themePreset),
                          style: TextStyle(
                            fontSize: 13,
                            color: tokens.mutedText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 122,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: AppThemePreset.values.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final preset = AppThemePreset.values[index];
                          final selected = prefs.themePreset == preset;
                          final isLocked = !ref
                              .watch(proEntitlementProvider)
                              .canUseTheme(preset);
                          return _ThemePreviewTile(
                            preset: preset,
                            label: l10n.themeName(preset),
                            selected: selected,
                            locked: isLocked,
                            onTap: () {
                              if (isLocked) {
                                unawaited(
                                  showProFeatureDialog(
                                    context,
                                    featureName: l10n.s.setThemeLockedFeatureName(
                                      l10n.themeName(preset),
                                    ),
                                    description: l10n.s.setThemeLockedProDesc,
                                  ),
                                );
                                return;
                              }
                              notifier.setThemePreset(preset);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(indent: 48),
              InkWell(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(14),
                ),
                onTap: () => _openLanguagePicker(
                  l10n,
                  prefs.localeCode,
                  notifier.setLocaleCode,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.language_rounded, size: 20, color: accent),
                      const SizedBox(width: 12),
                      Text(
                        l10n.languageTitle,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          l10n.currentLanguageDisplayName(prefs.localeCode),
                          textAlign: TextAlign.end,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: tokens.mutedText,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // 2. Privacy & Security
          _SettingsSectionHeader(l10n.sectionPrivacy),
          _GroupedInsetCard(
            children: [
              _SwitchOptionRow(
                icon: Icons.blur_on_rounded,
                title: l10n.privacyCurtainTitle,
                subtitle: l10n.privacyCurtainSubtitle,
                value: prefs.privacyCurtainEnabled,
                onChanged: notifier.setPrivacyCurtainEnabled,
              ),
              const Divider(indent: 48),
              _SwitchOptionRow(
                icon: Icons.screen_lock_portrait_rounded,
                title: l10n.secureScreenTitle,
                subtitle: l10n.secureScreenSubtitle,
                value: prefs.secureScreenEnabled,
                onChanged: notifier.setSecureScreenEnabled,
              ),
              const Divider(indent: 48),
              _SwitchOptionRow(
                icon: Icons.pin_outlined,
                title: l10n.appLockTitle,
                subtitle: l10n.appLockSubtitle,
                value: prefs.appLockEnabled,
                onChanged: (enabled) async {
                  if (enabled) {
                    await _configurePin();
                  } else {
                    try {
                      await ref.read(credentialVaultProvider).clearPin();
                    } catch (_) {}
                    notifier.setAppLockEnabled(false);
                  }
                },
              ),
              if (prefs.appLockEnabled) ...[
                const Divider(indent: 48),
                _SwitchOptionRow(
                  icon: Icons.fingerprint_rounded,
                  title: l10n.biometricTitle,
                  value: prefs.biometricEnabled,
                  onChanged: notifier.setBiometricEnabled,
                ),
              ],
            ],
          ),

          // 4. Advanced Features
          _SettingsSectionHeader(l10n.s.setSectionAdvanced),
          _GroupedInsetCard(
            children: [
              InkWell(
                key: const Key('settings_startup_tab_entry'),
                borderRadius: BorderRadius.circular(14),
                onTap: () => _pickDefaultStartupTab(context, prefs),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.home_outlined,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.s.setStartupTabTitle,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.s.setStartupTabSub(
                                _startupTabLabel(l10n, prefs.defaultStartupTab),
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
              const Divider(indent: 48),
              SwitchListTile(
                key: const Key('settings_autoplay_enter_feed_switch'),
                secondary: Icon(
                  Icons.play_disabled_rounded,
                  size: 20,
                  color: tokens.mutedText,
                ),
                title: Text(
                  l10n.s.setAutoPlayEnterFeedTitle,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                subtitle: Text(
                  l10n.s.setAutoPlayEnterFeedSub,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                value: prefs.autoPlayOnEnterFeed,
                onChanged: (enabled) => ref
                    .read(appPreferencesProvider.notifier)
                    .setAutoPlayOnEnterFeed(enabled),
              ),
              const Divider(indent: 48),
              InkWell(
                key: const Key('settings_feed_source_entry'),
                borderRadius: BorderRadius.circular(14),
                onTap: () => _openFeedSourcePicker(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.video_collection_outlined,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.s.setFeedSourceTitle,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _feedSourceSummary(l10n, prefs),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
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
              const Divider(indent: 48),
              InkWell(
                key: const Key('settings_gesture_entry'),
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const GestureSettingsPage(),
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
                        Icons.touch_app_outlined,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.s.setGestureTitle,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.s.setGestureEntrySub(
                                _gestureLabel(l10n, prefs.portraitGesturePreset),
                                _gestureLabel(l10n, prefs.landscapeGesturePreset),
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
              Divider(
                height: 1,
                indent: 48,
                color: tokens.hairlineSeparator,
              ),
              InkWell(
                key: const Key('settings_playback_display_entry'),
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const PlaybackDisplaySettingsPage(),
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
                        Icons.display_settings_outlined,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.s.setPlaybackTitle,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${prefs.immersivePlaybackHideStatusBar ? l10n.s.setPlaybackImmersivePrefix : ''}'
                              '${l10n.s.setPlaybackClearPrefix(prefs.effectivePortraitAutoClearDuration == null ? l10n.s.portraitAutoClearNever : l10n.s.commonSeconds('${prefs.effectivePortraitAutoClearDuration!.inSeconds}'))}'
                              ' · ${prefs.autoResumeEnabled ? (prefs.autoResumeMinDurationMinutes > 0 ? l10n.s.setPlaybackResumeMinShort('${prefs.autoResumeMinDurationMinutes}') : l10n.s.setPlaybackResumeAnyShort) : l10n.s.setPlaybackResumeOffShort}',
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
              Divider(
                height: 1,
                indent: 48,
                color: tokens.hairlineSeparator,
              ),
              InkWell(
                key: const Key('settings_network_cache_entry'),
                borderRadius: BorderRadius.circular(14),
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const NetworkCacheSettingsPage(),
                    ),
                  );
                  await _refreshCacheSize();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.cloud_download_outlined,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.s.setNetCacheTitle,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.s.setNetCacheEntrySub(
                                _formatCacheSize(_networkCacheBytes),
                                prefs.networkCacheStrategy.localizedTitle(l10n),
                                prefs.networkCacheRetention.localizedLabel(l10n),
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
              Divider(
                height: 1,
                indent: 48,
                color: tokens.hairlineSeparator,
              ),
              _RadioOptionRow(
                icon: Icons.restore_from_trash_outlined,
                title: !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS
                    ? l10n.deleteMoveToTrashTitle.replaceAll('.swipe_trash', l10n.filterTrash)
                    : l10n.deleteMoveToTrashTitle,
                subtitle: l10n.deleteMoveToTrashSubtitle,
                selected:
                    prefs.deleteBehavior == DeleteBehavior.moveToSwipeTrash,
                onTap: () =>
                    notifier.setDeleteBehavior(DeleteBehavior.moveToSwipeTrash),
              ),
              Divider(
                height: 1,
                indent: 48,
                color: tokens.hairlineSeparator,
              ),
              _RadioOptionRow(
                icon: Icons.delete_forever_outlined,
                title: l10n.deletePermanentTitle,
                subtitle: l10n.deletePermanentSubtitle,
                selected:
                    prefs.deleteBehavior == DeleteBehavior.permanentWithConfirm,
                onTap: () => notifier
                    .setDeleteBehavior(DeleteBehavior.permanentWithConfirm),
              ),
              Divider(
                height: 1,
                indent: 48,
                color: tokens.hairlineSeparator,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 14, 12),
                child: Row(
                  children: [
                    Icon(
                      Icons.photo_library_outlined,
                      size: 20,
                      color: tokens.mutedText,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.thumbnailCacheTitle,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.thumbnailCacheSubtitle(
                              cacheMb,
                              prefs.thumbnailCacheMaxSize.localizedLabel(l10n),
                            ),
                            style: TextStyle(
                              fontSize: 12,
                              color: tokens.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    FilledButton.tonal(
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        visualDensity: VisualDensity.compact,
                        shape: const StadiumBorder(),
                      ),
                      onPressed: () => _clearThumbnails(l10n),
                      child: Text(
                        l10n.clearCacheButton,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // 3.4 Network Sources & Extension Scripts (Dual Settings)
          _SettingsSectionHeader(l10n.s.setSectionNetworkSources),
          _GroupedInsetCard(
            children: [
              InkWell(
                key: const Key('settings_network_feed_entry'),
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const NetworkFeedSettingsPage(),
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
                        Icons.rss_feed_rounded,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.s.setNetFeedTitle,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.s.setNetFeedEntrySub(
                                '${prefs.networkFeedSettings.autoRefreshHours}',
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
            ],
          ),

          // 3.5 Viewing Stats & Preferences Report
          _SettingsSectionHeader(l10n.s.setSectionStats),
          _GroupedInsetCard(
            children: [
              ListTile(
                leading: const Icon(Icons.analytics_outlined),
                title: Row(
                  children: [
                    Flexible(child: Text(l10n.s.setStatsEntryTitle)),
                    if (!ref.watch(proEntitlementProvider).canUseViewingStats) ...[
                      const SizedBox(width: 6),
                      ProBadge(label: l10n.s.proBadge),
                    ],
                  ],
                ),
                subtitle: Text(
                  l10n.s.setStatsEntrySub,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  if (!ref.read(proEntitlementProvider).canUseViewingStats) {
                    unawaited(
                      showProFeatureDialog(
                        context,
                        featureName: l10n.s.setStatsProFeatureName,
                        description: l10n.s.setStatsProDesc,
                      ),
                    );
                    return;
                  }
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ViewingStatsPage(),
                    ),
                  );
                },
              ),
            ],
          ),

          // 4. Local LLM Engine
          _SettingsSectionHeader(l10n.sectionAiEngine),
          _GroupedInsetCard(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      key: const Key('settings_ai_protocol_help_entry'),
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      leading: Icon(
                        Icons.help_outline_rounded,
                        size: 19,
                        color: tokens.mutedText,
                      ),
                      title: Text(
                        l10n.s.setAiHelpTitle,
                        style: const TextStyle(fontSize: 13.5),
                      ),
                      subtitle: Text(
                        l10n.s.setAiHelpEntrySub,
                        style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
                      ),
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        size: 19,
                        color: tokens.mutedText,
                      ),
                      onTap: () => _showAiProtocolHelpSheet(context),
                    ),
                    Divider(height: 12, color: tokens.hairlineSeparator),
                    Text(
                      l10n.aiSubtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: tokens.mutedText,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _baseUrlCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Base URL',
                        hintText: 'http://192.168.1.100:11434/v1',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _modelCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.s.setAiModelLabel,
                        hintText: 'qwen2.5-vl:7b',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _apiKeyCtrl,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: l10n.s.setAiApiKeyLabel,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _tmdbKeyCtrl,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: l10n.s.setAiTmdbKeyLabel,
                        hintText: l10n.s.setAiTmdbKeyHint,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.s.setAiStrategyTitle,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final mode in AiClassificationMode.values)
                          ChoiceChip(
                            label: Text(mode.localizedLabel(l10n)),
                            selected: prefs.aiClassificationMode == mode,
                            onSelected: (_) {
                              ref
                                  .read(appPreferencesProvider.notifier)
                                  .setAiClassificationMode(mode);
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      prefs.aiClassificationMode.localizedDescription(l10n),
                      style: TextStyle(
                        fontSize: 12,
                        color: tokens.mutedText,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.category_outlined),
                      title: Text(l10n.s.setAiCategoryMgrTitle),
                      subtitle: Text(
                        l10n.s.setAiCategoryMgrSub(
                          '${prefs.effectiveTagTaxonomy.categories.length}',
                          '${prefs.effectiveTagTaxonomy.allowedAiCategories().values.fold<int>(0, (sum, list) => sum + list.length)}',
                        ),
                        style: TextStyle(fontSize: 12, color: tokens.mutedText),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const TagCategoryManagerPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _testingLlm ? null : _saveAndTestLlm,
                        icon: const Icon(Icons.network_check_rounded, size: 18),
                        label: Text(
                          _testingLlm
                              ? l10n.testingConnection
                              : l10n.saveAndTestConnection,
                        ),
                      ),
                    ),
                    if (_llmStatus != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        _llmStatus!,
                        style: TextStyle(fontSize: 13, color: tokens.mutedText),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),

          // 5. Community & Pro Contact
          _SettingsSectionHeader(l10n.s.setSectionCommunityPro),
          _GroupedInsetCard(
            children: [
              ListTile(
                key: const Key('settings_pro_license_tile'),
                leading: Icon(
                  prefs.verifiedProLicense != null
                      ? Icons.verified_rounded
                      : Icons.workspace_premium_outlined,
                  color: prefs.verifiedProLicense != null
                      ? Theme.of(context).colorScheme.primary
                      : Colors.amber,
                ),
                title: Text(
                  prefs.verifiedProLicense != null
                      ? l10n.s.setProActivatedTileTitle
                      : l10n.s.setProActivateTileTitle,
                ),
                subtitle: Text(
                  () {
                    final lic = prefs.verifiedProLicense;
                    if (lic == null) return l10n.s.setProActivateTileSub;
                    final expDate = lic.formattedExpireDate();
                    final base = l10n.s.setProActivatedTileSub(
                      lic.localizedTierDisplayName(l10n),
                      lic.id,
                    );
                    return expDate != null
                        ? '$base · ${l10n.s.proValidUntilShort(expDate)}'
                        : base;
                  }(),
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => showProActivationDialog(context),
              ),
              const Divider(indent: 56),
              ListTile(
                key: const Key('settings_copy_qq_group'),
                leading: const Icon(Icons.forum_outlined),
                title: Text(l10n.s.setQqGroupTitle),
                subtitle: Text(
                  l10n.s.setQqGroupSub(kCommunityQqGroup),
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: const Icon(Icons.copy_rounded, size: 18),
                onTap: () {
                  Clipboard.setData(
                    const ClipboardData(text: kCommunityQqGroup),
                  );
                  showQuickFeedbackSnackBar(
                    ScaffoldMessenger.of(context),
                    message: l10n.s.proCopiedQqGroup(kCommunityQqGroup),
                  );
                },
              ),
              const Divider(indent: 56),
              ListTile(
                key: const Key('settings_debug_log_tile'),
                leading: const Icon(Icons.bug_report_outlined),
                title: Text(l10n.s.debugLogTitle),
                subtitle: Text(
                  prefs.debugLoggingEnabled
                      ? l10n.s.debugLogEntrySubOn(
                          '${AppDebugLogger.instance.entryCount}',
                        )
                      : l10n.s.debugLogEntrySubOff,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const DebugLogPage(),
                    ),
                  );
                },
              ),
              const Divider(indent: 56),
              ListTile(
                key: const Key('settings_about_app_tile'),
                leading: const Icon(Icons.info_outline_rounded),
                title: Text(l10n.s.aboutAppTitle),
                subtitle: Text(
                  l10n.s.aboutAppEntrySub,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AboutAppPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsSectionHeader extends StatelessWidget {
  const _SettingsSectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 18, 12, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: tokens.mutedText,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

class _GroupedInsetCard extends StatelessWidget {
  const _GroupedInsetCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    return Material(
      color: tokens.cardBackground,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}

class _ThemePreviewTile extends StatelessWidget {
  const _ThemePreviewTile({
    required this.preset,
    required this.label,
    required this.selected,
    required this.onTap,
    this.locked = false,
  });

  final AppThemePreset preset;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final tokens = AppThemeTokens.of(context);

    return GestureDetector(
      key: Key('theme_tile_${preset.name}'),
      onTap: onTap,
      child: SizedBox(
        width: 102,
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              height: 78,
              decoration: BoxDecoration(
                color: preset.backgroundColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: selected ? accent : tokens.hairlineSeparator,
                  width: selected ? 2.0 : 0.7,
                ),
              ),
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 13,
                        height: 13,
                        decoration: BoxDecoration(
                          color: preset.accentColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: preset.switchActiveColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const Spacer(),
                      if (selected)
                        Icon(
                          Icons.check_circle_rounded,
                          size: 14,
                          color: accent,
                        )
                      else if (locked)
                        const ProBadge(label: 'PRO')
                      else
                        Icon(
                          preset.isLight
                              ? Icons.light_mode_rounded
                              : Icons.dark_mode_rounded,
                          size: 12,
                          color: preset.mutedTextColor,
                        ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    height: 20,
                    decoration: BoxDecoration(
                      color: preset.cardColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    alignment: AlignmentDirectional.centerStart,
                    child: Container(
                      width: 34,
                      height: 4,
                      decoration: BoxDecoration(
                        color: preset.accentColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: preset.secondarySurfaceColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                height: 1.2,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected ? accent : tokens.mutedText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RadioOptionRow extends StatelessWidget {
  const _RadioOptionRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final tokens = AppThemeTokens.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Row(
          children: [
            Icon(icon, size: 20, color: selected ? accent : tokens.mutedText),
            const SizedBox(width: 12),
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
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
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

class _SwitchOptionRow extends StatelessWidget {
  const _SwitchOptionRow({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 14, 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: tokens.mutedText),
          const SizedBox(width: 12),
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
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _PinSetupDialog extends StatefulWidget {
  const _PinSetupDialog();

  @override
  State<_PinSetupDialog> createState() => _PinSetupDialogState();
}

class _PinSetupDialogState extends State<_PinSetupDialog> {
  final TextEditingController _ctrl = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _submit() {
    final pin = _ctrl.text.trim();
    if (pin.length < 4) {
      setState(
        () => _errorText = AppLocalizations.of(context).s.setPinDialogMinErr,
      );
      return;
    }
    Navigator.of(context).pop(pin);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.s.setPinDialogTitle),
      content: SingleChildScrollView(
        child: TextField(
          controller: _ctrl,
          autofocus: true,
          obscureText: true,
          keyboardType: TextInputType.number,
          maxLength: 6,
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(
            labelText: l10n.s.setPinDialogLabel,
            errorText: _errorText,
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.s.commonCancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l10n.s.commonSave),
        ),
      ],
    );
  }
}
