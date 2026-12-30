import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/models/source_config.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/app_themes.dart';
import '../feed_controller.dart';

/// Builds a concise label summarizing the active Feed source filter.
String formatFeedSourceSummary(
  AppPreferences prefs, {
  List<SourceConfig> knownSources = const [],
  AppLocalizations? l10n,
}) {
  final effective = l10n ?? AppLocalizations.fromLocaleCode(prefs.localeCode);
  final s = effective.s;
  switch (prefs.feedSourceMode) {
    case FeedSourceMode.all:
      return s.feedSourceSummaryAll;
    case FeedSourceMode.localOnly:
      return s.feedSourceLocalOnly;
    case FeedSourceMode.networkOnly:
      return s.feedSourceNetworkOnly;
    case FeedSourceMode.customSources:
      final ids = prefs.feedSelectedSourceIds;
      if (ids.isEmpty) return s.feedSourceSummaryCustomEmpty;
      final folderCount = prefs.feedSelectedFolderPrefixes.length;
      if (folderCount > 0) {
        return s.feedSourceSummaryCustomSourcesFolders(
          ids.length.toString(),
          folderCount.toString(),
        );
      }
      if (knownSources.isEmpty) {
        return s.feedSourceSummaryCustomSelectedCount(ids.length.toString());
      }
      final names = knownSources
          .where((src) => ids.contains(src.id))
          .map((src) => src.name)
          .toList(growable: false);
      if (names.isEmpty) {
        return s.feedSourceSummaryCustomSelectedCount(ids.length.toString());
      }
      return names.length <= 2
          ? s.feedSourceSummaryCustomNames(
              names.join(s.feedSourceListSeparator),
            )
          : s.feedSourceSummaryCustomNamesMore(
              names.take(2).join(s.feedSourceListSeparator),
              names.length.toString(),
            );
  }
}

/// Tree node representing a folder under a single media source.
class FolderTreeNode {
  FolderTreeNode({
    required this.fullPath,
    required this.name,
    this.directVideoCount = 0,
    List<FolderTreeNode>? children,
  }) : children = children ?? <FolderTreeNode>[];

  /// Normalized relative path (`''` for root, `'DCIM/Camera'` for subfolder).
  final String fullPath;

  /// Display segment name (`'（根目录）'` for root, `'Camera'` for `'DCIM/Camera'`).
  final String name;

  /// Number of videos located directly inside this folder.
  int directVideoCount;

  /// Sorted child folders.
  final List<FolderTreeNode> children;

  bool get isRoot => fullPath.isEmpty;
  bool get hasChildren => children.isNotEmpty;

  /// Total number of videos inside this folder and all descendant folders.
  int get totalVideoCount {
    var sum = directVideoCount;
    for (final child in children) {
      sum += child.totalVideoCount;
    }
    return sum;
  }

  /// Collects [fullPath] of this node and every descendant folder.
  void collectAllPaths(Set<String> out) {
    out.add(fullPath);
    for (final child in children) {
      child.collectAllPaths(out);
    }
  }

  /// Collects [fullPath] of every node that has children (expandable nodes).
  void collectExpandablePaths(Set<String> out) {
    if (children.isNotEmpty) {
      out.add(fullPath);
      for (final child in children) {
        child.collectExpandablePaths(out);
      }
    }
  }
}

