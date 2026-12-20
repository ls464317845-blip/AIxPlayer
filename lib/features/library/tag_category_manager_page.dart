import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/pro_features.dart';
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
    final result = await showDialog<List<String>>(
      context: context,
      builder: (_) => _BatchInputDialog(
        title: '批量创建分类组',
        subtitle: '支持换行、逗号或顿号分隔，一次创建多个分类组：',
        hintText: '例如：题材, 风格, 人物\n或每行一个分类名称',
        actionLabel: '创建',
        parser: parseBatchCategoryNames,
      ),
    );
    if (result == null || result.isEmpty) return;
    ref.read(appPreferencesProvider.notifier).addCategoriesBatch(result);
    _showSnack('已批量添加 ${result.length} 个分类组');
  }

  Future<void> _showBatchAddTagsDialog(TagCategory category) async {
    final result = await showDialog<List<String>>(
      context: context,
      builder: (_) => _BatchInputDialog(
        title: '批量添加标签到「${category.name}」',
        subtitle: '支持逗号、顿号、#号或换行分隔，一次导入多个标签（原在其他分类的标签将自动移动到本分类）：',
        hintText: '例如：动作, 科幻, 悬疑\n或 #剧情 #高画质',
        actionLabel: '添加',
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
    _showSnack('已添加 ${result.length} 个标签到「${category.name}」');
  }

  Future<void> _showRenameCategoryDialog(TagCategory category) async {
    final newName = await showDialog<String>(
      context: context,
      builder: (_) => _SingleTextInputDialog(
        title: '重命名分类',
        labelText: '分类名称',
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
        title: Text('选择「${category.name}」色标'),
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
    final tokens = AppThemeTokens.of(context);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetCtx) => StatefulBuilder(
        builder: (ctx, setSheetState) => ConstrainedBox(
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
                    const Expanded(
                      child: Text(
                        '套用分类模板',
                        style: TextStyle(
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
                      label: const Text('AI 生成模板'),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    '追加合并到现有分类（推荐）',
                    style: TextStyle(fontSize: 13.5),
                  ),
                  subtitle: Text(
                    mergeWithExisting
                        ? '保留已有分类和标签，仅补充模板中的新项'
                        : '将清空当前自定义分类并替换为所选模板',
                    style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
                  ),
                  value: mergeWithExisting,
                  onChanged: (v) => setSheetState(() => mergeWithExisting = v),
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
                                      _showSnack('已套用「${tpl.title}」模板');
                                    },
                                    child: const Text('套用'),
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
                                        style: const TextStyle(fontSize: 11.5),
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
        ),
      ),
    );
  }

  Future<void> _showAiGenerateTemplateDialog() async {
    if (!ref.read(proEntitlementProvider).canUseAiSuite) {
      await showProFeatureDialog(
        context,
        featureName: 'AI 一键生成分类模板',
        description:
            'AI 根据片库内容智能生成分类模板将在 Pro 版本中开放。内置模板与手动分类/标签管理保持免费使用。',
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
    _showSnack('已通过 AI 生成并合并 ${generated.length} 个分类组');
  }

  Future<void> _batchMoveSelectedTags() async {
    if (_selectedTags.isEmpty) return;
    final taxonomy = ref.read(appPreferencesProvider).effectiveTagTaxonomy;
    if (taxonomy.categories.isEmpty) {
      _showSnack('请先创建至少一个分类组');
      return;
    }
    final targetId = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                '将选中的 ${_selectedTags.length} 个标签移动到',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            for (final cat in taxonomy.categories)
              ListTile(
                leading: CircleAvatar(
                  radius: 8,
                  backgroundColor: Color(cat.colorValue),
                ),
                title: Text(cat.name),
                subtitle: Text('已有 ${cat.tags.length} 个标签'),
                onTap: () => Navigator.pop(ctx, cat.id),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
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
    _showSnack('已移动 $movedCount 个标签');
  }

  Future<void> _batchMergeSelectedTags() async {
    if (_selectedTags.length < 2) {
      _showSnack('请至少选择 2 个标签再合并');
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
    _showSnack('已将 ${selectedList.length} 个标签合并为 #$targetTag');
  }

  Future<void> _batchDeleteSelectedTags() async {
    if (_selectedTags.isEmpty) return;
    final targets = _selectedTags.toList();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('确认批量删除标签'),
        content: Text(
          '将从分类和所有视频中移除选中的 ${targets.length} 个标签（不会删除视频文件本身）。确定继续？',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('移除'),
          ),
        ],
      ),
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
    _showSnack('已清理 ${targets.length} 个标签');
  }

  Future<void> _handleSingleTagAction(String tag, TagCategory? currentCat) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                '#$tag',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                '当前分类：${currentCat?.name ?? TagTaxonomy.ungroupedName} · 关联 ${_usageCounts[tag] ?? 0} 个视频',
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.drive_file_move_outlined),
              title: const Text('移动到其他分类'),
              onTap: () => Navigator.pop(ctx, 'move'),
            ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('重命名（同步所有视频）'),
              onTap: () => Navigator.pop(ctx, 'rename'),
            ),
            if (currentCat != null)
              ListTile(
                leading: const Icon(Icons.link_off_outlined),
                title: const Text('移出当前分类（保留在未分组）'),
                onTap: () => Navigator.pop(ctx, 'ungroup'),
              ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.redAccent),
              title: const Text(
                '从所有视频彻底移除',
                style: TextStyle(color: Colors.redAccent),
              ),
              onTap: () => Navigator.pop(ctx, 'delete'),
            ),
          ],
        ),
      ),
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
            title: '重命名标签',
            labelText: '新标签名',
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
          _showSnack('已将 #$tag 重命名为 #$next');
        }
        break;
      case 'ungroup':
        ref.read(appPreferencesProvider.notifier).removeTagFromCategories(tag);
        _showSnack('已将 #$tag 移出分类');
        break;
      case 'delete':
        await ref.read(mediaStatsRepositoryProvider).deleteTagGlobally(tag);
        ref.read(appPreferencesProvider.notifier).removeTagFromCategories(tag);
        await ref.read(feedControllerProvider.notifier).reloadFromRepository();
        await _loadUsageCounts();
        _showSnack('已从所有视频移除 #$tag');
        break;
    }
  }

  Widget _buildCategoriesTab(
    BuildContext context,
    AppPreferences prefs,
    TagTaxonomy taxonomy,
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
                  const Expanded(
                    child: Text(
                      'AI 识片分类策略',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _showAiGenerateTemplateDialog,
                    icon: const Icon(Icons.auto_fix_high, size: 16),
                    label: const Text('AI 建模板'),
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
                style: TextStyle(fontSize: 12, color: tokens.mutedText),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Text(
              '分类组 (${taxonomy.categories.length})',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: _showTemplatesSheet,
              icon: const Icon(Icons.style_outlined, size: 18),
              label: const Text('模板'),
            ),
            TextButton.icon(
              onPressed: _showBatchCreateCategoriesDialog,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('批量新建'),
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
                        padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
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
                                    '${cat.tags.length} 个标签 · 点击${expanded ? '收起' : '展开'}',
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
                                  _showSnack('已删除分类「${cat.name}」');
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'batch_tags',
                                  child: Text('批量添加标签'),
                                ),
                                PopupMenuItem(
                                  value: 'rename',
                                  child: Text('重命名分类'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('删除分类'),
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
                                '暂无标签，点击下方按钮批量添加',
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
                              alignment: Alignment.centerLeft,
                              child: TextButton.icon(
                                onPressed: () => _showBatchAddTagsDialog(cat),
                                icon: const Icon(Icons.playlist_add, size: 18),
                                label: const Text('批量加标签'),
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

  Widget _buildTagsTab(BuildContext context, TagTaxonomy taxonomy) {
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
              hintText: '搜索标签名…',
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
                label: Text('全部 (${allTags.length})'),
                selected: _tagFilter == _TagPoolFilter.all,
                onSelected: (_) =>
                    setState(() => _tagFilter = _TagPoolFilter.all),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text('未分组 (${ungrouped.length})'),
                selected: _tagFilter == _TagPoolFilter.ungrouped,
                onSelected: (_) =>
                    setState(() => _tagFilter = _TagPoolFilter.ungrouped),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text('0视频空标签 (${unused.length})'),
                selected: _tagFilter == _TagPoolFilter.unused,
                onSelected: (_) =>
                    setState(() => _tagFilter = _TagPoolFilter.unused),
              ),
              const SizedBox(width: 8),
              if (visibleTags.isNotEmpty)
                ActionChip(
                  avatar: const Icon(Icons.select_all, size: 16),
                  label: const Text('全选当前'),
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
                    '当前筛选下没有标签',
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
                        '${cat?.name ?? TagTaxonomy.ungroupedName} · $count 个视频',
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
          _selectionMode ? '已选 ${_selectedTags.length} 个' : '分类与标签',
        ),
        actions: [
          IconButton(
            tooltip: _selectionMode ? '退出多选' : '多选整理',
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
            tooltip: '批量创建分类组',
            icon: const Icon(Icons.create_new_folder_outlined),
            onPressed: _showBatchCreateCategoriesDialog,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: '分类组 (${taxonomy.categories.length})'),
            Tab(
              text:
                  '标签库 (${sanitizeMediaTags([...taxonomy.allConfiguredTags(), ..._usageCounts.keys]).length})',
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
                        label: const Text('移动分类'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _selectedTags.length < 2
                            ? null
                            : _batchMergeSelectedTags,
                        icon: const Icon(Icons.merge_type_rounded, size: 18),
                        label: const Text('合并'),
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
                        label: const Text('清理'),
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
                _buildCategoriesTab(context, prefs, taxonomy),
                _buildTagsTab(context, taxonomy),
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
    final tokens = AppThemeTokens.of(context);
    final parsed = widget.parser(_controller.text);
    return AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.surface,
      title: Text(widget.title),
      content: SizedBox(
        width: 360,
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
                  '识别到 ${parsed.length} 项：',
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
          child: const Text('取消'),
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
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: const Text('保存'),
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
    return AlertDialog(
      title: Text('合并 ${widget.selectedTags.length} 个标签'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '以下标签将合并为一个统一标签，并同步更新所有视频记录：',
              style: TextStyle(fontSize: 12),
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
              decoration: const InputDecoration(
                labelText: '合并后的目标标签名',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: const Text('确认合并'),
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
          _error = 'AI 未返回有效分类结构，请补充描述后重试';
        });
        return;
      }
      Navigator.of(context).pop(cats);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = '生成失败：$e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    return AlertDialog(
      title: const Text('AI 智能生成分类方案'),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '输入你的片库类型或偏好（可留空，AI 会结合现有视频标题和标签自动设计分类组与标签）：',
              style: TextStyle(fontSize: 12, color: tokens.mutedText),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _controller,
              maxLines: 3,
              enabled: !_busy,
              decoration: const InputDecoration(
                hintText: '例如：二次元番剧与MMD、户外露营Vlog、欧美科幻电影…',
                border: OutlineInputBorder(),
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
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: const Text('取消'),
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
          label: Text(_busy ? '生成中…' : '生成并合并'),
        ),
      ],
    );
  }
}
