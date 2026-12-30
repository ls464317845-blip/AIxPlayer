import 'dart:convert';

import '../l10n/app_localizations.dart';
import '../storage/media_stats_repository.dart';

/// Controls how AI tagging interacts with user-defined categories and tags.
enum AiClassificationMode {
  /// AI may only pick from existing user-configured categories/tags.
  strict,

  /// AI prioritizes existing categories/tags and may add new ones if needed.
  preferExisting,

  /// AI freely generates tags without restriction.
  free,
}

extension AiClassificationModeX on AiClassificationMode {
  String get label => switch (this) {
        AiClassificationMode.strict => '严格限定已有',
        AiClassificationMode.preferExisting => '优先已有 + 少量补充',
        AiClassificationMode.free => '自由生成',
      };

  String get description => switch (this) {
        AiClassificationMode.strict =>
          '仅从已勾选分类的预设标签中归类，绝不自造新标签；无匹配时不强行打标。',
        AiClassificationMode.preferExisting =>
          '优先匹配已有分类与标签，仅在明显缺失时补充 1~2 个新标签。',
        AiClassificationMode.free => '完全由 AI 根据画面和标题自由总结生成标签。',
      };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
        AiClassificationMode.strict => l10n.s.aiModeStrict,
        AiClassificationMode.preferExisting => l10n.s.aiModePreferExisting,
        AiClassificationMode.free => l10n.s.aiModeFree,
      };

  String localizedDescription(AppLocalizations l10n) => switch (this) {
        AiClassificationMode.strict => l10n.s.aiModeStrictDesc,
        AiClassificationMode.preferExisting => l10n.s.aiModePreferExistingDesc,
        AiClassificationMode.free => l10n.s.aiModeFreeDesc,
      };
}

/// Parses batch tag input separated by commas, Chinese commas, semicolons,
/// Chinese enumeration commas, newlines, or `#tag` tokens.
List<String> parseBatchTagInput(String raw) {
  final normalized = raw.replaceAll('#', ',');
  final parts = normalized.split(RegExp(r'[\n\r,，;；、]+'));
  return sanitizeMediaTags(parts);
}

/// Parses batch category names separated by commas, newlines, or semicolons.
List<String> parseBatchCategoryNames(String raw) {
  final parts = raw.split(RegExp(r'[\n\r,，;；、]+'));
  final seen = <String>{};
  final result = <String>[];
  for (final part in parts) {
    final trimmed = part.trim();
    if (trimmed.isEmpty || trimmed == TagTaxonomy.ungroupedName) continue;
    if (seen.add(trimmed.toLowerCase())) {
      result.add(trimmed);
    }
  }
  return List<String>.unmodifiable(result);
}

/// A named category group that holds curated tags.
class TagCategory {
  const TagCategory({
    required this.id,
    required this.name,
    required this.colorValue,
    this.aiEnabled = true,
    this.tags = const [],
  });

  final String id;
  final String name;
  final int colorValue;
  final bool aiEnabled;
  final List<String> tags;

  TagCategory copyWith({
    String? id,
    String? name,
    int? colorValue,
    bool? aiEnabled,
    List<String>? tags,
  }) {
    return TagCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      aiEnabled: aiEnabled ?? this.aiEnabled,
      tags: tags ?? this.tags,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'colorValue': colorValue,
        'aiEnabled': aiEnabled,
        'tags': tags,
      };

  factory TagCategory.fromJson(Map<String, dynamic> json) {
    final rawTags = json['tags'];
    final tags = rawTags is List
        ? sanitizeMediaTags(rawTags.map((e) => e.toString()))
        : const <String>[];
    return TagCategory(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString().trim(),
      colorValue: json['colorValue'] is int
          ? json['colorValue'] as int
          : 0xFF38BDF8,
      aiEnabled: json['aiEnabled'] is bool ? json['aiEnabled'] as bool : true,
      tags: tags,
    );
  }
}

/// Two-tier taxonomy: Category Groups -> Tags, plus an implicit `未分组` bucket
/// for any legacy or uncategorized tags found on media items.
class TagTaxonomy {
  const TagTaxonomy({
    this.categories = const [],
    this.initialized = false,
  });

  static const String ungroupedId = '__ungrouped__';
  static const String ungroupedName = '未分组';

  static const List<int> paletteColors = [
    0xFF38BDF8, // Sky
    0xFF34D399, // Emerald
    0xFFA78BFA, // Violet
    0xFFF472B6, // Pink
    0xFFFBBF24, // Amber
    0xFFFB7185, // Rose
    0xFF60A5FA, // Blue
    0xFF2DD4BF, // Teal
  ];

  final List<TagCategory> categories;
  final bool initialized;

