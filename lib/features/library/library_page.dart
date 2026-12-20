import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../core/cache/network_cache_policy.dart';
import '../../core/config/pro_features.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/layout/responsive_layout.dart';
import '../../core/models/media_item.dart';
import '../../core/models/source_config.dart';
import '../../core/models/tag_category.dart';
import '../../core/providers/app_providers.dart';
import '../../core/sources/media_source.dart';
import '../../core/theme/app_themes.dart';
import '../../core/thumbnails/local_thumbnail_image.dart';
import '../../core/thumbnails/thumbnail_service.dart';
import '../../core/ui/quick_snackbar.dart';
import '../feed/feed_controller.dart';
import '../feed/standalone_player_page.dart';
import 'ai_search_sheet.dart';
import 'cache_tasks_page.dart';
import 'tag_category_manager_page.dart';
import 'widgets/add_source_dialog.dart';
import 'widgets/cold_cleanup_sheet.dart';
import 'widgets/folder_browser_view.dart';
import 'widgets/poster_placeholder_cover.dart';

enum LibraryScope { local, network }

enum _LibraryFilter { all, favorites, cached, disliked, trashed }

/// Responsive waterfall & folder-hierarchy media library with a compact
/// collapsible header, lazy hardware/keyframe thumbnails, multi-tag & disliked
/// filtering, batch selection/deletion, source editing, and Cold Data Cleanup.
class LibraryPage extends ConsumerStatefulWidget {
  const LibraryPage({
    super.key,
    this.scope = LibraryScope.local,
  });

  final LibraryScope scope;

