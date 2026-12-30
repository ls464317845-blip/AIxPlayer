import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/models/media_item.dart';
import '../../core/models/tag_category.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import '../feed/standalone_player_page.dart';

enum _StatsRankTab { rewatched, longestWatch, recent }

/// Time window filter for viewing statistics.
enum StatsPeriod { all, day, week, month, year, custom }

extension StatsPeriodX on StatsPeriod {
  String get shortLabel => switch (this) {
        StatsPeriod.all => '全部',
        StatsPeriod.day => '日',
        StatsPeriod.week => '周',
        StatsPeriod.month => '月',
        StatsPeriod.year => '年',
        StatsPeriod.custom => '自定义',
      };

  /// Computes the inclusive-start, exclusive-end local window relative to [anchor].
  ({DateTime start, DateTime end})? windowFor(
    DateTime anchor, {
    DateTimeRange? customRange,
  }) {
    final ref = anchor.toLocal();
    switch (this) {
      case StatsPeriod.all:
        return null;
      case StatsPeriod.day:
        final s = DateTime(ref.year, ref.month, ref.day);
        return (start: s, end: s.add(const Duration(days: 1)));
      case StatsPeriod.week:
        final s = DateTime(ref.year, ref.month, ref.day)
            .subtract(Duration(days: ref.weekday - DateTime.monday));
        return (start: s, end: s.add(const Duration(days: 7)));
      case StatsPeriod.month:
        final s = DateTime(ref.year, ref.month, 1);
        final e = DateTime(ref.year, ref.month + 1, 1);
        return (start: s, end: e);
      case StatsPeriod.year:
        final s = DateTime(ref.year, 1, 1);
        final e = DateTime(ref.year + 1, 1, 1);
        return (start: s, end: e);
      case StatsPeriod.custom:
        if (customRange == null) return null;
        final s = DateTime(
          customRange.start.year,
          customRange.start.month,
          customRange.start.day,
        );
        final e = DateTime(
          customRange.end.year,
          customRange.end.month,
          customRange.end.day,
        ).add(const Duration(days: 1));
        return (start: s, end: e);
    }
  }

  /// Returns `true` when [date] falls inside this period relative to [anchor].
  bool matches(
    DateTime? date,
    DateTime anchor, {
    DateTimeRange? customRange,
  }) {
    final win = windowFor(anchor, customRange: customRange);
    if (win == null) return true;
    if (date == null) return false;
    final local = date.toLocal();
    return !local.isBefore(win.start) && local.isBefore(win.end);
  }

  /// Shifts [anchor] by [delta] units of this period.
  DateTime shiftAnchor(DateTime anchor, int delta) {
    final ref = anchor.toLocal();
    switch (this) {
      case StatsPeriod.day:
        return DateTime(ref.year, ref.month, ref.day + delta);
      case StatsPeriod.week:
        return DateTime(ref.year, ref.month, ref.day + delta * 7);
      case StatsPeriod.month:
        return DateTime(ref.year, ref.month + delta, 1);
      case StatsPeriod.year:
        return DateTime(ref.year + delta, 1, 1);
      case StatsPeriod.all:
      case StatsPeriod.custom:
        return ref;
    }
  }

  String localizedShortLabel(AppLocalizations l10n) => switch (this) {
        StatsPeriod.all => l10n.s.filterAll,
        StatsPeriod.day => l10n.s.setStatsPeriodDay,
        StatsPeriod.week => l10n.s.setStatsPeriodWeek,
        StatsPeriod.month => l10n.s.setStatsPeriodMonth,
        StatsPeriod.year => l10n.s.setStatsPeriodYear,
        StatsPeriod.custom => l10n.s.setStatsPeriodCustom,
      };

  String localizedDescribeWindow(
    AppLocalizations l10n,
    DateTime anchor, {
    DateTimeRange? customRange,
  }) {
    String fmt(DateTime dt) =>
        '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
    final ref = anchor.toLocal();
    final m = ref.month.toString().padLeft(2, '0');
    final d = ref.day.toString().padLeft(2, '0');
    switch (this) {
      case StatsPeriod.all:
        return l10n.s.setStatsWindowAll;
      case StatsPeriod.day:
        return '${ref.year}-$m-$d';
      case StatsPeriod.week:
        final start = DateTime(ref.year, ref.month, ref.day)
            .subtract(Duration(days: ref.weekday - DateTime.monday));
        final end = start.add(const Duration(days: 6));
        return '${start.month}/${start.day} - ${end.month}/${end.day}';
      case StatsPeriod.month:
        return '${ref.year}-$m';
      case StatsPeriod.year:
        return l10n.s.setStatsWindowYear('${ref.year}');
      case StatsPeriod.custom:
        if (customRange == null) return l10n.s.setStatsWindowCustom;
        return '${fmt(customRange.start)} ~ ${fmt(customRange.end)}';
    }
  }

