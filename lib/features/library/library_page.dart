import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
import '../../core/privacy/private_vault_service.dart';
import '../../core/sources/media_source.dart';
import '../../core/sources/remote/webdav_media_source.dart';
import '../../core/theme/app_themes.dart';
import '../../core/thumbnails/local_thumbnail_image.dart';
import '../../core/thumbnails/remote_thumbnail_matcher.dart';
import '../../core/thumbnails/thumbnail_service.dart';
import '../../core/ui/quick_snackbar.dart';
import '../../core/upload/nas_upload_task.dart';
import '../feed/feed_controller.dart';
import '../feed/standalone_player_page.dart';
import 'ai_search_sheet.dart';
import 'cache_tasks_page.dart';
import 'tag_category_manager_page.dart';
import 'widgets/add_source_dialog.dart';
import 'widgets/cold_cleanup_sheet.dart';
import 'widgets/file_size_filter_sheet.dart';
import 'widgets/folder_browser_view.dart';
import 'widgets/move_to_folder_sheet.dart';
import 'widgets/nas_upload_target_sheet.dart';
import 'widgets/poster_placeholder_cover.dart';

enum LibraryScope { local, network }

enum _LibraryFilter { all, unwatched, favorites, cached, disliked, trashed }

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
  LibrarySort _sort = LibrarySort.newestAdded;
  String _currentFolderPath = '';
  final Set<String> _selectedTags = {};
  final Set<String> _selectedCategoryIds = {};
  TagMatchMode _tagMatchMode = TagMatchMode.any;
  FileSizeFilter _sizeFilter = FileSizeFilter.none;
  List<int> _candidateSizesBeforeSizeFilter = const [];
  String _searchQuery = '';
  bool _loading = false;
  bool _selectionMode = false;
  bool _batchBusy = false;
  final Map<String, String> _unreachableSources = {};
  bool _checkingNetworkSources = false;
  bool _hasAutoCheckedNetwork = false;
  bool _notifiedOfflineThisSession = false;
  bool _offlineBannerDismissed = false;
  int _networkCheckGeneration = 0;
  NetworkScanProgress? _networkScanProgress;
  bool _cancelNetworkScan = false;
  bool get _iosLocal => widget.scope == LibraryScope.local &&
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
  final Set<String> _selectedItemIds = {};
  final TextEditingController _searchCtrl = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final ScrollController _scrollCtrl = ScrollController();
  final GlobalKey _videoSliverAnchorKey = GlobalKey();
  final Object _locateKeyNamespace = Object();
  String? _highlightedItemId;
  Timer? _highlightTimer;
  double _lastViewportWidth = 0;
  int _lastCols = 2;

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
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS && widget.scope == LibraryScope.local) {
      unawaited(_checkLegacyVideos());
    }
    final prefs = ref.read(appPreferencesProvider);
    final persistedFolder = widget.scope == LibraryScope.network
        ? prefs.lastNetworkFolderPath
        : prefs.lastLocalFolderPath;
    _currentFolderPath =
        ref.read(libraryFolderPathsProvider)[widget.scope.name] ??
            persistedFolder;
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
    ref
        .read(appPreferencesProvider.notifier)
        .setLastLibraryFolderPath(widget.scope.name, nextPath);
  }

  @override
  void dispose() {
    _highlightTimer?.cancel();
    _scrollCtrl.dispose();
    _searchFocusNode.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  GlobalObjectKey _itemLocateKey(LibraryBrowseMode mode, String itemId) =>
      GlobalObjectKey((_locateKeyNamespace, mode, itemId));

  void _highlightReturnedItem(String itemId) {
    _highlightTimer?.cancel();
    setState(() => _highlightedItemId = itemId);
    _highlightTimer = Timer(const Duration(milliseconds: 1600), () {
      if (!mounted || _highlightedItemId != itemId) return;
      setState(() => _highlightedItemId = null);
    });
  }

  Future<void> _waitForNextFrame() {
    final completer = Completer<void>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!completer.isCompleted) {
        completer.complete();
      }
    });
    return completer.future;
  }

  List<MediaItem> get _selectedItems => _items
      .where((item) => _selectedItemIds.contains(item.id))
      .toList(growable: false);

  int get _selectedTotalBytes =>
      _selectedItems.fold<int>(0, (sum, item) => sum + item.sizeBytes);

  bool get _allVisibleSelected =>
      _items.isNotEmpty &&
      _items.every((item) => _selectedItemIds.contains(item.id));

  int _loadGeneration = 0;

  Future<void> _loadData({bool silent = false}) async {
    final l10n = AppLocalizations.of(context);
    final generation = ++_loadGeneration;
    if (!silent) {
      setState(() => _loading = true);
    }
    final repo = ref.read(mediaStatsRepositoryProvider);
    var allSources = await repo.getSources();

    if (widget.scope == LibraryScope.local) {
      if (kIsWeb && allSources.isEmpty) {
        final demoConfig = SourceConfig(
          id: 'web_demo_source',
          name: l10n.s.libWebDemoLibrary,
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
      excludeDisliked:
          _filter == _LibraryFilter.all || _filter == _LibraryFilter.unwatched,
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

    if (_filter == _LibraryFilter.unwatched) {
      items = items.where((e) => e.playCount == 0).toList(growable: false);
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

    final candidateSizes =
        items.map((e) => e.sizeBytes).toList(growable: false);
    if (_sizeFilter.isActive) {
      items = items
          .where((e) => _sizeFilter.matches(e.sizeBytes))
          .toList(growable: false);
    }

    if (!mounted || generation != _loadGeneration) return;
    final visibleIds = items.map((e) => e.id).toSet();
    setState(() {
      _sources = scopedSources;
      _availableTags = availableTags;
      _candidateSizesBeforeSizeFilter = candidateSizes;
      _items = items;
      _selectedItemIds.retainAll(visibleIds);
      _loading = false;
    });
    if (widget.scope == LibraryScope.network &&
        !_hasAutoCheckedNetwork &&
        scopedSources.isNotEmpty) {
      _hasAutoCheckedNetwork = true;
      unawaited(
        _checkNetworkSourcesReachability(
          scopedSources,
          showSnackOnFailure: true,
        ),
      );
    }
  }

  Future<void> _checkNetworkSourcesReachability(
    List<SourceConfig> sources, {
    bool showSnackOnFailure = false,
  }) async {
    if (widget.scope != LibraryScope.network || sources.isEmpty) return;
    final checkGen = ++_networkCheckGeneration;
    if (mounted) {
      setState(() => _checkingNetworkSources = true);
    }
    final registry = ref.read(mediaSourceRegistryProvider);
    final entries = await Future.wait(
      sources.map((cfg) async {
        final error = await registry.checkSourceReachable(cfg);
        return (id: cfg.id, name: cfg.name, error: error);
      }),
    );
    if (!mounted || checkGen != _networkCheckGeneration) return;
    final nextUnreachable = <String, String>{};
    for (final entry in entries) {
      if (entry.error != null) {
        nextUnreachable[entry.id] = entry.error!;
      }
    }
    setState(() {
      _unreachableSources
        ..clear()
        ..addAll(nextUnreachable);
      _checkingNetworkSources = false;
      if (nextUnreachable.isEmpty) {
        _offlineBannerDismissed = false;
      } else if (showSnackOnFailure) {
        _offlineBannerDismissed = false;
      }
    });
    if (nextUnreachable.isNotEmpty &&
        (showSnackOnFailure || !_notifiedOfflineThisSession)) {
      _notifiedOfflineThisSession = true;
      final l10n = AppLocalizations.of(context);
      final firstMsg = nextUnreachable.values.first;
      final suffix = nextUnreachable.length > 1
          ? l10n.s.libOfflineSourcesSuffix('${nextUnreachable.length}')
          : '';
      _showSnack('$firstMsg$suffix', duration: const Duration(seconds: 4));
    }
  }

  Future<bool> _isNetworkItemLocallyCached(MediaItem item) async {
    final cache = ref.read(networkVideoCacheProvider);
    if (await cache.getDownloadedFileUri(item.id) != null) return true;
    final prefs = ref.read(appPreferencesProvider);
    return await cache.getCachedFileUri(
          item.id,
          maxAge: prefs.networkCacheRetention.maxAge,
        ) !=
        null;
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
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libBatchEnrichDone('$enriched'));
      }
    } catch (e) {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libBatchEnrichFailed('$e'));
      }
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
      if (mounted) {
        _showSnack(
          AppLocalizations.of(context).s.libBatchCacheDone('$cachedCount'),
        );
      }
    } catch (e) {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libBatchCacheFailed('$e'));
      }
    } finally {
      if (mounted) setState(() => _batchBusy = false);
    }
  }

  String _fileNameForMediaItem(MediaItem item) {
    final fromUri = p.basename(item.uri);
    if (fromUri.isNotEmpty && fromUri.contains('.') && !item.uri.startsWith('phasset://')) {
      return fromUri;
    }
    final fromRel = p.basename(item.relativePath);
    if (fromRel.isNotEmpty && fromRel.contains('.')) {
      return fromRel;
    }
    final safeTitle = item.title.replaceAll(RegExp(r'[/\\:*?"<>|]'), '_').trim();
    return safeTitle.isEmpty ? 'video_${item.id.substring(0, 8)}.mp4' : '$safeTitle.mp4';
  }

  Future<void> _batchUploadSelectedToNas() async {
    final targets = _selectedItems
        .where((e) => e.sourceType == MediaSourceType.local)
        .toList(growable: false);
    if (targets.isEmpty || _batchBusy) return;
    final inputs = targets
        .map(
          (item) => NasUploadInputItem(
            localUri: item.uri,
            fileName: _fileNameForMediaItem(item),
            localMediaItem: item,
            sizeBytes: item.sizeBytes,
          ),
        )
        .toList(growable: false);
    final started = await openNasUploadFlow(
      context,
      ref,
      items: inputs,
    );
    if (started && mounted) {
      setState(() {
        _selectionMode = false;
        _selectedItemIds.clear();
      });
    }
  }

  Future<void> _batchMoveSelectedToFolder() async {
    final targets = _selectedItems.toList(growable: false);
    if (targets.isEmpty || _batchBusy) return;
    final moved = await openMoveToFolderFlow(
      context,
      ref,
      items: targets,
    );
    if (moved && mounted) {
      setState(() {
        _selectionMode = false;
        _selectedItemIds.clear();
      });
      unawaited(_loadData(silent: true));
    }
  }

  Future<void> _uploadLocalFolderToNas(FolderNodeEntry folder) async {
    final targets = folder.recursiveItems
        .where((e) => e.sourceType == MediaSourceType.local)
        .toList(growable: false);
    if (targets.isEmpty) return;
    final folderNorm = normalizeRemoteRelativeDir(folder.path);
    final folderName = folder.name.trim().isNotEmpty
        ? folder.name.trim()
        : (folderNorm.isEmpty ? 'LocalFolder' : folderNorm.split('/').last);

    final inputs = targets.map((item) {
      final itemRelDir = normalizeRemoteRelativeDir(
        p.dirname(item.relativePath.replaceAll('\\', '/')),
      );
      var subDir = folderName;
      if (folderNorm.isNotEmpty && itemRelDir.startsWith('$folderNorm/')) {
        final tail = itemRelDir.substring(folderNorm.length + 1);
        if (tail.isNotEmpty) subDir = '$folderName/$tail';
      }
      return NasUploadInputItem(
        localUri: item.uri,
        fileName: _fileNameForMediaItem(item),
        localMediaItem: item,
        subRelativeDir: subDir,
        sizeBytes: item.sizeBytes,
      );
    }).toList(growable: false);

    await openNasUploadFlow(
      context,
      ref,
      items: inputs,
    );
  }

  Future<void> _pickLocalVideosAndUploadToCurrentNas() async {
    final l10n = AppLocalizations.of(context);
    final entitlement = ref.read(proEntitlementProvider);
    if (!entitlement.canUploadToNas) {
      await showProFeatureDialog(
        context,
        featureName: l10n.s.nasUploadFeatureName,
        description: l10n.s.nasUploadProDesc,
      );
      return;
    }

    final picked = await FilePicker.pickFiles(
      type: FileType.video,
    );
    if (picked.isEmpty || !mounted) return;
    final inputs = <NasUploadInputItem>[];
    for (final f in picked) {
      final path = f.path;
      if (path == null || path.isEmpty) continue;
      var sizeBytes = 0;
      try {
        sizeBytes = await f.xFile.length();
      } catch (_) {}
      inputs.add(
        NasUploadInputItem(
          localUri: path,
          fileName: f.name.isNotEmpty ? f.name : p.basename(path),
          sizeBytes: sizeBytes,
        ),
      );
    }
    if (inputs.isEmpty || !mounted) return;

    final currentSourceId = _selectedSourceId != null &&
            _sources.any(
              (s) =>
                  s.id == _selectedSourceId && isWritableNasSourceType(s.type),
            )
        ? _selectedSourceId
        : null;

    await openNasUploadFlow(
      context,
      ref,
      items: inputs,
      initialSourceId: currentSourceId,
      initialRelativeDir: currentSourceId != null ? _currentFolderPath : null,
      allowDeleteLocalOption: false,
      onRequestAddNasSource: _addSource,
    );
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
      if (mounted) {
        _showSnack(
          AppLocalizations.of(context).s.libBatchClearCacheDone('$removed'),
        );
      }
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
      if (mounted) {
        _showSnack(
          AppLocalizations.of(context)
              .s
              .libBatchRestoreInterestedDone('${targets.length}'),
        );
      }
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
      final failed = targets.length - restoredCount;
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        _showSnack(
          failed == 0
              ? l10n.s.libBatchRestoreTrashDone('$restoredCount')
              : l10n.s.libBatchRestoreTrashPartial('$restoredCount', '$failed'),
        );
      }
    } on MediaTrashCancelledException {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libRestoreCancelled);
      }
    } catch (e) {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libRestoreFailed('$e'));
      }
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
        builder: (ctx) {
          final dL10n = AppLocalizations.of(ctx);
          return AlertDialog(
            title: Text(dL10n.s.libBatchDeletePermTitle),
            content: Text(
              dL10n.s.libBatchDeletePermBody(
                '${targets.length}',
                _formatSize(totalBytes),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(dL10n.s.commonCancel),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(ctx).colorScheme.error,
                  foregroundColor: Theme.of(ctx).colorScheme.onError,
                ),
                onPressed: () => Navigator.of(ctx).pop(true),
                child: Text(dL10n.s.libPermDeleteBtn),
              ),
            ],
          );
        },
      );
      if (confirmed != true || !mounted) return;
    }

    setState(() => _batchBusy = true);
    try {
      final repo = ref.read(mediaStatsRepositoryProvider);
      final registry = ref.read(mediaSourceRegistryProvider);
      var processed = 0;

      if (_iosLocal && permanent) {
        await _purgeIosVideos(targets);
        return;
      }
      for (final entry in _groupBySource(targets).entries) {
        final cfg = _sources.where((s) => s.id == entry.key).firstOrNull;
        if (permanent) {
          Set<String> removedIds = {for (final item in entry.value) item.id};
          if (cfg != null) {
            final src = await registry.getOrCreate(cfg);
            removedIds = await src.deleteManyPermanently(entry.value);
          }
          await ref
              .read(feedControllerProvider.notifier)
              .deleteItemRecords(removedIds);
          processed += removedIds.length;
          if (removedIds.isNotEmpty) {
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
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        _showSnack(
          permanent
              ? l10n.s.libBatchDeletedPermSnack('$processed')
              : l10n.s.libBatchMovedTrashSnack('$processed'),
        );
      }
    } on MediaTrashCancelledException {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libCleanupCancelled);
      }
    } catch (e) {
      if (mounted) {
        _showSnack(
          AppLocalizations.of(context).s.errGenericFailed('$e'),
        );
      }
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

  Future<List<String>> _listSmbShares(
    SourceConfig cfg,
    String enteredPassword,
  ) async {
    var pwd = enteredPassword;
    if (pwd.isEmpty && cfg.id != 'test_smb') {
      pwd = await ref.read(credentialVaultProvider).readSourcePassword(cfg.id) ??
          '';
    }
    return ref.read(mediaSourceRegistryProvider).listSmbShares(cfg, pwd);
  }

  Future<String?> _testNfsConnection(SourceConfig cfg) {
    return ref.read(mediaSourceRegistryProvider).testNfsConnection(cfg);
  }

  Future<List<String>> _listNfsExports(SourceConfig cfg) {
    return ref.read(mediaSourceRegistryProvider).listNfsExports(cfg);
  }

  Future<String?> _testWebDavConnection(
    SourceConfig cfg,
    String enteredPassword,
  ) async {
    var pwd = enteredPassword;
    if (pwd.isEmpty && cfg.id != 'test_webdav') {
      pwd = await ref.read(credentialVaultProvider).readSourcePassword(cfg.id) ??
          '';
    }
    return ref
        .read(mediaSourceRegistryProvider)
        .testWebDavConnection(cfg, pwd);
  }

  Future<void> _addSource() async {
    final result = await showDialog<AddSourceResult>(
      context: context,
      builder: (_) => AddSourceDialog(
        defaultType: _scopedSourceType,
        lockType: true,
        onTestSmbConnection: _testSmbConnection,
        onListSmbShares: _listSmbShares,
        onTestNfsConnection: _testNfsConnection,
        onListNfsExports: _listNfsExports,
        onTestWebDavConnection: _testWebDavConnection,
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
    final savedPassword = config.type == MediaSourceType.smb ||
            config.type == MediaSourceType.webdav
        ? await ref.read(credentialVaultProvider).readSourcePassword(config.id)
        : null;
    if (!mounted) return;
    final hasSavedPassword =
        savedPassword != null && savedPassword.isNotEmpty;
    final result = await showDialog<AddSourceResult>(
      context: context,
      builder: (_) => AddSourceDialog(
        initialConfig: config,
        hasSavedPassword: hasSavedPassword,
        onTestSmbConnection: _testSmbConnection,
        onListSmbShares: _listSmbShares,
        onTestNfsConnection: _testNfsConnection,
        onListNfsExports: _listNfsExports,
        onTestWebDavConnection: _testWebDavConnection,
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
      builder: (ctx) {
        final dL10n = AppLocalizations.of(ctx);
        return AlertDialog(
          title: Text(dL10n.s.libDeleteSourceTitle),
          content: Text(dL10n.s.libDeleteSourceBody(config.name)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(dL10n.s.commonCancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(ctx).colorScheme.error,
                foregroundColor: Theme.of(ctx).colorScheme.onError,
              ),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(dL10n.s.commonDelete),
            ),
          ],
        );
      },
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
    if (mounted) {
      _showSnack(
        AppLocalizations.of(context).s.libSourceRemovedSnack(config.name),
      );
    }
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
      builder: (sheetCtx) {
        final sL10n = AppLocalizations.of(sheetCtx);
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
              title: Text(sL10n.s.libSourceEditConfig),
              onTap: () {
                Navigator.of(sheetCtx).pop();
                _editSource(config);
              },
            ),
            ListTile(
              leading: const Icon(Icons.refresh_rounded),
              title: Text(sL10n.s.libSourceRescan),
              onTap: () {
                Navigator.of(sheetCtx).pop();
                _scanSource(config);
              },
            ),
            if (config.type == MediaSourceType.smb ||
                config.type == MediaSourceType.webdav ||
                (config.type == MediaSourceType.remoteFeed &&
                    (config.rootPath.startsWith('http://') ||
                        config.rootPath.startsWith('https://'))))
              ListTile(
                key: const Key('source_sheet_speed_test'),
                leading: const Icon(Icons.speed_rounded),
                title: Text(sL10n.s.libSourceSpeedTest),
                onTap: () {
                  Navigator.of(sheetCtx).pop();
                  _showSourceSpeedTestDialog(config);
                },
              ),
            ListTile(
              leading: Icon(Icons.delete_outline_rounded, color: scheme.error),
              title: Text(
                sL10n.s.libDeleteSourceTitle,
                style: TextStyle(color: scheme.error),
              ),
              onTap: () {
                Navigator.of(sheetCtx).pop();
                _deleteSource(config);
              },
            ),
            const SizedBox(height: 8),
          ],
        );
      },
    );
  }

  Future<void> _showSourceSpeedTestDialog(SourceConfig config) async {
    final sampleItem =
        _items.where((e) => e.sourceId == config.id && e.sizeBytes > 0).firstOrNull;
    await showDialog<void>(
      context: context,
      builder: (_) => _SourceSpeedTestDialog(
        config: config,
        sampleItem: sampleItem,
        runTest: () => ref.read(mediaSourceRegistryProvider).testSourceSpeed(
              config,
              sampleItem: sampleItem,
            ),
      ),
    );
  }

  Future<void> _scanSource(SourceConfig config) async {
    ref.read(thumbnailServiceProvider).clearFailureCache();
    final source =
        await ref.read(mediaSourceRegistryProvider).getOrCreate(config);
    final isWebDav = source is WebDavMediaSource;
    final isProgressive = source is ProgressiveScanMediaSource;
    setState(() {
      if (isWebDav || isProgressive) {
        _cancelNetworkScan = false;
        _networkScanProgress = NetworkScanProgress(
          protocolLabel: isWebDav
              ? 'WebDAV'
              : (config.type == MediaSourceType.nfs ? 'NFS' : 'SMB'),
          scannedDirs: 0,
          discoveredVideos: 0,
          skippedDirs: 0,
          concurrency: isWebDav ? 3 : 1,
          currentDir: '/',
        );
      } else {
        _loading = true;
      }
    });
    try {
      final repo = ref.read(mediaStatsRepositoryProvider);
      final prefs = ref.read(appPreferencesProvider);
      final previewFolders = prefs.preferRemoteSidecarThumbnails
          ? parseRemoteThumbnailFolderNames(prefs.remoteThumbnailFolderNames)
          : const <String>[];
      final List<MediaItem> discovered;
      if (source is WebDavMediaSource) {
        discovered = await source.scanMediaWithProgress(
          isCancelled: () => _cancelNetworkScan || !mounted,
          previewFolderNames: previewFolders,
          onProgress: (progress) {
            if (!mounted) return;
            setState(
              () => _networkScanProgress = NetworkScanProgress(
                protocolLabel: 'WebDAV',
                scannedDirs: progress.scannedDirs,
                discoveredVideos: progress.discoveredVideos,
                skippedDirs: progress.skippedDirs,
                concurrency: progress.concurrency,
                currentDir: progress.currentDir,
              ),
            );
          },
          onBatch: (batch) async {
            await repo.upsertDiscoveredItems(batch);
            if (mounted) {
              unawaited(_loadData(silent: true));
            }
          },
        );
        await repo.upsertDiscoveredItems(discovered);
        final wasCancelled = _cancelNetworkScan || !mounted;
        var removedCount = 0;
        if (!wasCancelled && !source.lastScanReachedLimit) {
          removedCount = await ref
              .read(feedControllerProvider.notifier)
              .pruneMissingRemoteItems(
                sourceId: config.id,
                sourceType: config.type,
                discoveredIds: {for (final item in discovered) item.id},
                skippedDirPrefixes: source.lastSkippedDirPrefixes,
              );
        }
        await ref.read(feedControllerProvider.notifier).reloadFromRepository();
        if (!mounted) return;
        final l10n = AppLocalizations.of(context);
        final skipped = source.lastScanErrors.length;
        final cancelledNote =
            _cancelNetworkScan ? l10n.s.libScanCancelledNote : '';
        final limitNote =
            source.lastScanReachedLimit ? l10n.s.libScanLimitNote : '';
        final skipNote =
            skipped > 0 ? l10n.s.libScanSkippedNote('$skipped') : '';
        final removedNote =
            removedCount > 0 ? l10n.s.libScanRemovedNote('$removedCount') : '';
        _showSnack(
          l10n.s.libScanDoneRemote(
            config.name,
            '${discovered.length}',
            removedNote,
            skipNote,
            limitNote,
            cancelledNote,
          ),
        );
        return;
      }
      if (source is ProgressiveScanMediaSource) {
        final progressive = source as ProgressiveScanMediaSource;
        discovered = await progressive.scanMediaWithProgress(
          isCancelled: () => _cancelNetworkScan || !mounted,
          previewFolderNames: previewFolders,
          onProgress: (progress) {
            if (!mounted) return;
            setState(() => _networkScanProgress = progress);
          },
          onBatch: (batch) async {
            await repo.upsertDiscoveredItems(batch);
            if (mounted) {
              unawaited(_loadData(silent: true));
            }
          },
        );
        await repo.upsertDiscoveredItems(discovered);
        final wasCancelled = _cancelNetworkScan || !mounted;
        var removedCount = 0;
        if (!wasCancelled && !progressive.lastScanReachedLimit) {
          removedCount = await ref
              .read(feedControllerProvider.notifier)
              .pruneMissingRemoteItems(
                sourceId: config.id,
                sourceType: config.type,
                discoveredIds: {for (final item in discovered) item.id},
                skippedDirPrefixes: progressive.lastSkippedDirPrefixes,
              );
        }
        await ref.read(feedControllerProvider.notifier).reloadFromRepository();
        if (!mounted) return;
        final l10n = AppLocalizations.of(context);
        final skipped = progressive.lastScanErrors.length;
        final cancelledNote =
            _cancelNetworkScan ? l10n.s.libScanCancelledNote : '';
        final limitNote =
            progressive.lastScanReachedLimit ? l10n.s.libScanLimitNote : '';
        final skipNote =
            skipped > 0 ? l10n.s.libScanSkippedNote('$skipped') : '';
        final removedNote =
            removedCount > 0 ? l10n.s.libScanRemovedNote('$removedCount') : '';
        _showSnack(
          l10n.s.libScanDoneRemote(
            config.name,
            '${discovered.length}',
            removedNote,
            skipNote,
            limitNote,
            cancelledNote,
          ),
        );
        return;
      }
      discovered = <MediaItem>[...await source.scanMedia()];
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
      await repo.upsertDiscoveredItems(discovered);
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
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      if (removedCount > 0) {
        _showSnack(
          l10n.s.libScanDoneLocalRemoved(
            config.name,
            '${discovered.length}',
            '$removedCount',
          ),
        );
      } else {
        _showSnack(
          l10n.s.libScanDoneLocal(config.name, '${discovered.length}'),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        _showSnack(
          l10n.s.libScanFailed(localizeNetworkSourceError(e, l10n)),
        );
      }
    } finally {
      if (mounted && _networkScanProgress != null) {
        setState(() {
          _networkScanProgress = null;
          _cancelNetworkScan = false;
        });
      }
      await _loadData();
    }
  }

  Future<bool> _ensureAllFilesAccessWithPrompt(
    FolderVisibilityService service,
  ) async {
    final goGrant = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final dL10n = AppLocalizations.of(ctx);
        return AlertDialog(
          title: Text(dL10n.s.libAllFilesAccessTitle),
          content: Text(dL10n.s.libAllFilesAccessBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(dL10n.s.commonCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(dL10n.s.libAllFilesAccessGrantBtn),
            ),
          ],
        );
      },
    );
    if (goGrant != true || !mounted) return false;
    final granted = await service.requestAllFilesAccess();
    if (!mounted) return false;
    if (!granted) {
      _showSnack(AppLocalizations.of(context).s.libAllFilesAccessDeniedSnack);
    }
    return granted;
  }

  bool _movingVideos = false;
  bool _legacyVideos = false;

  Future<void> _checkLegacyVideos() async {
    final items = await const PrivateVaultService().listItems();
    if (mounted) setState(() => _legacyVideos = items.isNotEmpty);
  }

  Future<void> _importLegacyVideos() async {
    final l10n = AppLocalizations.of(context);
    final ok = await _confirmMove(
      l10n.s.libMigrateLegacyTitle,
      l10n.s.libMigrateLegacyBody,
    );
    if (!ok || !mounted) return;
    try {
      final count = await const PrivateVaultService().migrateToPrivateDownloads();
      if (!mounted) return;
      await _checkLegacyVideos();
      if (!mounted) return;
      await _handlePullToRefresh();
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libMigrateLegacyDone('$count'));
      }
    } catch (e) {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libMigrateLegacyFailed('$e'));
      }
    }
  }


  Future<bool> _confirmMove(String title, String body) async =>
      await showDialog<bool>(
        context: context,
        builder: (ctx) {
          final dL10n = AppLocalizations.of(ctx);
          return AlertDialog(
            title: Text(title),
            content: Text(body),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(dL10n.s.commonCancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(dL10n.s.libContinueBtn),
              ),
            ],
          );
        },
      ) ?? false;

  Future<void> _moveIosVideos(List<MediaItem> items, {required bool restore}) async {
    if (_movingVideos || items.isEmpty) return;
    final l10n = AppLocalizations.of(context);
    if (!restore && !ref.read(proEntitlementProvider).canUseFolderLock) {
      await showProFeatureDialog(
        context,
        featureName: l10n.s.libLockHideShort,
        description: l10n.s.libIosMoveProDesc,
      );
      return;
    }
    final downloads = items.first.uri.contains('/PrivateMedia/私密下载/');
    final destination =
        downloads ? l10n.s.libIosFilesAppName : l10n.s.iosDestPhotos;
    final confirmed = await _confirmMove(
      restore
          ? l10n.s.libIosRestoreTitle('${items.length}', destination)
          : l10n.s.libIosLockTitle('${items.length}'),
      restore
          ? (downloads
              ? l10n.s.libIosRestoreFilesBody(destination)
              : l10n.s.libIosRestorePhotosBody(destination))
          : l10n.s.libIosLockBody(
              _formatSize(items.fold<int>(0, (sum, e) => sum + e.sizeBytes)),
            ),
    );
    if (!mounted || !confirmed || _movingVideos) return;
    final cache = ref.read(networkVideoCacheProvider);
    final repo = ref.read(mediaStatsRepositoryProvider);
    setState(() => _movingVideos = true);
    try {
      final paths = await ref.read(folderVisibilityServiceProvider)
          .moveIosVideos(items.map((e) => e.uri).toList(), restore: restore);
      await repo.upsertDiscoveredItems([
        for (final item in items)
          item.copyWith(uri: paths[item.uri]!,
            relativePath: downloads ? item.relativePath :
              '${restore ? "相册" : "私密相册"}/${p.basename(item.relativePath)}'),
      ]);
      await cache.remapLocalDownloads(paths);
      if (!mounted) return;
      setState(() {
        _selectionMode = false;
        _selectedItemIds.clear();
      });
      _setFolderPath('');
      ref.read(localLibraryRevisionProvider.notifier).bump();
      await ref.read(feedControllerProvider.notifier).reloadFromRepository();
      if (!mounted) return;
      await _loadData(silent: true);
      if (mounted) {
        final curL10n = AppLocalizations.of(context);
        _showSnack(
          restore
              ? curL10n.s.libIosRestoredSnack(destination)
              : curL10n.s.libIosMovedPrivateSnack,
        );
      }
    } catch (e) {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libIosMoveFailedSnack('$e'));
      }
    } finally {
      if (mounted) setState(() => _movingVideos = false);
    }
  }

  Future<void> _toggleFolderHideFromGallery(
    FolderNodeEntry folder,
    String folderAbsPath,
    bool currentlyHidden,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      if (folderAbsPath.startsWith('phasset-album://') ||
          folderAbsPath.endsWith('/PrivateMedia/私密相册') ||
          folderAbsPath.endsWith('/PrivateMedia/私密下载')) {
        await _moveIosVideos(folder.recursiveItems, restore: !folderAbsPath.startsWith('phasset-album://'));
        return;
      }
      if (!currentlyHidden &&
          !await _confirmMove(
            l10n.s.libIosLockFolderTitle,
            l10n.s.libIosLockFolderBody,
          )) {
        return;
      }
      if (!mounted) return;
    }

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
      _showSnack(
        res.message.isNotEmpty
            ? res.message
            : AppLocalizations.of(context).s.libToggleFolderVisFailed,
      );
      return;
    }

    final targetPath =
        res.resolvedPath.isNotEmpty ? res.resolvedPath : folderAbsPath;
    final prefNotifier = ref.read(appPreferencesProvider.notifier);
    prefNotifier.setFolderHidden(targetPath, hidden: nextHidden);
    if (!nextHidden && targetPath != folderAbsPath) {
      prefNotifier.setFolderHidden(folderAbsPath, hidden: false);
    }

    final sourceId = folder.recursiveItems.firstOrNull?.sourceId ??
        kDefaultDeviceMediaSourceId;
    if (nextHidden) {
      final hiddenItems = await service.scanHiddenFolderVideos(
        sourceId: sourceId,
        folderPath: targetPath,
      );
      if (hiddenItems.isNotEmpty) {
        await ref
            .read(mediaStatsRepositoryProvider)
            .upsertDiscoveredItems(hiddenItems);
      }
      if (mounted) {
        _showSnack(
          res.message.isNotEmpty
              ? res.message
              : AppLocalizations.of(context).s.libFolderHiddenSnack(folder.name),
        );
      }
    } else {
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        final cfg = _sources.where((s) => s.id == sourceId).firstOrNull;
        if (cfg != null) {
          await _scanSource(cfg);
        }
      }
      if (mounted) {
        _showSnack(
          res.message.isNotEmpty
              ? res.message
              : AppLocalizations.of(context)
                  .s
                  .libFolderUnhiddenSnack(folder.name),
        );
      }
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
      final l10n = AppLocalizations.of(context);
      if (result.addedCount > 0) {
        _showSnack(l10n.s.libLocalRefreshedNew('${result.addedCount}'));
      } else {
        _showSnack(
          l10n.s.libLocalRefreshedUpToDate('${result.discoveredCount}'),
        );
      }
      return;
    }

    ref.read(thumbnailServiceProvider).clearFailureCache();
    final targets = _selectedSourceId != null
        ? _sources.where((s) => s.id == _selectedSourceId).toList()
        : _sources;
    if (targets.isEmpty) {
      await _loadData(silent: true);
      return;
    }
    var totalDiscovered = 0;
    var totalRemoved = 0;
    var failedSources = 0;
    final feedCtrl = ref.read(feedControllerProvider.notifier);
    final repo = ref.read(mediaStatsRepositoryProvider);
    final prefs = ref.read(appPreferencesProvider);
    final previewFolders = prefs.preferRemoteSidecarThumbnails
        ? parseRemoteThumbnailFolderNames(prefs.remoteThumbnailFolderNames)
        : const <String>[];
    for (final config in targets) {
      try {
        final source =
            await ref.read(mediaSourceRegistryProvider).getOrCreate(config);
        final List<MediaItem> discovered;
        var canPrune = false;
        var skippedPrefixes = const <String>{};
        if (source is WebDavMediaSource) {
          discovered = await source.scanMediaWithProgress(
            previewFolderNames: previewFolders,
          );
          canPrune = !source.lastScanReachedLimit;
          skippedPrefixes = source.lastSkippedDirPrefixes;
        } else if (source is ProgressiveScanMediaSource) {
          final progressive = source as ProgressiveScanMediaSource;
          discovered = await progressive.scanMediaWithProgress(
            previewFolderNames: previewFolders,
          );
          canPrune = !progressive.lastScanReachedLimit;
          skippedPrefixes = progressive.lastSkippedDirPrefixes;
        } else {
          discovered = await source.scanMedia();
        }
        totalDiscovered += discovered.length;
        await repo.upsertDiscoveredItems(discovered);
        if (canPrune) {
          totalRemoved += await feedCtrl.pruneMissingRemoteItems(
            sourceId: config.id,
            sourceType: config.type,
            discoveredIds: {for (final item in discovered) item.id},
            skippedDirPrefixes: skippedPrefixes,
          );
        }
      } catch (e) {
        failedSources++;
        debugPrint('[Library] network refresh failed for ${config.name}: $e');
      }
    }
    await feedCtrl.reloadFromRepository();
    await _loadData(silent: true);
    if (mounted) {
      final l10n = AppLocalizations.of(context);
      if (failedSources == targets.length) {
        _showSnack(l10n.s.libNetRefreshFailed);
      } else {
        final removedNote =
            totalRemoved > 0 ? l10n.s.libScanRemovedNote('$totalRemoved') : '';
        final failNote = failedSources > 0
            ? l10n.s.libNetRefreshFailNote('$failedSources')
            : '';
        _showSnack(
          l10n.s.libNetRefreshed('$totalDiscovered', removedNote, failNote),
        );
      }
    }
  }

  Future<void> _openColdCleanupAssistant() async {
    final l10n = AppLocalizations.of(context);
    if (!ref.read(proEntitlementProvider).canUseCleanupAndDuplicates) {
      await showProFeatureDialog(
        context,
        featureName: l10n.s.libCleanupProName,
        description: l10n.s.libCleanupProDesc,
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
            if (mounted) {
              _showSnack(AppLocalizations.of(context).s.libCleanupCancelled);
            }
          } catch (e) {
            if (mounted) {
              _showSnack(AppLocalizations.of(context).s.libCleanupFailed('$e'));
            }
          }
        },
        confirmInParent: _iosLocal,
        onEmptyAllTrash: _emptyAllTrash,
      ),
    );
  }

  Future<void> _purgeIosVideos(List<MediaItem> items) async {
    // All local sources share PhotoKit. Submit their photo IDs together so
    // cancelling the system sheet also protects files from other sources.
    final l10n = AppLocalizations.of(context);
    if (items.isEmpty || items.any((item) => item.sourceType != MediaSourceType.local)) {
      throw StateError(l10n.s.libIosUnknownLocalSource);
    }
    final feed = ref.read(feedControllerProvider.notifier);
    final revision = ref.read(localLibraryRevisionProvider.notifier);
    final local = await ref.read(mediaSourceRegistryProvider).getOrCreate(
      SourceConfig(
        id: kDefaultDeviceMediaSourceId,
        name: l10n.s.defaultLocalSourceName,
        type: MediaSourceType.local,
        rootPath: kDefaultDeviceMediaRoot,
      ),
    );
    final removed = await local.deleteManyPermanently(items);
    if (removed.isNotEmpty) {
      await feed.deleteItemRecords(removed);
      revision.bump();
    }
    if (!mounted) return;
    setState(() {
      _selectedItemIds.clear();
      _selectionMode = false;
    });
    await _loadData(silent: true);
    if (!mounted) return;
    final count = items.where((item) => removed.contains(item.id))
        .map((item) => item.uri).toSet().length;
    final failed = items.map((item) => item.uri).toSet().length - count;
    final curL10n = AppLocalizations.of(context);
    _showSnack(
      failed == 0
          ? curL10n.s.libIosDeletedCount('$count')
          : curL10n.s.libIosDeletedPartial('$count', '$failed'),
    );
  }

  Future<void> _emptyIosTrash() async {
    if (_batchBusy) return;
    setState(() => _batchBusy = true);
    try {
      final items = await ref.read(mediaStatsRepositoryProvider).queryLibrary(
        sourceType: MediaSourceType.local, trashedOnly: true,
      );
      if (!mounted) return;
      if (items.isEmpty) {
        _showSnack(AppLocalizations.of(context).s.libLocalTrashEmpty);
        return;
      }
      final unique = deduplicateLocalMediaItems(items);
      final bytes = unique.fold<int>(0, (sum, item) => sum + item.sizeBytes);
      final hasPhotos = items.any((item) => item.uri.startsWith('phasset://'));
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) {
          final dL10n = AppLocalizations.of(ctx);
          return AlertDialog(
            title: Text(dL10n.s.libEmptyLocalTrashTitle),
            content: Text(
              hasPhotos
                  ? dL10n.s.libEmptyLocalTrashPhotosBody(
                      '${unique.length}',
                      _formatSize(bytes),
                    )
                  : dL10n.s.libEmptyLocalTrashBody(
                      '${unique.length}',
                      _formatSize(bytes),
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(dL10n.s.commonCancel),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(ctx).colorScheme.error,
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(dL10n.s.libConfirmEmptyBtn),
              ),
            ],
          );
        },
      );
      if (!mounted || confirmed != true) return;
      await _purgeIosVideos(items);
    } on MediaTrashCancelledException {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libEmptyTrashCancelled);
      }
    } catch (e) {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libEmptyTrashFailed('$e'));
      }
    } finally {
      if (mounted) setState(() => _batchBusy = false);
    }
  }

  Future<void> _emptyAllTrash() async {
    if (_iosLocal) return _emptyIosTrash();
    final repo = ref.read(mediaStatsRepositoryProvider);
    final registry = ref.read(mediaSourceRegistryProvider);
    var totalRemoved = 0;
    for (final cfg in _sources) {
      final src = await registry.getOrCreate(cfg);
      totalRemoved += await src.emptyTrash();
    }
    final trashed = await repo.queryLibrary(trashedOnly: true);
    // A network cleanup must never discard pending local iOS records.
    final trashedIds = [
      for (final item in trashed)
        if (kIsWeb || defaultTargetPlatform != TargetPlatform.iOS ||
            item.sourceType != MediaSourceType.local) item.id,
    ];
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
    if (mounted) {
      _showSnack(
        AppLocalizations.of(context).s.libEmptiedSwipeTrash('$totalRemoved'),
      );
    }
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
      if (mounted) {
        _showSnack(
          AppLocalizations.of(context).s.libRestoredItemSnack(item.title),
        );
      }
    } on MediaTrashCancelledException {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libRestoreCancelled);
      }
    } catch (e) {
      if (mounted) {
        _showSnack(AppLocalizations.of(context).s.libRestoreFailed('$e'));
      }
    }
  }

  Future<Uri?> _resolveThumbUri(MediaItem item) async {
    if (item.sourceType.isNetworkSource) {
      final prefs = ref.read(appPreferencesProvider);
      if (prefs.networkThumbnailPolicy == NetworkThumbnailPolicy.disabled) {
        return null;
      }
      final cache = ref.read(networkVideoCacheProvider);
      final downloadedUri = await cache.getDownloadedFileUri(item.id);
      if (downloadedUri != null) return downloadedUri;
      final cachedUri = await cache.getCachedFileUri(
        item.id,
        maxAge: prefs.networkCacheRetention.maxAge,
      );
      if (cachedUri != null) return cachedUri;
      if (prefs.networkThumbnailPolicy == NetworkThumbnailPolicy.cachedOnly) {
        return null;
      }
    }
    final cfg = _sources.where((s) => s.id == item.sourceId).firstOrNull;
    if (cfg == null) return Uri.tryParse(item.uri);
    final src = await ref.read(mediaSourceRegistryProvider).getOrCreate(cfg);
    return src.resolvePlayableUri(item);
  }

  Future<Uint8List?> _fetchRemoteSidecarThumbnail(MediaItem item) async {
    final prefs = ref.read(appPreferencesProvider);
    if (!prefs.preferRemoteSidecarThumbnails) return null;
    final raw = item.thumbnailPath;
    if (!isRemoteSidecarThumbPath(raw)) return null;
    final cfg = _sources.where((s) => s.id == item.sourceId).firstOrNull;
    if (cfg == null) return null;
    final src = await ref.read(mediaSourceRegistryProvider).getOrCreate(cfg);
    if (src is SidecarThumbnailReadable) {
      return (src as SidecarThumbnailReadable).readSidecarThumbnailBytes(
        decodeRemoteSidecarThumbPath(raw!),
      );
    }
    return null;
  }

  Future<void> _openAiSearchSheet() async {
    final l10n = AppLocalizations.of(context);
    if (!ref.read(proEntitlementProvider).canUseAiSuite) {
      await showProFeatureDialog(
        context,
        featureName: l10n.s.libAiSearchProName,
        description: l10n.s.libAiSearchProDesc,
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
    final l10n = AppLocalizations.of(context);
    _showSnack(l10n.s.libViewSwitchedSnack(next.localizedLabel(l10n)));
  }

  Future<void> _openBrowseModePicker(LibraryBrowseMode current) async {
    final chosen = await showModalBottomSheet<LibraryBrowseMode>(
      context: context,
      builder: (ctx) {
        final sL10n = AppLocalizations.of(ctx);
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  sL10n.s.libPickBrowseModeTitle,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              for (final mode in LibraryBrowseMode.values)
                ListTile(
                  leading: Icon(_iconForBrowseMode(mode)),
                  title: Text(mode.localizedLabel(sL10n)),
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
        );
      },
    );
    if (chosen != null) {
      _setBrowseMode(chosen);
    }
  }

  void _openQueueInFeed(List<MediaItem> queue, int index) {
    if (_filter == _LibraryFilter.trashed || queue.isEmpty) return;
    final clampedIndex = index.clamp(0, queue.length - 1);
    final tapped = queue[clampedIndex];
    if (tapped.sourceType.isNetworkSource) {
      unawaited(_openNetworkItemWithGuard(queue, clampedIndex, tapped));
      return;
    }
    unawaited(_openPlayerAndLocate(queue, clampedIndex));
  }

  Future<void> _openPlayerAndLocate(
    List<MediaItem> queue,
    int index,
  ) async {
    final exitedItem = await StandaloneVideoPlayerPage.open(
      context,
      items: queue,
      initialIndex: index,
    );
    if (!mounted) return;
    await _loadData(silent: true);
    if (!mounted || exitedItem == null) return;
    await _locateReturnedItem(exitedItem, queue: queue);
  }

  Future<void> _locateReturnedItem(
    MediaItem exitedItem, {
    required List<MediaItem> queue,
  }) async {
    await _waitForNextFrame();
    if (!mounted) return;

    final prefs = ref.read(appPreferencesProvider);
    final browseMode = widget.scope == LibraryScope.local
        ? prefs.localBrowseMode
        : prefs.networkBrowseMode;
    final isFolderMode = browseMode == LibraryBrowseMode.folder;

    List<MediaItem> currentVisibleVideos() => isFolderMode
        ? buildDirectorySlice(_items, _currentFolderPath).directFiles
        : _items;

    var visible = currentVisibleVideos();
    var targetIndex = visible.indexWhere((e) => e.id == exitedItem.id);

    if (targetIndex < 0 &&
        isFolderMode &&
        _items.any((e) => e.id == exitedItem.id)) {
      final targetFolder = extractItemFolderPath(exitedItem);
      if (targetFolder != _currentFolderPath) {
        _setFolderPath(targetFolder);
        await _waitForNextFrame();
        if (!mounted) return;
        visible = currentVisibleVideos();
        targetIndex = visible.indexWhere((e) => e.id == exitedItem.id);
      }
    }

    if (targetIndex < 0) {
      final fallback = _findNearestVisibleItem(exitedItem, queue, visible);
      if (fallback == null) return;
      targetIndex = visible.indexWhere((e) => e.id == fallback.id);
      if (targetIndex < 0) return;
    }

    final targetItem = visible[targetIndex];
    _highlightReturnedItem(targetItem.id);

    if (!_scrollCtrl.hasClients) return;
    final existingCtx = _itemLocateKey(browseMode, targetItem.id).currentContext;
    if (existingCtx != null && existingCtx.mounted) {
      if (_isContextComfortablyVisible(existingCtx)) {
        return;
      }
      await Scrollable.ensureVisible(
        existingCtx,
        alignment: 0.28,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      );
      return;
    }

    final maxExtent = _scrollCtrl.position.maxScrollExtent;
    if (maxExtent <= 0) return;

    var baseOffset = 0.0;
    final anchorRo = _videoSliverAnchorKey.currentContext?.findRenderObject();
    if (anchorRo is RenderSliver) {
      baseOffset = anchorRo.constraints.precedingScrollExtent;
    }

    final relativeY = _estimateVideoSliverItemOffset(
      browseMode: browseMode,
      isFolderMode: isFolderMode,
      visible: visible,
      targetIndex: targetIndex,
    );
    final viewport = _scrollCtrl.position.viewportDimension;
    final initialOffset = (baseOffset + relativeY - viewport * 0.28)
        .clamp(0.0, maxExtent);
    _scrollCtrl.jumpTo(initialOffset);
    await _waitForNextFrame();
    if (!mounted || !_scrollCtrl.hasClients) return;

    for (var attempt = 0; attempt < 3; attempt++) {
      final ctx = _itemLocateKey(browseMode, targetItem.id).currentContext;
      if (ctx != null && ctx.mounted) {
        await Scrollable.ensureVisible(
          ctx,
          alignment: 0.28,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
        );
        return;
      }
      final mountedIdx = _findNearestMountedIndex(browseMode, visible);
      if (mountedIdx == null) break;
      final approxStride = browseMode == LibraryBrowseMode.list ? 86.0 : 180.0;
      final stepDelta = (targetIndex - mountedIdx) * approxStride;
      if (stepDelta.abs() < 1.0) break;
      final curPos = _scrollCtrl.position;
      final nextOffset = (_scrollCtrl.offset + stepDelta)
          .clamp(0.0, curPos.maxScrollExtent);
      if ((nextOffset - _scrollCtrl.offset).abs() < 2.0) break;
      _scrollCtrl.jumpTo(nextOffset);
      await _waitForNextFrame();
      if (!mounted || !_scrollCtrl.hasClients) return;
    }
  }

  MediaItem? _findNearestVisibleItem(
    MediaItem exitedItem,
    List<MediaItem> queue,
    List<MediaItem> visible,
  ) {
    if (visible.isEmpty || queue.isEmpty) return null;
    final visibleById = {for (final item in visible) item.id: item};
    final exitedQueueIdx = queue.indexWhere((e) => e.id == exitedItem.id);
    final center = exitedQueueIdx >= 0 ? exitedQueueIdx : 0;
    for (var delta = 1; delta < queue.length; delta++) {
      final next = center + delta;
      if (next < queue.length) {
        final match = visibleById[queue[next].id];
        if (match != null) return match;
      }
      final prev = center - delta;
      if (prev >= 0) {
        final match = visibleById[queue[prev].id];
        if (match != null) return match;
      }
    }
    return null;
  }

  int? _findNearestMountedIndex(
    LibraryBrowseMode browseMode,
    List<MediaItem> visible,
  ) {
    for (var i = 0; i < visible.length; i++) {
      final ctx = _itemLocateKey(browseMode, visible[i].id).currentContext;
      if (ctx != null && ctx.mounted) {
        return i;
      }
    }
    return null;
  }

  bool _isContextComfortablyVisible(BuildContext targetContext) {
    if (!_scrollCtrl.hasClients) return false;
    final ro = targetContext.findRenderObject();
    if (ro == null || !ro.attached) return false;
    final viewport = RenderAbstractViewport.of(ro);
    final cur = _scrollCtrl.offset;
    final revealTop = viewport.getOffsetToReveal(ro, 0.0).offset;
    final revealBottom = viewport.getOffsetToReveal(ro, 1.0).offset;
    if (cur <= 0.0 && revealBottom <= 0.0) {
      return true;
    }
    return cur <= revealTop - 56.0 && cur >= revealBottom + 16.0;
  }

  double _estimateVideoSliverItemOffset({
    required LibraryBrowseMode browseMode,
    required bool isFolderMode,
    required List<MediaItem> visible,
    required int targetIndex,
  }) {
    if (targetIndex <= 0) return 0.0;
    if (browseMode == LibraryBrowseMode.list) {
      var offset = 0.0;
      for (var i = 0; i < targetIndex && i < visible.length; i++) {
        final item = visible[i];
        final baseRow = item.title.length > 20 ? 96.0 : 77.0;
        final tagsExtra = item.tags.isNotEmpty ? 18.0 : 0.0;
        offset += baseRow + tagsExtra + 1.0;
      }
      return offset;
    }
    final width = _lastViewportWidth > 0 ? _lastViewportWidth : 360.0;
    final spacing = browseMode == LibraryBrowseMode.grid3 ? 8.0 : 10.0;
    final aspectRatio = browseMode == LibraryBrowseMode.grid3 ? 0.68 : 0.72;
    final colCount = browseMode == LibraryBrowseMode.grid3
        ? 3
        : math.max(1, _lastCols);
    final tileWidth = math.max(
      1.0,
      (width - 24.0 - spacing * (colCount - 1)) / colCount,
    );
    final tileHeight = tileWidth / aspectRatio;
    final topPad = isFolderMode ? 10.0 : 8.0;
    final row = targetIndex ~/ colCount;
    return topPad + row * (tileHeight + spacing);
  }

  Future<void> _openNetworkItemWithGuard(
    List<MediaItem> queue,
    int index,
    MediaItem tapped,
  ) async {
    final cached = await _isNetworkItemLocallyCached(tapped);
    if (!mounted) return;
    if (!cached) {
      final cfg = _sources.where((s) => s.id == tapped.sourceId).firstOrNull;
      if (cfg != null) {
        final error = await ref
            .read(mediaSourceRegistryProvider)
            .checkSourceReachable(cfg);
        if (!mounted) return;
        if (error != null) {
          setState(() {
            _unreachableSources[cfg.id] = error;
            _offlineBannerDismissed = false;
          });
          _showSnack(error, duration: const Duration(seconds: 4));
          return;
        }
        setState(() => _unreachableSources.remove(cfg.id));
      }
    }
    await _openPlayerAndLocate(queue, index);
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

  String _sortLabel(LibrarySort sort, AppLocalizations l10n) {
    switch (sort) {
      case LibrarySort.newestAdded:
        return l10n.s.libSortNewestShort;
      case LibrarySort.oldestAdded:
        return l10n.s.libSortOldestShort;
      case LibrarySort.nameAsc:
        return l10n.s.libSortNameAscShort;
      case LibrarySort.nameDesc:
        return l10n.s.libSortNameDescShort;
      case LibrarySort.sizeDesc:
        return l10n.s.libSortSizeDescShort;
      case LibrarySort.sizeAsc:
        return l10n.s.libSortSizeAscShort;
      case LibrarySort.durationDesc:
        return l10n.s.libSortDurationDescShort;
      case LibrarySort.durationAsc:
        return l10n.s.libSortDurationAscShort;
      case LibrarySort.lastPlayedDesc:
        return l10n.s.libSortLastPlayed;
      case LibrarySort.playCountDesc:
        return l10n.s.libSortPlayCountDescShort;
      case LibrarySort.playCountAsc:
        return l10n.s.libSortPlayCountAscShort;
      case LibrarySort.coldLargeFirst:
        return l10n.s.libSortColdLargeShort;
    }
  }

  int _columnsForWidth(double width) {
    if (width >= ResponsiveLayout.desktopBreakpoint) return 5;
    if (width >= 800) return 4;
    if (width >= ResponsiveLayout.tabletBreakpoint) return 3;
    return 2;
  }

  String _emptyMessage(AppLocalizations l10n) {
    if (_filter == _LibraryFilter.trashed) {
      return _iosLocal
          ? l10n.s.libEmptyTrashIos
          : l10n.s.libEmptyTrashSwipe;
    }
    if (_filter == _LibraryFilter.unwatched) {
      return l10n.s.libEmptyUnwatched;
    }
    if (_filter == _LibraryFilter.disliked) {
      return l10n.s.libEmptyDisliked;
    }
    if (_filter == _LibraryFilter.cached) {
      return l10n.s.libEmptyCached;
    }
    if (_sizeFilter.isActive) {
      return l10n.s.libEmptySizeFilter(_sizeFilter.formatShortLabel(l10n));
    }
    if (_selectedTags.isNotEmpty || _selectedCategoryIds.isNotEmpty) {
      return l10n.s.libEmptyTagFilter;
    }
    if (widget.scope == LibraryScope.network) {
      return l10n.s.libEmptyNetwork;
    }
    return l10n.s.libEmptyLocal;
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
                        Expanded(
                          child: Text(
                            l10n.s.libTagFilterSheetTitle,
                            style: const TextStyle(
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
                          label: Text(l10n.s.libManageCatsBtn),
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
                          hintText: l10n.s.libSearchCatOrTagHint,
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
                                              catSelected
                                                  ? l10n.s.libCatGroupSelected
                                                  : l10n.s.libFilterWholeCat,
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
                                          '${l10n.s.libTagUngrouped} (${ungrouped.length})',
                                          style: const TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      FilterChip(
                                        label: Text(
                                          ungroupedSelected
                                              ? l10n.s.libCatGroupSelected
                                              : l10n.s.libFilterWholeCat,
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

    return InkWell(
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
                  ? l10n.s.libCatTagFilterChip
                  : l10n.s.libCatTagFilterChipCount('$filterCount'),
              style: TextStyle(
                fontSize: 12,
                fontWeight: hasAnyFilter ? FontWeight.w600 : FontWeight.w400,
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
    );
  }

  List<({LibrarySort value, String label})> _sortOptions(
    AppLocalizations l10n,
  ) =>
      [
        (value: LibrarySort.newestAdded, label: l10n.s.libSortNewestOpt),
        (value: LibrarySort.oldestAdded, label: l10n.s.libSortOldestOpt),
        (value: LibrarySort.lastPlayedDesc, label: l10n.s.libSortLastPlayed),
        (value: LibrarySort.sizeDesc, label: l10n.s.libSortSizeDescOpt),
        (value: LibrarySort.sizeAsc, label: l10n.s.libSortSizeAscOpt),
        (value: LibrarySort.nameAsc, label: l10n.s.libSortNameAscOpt),
        (value: LibrarySort.nameDesc, label: l10n.s.libSortNameDescOpt),
        (value: LibrarySort.durationDesc, label: l10n.s.libSortDurationDescOpt),
        (value: LibrarySort.durationAsc, label: l10n.s.libSortDurationAscOpt),
        (value: LibrarySort.playCountDesc, label: l10n.s.libSortPlayCountDescOpt),
        (value: LibrarySort.playCountAsc, label: l10n.s.libSortPlayCountAscOpt),
        (value: LibrarySort.coldLargeFirst, label: l10n.s.libSortColdLargeOpt),
      ];

  Future<void> _openSortPopover(
    BuildContext buttonContext,
    AppThemeTokens tokens,
  ) async {
    final l10n = AppLocalizations.of(context);
    final sortOptions = _sortOptions(l10n);
    final box = buttonContext.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final overlayBox =
        Overlay.of(context).context.findRenderObject() as RenderBox?;
    final screenSize = overlayBox?.size ?? MediaQuery.sizeOf(context);
    final topLeft = box.localToGlobal(Offset.zero, ancestor: overlayBox);
    final buttonRect = topLeft & box.size;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = Theme.of(context).colorScheme.primary;
    final maxHeight = (screenSize.height * 0.40).clamp(220.0, 320.0);
    const menuWidth = 228.0;
    final left = buttonRect.left.clamp(
      12.0,
      (screenSize.width - menuWidth - 12.0).clamp(12.0, screenSize.width),
    );
    final top = (buttonRect.bottom + 6).clamp(
      12.0,
      (screenSize.height - maxHeight - 16.0).clamp(12.0, screenSize.height),
    );

    final selected = await showGeneralDialog<LibrarySort>(
      context: context,
      barrierDismissible: true,
      barrierLabel: l10n.s.libCloseSortMenu,
      barrierColor: Colors.black.withValues(alpha: isDark ? 0.24 : 0.12),
      transitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (dialogCtx, _, _) {
        return Stack(
          children: [
            Positioned(
              left: left,
              top: top,
              width: menuWidth,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: maxHeight),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
                    child: Material(
                      color: tokens.cardBackground.withValues(
                        alpha: isDark ? 0.62 : 0.72,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.14)
                                : Colors.black.withValues(alpha: 0.08),
                            width: 0.8,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.28),
                              blurRadius: 24,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Scrollbar(
                          thumbVisibility: true,
                          radius: const Radius.circular(8),
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            itemCount: sortOptions.length,
                            itemBuilder: (_, idx) {
                              final option = sortOptions[idx];
                              final isSelected = _sort == option.value;
                              return InkWell(
                                onTap: () =>
                                    Navigator.of(dialogCtx).pop(option.value),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 11,
                                  ),
                                  color: isSelected
                                      ? accent.withValues(alpha: 0.16)
                                      : Colors.transparent,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          option.label,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: isSelected
                                                ? FontWeight.w600
                                                : FontWeight.w400,
                                            color: isSelected
                                                ? accent
                                                : Theme.of(dialogCtx)
                                                    .colorScheme
                                                    .onSurface,
                                          ),
                                        ),
                                      ),
                                      if (isSelected)
                                        Icon(
                                          Icons.check_rounded,
                                          size: 16,
                                          color: accent,
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
      transitionBuilder: (_, animation, _, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            alignment: Alignment.topLeft,
            scale: Tween<double>(begin: 0.94, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    );

    if (selected != null && selected != _sort && mounted) {
      _sort = selected;
      await _loadData();
    }
  }

  Widget _buildNetworkOfflineBanner(
    BuildContext context,
    AppLocalizations l10n,
    AppThemeTokens tokens,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final offlineCount = _unreachableSources.length;
    final firstMsg = _unreachableSources.values.first;
    final summary = offlineCount > 1
        ? l10n.s.libOfflineBannerSummaryMulti(firstMsg, '$offlineCount')
        : firstMsg;
    return Container(
      key: const Key('library_network_offline_banner'),
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.errorContainer.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: scheme.error.withValues(alpha: 0.32),
          width: 0.8,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.wifi_off_rounded,
            size: 18,
            color: scheme.error,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l10n.s.libOfflineBannerBody(summary),
              style: TextStyle(
                fontSize: 12,
                height: 1.35,
                color: scheme.onSurface,
              ),
            ),
          ),
          TextButton(
            onPressed: _checkingNetworkSources
                ? null
                : () => _checkNetworkSourcesReachability(
                      _sources,
                      showSnackOnFailure: true,
                    ),
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            child: Text(
              _checkingNetworkSources
                  ? l10n.s.libCheckingSourcesBtn
                  : l10n.s.commonRetry,
            ),
          ),
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => setState(() => _offlineBannerDismissed = true),
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Icon(
                Icons.close_rounded,
                size: 16,
                color: tokens.mutedText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSizeFilterButton(
    BuildContext context,
    AppLocalizations l10n,
    AppThemeTokens tokens,
  ) {
    final accent = Theme.of(context).colorScheme.primary;
    final active = _sizeFilter.isActive;
    return InkWell(
      key: const Key('library_size_filter_button'),
      borderRadius: BorderRadius.circular(14),
      onTap: () async {
        final next = await showFileSizeFilterSheet(
          context: context,
          initialFilter: _sizeFilter,
          candidateSizes: _candidateSizesBeforeSizeFilter,
        );
        if (!mounted || next == null || next == _sizeFilter) return;
        setState(() => _sizeFilter = next);
        await _loadData();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: active
              ? accent.withValues(alpha: 0.18)
              : tokens.secondaryFill.withValues(alpha: 0.72),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.sd_storage_outlined,
              size: 14,
              color: active ? accent : tokens.mutedText,
            ),
            const SizedBox(width: 3),
            Text(
              _sizeFilter.formatShortLabel(l10n),
              style: TextStyle(
                fontSize: 12,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                color: active ? accent : tokens.mutedText,
              ),
            ),
            Icon(
              Icons.arrow_drop_down_rounded,
              size: 16,
              color: active ? accent : tokens.mutedText,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortRow(
    BuildContext context,
    AppLocalizations l10n,
    AppThemeTokens tokens, {
    bool showTagsButton = false,
  }) {
    final hasAnyFilter = _selectedTags.isNotEmpty ||
        _selectedCategoryIds.isNotEmpty ||
        _sizeFilter.isActive;

    return SizedBox(
      key: const Key('library_tag_filter_row'),
      width: double.infinity,
      height: 38,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
              Builder(
                builder: (btnCtx) => Tooltip(
                  message: l10n.s.libSortModeTooltip,
                  child: InkWell(
                    key: const Key('library_sort_menu_button'),
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => _openSortPopover(btnCtx, tokens),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: tokens.secondaryFill.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.sort_rounded,
                            size: 15,
                            color: tokens.mutedText,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _sortLabel(_sort, l10n),
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  color: tokens.mutedText,
                                ),
                          ),
                          Icon(
                            Icons.arrow_drop_down_rounded,
                            size: 16,
                            color: tokens.mutedText,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (showTagsButton) ...[
                const SizedBox(width: 8),
                _buildTagFilterRow(context, l10n, tokens),
              ],
              const SizedBox(width: 8),
              _buildSizeFilterButton(context, l10n, tokens),
              if (hasAnyFilter) ...[
                const SizedBox(width: 8),
                Tooltip(
                  message: l10n.clearTagFilter,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      _selectedTags.clear();
                      _selectedCategoryIds.clear();
                      _tagMatchMode = TagMatchMode.any;
                      _sizeFilter = FileSizeFilter.none;
                      _loadData();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: tokens.secondaryFill.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.close_rounded,
                            size: 13,
                            color: tokens.mutedText,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            l10n.s.libClearFiltersBtn,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: tokens.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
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
    final selected = _selectedItems;
    final selectedCount = selected.length;
    final canMove = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS &&
        widget.scope == LibraryScope.local && _filter != _LibraryFilter.trashed && selected.isNotEmpty;
    final toPrivate = canMove && selected.every((e) => e.uri.startsWith('phasset://'));
    final toPhotos = canMove && selected.every((e) => e.uri.contains('/PrivateMedia/私密相册/'));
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
                  if (toPrivate || toPhotos)
                    TextButton(
                      onPressed: _movingVideos || _batchBusy ? null :
                          () => _moveIosVideos(selected, restore: toPhotos),
                      child: Text(
                        toPhotos
                            ? l10n.s.libRestoreToPhotosBtn
                            : l10n.s.libLockHideShort,
                      ),
                    ),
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
              const SizedBox(height: 4),
              Divider(height: 1, thickness: 0.5, color: tokens.hairlineSeparator),
              const SizedBox(height: 4),
              Row(
                children: [
                  if (_filter == _LibraryFilter.disliked)
                    Expanded(
                      child: _BatchBarAction(
                        icon: Icons.thumb_up_alt_outlined,
                        label: l10n.restoreInterested,
                        enabled: hasSelection,
                        onTap: _batchRestoreInterested,
                      ),
                    )
                  else if (_filter == _LibraryFilter.trashed)
                    Expanded(
                      child: _BatchBarAction(
                        icon: Icons.restore_rounded,
                        label: l10n.s.libRestoreBtn,
                        enabled: hasSelection,
                        onTap: _batchRestoreTrashed,
                      ),
                    )
                  else if (widget.scope == LibraryScope.local &&
                      _filter != _LibraryFilter.trashed)
                    Expanded(
                      child: _BatchBarAction(
                        key: const Key('library_batch_upload_nas_button'),
                        icon: Icons.cloud_upload_outlined,
                        label: l10n.s.nasUploadActionLabel,
                        enabled: hasSelection,
                        showProBadge:
                            !ref.watch(proEntitlementProvider).canUploadToNas,
                        onTap: _batchUploadSelectedToNas,
                      ),
                    )
                  else if (widget.scope == LibraryScope.network &&
                      _filter == _LibraryFilter.cached)
                    Expanded(
                      child: _BatchBarAction(
                        key: const Key('library_batch_clear_cache_button'),
                        icon: Icons.cleaning_services_outlined,
                        label: l10n.s.libBatchClearCacheBtn,
                        enabled: hasSelection,
                        onTap: _batchClearCachedSelected,
                      ),
                    )
                  else if (widget.scope == LibraryScope.network)
                    Expanded(
                      child: _BatchBarAction(
                        key: const Key('library_batch_cache_button'),
                        icon: Icons.cloud_download_outlined,
                        label: l10n.s.libBatchCacheSelectedBtn,
                        enabled: hasSelection,
                        onTap: _batchCacheSelected,
                      ),
                    ),
                  if (_filter != _LibraryFilter.trashed &&
                      _filter != _LibraryFilter.disliked)
                    Expanded(
                      child: _BatchBarAction(
                        key: const Key('library_batch_move_folder_button'),
                        icon: Icons.drive_file_move_outlined,
                        label: l10n.s.libBatchMoveBtn,
                        enabled: hasSelection,
                        onTap: _batchMoveSelectedToFolder,
                      ),
                    ),
                  if (_filter != _LibraryFilter.trashed)
                    Expanded(
                      child: _BatchBarAction(
                        key: const Key('library_batch_ai_enrich_button'),
                        icon: Icons.auto_awesome_outlined,
                        label: l10n.s.libBatchAiEnrichBtn,
                        enabled: hasSelection,
                        onTap: _batchEnrichSelected,
                      ),
                    ),
                  Expanded(
                    child: _BatchBarAction(
                      icon: _filter == _LibraryFilter.trashed
                          ? Icons.delete_forever_rounded
                          : Icons.delete_outline_rounded,
                      label: _batchBusy
                          ? '...'
                          : '${l10n.deleteSelected}${selectedCount > 0 ? ' ($selectedCount)' : ''}',
                      enabled: hasSelection,
                      color: scheme.error,
                      destructive: true,
                      onTap: _batchDeleteSelected,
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
    } else {
      ref.listen<int>(networkLibraryRevisionProvider, (_, _) {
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
    final showOfflineBanner = widget.scope == LibraryScope.network &&
        _unreachableSources.isNotEmpty &&
        !_offlineBannerDismissed;
    final bottomHeight = 44.0 +
        38.0 +
        (_sources.isNotEmpty ? 38.0 : 0.0);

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
      bottomNavigationBar: _movingVideos
          ? SafeArea(
              child: ListTile(
                leading: const CircularProgressIndicator(),
                title: Text(l10n.s.libIosMovingBanner),
              ),
            )
          : _selectionMode
              ? _buildBatchActionBar(context, l10n, tokens)
              : null,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final cols = _columnsForWidth(constraints.maxWidth);
          _lastViewportWidth = constraints.maxWidth;
          _lastCols = cols;
          return RefreshIndicator(
            key: const Key('library_refresh_indicator'),
            onRefresh: _handlePullToRefresh,
            child: CustomScrollView(
              controller: _scrollCtrl,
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
                          tooltip: l10n.s.libBrowseModeTooltip(
                            browseMode.localizedLabel(l10n),
                          ),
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
                                hintText: l10n.s.libSearchVideosHint,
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
                              tooltip: l10n.s.libClearSearchTooltip,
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
                              child: Text(
                                l10n.s.commonCancel,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          InkWell(
                            key: const Key('library_ai_search_button'),
                            borderRadius: BorderRadius.circular(14),
                            onTap: _openAiSearchSheet,
                            child: Container(
                              margin: const EdgeInsetsDirectional.only(end: 5),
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
                          tooltip: l10n.s.libMoreActionsTooltip,
                          icon: ValueListenableBuilder<
                              List<NetworkCacheTaskInfo>>(
                            valueListenable: ref
                                .read(networkVideoCacheProvider)
                                .tasksNotifier,
                            builder: (ctx, tasks, _) {
                              return ValueListenableBuilder<
                                  List<NasUploadTaskInfo>>(
                                valueListenable: ref
                                    .read(nasUploadManagerProvider)
                                    .tasksNotifier,
                                builder: (ctx2, uploadTasks, _) {
                                  final activeCount =
                                      tasks.where((t) => t.isActive).length +
                                          uploadTasks
                                              .where((t) => t.isActive)
                                              .length;
                                  return Badge(
                                    isLabelVisible: activeCount > 0,
                                    label: Text('$activeCount'),
                                    child: const Icon(Icons.more_horiz_rounded),
                                  );
                                },
                              );
                            },
                          ),
                          onSelected: (action) async {
                            switch (action) {
                              case 'add_source':
                                await _addSource();
                                break;
                              case 'upload_local_to_nas':
                                await _pickLocalVideosAndUploadToCurrentNas();
                                break;
                              case 'import_legacy':
                                await _importLegacyVideos();
                                break;
                              case 'scan_local':
                                final count = await ref
                                    .read(feedControllerProvider.notifier)
                                    .scanDefaultLocalMedia(force: true);
                                await ref
                                    .read(feedControllerProvider.notifier)
                                    .reloadFromRepository();
                                await _loadData();
                                if (mounted && context.mounted) {
                                  _showSnack(
                                    AppLocalizations.of(context)
                                        .s
                                        .libScanAllLocalDone('$count'),
                                  );
                                }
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
                                      ? l10n.s.libAddNetworkResource
                                      : l10n.s.libAddLocalDir,
                                ),
                              ),
                            ),
                            if (widget.scope == LibraryScope.network &&
                                _sources.any(
                                  (s) => isWritableNasSourceType(s.type),
                                ))
                              PopupMenuItem(
                                key: const Key('network_menu_upload_local'),
                                value: 'upload_local_to_nas',
                                child: ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  leading:
                                      const Icon(Icons.cloud_upload_outlined),
                                  title: Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          l10n.s.nasUploadPickLocalBtn,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      if (!ref
                                          .read(proEntitlementProvider)
                                          .canUploadToNas) ...[
                                        const SizedBox(width: 6),
                                        const ProBadge(),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            if (_legacyVideos)
                              PopupMenuItem(
                                value: 'import_legacy',
                                child: Text(l10n.s.libMigrateLegacyMenu),
                              ),
                            if (widget.scope == LibraryScope.local)
                              PopupMenuItem(
                                value: 'scan_local',
                                child: ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  leading: const Icon(Icons.perm_media_outlined),
                                  title: Text(l10n.s.libScanAllLocalMenu),
                                ),
                              ),
                            PopupMenuItem(
                              value: 'cache_tasks',
                              child: ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading:
                                    const Icon(Icons.cloud_download_outlined),
                                title: Text(l10n.s.libCacheTasksMenu),
                              ),
                            ),
                            PopupMenuItem(
                              value: 'cold_cleanup',
                              child: ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading:
                                    const Icon(Icons.cleaning_services_outlined),
                                title: Text(l10n.s.libCleanupAssistantTitle),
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
                                padding: const EdgeInsetsDirectional.only(end: 6),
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
                                  padding:
                                      const EdgeInsetsDirectional.only(end: 6),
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
                                        Icons.settings_outlined,
                                        size: 15,
                                      ),
                                      deleteButtonTooltipMessage:
                                          l10n.s.libManageSourceTooltip,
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
                                        label: l10n.s.libFilterUnwatched,
                                        selected:
                                            _filter == _LibraryFilter.unwatched,
                                        onTap: () {
                                          _filter = _LibraryFilter.unwatched;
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
                                          label: l10n.s.libFilterCached,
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
                              if (_iosLocal && _filter == _LibraryFilter.trashed && !_selectionMode)
                                IconButton(
                                  tooltip: l10n.s.libEmptyLocalTrashTooltip,
                                  icon: const Icon(Icons.delete_forever_outlined),
                                  onPressed: _batchBusy ? null : _emptyIosTrash,
                                ),
                            ],
                          ),
                        ),
                      ),
                      _buildSortRow(
                        context,
                        l10n,
                        tokens,
                        showTagsButton: hasTagsBar,
                      ),
                    ],
                  ),
                ),
              ),
              if (_networkScanProgress != null)
                SliverToBoxAdapter(
                  child: Container(
                    key: const Key('library_webdav_scan_progress_banner'),
                    margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: tokens.cardBackground,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: tokens.hairlineSeparator,
                        width: 0.7,
                      ),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _networkScanProgress!.protocolLabel == 'WebDAV'
                                ? l10n.s.libScanProgressWebDav(
                                    '${_networkScanProgress!.scannedDirs}',
                                    '${_networkScanProgress!.discoveredVideos}',
                                    '${_networkScanProgress!.concurrency}',
                                  )
                                : l10n.s.libScanProgressOther(
                                    _networkScanProgress!.protocolLabel,
                                    '${_networkScanProgress!.scannedDirs}',
                                    '${_networkScanProgress!.discoveredVideos}',
                                    _networkScanProgress!.skippedDirs > 0
                                        ? l10n.s.libScanProgressSkippedSuffix(
                                            '${_networkScanProgress!.skippedDirs}',
                                          )
                                        : '',
                                  ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: tokens.mutedText,
                            ),
                          ),
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                            ),
                          ),
                          onPressed: () =>
                              setState(() => _cancelNetworkScan = true),
                          child: Text(l10n.s.libStopBtn),
                        ),
                      ],
                    ),
                  ),
                ),
              if (showOfflineBanner)
                SliverToBoxAdapter(
                  child: _buildNetworkOfflineBanner(context, l10n, tokens),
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
                            _emptyMessage(l10n),
                            textAlign: TextAlign.center,
                          ),
                          if (widget.scope == LibraryScope.network &&
                              _sources.isEmpty) ...[
                            const SizedBox(height: 16),
                            FilledButton.icon(
                              onPressed: _addSource,
                              icon: const Icon(Icons.add_rounded),
                              label: Text(l10n.s.libAddNetworkSourceBtn),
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
                          Text(l10n.s.libCurrentFolderEmpty),
                          if (_currentFolderPath.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: () => _setFolderPath(''),
                              icon: const Icon(Icons.home_outlined, size: 18),
                              label: Text(l10n.s.libBackToRootBtn),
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
                            (prefs.isFolderHidden(folderAbsPath) ||
                                (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS &&
                                folderAbsPath.contains('/Library/Application Support/PrivateMedia/')));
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
                          showUploadToNasProBadge: isLocalScope &&
                              !ref.watch(proEntitlementProvider).canUploadToNas,
                          onUploadToNas: isLocalScope
                              ? () => _uploadLocalFolderToNas(folder)
                              : null,
                          onToggleHideFromGallery: isLocalScope
                              ? () {
                                  if (!canUseFolderLock && !isHidden) {
                                    showProFeatureDialog(
                                      context,
                                      featureName: l10n.s.libFolderLockProName,
                                      description: l10n.s.libFolderLockProDesc,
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
                  if (slice.directFiles.isNotEmpty) ...[
                    SliverToBoxAdapter(
                      key: _videoSliverAnchorKey,
                      child: const SizedBox.shrink(),
                    ),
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
                            final isHighlighted =
                                _highlightedItemId == item.id;
                            return _MediaCard(
                              key: _itemLocateKey(browseMode, item.id),
                              item: item,
                              formattedSize: _formatSize(item.sizeBytes),
                              resolveUri: () => _resolveThumbUri(item),
                              fetchSidecarBytes: () =>
                                  _fetchRemoteSidecarThumbnail(item),
                              selectionMode: _selectionMode,
                              selected: isSelected,
                              highlighted: isHighlighted,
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
                ],
              ] else if (browseMode == LibraryBrowseMode.list) ...[
                SliverToBoxAdapter(
                  key: _videoSliverAnchorKey,
                  child: const SizedBox.shrink(),
                ),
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
                    final isHighlighted = _highlightedItemId == item.id;
                    return _MediaListTile(
                      key: _itemLocateKey(browseMode, item.id),
                      item: item,
                      formattedSize: _formatSize(item.sizeBytes),
                      resolveUri: () => _resolveThumbUri(item),
                      fetchSidecarBytes: () =>
                          _fetchRemoteSidecarThumbnail(item),
                      selectionMode: _selectionMode,
                      selected: isSelected,
                      highlighted: isHighlighted,
                      onTap: _selectionMode
                          ? () => _toggleItemSelection(item)
                          : () => _openInFeed(index),
                      onLongPress: () => _selectionMode
                          ? _toggleItemSelection(item)
                          : _enterSelectionWith(item),
                    );
                  },
                ),
              ] else ...[
                SliverToBoxAdapter(
                  key: _videoSliverAnchorKey,
                  child: const SizedBox.shrink(),
                ),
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
                        final isHighlighted = _highlightedItemId == item.id;
                        return _MediaCard(
                          key: _itemLocateKey(browseMode, item.id),
                          item: item,
                          formattedSize: _formatSize(item.sizeBytes),
                          resolveUri: () => _resolveThumbUri(item),
                          fetchSidecarBytes: () =>
                              _fetchRemoteSidecarThumbnail(item),
                          selectionMode: _selectionMode,
                          selected: isSelected,
                          highlighted: isHighlighted,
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
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.paddingOf(context).bottom + 20,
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

class _SourceSpeedTestDialog extends StatefulWidget {
  const _SourceSpeedTestDialog({
    required this.config,
    required this.sampleItem,
    required this.runTest,
  });

  final SourceConfig config;
  final MediaItem? sampleItem;
  final Future<NetworkSpeedTestResult> Function() runTest;

  @override
  State<_SourceSpeedTestDialog> createState() => _SourceSpeedTestDialogState();
}

class _SourceSpeedTestDialogState extends State<_SourceSpeedTestDialog> {
  bool _testing = true;
  NetworkSpeedTestResult? _result;

  @override
  void initState() {
    super.initState();
    _execute();
  }

  Future<void> _execute() async {
    setState(() {
      _testing = true;
      _result = null;
    });
    final res = await widget.runTest();
    if (!mounted) return;
    setState(() {
      _testing = false;
      _result = res;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final res = _result;
    return AlertDialog(
      title: Row(
        children: [
          Icon(Icons.speed_rounded, color: scheme.primary, size: 22),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l10n.s.libSpeedTestTitle(widget.config.name),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300),
        child: SingleChildScrollView(
          child: _testing
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 14),
                      Text(l10n.s.libSpeedTestRunning),
                    ],
                  ),
                )
              : res == null
                  ? const SizedBox.shrink()
                  : res.ok
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.s.libSpeedTestLatency('${res.latencyMs}'),
                              style: const TextStyle(fontSize: 15),
                            ),
                          const SizedBox(height: 8),
                          if (res.throughputMBps != null) ...[
                            Text(
                              l10n.s.libSpeedTestReadSpeed(
                                res.throughputMBps!.toStringAsFixed(1),
                                (res.throughputMBps! * 8).toStringAsFixed(0),
                              ),
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: scheme.primary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              l10n.s.libSpeedTestSample(
                                (res.sampledBytes / (1024 * 1024))
                                    .toStringAsFixed(1),
                                (res.elapsedMs / 1000).toStringAsFixed(2),
                              ),
                              style: TextStyle(
                                fontSize: 12.5,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 10),
                          ] else ...[
                            Text(
                              widget.sampleItem == null
                                  ? l10n.s.libSpeedTestNoVideos
                                  : l10n.s.libSpeedTestNoSample,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                          Text(
                            l10n.s.libSpeedTestQuality(
                              res.localizedQualityLabel(l10n),
                            ),
                            style: const TextStyle(fontSize: 13.5),
                          ),
                        ],
                      )
                    : Text(
                        res.error ?? l10n.s.libSpeedTestFailed,
                        style: TextStyle(color: scheme.error),
                      ),
        ),
      ),
      actions: [
        if (!_testing)
          TextButton(
            onPressed: _execute,
            child: Text(l10n.s.libSpeedTestRetestBtn),
          ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.s.commonClose),
        ),
      ],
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
    this.fetchSidecarBytes,
    required this.onTap,
    this.onLongPress,
    this.selectionMode = false,
    this.selected = false,
    this.highlighted = false,
    this.onRestore,
  });

  final MediaItem item;
  final String formattedSize;
  final Future<Uri?> Function() resolveUri;
  final RemoteSidecarBytesFetcher? fetchSidecarBytes;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final bool selectionMode;
  final bool selected;
  final bool highlighted;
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
    } else if (_thumbPath == null) {
      unawaited(_refreshCachedThumbnailIfPresent());
    }
  }

  Future<void> _refreshCachedThumbnailIfPresent() async {
    final cached = await _thumbnailService.getCachedPath(widget.item.id);
    if (cached != null && mounted && _thumbPath == null) {
      setState(() => _thumbPath = cached);
    }
  }

  @override
  void dispose() {
    _thumbnailService.cancelPending(widget.item.id);
    super.dispose();
  }

  Future<void> _loadThumbnail() async {
    final preset = widget.item.thumbnailPath;
    if (preset != null &&
        preset.isNotEmpty &&
        !isRemoteSidecarThumbPath(preset)) {
      if (mounted) setState(() => _thumbPath = preset);
      return;
    }
    final cached = await _thumbnailService.getCachedPath(widget.item.id);
    if (cached != null) {
      if (mounted) setState(() => _thumbPath = cached);
      return;
    }
    final fetcher = widget.fetchSidecarBytes;
    if (isRemoteSidecarThumbPath(preset) &&
        fetcher != null &&
        ref.read(appPreferencesProvider).preferRemoteSidecarThumbnails) {
      final sidecarPath = await _thumbnailService.requestRemoteSidecarThumbnail(
        widget.item,
        fetcher,
      );
      if (sidecarPath != null) {
        if (mounted) setState(() => _thumbPath = sidecarPath);
        return;
      }
      if (!mounted) return;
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
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final isCold = widget.item.playCount == 0;
    final visibleTags = widget.item.tags.take(2).toList(growable: false);

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: (widget.selected || widget.highlighted)
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: scheme.primary,
                width: widget.highlighted ? 2.6 : 2,
              ),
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
                    )
                  else if (widget.highlighted)
                    ColoredBox(
                      color: scheme.primary.withValues(alpha: 0.14),
                    ),
                    PositionedDirectional(
                      top: 6,
                      start: 6,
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
                          l10n.s.libCardViewsBadge('${widget.item.playCount}'),
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    if (widget.item.isFavorite)
                      PositionedDirectional(
                        top: 6,
                        end: widget.selectionMode ? 34 : 6,
                        child: const Icon(
                          Icons.favorite,
                          size: 18,
                          color: Colors.pinkAccent,
                        ),
                      ),
                    if (widget.selectionMode)
                      PositionedDirectional(
                        top: 6,
                        end: 6,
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
                    PositionedDirectional(
                      bottom: 6,
                      end: 6,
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
                      label: Text(l10n.s.libRestoreBtn),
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
    this.fetchSidecarBytes,
    required this.selectionMode,
    required this.selected,
    this.highlighted = false,
    required this.onTap,
    required this.onLongPress,
  });

  final MediaItem item;
  final String formattedSize;
  final Future<Uri?> Function() resolveUri;
  final RemoteSidecarBytesFetcher? fetchSidecarBytes;
  final bool selectionMode;
  final bool selected;
  final bool highlighted;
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
  void didUpdateWidget(covariant _MediaListTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.id != widget.item.id) {
      _thumbPath = null;
      _loadThumbnail();
    } else if (_thumbPath == null) {
      unawaited(_refreshCachedThumbnailIfPresent());
    }
  }

  Future<void> _refreshCachedThumbnailIfPresent() async {
    final cached = await _thumbnailService.getCachedPath(widget.item.id);
    if (cached != null && mounted && _thumbPath == null) {
      setState(() => _thumbPath = cached);
    }
  }

  @override
  void dispose() {
    _thumbnailService.cancelPending(widget.item.id);
    super.dispose();
  }

  Future<void> _loadThumbnail() async {
    final preset = widget.item.thumbnailPath;
    if (preset != null &&
        preset.isNotEmpty &&
        !isRemoteSidecarThumbPath(preset)) {
      if (mounted) setState(() => _thumbPath = preset);
      return;
    }
    final cached = await _thumbnailService.getCachedPath(widget.item.id);
    if (cached != null) {
      if (mounted) setState(() => _thumbPath = cached);
      return;
    }
    final fetcher = widget.fetchSidecarBytes;
    if (isRemoteSidecarThumbPath(preset) &&
        fetcher != null &&
        ref.read(appPreferencesProvider).preferRemoteSidecarThumbnails) {
      final sidecarPath = await _thumbnailService.requestRemoteSidecarThumbnail(
        widget.item,
        fetcher,
      );
      if (sidecarPath != null) {
        if (mounted) setState(() => _thumbPath = sidecarPath);
        return;
      }
      if (!mounted) return;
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
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final dur = _formatDuration(widget.item.durationMs);

    return InkWell(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      child: Container(
        decoration: BoxDecoration(
          color: widget.selected
              ? accent.withValues(alpha: 0.12)
              : widget.highlighted
                  ? accent.withValues(alpha: 0.10)
                  : null,
          border: widget.highlighted && !widget.selected
              ? Border(
                  left: BorderSide(color: accent, width: 3.5),
                )
              : null,
        ),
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
                      l10n.s.libListPlaysCount('${widget.item.playCount}'),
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

/// System-gallery-style vertical icon + label action button used inside the
/// library batch selection toolbar so 3+ actions never ellipsize on phones.
class _BatchBarAction extends StatelessWidget {
  const _BatchBarAction({
    super.key,
    required this.icon,
    required this.label,
    required this.enabled,
    required this.onTap,
    this.color,
    this.destructive = false,
    this.showProBadge = false,
  });

  final IconData icon;
  final String label;
  final bool enabled;
  final VoidCallback onTap;
  final Color? color;
  final bool destructive;
  final bool showProBadge;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final baseColor = color ?? scheme.primary;
    final fg = enabled ? baseColor : scheme.onSurface.withValues(alpha: 0.34);
    final bg = (destructive && enabled)
        ? baseColor.withValues(alpha: 0.12)
        : Colors.transparent;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(icon, size: 22, color: fg),
                  if (showProBadge)
                    Positioned(
                      right: -18,
                      top: -6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'PRO',
                          style: TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.w800,
                            color: scheme.onPrimary,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: destructive ? FontWeight.w700 : FontWeight.w600,
                  color: fg,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