  @override
  ConsumerState<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends ConsumerState<LibraryPage> {
  List<SourceConfig> _sources = const [];
  List<MediaItem> _items = const [];
  List<String> _availableTags = const [];
  String? _selectedSourceId;
  _LibraryFilter _filter = _LibraryFilter.all;
  LibrarySort _sort = LibrarySort.coldLargeFirst;
  String _currentFolderPath = '';
  final Set<String> _selectedTags = {};
  final Set<String> _selectedCategoryIds = {};
  TagMatchMode _tagMatchMode = TagMatchMode.any;
  String _searchQuery = '';
  bool _loading = false;
  bool _selectionMode = false;
  bool _batchBusy = false;
  final Set<String> _selectedItemIds = {};
  final TextEditingController _searchCtrl = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  MediaSourceType get _scopedSourceType =>
      widget.scope == LibraryScope.local
          ? MediaSourceType.local
          : MediaSourceType.smb;

  bool _matchesScope(SourceConfig s) => widget.scope == LibraryScope.local
      ? s.type == MediaSourceType.local
      : s.type != MediaSourceType.local;

  @override
  void initState() {
    super.initState();
    _currentFolderPath =
        ref.read(libraryFolderPathsProvider)[widget.scope.name] ?? '';
    _searchFocusNode.addListener(() {
      if (mounted) setState(() {});
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadData());
  }

  void _setFolderPath(String nextPath) {
    setState(() => _currentFolderPath = nextPath);
    ref
        .read(libraryFolderPathsProvider.notifier)
        .setPath(widget.scope.name, nextPath);
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  List<MediaItem> get _selectedItems => _items
      .where((item) => _selectedItemIds.contains(item.id))
      .toList(growable: false);

  int get _selectedTotalBytes =>
      _selectedItems.fold<int>(0, (sum, item) => sum + item.sizeBytes);

  bool get _allVisibleSelected =>
      _items.isNotEmpty &&
      _items.every((item) => _selectedItemIds.contains(item.id));

  Future<void> _loadData({bool silent = false}) async {
    if (!silent) {
      setState(() => _loading = true);
    }
    final repo = ref.read(mediaStatsRepositoryProvider);
    var allSources = await repo.getSources();

    if (widget.scope == LibraryScope.local) {
      if (kIsWeb && allSources.isEmpty) {
        final demoConfig = SourceConfig(
          id: 'web_demo_source',
          name: 'Web 演示媒体库',
          type: MediaSourceType.local,
          rootPath: '/demo',
          createdAt: DateTime.now(),
        );
        await repo.upsertSource(demoConfig);
        final source =
            await ref.read(mediaSourceRegistryProvider).getOrCreate(demoConfig);
        final discovered = await source.scanMedia();
        await repo.upsertDiscoveredItems(discovered);
        allSources = await repo.getSources();
      } else if (!kIsWeb && allSources.isEmpty) {
        await ref.read(feedControllerProvider.notifier).scanDefaultLocalMedia();
        allSources = await repo.getSources();
      }
    }

    final scopedSources =
        allSources.where(_matchesScope).toList(growable: false);
    if (_selectedSourceId != null &&
        !scopedSources.any((s) => s.id == _selectedSourceId)) {
      _selectedSourceId = null;
    }

    final querySourceType =
        widget.scope == LibraryScope.local ? MediaSourceType.local : null;
    final availableTags = await repo.getAllTags(
      sourceId: _selectedSourceId,
      sourceType: querySourceType,
    );
    final taxonomy = ref.read(appPreferencesProvider).effectiveTagTaxonomy;
    final effectiveFilterTags = taxonomy.expandFilterTags(
      selectedCategoryIds: _selectedCategoryIds,
      selectedTags: _selectedTags,
      allKnownTags: availableTags,
    );
    final effectiveMatchMode = _selectedCategoryIds.isNotEmpty
        ? TagMatchMode.any
        : _tagMatchMode;
    var items = await repo.queryLibrary(
      sourceId: _selectedSourceId,
      sourceType: querySourceType,
      sort: _sort,
      favoritesOnly: _filter == _LibraryFilter.favorites,
      trashedOnly: _filter == _LibraryFilter.trashed,
      dislikedOnly: _filter == _LibraryFilter.disliked,
      excludeDisliked: _filter == _LibraryFilter.all,
      filterTags: effectiveFilterTags,
      tagMatchMode: effectiveMatchMode,
      searchQuery: _searchQuery,
    );
    if (widget.scope == LibraryScope.local && _selectedSourceId == null) {
      items = deduplicateLocalMediaItems(items);
    }
    if (widget.scope == LibraryScope.network) {
      items = items
          .where((e) => e.sourceType.isNetworkSource)
          .toList(growable: false);
    }

    if (widget.scope == LibraryScope.network &&
        _filter == _LibraryFilter.cached) {
      final prefs = ref.read(appPreferencesProvider);
      final cachedIds = await ref
          .read(networkVideoCacheProvider)
          .filterCachedIds(
            items.map((e) => e.id),
            maxAge: prefs.networkCacheRetention.maxAge,
          );
      items = items
          .where((e) => cachedIds.contains(e.id))
          .toList(growable: false);
    }

    if (!mounted) return;
    final visibleIds = items.map((e) => e.id).toSet();
    setState(() {
      _sources = scopedSources;
      _availableTags = availableTags;
      _items = items;
      _selectedItemIds.retainAll(visibleIds);
      _loading = false;
    });
  }

  void _toggleSelectionMode() {
    setState(() {
      _selectionMode = !_selectionMode;
      if (!_selectionMode) {
        _selectedItemIds.clear();
      }
    });
  }

  void _enterSelectionWith(MediaItem item) {
    setState(() {
      _selectionMode = true;
      _selectedItemIds.add(item.id);
    });
  }

  void _toggleItemSelection(MediaItem item) {
    setState(() {
      if (_selectedItemIds.contains(item.id)) {
        _selectedItemIds.remove(item.id);
      } else {
        _selectedItemIds.add(item.id);
      }
    });
  }

  void _toggleSelectAllVisible() {
    setState(() {
      if (_allVisibleSelected) {
        _selectedItemIds.clear();
      } else {
        _selectedItemIds
          ..clear()
          ..addAll(_items.map((e) => e.id));
      }
    });
  }

  Future<void> _batchEnrichSelected() async {
    final targets = _selectedItems;
    if (targets.isEmpty || _batchBusy) return;
    setState(() => _batchBusy = true);
    try {
      final prefs = ref.read(appPreferencesProvider);
      final service = ref.read(hybridMetadataServiceProvider);
      var enriched = 0;
      for (var i = 0; i < targets.length; i++) {
        final item = targets[i];
        await service.enrichItem(
          item: item,
          llmConfig: prefs.llmConfig,
          tmdbApiKey: prefs.tmdbApiKey,
          classificationMode: prefs.aiClassificationMode,
          allowedCategories: prefs.effectiveTagTaxonomy.allowedAiCategories(),
        );
        enriched++;
        if (i + 1 < targets.length) {
          await Future<void>.delayed(const Duration(seconds: 1));
        }
      }
      if (mounted) {
        setState(() {
          _selectedItemIds.clear();
          _selectionMode = false;
        });
      }
      await ref.read(feedControllerProvider.notifier).reloadFromRepository();
      await _loadData();
      _showSnack('已完成 $enriched 个视频的 AI 识片/刮削');
    } catch (e) {
      _showSnack('识片/刮削失败：$e');
    } finally {
      if (mounted) setState(() => _batchBusy = false);
    }
  }

  Future<void> _batchCacheSelected() async {
    final targets = _selectedItems
        .where((e) => e.sourceType == MediaSourceType.smb)
        .toList(growable: false);
    if (targets.isEmpty || _batchBusy) return;
    setState(() => _batchBusy = true);
    try {
      final prefs = ref.read(appPreferencesProvider);
      final cache = ref.read(networkVideoCacheProvider);
      final registry = ref.read(mediaSourceRegistryProvider);
      var cachedCount = 0;
      for (final item in targets) {
        final cfg = _sources.where((s) => s.id == item.sourceId).firstOrNull;
        if (cfg == null) continue;
        final ext = p.extension(item.relativePath);
        await cache.cacheFromStream(
          itemId: item.id,
          title: item.title,
          expectedTotalBytes: item.sizeBytes,
          extensionHint: ext.isEmpty ? '.mp4' : ext,
          triggerSource: CacheTriggerSource.manual,
          openStream: () => registry.openDownloadStream(cfg, item),
          maxAge: prefs.networkCacheRetention.maxAge,
          maxBytes: prefs.networkCacheMaxSize.maxBytes,
        );
        cachedCount++;
      }
      if (mounted) {
        setState(() {
          _selectedItemIds.clear();
          _selectionMode = false;
        });
      }
      await _loadData();
      _showSnack('已缓存 $cachedCount 个网络视频到本地');
    } catch (e) {
      _showSnack('缓存失败：$e');
    } finally {
      if (mounted) setState(() => _batchBusy = false);
    }
  }

  Future<void> _batchClearCachedSelected() async {
    final targets = _selectedItems;
    if (targets.isEmpty || _batchBusy) return;
    setState(() => _batchBusy = true);
    try {
      final cache = ref.read(networkVideoCacheProvider);
      var removed = 0;
      for (final item in targets) {
        if (await cache.removeCachedItem(item.id)) {
          removed++;
        }
      }
      if (mounted) {
        setState(() {
          _selectedItemIds.clear();
          _selectionMode = false;
        });
      }
      await _loadData();
      _showSnack('已清除 $removed 个本地缓存');
    } finally {
      if (mounted) setState(() => _batchBusy = false);
    }
  }

  Future<void> _batchRestoreInterested() async {
    final targets = _selectedItems;
    if (targets.isEmpty || _batchBusy) return;
    setState(() => _batchBusy = true);
    try {
      final repo = ref.read(mediaStatsRepositoryProvider);
      for (final item in targets) {
        await repo.setDisliked(itemId: item.id, isDisliked: false);
      }
      if (mounted) {
        setState(() {
          _selectedItemIds.clear();
          _selectionMode = false;
        });
      }
      await ref.read(feedControllerProvider.notifier).reloadFromRepository();
      await _loadData();
      _showSnack('已恢复 ${targets.length} 个视频');
    } finally {
      if (mounted) setState(() => _batchBusy = false);
    }
  }

  void _showSnack(
    String text, {
    Duration duration = kDefaultFeedbackDuration,
  }) {
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: text,
      duration: duration,
      maxLines: 2,
    );
  }

  Map<String, List<MediaItem>> _groupBySource(List<MediaItem> items) {
    final grouped = <String, List<MediaItem>>{};
    for (final item in items) {
      grouped.putIfAbsent(item.sourceId, () => []).add(item);
    }
    return grouped;
  }

  Future<void> _batchRestoreTrashed() async {
    final targets = _selectedItems;
    if (targets.isEmpty || _batchBusy) return;
    setState(() => _batchBusy = true);
    try {
      final repo = ref.read(mediaStatsRepositoryProvider);
      final registry = ref.read(mediaSourceRegistryProvider);
      var restoredCount = 0;
      for (final entry in _groupBySource(targets).entries) {
        final cfg = _sources.where((s) => s.id == entry.key).firstOrNull;
        Map<String, String> restoredMap = {
          for (final item in entry.value) item.id: item.uri,
        };
        if (cfg != null) {
          final src = await registry.getOrCreate(cfg);
          restoredMap = await src.restoreManyFromTrash(entry.value);
        }
        for (final item in entry.value) {
          final nextUri = restoredMap[item.id];
          if (nextUri == null) continue;
          await repo.setTrashed(
            itemId: item.id,
            isTrashed: false,
            trashedUri: nextUri,
          );
          restoredCount++;
        }
      }
      if (mounted) {
        setState(() {
          _selectedItemIds.clear();
          _selectionMode = false;
        });
      }
      await ref.read(feedControllerProvider.notifier).reloadFromRepository();
      await _loadData();
      _showSnack('已从待清理箱恢复 $restoredCount 个视频');
    } on MediaTrashCancelledException {
      _showSnack('已取消恢复');
    } catch (e) {
      _showSnack('恢复失败：$e');
    } finally {
      if (mounted) setState(() => _batchBusy = false);
    }
  }

  Future<void> _batchDeleteSelected() async {
    final targets = _selectedItems;
    if (targets.isEmpty || _batchBusy) return;

    final deleteBehavior = ref.read(appPreferencesProvider).deleteBehavior;
    final permanent = _filter == _LibraryFilter.trashed ||
        deleteBehavior == DeleteBehavior.permanentWithConfirm;

    if (permanent) {
      final totalBytes =
          targets.fold<int>(0, (sum, item) => sum + item.sizeBytes);
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('确认永久删除'),
          content: Text(
            '确定要永久删除选中的 ${targets.length} 个视频（共 ${_formatSize(totalBytes)}）吗？此操作无法撤销。',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('取消'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(ctx).colorScheme.error,
                foregroundColor: Theme.of(ctx).colorScheme.onError,
              ),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('永久删除'),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
    }

    setState(() => _batchBusy = true);
    try {
      final repo = ref.read(mediaStatsRepositoryProvider);
      final registry = ref.read(mediaSourceRegistryProvider);
      var processed = 0;

      for (final entry in _groupBySource(targets).entries) {
        final cfg = _sources.where((s) => s.id == entry.key).firstOrNull;
        if (permanent) {
          Set<String> removedIds = {for (final item in entry.value) item.id};
          if (cfg != null) {
            final src = await registry.getOrCreate(cfg);
            removedIds = await src.deleteManyPermanently(entry.value);
          }
          for (final id in removedIds) {
            await repo.removeItem(id);
            processed++;
          }
          if (removedIds.isNotEmpty) {
            try {
              await ref
                  .read(thumbnailServiceProvider)
                  .deleteThumbnails(removedIds);
            } catch (_) {}
            ref.read(localLibraryRevisionProvider.notifier).bump();
          }
        } else {
          Map<String, String> movedMap = {
            for (final item in entry.value) item.id: item.uri,
          };
          if (cfg != null) {
            final src = await registry.getOrCreate(cfg);
            movedMap = await src.moveManyToTrash(entry.value);
          }
          for (final item in entry.value) {
            final trashedUri = movedMap[item.id];
            if (trashedUri == null) continue;
            await repo.setTrashed(
              itemId: item.id,
              isTrashed: true,
              trashedUri: trashedUri,
            );
            processed++;
          }
        }
      }

      if (mounted) {
        setState(() {
          _selectedItemIds.clear();
          _selectionMode = false;
        });
      }
      await ref.read(feedControllerProvider.notifier).reloadFromRepository();
      await _loadData();
      _showSnack(
        permanent ? '已永久删除 $processed 个视频' : '已移入待清理箱：$processed 个视频',
      );
    } on MediaTrashCancelledException {
      _showSnack('已取消清理');
    } catch (e) {
      _showSnack('操作失败：$e');
    } finally {
      if (mounted) setState(() => _batchBusy = false);
    }
  }

  Future<String?> _testSmbConnection(SourceConfig cfg, String enteredPass) async {
    var pwd = enteredPass;
    if (pwd.isEmpty && cfg.id != 'test_smb') {
      pwd = await ref.read(credentialVaultProvider).readSourcePassword(cfg.id) ??
          '';
    }
    return ref.read(mediaSourceRegistryProvider).testSmbConnection(cfg, pwd);
  }

  Future<void> _addSource() async {
    final result = await showDialog<AddSourceResult>(
      context: context,
      builder: (_) => AddSourceDialog(
        defaultType: _scopedSourceType,
        lockType: true,
        onTestSmbConnection: _testSmbConnection,
      ),
    );
    if (result == null) return;

    final repo = ref.read(mediaStatsRepositoryProvider);
    final vault = ref.read(credentialVaultProvider);
    await repo.upsertSource(result.config);
    if (result.password != null && result.password!.isNotEmpty) {
      await vault.saveSourcePassword(result.config.id, result.password!);
    }

    await _scanSource(result.config);
  }

  Future<void> _editSource(SourceConfig config) async {
    final result = await showDialog<AddSourceResult>(
      context: context,
      builder: (_) => AddSourceDialog(
        initialConfig: config,
        onTestSmbConnection: _testSmbConnection,
      ),
    );
    if (result == null) return;

    final repo = ref.read(mediaStatsRepositoryProvider);
    final vault = ref.read(credentialVaultProvider);
    await repo.upsertSource(result.config);
    if (result.password != null) {
      if (result.password!.isEmpty) {
        await vault.deleteSourcePassword(result.config.id);
      } else {
        await vault.saveSourcePassword(result.config.id, result.password!);
      }
    }
    await ref.read(mediaSourceRegistryProvider).remove(result.config.id);
    await _scanSource(result.config);
  }

  Future<void> _deleteSource(SourceConfig config) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('删除数据源'),
        content: Text(
          '确定要移除数据源「${config.name}」吗？\n'
          '这将清除该源在媒体库中的索引记录，不会删除设备或 NAS 上的原始视频文件。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('删除'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    final repo = ref.read(mediaStatsRepositoryProvider);
    final vault = ref.read(credentialVaultProvider);
    await ref.read(mediaSourceRegistryProvider).remove(config.id);
    await vault.deleteSourcePassword(config.id);
    await repo.deleteSource(config.id);
    if (_selectedSourceId == config.id) {
      _selectedSourceId = null;
    }
    _setFolderPath('');
    await ref.read(feedControllerProvider.notifier).reloadFromRepository();
    await _loadData();
    _showSnack('已移除数据源「${config.name}」');
  }

  Future<void> _showSourceActions(SourceConfig config) async {
    final tokens = AppThemeTokens.of(context);
    final scheme = Theme.of(context).colorScheme;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: tokens.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) => Column(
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
          ListTile(
            leading: Icon(
              config.type == MediaSourceType.smb
                  ? Icons.dns_outlined
                  : Icons.folder_outlined,
              color: scheme.primary,
            ),
            title: Text(
              config.name,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              config.type == MediaSourceType.smb
                  ? '${config.host}:${config.port}/${config.shareName}'
                  : config.rootPath,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.edit_outlined),
            title: const Text('修改配置'),
            onTap: () {
              Navigator.of(sheetCtx).pop();
              _editSource(config);
            },
          ),
          ListTile(
            leading: const Icon(Icons.refresh_rounded),
            title: const Text('重新扫描'),
            onTap: () {
              Navigator.of(sheetCtx).pop();
              _scanSource(config);
            },
          ),
          ListTile(
            leading: Icon(Icons.delete_outline_rounded, color: scheme.error),
            title: Text('删除数据源', style: TextStyle(color: scheme.error)),
            onTap: () {
              Navigator.of(sheetCtx).pop();
              _deleteSource(config);
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Future<void> _scanSource(SourceConfig config) async {
    setState(() => _loading = true);
    try {
      final source =
          await ref.read(mediaSourceRegistryProvider).getOrCreate(config);
      final discovered = <MediaItem>[...await source.scanMedia()];
      if (config.type == MediaSourceType.local) {
        final hiddenPaths = ref.read(appPreferencesProvider).hiddenFolderPaths;
        if (hiddenPaths.isNotEmpty) {
          final seenUris = <String>{for (final item in discovered) item.uri};
          final visibilityService = ref.read(folderVisibilityServiceProvider);
          for (final hiddenPath in hiddenPaths) {
            final hiddenItems = await visibilityService.scanHiddenFolderVideos(
              sourceId: config.id,
              folderPath: hiddenPath,
            );
            for (final item in hiddenItems) {
              if (seenUris.add(item.uri)) {
                discovered.add(item);
              }
            }
          }
        }
      }
      await ref
          .read(mediaStatsRepositoryProvider)
          .upsertDiscoveredItems(discovered);
      var removedCount = 0;
      if (config.type == MediaSourceType.local) {
        removedCount = await ref
            .read(feedControllerProvider.notifier)
            .pruneMissingLocalItems(
              sourceId: config.id,
              skipIds: {for (final item in discovered) item.id},
            );
      }
      await ref.read(feedControllerProvider.notifier).reloadFromRepository();
      if (removedCount > 0) {
        _showSnack(
          '扫描完成：在「${config.name}」发现 ${discovered.length} 个视频，已清理 $removedCount 个失效记录',
        );
      } else {
        _showSnack('扫描完成：在「${config.name}」发现 ${discovered.length} 个视频');
      }
    } catch (e) {
      _showSnack('扫描失败：$e');
    } finally {
      await _loadData();
    }
  }

  Future<bool> _ensureAllFilesAccessWithPrompt(
    FolderVisibilityService service,
  ) async {
    final goGrant = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('开启「所有文件访问权限」'),
        content: const Text(
          '首次隐藏文件夹需要开启「所有文件访问权限」，仅需开启一次，之后即可一键自动隐藏/恢复任意文件夹。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('去开启'),
          ),
        ],
      ),
    );
    if (goGrant != true || !mounted) return false;
    final granted = await service.requestAllFilesAccess();
    if (!mounted) return false;
    if (!granted) {
      _showSnack('未开启「所有文件访问权限」，已取消隐藏');
    }
    return granted;
  }

  Future<void> _toggleFolderHideFromGallery(
    FolderNodeEntry folder,
    String folderAbsPath,
    bool currentlyHidden,
  ) async {
    final service = ref.read(folderVisibilityServiceProvider);
    final nextHidden = !currentlyHidden;

    if (!await service.hasAllFilesAccess()) {
      if (!mounted) return;
      final granted = await _ensureAllFilesAccessWithPrompt(service);
      if (!granted || !mounted) return;
    }

    var res = await service.setFolderHiddenFromGallery(
      folderPath: folderAbsPath,
      hidden: nextHidden,
    );
    if (!mounted) return;

    if (!res.ok && res.errorCode == kNeedAllFilesAccessErrorCode) {
      final granted = await _ensureAllFilesAccessWithPrompt(service);
      if (!granted || !mounted) return;
      res = await service.setFolderHiddenFromGallery(
        folderPath: folderAbsPath,
        hidden: nextHidden,
      );
      if (!mounted) return;
    }

    if (!res.ok) {
      _showSnack(res.message.isNotEmpty ? res.message : '切换文件夹可见性失败');
      return;
    }

    final targetPath =
        res.resolvedPath.isNotEmpty ? res.resolvedPath : folderAbsPath;
    ref
        .read(appPreferencesProvider.notifier)
        .setFolderHidden(targetPath, hidden: nextHidden);

    if (nextHidden) {
      final sourceId = folder.recursiveItems.firstOrNull?.sourceId ??
          kDefaultDeviceMediaSourceId;
      final hiddenItems = await service.scanHiddenFolderVideos(
        sourceId: sourceId,
        folderPath: targetPath,
      );
      if (hiddenItems.isNotEmpty) {
        await ref
            .read(mediaStatsRepositoryProvider)
            .upsertDiscoveredItems(hiddenItems);
      }
      _showSnack('已锁定隐藏「${folder.name}」（仅本 App 可见）');
    } else {
      _showSnack('已取消隐藏「${folder.name}」（已通知系统相册重新扫描）');
    }
    await _loadData(silent: true);
  }

  Future<void> _handlePullToRefresh() async {
    if (widget.scope == LibraryScope.local) {
      if (_selectedSourceId != null) {
        final selected = _sources
            .where((s) => s.id == _selectedSourceId)
            .firstOrNull;
        if (selected != null) {
          await _scanSource(selected);
          return;
        }
      }
      final result = await ref
          .read(feedControllerProvider.notifier)
          .syncLocalMediaIncremental(force: true);
      await _loadData(silent: true);
      if (!mounted) return;
      if (result.addedCount > 0) {
        _showSnack('已刷新，新发现 ${result.addedCount} 个本地视频');
      } else {
        _showSnack('本地媒体库已是最新（共 ${result.discoveredCount} 个视频）');
      }
      return;
    }

    final targets = _selectedSourceId != null
        ? _sources.where((s) => s.id == _selectedSourceId).toList()
        : _sources;
    if (targets.isEmpty) {
      await _loadData(silent: true);
      return;
    }
    var totalDiscovered = 0;
    for (final config in targets) {
      try {
        final source =
            await ref.read(mediaSourceRegistryProvider).getOrCreate(config);
        final discovered = await source.scanMedia();
        totalDiscovered += discovered.length;
        await ref
            .read(mediaStatsRepositoryProvider)
            .upsertDiscoveredItems(discovered);
      } catch (_) {}
    }
    await ref.read(feedControllerProvider.notifier).reloadFromRepository();
    await _loadData(silent: true);
    if (mounted) {
      _showSnack('网络库已刷新（共 $totalDiscovered 个视频）');
    }
  }

  Future<void> _openColdCleanupAssistant() async {
    if (!ref.read(proEntitlementProvider).canUseCleanupAndDuplicates) {
      await showProFeatureDialog(
        context,
        featureName: '重复视频检测与硬盘瘦身助手',
        description:
            '冷门大文件分析与重复视频指纹查重清理将在 Pro 版本中开放。日常删除与待清理箱回收站保持免费使用。',
      );
      return;
    }
    final repo = ref.read(mediaStatsRepositoryProvider);
    final cutoff = DateTime.now().subtract(const Duration(days: 90));
    final coldItems = await repo.findColdItems(cutoff: cutoff, maxPlayCount: 0);
    final allItems = await repo.queryLibrary();
    if (!mounted) return;

    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ColdCleanupSheet(
        coldItems: coldItems,
        allItems: allItems,
        onMoveSelectedToTrash: (selected) async {
          final registry = ref.read(mediaSourceRegistryProvider);
          try {
            for (final entry in _groupBySource(selected).entries) {
              final cfg = _sources.where((s) => s.id == entry.key).firstOrNull;
              Map<String, String> movedMap = {
                for (final item in entry.value) item.id: item.uri,
              };
              if (cfg != null) {
                final src = await registry.getOrCreate(cfg);
                movedMap = await src.moveManyToTrash(entry.value);
              }
              for (final item in entry.value) {
                final trashedUri = movedMap[item.id];
                if (trashedUri == null) continue;
                await repo.setTrashed(
                  itemId: item.id,
                  isTrashed: true,
                  trashedUri: trashedUri,
                );
              }
            }
            await ref
                .read(feedControllerProvider.notifier)
                .reloadFromRepository();
            await _loadData();
          } on MediaTrashCancelledException {
            _showSnack('已取消清理');
          } catch (e) {
            _showSnack('清理失败：$e');
          }
        },
        onEmptyAllTrash: _emptyAllTrash,
      ),
    );
  }

  Future<void> _emptyAllTrash() async {
    final repo = ref.read(mediaStatsRepositoryProvider);
    final registry = ref.read(mediaSourceRegistryProvider);
    var totalRemoved = 0;
    for (final cfg in _sources) {
      final src = await registry.getOrCreate(cfg);
      totalRemoved += await src.emptyTrash();
    }
    final trashed = await repo.queryLibrary(trashedOnly: true);
    final trashedIds = [for (final item in trashed) item.id];
    for (final id in trashedIds) {
      await repo.removeItem(id);
    }
    if (trashedIds.isNotEmpty) {
      try {
        await ref.read(thumbnailServiceProvider).deleteThumbnails(trashedIds);
      } catch (_) {}
      ref.read(localLibraryRevisionProvider.notifier).bump();
    }
    await _loadData();
    _showSnack('已清空 .swipe_trash，共释放 $totalRemoved 个文件');
  }

  Future<void> _restoreTrashedItem(MediaItem item) async {
    final repo = ref.read(mediaStatsRepositoryProvider);
    final cfg = _sources.where((s) => s.id == item.sourceId).firstOrNull;
    try {
      var restoredUri = item.uri;
      if (cfg != null) {
        final src = await ref.read(mediaSourceRegistryProvider).getOrCreate(cfg);
        restoredUri = await src.restoreFromTrash(item);
      }
      await repo.setTrashed(
        itemId: item.id,
        isTrashed: false,
        trashedUri: restoredUri,
      );
      await ref.read(feedControllerProvider.notifier).reloadFromRepository();
      await _loadData();
      _showSnack('已恢复：${item.title}');
    } on MediaTrashCancelledException {
      _showSnack('已取消恢复');
    } catch (e) {
      _showSnack('恢复失败：$e');
    }
  }

  Future<Uri?> _resolveThumbUri(MediaItem item) async {
    final cfg = _sources.where((s) => s.id == item.sourceId).firstOrNull;
    if (cfg == null) return Uri.tryParse(item.uri);
    final src = await ref.read(mediaSourceRegistryProvider).getOrCreate(cfg);
    return src.resolvePlayableUri(item);
  }

  Future<void> _openAiSearchSheet() async {
    if (!ref.read(proEntitlementProvider).canUseAiSuite) {
      await showProFeatureDialog(
        context,
        featureName: 'AI 自然语言语义搜片',
        description:
            '跨库 AI 语义搜片与重排将在 Pro 版本中开放。标题关键词搜索与分类/标签筛选均保持免费使用。',
      );
      return;
    }
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AiSearchSheet(
        initialQuery: _searchQuery,
        onPlayQueue: _openQueueInFeed,
      ),
    );
    if (mounted) _loadData();
  }

  void _openInFeed(int index) {
    _openQueueInFeed(_items, index);
  }

  void _setBrowseMode(LibraryBrowseMode mode) {
    ref.read(appPreferencesProvider.notifier).setLibraryBrowseMode(
          isLocal: widget.scope == LibraryScope.local,
          mode: mode,
        );
  }

  IconData _iconForBrowseMode(LibraryBrowseMode mode) => switch (mode) {
        LibraryBrowseMode.folder => Icons.folder_copy_outlined,
        LibraryBrowseMode.grid2 => Icons.grid_view_rounded,
        LibraryBrowseMode.grid3 => Icons.apps_rounded,
        LibraryBrowseMode.list => Icons.view_list_rounded,
      };

  void _cycleBrowseMode(LibraryBrowseMode current) {
    const modes = LibraryBrowseMode.values;
    final next = modes[(current.index + 1) % modes.length];
    _setBrowseMode(next);
    _showSnack('视图已切换：${next.label}');
  }

  Future<void> _openBrowseModePicker(LibraryBrowseMode current) async {
    final chosen = await showModalBottomSheet<LibraryBrowseMode>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                '选择视频视图布局',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            for (final mode in LibraryBrowseMode.values)
              ListTile(
                leading: Icon(_iconForBrowseMode(mode)),
                title: Text(mode.label),
                trailing: current == mode
                    ? Icon(
                        Icons.check_rounded,
                        color: Theme.of(ctx).colorScheme.primary,
                      )
                    : null,
                onTap: () => Navigator.of(ctx).pop(mode),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (chosen != null) {
      _setBrowseMode(chosen);
    }
  }

  void _openQueueInFeed(List<MediaItem> queue, int index) {
    if (_filter == _LibraryFilter.trashed || queue.isEmpty) return;
    unawaited(
      StandaloneVideoPlayerPage.open(
        context,
        items: queue,
        initialIndex: index.clamp(0, queue.length - 1),
      ).then((_) {
        if (mounted) {
          unawaited(_loadData(silent: true));
        }
      }),
    );
  }

  void _navigateUpFolder() {
    if (_currentFolderPath.isEmpty) return;
    final parts = _currentFolderPath
        .split('/')
        .where((e) => e.isNotEmpty)
        .toList();
    _setFolderPath(
      parts.length <= 1 ? '' : parts.sublist(0, parts.length - 1).join('/'),
    );
  }

  String _formatSize(int bytes) {
    if (bytes >= 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  String _sortLabel(LibrarySort sort) {
    switch (sort) {
      case LibrarySort.coldLargeFirst:
        return '冷门大文件';
      case LibrarySort.sizeDesc:
        return '体积最大';
      case LibrarySort.playCountAsc:
        return '浏览最少';
      case LibrarySort.playCountDesc:
        return '浏览最多';
      case LibrarySort.newestAdded:
        return '最近更新';
      case LibrarySort.nameAsc:
        return '名称 A-Z';
      case LibrarySort.lastPlayedDesc:
        return '最近观看';
    }
  }

  int _columnsForWidth(double width) {
    if (width >= ResponsiveLayout.desktopBreakpoint) return 5;
    if (width >= 800) return 4;
    if (width >= ResponsiveLayout.tabletBreakpoint) return 3;
    return 2;
  }

  String _emptyMessage() {
    if (_filter == _LibraryFilter.trashed) {
      return '待清理箱（.swipe_trash）为空';
    }
    if (_filter == _LibraryFilter.disliked) {
      return '暂无「不感兴趣」的视频';
    }
    if (_filter == _LibraryFilter.cached) {
      return '暂无已缓存的网络视频';
    }
    if (_selectedTags.isNotEmpty || _selectedCategoryIds.isNotEmpty) {
      return '没有匹配当前分类/标签筛选的视频';
    }
    if (widget.scope == LibraryScope.network) {
      return '暂无网络视频，点击右上角 + 添加 SMB / NAS 共享';
    }
    return '暂无本地视频，点击右上角扫描或添加本地文件夹';
  }

  Future<void> _openTagFilterDropdown(
    BuildContext context,
    AppLocalizations l10n,
    AppThemeTokens tokens,
  ) async {
    final allTags = <String>{..._availableTags, ..._selectedTags}.toList();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetCtx) {
        var searchQuery = '';
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final scheme = Theme.of(ctx).colorScheme;
            final taxonomy =
                ref.read(appPreferencesProvider).effectiveTagTaxonomy;
            final q = searchQuery.trim().toLowerCase();
            final ungrouped = taxonomy.ungroupedTags(allTags);
            final hasAnyFilter =
                _selectedTags.isNotEmpty || _selectedCategoryIds.isNotEmpty;

            return ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(ctx).height * 0.72,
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
                    padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
                    child: Row(
                      children: [
                        Icon(
                          Icons.category_outlined,
                          size: 20,
                          color: scheme.primary,
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            '分类与标签筛选',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () async {
                            Navigator.of(sheetCtx).pop();
                            await Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const TagCategoryManagerPage(),
                              ),
                            );
                            if (mounted) _loadData();
                          },
                          icon: const Icon(Icons.tune_rounded, size: 16),
                          label: const Text('管理分类'),
                        ),
                        if (_selectedTags.length >= 2 &&
                            _selectedCategoryIds.isEmpty)
                          TextButton(
                            onPressed: () {
                              setModalState(() {
                                _tagMatchMode = _tagMatchMode == TagMatchMode.any
                                    ? TagMatchMode.all
                                    : TagMatchMode.any;
                              });
                              _loadData();
                            },
                            child: Text(
                              _tagMatchMode == TagMatchMode.any
                                  ? l10n.tagMatchAny
                                  : l10n.tagMatchAll,
                            ),
                          ),
                        if (hasAnyFilter)
                          TextButton(
                            onPressed: () {
                              setModalState(() {
                                _selectedTags.clear();
                                _selectedCategoryIds.clear();
                                _tagMatchMode = TagMatchMode.any;
                              });
                              _loadData();
                            },
                            child: Text(l10n.clearTagFilter),
                          ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () => Navigator.of(sheetCtx).pop(),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                  ),
                  if (allTags.length >= 6)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: TextField(
                        onChanged: (v) => setModalState(() => searchQuery = v),
                        decoration: InputDecoration(
                          hintText: '搜索分类或标签…',
                          prefixIcon: const Icon(Icons.search_rounded, size: 18),
                        ),
                      ),
                    ),
                  Flexible(
                    child: ListView(
                      shrinkWrap: true,
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                      children: [
                        for (final cat in taxonomy.categories) ...[
                          Builder(
                            builder: (_) {
                              final catTags = q.isEmpty
                                  ? cat.tags
                                  : cat.tags
                                      .where((t) => t.toLowerCase().contains(q))
                                      .toList(growable: false);
                              final catMatch = q.isEmpty ||
                                  cat.name.toLowerCase().contains(q) ||
                                  catTags.isNotEmpty;
                              if (!catMatch) return const SizedBox.shrink();
                              final catSelected =
                                  _selectedCategoryIds.contains(cat.id);
                              final catColor = Color(cat.colorValue);
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 5,
                                          backgroundColor: catColor,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            '${cat.name} (${cat.tags.length})',
                                            style: const TextStyle(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                        if (cat.tags.isNotEmpty)
                                          FilterChip(
                                            label: Text(
                                              catSelected ? '已选整组' : '按整组筛选',
                                              style:
                                                  const TextStyle(fontSize: 11),
                                            ),
                                            selected: catSelected,
                                            visualDensity:
                                                VisualDensity.compact,
                                            onSelected: (_) {
                                              setModalState(() {
                                                if (catSelected) {
                                                  _selectedCategoryIds
                                                      .remove(cat.id);
                                                } else {
                                                  _selectedCategoryIds
                                                      .add(cat.id);
                                                }
                                              });
                                              _loadData();
                                            },
                                          ),
                                      ],
                                    ),
                                    if (catTags.isNotEmpty) ...[
                                      const SizedBox(height: 6),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 6,
                                        children: [
                                          for (final tag in catTags)
                                            FilterChip(
                                              label: Text('#$tag'),
                                              selected:
                                                  _selectedTags.contains(tag),
                                              visualDensity:
                                                  VisualDensity.compact,
                                              onSelected: (_) {
                                                setModalState(() {
                                                  if (_selectedTags
                                                      .contains(tag)) {
                                                    _selectedTags.remove(tag);
                                                  } else {
                                                    _selectedTags.add(tag);
                                                  }
                                                });
                                                _loadData();
                                              },
                                            ),
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                        if (ungrouped.isNotEmpty) ...[
                          Builder(
                            builder: (_) {
                              final visibleUngrouped = q.isEmpty
                                  ? ungrouped
                                  : ungrouped
                                      .where((t) => t.toLowerCase().contains(q))
                                      .toList(growable: false);
                              if (visibleUngrouped.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              final ungroupedSelected = _selectedCategoryIds
                                  .contains(TagTaxonomy.ungroupedId);
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.label_off_outlined,
                                          size: 15),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          '${TagTaxonomy.ungroupedName} (${ungrouped.length})',
                                          style: const TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      FilterChip(
                                        label: Text(
                                          ungroupedSelected
                                              ? '已选整组'
                                              : '按整组筛选',
                                          style: const TextStyle(fontSize: 11),
                                        ),
                                        selected: ungroupedSelected,
                                        visualDensity: VisualDensity.compact,
                                        onSelected: (_) {
                                          setModalState(() {
                                            if (ungroupedSelected) {
                                              _selectedCategoryIds.remove(
                                                  TagTaxonomy.ungroupedId);
                                            } else {
                                              _selectedCategoryIds
                                                  .add(TagTaxonomy.ungroupedId);
                                            }
                                          });
                                          _loadData();
                                        },
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 6,
                                    children: [
                                      for (final tag in visibleUngrouped)
                                        FilterChip(
                                          label: Text('#$tag'),
                                          selected:
                                              _selectedTags.contains(tag),
                                          visualDensity: VisualDensity.compact,
                                          onSelected: (_) {
                                            setModalState(() {
                                              if (_selectedTags.contains(tag)) {
                                                _selectedTags.remove(tag);
                                              } else {
                                                _selectedTags.add(tag);
                                              }
                                            });
                                            _loadData();
                                          },
                                        ),
                                    ],
                                  ),
                                ],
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

  Widget _buildTagFilterRow(
    BuildContext context,
    AppLocalizations l10n,
    AppThemeTokens tokens,
  ) {
    final accent = Theme.of(context).colorScheme.primary;
    final hasAnyFilter =
        _selectedTags.isNotEmpty || _selectedCategoryIds.isNotEmpty;
    final filterCount = _selectedTags.length + _selectedCategoryIds.length;
    final selectedSorted = _selectedTags.toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    final unselected = _availableTags
        .where((t) => !_selectedTags.contains(t))
        .take(12)
        .toList(growable: false);
    final orderedTags = [...selectedSorted, ...unselected];

    return SizedBox(
      key: const Key('library_tag_filter_row'),
      height: 38,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
        child: Row(
          children: [
            InkWell(
              key: const Key('library_tag_filter_button'),
              borderRadius: BorderRadius.circular(14),
              onTap: () => _openTagFilterDropdown(context, l10n, tokens),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: hasAnyFilter
                      ? accent.withValues(alpha: 0.18)
                      : tokens.secondaryFill.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.category_outlined,
                      size: 14,
                      color: hasAnyFilter ? accent : tokens.mutedText,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      !hasAnyFilter
                          ? '分类/标签'
                          : '分类/标签($filterCount)',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            hasAnyFilter ? FontWeight.w600 : FontWeight.w400,
                        color: hasAnyFilter ? accent : tokens.mutedText,
                      ),
                    ),
                    Icon(
                      Icons.arrow_drop_down_rounded,
                      size: 16,
                      color: hasAnyFilter ? accent : tokens.mutedText,
                    ),
                  ],
                ),
              ),
            ),
            if (hasAnyFilter) ...[
              const SizedBox(width: 4),
              Tooltip(
                message: l10n.clearTagFilter,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    _selectedTags.clear();
                    _selectedCategoryIds.clear();
                    _tagMatchMode = TagMatchMode.any;
                    _loadData();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: tokens.secondaryFill.withValues(alpha: 0.72),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.close_rounded,
                      size: 14,
                      color: tokens.mutedText,
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(width: 6),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    if (_selectedTags.length >= 2) ...[
                      InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () {
                          _tagMatchMode = _tagMatchMode == TagMatchMode.any
                              ? TagMatchMode.all
                              : TagMatchMode.any;
                          _loadData();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            _tagMatchMode == TagMatchMode.any
                                ? l10n.tagMatchAny
                                : l10n.tagMatchAll,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: accent,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                    for (var i = 0; i < orderedTags.length; i++) ...[
                      if (i > 0) const SizedBox(width: 6),
                      _FilterPill(
                        label: '#${orderedTags[i]}',
                        selected: _selectedTags.contains(orderedTags[i]),
                        onTap: () {
                          final tag = orderedTags[i];
                          if (_selectedTags.contains(tag)) {
                            _selectedTags.remove(tag);
                          } else {
                            _selectedTags.add(tag);
                          }
                          _loadData();
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBatchActionBar(
    BuildContext context,
    AppLocalizations l10n,
    AppThemeTokens tokens,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final selectedCount = _selectedItems.length;
    final totalBytes = _selectedTotalBytes;
    final hasSelection = selectedCount > 0 && !_batchBusy;

    return Container(
      decoration: BoxDecoration(
        color: tokens.cardBackground,
        border: Border(
          top: BorderSide(color: tokens.hairlineSeparator, width: 0.6),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  TextButton.icon(
                    onPressed:
                        _items.isEmpty || _batchBusy ? null : _toggleSelectAllVisible,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                    icon: Icon(
                      _allVisibleSelected
                          ? Icons.deselect_rounded
                          : Icons.select_all_rounded,
                      size: 18,
                    ),
                    label: Text(
                      _allVisibleSelected ? l10n.deselectAll : l10n.selectAll,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '$selectedCount / ${_items.length} · ${_formatSize(totalBytes)}',
                      textAlign: TextAlign.end,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: tokens.mutedText,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  if (_filter == _LibraryFilter.disliked) ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: hasSelection ? _batchRestoreInterested : null,
                        icon: const Icon(Icons.thumb_up_alt_outlined, size: 17),
                        label: Text(
                          l10n.restoreInterested,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ] else if (_filter == _LibraryFilter.trashed) ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: hasSelection ? _batchRestoreTrashed : null,
                        icon: const Icon(Icons.restore_rounded, size: 17),
                        label: const Text(
                          '恢复',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ] else if (widget.scope == LibraryScope.network &&
                      _filter == _LibraryFilter.cached) ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('library_batch_clear_cache_button'),
                        onPressed:
                            hasSelection ? _batchClearCachedSelected : null,
                        icon: const Icon(
                          Icons.cleaning_services_outlined,
                          size: 17,
                        ),
                        label: const Text(
                          '清除缓存',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ] else if (widget.scope == LibraryScope.network) ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('library_batch_cache_button'),
                        onPressed: hasSelection ? _batchCacheSelected : null,
                        icon: const Icon(
                          Icons.cloud_download_outlined,
                          size: 17,
                        ),
                        label: const Text(
                          '缓存选中',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  if (_filter != _LibraryFilter.trashed) ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('library_batch_ai_enrich_button'),
                        onPressed: hasSelection ? _batchEnrichSelected : null,
                        icon: const Icon(
                          Icons.auto_awesome_outlined,
                          size: 17,
                        ),
                        label: const Text(
                          'AI 刮削',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: scheme.error,
                        foregroundColor: scheme.onError,
                      ),
                      onPressed: hasSelection ? _batchDeleteSelected : null,
                      icon: Icon(
                        _filter == _LibraryFilter.trashed
                            ? Icons.delete_forever_rounded
                            : Icons.delete_outline_rounded,
                        size: 18,
                      ),
                      label: Text(
                        _batchBusy
                            ? '...'
                            : '${l10n.deleteSelected}${selectedCount > 0 ? ' ($selectedCount)' : ''}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.scope == LibraryScope.local) {
      ref.listen<int>(localLibraryRevisionProvider, (_, _) {
        if (mounted) {
          unawaited(_loadData(silent: true));
        }
      });
    }
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final hasTagsBar = _availableTags.isNotEmpty ||
        _selectedTags.isNotEmpty ||
        _selectedCategoryIds.isNotEmpty;
    final bottomHeight = 44.0 +
        (_sources.isNotEmpty ? 38.0 : 0.0) +
        (hasTagsBar ? 38.0 : 0.0);

    final prefs = ref.watch(appPreferencesProvider);
    final canUseFolderLock =
        ref.watch(proEntitlementProvider).canUseFolderLock;
    final browseMode = widget.scope == LibraryScope.local
        ? prefs.localBrowseMode
        : prefs.networkBrowseMode;
    final isFolderMode = browseMode == LibraryBrowseMode.folder;
    final slice = isFolderMode
        ? buildDirectorySlice(_items, _currentFolderPath)
        : null;

    final isLibraryTabActive = ref.watch(navigationTabProvider) == 1;

    return PopScope(
      canPop: !isLibraryTabActive ||
          (!_selectionMode && (!isFolderMode || _currentFolderPath.isEmpty)),
      onPopInvokedWithResult: isLibraryTabActive
          ? (didPop, _) {
              if (didPop) return;
              if (_selectionMode) {
                setState(() {
                  _selectionMode = false;
                  _selectedItemIds.clear();
                });
              } else {
                _navigateUpFolder();
              }
            }
          : null,
      child: Scaffold(
      bottomNavigationBar:
          _selectionMode ? _buildBatchActionBar(context, l10n, tokens) : null,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final cols = _columnsForWidth(constraints.maxWidth);
          return RefreshIndicator(
            key: const Key('library_refresh_indicator'),
            onRefresh: _handlePullToRefresh,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
              SliverAppBar(
                floating: true,
                snap: true,
                pinned: false,
                automaticallyImplyLeading: false,
                centerTitle: true,
                titleSpacing: (_searchFocusNode.hasFocus || _searchQuery.isNotEmpty)
                    ? 12
                    : 6,
                leading: (_searchFocusNode.hasFocus || _searchQuery.isNotEmpty)
                    ? null
                    : GestureDetector(
                        onLongPress: () => _openBrowseModePicker(browseMode),
                        child: IconButton(
                          key: const Key('library_browse_mode_toggle'),
                          tooltip: '${browseMode.label}（点击切换 · 长按选布局）',
                          onPressed: () => _cycleBrowseMode(browseMode),
                          icon: Icon(_iconForBrowseMode(browseMode)),
                        ),
                      ),
                title: LayoutBuilder(
                  builder: (ctx, box) {
                    final isSearchActive =
                        _searchFocusNode.hasFocus || _searchQuery.isNotEmpty;
                    final showAiLabel = box.maxWidth >= 170;
                    return Container(
                      height: 38,
                      decoration: BoxDecoration(
                        color: tokens.secondaryFill.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(19),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 10),
                          Icon(
                            Icons.search_rounded,
                            size: 17,
                            color: tokens.mutedText,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: TextField(
                              key: const Key('library_search_field'),
                              controller: _searchCtrl,
                              focusNode: _searchFocusNode,
                              style: const TextStyle(fontSize: 13.5),
                              textInputAction: TextInputAction.search,
                              decoration: InputDecoration(
                                isDense: true,
                                hintText: '搜索视频…',
                                hintStyle: TextStyle(
                                  fontSize: 13,
                                  color: tokens.mutedText,
                                ),
                                border: InputBorder.none,
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 8),
                              ),
                              onChanged: (v) {
                                setState(() => _searchQuery = v);
                                _loadData();
                              },
                            ),
                          ),
                          if (_searchQuery.isNotEmpty)
                            IconButton(
                              key: const Key('library_search_clear_button'),
                              tooltip: '清空搜索',
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 30,
                                minHeight: 30,
                              ),
                              icon: Icon(
                                Icons.cancel_rounded,
                                size: 17,
                                color: tokens.mutedText,
                              ),
                              onPressed: () {
                                _searchCtrl.clear();
                                _searchFocusNode.unfocus();
                                setState(() => _searchQuery = '');
                                _loadData();
                              },
                            ),
                          if (isSearchActive && _searchQuery.isEmpty)
                            TextButton(
                              style: TextButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                minimumSize: const Size(36, 30),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              onPressed: () => _searchFocusNode.unfocus(),
                              child: const Text(
                                '取消',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                          InkWell(
                            key: const Key('library_ai_search_button'),
                            borderRadius: BorderRadius.circular(14),
                            onTap: _openAiSearchSheet,
                            child: Container(
                              margin: const EdgeInsets.only(right: 5),
                              padding: EdgeInsets.symmetric(
                                horizontal: showAiLabel ? 8 : 6,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.auto_awesome,
                                    size: 13,
                                    color: accent,
                                  ),
                                  if (showAiLabel) ...[
                                    const SizedBox(width: 3),
                                    Text(
                                      'AI',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: accent,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                actions: (_searchFocusNode.hasFocus || _searchQuery.isNotEmpty)
                    ? const []
                    : [
                        IconButton(
                          tooltip: _selectionMode
                              ? l10n.exitBatchSelect
                              : l10n.batchSelect,
                          onPressed: _toggleSelectionMode,
                          icon: Icon(
                            _selectionMode
                                ? Icons.close_rounded
                                : Icons.checklist_rounded,
                          ),
                        ),
                        PopupMenuButton<String>(
                          tooltip: '更多操作',
                          icon: ValueListenableBuilder<
                              List<NetworkCacheTaskInfo>>(
                            valueListenable: ref
                                .read(networkVideoCacheProvider)
                                .tasksNotifier,
                            builder: (ctx, tasks, _) {
                              final activeCount =
                                  tasks.where((t) => t.isActive).length;
                              return Badge(
                                isLabelVisible: activeCount > 0,
                                label: Text('$activeCount'),
                                child: const Icon(Icons.more_horiz_rounded),
                              );
                            },
                          ),
                          onSelected: (action) async {
                            switch (action) {
                              case 'add_source':
                                await _addSource();
                                break;
                              case 'scan_local':
                                final count = await ref
                                    .read(feedControllerProvider.notifier)
                                    .scanDefaultLocalMedia(force: true);
                                await ref
                                    .read(feedControllerProvider.notifier)
                                    .reloadFromRepository();
                                await _loadData();
                                _showSnack('本机媒体库扫描完成：发现 $count 个视频');
                                break;
                              case 'cache_tasks':
                                await Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const CacheTasksPage(),
                                  ),
                                );
                                break;
                              case 'cold_cleanup':
                                await _openColdCleanupAssistant();
                                break;
                            }
                          },
                          itemBuilder: (_) => [
                            PopupMenuItem(
                              value: 'add_source',
                              child: ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading: Icon(
                                  widget.scope == LibraryScope.network
                                      ? Icons.add_to_queue_outlined
                                      : Icons.create_new_folder_outlined,
                                ),
                                title: Text(
                                  widget.scope == LibraryScope.network
                                      ? '添加网络资源'
                                      : '添加本地目录',
                                ),
                              ),
                            ),
                            if (widget.scope == LibraryScope.local)
                              const PopupMenuItem(
                                value: 'scan_local',
                                child: ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  leading: Icon(Icons.perm_media_outlined),
                                  title: Text('扫描本机全部视频'),
                                ),
                              ),
                            if (widget.scope == LibraryScope.network)
                              const PopupMenuItem(
                                value: 'cache_tasks',
                                child: ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  leading: Icon(Icons.cloud_download_outlined),
                                  title: Text('缓存任务与进度'),
                                ),
                              ),
                            const PopupMenuItem(
                              value: 'cold_cleanup',
                              child: ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading: Icon(Icons.cleaning_services_outlined),
                                title: Text('硬盘瘦身助手'),
                              ),
                            ),
                          ],
                        ),
                      ],
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(bottomHeight),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_sources.isNotEmpty)
                        SizedBox(
                          height: 38,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: ChoiceChip(
                                  visualDensity: VisualDensity.compact,
                                  side: BorderSide.none,
                                  shape: const StadiumBorder(),
                                  backgroundColor: tokens.secondaryFill,
                                  selectedColor: accent.withValues(alpha: 0.2),
                                  showCheckmark: false,
                                  label: Text(l10n.allSources),
                                  selected: _selectedSourceId == null,
                                  onSelected: (_) {
                                    _selectedSourceId = null;
                                    _setFolderPath('');
                                    _loadData();
                                  },
                                ),
                              ),
                              for (final s in _sources)
                                Padding(
                                  padding: const EdgeInsets.only(right: 6),
                                  child: GestureDetector(
                                    onLongPress: () => _showSourceActions(s),
                                    child: InputChip(
                                      visualDensity: VisualDensity.compact,
                                      side: BorderSide.none,
                                      shape: const StadiumBorder(),
                                      backgroundColor: tokens.secondaryFill,
                                      selectedColor:
                                          accent.withValues(alpha: 0.2),
                                      showCheckmark: false,
                                      avatar: Icon(
                                        s.type == MediaSourceType.smb
                                            ? Icons.dns_outlined
                                            : Icons.folder_outlined,
                                        size: 15,
                                      ),
                                      label: Text(s.name),
                                      selected: _selectedSourceId == s.id,
                                      onSelected: (_) {
                                        _selectedSourceId = s.id;
                                        _setFolderPath('');
                                        _loadData();
                                      },
                                      onDeleted: () => _showSourceActions(s),
                                      deleteIcon: const Icon(
                                        Icons.more_horiz_rounded,
                                        size: 15,
                                      ),
                                      deleteButtonTooltipMessage: '管理数据源',
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      SizedBox(
                        key: const Key('library_status_filter_row'),
                        height: 44,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 4, 8, 6),
                          child: Row(
                            children: [
                              Expanded(
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: [
                                      _FilterPill(
                                        label: l10n.filterAll,
                                        selected: _filter == _LibraryFilter.all,
                                        onTap: () {
                                          _filter = _LibraryFilter.all;
                                          _loadData();
                                        },
                                      ),
                                      const SizedBox(width: 6),
                                      _FilterPill(
                                        label: l10n.filterFavorites,
                                        selected:
                                            _filter == _LibraryFilter.favorites,
                                        onTap: () {
                                          _filter = _LibraryFilter.favorites;
                                          _loadData();
                                        },
                                      ),
                                      if (widget.scope ==
                                          LibraryScope.network) ...[
                                        const SizedBox(width: 6),
                                        _FilterPill(
                                          label: '已缓存',
                                          selected:
                                              _filter == _LibraryFilter.cached,
                                          onTap: () {
                                            _filter = _LibraryFilter.cached;
                                            _loadData();
                                          },
                                        ),
                                      ],
                                      const SizedBox(width: 6),
                                      _FilterPill(
                                        label: l10n.filterDisliked,
                                        selected:
                                            _filter == _LibraryFilter.disliked,
                                        onTap: () {
                                          _filter = _LibraryFilter.disliked;
                                          _loadData();
                                        },
                                      ),
                                      const SizedBox(width: 6),
                                      _FilterPill(
                                        label: l10n.filterTrash,
                                        selected:
                                            _filter == _LibraryFilter.trashed,
                                        onTap: () {
                                          _filter = _LibraryFilter.trashed;
                                          _loadData();
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              PopupMenuButton<LibrarySort>(
                                tooltip: '排序方式',
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                color: tokens.cardBackground,
                                initialValue: _sort,
                                onSelected: (val) {
                                  _sort = val;
                                  _loadData();
                                },
                                itemBuilder: (_) => const [
                                  PopupMenuItem(
                                    value: LibrarySort.coldLargeFirst,
                                    child: Text('冷门大文件优先'),
                                  ),
                                  PopupMenuItem(
                                    value: LibrarySort.sizeDesc,
                                    child: Text('体积从大到小'),
                                  ),
                                  PopupMenuItem(
                                    value: LibrarySort.playCountAsc,
                                    child: Text('播放次数从少到多'),
                                  ),
                                  PopupMenuItem(
                                    value: LibrarySort.playCountDesc,
                                    child: Text('最常看优先'),
                                  ),
                                  PopupMenuItem(
                                    value: LibrarySort.newestAdded,
                                    child: Text('最近更新'),
                                  ),
                                  PopupMenuItem(
                                    value: LibrarySort.nameAsc,
                                    child: Text('按名称 A-Z'),
                                  ),
                                ],
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.sort, size: 17),
                                      const SizedBox(width: 4),
                                      Text(
                                        _sortLabel(_sort),
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (hasTagsBar) _buildTagFilterRow(context, l10n, tokens),
                    ],
                  ),
                ),
              ),
              if (_loading)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_items.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            widget.scope == LibraryScope.network
                                ? Icons.cloud_off_outlined
                                : Icons.video_library_outlined,
                            size: 52,
                            color: tokens.mutedText,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _emptyMessage(),
                            textAlign: TextAlign.center,
                          ),
                          if (widget.scope == LibraryScope.network &&
                              _sources.isEmpty) ...[
                            const SizedBox(height: 16),
                            FilledButton.icon(
                              onPressed: _addSource,
                              icon: const Icon(Icons.add_rounded),
                              label: const Text('添加 SMB / NAS 网络源'),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                )
              else if (isFolderMode && slice != null) ...[
                if (_currentFolderPath.isNotEmpty)
                  SliverToBoxAdapter(
                    child: FolderBreadcrumbBar(
                      rootLabel: widget.scope == LibraryScope.local
                          ? l10n.localLibraryTitle
                          : l10n.networkLibraryTitle,
                      currentPath: _currentFolderPath,
                      onNavigate: _setFolderPath,
                    ),
                  ),
                if (slice.folders.isEmpty && slice.directFiles.isEmpty)
                  SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const IosFolderIcon(size: 54),
                          const SizedBox(height: 12),
                          const Text('当前文件夹暂无视频'),
                          if (_currentFolderPath.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: () => _setFolderPath(''),
                              icon: const Icon(Icons.home_outlined, size: 18),
                              label: const Text('返回根目录'),
                            ),
                          ],
                        ],
                      ),
                    ),
                  )
                else ...[
                  if (slice.folders.isNotEmpty)
                    SliverList.separated(
                      itemCount: slice.folders.length,
                      separatorBuilder: (_, _) => Divider(
                        height: 1,
                        indent: 72,
                        color: tokens.hairlineSeparator.withValues(alpha: 0.45),
                      ),
                      itemBuilder: (context, index) {
                        final folder = slice.folders[index];
                        final isLocalScope =
                            widget.scope == LibraryScope.local;
                        final folderAbsPath = isLocalScope
                            ? resolveLocalFolderAbsolutePath(folder, _sources)
                            : '';
                        final isHidden = isLocalScope &&
                            prefs.isFolderHidden(folderAbsPath);
                        return FolderListTile(
                          key: ValueKey('folder_${folder.path}'),
                          folder: folder,
                          sizeText: _formatSize(folder.totalBytes),
                          onOpen: () => _setFolderPath(folder.path),
                          onPlayAll: () =>
                              _openQueueInFeed(folder.recursiveItems, 0),
                          onBatchSelect: () {
                            setState(() {
                              _selectionMode = true;
                              _selectedItemIds
                                ..clear()
                                ..addAll(
                                  folder.recursiveItems.map((e) => e.id),
                                );
                            });
                          },
                          isHiddenFromGallery: isHidden,
                          showFolderLockProBadge:
                              isLocalScope && !canUseFolderLock,
                          onToggleHideFromGallery: isLocalScope
                              ? () {
                                  if (!canUseFolderLock && !isHidden) {
                                    showProFeatureDialog(
                                      context,
                                      featureName: '锁定隐藏文件夹',
                                      description:
                                          '锁定后该文件夹内的视频仅在 AIxPlayer 内可见，不会出现在手机系统相册中。激活 Pro 即可解锁使用。',
                                    );
                                    return;
                                  }
                                  _toggleFolderHideFromGallery(
                                    folder,
                                    folderAbsPath,
                                    isHidden,
                                  );
                                }
                              : null,
                        );
                      },
                    ),
                  if (slice.directFiles.isNotEmpty)
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.72,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final item = slice.directFiles[index];
                            final isSelected =
                                _selectedItemIds.contains(item.id);
                            return _MediaCard(
                              key: ValueKey(item.id),
                              item: item,
                              formattedSize: _formatSize(item.sizeBytes),
                              resolveUri: () => _resolveThumbUri(item),
                              selectionMode: _selectionMode,
                              selected: isSelected,
                              onTap: _selectionMode
                                  ? () => _toggleItemSelection(item)
                                  : () => _openQueueInFeed(
                                        slice.directFiles,
                                        index,
                                      ),
                              onLongPress: () => _selectionMode
                                  ? _toggleItemSelection(item)
                                  : _enterSelectionWith(item),
                              onRestore: item.isTrashed && !_selectionMode
                                  ? () => _restoreTrashedItem(item)
                                  : null,
                            );
                          },
                          childCount: slice.directFiles.length,
                        ),
                      ),
                    ),
                ],
              ] else if (browseMode == LibraryBrowseMode.list)
                SliverList.separated(
                  itemCount: _items.length,
                  separatorBuilder: (_, _) => Divider(
                    height: 1,
                    indent: 108,
                    color: tokens.hairlineSeparator.withValues(alpha: 0.45),
                  ),
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    final isSelected = _selectedItemIds.contains(item.id);
                    return _MediaListTile(
                      key: ValueKey('list_${item.id}'),
                      item: item,
                      formattedSize: _formatSize(item.sizeBytes),
                      resolveUri: () => _resolveThumbUri(item),
                      selectionMode: _selectionMode,
                      selected: isSelected,
                      onTap: _selectionMode
                          ? () => _toggleItemSelection(item)
                          : () => _openInFeed(index),
                      onLongPress: () => _selectionMode
                          ? _toggleItemSelection(item)
                          : _enterSelectionWith(item),
                    );
                  },
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount:
                          browseMode == LibraryBrowseMode.grid3 ? 3 : cols,
                      crossAxisSpacing:
                          browseMode == LibraryBrowseMode.grid3 ? 8 : 10,
                      mainAxisSpacing:
                          browseMode == LibraryBrowseMode.grid3 ? 8 : 10,
                      childAspectRatio:
                          browseMode == LibraryBrowseMode.grid3 ? 0.68 : 0.72,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = _items[index];
                        final isSelected = _selectedItemIds.contains(item.id);
                        return _MediaCard(
                          key: ValueKey(item.id),
                          item: item,
                          formattedSize: _formatSize(item.sizeBytes),
                          resolveUri: () => _resolveThumbUri(item),
                          selectionMode: _selectionMode,
                          selected: isSelected,
                          onTap: _selectionMode
                              ? () => _toggleItemSelection(item)
                              : () => _openInFeed(index),
                          onLongPress: () => _selectionMode
                              ? _toggleItemSelection(item)
                              : _enterSelectionWith(item),
                          onRestore: item.isTrashed && !_selectionMode
                              ? () => _restoreTrashedItem(item)
                              : null,
                        );
                      },
                      childCount: _items.length,
                    ),
                  ),
                ),
            ],
          ),
          );
        },
      ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tokens = AppThemeTokens.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: selected
              ? scheme.primary.withValues(alpha: 0.18)
              : tokens.secondaryFill.withValues(alpha: 0.72),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? scheme.primary : tokens.mutedText,
          ),
        ),
      ),
    );
  }
}

class _MediaCard extends ConsumerStatefulWidget {
  const _MediaCard({
    super.key,
    required this.item,
    required this.formattedSize,
    required this.resolveUri,
    required this.onTap,
    this.onLongPress,
    this.selectionMode = false,
    this.selected = false,
    this.onRestore,
  });

  final MediaItem item;
  final String formattedSize;
  final Future<Uri?> Function() resolveUri;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final bool selectionMode;
  final bool selected;
  final VoidCallback? onRestore;

  @override
  ConsumerState<_MediaCard> createState() => _MediaCardState();
}

class _MediaCardState extends ConsumerState<_MediaCard> {
  late final ThumbnailService _thumbnailService;
  String? _thumbPath;

  @override
  void initState() {
    super.initState();
    _thumbnailService = ref.read(thumbnailServiceProvider);
    _loadThumbnail();
  }

  @override
  void didUpdateWidget(covariant _MediaCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.id != widget.item.id) {
      _thumbPath = null;
      _loadThumbnail();
    }
  }

  @override
  void dispose() {
    _thumbnailService.cancelPending(widget.item.id);
    super.dispose();
  }

  Future<void> _loadThumbnail() async {
    final preset = widget.item.thumbnailPath;
    if (preset != null && preset.isNotEmpty) {
      if (mounted) setState(() => _thumbPath = preset);
      return;
    }
    final cached = await _thumbnailService.getCachedPath(widget.item.id);
    if (cached != null) {
      if (mounted) setState(() => _thumbPath = cached);
      return;
    }
    final generated = await _thumbnailService.requestThumbnail(
      widget.item,
      (_) => widget.resolveUri(),
    );
    if (generated != null && mounted) {
      setState(() => _thumbPath = generated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isCold = widget.item.playCount == 0;
    final visibleTags = widget.item.tags.take(2).toList(growable: false);

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: widget.selected
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: scheme.primary, width: 2),
            )
          : null,
      child: InkWell(
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (_thumbPath != null)
                    buildLocalThumbnailImage(_thumbPath!, fit: BoxFit.cover)
                  else if (widget.item.posterUrl != null &&
                      widget.item.posterUrl!.isNotEmpty)
                    Image.network(
                      widget.item.posterUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          PosterPlaceholderCover(item: widget.item),
                    )
                  else
                    PosterPlaceholderCover(item: widget.item),
                  if (widget.selected)
                    ColoredBox(
                      color: scheme.primary.withValues(alpha: 0.18),
                    ),
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isCold
                              ? Colors.orange.withValues(alpha: 0.85)
                              : Colors.black54,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '👁 ${widget.item.playCount} 次',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    if (widget.item.isFavorite)
                      Positioned(
                        top: 6,
                        right: widget.selectionMode ? 34 : 6,
                        child: const Icon(
                          Icons.favorite,
                          size: 18,
                          color: Colors.pinkAccent,
                        ),
                      ),
                    if (widget.selectionMode)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: Container(
                          decoration: BoxDecoration(
                            color: widget.selected
                                ? Colors.white
                                : Colors.black45,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            widget.selected
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,
                            size: 22,
                            color: widget.selected
                                ? scheme.primary
                                : Colors.white,
                          ),
                        ),
                      ),
                    Positioned(
                      bottom: 6,
                      right: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          widget.formattedSize,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (visibleTags.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        for (var i = 0; i < visibleTags.length; i++) ...[
                          if (i > 0) const SizedBox(width: 4),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 1.5,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.primary.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '#${visibleTags[i]}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: scheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                  if (widget.onRestore != null) ...[
                    const SizedBox(height: 4),
                    TextButton.icon(
                      onPressed: widget.onRestore,
                      icon: const Icon(Icons.restore, size: 16),
                      label: const Text('恢复'),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MediaListTile extends ConsumerStatefulWidget {
  const _MediaListTile({
    super.key,
    required this.item,
    required this.formattedSize,
    required this.resolveUri,
    required this.selectionMode,
    required this.selected,
    required this.onTap,
    required this.onLongPress,
  });

  final MediaItem item;
  final String formattedSize;
  final Future<Uri?> Function() resolveUri;
  final bool selectionMode;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  ConsumerState<_MediaListTile> createState() => _MediaListTileState();
}

class _MediaListTileState extends ConsumerState<_MediaListTile> {
  late final ThumbnailService _thumbnailService;
  String? _thumbPath;

  @override
  void initState() {
    super.initState();
    _thumbnailService = ref.read(thumbnailServiceProvider);
    _loadThumbnail();
  }

  @override
  void dispose() {
    _thumbnailService.cancelPending(widget.item.id);
    super.dispose();
  }

  Future<void> _loadThumbnail() async {
    final preset = widget.item.thumbnailPath;
    if (preset != null && preset.isNotEmpty) {
      if (mounted) setState(() => _thumbPath = preset);
      return;
    }
    final cached = await _thumbnailService.getCachedPath(widget.item.id);
    if (cached != null) {
      if (mounted) setState(() => _thumbPath = cached);
      return;
    }
    final generated = await _thumbnailService.requestThumbnail(
      widget.item,
      (_) => widget.resolveUri(),
    );
    if (generated != null && mounted) {
      setState(() => _thumbPath = generated);
    }
  }

  String _formatDuration(int durationMs) {
    if (durationMs <= 0) return '';
    final totalSec = durationMs ~/ 1000;
    final m = totalSec ~/ 60;
    final s = totalSec % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final dur = _formatDuration(widget.item.durationMs);

    return InkWell(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      child: Container(
        color: widget.selected ? accent.withValues(alpha: 0.12) : null,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: 86,
                height: 60,
                child: _thumbPath != null && _thumbPath!.isNotEmpty
                    ? buildLocalThumbnailImage(_thumbPath!, fit: BoxFit.cover)
                    : (widget.item.posterUrl != null &&
                            widget.item.posterUrl!.isNotEmpty)
                        ? Image.network(
                            widget.item.posterUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) =>
                                PosterPlaceholderCover(item: widget.item),
                          )
                        : PosterPlaceholderCover(item: widget.item),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    [
                      widget.formattedSize,
                      if (dur.isNotEmpty) dur,
                      '${widget.item.playCount} 次播放',
                    ].join(' · '),
                    style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
                  ),
                  if (widget.item.tags.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      widget.item.tags.take(4).map((t) => '#$t').join(' '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, color: accent),
                    ),
                  ],
                ],
              ),
            ),
            if (widget.selectionMode)
              Checkbox(
                value: widget.selected,
                onChanged: (_) => widget.onTap(),
              )
            else if (widget.item.isFavorite)
              const Icon(Icons.star_rounded, size: 18, color: Colors.amber),
          ],
        ),
      ),
    );
  }
}