  factory TagTaxonomy.defaultPreset() {
    return const TagTaxonomy(
      initialized: true,
      categories: [
        TagCategory(
          id: 'cat_genre',
          name: '题材',
          colorValue: 0xFF38BDF8,
          aiEnabled: true,
        ),
        TagCategory(
          id: 'cat_style',
          name: '风格',
          colorValue: 0xFFA78BFA,
          aiEnabled: true,
        ),
        TagCategory(
          id: 'cat_people',
          name: '人物',
          colorValue: 0xFFF472B6,
          aiEnabled: true,
        ),
        TagCategory(
          id: 'cat_quality',
          name: '画质/来源',
          colorValue: 0xFFFBBF24,
          aiEnabled: false,
        ),
      ],
    );
  }

  TagTaxonomy copyWith({
    List<TagCategory>? categories,
    bool? initialized,
  }) {
    return TagTaxonomy(
      categories: categories ?? this.categories,
      initialized: initialized ?? this.initialized,
    );
  }

  String toJsonString() => jsonEncode({
        'initialized': initialized,
        'categories': categories.map((c) => c.toJson()).toList(growable: false),
      });

  factory TagTaxonomy.fromJsonString(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return TagTaxonomy.defaultPreset();
    }
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final rawCats = decoded['categories'] as List<dynamic>? ?? const [];
      final categories = rawCats
          .whereType<Map<String, dynamic>>()
          .map(TagCategory.fromJson)
          .where((c) => c.id.isNotEmpty && c.name.isNotEmpty)
          .toList(growable: false);
      return TagTaxonomy(
        initialized: decoded['initialized'] as bool? ?? true,
        categories: categories,
      );
    } catch (_) {
      return TagTaxonomy.defaultPreset();
    }
  }

  /// Finds the [TagCategory] containing [tag] (case-insensitive), or `null`.
  TagCategory? categoryForTag(String tag) {
    final lower = tag.trim().toLowerCase();
    if (lower.isEmpty) return null;
    for (final cat in categories) {
      for (final t in cat.tags) {
        if (t.toLowerCase() == lower) {
          return cat;
        }
      }
    }
    return null;
  }

  /// Returns all tags present in [allKnownTags] that do not belong to any
  /// configured [TagCategory].
  List<String> ungroupedTags(Iterable<String> allKnownTags) {
    final assignedLower = <String>{};
    for (final cat in categories) {
      for (final t in cat.tags) {
        assignedLower.add(t.toLowerCase());
      }
    }
    final result = <String>[];
    final seen = <String>{};
    for (final tag in sanitizeMediaTags(allKnownTags)) {
      final lower = tag.toLowerCase();
      if (!assignedLower.contains(lower) && seen.add(lower)) {
        result.add(tag);
      }
    }
    return List<String>.unmodifiable(result);
  }

  /// All unique tags configured across all categories.
  List<String> allConfiguredTags() {
    return sanitizeMediaTags([
      for (final cat in categories) ...cat.tags,
    ]);
  }

  /// Map of `categoryName -> tags` for categories where `aiEnabled == true`.
  Map<String, List<String>> allowedAiCategories() {
    final map = <String, List<String>>{};
    for (final cat in categories) {
      if (!cat.aiEnabled || cat.tags.isEmpty) continue;
      map[cat.name] = cat.tags;
    }
    return map;
  }

  /// Expands selected category IDs and selected individual tags into a
  /// deduplicated list of tag names for querying the library.
  List<String> expandFilterTags({
    required Set<String> selectedCategoryIds,
    required Set<String> selectedTags,
    required Iterable<String> allKnownTags,
  }) {
    final expanded = <String>[...selectedTags];
    for (final cat in categories) {
      if (selectedCategoryIds.contains(cat.id)) {
        expanded.addAll(cat.tags);
      }
    }
    if (selectedCategoryIds.contains(ungroupedId)) {
      expanded.addAll(ungroupedTags(allKnownTags));
    }
    return sanitizeMediaTags(expanded);
  }

  /// Applies a [TagTaxonomyTemplate] either by merging into existing categories
  /// (preserving user customizations) or replacing the taxonomy entirely.
  TagTaxonomy applyCategories(
    List<TagCategory> incoming, {
    bool mergeWithExisting = true,
  }) {
    if (!mergeWithExisting) {
      return TagTaxonomy(
        initialized: true,
        categories: List<TagCategory>.unmodifiable(incoming),
      );
    }
    final next = [...categories];
    final byLowerName = <String, int>{
      for (var i = 0; i < next.length; i++) next[i].name.toLowerCase(): i,
    };
    for (final item in incoming) {
      final key = item.name.trim().toLowerCase();
      if (key.isEmpty || key == ungroupedName) continue;
      final existingIdx = byLowerName[key];
      if (existingIdx != null) {
        final existing = next[existingIdx];
        next[existingIdx] = existing.copyWith(
          tags: sanitizeMediaTags([...existing.tags, ...item.tags]),
        );
      } else {
        byLowerName[key] = next.length;
        next.add(item);
      }
    }
    return TagTaxonomy(
      initialized: true,
      categories: List<TagCategory>.unmodifiable(next),
    );
  }
}

