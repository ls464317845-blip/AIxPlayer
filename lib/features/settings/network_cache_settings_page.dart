import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/cache/network_cache_policy.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import '../../core/thumbnails/remote_thumbnail_matcher.dart';
import '../../core/ui/quick_snackbar.dart';
import '../library/cache_tasks_page.dart';

/// Sub-page under Settings -> 高级功能 -> 网络缓存设置, managing disk usage,
/// cache trigger strategy, retention duration, and LRU size cap.
class NetworkCacheSettingsPage extends ConsumerStatefulWidget {
  const NetworkCacheSettingsPage({super.key});

  @override
  ConsumerState<NetworkCacheSettingsPage> createState() =>
      _NetworkCacheSettingsPageState();
}

class _NetworkCacheSettingsPageState
    extends ConsumerState<NetworkCacheSettingsPage> {
  int _networkCacheBytes = 0;
  int _networkCacheFiles = 0;
  int _thumbnailCacheBytes = 0;

  @override
  void initState() {
    super.initState();
    _refreshStats();
  }

  Future<void> _refreshStats() async {
    final prefs = ref.read(appPreferencesProvider);
    final stats = await ref.read(networkVideoCacheProvider).getCacheStats(
          maxAge: prefs.networkCacheRetention.maxAge,
        );
    final thumbBytes =
        await ref.read(thumbnailServiceProvider).getCacheSizeBytes();
    if (!mounted) return;
    setState(() {
      _networkCacheBytes = stats.bytes;
      _networkCacheFiles = stats.fileCount;
      _thumbnailCacheBytes = thumbBytes;
    });
  }

  Future<void> _clearThumbnailCache() async {
    await ref.read(thumbnailServiceProvider).clearCache();
    await _refreshStats();
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: AppLocalizations.of(context).s.setNetCacheThumbClearedSnack,
    );
  }

  Future<void> _clearCache() async {
    await ref.read(networkVideoCacheProvider).clearCache();
    await _refreshStats();
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: AppLocalizations.of(context).s.setNetCacheClearedSnack,
    );
  }

  String _formatSize(int bytes) {
    if (bytes >= 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  Future<void> _pickStrategy(
    AppPreferences prefs,
    AppPreferencesNotifier notifier,
  ) async {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: tokens.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        final l10n = AppLocalizations.of(sheetCtx);
        return Column(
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
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.s.setNetCacheStrategySheetTitle,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            for (final strategy in NetworkCacheStrategy.values)
              ListTile(
                title: Text(strategy.localizedTitle(l10n)),
                subtitle: Text(
                  strategy.localizedSubtitle(l10n),
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: prefs.networkCacheStrategy == strategy
                    ? Icon(Icons.check_circle_rounded, color: accent)
                    : null,
                onTap: () {
                  notifier.setNetworkCacheStrategy(strategy);
                  Navigator.of(sheetCtx).pop();
                },
              ),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }

  Future<void> _pickNetworkThumbnailPolicy(
    AppPreferences prefs,
    AppPreferencesNotifier notifier,
  ) async {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: tokens.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        final l10n = AppLocalizations.of(sheetCtx);
        return Column(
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
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.s.setNetCacheThumbPolicySheetTitle,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            for (final policy in NetworkThumbnailPolicy.values)
              ListTile(
                title: Text(policy.localizedLabel(l10n)),
                subtitle: Text(
                  policy.localizedDescription(l10n),
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: prefs.networkThumbnailPolicy == policy
                    ? Icon(Icons.check_circle_rounded, color: accent)
                    : null,
                onTap: () {
                  notifier.setNetworkThumbnailPolicy(policy);
                  if (policy != NetworkThumbnailPolicy.disabled) {
                    ref.read(thumbnailServiceProvider).clearFailureCache();
                  }
                  Navigator.of(sheetCtx).pop();
                },
              ),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }

  Future<void> _pickRetention(
    AppPreferences prefs,
    AppPreferencesNotifier notifier,
  ) async {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: tokens.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        final l10n = AppLocalizations.of(sheetCtx);
        return Column(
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
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.s.setNetCacheRetentionSheetTitle,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            for (final retention in NetworkCacheRetention.values)
              ListTile(
                title: Text(retention.localizedLabel(l10n)),
                trailing: prefs.networkCacheRetention == retention
                    ? Icon(Icons.check_circle_rounded, color: accent)
                    : null,
                onTap: () async {
                  notifier.setNetworkCacheRetention(retention);
                  Navigator.of(sheetCtx).pop();
                  await ref
                      .read(networkVideoCacheProvider)
                      .prune(maxAge: retention.maxAge);
                  await _refreshStats();
                },
              ),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }

  Future<void> _pickThumbnailCacheMaxSize(
    AppPreferences prefs,
    AppPreferencesNotifier notifier,
  ) async {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: tokens.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        final l10n = AppLocalizations.of(sheetCtx);
        return Column(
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
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.s.setNetCacheThumbCapSheetTitle,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            for (final size in ThumbnailCacheMaxSize.values)
              ListTile(
                title: Text(size.localizedLabel(l10n)),
                trailing: prefs.thumbnailCacheMaxSize == size
                    ? Icon(Icons.check_circle_rounded, color: accent)
                    : null,
                onTap: () {
                  notifier.setThumbnailCacheMaxSize(size);
                  Navigator.of(sheetCtx).pop();
                },
              ),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }

  Future<void> _editRemoteThumbnailFolders(
    AppPreferences prefs,
    AppPreferencesNotifier notifier,
  ) async {
    final updated = await showDialog<String>(
      context: context,
      builder: (_) => _RemoteThumbFolderDialog(
        initialValue: prefs.remoteThumbnailFolderNames,
      ),
    );
    if (updated == null || !mounted) return;
    notifier.setRemoteThumbnailFolderNames(updated);
    ref.read(thumbnailServiceProvider).clearFailureCache();
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: AppLocalizations.of(context).s.setNetCacheRemoteFolderUpdatedSnack,
    );
  }

  Future<void> _pickMaxSize(
    AppPreferences prefs,
    AppPreferencesNotifier notifier,
  ) async {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: tokens.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        final l10n = AppLocalizations.of(sheetCtx);
        return Column(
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
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.s.setNetCacheMaxSizeSheetTitle,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            for (final cap in NetworkCacheMaxSize.values)
              ListTile(
                title: Text(cap.localizedLabel(l10n)),
                trailing: prefs.networkCacheMaxSize == cap
                    ? Icon(Icons.check_circle_rounded, color: accent)
                    : null,
                onTap: () async {
                  notifier.setNetworkCacheMaxSize(cap);
                  Navigator.of(sheetCtx).pop();
                  await ref
                      .read(networkVideoCacheProvider)
                      .prune(maxBytes: cap.maxBytes);
                  await _refreshStats();
                },
              ),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }

  Future<void> _pickIosSaveLocation(
    AppPreferences prefs,
    AppPreferencesNotifier notifier,
  ) async {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: tokens.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        final l10n = AppLocalizations.of(sheetCtx);
        return Column(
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
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.s.setNetCacheIosLocTitle,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            for (final loc in IosDownloadSaveLocation.values)
              ListTile(
                title: Text(loc.localizedLabel(l10n)),
                subtitle: Text(
                  loc.localizedSubtitle(l10n),
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                trailing: prefs.iosDownloadSaveLocation == loc
                    ? Icon(Icons.check_circle_rounded, color: accent)
                    : null,
                onTap: () {
                  notifier.setIosDownloadSaveLocation(loc);
                  Navigator.of(sheetCtx).pop();
                },
              ),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }

  Future<void> _showScrollableOptionSheet({
    required String title,
    required List<Widget> items,
  }) async {
    final tokens = AppThemeTokens.of(context);
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: tokens.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        final maxSheetHeight = MediaQuery.sizeOf(sheetCtx).height * 0.78;
        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxSheetHeight),
          child: SafeArea(
            top: false,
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
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: items,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickPlayerBufferPreset(
    AppPreferences prefs,
    AppPreferencesNotifier notifier,
  ) async {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final l10n = AppLocalizations.of(context);
    await _showScrollableOptionSheet(
      title: l10n.s.setNetCacheBufferCapSheetTitle,
      items: [
        for (final preset in PlayerBufferPreset.values)
          ListTile(
            title: Text(preset.localizedLabel(l10n)),
            subtitle: Text(
              preset.localizedDescription(l10n),
              style: TextStyle(fontSize: 12, color: tokens.mutedText),
            ),
            trailing: prefs.playerBufferPreset == preset
                ? Icon(Icons.check_circle_rounded, color: accent)
                : null,
            onTap: () {
              notifier.setPlayerBufferPreset(preset);
              Navigator.of(context).pop();
            },
          ),
      ],
    );
  }

  Future<void> _pickFeedPreloadMode(
    AppPreferences prefs,
    AppPreferencesNotifier notifier,
  ) async {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final l10n = AppLocalizations.of(context);
    await _showScrollableOptionSheet(
      title: l10n.s.setNetCachePreloadModeSheetTitle,
      items: [
        for (final mode in FeedPreloadMode.values)
          ListTile(
            title: Text(mode.localizedLabel(l10n)),
            subtitle: Text(
              mode.localizedDescription(l10n),
              style: TextStyle(fontSize: 12, color: tokens.mutedText),
            ),
            trailing: prefs.feedPreloadMode == mode
                ? Icon(Icons.check_circle_rounded, color: accent)
                : null,
            onTap: () {
              notifier.setFeedPreloadMode(mode);
              Navigator.of(context).pop();
            },
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.s.setNetCacheTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Text(
              l10n.s.setNetCacheStorageSection,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: tokens.mutedText,
              ),
            ),
          ),
          Material(
            color: tokens.cardBackground,
            borderRadius: BorderRadius.circular(14),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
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
                              l10n.s.setNetCacheUsageTitle,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.s.setNetCacheUsageSub(
                                _formatSize(_networkCacheBytes),
                                '$_networkCacheFiles',
                                prefs.networkCacheMaxSize.localizedLabel(l10n),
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
                        onPressed: _clearCache,
                        child: Text(
                          l10n.clearCacheButton,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(indent: 48, height: 1),
                ValueListenableBuilder<List<NetworkCacheTaskInfo>>(
                  valueListenable:
                      ref.read(networkVideoCacheProvider).tasksNotifier,
                  builder: (ctx, tasks, _) {
                    final activeCount = tasks.where((t) => t.isActive).length;
                    return ListTile(
                      key: const Key('settings_cache_tasks_entry'),
                      leading: Icon(
                        Icons.downloading_rounded,
                        size: 20,
                        color: tokens.mutedText,
                      ),
                      title: Text(
                        l10n.s.setNetCacheTasksTitle,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            activeCount > 0
                                ? l10n.s.setNetCacheTasksActive('$activeCount')
                                : l10n.s.setNetCacheTasksViewList,
                            style: TextStyle(
                              fontSize: 13,
                              color: tokens.mutedText,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 18,
                            color: tokens.mutedText,
                          ),
                        ],
                      ),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const CacheTasksPage(),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 18, 12, 8),
            child: Text(
              l10n.s.setNetCachePolicySection,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: tokens.mutedText,
              ),
            ),
          ),
          Material(
            color: tokens.cardBackground,
            borderRadius: BorderRadius.circular(14),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  key: const Key('settings_network_cache_strategy'),
                  leading: Icon(
                    Icons.tune_rounded,
                    size: 20,
                    color: tokens.mutedText,
                  ),
                  title: Text(
                    l10n.s.setNetCacheStrategyTitle,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    prefs.networkCacheStrategy.localizedSubtitle(l10n),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        prefs.networkCacheStrategy.localizedTitle(l10n),
                        style: TextStyle(fontSize: 13, color: tokens.mutedText),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: tokens.mutedText,
                      ),
                    ],
                  ),
                  onTap: () => _pickStrategy(prefs, notifier),
                ),
                const Divider(indent: 48),
                ListTile(
                  key: const Key('settings_network_cache_retention'),
                  leading: Icon(
                    Icons.schedule_rounded,
                    size: 20,
                    color: tokens.mutedText,
                  ),
                  title: Text(
                    l10n.s.setNetCacheRetentionTitle,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        prefs.networkCacheRetention.localizedLabel(l10n),
                        style: TextStyle(fontSize: 13, color: tokens.mutedText),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: tokens.mutedText,
                      ),
                    ],
                  ),
                  onTap: () => _pickRetention(prefs, notifier),
                ),
                const Divider(indent: 48),
                ListTile(
                  key: const Key('settings_network_cache_max_size'),
                  leading: Icon(
                    Icons.sd_storage_outlined,
                    size: 20,
                    color: tokens.mutedText,
                  ),
                  title: Text(
                    l10n.s.setNetCacheMaxSizeTitle,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        prefs.networkCacheMaxSize.localizedLabel(l10n),
                        style: TextStyle(fontSize: 13, color: tokens.mutedText),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: tokens.mutedText,
                      ),
                    ],
                  ),
                  onTap: () => _pickMaxSize(prefs, notifier),
                ),
                const Divider(indent: 48),
                ListTile(
                  key: const Key('settings_network_thumbnail_policy'),
                  leading: Icon(
                    Icons.image_outlined,
                    size: 20,
                    color: tokens.mutedText,
                  ),
                  title: Text(
                    l10n.s.setNetCacheThumbPolicyTitle,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    prefs.networkThumbnailPolicy.localizedDescription(l10n),
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        prefs.networkThumbnailPolicy.localizedLabel(l10n),
                        style: TextStyle(fontSize: 13, color: tokens.mutedText),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: tokens.mutedText,
                      ),
                    ],
                  ),
                  onTap: () => _pickNetworkThumbnailPolicy(prefs, notifier),
                ),
                const Divider(indent: 48),
                SwitchListTile(
                  key: const Key('settings_prefer_remote_sidecar_thumbnails'),
                  secondary: Icon(
                    Icons.photo_library_outlined,
                    size: 20,
                    color: tokens.mutedText,
                  ),
                  title: Text(
                    l10n.s.setNetCacheSidecarTitle,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    l10n.s.setNetCacheSidecarSub,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                  value: prefs.preferRemoteSidecarThumbnails,
                  onChanged: (enabled) {
                    notifier.setPreferRemoteSidecarThumbnails(enabled);
                    ref.read(thumbnailServiceProvider).clearFailureCache();
                  },
                ),
                if (prefs.preferRemoteSidecarThumbnails) ...[
                  const Divider(indent: 48),
                  ListTile(
                    key: const Key('settings_remote_thumbnail_folders'),
                    leading: Icon(
                      Icons.folder_special_outlined,
                      size: 20,
                      color: tokens.mutedText,
                    ),
                    title: Text(
                      l10n.s.setNetCacheRemoteFolderTitle,
                      style:
                          const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text(
                      prefs.remoteThumbnailFolderNames,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: tokens.mutedText),
                    ),
                    trailing: Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: tokens.mutedText,
                    ),
                    onTap: () => _editRemoteThumbnailFolders(prefs, notifier),
                  ),
                ],
                const Divider(indent: 48),
                ListTile(
                  key: const Key('settings_thumbnail_cache_max_size'),
                  leading: Icon(
                    Icons.collections_outlined,
                    size: 20,
                    color: tokens.mutedText,
                  ),
                  title: Text(
                    l10n.s.setNetCacheThumbCapSheetTitle,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    l10n.s.setNetCacheThumbCurrentSize(
                      _formatSize(_thumbnailCacheBytes),
                    ),
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_thumbnailCacheBytes > 0) ...[
                        TextButton(
                          onPressed: _clearThumbnailCache,
                          style: TextButton.styleFrom(
                            minimumSize: const Size(44, 30),
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            l10n.s.clearCacheButton,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        const SizedBox(width: 4),
                      ],
                      Text(
                        prefs.thumbnailCacheMaxSize.localizedLabel(l10n),
                        style: TextStyle(fontSize: 13, color: tokens.mutedText),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: tokens.mutedText,
                      ),
                    ],
                  ),
                  onTap: () => _pickThumbnailCacheMaxSize(prefs, notifier),
                ),
                if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) ...[
                  const Divider(indent: 48),
                  ListTile(
                    key: const Key('settings_ios_download_location'),
                    leading: Icon(
                      Icons.save_alt_rounded,
                      size: 20,
                      color: tokens.mutedText,
                    ),
                    title: Text(
                      l10n.s.setNetCacheIosLocTitle,
                      style:
                          const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          prefs.iosDownloadSaveLocation.localizedLabel(l10n),
                          style:
                              TextStyle(fontSize: 13, color: tokens.mutedText),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: tokens.mutedText,
                        ),
                      ],
                    ),
                    onTap: () => _pickIosSaveLocation(prefs, notifier),
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 18, 12, 8),
            child: Text(
              l10n.s.setNetCachePlaybackSection,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: tokens.mutedText,
              ),
            ),
          ),
          Material(
            color: tokens.cardBackground,
            borderRadius: BorderRadius.circular(14),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  key: const Key('settings_player_buffer_preset'),
                  leading: Icon(
                    Icons.memory_rounded,
                    size: 20,
                    color: tokens.mutedText,
                  ),
                  title: Text(
                    l10n.s.setNetCacheBufferCapTitle,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    prefs.playerBufferPreset.localizedDescription(l10n),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        prefs.playerBufferPreset.localizedLabel(l10n),
                        style: TextStyle(fontSize: 13, color: tokens.mutedText),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: tokens.mutedText,
                      ),
                    ],
                  ),
                  onTap: () => _pickPlayerBufferPreset(prefs, notifier),
                ),
                const Divider(indent: 48),
                ListTile(
                  key: const Key('settings_feed_preload_mode'),
                  leading: Icon(
                    Icons.bolt_rounded,
                    size: 20,
                    color: tokens.mutedText,
                  ),
                  title: Text(
                    l10n.s.setNetCachePreloadModeTitle,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    prefs.feedPreloadMode.localizedDescription(l10n),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        prefs.feedPreloadMode.localizedLabel(l10n),
                        style: TextStyle(fontSize: 13, color: tokens.mutedText),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: tokens.mutedText,
                      ),
                    ],
                  ),
                  onTap: () => _pickFeedPreloadMode(prefs, notifier),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RemoteThumbFolderDialog extends StatefulWidget {
  const _RemoteThumbFolderDialog({required this.initialValue});

  final String initialValue;

  @override
  State<_RemoteThumbFolderDialog> createState() =>
      _RemoteThumbFolderDialogState();
}

class _RemoteThumbFolderDialogState extends State<_RemoteThumbFolderDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.s.setNetCacheRemoteFolderTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.s.setNetCacheRemoteFolderDesc,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: kDefaultRemoteThumbnailFolders,
            ),
            maxLines: 2,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            _controller.text = kDefaultRemoteThumbnailFolders;
          },
          child: Text(l10n.s.setNetCacheRestoreDefault),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.s.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: Text(l10n.s.commonSave),
        ),
      ],
    );
  }
}