/// Builds a hierarchical folder tree from normalized relative folder paths.
///
/// Intermediate directories (e.g. `Download/QuarkDownloads` when only
/// `Download/QuarkDownloads/Cloud` contains videos) are automatically created.
List<FolderTreeNode> buildFolderTree(
  Map<String, int> videoCountsByFolder, {
  String rootName = '（根目录）',
}) {
  FolderTreeNode? rootFileNode;
  final nodeByPath = <String, FolderTreeNode>{};

  for (final entry in videoCountsByFolder.entries) {
    final cleanPath = entry.key
        .replaceAll('\\', '/')
        .trim()
        .replaceAll(RegExp(r'^/+|/+$'), '');
    if (cleanPath.isEmpty) {
      rootFileNode ??= FolderTreeNode(fullPath: '', name: rootName);
      rootFileNode.directVideoCount += entry.value;
      continue;
    }
    final segments = cleanPath.split('/').where((s) => s.isNotEmpty).toList();
    var accPath = '';
    for (var i = 0; i < segments.length; i++) {
      final seg = segments[i];
      accPath = accPath.isEmpty ? seg : '$accPath/$seg';
      final node = nodeByPath.putIfAbsent(
        accPath,
        () => FolderTreeNode(fullPath: accPath, name: seg),
      );
      if (i == segments.length - 1) {
        node.directVideoCount += entry.value;
      }
    }
  }

  // Wire parent -> child links cleanly.
  final topLevel = <FolderTreeNode>[];
  if (rootFileNode != null) {
    topLevel.add(rootFileNode);
  }
  for (final node in nodeByPath.values) {
    final sep = node.fullPath.lastIndexOf('/');
    if (sep <= 0) {
      topLevel.add(node);
    } else {
      final parentPath = node.fullPath.substring(0, sep);
      nodeByPath[parentPath]!.children.add(node);
    }
  }

  void sortRecursively(List<FolderTreeNode> nodes) {
    nodes.sort((a, b) {
      if (a.isRoot != b.isRoot) return a.isRoot ? -1 : 1;
      final lowerCmp = a.name.toLowerCase().compareTo(b.name.toLowerCase());
      return lowerCmp != 0 ? lowerCmp : a.name.compareTo(b.name);
    });
    for (final node in nodes) {
      if (node.children.isNotEmpty) {
        sortRecursively(node.children);
      }
    }
  }

  sortRecursively(topLevel);
  return topLevel;
}

/// Computes the tri-state checkbox value for [node] under [sourceId] given
/// the currently selected folder prefix keys.
///
/// - Returns `true` when [node] or one of its ancestors is selected.
/// - Returns `null` (indeterminate) when only descendant(s) are selected.
/// - Returns `false` when neither [node], ancestors, nor descendants are selected.
bool? resolveFolderCheckState({
  required String sourceId,
  required FolderTreeNode node,
  required Set<String> selectedFolderKeys,
}) {
  final nodeKey = encodeFeedFolderKey(sourceId, node.fullPath);
  if (selectedFolderKeys.contains(nodeKey)) return true;

  // Check if any ancestor is selected (parent selection covers descendants).
  if (node.fullPath.isNotEmpty) {
    var path = node.fullPath;
    while (true) {
      final sep = path.lastIndexOf('/');
      if (sep <= 0) break;
      path = path.substring(0, sep);
      if (selectedFolderKeys.contains(encodeFeedFolderKey(sourceId, path))) {
        return true;
      }
    }
  }

  // Check if any descendant is selected.
  if (node.hasChildren) {
    final prefix = node.fullPath.isEmpty ? null : '${node.fullPath}/';
    for (final key in selectedFolderKeys) {
      final sep = key.indexOf('::');
      if (sep <= 0) continue;
      if (key.substring(0, sep) != sourceId) continue;
      final selectedPath = key.substring(sep + 2);
      if (prefix != null && selectedPath.startsWith(prefix)) {
        return null;
      }
    }
  }

  return false;
}

