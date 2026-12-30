import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_themes.dart';

const int _kBytesPerMb = 1024 * 1024;
const int _kBytesPerGb = 1024 * 1024 * 1024;

/// Non-linear anchor stops for the dual-handle [RangeSlider].
///
/// The first entry (`0`) means no lower bound; the last entry (`null`) means
/// no upper bound.
const List<int?> kFileSizeSliderStops = <int?>[
  0,
  5 * _kBytesPerMb,
  10 * _kBytesPerMb,
  20 * _kBytesPerMb,
  50 * _kBytesPerMb,
  100 * _kBytesPerMb,
  200 * _kBytesPerMb,
  500 * _kBytesPerMb,
  1 * _kBytesPerGb,
  2 * _kBytesPerGb,
  5 * _kBytesPerGb,
  null,
];

/// Immutable file-size filter applied in the Library page.
@immutable
class FileSizeFilter {
  const FileSizeFilter({
    this.minBytes,
    this.maxBytes,
    this.includeUnknown = false,
  });

  static const FileSizeFilter none = FileSizeFilter();

  final int? minBytes;
  final int? maxBytes;

  /// When a bound is active, whether items with `sizeBytes <= 0` should still
  /// be shown. Ignored when neither bound is set.
  final bool includeUnknown;

  bool get isActive => minBytes != null || maxBytes != null;

  bool matches(int sizeBytes) {
    if (!isActive) return true;
    if (sizeBytes <= 0) return includeUnknown;
    if (minBytes != null && sizeBytes < minBytes!) return false;
    if (maxBytes != null && sizeBytes > maxBytes!) return false;
    return true;
  }

  String formatShortLabel([AppLocalizations? l10n]) {
    if (!isActive) return l10n?.s.libSizeFilterLabel ?? '大小';
    if (minBytes != null && maxBytes != null) {
      return '${_compactBytes(minBytes!)}–${_compactBytes(maxBytes!)}';
    }
    if (minBytes != null) return '≥ ${_compactBytes(minBytes!)}';
    return '< ${_compactBytes(maxBytes!)}';
  }

  FileSizeFilter copyWith({
    int? Function()? minBytes,
    int? Function()? maxBytes,
    bool? includeUnknown,
  }) {
    return FileSizeFilter(
      minBytes: minBytes != null ? minBytes() : this.minBytes,
      maxBytes: maxBytes != null ? maxBytes() : this.maxBytes,
      includeUnknown: includeUnknown ?? this.includeUnknown,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is FileSizeFilter &&
            other.minBytes == minBytes &&
            other.maxBytes == maxBytes &&
            other.includeUnknown == includeUnknown);
  }

  @override
  int get hashCode => Object.hash(minBytes, maxBytes, includeUnknown);
}

class FileSizePreset {
  const FileSizePreset({
    required this.label,
    this.minBytes,
    this.maxBytes,
  });

  final String label;
  final int? minBytes;
  final int? maxBytes;

  bool matches(FileSizeFilter filter) =>
      filter.minBytes == minBytes && filter.maxBytes == maxBytes;
}

const List<FileSizePreset> kFileSizePresets = <FileSizePreset>[
  FileSizePreset(label: '不限'),
  FileSizePreset(label: '< 20 MB', maxBytes: 20 * _kBytesPerMb),
  FileSizePreset(
    label: '20–100 MB',
    minBytes: 20 * _kBytesPerMb,
    maxBytes: 100 * _kBytesPerMb,
  ),
  FileSizePreset(
    label: '100–500 MB',
    minBytes: 100 * _kBytesPerMb,
    maxBytes: 500 * _kBytesPerMb,
  ),
  FileSizePreset(
    label: '500 MB–2 GB',
    minBytes: 500 * _kBytesPerMb,
    maxBytes: 2 * _kBytesPerGb,
  ),
  FileSizePreset(label: '≥ 2 GB', minBytes: 2 * _kBytesPerGb),
];

enum _SizeUnit { mb, gb }

String _compactBytes(int bytes) {
  if (bytes >= _kBytesPerGb) {
    final gb = bytes / _kBytesPerGb;
    return gb == gb.roundToDouble()
        ? '${gb.toInt()}G'
        : '${gb.toStringAsFixed(1)}G';
  }
  final mb = bytes / _kBytesPerMb;
  return mb == mb.roundToDouble()
      ? '${mb.toInt()}M'
      : '${mb.toStringAsFixed(1)}M';
}