  String describeWindow(
    DateTime anchor, {
    DateTimeRange? customRange,
  }) {
    String fmt(DateTime dt) =>
        '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
    final ref = anchor.toLocal();
    final m = ref.month.toString().padLeft(2, '0');
    final d = ref.day.toString().padLeft(2, '0');
    switch (this) {
      case StatsPeriod.all:
        return '全部历史累计';
      case StatsPeriod.day:
        return '${ref.year}-$m-$d';
      case StatsPeriod.week:
        final start = DateTime(ref.year, ref.month, ref.day)
            .subtract(Duration(days: ref.weekday - DateTime.monday));
        final end = start.add(const Duration(days: 6));
        return '${start.month}/${start.day} - ${end.month}/${end.day}';
      case StatsPeriod.month:
        return '${ref.year}-$m';
      case StatsPeriod.year:
        return '${ref.year} 年';
      case StatsPeriod.custom:
        if (customRange == null) return '自定义时间段';
        return '${fmt(customRange.start)} ~ ${fmt(customRange.end)}';
    }
  }
}

/// Viewing preferences, watch-time estimation, category/tag affinity, and
/// interactive video ranking report accessible from Settings.
class ViewingStatsPage extends ConsumerStatefulWidget {
  const ViewingStatsPage({super.key, this.clock});

  /// Optional clock override for deterministic unit testing.
  final DateTime Function()? clock;

  @override
  ConsumerState<ViewingStatsPage> createState() => _ViewingStatsPageState();
}

class _ViewingStatsPageState extends ConsumerState<ViewingStatsPage> {
  List<MediaItem> _items = const [];
  bool _loading = true;
  _StatsRankTab _rankTab = _StatsRankTab.rewatched;
  StatsPeriod _period = StatsPeriod.all;
  DateTime? _anchorDate;
  DateTimeRange? _customRange;

  DateTime get _now => (widget.clock ?? DateTime.now)();
  DateTime get _effectiveAnchor => _anchorDate ?? _now;