/// Returns a new set of selected folder keys after toggling [target] inside
/// [treeRoots] for [sourceId].
Set<String> toggleFolderNodeSelection({
  required String sourceId,
  required List<FolderTreeNode> treeRoots,
  required FolderTreeNode target,
  required Set<String> currentSelectedKeys,
}) {
  final next = Set<String>.from(currentSelectedKeys);
  final targetKey = encodeFeedFolderKey(sourceId, target.fullPath);
  final currentState = resolveFolderCheckState(
    sourceId: sourceId,
    node: target,
    selectedFolderKeys: currentSelectedKeys,
  );

  if (currentState != true) {
    // Selecting this node: add it and remove any redundant descendant keys.
    next.add(targetKey);
    if (target.fullPath.isNotEmpty) {
      final childPrefix = '$sourceId::${target.fullPath}/';
      next.removeWhere((k) => k.startsWith(childPrefix));
    }
    return next;
  }

  // Unchecking a directly selected node.
  if (next.contains(targetKey)) {
    next.remove(targetKey);
    return next;
  }

  // Unchecking a node that was covered by a selected ancestor:
  // remove the ancestor key and explicitly keep all sibling branches.
  final ancestorChain = <String>[];
  var cursor = target.fullPath;
  while (true) {
    final sep = cursor.lastIndexOf('/');
    if (sep <= 0) break;
    cursor = cursor.substring(0, sep);
    ancestorChain.add(cursor);
  }

  final selectedAncestor = ancestorChain.firstWhere(
    (p) => next.contains(encodeFeedFolderKey(sourceId, p)),
    orElse: () => '',
  );
  if (selectedAncestor.isEmpty) return next;

  next.remove(encodeFeedFolderKey(sourceId, selectedAncestor));

  FolderTreeNode? findNode(List<FolderTreeNode> nodes, String path) {
    for (final n in nodes) {
      if (n.fullPath == path) return n;
      final found = findNode(n.children, path);
      if (found != null) return found;
    }
    return null;
  }

  // Walk from selectedAncestor down to target, selecting every sibling branch.
  final targetParts = target.fullPath.split('/');
  final ancParts = selectedAncestor.split('/');
  var parentPath = selectedAncestor;
  for (var depth = ancParts.length; depth < targetParts.length; depth++) {
    final parentNode = findNode(treeRoots, parentPath);
    if (parentNode == null) break;
    final nextPath = targetParts.sublist(0, depth + 1).join('/');
    for (final child in parentNode.children) {
      if (child.fullPath != nextPath) {
        next.add(encodeFeedFolderKey(sourceId, child.fullPath));
      }
    }
    parentPath = nextPath;
  }
  return next;
}

/// Shared bottom sheet for choosing which sources AND exact local/NAS folders
/// (in a collapsible multi-select folder tree) populate the Feed swipe queue.
/// Used by both Settings and Feed long-press menu.
Future<void> showFeedSourcePickerSheet({
  required BuildContext context,
  required WidgetRef ref,
  ValueChanged<List<SourceConfig>>? onSourcesLoaded,
}) async {
  final repo = ref.read(mediaStatsRepositoryProvider);
  final sources = await repo.getSources();
  final allItems = await repo.queryLibrary(
    trashedOnly: false,
    excludeDisliked: false,
  );
  onSourcesLoaded?.call(sources);
  if (!context.mounted) return;

  final countsBySourceAndFolder = <String, Map<String, int>>{};
  for (final item in allItems) {
    final folder = normalizedItemFolderPath(item);
    final map = countsBySourceAndFolder.putIfAbsent(
      item.sourceId,
      () => <String, int>{},
    );
    map[folder] = (map[folder] ?? 0) + 1;
  }

  final rootName = AppLocalizations.of(context).s.feedFolderRootName;
  final treesBySource = <String, List<FolderTreeNode>>{
    for (final entry in countsBySourceAndFolder.entries)
      entry.key: buildFolderTree(entry.value, rootName: rootName),
  };

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (sheetCtx) => _FeedSourcePickerSheetContent(
      sources: sources,
      treesBySource: treesBySource,
    ),
  );
}

class _FeedSourcePickerSheetContent extends ConsumerStatefulWidget {
  const _FeedSourcePickerSheetContent({
    required this.sources,
    required this.treesBySource,
  });

  final List<SourceConfig> sources;
  final Map<String, List<FolderTreeNode>> treesBySource;

  @override
  ConsumerState<_FeedSourcePickerSheetContent> createState() =>
      _FeedSourcePickerSheetContentState();
}

