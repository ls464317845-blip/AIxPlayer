import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/pro_features.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/models/tag_category.dart';
import '../../core/providers/app_providers.dart';
import '../../core/storage/media_stats_repository.dart';
import '../../core/theme/app_themes.dart';
import '../../core/ui/quick_snackbar.dart';
import '../feed/feed_controller.dart';

enum _TagPoolFilter { all, ungrouped, unused }

/// Dedicated two-tab management page separating:
/// - Tab 1 (`分类组`): Category CRUD, AI classification rules, templates, and
///   collapsed-by-default category cards.
/// - Tab 2 (`标签库`): Searchable tag pool with filters (`全部` / `未分组` / `空标签`),
///   usage counts, batch move, merge, and cleanup.
class TagCategoryManagerPage extends ConsumerStatefulWidget {
  const TagCategoryManagerPage({super.key});

  @override
  ConsumerState<TagCategoryManagerPage> createState() =>
      _TagCategoryManagerPageState();
}

class _TagCategoryManagerPageState extends ConsumerState<TagCategoryManagerPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _tagSearchCtrl = TextEditingController();

  Map<String, int> _usageCounts = const {};
  bool _loading = true;
  bool _selectionMode = false;
  final Set<String> _selectedTags = {};
  final Set<String> _expandedCategoryIds = {};
  _TagPoolFilter _tagFilter = _TagPoolFilter.all;
  String _tagSearch = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
    _loadUsageCounts();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _tagSearchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadUsageCounts() async {
    setState(() => _loading = true);
    try {
      final counts =
          await ref.read(mediaStatsRepositoryProvider).getTagUsageCounts();
      if (!mounted) return;
      setState(() {
        _usageCounts = counts;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showSnack(String message) {
    if (!mounted) return;
    showQuickFeedbackSnackBar(ScaffoldMessenger.of(context), message: message);
  }

  Future<void> _showBatchCreateCategoriesDialog() async {
    final l10n = AppLocalizations.of(context);
    final result = await showDialog<List<String>>(
      context: context,
      builder: (_) => _BatchInputDialog(
        title: l10n.s.libTagBatchCreateCatsTitle,
        subtitle: l10n.s.libTagBatchCreateCatsSub,
        hintText: l10n.s.libTagBatchCreateCatsHint,
        actionLabel: l10n.s.libTagCreateAction,
        parser: parseBatchCategoryNames,
      ),
    );
    if (result == null || result.isEmpty) return;
    ref.read(appPreferencesProvider.notifier).addCategoriesBatch(result);
    _showSnack(l10n.s.libTagBatchCreatedCatsSnack('${result.length}'));
  }

  Future<void> _showBatchAddTagsDialog(TagCategory category) async {
    final l10n = AppLocalizations.of(context);
    final result = await showDialog<List<String>>(
      context: context,
      builder: (_) => _BatchInputDialog(
        title: l10n.s.libTagBatchAddToCatTitle(category.name),
        subtitle: l10n.s.libTagBatchAddToCatSub,
        hintText: l10n.s.libTagBatchAddToCatHint,
        actionLabel: l10n.s.addTagButton,
        chipPrefix: '#',
        parser: parseBatchTagInput,
      ),
    );
    if (result == null || result.isEmpty) return;
    ref.read(appPreferencesProvider.notifier).moveTagsToCategory(
          tags: result,
          targetCategoryId: category.id,
        );
    setState(() => _expandedCategoryIds.add(category.id));
    _showSnack(l10n.s.libTagBatchAddedToCatSnack('${result.length}', category.name));
  }

  Future<void> _showRenameCategoryDialog(TagCategory category) async {
    final l10n = AppLocalizations.of(context);
    final newName = await showDialog<String>(
      context: context,
      builder: (_) => _SingleTextInputDialog(
        title: l10n.s.libTagRenameCatTitle,
        labelText: l10n.s.libTagCatNameLabel,
        initialValue: category.name,
      ),
    );
    if (newName == null || newName.isEmpty || newName == category.name) return;
    ref
        .read(appPreferencesProvider.notifier)
        .renameCategory(category.id, newName);
  }

  Future<void> _showPickColorDialog(TagCategory category) async {
    final picked = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          AppLocalizations.of(ctx).s.libTagPickColorTitle(category.name),
        ),
        content: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final colorVal in TagTaxonomy.paletteColors)
              InkWell(
                onTap: () => Navigator.pop(ctx, colorVal),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Color(colorVal),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: category.colorValue == colorVal
                          ? Colors.white
                          : Colors.transparent,
                      width: 2.5,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    if (picked == null) return;
    ref
        .read(appPreferencesProvider.notifier)
        .setCategoryColor(category.id, picked);
  }

  Future<void> _showTemplatesSheet() async {
    var mergeWithExisting = true;
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetCtx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final sheetL10n = AppLocalizations.of(ctx);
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
                  padding: const EdgeInsets.fromLTRB(16, 12, 12, 6),
                  child: Row(
                    children: [
                      const Icon(Icons.style_outlined, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          sheetL10n.s.libTagApplyTplTitle,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          Navigator.of(sheetCtx).pop();
                          _showAiGenerateTemplateDialog();
                        },
                        icon: const Icon(Icons.auto_awesome, size: 16),
                        label: Text(sheetL10n.s.libTagAiGenTplBtn),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      sheetL10n.s.libTagTplMergeTitle,
                      style: const TextStyle(fontSize: 13.5),
                    ),
                    subtitle: Text(
                      mergeWithExisting
                          ? sheetL10n.s.libTagTplMergeOnSub
                          : sheetL10n.s.libTagTplMergeOffSub,
                      style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
                    ),
                    value: mergeWithExisting,
                    onChanged: (v) =>
                        setSheetState(() => mergeWithExisting = v),
                  ),
                ),
                const Divider(height: 1),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                    children: [
                      for (final tpl in TagTaxonomyTemplate.builtInTemplates)
                        Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            tpl.title,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            tpl.subtitle,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: tokens.mutedText,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    FilledButton.tonal(
                                      onPressed: () {
                                        final notifier = ref.read(
                                          appPreferencesProvider.notifier,
                                        );
                                        final next = ref
                                            .read(appPreferencesProvider)
                                            .effectiveTagTaxonomy
                                            .applyCategories(
                                              tpl.categories,
                                              mergeWithExisting:
                                                  mergeWithExisting,
                                            );
                                        notifier.updateTagTaxonomy(next);
                                        Navigator.of(sheetCtx).pop();
                                        _showSnack(
                                          l10n.s.libTagTplAppliedSnack(
                                            tpl.title,
                                          ),
                                        );
                                      },
                                      child: Text(sheetL10n.s.libTagTplApplyBtn),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: [
                                    for (final c in tpl.categories)
                                      Chip(
                                        avatar: CircleAvatar(
                                          radius: 5,
                                          backgroundColor: Color(c.colorValue),
                                        ),
                                        label: Text(
                                          '${c.name}(${c.tags.length})',
                                          style:
                                              const TextStyle(fontSize: 11.5),
                                        ),
                                        visualDensity: VisualDensity.compact,
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _showAiGenerateTemplateDialog() async {
    final l10n = AppLocalizations.of(context);
    if (!ref.read(proEntitlementProvider).canUseAiSuite) {
      await showProFeatureDialog(
        context,
        featureName: l10n.s.libTagAiGenTplProName,
        description: l10n.s.libTagAiGenTplProDesc,
      );
      return;
    }
    final prefs = ref.read(appPreferencesProvider);
    final items = await ref.read(mediaStatsRepositoryProvider).queryLibrary();
    if (!mounted) return;

    final generated = await showDialog<List<TagCategory>>(
      context: context,
      builder: (_) => _AiTemplateDialog(
        sampleTags: _usageCounts.keys.toList(growable: false),
        sampleTitles:
            items.take(15).map((e) => e.title).toList(growable: false),
        onGenerate: (desc, tags, titles) =>
            ref.read(localLlmClientProvider).generateTaxonomyTemplate(
                  config: prefs.llmConfig,
                  libraryDescription: desc,
                  sampleTags: tags,
                  sampleTitles: titles,
                ),
      ),
    );
    if (generated == null || generated.isEmpty) return;

    final next = ref
        .read(appPreferencesProvider)
        .effectiveTagTaxonomy
        .applyCategories(generated, mergeWithExisting: true);
    ref.read(appPreferencesProvider.notifier).updateTagTaxonomy(next);
    _showSnack(l10n.s.libTagAiGenTplDoneSnack('${generated.length}'));
  }

  Future<void> _batchMoveSelectedTags() async {
    if (_selectedTags.isEmpty) return;
    final l10n = AppLocalizations.of(context);
    final taxonomy = ref.read(appPreferencesProvider).effectiveTagTaxonomy;
    if (taxonomy.categories.isEmpty) {
      _showSnack(l10n.s.libTagNeedAtLeastOneCat);
      return;
    }
    final targetId = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) {
        final sheetL10n = AppLocalizations.of(ctx);
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  sheetL10n.s.libTagMoveSelectedTitle('${_selectedTags.length}'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              for (final cat in taxonomy.categories)
                ListTile(
                  leading: CircleAvatar(
                    radius: 8,
                    backgroundColor: Color(cat.colorValue),
                  ),
                  title: Text(cat.name),
                  subtitle: Text(
                    sheetL10n.s.libTagCatExistingCount('${cat.tags.length}'),
                  ),
                  onTap: () => Navigator.pop(ctx, cat.id),
                ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
    if (targetId == null) return;
    final movedCount = _selectedTags.length;
    ref.read(appPreferencesProvider.notifier).moveTagsToCategory(
          tags: _selectedTags.toList(),
          targetCategoryId: targetId,
        );
    setState(() {
      _selectedTags.clear();
      _selectionMode = false;
    });
    _showSnack(l10n.s.libTagMovedCountSnack('$movedCount'));
  }

  Future<void> _batchMergeSelectedTags() async {
    final l10n = AppLocalizations.of(context);
    if (_selectedTags.length < 2) {
      _showSnack(l10n.s.libTagNeedTwoToMerge);
      return;
    }
    final selectedList = _selectedTags.toList();
    final targetTag = await showDialog<String>(
      context: context,
      builder: (_) => _MergeTagsDialog(selectedTags: selectedList),
    );
    if (targetTag == null || targetTag.isEmpty) return;

    await ref.read(mediaStatsRepositoryProvider).mergeTagsGlobally(
          sourceTags: selectedList,
          targetTag: targetTag,
        );
    ref.read(appPreferencesProvider.notifier).mergeTagsInTaxonomy(
          sourceTags: selectedList,
          targetTag: targetTag,
        );
    await ref.read(feedControllerProvider.notifier).reloadFromRepository();
    await _loadUsageCounts();
    setState(() {
      _selectedTags.clear();
      _selectionMode = false;
    });
    _showSnack(
      l10n.s.libTagMergedSnack('${selectedList.length}', targetTag),
    );
  }

  Future<void> _batchDeleteSelectedTags() async {
    if (_selectedTags.isEmpty) return;
    final l10n = AppLocalizations.of(context);
    final targets = _selectedTags.toList();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final dL10n = AppLocalizations.of(ctx);
        return AlertDialog(
          title: Text(dL10n.s.libTagBatchDeleteTitle),
          content: Text(dL10n.s.libTagBatchDeleteBody('${targets.length}')),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(dL10n.s.commonCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(dL10n.s.libTagRemoveBtn),
            ),
          ],
        );
      },
    );
    if (confirmed != true) return;

    final repo = ref.read(mediaStatsRepositoryProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    for (final tag in targets) {
      await repo.deleteTagGlobally(tag);
      notifier.removeTagFromCategories(tag);
    }
    await ref.read(feedControllerProvider.notifier).reloadFromRepository();
    await _loadUsageCounts();
    setState(() {
      _selectedTags.clear();
      _selectionMode = false;
    });
    _showSnack(l10n.s.libTagBatchDeletedSnack('${targets.length}'));
  }

  Future<void> _handleSingleTagAction(String tag, TagCategory? currentCat) async {
    final l10n = AppLocalizations.of(context);
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) {
        final sL10n = AppLocalizations.of(ctx);
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  '#$tag',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  sL10n.s.libTagSingleActionSub(
                    currentCat?.name ?? sL10n.s.libTagUngrouped,
                    '${_usageCounts[tag] ?? 0}',
                  ),
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.drive_file_move_outlined),
                title: Text(sL10n.s.libTagMoveToOtherCat),
                onTap: () => Navigator.pop(ctx, 'move'),
              ),
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: Text(sL10n.s.libTagRenameSyncAll),
                onTap: () => Navigator.pop(ctx, 'rename'),
              ),
              if (currentCat != null)
                ListTile(
                  leading: const Icon(Icons.link_off_outlined),
                  title: Text(sL10n.s.libTagRemoveFromCatKeepUngrouped),
                  onTap: () => Navigator.pop(ctx, 'ungroup'),
                ),
              ListTile(
                leading:
                    const Icon(Icons.delete_outline, color: Colors.redAccent),
                title: Text(
                  sL10n.s.libTagDeleteFromAllVideos,
                  style: const TextStyle(color: Colors.redAccent),
                ),
                onTap: () => Navigator.pop(ctx, 'delete'),
              ),
            ],
          ),
        );
      },
    );

    if (action == null || !mounted) return;
    switch (action) {
      case 'move':
        setState(() {
          _selectedTags
            ..clear()
            ..add(tag);
        });
        await _batchMoveSelectedTags();
        break;
      case 'rename':
        final next = await showDialog<String>(
          context: context,
          builder: (_) => _SingleTextInputDialog(
            title: l10n.s.libTagRenameTitle,
            labelText: l10n.s.libTagNewNameLabel,
            initialValue: tag,
          ),
        );
        if (next != null && next.isNotEmpty && next != tag) {
          await ref
              .read(mediaStatsRepositoryProvider)
              .renameTagGlobally(oldTag: tag, newTag: next);
          ref
              .read(appPreferencesProvider.notifier)
              .mergeTagsInTaxonomy(sourceTags: [tag], targetTag: next);
          await ref.read(feedControllerProvider.notifier).reloadFromRepository();
          await _loadUsageCounts();
          _showSnack(l10n.s.libTagRenamedSnack(tag, next));
        }
        break;
      case 'ungroup':
        ref.read(appPreferencesProvider.notifier).removeTagFromCategories(tag);
        _showSnack(l10n.s.libTagUngroupedSnack(tag));
        break;
      case 'delete':
        await ref.read(mediaStatsRepositoryProvider).deleteTagGlobally(tag);
        ref.read(appPreferencesProvider.notifier).removeTagFromCategories(tag);
        await ref.read(feedControllerProvider.notifier).reloadFromRepository();
        await _loadUsageCounts();
        _showSnack(l10n.s.libTagDeletedSnack(tag));
        break;
    }
  }

  Widget _buildCategoriesTab(
    BuildContext context,
    AppPreferences prefs,
    TagTaxonomy taxonomy,
    AppLocalizations l10n,
  ) {
    final tokens = AppThemeTokens.of(context);
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final accent = Theme.of(context).colorScheme.primary;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        // AI classification mode banner
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: tokens.hairlineSeparator),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.auto_awesome, size: 18, color: accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.s.libTagAiPolicyTitle,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _showAiGenerateTemplateDialog,
                    icon: const Icon(Icons.auto_fix_high, size: 16),
                    label: Text(l10n.s.libTagAiBuildTplShort),
                  ),
                ],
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
                style: TextStyle(fontSize: 12, color: tokens.mutedText),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Text(
              l10n.s.libTagCatGroupHeader('${taxonomy.categories.length}'),
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: _showTemplatesSheet,
              icon: const Icon(Icons.style_outlined, size: 18),
              label: Text(l10n.s.libTagTemplatesBtn),
            ),
            TextButton.icon(
              onPressed: _showBatchCreateCategoriesDialog,
              icon: const Icon(Icons.add, size: 18),
              label: Text(l10n.s.libTagBatchCreateShort),
            ),
          ],
        ),
        const SizedBox(height: 6),
        for (final cat in taxonomy.categories)
          Builder(
            builder: (_) {
              final expanded = _expandedCategoryIds.contains(cat.id);
              return Card(
                color: surfaceColor,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: tokens.hairlineSeparator),
                ),
                child: Column(
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        setState(() {
                          if (expanded) {
                            _expandedCategoryIds.remove(cat.id);
                          } else {
                            _expandedCategoryIds.add(cat.id);
                          }
                        });
                      },
                      child: Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(14, 10, 6, 10),
                        child: Row(
                          children: [
                            InkWell(
                              onTap: () => _showPickColorDialog(cat),
                              borderRadius: BorderRadius.circular(12),
                              child: CircleAvatar(
                                radius: 9,
                                backgroundColor: Color(cat.colorValue),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cat.name,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    expanded
                                        ? l10n.s.libTagCatCardCollapse(
                                            '${cat.tags.length}',
                                          )
                                        : l10n.s.libTagCatCardExpand(
                                            '${cat.tags.length}',
                                          ),
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: tokens.mutedText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'AI',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: tokens.mutedText,
                              ),
                            ),
                            Switch.adaptive(
                              value: cat.aiEnabled,
                              onChanged: (val) {
                                ref
                                    .read(appPreferencesProvider.notifier)
                                    .toggleCategoryAiEnabled(cat.id, val);
                              },
                            ),
                            Icon(
                              expanded
                                  ? Icons.expand_less_rounded
                                  : Icons.expand_more_rounded,
                              color: tokens.mutedText,
                            ),
                            PopupMenuButton<String>(
                              onSelected: (action) async {
                                if (action == 'batch_tags') {
                                  await _showBatchAddTagsDialog(cat);
                                } else if (action == 'rename') {
                                  await _showRenameCategoryDialog(cat);
                                } else if (action == 'delete') {
                                  ref
                                      .read(appPreferencesProvider.notifier)
                                      .deleteCategory(cat.id);
                                  _showSnack(
                                    l10n.s.libTagCatDeletedSnack(cat.name),
                                  );
                                }
                              },
                              itemBuilder: (_) => [
                                PopupMenuItem(
                                  value: 'batch_tags',
                                  child: Text(l10n.s.libTagBatchAddTagsMenu),
                                ),
                                PopupMenuItem(
                                  value: 'rename',
                                  child: Text(l10n.s.libTagRenameCatTitle),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text(l10n.s.libTagDeleteCatMenu),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (expanded) ...[
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (cat.tags.isEmpty)
                              Text(
                                l10n.s.libTagCatEmptyHint,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: tokens.mutedText,
                                ),
                              )
                            else
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  for (final tag in cat.tags)
                                    ActionChip(
                                      label: Text(
                                        '#$tag (${_usageCounts[tag] ?? 0})',
                                        style: const TextStyle(fontSize: 12.5),
                                      ),
                                      side: BorderSide(
                                        color: Color(cat.colorValue)
                                            .withValues(alpha: 0.45),
                                      ),
                                      onPressed: () =>
                                          _handleSingleTagAction(tag, cat),
                                    ),
                                ],
                              ),
                            const SizedBox(height: 8),
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: TextButton.icon(
                                onPressed: () => _showBatchAddTagsDialog(cat),
                                icon: const Icon(Icons.playlist_add, size: 18),
                                label: Text(l10n.s.libTagBatchAddShort),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
      ],
    );
  }

  Widget _buildTagsTab(
    BuildContext context,
    TagTaxonomy taxonomy,
    AppLocalizations l10n,
  ) {
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final allTags = sanitizeMediaTags([
      ...taxonomy.allConfiguredTags(),
      ..._usageCounts.keys,
    ]);
    final ungrouped = taxonomy.ungroupedTags(_usageCounts.keys);
    final unused =
        allTags.where((t) => (_usageCounts[t] ?? 0) == 0).toList(growable: false);

    final baseList = switch (_tagFilter) {
      _TagPoolFilter.all => allTags,
      _TagPoolFilter.ungrouped => ungrouped,
      _TagPoolFilter.unused => unused,
    };

    final q = _tagSearch.trim().toLowerCase();
    final visibleTags = q.isEmpty
        ? baseList
        : baseList
            .where((t) => t.toLowerCase().contains(q))
            .toList(growable: false);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _tagSearchCtrl,
            onChanged: (v) => setState(() => _tagSearch = v),
            decoration: InputDecoration(
              hintText: l10n.s.libTagSearchHint,
              prefixIcon: const Icon(Icons.search_rounded, size: 18),
              suffixIcon: _tagSearch.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18),
                      onPressed: () {
                        _tagSearchCtrl.clear();
                        setState(() => _tagSearch = '');
                      },
                    )
                  : null,
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              ChoiceChip(
                label: Text(l10n.s.libCountAll('${allTags.length}')),
                selected: _tagFilter == _TagPoolFilter.all,
                onSelected: (_) =>
                    setState(() => _tagFilter = _TagPoolFilter.all),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text(l10n.s.libTagFilterUngrouped('${ungrouped.length}')),
                selected: _tagFilter == _TagPoolFilter.ungrouped,
                onSelected: (_) =>
                    setState(() => _tagFilter = _TagPoolFilter.ungrouped),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text(l10n.s.libTagFilterUnused('${unused.length}')),
                selected: _tagFilter == _TagPoolFilter.unused,
                onSelected: (_) =>
                    setState(() => _tagFilter = _TagPoolFilter.unused),
              ),
              const SizedBox(width: 8),
              if (visibleTags.isNotEmpty)
                ActionChip(
                  avatar: const Icon(Icons.select_all, size: 16),
                  label: Text(l10n.s.libTagSelectAllVisible),
                  onPressed: () {
                    setState(() {
                      _selectionMode = true;
                      _selectedTags.addAll(visibleTags);
                    });
                  },
                ),
            ],
          ),
        ),
        const Divider(height: 16),
        Expanded(
          child: visibleTags.isEmpty
              ? Center(
                  child: Text(
                    l10n.s.libTagEmptyFilter,
                    style: TextStyle(color: tokens.mutedText),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                  itemCount: visibleTags.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (_, idx) {
                    final tag = visibleTags[idx];
                    final cat = taxonomy.categoryForTag(tag);
                    final count = _usageCounts[tag] ?? 0;
                    final selected = _selectedTags.contains(tag);
                    final color =
                        cat != null ? Color(cat.colorValue) : accent;

                    return ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: _selectionMode
                          ? Checkbox(
                              value: selected,
                              onChanged: (_) {
                                setState(() {
                                  if (selected) {
                                    _selectedTags.remove(tag);
                                  } else {
                                    _selectedTags.add(tag);
                                  }
                                });
                              },
                            )
                          : CircleAvatar(radius: 6, backgroundColor: color),
                      title: Text(
                        '#$tag',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        l10n.s.libTagPoolItemSub(
                          cat?.name ?? l10n.s.libTagUngrouped,
                          '$count',
                        ),
                        style: TextStyle(fontSize: 12, color: tokens.mutedText),
                      ),
                      trailing: _selectionMode
                          ? null
                          : const Icon(Icons.more_horiz_rounded, size: 18),
                      onTap: () {
                        if (_selectionMode) {
                          setState(() {
                            if (selected) {
                              _selectedTags.remove(tag);
                            } else {
                              _selectedTags.add(tag);
                            }
                          });
                        } else {
                          _handleSingleTagAction(tag, cat);
                        }
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(appPreferencesProvider);
    final tokens = AppThemeTokens.of(context);
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final taxonomy = prefs.effectiveTagTaxonomy;

    return PopScope(
      canPop: !_selectionMode,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _selectionMode) {
          setState(() {
            _selectionMode = false;
            _selectedTags.clear();
          });
        }
      },
      child: Scaffold(
      appBar: AppBar(
        title: Text(
          _selectionMode
              ? l10n.s.libTagSelectedCount('${_selectedTags.length}')
              : l10n.s.libTagManagerTitle,
        ),
        actions: [
          IconButton(
            tooltip: _selectionMode
                ? l10n.exitBatchSelect
                : l10n.s.libTagMultiSelectTooltip,
            icon: Icon(
              _selectionMode ? Icons.close : Icons.checklist_rounded,
            ),
            onPressed: () {
              setState(() {
                _selectionMode = !_selectionMode;
                if (!_selectionMode) _selectedTags.clear();
              });
              if (_selectionMode && _tabController.index != 1) {
                _tabController.animateTo(1);
              }
            },
          ),
          IconButton(
            tooltip: l10n.s.libTagBatchCreateCatsTitle,
            icon: const Icon(Icons.create_new_folder_outlined),
            onPressed: _showBatchCreateCategoriesDialog,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              text: l10n.s.libTagCatGroupHeader('${taxonomy.categories.length}'),
            ),
            Tab(
              text: l10n.s.libTagPoolTab(
                '${sanitizeMediaTags([...taxonomy.allConfiguredTags(), ..._usageCounts.keys]).length}',
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _selectionMode
          ? SafeArea(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: surfaceColor,
                  border: Border(
                    top: BorderSide(color: tokens.hairlineSeparator),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _selectedTags.isEmpty
                            ? null
                            : _batchMoveSelectedTags,
                        icon: const Icon(
                          Icons.drive_file_move_outlined,
                          size: 18,
                        ),
                        label: Text(l10n.s.libTagMoveCatBtn),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _selectedTags.length < 2
                            ? null
                            : _batchMergeSelectedTags,
                        icon: const Icon(Icons.merge_type_rounded, size: 18),
                        label: Text(l10n.s.libTagMergeBtn),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                        ),
                        onPressed: _selectedTags.isEmpty
                            ? null
                            : _batchDeleteSelectedTags,
                        icon: const Icon(Icons.delete_outline, size: 18),
                        label: Text(l10n.s.libTagCleanupBtn),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : null,
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildCategoriesTab(context, prefs, taxonomy, l10n),
                _buildTagsTab(context, taxonomy, l10n),
              ],
            ),
    ),
    );
  }
}

class _BatchInputDialog extends StatefulWidget {
  const _BatchInputDialog({
    required this.title,
    required this.subtitle,
    required this.hintText,
    required this.actionLabel,
    required this.parser,
    this.chipPrefix = '',
  });

  final String title;
  final String subtitle;
  final String hintText;
  final String actionLabel;
  final String chipPrefix;
  final List<String> Function(String raw) parser;

  @override
  State<_BatchInputDialog> createState() => _BatchInputDialogState();
}

class _BatchInputDialogState extends State<_BatchInputDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final parsed = widget.parser(_controller.text);
    return AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.surface,
      title: Text(widget.title),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.subtitle,
                style: TextStyle(fontSize: 12, color: tokens.mutedText),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _controller,
                autofocus: true,
                maxLines: 4,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  border: const OutlineInputBorder(),
                ),
              ),
              if (parsed.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  l10n.s.libTagParsedCount('${parsed.length}'),
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final item in parsed)
                      Chip(
                        label: Text(
                          '${widget.chipPrefix}$item',
                          style: const TextStyle(fontSize: 12),
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.s.commonCancel),
        ),
        FilledButton(
          onPressed:
              parsed.isEmpty ? null : () => Navigator.of(context).pop(parsed),
          child: Text('${widget.actionLabel} (${parsed.length})'),
        ),
      ],
    );
  }
}

