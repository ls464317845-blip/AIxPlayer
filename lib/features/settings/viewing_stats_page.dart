import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/media_item.dart';
import '../../core/models/tag_category.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';

/// Viewing preferences, watch-time estimation, category/tag affinity, and
/// storage breakdown report accessible from Settings.
class ViewingStatsPage extends ConsumerStatefulWidget {
  const ViewingStatsPage({super.key});

  @override
  ConsumerState<ViewingStatsPage> createState() => _ViewingStatsPageState();
}

class _ViewingStatsPageState extends ConsumerState<ViewingStatsPage> {
  List<MediaItem> _items = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    setState(() => _loading = true);
    try {
      final items = await ref.read(mediaStatsRepositoryProvider).queryLibrary();
      if (!mounted) return;
      setState(() {
        _items = items;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  String _formatDurationHours(int totalMs) {
    if (totalMs <= 0) return '0 分钟';
    final totalMinutes = (totalMs / 60000).round();
    if (totalMinutes < 60) return '$totalMinutes 分钟';
    final hours = totalMinutes ~/ 60;
    final mins = totalMinutes % 60;
    return mins == 0 ? '$hours 小时' : '$hours 小时 $mins 分';
  }

  String _formatBytes(int bytes) {
    if (bytes <= 0) return '0 B';
    const units = ['B', 'KB', 'MB', 'GB', 'TB'];
    var val = bytes.toDouble();
    var idx = 0;
    while (val >= 1024 && idx < units.length - 1) {
      val /= 1024;
      idx++;
    }
    return '${val.toStringAsFixed(idx >= 2 ? 1 : 0)} ${units[idx]}';
  }

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final accent = Theme.of(context).colorScheme.primary;
    final taxonomy = ref.watch(appPreferencesProvider).effectiveTagTaxonomy;

    final totalVideos = _items.length;
    final totalPlays = _items.fold<int>(0, (s, e) => s + e.playCount);
    final favCount = _items.where((e) => e.isFavorite).length;
    final playedItems = _items.where((e) => e.playCount > 0).toList();
    final avgCompletion = playedItems.isEmpty
        ? 0.0
        : playedItems.fold<double>(0.0, (s, e) => s + e.completionRate) /
            playedItems.length;

    var estimatedWatchMs = 0;
    var localCount = 0;
    var localBytes = 0;
    var networkCount = 0;
    var networkBytes = 0;

    final tagScores = <String, double>{};
    final tagVideoCounts = <String, int>{};
    final categoryScores = <String, double>{};

    for (final item in _items) {
      if (item.sourceType == MediaSourceType.local) {
        localCount++;
        localBytes += item.sizeBytes;
      } else {
        networkCount++;
        networkBytes += item.sizeBytes;
      }

      if (item.durationMs > 0 && item.playCount > 0) {
        final fullRepeats = (item.playCount - 1).clamp(0, 999);
        final currentFrac = item.completionRate.clamp(0.05, 1.0);
        estimatedWatchMs +=
            (item.durationMs * (fullRepeats + currentFrac)).round();
      }

      final affinity = item.playCount * (0.5 + item.completionRate) +
          (item.isFavorite ? 3.0 : 0.0) -
          (item.isDisliked ? 2.0 : 0.0);
      if (affinity > 0) {
        final seenCats = <String>{};
        for (final tag in item.tags) {
          tagScores[tag] = (tagScores[tag] ?? 0) + affinity;
          tagVideoCounts[tag] = (tagVideoCounts[tag] ?? 0) + 1;
          final cat = taxonomy.categoryForTag(tag);
          final catName = cat?.name ?? TagTaxonomy.ungroupedName;
          if (seenCats.add(catName)) {
            categoryScores[catName] =
                (categoryScores[catName] ?? 0) + affinity;
          }
        }
      }
    }

    final topTags = tagScores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topCategories = categoryScores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topRewatched = [...playedItems]
      ..sort((a, b) {
        final cmp = b.playCount.compareTo(a.playCount);
        return cmp != 0
            ? cmp
            : b.completionRate.compareTo(a.completionRate);
      });

    final maxTagScore = topTags.isEmpty ? 1.0 : topTags.first.value;
    final maxCatScore =
        topCategories.isEmpty ? 1.0 : topCategories.first.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('观影偏好与统计报告'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: [
                // Overview Grid
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: tokens.hairlineSeparator),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.analytics_outlined,
                              size: 18, color: accent),
                          const SizedBox(width: 8),
                          const Text(
                            '观影总览',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: _MetricTile(
                              label: '估算累计观影',
                              value: _formatDurationHours(estimatedWatchMs),
                              accent: accent,
                            ),
                          ),
                          Expanded(
                            child: _MetricTile(
                              label: '累计播放次数',
                              value: '$totalPlays 次',
                              accent: accent,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _MetricTile(
                              label: '平均完播率',
                              value: '${(avgCompletion * 100).round()}%',
                              accent: accent,
                            ),
                          ),
                          Expanded(
                            child: _MetricTile(
                              label: '收藏数量 / 占比',
                              value: totalVideos == 0
                                  ? '0'
                                  : '$favCount (${((favCount / totalVideos) * 100).round()}%)',
                              accent: accent,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Category Preference
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: tokens.hairlineSeparator),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '偏好分类排行',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '综合播放次数、完播率与收藏权重计算',
                        style: TextStyle(fontSize: 12, color: tokens.mutedText),
                      ),
                      const SizedBox(height: 12),
                      if (topCategories.isEmpty)
                        Text(
                          '暂无足够观影与分类数据',
                          style:
                              TextStyle(fontSize: 12.5, color: tokens.mutedText),
                        )
                      else
                        for (final entry in topCategories.take(6)) ...[
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  entry.key,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text(
                                '${((entry.value / maxCatScore) * 100).round()}% 匹配',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: tokens.mutedText,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          LinearProgressIndicator(
                            value: (entry.value / maxCatScore).clamp(0.05, 1.0),
                            minHeight: 6,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          const SizedBox(height: 10),
                        ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Tag Preference
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: tokens.hairlineSeparator),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '高频偏好标签 Top 8',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (topTags.isEmpty)
                        Text(
                          '暂无标签观影记录',
                          style:
                              TextStyle(fontSize: 12.5, color: tokens.mutedText),
                        )
                      else
                        for (final entry in topTags.take(8)) ...[
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '#${entry.key} (${tagVideoCounts[entry.key] ?? 0} 部)',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                              Text(
                                '${((entry.value / maxTagScore) * 100).round()}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: tokens.mutedText,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: (entry.value / maxTagScore).clamp(0.05, 1.0),
                            minHeight: 5,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          const SizedBox(height: 8),
                        ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Storage Distribution
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: tokens.hairlineSeparator),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '片库构成与容量',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _MetricTile(
                              label: '本地库',
                              value: '$localCount 部 · ${_formatBytes(localBytes)}',
                              accent: accent,
                            ),
                          ),
                          Expanded(
                            child: _MetricTile(
                              label: '网络库 (NAS)',
                              value:
                                  '$networkCount 部 · ${_formatBytes(networkBytes)}',
                              accent: accent,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (topRewatched.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: tokens.hairlineSeparator),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '最常重温 Top 5',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        for (final item in topRewatched.take(5))
                          ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              item.isFavorite
                                  ? Icons.star_rounded
                                  : Icons.play_circle_outline_rounded,
                              color: item.isFavorite ? Colors.amber : accent,
                            ),
                            title: Text(
                              item.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              '播放 ${item.playCount} 次 · 完播 ${(item.completionRate * 100).round()}%',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: tokens.mutedText,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: tokens.mutedText),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: accent,
          ),
        ),
      ],
    );
  }
}