String _formatStopLabel(
  int? bytes, {
  required bool isEnd,
  required AppLocalizations l10n,
}) {
  if (bytes == null) return l10n.s.libSizeUnlimited;
  if (bytes == 0) return isEnd ? '0' : l10n.s.libSizeUnlimited;
  return _compactBytes(bytes);
}

String _presetDisplayLabel(FileSizePreset preset, AppLocalizations l10n) {
  if (preset.minBytes == null && preset.maxBytes == null) {
    return l10n.s.libSizeUnlimited;
  }
  return preset.label;
}

/// Shows a modal bottom sheet for configuring a [FileSizeFilter].
///
/// Returns the chosen [FileSizeFilter], or `null` if dismissed.
Future<FileSizeFilter?> showFileSizeFilterSheet({
  required BuildContext context,
  required FileSizeFilter initialFilter,
  required List<int> candidateSizes,
}) {
  return showModalBottomSheet<FileSizeFilter>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => FileSizeFilterSheet(
      initialFilter: initialFilter,
      candidateSizes: candidateSizes,
    ),
  );
}

class FileSizeFilterSheet extends StatefulWidget {
  const FileSizeFilterSheet({
    super.key,
    required this.initialFilter,
    required this.candidateSizes,
  });

  final FileSizeFilter initialFilter;
  final List<int> candidateSizes;

  @override
  State<FileSizeFilterSheet> createState() => _FileSizeFilterSheetState();
}

class _FileSizeFilterSheetState extends State<FileSizeFilterSheet> {
  final TextEditingController _minCtrl = TextEditingController();
  final TextEditingController _maxCtrl = TextEditingController();

  late int? _minBytes;
  late int? _maxBytes;
  late bool _includeUnknown;
  _SizeUnit _minUnit = _SizeUnit.mb;
  _SizeUnit _maxUnit = _SizeUnit.mb;
  bool _syncingInputs = false;

  @override
  void initState() {
    super.initState();
    _minBytes = widget.initialFilter.minBytes;
    _maxBytes = widget.initialFilter.maxBytes;
    _includeUnknown = widget.initialFilter.includeUnknown;
    _writeBytesToControllers();
  }

  @override
  void dispose() {
    _minCtrl.dispose();
    _maxCtrl.dispose();
    super.dispose();
  }

  FileSizeFilter get _draftFilter => FileSizeFilter(
        minBytes: _minBytes,
        maxBytes: _maxBytes,
        includeUnknown: _includeUnknown,
      );

  bool get _hasInvalidRange =>
      _minBytes != null && _maxBytes != null && _minBytes! > _maxBytes!;

  int get _matchedCount {
    final filter = _draftFilter;
    var count = 0;
    for (final size in widget.candidateSizes) {
      if (filter.matches(size)) count++;
    }
    return count;
  }

  int _bytesToSliderIndex(int? bytes, {required bool isMax}) {
    if (bytes == null) return isMax ? kFileSizeSliderStops.length - 1 : 0;
    var bestIdx = isMax ? kFileSizeSliderStops.length - 1 : 0;
    var bestDiff = double.infinity;
    for (var i = 0; i < kFileSizeSliderStops.length; i++) {
      final stop = kFileSizeSliderStops[i];
      if (stop == null) continue;
      final diff = (bytes - stop).abs().toDouble();
      if (diff < bestDiff) {
        bestDiff = diff;
        bestIdx = i;
      }
    }
    return bestIdx;
  }

  RangeValues get _sliderValues {
    var start = _bytesToSliderIndex(_minBytes, isMax: false).toDouble();
    var end = _bytesToSliderIndex(_maxBytes, isMax: true).toDouble();
    if (start > end) {
      start = end;
    }
    return RangeValues(start, end);
  }