class _SingleTextInputDialog extends StatefulWidget {
  const _SingleTextInputDialog({
    required this.title,
    required this.labelText,
    required this.initialValue,
  });

  final String title;
  final String labelText;
  final String initialValue;

  @override
  State<_SingleTextInputDialog> createState() => _SingleTextInputDialogState();
}

class _SingleTextInputDialogState extends State<_SingleTextInputDialog> {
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
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: InputDecoration(
          labelText: widget.labelText,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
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

class _MergeTagsDialog extends StatefulWidget {
  const _MergeTagsDialog({required this.selectedTags});

  final List<String> selectedTags;

  @override
  State<_MergeTagsDialog> createState() => _MergeTagsDialogState();
}

class _MergeTagsDialogState extends State<_MergeTagsDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.selectedTags.first);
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
      title: Text(l10n.s.libTagMergeDialogTitle('${widget.selectedTags.length}')),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.s.libTagMergeDialogSub,
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final t in widget.selectedTags)
                  Chip(
                    label: Text('#$t', style: const TextStyle(fontSize: 12)),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                labelText: l10n.s.libTagMergeTargetLabel,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.s.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: Text(l10n.s.libTagMergeConfirmBtn),
        ),
      ],
    );
  }
}

class _AiTemplateDialog extends StatefulWidget {
  const _AiTemplateDialog({
    required this.sampleTags,
    required this.sampleTitles,
    required this.onGenerate,
  });