class _FeedSourcePickerSheetContentState
    extends ConsumerState<_FeedSourcePickerSheetContent> {
  final Set<String> _expandedSourceIds = {};
  final Set<String> _expandedFolderKeys = {};
  bool _initializedExpanded = false;

  void _reloadFeed() {
    unawaited(ref.read(feedControllerProvider.notifier).reloadFromRepository());
  }

  void _initExpandedAncestors(Set<String> selectedFolderKeys) {
    if (_initializedExpanded) return;
    _initializedExpanded = true;
    for (final key in selectedFolderKeys) {
      final sep = key.indexOf('::');
      if (sep <= 0) continue;
      final sourceId = key.substring(0, sep);
      var path = key.substring(sep + 2);
      while (true) {
        final slash = path.lastIndexOf('/');
        if (slash <= 0) break;
        path = path.substring(0, slash);
        _expandedFolderKeys.add(encodeFeedFolderKey(sourceId, path));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final selectedIds = prefs.feedSelectedSourceIds.toSet();
    final selectedFolderKeys = prefs.feedSelectedFolderPrefixes.toSet();
    _initExpandedAncestors(selectedFolderKeys);

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.82,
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
                Expanded(
                  child: Text(
                    l10n.s.feedSourceSheetTitle,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () => Navigator.of(context).pop(),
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
                        FeedSourceMode.localOnly => Icons.phone_android_rounded,
                        FeedSourceMode.networkOnly => Icons.cloud_outlined,
                        FeedSourceMode.customSources =>
                          Icons.checklist_rtl_rounded,
                      },
                      color:
                          prefs.feedSourceMode == mode ? accent : tokens.mutedText,
                    ),
                    title: Text(
                      mode.localizedLabel(l10n),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      mode.localizedDescription(l10n),
                      style: TextStyle(fontSize: 12, color: tokens.mutedText),
                    ),
                    trailing: Icon(
                      prefs.feedSourceMode == mode
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color:
                          prefs.feedSourceMode == mode ? accent : tokens.mutedText,
                    ),
                    onTap: () {
                      notifier.setFeedSourceMode(mode);
                      if (mode == FeedSourceMode.customSources &&
                          prefs.feedSelectedSourceIds.isEmpty &&
                          widget.sources.isNotEmpty) {
                        notifier.setFeedSelectedSourceIds(
                          widget.sources.map((s) => s.id).toList(),
                        );
                      }
                      _reloadFeed();
                    },
                  ),
                if (prefs.feedSourceMode == FeedSourceMode.customSources) ...[
                  const Divider(height: 20),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.s.feedSourcePickHeader(
                              selectedIds.length.toString(),
                              widget.sources.length.toString(),
                            ),
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: tokens.mutedText,
                            ),
                          ),
                        ),
                        if (widget.sources.isNotEmpty)
                          TextButton(
                            onPressed: () {
                              final allSelected =
                                  selectedIds.length == widget.sources.length;
                              notifier.setFeedSelectedSourceIds(
                                allSelected
                                    ? const []
                                    : widget.sources.map((s) => s.id).toList(),
                              );
                              if (allSelected) {
                                notifier.setFeedSelectedFolderPrefixes(const []);
                              }
                              _reloadFeed();
                            },
                            child: Text(
                              selectedIds.length == widget.sources.length
                                  ? l10n.s.feedSourceDeselectAll
                                  : l10n.selectAll,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (widget.sources.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 16,
                      ),
                      child: Text(
                        l10n.s.feedSourceNoConfigured,
                        style: TextStyle(fontSize: 13, color: tokens.mutedText),
                      ),
                    )
                  else
                    for (final source in widget.sources)
                      _buildSourceTile(
                        l10n: l10n,
                        source: source,
                        selected: selectedIds.contains(source.id),
                        selectedIds: selectedIds,
                        selectedFolderKeys: selectedFolderKeys,
                        notifier: notifier,
                        tokens: tokens,
                        accent: accent,
                      ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSourceTile({
    required AppLocalizations l10n,
    required SourceConfig source,
    required bool selected,
    required Set<String> selectedIds,
    required Set<String> selectedFolderKeys,
    required AppPreferencesNotifier notifier,
    required AppThemeTokens tokens,
    required Color accent,
  }) {
    final treeRoots = widget.treesBySource[source.id] ?? const [];
    final sourceFolderKeys = selectedFolderKeys
        .where((k) => k.startsWith('${source.id}::'))
        .toSet();
    final expanded = _expandedSourceIds.contains(source.id);

    final allExpandablePaths = <String>{};
    for (final root in treeRoots) {
      root.collectExpandablePaths(allExpandablePaths);
    }
    final allExpandableKeys = allExpandablePaths
        .map((p) => encodeFeedFolderKey(source.id, p))
        .toSet();
    final hasAnyExpanded = allExpandableKeys.any(_expandedFolderKeys.contains);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: CheckboxListTile(
                key: Key('feed_custom_source_${source.id}'),
                dense: true,
                contentPadding: const EdgeInsetsDirectional.only(start: 4, end: 0),
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(
                  source.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  sourceFolderKeys.isEmpty
                      ? l10n.s.feedSourceAllFoldersSubtitle(
                          source.type.name.toUpperCase(),
                        )
                      : l10n.s.feedSourceLimitedFoldersSubtitle(
                          source.type.name.toUpperCase(),
                          sourceFolderKeys.length.toString(),
                        ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
                ),
                value: selected,
                onChanged: (checked) {
                  final nextIds = Set<String>.from(selectedIds);
                  if (checked == true) {
                    nextIds.add(source.id);
                  } else {
                    nextIds.remove(source.id);
                  }
                  notifier.setFeedSelectedSourceIds(nextIds.toList());
                  if (checked != true && sourceFolderKeys.isNotEmpty) {
                    notifier.setFeedSelectedFolderPrefixes(
                      selectedFolderKeys
                          .where((k) => !k.startsWith('${source.id}::'))
                          .toList(),
                    );
                  }
                  _reloadFeed();
                },
              ),
            ),
            if (selected && treeRoots.isNotEmpty)
              IconButton(
                key: Key('feed_source_expand_folders_${source.id}'),
                tooltip: expanded
                    ? l10n.s.feedSourceCollapseFoldersTooltip
                    : l10n.s.feedSourceExpandFoldersTooltip,
                onPressed: () {
                  setState(() {
                    if (expanded) {
                      _expandedSourceIds.remove(source.id);
                    } else {
                      _expandedSourceIds.add(source.id);
                    }
                  });
                },
                icon: Icon(
                  expanded
                      ? Icons.expand_less_rounded
                      : Icons.folder_open_rounded,
                  size: 20,
                  color: sourceFolderKeys.isNotEmpty ? accent : tokens.mutedText,
                ),
              ),
          ],
        ),
        if (selected && expanded && treeRoots.isNotEmpty)
          Container(
            margin: const EdgeInsets.fromLTRB(20, 0, 4, 8),
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: tokens.secondaryFill.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Row(
                    children: [
                      if (allExpandableKeys.isNotEmpty)
                        TextButton.icon(
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                          onPressed: () {
                            setState(() {
                              if (hasAnyExpanded) {
                                _expandedFolderKeys.removeAll(allExpandableKeys);
                              } else {
                                _expandedFolderKeys.addAll(allExpandableKeys);
                              }
                            });
                          },
                          icon: Icon(
                            hasAnyExpanded
                                ? Icons.unfold_less_rounded
                                : Icons.unfold_more_rounded,
                            size: 16,
                          ),
                          label: Text(
                            hasAnyExpanded
                                ? l10n.s.feedSourceCollapseAll
                                : l10n.s.feedSourceExpandAll,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      const Spacer(),
                      if (sourceFolderKeys.isNotEmpty)
                        TextButton(
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                          onPressed: () {
                            notifier.setFeedSelectedFolderPrefixes(
                              selectedFolderKeys
                                  .where((k) => !k.startsWith('${source.id}::'))
                                  .toList(),
                            );
                            _reloadFeed();
                          },
                          child: Text(
                            l10n.s.feedSourceRestoreAllFolders,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                ),
                for (final node in treeRoots)
                  ..._buildTreeRows(
                    l10n: l10n,
                    sourceId: source.id,
                    treeRoots: treeRoots,
                    node: node,
                    depth: 0,
                    selectedFolderKeys: selectedFolderKeys,
                    notifier: notifier,
                    tokens: tokens,
                    accent: accent,
                  ),
              ],
            ),
          ),
      ],
    );
  }

  List<Widget> _buildTreeRows({
    required AppLocalizations l10n,
    required String sourceId,
    required List<FolderTreeNode> treeRoots,
    required FolderTreeNode node,
    required int depth,
    required Set<String> selectedFolderKeys,
    required AppPreferencesNotifier notifier,
    required AppThemeTokens tokens,
    required Color accent,
  }) {
    final key = encodeFeedFolderKey(sourceId, node.fullPath);
    final checkState = resolveFolderCheckState(
      sourceId: sourceId,
      node: node,
      selectedFolderKeys: selectedFolderKeys,
    );
    final isExpanded = _expandedFolderKeys.contains(key);

    final row = Padding(
      padding: EdgeInsetsDirectional.only(start: depth * 18.0, end: 6),
      child: Row(
        children: [
          if (node.hasChildren)
            InkWell(
              borderRadius: BorderRadius.circular(6),
              onTap: () {
                setState(() {
                  if (isExpanded) {
                    _expandedFolderKeys.remove(key);
                  } else {
                    _expandedFolderKeys.add(key);
                  }
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_down_rounded
                      : Icons.keyboard_arrow_right_rounded,
                  size: 18,
                  color: tokens.mutedText,
                ),
              ),
            )
          else
            const SizedBox(width: 26),
          SizedBox(
            width: 30,
            height: 30,
            child: Checkbox(
              key: ValueKey('feed_folder_item_$key'),
              tristate: true,
              value: checkState,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              onChanged: (_) {
                final next = toggleFolderNodeSelection(
                  sourceId: sourceId,
                  treeRoots: treeRoots,
                  target: node,
                  currentSelectedKeys: selectedFolderKeys,
                );
                notifier.setFeedSelectedFolderPrefixes(next.toList());
                _reloadFeed();
              },
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(6),
              onTap: () {
                if (node.hasChildren) {
                  setState(() {
                    if (isExpanded) {
                      _expandedFolderKeys.remove(key);
                    } else {
                      _expandedFolderKeys.add(key);
                    }
                  });
                } else {
                  final next = toggleFolderNodeSelection(
                    sourceId: sourceId,
                    treeRoots: treeRoots,
                    target: node,
                    currentSelectedKeys: selectedFolderKeys,
                  );
                  notifier.setFeedSelectedFolderPrefixes(next.toList());
                  _reloadFeed();
                }
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 2),
                child: Row(
                  children: [
                    Icon(
                      node.isRoot
                          ? Icons.home_outlined
                          : (node.hasChildren && isExpanded
                              ? Icons.folder_open_rounded
                              : Icons.folder_rounded),
                      size: 17,
                      color: checkState == true
                          ? accent
                          : (checkState == null
                              ? accent.withValues(alpha: 0.7)
                              : tokens.mutedText),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        node.isRoot ? l10n.s.feedFolderRootName : node.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: checkState == true
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${node.totalVideoCount}',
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
      ),
    );

    final widgets = <Widget>[row];
    if (node.hasChildren && isExpanded) {
      for (final child in node.children) {
        widgets.addAll(
          _buildTreeRows(
            l10n: l10n,
            sourceId: sourceId,
            treeRoots: treeRoots,
            node: child,
            depth: depth + 1,
            selectedFolderKeys: selectedFolderKeys,
            notifier: notifier,
            tokens: tokens,
            accent: accent,
          ),
        );
      }
    }
    return widgets;
  }
}