  void _writeBytesToControllers() {
    _syncingInputs = true;
    try {
      if (_minBytes == null) {
        _minCtrl.text = '';
      } else if (_minBytes! >= _kBytesPerGb && _minBytes! % (100 * _kBytesPerMb) == 0) {
        _minUnit = _SizeUnit.gb;
        final v = _minBytes! / _kBytesPerGb;
        _minCtrl.text = v == v.roundToDouble()
            ? v.toInt().toString()
            : v.toStringAsFixed(1);
      } else {
        _minUnit = _SizeUnit.mb;
        final v = _minBytes! / _kBytesPerMb;
        _minCtrl.text = v == v.roundToDouble()
            ? v.toInt().toString()
            : v.toStringAsFixed(1);
      }

      if (_maxBytes == null) {
        _maxCtrl.text = '';
      } else if (_maxBytes! >= _kBytesPerGb && _maxBytes! % (100 * _kBytesPerMb) == 0) {
        _maxUnit = _SizeUnit.gb;
        final v = _maxBytes! / _kBytesPerGb;
        _maxCtrl.text = v == v.roundToDouble()
            ? v.toInt().toString()
            : v.toStringAsFixed(1);
      } else {
        _maxUnit = _SizeUnit.mb;
        final v = _maxBytes! / _kBytesPerMb;
        _maxCtrl.text = v == v.roundToDouble()
            ? v.toInt().toString()
            : v.toStringAsFixed(1);
      }
    } finally {
      _syncingInputs = false;
    }
  }

