import 'dart:async';
import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_version_service.dart';
import '../../core/config/pro_features.dart';
import '../../core/diagnostics/app_debug_logger.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import '../../core/ui/quick_snackbar.dart';

/// Local-only debug log viewer & issue-report helper inspired by developer
/// consoles: supports live search with previous/next jump, level filtering,
/// ring-buffer cap configuration, sensitive-data redaction, one-tap copy,
/// `.log` file export via [FilePicker.saveFile], and QQ-group feedback template.
class DebugLogPage extends ConsumerStatefulWidget {
  const DebugLogPage({super.key});

  @override
  ConsumerState<DebugLogPage> createState() => _DebugLogPageState();
}

class _DebugLogPageState extends ConsumerState<DebugLogPage> {
  final TextEditingController _searchCtrl = TextEditingController();
  final ScrollController _logScrollCtrl = ScrollController();

  DebugLogLevel? _levelFilter;
  String _searchQuery = '';
  int _activeMatchCursor = -1;
  bool _maskPathsOnExport = false;

  static const double _estimatedRowHeight = 36.0;

  @override
  void dispose() {
    _searchCtrl.dispose();
    _logScrollCtrl.dispose();
    super.dispose();
  }

  List<DebugLogEntry> _filteredEntries(List<DebugLogEntry> all) {
    final filter = _levelFilter;
    if (filter == null) return all;
    return all.where((e) => e.level == filter).toList(growable: false);
  }

  List<int> _matchIndices(List<DebugLogEntry> visible) {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final indices = <int>[];
    for (var i = 0; i < visible.length; i++) {
      if (visible[i].matchesQuery(q)) {
        indices.add(i);
      }
    }
    return indices;
  }

  void _jumpToMatch(List<int> matches, int delta) {
    if (matches.isEmpty) return;
    final nextCursor = _activeMatchCursor < 0
        ? (delta >= 0 ? 0 : matches.length - 1)
        : (_activeMatchCursor + delta + matches.length) % matches.length;
    setState(() => _activeMatchCursor = nextCursor);
    _scrollToEntryIndex(matches[nextCursor]);
  }

  void _scrollToEntryIndex(int index) {
    if (!_logScrollCtrl.hasClients) return;
    final target = (index * _estimatedRowHeight)
        .clamp(0.0, _logScrollCtrl.position.maxScrollExtent);
    unawaited(
      _logScrollCtrl.animateTo(
        target,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
      ),
    );
  }

  void _scrollToBottom() {
    if (!_logScrollCtrl.hasClients) return;
    unawaited(
      _logScrollCtrl.animateTo(
        _logScrollCtrl.position.maxScrollExtent,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      ),
    );
  }

  String _resolveLicenseLabel(AppLocalizations l10n) {
    final prefs = ref.read(appPreferencesProvider);
    if (prefs.verifiedProLicense != null) {
      return l10n.s.setLicenseProLabel(
        prefs.verifiedProLicense!.localizedTierDisplayName(l10n),
      );
    }
    return ref.read(proEntitlementProvider).isPro
        ? l10n.s.setLicenseProDebug
        : l10n.s.setLicenseFree;
  }

  Future<String> _buildExportPayload(AppLocalizations l10n) async {
    final info = await ref.read(appVersionInfoProvider.future);
    final prefs = ref.read(appPreferencesProvider);
    final header = AppDebugLogger.instance.buildEnvironmentHeader(
      appVersion: info.displayVersion,
      osVersion: info.osVersion,
      deviceModel: info.deviceModel,
      buildMode: info.buildMode,
      licenseLabel: _resolveLicenseLabel(l10n),
      abis: info.abis,
      bufferPreset: prefs.playerBufferPreset.name,
      preloadMode: prefs.feedPreloadMode.name,
      gesturePreset: prefs.portraitGesturePreset.name,
      localeCode: prefs.localeCode,
      isChinese: l10n.isChinese,
    );
    return AppDebugLogger.instance.exportText(
      header: header,
      maskPaths: _maskPathsOnExport,
      levelFilter: _levelFilter,
      query: _searchQuery,
    );
  }