  Future<void> _openAdvancedFilterSheet() async {
    final now = _now;
    final today = DateTime(now.year, now.month, now.day);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;

    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetCtx) {
        final l10n = AppLocalizations.of(sheetCtx);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.tune_rounded, size: 18, color: accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.s.setStatsAdvFilterTitle,
                        style: const TextStyle(
                          fontSize: 16,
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
                  l10n.s.setStatsQuickRanges,
                  style: TextStyle(fontSize: 12, color: tokens.mutedText),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ActionChip(
                      label: Text(l10n.s.setStatsYesterday),
                      onPressed: () {
                        Navigator.of(sheetCtx).pop();
                        setState(() {
                          _period = StatsPeriod.day;
                          _anchorDate = today.subtract(const Duration(days: 1));
                          _customRange = null;
                        });
                      },
                    ),
                    ActionChip(
                      label: Text(l10n.s.setStatsLast7Days),
                      onPressed: () {
                        Navigator.of(sheetCtx).pop();
                        setState(() {
                          _period = StatsPeriod.custom;
                          _customRange = DateTimeRange(
                            start: today.subtract(const Duration(days: 6)),
                            end: today,
                          );
                        });
                      },
                    ),
                    ActionChip(
                      label: Text(l10n.s.setStatsLast30Days),
                      onPressed: () {
                        Navigator.of(sheetCtx).pop();
                        setState(() {
                          _period = StatsPeriod.custom;
                          _customRange = DateTimeRange(
                            start: today.subtract(const Duration(days: 29)),
                            end: today,
                          );
                        });
                      },
                    ),
                    ActionChip(
                      label: Text(l10n.s.setStatsLastMonth),
                      onPressed: () {
                        Navigator.of(sheetCtx).pop();
                        setState(() {
                          _period = StatsPeriod.month;
                          _anchorDate = DateTime(today.year, today.month - 1, 1);
                          _customRange = null;
                        });
                      },
                    ),
                    ActionChip(
                      label: Text(l10n.s.setStatsLastYear),
                      onPressed: () {
                        Navigator.of(sheetCtx).pop();
                        setState(() {
                          _period = StatsPeriod.year;
                          _anchorDate = DateTime(today.year - 1, 1, 1);
                          _customRange = null;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    key: const Key('stats_pick_custom_range'),
                    onPressed: () async {
                      Navigator.of(sheetCtx).pop();
                      final initial = _customRange ??
                          DateTimeRange(
                            start: today.subtract(const Duration(days: 6)),
                            end: today,
                          );
                      final picked = await showDateRangePicker(
                        context: context,
                        firstDate: DateTime(2020, 1, 1),
                        lastDate: today.add(const Duration(days: 1)),
                        initialDateRange: initial,
                        helpText: l10n.s.setStatsDatePickerHelp,
                      );
                      if (picked != null && mounted) {
                        setState(() {
                          _period = StatsPeriod.custom;
                          _customRange = picked;
                        });
                      }
                    },
                    icon: const Icon(Icons.date_range_rounded, size: 18),
                    label: Text(l10n.s.setStatsCustomRangeBtn),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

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

  int _estimatedItemWatchMs(MediaItem item) {
    if (item.durationMs <= 0 || item.playCount <= 0) return 0;
    final fullRepeats = (item.playCount - 1).clamp(0, 999);
    final currentFrac = item.completionRate.clamp(0.05, 1.0);
    return (item.durationMs * (fullRepeats + currentFrac)).round();
  }

  String _formatDurationHours(AppLocalizations l10n, int totalMs) {
    if (totalMs <= 0) return l10n.s.setStatsDurZeroMin;
    final totalMinutes = (totalMs / 60000).round();
    if (totalMinutes < 60) return l10n.s.setStatsDurMin('$totalMinutes');
    final hours = totalMinutes ~/ 60;
    final mins = totalMinutes % 60;
    return mins == 0
        ? l10n.s.setStatsDurHours('$hours')
        : l10n.s.setStatsDurHoursMin('$hours', '$mins');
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

  void _openVideo(List<MediaItem> queue, int index, String title) {
    if (queue.isEmpty) return;
    unawaited(
      StandaloneVideoPlayerPage.open(
        context,
        items: queue,
        initialIndex: index.clamp(0, queue.length - 1),
        title: title,
      ).then((_) {
        if (mounted) {
          unawaited(_loadStats());
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final accent = Theme.of(context).colorScheme.primary;
    final taxonomy = ref.watch(appPreferencesProvider).effectiveTagTaxonomy;
    final now = _now;

    // Storage distribution reflects the entire library.
    var localCount = 0;
    var localBytes = 0;
    var networkCount = 0;
    var networkBytes = 0;
    for (final item in _items) {
      if (item.sourceType == MediaSourceType.local) {
        localCount++;
        localBytes += item.sizeBytes;
      } else {
        networkCount++;
        networkBytes += item.sizeBytes;
      }
    }

    // Period-scoped viewing metrics.
    final anchor = _effectiveAnchor;
    final scopedItems = _period == StatsPeriod.all
        ? _items
        : _items
            .where(
              (e) =>
                  e.playCount > 0 &&
                  _period.matches(e.lastPlayedAt, anchor, customRange: _customRange),
            )
            .toList(growable: false);

    final totalVideos = scopedItems.length;
    final totalPlays = scopedItems.fold<int>(0, (s, e) => s + e.playCount);
    final favCount = scopedItems.where((e) => e.isFavorite).length;
    final playedItems = scopedItems.where((e) => e.playCount > 0).toList();
    final avgCompletion = playedItems.isEmpty
        ? 0.0
        : playedItems.fold<double>(0.0, (s, e) => s + e.completionRate) /
            playedItems.length;

    var estimatedWatchMs = 0;
    final tagScores = <String, double>{};
    final tagVideoCounts = <String, int>{};
    final categoryScores = <String, double>{};
    final categoryColors = <String, Color>{};

    for (final item in scopedItems) {
      estimatedWatchMs += _estimatedItemWatchMs(item);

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
          if (cat != null) {
            categoryColors[catName] = Color(cat.colorValue);
          }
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

    final ranking = [...playedItems];
    switch (_rankTab) {
      case _StatsRankTab.rewatched:
        ranking.sort((a, b) {
          final cmp = b.playCount.compareTo(a.playCount);
          return cmp != 0
              ? cmp
              : b.completionRate.compareTo(a.completionRate);
        });
      case _StatsRankTab.longestWatch:
        ranking.sort(
          (a, b) => _estimatedItemWatchMs(b)
              .compareTo(_estimatedItemWatchMs(a)),
        );
      case _StatsRankTab.recent:
        ranking.sort((a, b) {
          final at = a.lastPlayedAt ?? a.updatedAt ?? DateTime(2000);
          final bt = b.lastPlayedAt ?? b.updatedAt ?? DateTime(2000);
          return bt.compareTo(at);
        });
    }
    final topRanking = ranking.take(10).toList(growable: false);

    final maxTagScore = topTags.isEmpty ? 1.0 : topTags.first.value;
    final maxCatScore =
        topCategories.isEmpty ? 1.0 : topCategories.first.value;
    final totalBytes = localBytes + networkBytes;
    final localRatio = totalBytes > 0 ? localBytes / totalBytes : 0.5;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.s.setStatsTitle),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadStats,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
                children: [
                  // Simple Preset Switcher + Advanced Filter Entry
                  Row(
                    children: [
                      Expanded(
                        child: SegmentedButton<StatsPeriod>(
                          key: const Key('stats_period_switcher'),
                          showSelectedIcon: false,
                          segments: [
                            ButtonSegment<StatsPeriod>(
                              value: StatsPeriod.all,
                              label: Text(l10n.s.filterAll, key: const Key('stats_period_all')),
                            ),
                            ButtonSegment<StatsPeriod>(
                              value: StatsPeriod.day,
                              label: Text(l10n.s.setStatsPeriodDay, key: const Key('stats_period_day')),
                            ),
                            ButtonSegment<StatsPeriod>(
                              value: StatsPeriod.week,
                              label: Text(l10n.s.setStatsPeriodWeek, key: const Key('stats_period_week')),
                            ),
                            ButtonSegment<StatsPeriod>(
                              value: StatsPeriod.month,
                              label: Text(l10n.s.setStatsPeriodMonth, key: const Key('stats_period_month')),
                            ),
                            ButtonSegment<StatsPeriod>(
                              value: StatsPeriod.year,
                              label: Text(l10n.s.setStatsPeriodYear, key: const Key('stats_period_year')),
                            ),
                          ],
                          selected: {
                            _period == StatsPeriod.custom
                                ? StatsPeriod.all
                                : _period,
                          },
                          onSelectionChanged: (next) {
                            if (next.isNotEmpty) {
                              setState(() {
                                _period = next.first;
                                _anchorDate = now;
                                _customRange = null;
                              });
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 6),
                      IconButton.outlined(
                        key: const Key('stats_advanced_filter_button'),
                        tooltip: l10n.s.setStatsAdvFilterTooltip,
                        visualDensity: VisualDensity.compact,
                        onPressed: _openAdvancedFilterSheet,
                        icon: Icon(
                          Icons.tune_rounded,
                          size: 18,
                          color: _period == StatsPeriod.custom ? accent : null,
                        ),
                      ),
                    ],
                  ),
                  if (_period != StatsPeriod.all) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: tokens.hairlineSeparator),
                      ),
                      child: Row(
                        children: [
                          if (_period != StatsPeriod.custom)
                            IconButton(
                              key: const Key('stats_period_prev'),
                              visualDensity: VisualDensity.compact,
                              constraints: const BoxConstraints.tightFor(
                                width: 32,
                                height: 32,
                              ),
                              padding: EdgeInsets.zero,
                              onPressed: () => setState(() {
                                _anchorDate =
                                    _period.shiftAnchor(anchor, -1);
                              }),
                              icon: const Icon(
                                Icons.chevron_left_rounded,
                                size: 20,
                              ),
                            ),
                          Expanded(
                            child: InkWell(
                              borderRadius: BorderRadius.circular(8),
                              onTap: _openAdvancedFilterSheet,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4),
                                child: Text(
                                  _period.localizedDescribeWindow(
                                    l10n,
                                    anchor,
                                    customRange: _customRange,
                                  ),
                                  key: const Key('stats_period_window_label'),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (_period != StatsPeriod.custom)
                            IconButton(
                              key: const Key('stats_period_next'),
                              visualDensity: VisualDensity.compact,
                              constraints: const BoxConstraints.tightFor(
                                width: 32,
                                height: 32,
                              ),
                              padding: EdgeInsets.zero,
                              onPressed: () => setState(() {
                                _anchorDate =
                                    _period.shiftAnchor(anchor, 1);
                              }),
                              icon: const Icon(
                                Icons.chevron_right_rounded,
                                size: 20,
                              ),
                            )
                          else
                            TextButton(
                              style: TextButton.styleFrom(
                                visualDensity: VisualDensity.compact,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                              ),
                              onPressed: () => setState(() {
                                _period = StatsPeriod.all;
                                _customRange = null;
                              }),
                              child: Text(l10n.s.commonClear),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.s.setStatsPeriodHint,
                      style: TextStyle(fontSize: 11, color: tokens.mutedText),
                    ),
                  ],
                  const SizedBox(height: 12),

                  // Hero Summary Card
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: AlignmentDirectional.topStart,
                        end: AlignmentDirectional.bottomEnd,
                        colors: [
                          accent.withValues(alpha: 0.22),
                          surfaceColor,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: accent.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.schedule_rounded,
                              size: 16,
                              color: accent,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _period == StatsPeriod.all
                                  ? l10n.s.setStatsHeroAllLabel
                                  : l10n.s.setStatsHeroPeriodLabel(
                                      _period.localizedShortLabel(l10n),
                                    ),
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: tokens.mutedText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _formatDurationHours(l10n, estimatedWatchMs),
                          key: const Key('stats_hero_duration'),
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.6,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _CompactMetric(
                                label: l10n.s.setStatsMetricPlays,
                                value: l10n.s.setStatsMetricPlaysVal(
                                  '$totalPlays',
                                ),
                              ),
                            ),
                            Expanded(
                              child: _CompactMetric(
                                label: l10n.s.setStatsMetricCompletion,
                                value: '${(avgCompletion * 100).round()}%',
                              ),
                            ),
                            Expanded(
                              child: _CompactMetric(
                                label: l10n.s.setStatsMetricFavRatio,
                                value: totalVideos == 0
                                    ? '0'
                                    : '$favCount (${((favCount / totalVideos) * 100).round()}%)',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Interactive Playable Video Ranking Card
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
                            const Icon(Icons.local_fire_department_rounded,
                                size: 18, color: Colors.orangeAccent),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                l10n.s.setStatsRankTitle,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          children: [
                            for (final tab in _StatsRankTab.values)
                              ChoiceChip(
                                key: Key('stats_rank_tab_${tab.name}'),
                                label: Text(switch (tab) {
                                  _StatsRankTab.rewatched =>
                                    l10n.s.setStatsRankRewatched,
                                  _StatsRankTab.longestWatch =>
                                    l10n.s.setStatsRankLongest,
                                  _StatsRankTab.recent =>
                                    l10n.s.setStatsRankRecent,
                                }),
                                selected: _rankTab == tab,
                                onSelected: (_) =>
                                    setState(() => _rankTab = tab),
                                visualDensity: VisualDensity.compact,
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        if (topRanking.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: Text(
                                _period == StatsPeriod.all
                                    ? l10n.s.setStatsRankEmptyAll
                                    : l10n.s.setStatsRankEmptyPeriod(
                                        _period.localizedShortLabel(l10n),
                                      ),
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: tokens.mutedText,
                                ),
                              ),
                            ),
                          )
                        else
                          for (var i = 0; i < topRanking.length; i++) ...[
                            if (i > 0)
                              Divider(
                                height: 1,
                                color: tokens.hairlineSeparator
                                    .withValues(alpha: 0.45),
                              ),
                            _RankingVideoRow(
                              l10n: l10n,
                              rank: i + 1,
                              item: topRanking[i],
                              estimatedWatchText: _formatDurationHours(
                                l10n,
                                _estimatedItemWatchMs(topRanking[i]),
                              ),
                              sizeText: _formatBytes(topRanking[i].sizeBytes),
                              accent: accent,
                              mutedText: tokens.mutedText,
                              onTap: () => _openVideo(
                                topRanking,
                                i,
                                l10n.s.setStatsRankPlayerTitle,
                              ),
                            ),
                          ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Storage Distribution with Visual Ratio Bar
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
                        Text(
                          l10n.s.setStatsLibraryTitle,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: SizedBox(
                            height: 10,
                            child: Row(
                              children: [
                                if (totalBytes > 0) ...[
                                  Expanded(
                                    flex: (localRatio * 1000).round().clamp(1, 999),
                                    child: Container(color: accent),
                                  ),
                                  Expanded(
                                    flex: ((1 - localRatio) * 1000)
                                        .round()
                                        .clamp(1, 999),
                                    child: Container(
                                      color: Colors.tealAccent.withValues(alpha: 0.78),
                                    ),
                                  ),
                                ] else
                                  Expanded(
                                    child: Container(
                                      color: tokens.secondaryFill,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _StorageLegend(
                                color: accent,
                                label: l10n.s.localLibraryTitle,
                                value: l10n.s.setStatsStorageVal(
                                  '$localCount',
                                  _formatBytes(localBytes),
                                ),
                              ),
                            ),
                            Expanded(
                              child: _StorageLegend(
                                color: Colors.tealAccent.withValues(alpha: 0.78),
                                label: l10n.s.setStatsNetworkLibLabel,
                                value: l10n.s.setStatsStorageVal(
                                  '$networkCount',
                                  _formatBytes(networkBytes),
                                ),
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
                        Text(
                          l10n.s.setStatsCatRankTitle,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.s.setStatsCatRankSub,
                          style:
                              TextStyle(fontSize: 12, color: tokens.mutedText),
                        ),
                        const SizedBox(height: 12),
                        if (topCategories.isEmpty)
                          Text(
                            l10n.s.setStatsCatRankEmpty,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: tokens.mutedText,
                            ),
                          )
                        else
                          for (final entry in topCategories.take(6)) ...[
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    entry.key == TagTaxonomy.ungroupedName
                                        ? l10n.s.setStatsUngrouped
                                        : entry.key,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Text(
                                  l10n.s.setStatsCatMatchPct(
                                    '${((entry.value / maxCatScore) * 100).round()}',
                                  ),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: tokens.mutedText,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: (entry.value / maxCatScore)
                                    .clamp(0.05, 1.0),
                                minHeight: 7,
                                color: categoryColors[entry.key] ?? accent,
                                backgroundColor: tokens.secondaryFill,
                              ),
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
                        Text(
                          l10n.s.setStatsTagRankTitle,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (topTags.isEmpty)
                          Text(
                            l10n.s.setStatsTagRankEmpty,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: tokens.mutedText,
                            ),
                          )
                        else
                          for (final entry in topTags.take(8)) ...[
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    l10n.s.setStatsTagCount(
                                      entry.key,
                                      '${tagVideoCounts[entry.key] ?? 0}',
                                    ),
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
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value:
                                    (entry.value / maxTagScore).clamp(0.05, 1.0),
                                minHeight: 6,
                                color: accent,
                                backgroundColor: tokens.secondaryFill,
                              ),
                            ),
                            const SizedBox(height: 8),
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

class _CompactMetric extends StatelessWidget {
  const _CompactMetric({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _StorageLegend extends StatelessWidget {
  const _StorageLegend({
    required this.color,
    required this.label,
    required this.value,
  });

  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RankingVideoRow extends StatelessWidget {
  const _RankingVideoRow({
    required this.l10n,
    required this.rank,
    required this.item,
    required this.estimatedWatchText,
    required this.sizeText,
    required this.accent,
    required this.mutedText,
    required this.onTap,
  });

  final AppLocalizations l10n;
  final int rank;
  final MediaItem item;
  final String estimatedWatchText;
  final String sizeText;
  final Color accent;
  final Color mutedText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final rankColor = switch (rank) {
      1 => Colors.amber,
      2 => const Color(0xFFB0BEC5),
      3 => const Color(0xFFCD7F32),
      _ => mutedText,
    };
    return InkWell(
      key: ValueKey('stats_video_row_${item.id}'),
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
        child: Row(
          children: [
            SizedBox(
              width: 26,
              child: Text(
                '$rank',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: rankColor,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (item.isFavorite) ...[
                        const Icon(
                          Icons.star_rounded,
                          size: 14,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Expanded(
                        child: Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    l10n.s.setStatsRowMeta(
                      '${item.playCount}',
                      estimatedWatchText,
                      '${(item.completionRate * 100).round()}',
                      sizeText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 11.5, color: mutedText),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                size: 18,
                color: accent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