  final List<String> sampleTags;
  final List<String> sampleTitles;
  final Future<List<TagCategory>> Function(
    String description,
    List<String> sampleTags,
    List<String> sampleTitles,
  ) onGenerate;

  @override
  State<_AiTemplateDialog> createState() => _AiTemplateDialogState();
}

class _AiTemplateDialogState extends State<_AiTemplateDialog> {
  final TextEditingController _controller = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final cats = await widget.onGenerate(
        _controller.text,
        widget.sampleTags,
        widget.sampleTitles,
      );
      if (!mounted) return;
      if (cats.isEmpty) {
        setState(() {
          _busy = false;
          _error = AppLocalizations.of(context).s.libTagAiTplEmptyErr;
        });
        return;
      }
      Navigator.of(context).pop(cats);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = AppLocalizations.of(context).s.libTagAiTplGenFailed('$e');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    return AlertDialog(
      title: Text(l10n.s.libTagAiTplDialogTitle),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.s.libTagAiTplDialogSub,
                style: TextStyle(fontSize: 12, color: tokens.mutedText),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _controller,
                maxLines: 3,
                enabled: !_busy,
                decoration: InputDecoration(
                  hintText: l10n.s.libTagAiTplDialogHint,
                  border: const OutlineInputBorder(),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: const TextStyle(fontSize: 12, color: Colors.redAccent),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.s.commonCancel),
        ),
        FilledButton.icon(
          onPressed: _busy ? null : _submit,
          icon: _busy
              ? const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.auto_awesome, size: 16),
          label: Text(
            _busy ? l10n.s.libTagAiTplGenerating : l10n.s.libTagAiTplGenAndMerge,
          ),
        ),
      ],
    );
  }
}