  Future<void> _copyAllLogs() async {
    final l10n = AppLocalizations.of(context);
    final payload = await _buildExportPayload(l10n);
    final count = _filteredEntries(AppDebugLogger.instance.entries)
        .where((e) => e.matchesQuery(_searchQuery.trim().toLowerCase()))
        .length;
    await Clipboard.setData(ClipboardData(text: payload));
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: l10n.s.debugLogCopiedSnack('$count'),
    );
  }

  Future<void> _exportLogsToFile() async {
    final l10n = AppLocalizations.of(context);
    final payload = await _buildExportPayload(l10n);
    final now = DateTime.now();
    final stamp =
        '${now.year.toString().padLeft(4, '0')}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}'
        '_${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
    final fileName = 'aixplayer_debug_$stamp.log';

    if (!kIsWeb) {
      try {
        final savedUri = await FilePicker.saveFile(
          dialogTitle: l10n.s.debugLogExportDialogTitle,
          fileName: fileName,
          bytes: Uint8List.fromList(utf8.encode(payload)),
        );
        if (!mounted) return;
        if (savedUri != null) {
          showQuickFeedbackSnackBar(
            ScaffoldMessenger.of(context),
            message: l10n.s.debugLogExportedSnack,
          );
          return;
        }
      } catch (_) {
        // Fall through to clipboard fallback when platform picker fails.
      }
    }

    await Clipboard.setData(ClipboardData(text: payload));
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: l10n.s.debugLogExportFallbackSnack,
    );
  }

  Future<void> _copyFeedbackTemplate() async {
    final l10n = AppLocalizations.of(context);
    final info = await ref.read(appVersionInfoProvider.future);
    final prefs = ref.read(appPreferencesProvider);
    final text = AppDebugLogger.instance.buildFeedbackTemplate(
      appVersion: info.displayVersion,
      osVersion: info.osVersion,
      deviceModel: info.deviceModel,
      bufferPreset: prefs.playerBufferPreset.name,
      preloadMode: prefs.feedPreloadMode.name,
      gesturePreset: prefs.portraitGesturePreset.name,
      maskPaths: _maskPathsOnExport,
      isChinese: l10n.isChinese,
    );
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: l10n.s.debugLogFeedbackCopiedSnack,
    );
  }

  Future<void> _pickMaxLines() async {
    final l10n = AppLocalizations.of(context);
    final current = ref.read(appPreferencesProvider).debugLogMaxLines;
    final selected = await showDialog<int>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l10n.s.debugLogMaxLinesTitle),
        children: [
          for (final limit in AppDebugLogger.supportedMaxLines)
            SimpleDialogOption(
              key: Key('debug_log_max_lines_$limit'),
              onPressed: () => Navigator.of(ctx).pop(limit),
              child: Row(
                children: [
                  Icon(
                    current == limit
                        ? Icons.radio_button_checked_rounded
                        : Icons.radio_button_off_rounded,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    limit == AppDebugLogger.defaultMaxLines
                        ? '$limit (${l10n.isChinese ? "默认" : "Default"})'
                        : '$limit',
                  ),
                ],
              ),
            ),
        ],
      ),
    );
    if (selected != null) {
      ref.read(appPreferencesProvider.notifier).setDebugLogMaxLines(selected);
    }
  }

  Future<void> _confirmClearLogs() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.s.debugLogClearConfirmTitle),
        content: Text(l10n.s.debugLogClearConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.s.commonCancel),
          ),
          FilledButton(
            key: const Key('debug_log_clear_confirm_button'),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.s.debugLogClearTitle),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await AppDebugLogger.instance.clear();
    if (!mounted) return;
    setState(() => _activeMatchCursor = -1);
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: l10n.s.debugLogClearedSnack,
    );
  }

  Color _levelColor(DebugLogLevel level) => switch (level) {
        DebugLogLevel.error => const Color(0xFFFF6B6B),
        DebugLogLevel.warn => const Color(0xFFFFC857),
        DebugLogLevel.perf => const Color(0xFF2EE6D6),
        DebugLogLevel.info => const Color(0xFFC5CDD8),
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final s = l10n.s;
    final tokens = AppThemeTokens.of(context);
    final prefs = ref.watch(appPreferencesProvider);
    final accent = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: Text(s.debugLogTitle),
        actions: [
          IconButton(
            tooltip: s.debugLogJumpBottomTooltip,
            onPressed: _scrollToBottom,
            icon: const Icon(Icons.vertical_align_bottom_rounded),
          ),
          IconButton(
            key: const Key('debug_log_appbar_clear'),
            tooltip: s.debugLogClearTooltip,
            onPressed: _confirmClearLogs,
            icon: const Icon(Icons.delete_outline_rounded),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: AppDebugLogger.instance,
        builder: (context, _) {
          final allEntries = AppDebugLogger.instance.entries;
          final visibleEntries = _filteredEntries(allEntries);
          final matches = _matchIndices(visibleEntries);
          final activeMatchEntryIndex =
              (matches.isNotEmpty &&
                      _activeMatchCursor >= 0 &&
                      _activeMatchCursor < matches.length)
                  ? matches[_activeMatchCursor]
                  : -1;

          int countLevel(DebugLogLevel level) =>
              allEntries.where((e) => e.level == level).length;

          return ListView(
            padding: EdgeInsets.fromLTRB(
              14,
              10,
              14,
              28 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              // Console Card: search + filter chips + monospace log panel
              Container(
                decoration: BoxDecoration(
                  color: tokens.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: tokens.hairlineSeparator),
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            key: const Key('debug_log_search_field'),
                            controller: _searchCtrl,
                            onChanged: (value) {
                              setState(() {
                                _searchQuery = value;
                                _activeMatchCursor = -1;
                              });
                            },
                            decoration: InputDecoration(
                              hintText: s.debugLogSearchHint,
                              isDense: true,
                              prefixIcon: const Icon(
                                Icons.search_rounded,
                                size: 18,
                              ),
                              suffixIcon: _searchQuery.isNotEmpty
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          matches.isEmpty
                                              ? '0/0'
                                              : '${(_activeMatchCursor >= 0 ? _activeMatchCursor + 1 : 0)}/${matches.length}',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: tokens.mutedText,
                                          ),
                                        ),
                                        IconButton(
                                          visualDensity: VisualDensity.compact,
                                          onPressed: () {
                                            _searchCtrl.clear();
                                            setState(() {
                                              _searchQuery = '';
                                              _activeMatchCursor = -1;
                                            });
                                          },
                                          icon: const Icon(
                                            Icons.close_rounded,
                                            size: 16,
                                          ),
                                        ),
                                      ],
                                    )
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        _NavIconBtn(
                          key: const Key('debug_log_prev_match'),
                          tooltip: s.debugLogPrevMatch,
                          icon: Icons.keyboard_arrow_up_rounded,
                          enabled: matches.isNotEmpty,
                          onTap: () => _jumpToMatch(matches, -1),
                        ),
                        const SizedBox(width: 4),
                        _NavIconBtn(
                          key: const Key('debug_log_next_match'),
                          tooltip: s.debugLogNextMatch,
                          icon: Icons.keyboard_arrow_down_rounded,
                          enabled: matches.isNotEmpty,
                          onTap: () => _jumpToMatch(matches, 1),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _FilterChipItem(
                            key: const Key('debug_log_filter_all'),
                            label: '${s.debugLogFilterAll} (${allEntries.length})',
                            selected: _levelFilter == null,
                            onSelected: () => setState(() {
                              _levelFilter = null;
                              _activeMatchCursor = -1;
                            }),
                          ),
                          const SizedBox(width: 6),
                          _FilterChipItem(
                            key: const Key('debug_log_filter_error'),
                            label:
                                '${s.debugLogFilterError} (${countLevel(DebugLogLevel.error)})',
                            selected: _levelFilter == DebugLogLevel.error,
                            accentColor: const Color(0xFFFF6B6B),
                            onSelected: () => setState(() {
                              _levelFilter = DebugLogLevel.error;
                              _activeMatchCursor = -1;
                            }),
                          ),
                          const SizedBox(width: 6),
                          _FilterChipItem(
                            key: const Key('debug_log_filter_warn'),
                            label:
                                '${s.debugLogFilterWarn} (${countLevel(DebugLogLevel.warn)})',
                            selected: _levelFilter == DebugLogLevel.warn,
                            accentColor: const Color(0xFFFFC857),
                            onSelected: () => setState(() {
                              _levelFilter = DebugLogLevel.warn;
                              _activeMatchCursor = -1;
                            }),
                          ),
                          const SizedBox(width: 6),
                          _FilterChipItem(
                            key: const Key('debug_log_filter_perf'),
                            label:
                                '${s.debugLogFilterPerf} (${countLevel(DebugLogLevel.perf)})',
                            selected: _levelFilter == DebugLogLevel.perf,
                            accentColor: const Color(0xFF2EE6D6),
                            onSelected: () => setState(() {
                              _levelFilter = DebugLogLevel.perf;
                              _activeMatchCursor = -1;
                            }),
                          ),
                          const SizedBox(width: 6),
                          _FilterChipItem(
                            key: const Key('debug_log_filter_info'),
                            label:
                                '${s.debugLogFilterInfo} (${countLevel(DebugLogLevel.info)})',
                            selected: _levelFilter == DebugLogLevel.info,
                            onSelected: () => setState(() {
                              _levelFilter = DebugLogLevel.info;
                              _activeMatchCursor = -1;
                            }),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      height: 310,
                      decoration: BoxDecoration(
                        color: const Color(0xFF121319),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: visibleEntries.isEmpty
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(20),
                                child: Text(
                                  !prefs.debugLoggingEnabled &&
                                          allEntries.isEmpty
                                      ? s.debugLogEmptyDisabled
                                      : (_searchQuery.trim().isNotEmpty ||
                                              _levelFilter != null)
                                          ? s.debugLogEmptyNoMatches
                                          : s.debugLogEmptyWaiting,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    height: 1.6,
                                    color: Colors.white.withValues(alpha: 0.62),
                                  ),
                                ),
                              ),
                            )
                          : ListView.builder(
                              controller: _logScrollCtrl,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              ),
                              itemCount: visibleEntries.length,
                              itemBuilder: (context, index) {
                                final entry = visibleEntries[index];
                                final isMatched = matches.contains(index);
                                final isActiveMatch =
                                    index == activeMatchEntryIndex;
                                final line = entry.toFormattedLine(
                                  sanitize: true,
                                  maskPaths: _maskPathsOnExport,
                                );
                                return InkWell(
                                  onTap: () {
                                    Clipboard.setData(
                                      ClipboardData(text: line),
                                    );
                                    showQuickFeedbackSnackBar(
                                      ScaffoldMessenger.of(context),
                                      message: s.debugLogLineCopiedSnack,
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isActiveMatch
                                          ? accent.withValues(alpha: 0.32)
                                          : isMatched
                                              ? Colors.amber
                                                  .withValues(alpha: 0.14)
                                              : Colors.transparent,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      line,
                                      style: TextStyle(
                                        fontFamily: 'monospace',
                                        fontSize: 11,
                                        height: 1.4,
                                        color: _levelColor(entry.level),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            key: const Key('debug_log_copy_button'),
                            onPressed: _copyAllLogs,
                            icon: const Icon(Icons.copy_rounded, size: 17),
                            label: Text(s.debugLogCopyBtn),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            key: const Key('debug_log_export_button'),
                            onPressed: _exportLogsToFile,
                            icon: const Icon(Icons.download_rounded, size: 17),
                            label: Text(s.debugLogExportBtn),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      key: const Key('debug_log_feedback_button'),
                      onPressed: _copyFeedbackTemplate,
                      icon: const Icon(Icons.assignment_outlined, size: 17),
                      label: Text(s.debugLogFeedbackBtn),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Configuration card (matching FadCam bottom card layout)
              Material(
                color: tokens.cardBackground,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: tokens.hairlineSeparator),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    SwitchListTile(
                      key: const Key('debug_log_enable_switch'),
                      secondary: Icon(
                        Icons.bug_report_rounded,
                        color: prefs.debugLoggingEnabled
                            ? accent
                            : tokens.mutedText,
                      ),
                      title: Text(
                        s.debugLogSwitchTitle,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        prefs.debugLoggingEnabled
                            ? s.debugLogSwitchSubOn('${allEntries.length}')
                            : s.debugLogSwitchSubOff,
                        style: TextStyle(fontSize: 12, color: tokens.mutedText),
                      ),
                      value: prefs.debugLoggingEnabled,
                      onChanged: (val) {
                        ref
                            .read(appPreferencesProvider.notifier)
                            .setDebugLoggingEnabled(val);
                      },
                    ),
                    Divider(
                      height: 1,
                      indent: 56,
                      color: tokens.hairlineSeparator,
                    ),
                    ListTile(
                      key: const Key('debug_log_max_lines_tile'),
                      leading: const Icon(Icons.format_list_numbered_rounded),
                      title: Text(s.debugLogMaxLinesTitle),
                      subtitle: Text(
                        s.debugLogMaxLinesSub('${prefs.debugLogMaxLines}'),
                        style: TextStyle(fontSize: 12, color: tokens.mutedText),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: _pickMaxLines,
                    ),
                    Divider(
                      height: 1,
                      indent: 56,
                      color: tokens.hairlineSeparator,
                    ),
                    SwitchListTile(
                      key: const Key('debug_log_mask_paths_switch'),
                      secondary: const Icon(Icons.visibility_off_outlined),
                      title: Text(s.debugLogMaskPathsTitle),
                      subtitle: Text(
                        s.debugLogMaskPathsSub,
                        style: TextStyle(fontSize: 12, color: tokens.mutedText),
                      ),
                      value: _maskPathsOnExport,
                      onChanged: (val) =>
                          setState(() => _maskPathsOnExport = val),
                    ),
                    Divider(
                      height: 1,
                      indent: 56,
                      color: tokens.hairlineSeparator,
                    ),
                    ListTile(
                      key: const Key('debug_log_clear_tile'),
                      leading: const Icon(
                        Icons.delete_sweep_outlined,
                        color: Color(0xFFFF6B6B),
                      ),
                      title: Text(s.debugLogClearTitle),
                      subtitle: Text(
                        s.debugLogClearSub,
                        style: TextStyle(fontSize: 12, color: tokens.mutedText),
                      ),
                      onTap: _confirmClearLogs,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                s.debugLogPrivacyNotice,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _NavIconBtn extends StatelessWidget {
  const _NavIconBtn({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: tokens.secondaryFill,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 20,
            color: enabled
                ? Theme.of(context).colorScheme.onSurface
                : tokens.mutedText.withValues(alpha: 0.45),
          ),
        ),
      ),
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  const _FilterChipItem({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
    this.accentColor,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final effective = accentColor ?? Theme.of(context).colorScheme.primary;
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      selected: selected,
      visualDensity: VisualDensity.compact,
      selectedColor: effective.withValues(alpha: 0.2),
      onSelected: (_) => onSelected(),
    );
  }
}
