import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ai/local_llm_client.dart';
import '../../core/cache/network_cache_policy.dart';
import '../../core/config/pro_features.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/models/media_item.dart';
import '../../core/models/source_config.dart';
import '../../core/models/tag_category.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import '../../core/ui/quick_snackbar.dart';
import '../feed/feed_controller.dart';
import '../library/tag_category_manager_page.dart';
import 'favorite_icon_settings_page.dart';
import 'gesture_settings_page.dart';
import 'network_cache_settings_page.dart';
import 'network_feed_settings_page.dart';
import 'video_fit_settings_page.dart';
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
        const SnackBar(content: Text('PIN 码保存失败，请检查系统安全存储权限')),
      );
      return;
    }
    ref.read(appPreferencesProvider.notifier).setAppLockEnabled(true);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('已加密保存 PIN 码并开启应用锁')),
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

    setState(() {
      _testingLlm = true;
      _llmStatus = '正在测试局域网接口连通性...';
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
                ? kTop100Languages
                : kTop100Languages.where((lang) {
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
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: filtered.length + (q.isEmpty ? 1 : 0),
                      separatorBuilder: (_, _) => const Divider(indent: 16),
                      itemBuilder: (context, index) {
                        if (q.isEmpty && index == 0) {
                          final selected = currentLocaleCode == 'system';
                          return ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            leading: Icon(
                              Icons.phone_iphone_rounded,
                              color: selected ? accent : tokens.mutedText,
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
                            trailing: selected
                                ? Icon(Icons.check_circle_rounded, color: accent)
                                : null,
                            onTap: () {
                              onSelect('system');
                              Navigator.of(sheetCtx).pop();
                            },
                          );
                        }
                        final lang = filtered[q.isEmpty ? index - 1 : index];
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
                            '${lang.chineseName} · ${lang.englishName}',
                            style: TextStyle(
                              fontSize: 12,
                              color: tokens.mutedText,
                            ),
                          ),
                          trailing: selected
                              ? Icon(Icons.check_circle_rounded, color: accent)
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

  String _gestureLabel(GesturePreset preset) {
    return preset == GesturePreset.classicSwipe ? '经典刷片' : '抖音精选';
  }

  String _startupTabLabel(int tabIndex) => switch (tabIndex) {
        0 => '刷片',
        1 => '资源库',
        2 => '浏览器',
        3 => '设置',
        _ => '资源库',
      };

  Future<void> _pickDefaultStartupTab(
    BuildContext context,
    AppPreferences prefs,
  ) async {
    final selected = await showDialog<int>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('默认启动页面'),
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
                  Text(_startupTabLabel(idx)),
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

  String _feedSourceSummary(AppPreferences prefs) {
    switch (prefs.feedSourceMode) {
      case FeedSourceMode.all:
        return '全部视频（本地库 + 网络库）';
      case FeedSourceMode.localOnly:
        return '仅本地库';
      case FeedSourceMode.networkOnly:
        return '仅网络库';
      case FeedSourceMode.customSources:
        final ids = prefs.feedSelectedSourceIds;
        if (ids.isEmpty) return '自定义数据源（尚未勾选）';
        final names = _knownSources
            .where((s) => ids.contains(s.id))
            .map((s) => s.name)
            .toList(growable: false);
        if (names.isEmpty) return '自定义数据源（已选 ${ids.length} 个）';
        if (names.length <= 2) {
          return '自定义：${names.join('、')}';
        }
        return '自定义：${names.take(2).join('、')} 等 ${names.length} 个源';
    }
  }

  Future<void> _openFeedSourcePicker(BuildContext context) async {
    final sources = await ref.read(mediaStatsRepositoryProvider).getSources();
    if (!context.mounted) return;
    setState(() => _knownSources = sources);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetCtx) {
        return Consumer(
          builder: (ctx, sheetRef, _) {
            final prefs = sheetRef.watch(appPreferencesProvider);
            final notifier = sheetRef.read(appPreferencesProvider.notifier);
            final tokens = AppThemeTokens.of(ctx);
            final accent = Theme.of(ctx).colorScheme.primary;
            final selectedIds = prefs.feedSelectedSourceIds.toSet();

            return ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(ctx).height * 0.78,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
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
                    padding: const EdgeInsets.fromLTRB(20, 14, 12, 8),
                    child: Row(
                      children: [
                        Icon(
                          Icons.video_collection_outlined,
                          size: 20,
                          color: accent,
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            '刷片内容来源',
                            style: TextStyle(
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
                  Flexible(
                    child: ListView(
                      shrinkWrap: true,
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                      children: [
                        for (final mode in FeedSourceMode.values)
                          ListTile(
                            key: Key('feed_source_mode_${mode.name}'),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            leading: Icon(
                              switch (mode) {
                                FeedSourceMode.all => Icons.all_inclusive_rounded,
                                FeedSourceMode.localOnly =>
                                  Icons.phone_android_rounded,
                                FeedSourceMode.networkOnly =>
                                  Icons.cloud_outlined,
                                FeedSourceMode.customSources =>
                                  Icons.checklist_rtl_rounded,
                              },
                              color: prefs.feedSourceMode == mode
                                  ? accent
                                  : tokens.mutedText,
                            ),
                            title: Text(
                              mode.label,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              mode.description,
                              style: TextStyle(
                                fontSize: 12,
                                color: tokens.mutedText,
                              ),
                            ),
                            trailing: Icon(
                              prefs.feedSourceMode == mode
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              color: prefs.feedSourceMode == mode
                                  ? accent
                                  : tokens.mutedText,
                            ),
                            onTap: () {
                              notifier.setFeedSourceMode(mode);
                              if (mode == FeedSourceMode.customSources &&
                                  prefs.feedSelectedSourceIds.isEmpty &&
                                  sources.isNotEmpty) {
                                notifier.setFeedSelectedSourceIds(
                                  sources.map((s) => s.id).toList(),
                                );
                              }
                              unawaited(
                                sheetRef
                                    .read(feedControllerProvider.notifier)
                                    .reloadFromRepository(),
                              );
                            },
                          ),
                        if (prefs.feedSourceMode ==
                            FeedSourceMode.customSources) ...[
                          const Divider(height: 20),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                            child: Row(
                              children: [
                                Text(
                                  '选择参与刷片的数据源（${selectedIds.length}/${sources.length}）',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: tokens.mutedText,
                                  ),
                                ),
                                const Spacer(),
                                if (sources.isNotEmpty)
                                  TextButton(
                                    onPressed: () {
                                      final allSelected =
                                          selectedIds.length == sources.length;
                                      notifier.setFeedSelectedSourceIds(
                                        allSelected
                                            ? const []
                                            : sources
                                                .map((s) => s.id)
                                                .toList(),
                                      );
                                      unawaited(
                                        sheetRef
                                            .read(
                                                feedControllerProvider.notifier)
                                            .reloadFromRepository(),
                                      );
                                    },
                                    child: Text(
                                      selectedIds.length == sources.length
                                          ? '全不选'
                                          : '全选',
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (sources.isEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 16,
                              ),
                              child: Text(
                                '暂无已配置的数据源，请先前往「资源库」扫描本机或添加网络源。',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: tokens.mutedText,
                                ),
                              ),
                            )
                          else
                            for (final src in sources)
                              CheckboxListTile(
                                key: Key('feed_custom_source_${src.id}'),
                                value: selectedIds.contains(src.id),
                                secondary: Icon(
                                  src.type == MediaSourceType.local
                                      ? Icons.folder_outlined
                                      : Icons.dns_outlined,
                                  size: 20,
                                  color: selectedIds.contains(src.id)
                                      ? accent
                                      : tokens.mutedText,
                                ),
                                title: Text(
                                  src.name,
                                  style: const TextStyle(fontSize: 14.5),
                                ),
                                subtitle: Text(
                                  src.type == MediaSourceType.local
                                      ? src.rootPath
                                      : '${src.type.name.toUpperCase()} · ${src.host.isNotEmpty ? src.host : src.rootPath}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: tokens.mutedText,
                                  ),
                                ),
                                onChanged: (_) {
                                  notifier.toggleFeedSelectedSourceId(src.id);
                                  unawaited(
                                    sheetRef
                                        .read(feedControllerProvider.notifier)
                                        .reloadFromRepository(),
                                  );
                                },
                              ),
                        ],
                      ],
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
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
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
                      height: 112,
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
                                    featureName: '${l10n.themeName(preset)} 主题',
                                    description:
                                        '免费版内置「iOS 深色 / iOS 浅色 / 极光青」3 套基础主题；其余 7 套精选高颜值主题将在 Pro 版本中开放。',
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
          const _SettingsSectionHeader('高级功能'),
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
                            const Text(
                              '默认启动页面',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '下次启动 App 时默认打开：${_startupTabLabel(prefs.defaultStartupTab)}',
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
                title: const Text(
                  '进入刷片自动播放',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                subtitle: Text(
                  '关闭后进入或切回刷片页时保持暂停，防止公共场合突然出声',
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
                            const Text(
                              '刷片内容来源',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _feedSourceSummary(prefs),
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
                            const Text(
                              '手势设置',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '竖屏 ${_gestureLabel(prefs.portraitGesturePreset)} · 全屏 ${_gestureLabel(prefs.landscapeGesturePreset)}',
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
                            const Text(
                              '画面比例与铺满',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '竖屏 ${prefs.portraitVideoFit.label} · 全屏 ${prefs.landscapeVideoFit.label}',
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
                            const Text(
                              '网络缓存设置',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '已占用 ${_formatCacheSize(_networkCacheBytes)} · ${prefs.networkCacheStrategy.title} · ${prefs.networkCacheRetention.label}',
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
                        Icons.star_outline_rounded,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '收藏图标样式',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              prefs.favoriteIconStyle.label,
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
                title: l10n.deleteMoveToTrashTitle,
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
                            l10n.thumbnailCacheSubtitle(cacheMb),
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
          const _SettingsSectionHeader('网络源与扩展脚本'),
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
                            const Text(
                              '网络订阅与 WebDAV 设置',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'M3U/JSON 默认请求头与每 ${prefs.networkFeedSettings.autoRefreshHours} 小时刷新',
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
          _SettingsSectionHeader('观影统计与偏好'),
          _GroupedInsetCard(
            children: [
              ListTile(
                leading: const Icon(Icons.analytics_outlined),
                title: Row(
                  children: [
                    const Flexible(child: Text('观影偏好与时长报告')),
                    if (!ref.watch(proEntitlementProvider).canUseViewingStats) ...[
                      const SizedBox(width: 6),
                      const ProBadge(),
                    ],
                  ],
                ),
                subtitle: Text(
                  '查看累计观影时长、完播率、最爱分类与高频标签排行',
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  if (!ref.read(proEntitlementProvider).canUseViewingStats) {
                    unawaited(
                      showProFeatureDialog(
                        context,
                        featureName: '观影偏好与时长统计报告',
                        description:
                            '累计观影时长、偏好排行与片库数据分析报告将在 Pro 版本中开放。',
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
                      decoration: const InputDecoration(
                        labelText: '模型名称',
                        hintText: 'qwen2.5-vl:7b',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _apiKeyCtrl,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'API Key（可选）',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _tmdbKeyCtrl,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'TMDB API Key（可选 · 优先刮削影视海报与标签）',
                        hintText: '留空则优先读取本地 .nfo，未命中时走 AI 识片',
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'AI 分类与打标策略',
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
                            label: Text(mode.label),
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
                      prefs.aiClassificationMode.description,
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
                      title: const Text('分类与标签管理'),
                      subtitle: Text(
                        '${prefs.effectiveTagTaxonomy.categories.length} 个分类 · ${prefs.effectiveTagTaxonomy.allowedAiCategories().values.fold<int>(0, (sum, list) => sum + list.length)} 个 AI 可用标签（支持批量创建）',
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
          const _SettingsSectionHeader('交流群与 Pro 授权'),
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
                      ? 'AIxPlayer Pro · 已激活'
                      : '激活 AIxPlayer Pro',
                ),
                subtitle: Text(
                  prefs.verifiedProLicense != null
                      ? '${prefs.verifiedProLicense!.tierDisplayName}（编号 ${prefs.verifiedProLicense!.id}）'
                      : '输入离线激活码（AIX-...），解锁全部高级功能',
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => showProActivationDialog(context),
              ),
              const Divider(indent: 56),
              ListTile(
                key: const Key('settings_copy_qq_group'),
                leading: const Icon(Icons.forum_outlined),
                title: const Text('AIxPlayer 官方 QQ 群'),
                subtitle: Text(
                  '群号：$kCommunityQqGroup（反馈、交流、获取 Pro 激活码）',
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: const Icon(Icons.copy_rounded, size: 18),
                onTap: () {
                  Clipboard.setData(
                    const ClipboardData(text: kCommunityQqGroup),
                  );
                  showQuickFeedbackSnackBar(
                    ScaffoldMessenger.of(context),
                    message: '已复制 QQ 群号：$kCommunityQqGroup',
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
        width: 92,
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
                    alignment: Alignment.centerLeft,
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
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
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
      setState(() => _errorText = '请输入至少 4 位数字 PIN');
      return;
    }
    Navigator.of(context).pop(pin);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('设置应用隐私 PIN 码'),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        obscureText: true,
        keyboardType: TextInputType.number,
        maxLength: 6,
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          labelText: '输入 4～6 位数字 PIN',
          errorText: _errorText,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('保存'),
        ),
      ],
    );
  }
}