  int? _parseInput(String raw, _SizeUnit unit) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    final parsed = double.tryParse(trimmed);
    if (parsed == null || parsed < 0) return null;
    final multiplier = unit == _SizeUnit.gb ? _kBytesPerGb : _kBytesPerMb;
    return (parsed * multiplier).round();
  }

  void _onInputChanged() {
    if (_syncingInputs) return;
    setState(() {
      _minBytes = _parseInput(_minCtrl.text, _minUnit);
      _maxBytes = _parseInput(_maxCtrl.text, _maxUnit);
    });
  }

  void _applyPreset(FileSizePreset preset) {
    setState(() {
      _minBytes = preset.minBytes;
      _maxBytes = preset.maxBytes;
      _writeBytesToControllers();
    });
  }

  void _onSliderChanged(RangeValues values) {
    final startIdx = values.start.round().clamp(0, kFileSizeSliderStops.length - 1);
    final endIdx = values.end.round().clamp(0, kFileSizeSliderStops.length - 1);
    final startStop = kFileSizeSliderStops[startIdx];
    final endStop = kFileSizeSliderStops[endIdx];
    setState(() {
      _minBytes = (startStop == null || startStop == 0) ? null : startStop;
      _maxBytes = endStop;
      _writeBytesToControllers();
    });
  }

  void _reset() {
    setState(() {
      _minBytes = null;
      _maxBytes = null;
      _includeUnknown = false;
      _writeBytesToControllers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final viewInsetsBottom = MediaQuery.viewInsetsOf(context).bottom;
    final currentDraft = _draftFilter;
    final matched = _matchedCount;
    final total = widget.candidateSizes.length;
    final invalid = _hasInvalidRange;
    final sliderRange = _sliderValues;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: viewInsetsBottom),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.86,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.s.libSizeFilterTitle,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Container(
                      key: const Key('size_filter_preview_count'),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: invalid
                            ? Colors.red.withValues(alpha: 0.14)
                            : accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        invalid
                            ? l10n.s.libSizeRangeInvalid
                            : l10n.s.libSizeMatchedCount('$matched', '$total'),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: invalid ? Colors.redAccent : accent,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.s.libSizeQuickRanges,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: tokens.mutedText,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final preset in kFileSizePresets)
                      ChoiceChip(
                        key: Key('size_preset_${preset.label}'),
                        label: Text(
                          _presetDisplayLabel(preset, l10n),
                          style: const TextStyle(fontSize: 12),
                        ),
                        selected: preset.matches(currentDraft),
                        visualDensity: VisualDensity.compact,
                        onSelected: (_) => _applyPreset(preset),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.s.libSizeDragToAdjust,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: tokens.mutedText,
                      ),
                    ),
                    Text(
                      currentDraft.isActive
                          ? currentDraft.formatShortLabel(l10n)
                          : l10n.s.libSizeNoLimit,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: currentDraft.isActive ? accent : tokens.mutedText,
                      ),
                    ),
                  ],
                ),
                RangeSlider(
                  key: const Key('size_filter_range_slider'),
                  values: sliderRange,
                  min: 0,
                  max: (kFileSizeSliderStops.length - 1).toDouble(),
                  divisions: kFileSizeSliderStops.length - 1,
                  labels: RangeLabels(
                    _formatStopLabel(
                      kFileSizeSliderStops[sliderRange.start.round()],
                      isEnd: false,
                      l10n: l10n,
                    ),
                    _formatStopLabel(
                      kFileSizeSliderStops[sliderRange.end.round()],
                      isEnd: true,
                      l10n: l10n,
                    ),
                  ),
                  onChanged: _onSliderChanged,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.s.libSizeUnlimited, style: TextStyle(fontSize: 11, color: tokens.mutedText)),
                      Text('50M', style: TextStyle(fontSize: 11, color: tokens.mutedText)),
                      Text('500M', style: TextStyle(fontSize: 11, color: tokens.mutedText)),
                      Text('2G', style: TextStyle(fontSize: 11, color: tokens.mutedText)),
                      Text(l10n.s.libSizeUnlimited, style: TextStyle(fontSize: 11, color: tokens.mutedText)),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.s.libSizeExactInputHint,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: tokens.mutedText,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _SizeInputField(
                        fieldKey: const Key('size_filter_min_input'),
                        label: l10n.s.libSizeMin,
                        controller: _minCtrl,
                        unit: _minUnit,
                        onChanged: (_) => _onInputChanged(),
                        onUnitChanged: (u) {
                          setState(() {
                            _minUnit = u;
                            _minBytes = _parseInput(_minCtrl.text, _minUnit);
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        '~',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: tokens.mutedText,
                        ),
                      ),
                    ),
                    Expanded(
                      child: _SizeInputField(
                        fieldKey: const Key('size_filter_max_input'),
                        label: l10n.s.libSizeMax,
                        controller: _maxCtrl,
                        unit: _maxUnit,
                        onChanged: (_) => _onInputChanged(),
                        onUnitChanged: (u) {
                          setState(() {
                            _maxUnit = u;
                            _maxBytes = _parseInput(_maxCtrl.text, _maxUnit);
                          });
                        },
                      ),
                    ),
                  ],
                ),
                if (invalid) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.s.libSizeMinGreaterThanMax,
                    key: const Key('size_filter_error_text'),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.redAccent,
                    ),
                  ),
                ],
                const SizedBox(height: 6),
                SwitchListTile.adaptive(
                  key: const Key('size_filter_include_unknown_switch'),
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    l10n.s.libSizeIncludeUnknown,
                    style: const TextStyle(fontSize: 13.5),
                  ),
                  subtitle: Text(
                    l10n.s.libSizeIncludeUnknownSub,
                    style: TextStyle(fontSize: 11.5, color: tokens.mutedText),
                  ),
                  value: _includeUnknown,
                  onChanged: (v) => setState(() => _includeUnknown = v),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    OutlinedButton(
                      key: const Key('size_filter_reset_button'),
                      onPressed: _reset,
                      child: Text(l10n.s.commonReset),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        key: const Key('size_filter_apply_button'),
                        onPressed: invalid
                            ? null
                            : () => Navigator.of(context).pop(currentDraft),
                        child: Text(
                          currentDraft.isActive
                              ? l10n.s.libSizeApplyMatched('$matched')
                              : l10n.s.libSizeApplyUnlimited,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SizeInputField extends StatelessWidget {
  const _SizeInputField({
    required this.fieldKey,
    required this.label,
    required this.controller,
    required this.unit,
    required this.onChanged,
    required this.onUnitChanged,
  });

  final Key fieldKey;
  final String label;
  final TextEditingController controller;
  final _SizeUnit unit;
  final ValueChanged<String> onChanged;
  final ValueChanged<_SizeUnit> onUnitChanged;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    return Container(
      decoration: BoxDecoration(
        color: tokens.secondaryFill.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: tokens.hairlineSeparator, width: 0.8),
      ),
      padding: const EdgeInsetsDirectional.only(start: 10, end: 4),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              key: fieldKey,
              controller: controller,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
              ],
              style: const TextStyle(fontSize: 13.5),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: label,
                hintStyle: TextStyle(fontSize: 12.5, color: tokens.mutedText),
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
              onChanged: onChanged,
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<_SizeUnit>(
              value: unit,
              isDense: true,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              items: const [
                DropdownMenuItem(value: _SizeUnit.mb, child: Text('MB')),
                DropdownMenuItem(value: _SizeUnit.gb, child: Text('GB')),
              ],
              onChanged: (next) {
                if (next != null) onUnitChanged(next);
              },
            ),
          ),
        ],
      ),
    );
  }
}