/// Curated preset template for one-tap category/tag setup.
class TagTaxonomyTemplate {
  const TagTaxonomyTemplate({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.categories,
  });

  final String id;
  final String title;
  final String subtitle;
  final List<TagCategory> categories;

  static const List<TagTaxonomyTemplate> builtInTemplates = [
    TagTaxonomyTemplate(
      id: 'tpl_movies',
      title: '影视大片库',
      subtitle: '适合电影、剧集、动漫与 NAS 影音收藏',
      categories: [
        TagCategory(
          id: 'cat_movie_genre',
          name: '题材',
          colorValue: 0xFF38BDF8,
          aiEnabled: true,
          tags: ['动作', '科幻', '悬疑', '剧情', '喜剧', '动画', '纪录片'],
        ),
        TagCategory(
          id: 'cat_movie_region',
          name: '地区/年代',
          colorValue: 0xFFA78BFA,
          aiEnabled: true,
          tags: ['国产', '欧美', '日韩', '经典老片', '新片'],
        ),
        TagCategory(
          id: 'cat_movie_quality',
          name: '画质规格',
          colorValue: 0xFFFBBF24,
          aiEnabled: false,
          tags: ['4K', '1080P', 'HDR', '杜比视界'],
        ),
        TagCategory(
          id: 'cat_movie_status',
          name: '观看状态',
          colorValue: 0xFF34D399,
          aiEnabled: false,
          tags: ['待看', '二刷神作', '下饭'],
        ),
      ],
    ),
    TagTaxonomyTemplate(
      id: 'tpl_short_video',
      title: '短视频 / 日常记录',
      subtitle: '适合手机相册、Vlog、旅行与随手拍视频',
      categories: [
        TagCategory(
          id: 'cat_sv_type',
          name: '内容类型',
          colorValue: 0xFF38BDF8,
          aiEnabled: true,
          tags: ['旅行', '美食', '萌宠', '探店', '运动', '搞笑'],
        ),
        TagCategory(
          id: 'cat_sv_scene',
          name: '场景/氛围',
          colorValue: 0xFF2DD4BF,
          aiEnabled: true,
          tags: ['户外', '夜景', '海边', '室内', '日落'],
        ),
        TagCategory(
          id: 'cat_sv_people',
          name: '人物/关系',
          colorValue: 0xFFF472B6,
          aiEnabled: true,
          tags: ['家人', '朋友', '独处', '聚会'],
        ),
      ],
    ),
    TagTaxonomyTemplate(
      id: 'tpl_private',
      title: '精选私藏库',
      subtitle: '适合高颜值、写真、舞蹈或个人私密分类',
      categories: [
        TagCategory(
          id: 'cat_priv_theme',
          name: '主题风格',
          colorValue: 0xFFF472B6,
          aiEnabled: true,
          tags: ['颜值', '舞蹈', '氛围感', '纯欲', '御姐', '甜美'],
        ),
        TagCategory(
          id: 'cat_priv_scene',
          name: '场景/穿搭',
          colorValue: 0xFFA78BFA,
          aiEnabled: true,
          tags: ['室内', '夜景', 'COS', '健身', '泳装'],
        ),
        TagCategory(
          id: 'cat_priv_rating',
          name: '收藏评级',
          colorValue: 0xFFFB7185,
          aiEnabled: false,
          tags: ['SSS必藏', '高画质', '极品'],
        ),
      ],
    ),
    TagTaxonomyTemplate(
      id: 'tpl_learning',
      title: '教程 / 知识库',
      subtitle: '适合公开课、技术教程、健身训练与资料归档',
      categories: [
        TagCategory(
          id: 'cat_edu_domain',
          name: '领域',
          colorValue: 0xFF60A5FA,
          aiEnabled: true,
          tags: ['编程', '设计', '摄影剪辑', '英语', '健身', '理财'],
        ),
        TagCategory(
          id: 'cat_edu_level',
          name: '难度',
          colorValue: 0xFF34D399,
          aiEnabled: true,
          tags: ['入门', '进阶', '实战', '速成'],
        ),
        TagCategory(
          id: 'cat_edu_progress',
          name: '进度',
          colorValue: 0xFFFBBF24,
          aiEnabled: false,
          tags: ['未学', '学习中', '已掌握'],
        ),
      ],
    ),
  ];
}
