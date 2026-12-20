import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;

import '../../../core/l10n/app_localizations.dart';
import '../../../core/models/media_item.dart';
import '../../../core/player/video_engine.dart';
import '../../../core/providers/app_providers.dart';
import '../feed_controller.dart';

/// Standard discrete playback speed presets shown in the long-press menu.
const kPlaybackSpeedOptions = <double>[0.75, 1.0, 1.25, 1.5, 2.0, 3.0];

/// Opens the TikTok-style dark bottom sheet with playback configuration,
/// audio-only mode, clear-screen toggle, system cast trigger, and cleanup.
Future<void> showPlaybackOptionsSheet({
  required BuildContext context,
  required double currentRate,
  required ValueChanged<double> onSelectRate,
  required FeedPlaybackMode currentMode,
  required ValueChanged<FeedPlaybackMode> onSelectMode,
  required bool isAudioOnly,
  required ValueChanged<bool> onToggleAudioOnly,
  required bool isClearScreen,
  required ValueChanged<bool> onToggleClearScreen,
  required bool isAutoPlayNext,
  required ValueChanged<bool> onToggleAutoPlayNext,
  required VoidCallback onCastTap,
  required VoidCallback onDeleteTap,
  required bool isDisliked,
  required VoidCallback onToggleDislikeTap,
  required List<String> currentTags,
  required VoidCallback onEditTagsTap,
  VideoFitMode? currentFit,
  ValueChanged<VideoFitMode>? onSelectFit,
  bool? isNetworkCached,
  VoidCallback? onToggleNetworkCacheTap,
  bool? isNetworkDownloaded,
  bool isNetworkDownloading = false,
  VoidCallback? onDownloadToLocalTap,
  VoidCallback? onAiEnrichTap,
  VoidCallback? onShowVideoDetailsTap,
  double? initialBrightness,
  ValueChanged<double>? onBrightnessChanged,
  double? currentVolume,
  ValueChanged<double>? onVolumeChanged,
  String? currentFeedSourceLabel,
  VoidCallback? onSelectFeedSourceTap,
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.25),
    isScrollControlled: true,
    builder: (sheetContext) => _PlaybackOptionsSheet(
      sheetContext: sheetContext,
      currentRate: currentRate,
      onSelectRate: onSelectRate,
      currentMode: currentMode,
      onSelectMode: onSelectMode,
      isAudioOnly: isAudioOnly,
      onToggleAudioOnly: onToggleAudioOnly,
      isClearScreen: isClearScreen,
      onToggleClearScreen: onToggleClearScreen,
      isAutoPlayNext: isAutoPlayNext,
      onToggleAutoPlayNext: onToggleAutoPlayNext,
      onCastTap: onCastTap,
      onDeleteTap: onDeleteTap,
      isDisliked: isDisliked,
      onToggleDislikeTap: onToggleDislikeTap,
      currentTags: currentTags,
      onEditTagsTap: onEditTagsTap,
      currentFit: currentFit,
      onSelectFit: onSelectFit,
      isNetworkCached: isNetworkCached,
      onToggleNetworkCacheTap: onToggleNetworkCacheTap,
      isNetworkDownloaded: isNetworkDownloaded,
      isNetworkDownloading: isNetworkDownloading,
      onDownloadToLocalTap: onDownloadToLocalTap,
      onAiEnrichTap: onAiEnrichTap,
      onShowVideoDetailsTap: onShowVideoDetailsTap,
      initialBrightness: initialBrightness,
      onBrightnessChanged: onBrightnessChanged,
      currentVolume: currentVolume,
      onVolumeChanged: onVolumeChanged,
      currentFeedSourceLabel: currentFeedSourceLabel,
      onSelectFeedSourceTap: onSelectFeedSourceTap,
    ),
  );
}

class _SheetPalette {
  const _SheetPalette({
    required this.isDark,
    required this.sheetBg,
    required this.topBorder,
    required this.handleColor,
    required this.cardBg,
    required this.dividerColor,
    required this.primaryText,
    required this.secondaryText,
    required this.chevronColor,
    required this.accent,
    required this.pillBg,
    required this.pillSelectedBg,
    required this.pillText,
    required this.pillSelectedText,
    required this.switchInactiveTrack,
    required this.cacheActiveColor,
    required this.downloadActiveColor,
    required this.deleteColor,
  });

  factory _SheetPalette.of(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final accent = scheme.primary;
    if (isDark) {
      return _SheetPalette(
        isDark: true,
        sheetBg: scheme.surface.withValues(alpha: 0.74),
        topBorder: Colors.white.withValues(alpha: 0.14),
        handleColor: Colors.white24,
        cardBg: scheme.surfaceContainerHighest.withValues(alpha: 0.56),
        dividerColor: Colors.white12,
        primaryText: scheme.onSurface,
        secondaryText: scheme.onSurface.withValues(alpha: 0.6),
        chevronColor: scheme.onSurface.withValues(alpha: 0.38),
        accent: accent,
        pillBg: Colors.white.withValues(alpha: 0.08),
        pillSelectedBg: accent.withValues(alpha: 0.2),
        pillText: scheme.onSurface.withValues(alpha: 0.75),
        pillSelectedText: accent,
        switchInactiveTrack: Colors.white24,
        cacheActiveColor: Colors.lightGreenAccent,
        downloadActiveColor: Colors.lightBlueAccent,
        deleteColor: Colors.orangeAccent,
      );
    }
    return _SheetPalette(
      isDark: false,
      sheetBg: scheme.surface.withValues(alpha: 0.80),
      topBorder: Colors.white.withValues(alpha: 0.65),
      handleColor: Colors.black.withValues(alpha: 0.18),
      cardBg: Colors.white.withValues(alpha: 0.74),
      dividerColor: Colors.black.withValues(alpha: 0.08),
      primaryText: scheme.onSurface,
      secondaryText: scheme.onSurface.withValues(alpha: 0.62),
      chevronColor: scheme.onSurface.withValues(alpha: 0.38),
      accent: accent,
      pillBg: Colors.black.withValues(alpha: 0.05),
      pillSelectedBg: accent.withValues(alpha: 0.14),
      pillText: scheme.onSurface.withValues(alpha: 0.75),
      pillSelectedText: accent,
      switchInactiveTrack: Colors.black.withValues(alpha: 0.18),
      cacheActiveColor: Colors.green.shade600,
      downloadActiveColor: Colors.blue.shade600,
      deleteColor: Colors.deepOrange.shade500,
    );
  }

  final bool isDark;
  final Color sheetBg;
  final Color topBorder;
  final Color handleColor;
  final Color cardBg;
  final Color dividerColor;
  final Color primaryText;
  final Color secondaryText;
  final Color chevronColor;
  final Color accent;
  final Color pillBg;
  final Color pillSelectedBg;
  final Color pillText;
  final Color pillSelectedText;
  final Color switchInactiveTrack;
  final Color cacheActiveColor;
  final Color downloadActiveColor;
  final Color deleteColor;
}

class _PlaybackOptionsSheet extends StatefulWidget {
  const _PlaybackOptionsSheet({
    required this.sheetContext,
    required this.currentRate,
    required this.onSelectRate,
    required this.currentMode,
    required this.onSelectMode,
    required this.isAudioOnly,
    required this.onToggleAudioOnly,
    required this.isClearScreen,
    required this.onToggleClearScreen,
    required this.isAutoPlayNext,
    required this.onToggleAutoPlayNext,
    required this.onCastTap,
    required this.onDeleteTap,
    required this.isDisliked,
    required this.onToggleDislikeTap,
    required this.currentTags,
    required this.onEditTagsTap,
    this.currentFit,
    this.onSelectFit,
    this.isNetworkCached,
    this.onToggleNetworkCacheTap,
    this.isNetworkDownloaded,
    this.isNetworkDownloading = false,
    this.onDownloadToLocalTap,
    this.onAiEnrichTap,
    this.onShowVideoDetailsTap,
    this.initialBrightness,
    this.onBrightnessChanged,
    this.currentVolume,
    this.onVolumeChanged,
    this.currentFeedSourceLabel,
    this.onSelectFeedSourceTap,
  });

  final BuildContext sheetContext;
  final double currentRate;
  final ValueChanged<double> onSelectRate;
  final FeedPlaybackMode currentMode;
  final ValueChanged<FeedPlaybackMode> onSelectMode;
  final bool isAudioOnly;
  final ValueChanged<bool> onToggleAudioOnly;
  final bool isClearScreen;
  final ValueChanged<bool> onToggleClearScreen;
  final bool isAutoPlayNext;
  final ValueChanged<bool> onToggleAutoPlayNext;
  final VoidCallback onCastTap;
  final VoidCallback onDeleteTap;
  final bool isDisliked;
  final VoidCallback onToggleDislikeTap;
  final List<String> currentTags;
  final VoidCallback onEditTagsTap;
  final VideoFitMode? currentFit;
  final ValueChanged<VideoFitMode>? onSelectFit;
  final bool? isNetworkCached;
  final VoidCallback? onToggleNetworkCacheTap;
  final bool? isNetworkDownloaded;
  final bool isNetworkDownloading;
  final VoidCallback? onDownloadToLocalTap;
  final VoidCallback? onAiEnrichTap;
  final VoidCallback? onShowVideoDetailsTap;
  final double? initialBrightness;
  final ValueChanged<double>? onBrightnessChanged;
  final double? currentVolume;
  final ValueChanged<double>? onVolumeChanged;
  final String? currentFeedSourceLabel;
  final VoidCallback? onSelectFeedSourceTap;

  @override
  State<_PlaybackOptionsSheet> createState() => _PlaybackOptionsSheetState();
}

class _PlaybackOptionsSheetState extends State<_PlaybackOptionsSheet>
    with SingleTickerProviderStateMixin {
  late double _selectedRate;
  late FeedPlaybackMode _selectedMode;
  late bool _audioOnly;
  late bool _clearScreen;
  late bool _autoPlay;
  VideoFitMode? _selectedFit;
  late double _brightness;
  late bool _isCustomBrightness;
  late double _volume;
  final ScrollController _scrollCtrl = ScrollController();
  late final AnimationController _snapBackCtrl;
  Animation<double>? _snapBackAnim;

  double _dragOffset = 0;
  double? _lastPointerX;
  double? _lastPointerY;
  DateTime? _lastPointerTime;
  double _lastVelocityY = 0;
  bool _pullingSheet = false;
  bool _dismissTriggered = false;

  @override
  void initState() {
    super.initState();
    _selectedRate = widget.currentRate;
    _selectedMode = widget.currentMode;
    _audioOnly = widget.isAudioOnly;
    _clearScreen = widget.isClearScreen;
    _autoPlay = widget.isAutoPlayNext;
    _selectedFit = widget.currentFit;
    _isCustomBrightness = widget.initialBrightness != null;
    _brightness = (widget.initialBrightness ?? 0.5).clamp(0.05, 1.0);
    _volume = (widget.currentVolume ?? 100.0).clamp(0.0, 200.0);
    _snapBackCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    )..addListener(() {
        if (_snapBackAnim != null && mounted) {
          setState(() => _dragOffset = _snapBackAnim!.value);
        }
      });
  }

  @override
  void dispose() {
    _snapBackCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _animateSnapBack() {
    if (_dragOffset <= 0) return;
    _snapBackAnim = Tween<double>(begin: _dragOffset, end: 0).animate(
      CurvedAnimation(parent: _snapBackCtrl, curve: Curves.easeOutCubic),
    );
    _snapBackCtrl.forward(from: 0);
  }

  void _finishDrag(double sheetHeight) {
    if (_dismissTriggered) return;
    final shouldDismiss =
        _dragOffset > sheetHeight * 0.24 || _lastVelocityY > 650;
    _pullingSheet = false;
    _lastPointerX = null;
    _lastPointerY = null;
    _lastPointerTime = null;
    _lastVelocityY = 0;
    if (shouldDismiss) {
      _dismissTriggered = true;
      Navigator.of(widget.sheetContext).pop();
    } else {
      _animateSnapBack();
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = _SheetPalette.of(context);
    final screenHeight = MediaQuery.sizeOf(context).height;
    final sheetHeight = screenHeight * 0.5;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    final l10n = AppLocalizations.of(context);
    final tagsPreview = widget.currentTags.isEmpty
        ? null
        : widget.currentTags.length <= 2
            ? widget.currentTags.map((t) => '#$t').join(' ')
            : '${widget.currentTags.take(2).map((t) => '#$t').join(' ')} +${widget.currentTags.length - 2}';
    return Transform.translate(
      offset: Offset(0, _dragOffset),
      child: Listener(
        onPointerDown: (event) {
          _snapBackCtrl.stop();
          _lastPointerX = event.position.dx;
          _lastPointerY = event.position.dy;
          _lastPointerTime = DateTime.now();
          _lastVelocityY = 0;
          _pullingSheet = false;
          _dismissTriggered = false;
        },
        onPointerMove: (event) {
          if (_dismissTriggered) return;
          final prevX = _lastPointerX;
          final prevY = _lastPointerY;
          final prevTime = _lastPointerTime;
          final now = DateTime.now();
          _lastPointerX = event.position.dx;
          _lastPointerY = event.position.dy;
          _lastPointerTime = now;
          if (prevY == null) return;
          final dx = prevX != null ? event.position.dx - prevX : 0.0;
          final dy = event.position.dy - prevY;
          if (prevTime != null) {
            final dtMs = now.difference(prevTime).inMilliseconds;
            if (dtMs > 0) {
              _lastVelocityY = (dy / dtMs) * 1000;
            }
          }
          final atTop = !_scrollCtrl.hasClients || _scrollCtrl.offset <= 0.5;
          if (!_pullingSheet) {
            if (atTop && dy > 0 && dy.abs() > dx.abs() * 1.2) {
              _pullingSheet = true;
            } else {
              return;
            }
          }
          final nextOffset = (_dragOffset + dy).clamp(0.0, sheetHeight);
          if (nextOffset == 0 && dy < 0) {
            _pullingSheet = false;
          }
          setState(() => _dragOffset = nextOffset);
        },
        onPointerUp: (_) => _finishDrag(sheetHeight),
        onPointerCancel: (_) => _finishDrag(sheetHeight),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 26, sigmaY: 26),
            child: Container(
              key: const Key('playback_options_sheet_container'),
              height: sheetHeight,
              decoration: BoxDecoration(
                color: palette.sheetBg,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                border: Border(
                  top: BorderSide(
                    color: palette.topBorder,
                    width: 0.9,
                  ),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
          child: Column(
            children: [
              // Fixed drag handle at the top of the half-screen sheet
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onVerticalDragUpdate: (details) {
                  if (_dismissTriggered) return;
                  _snapBackCtrl.stop();
                  final nextOffset = (_dragOffset + details.delta.dy)
                      .clamp(0.0, sheetHeight);
                  setState(() => _dragOffset = nextOffset);
                },
                onVerticalDragEnd: (details) {
                  _lastVelocityY = details.velocity.pixelsPerSecond.dy;
                  _finishDrag(sheetHeight);
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 2, bottom: 12),
                  child: Center(
                    child: Container(
                      key: const Key('playback_options_drag_handle'),
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: palette.handleColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  key: const Key('playback_options_scroll_view'),
                  controller: _scrollCtrl,
                  physics: _pullingSheet && _dragOffset > 0
                      ? const NeverScrollableScrollPhysics()
                      : const ClampingScrollPhysics(),
                  padding: EdgeInsets.only(bottom: 16 + bottomInset),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
            // Top quick action card: not interested, tags, delete / trash
            Material(
              color: palette.cardBg,
              borderRadius: BorderRadius.circular(14),
              clipBehavior: Clip.antiAlias,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _SheetActionRow(
                    icon: Icons.heart_broken_outlined,
                    title: widget.isDisliked
                        ? l10n.undoNotInterested
                        : l10n.notInterested,
                    highlighted: widget.isDisliked,
                    onTap: () {
                      Navigator.of(widget.sheetContext).pop();
                      widget.onToggleDislikeTap();
                    },
                  ),
                  if (widget.onSelectFeedSourceTap != null) ...[
                    Divider(height: 1, color: palette.dividerColor),
                    _SheetActionRow(
                      key: const Key('playback_options_feed_source'),
                      icon: Icons.video_collection_outlined,
                      title: '刷片内容来源',
                      trailingText: widget.currentFeedSourceLabel,
                      onTap: () {
                        Navigator.of(widget.sheetContext).pop();
                        widget.onSelectFeedSourceTap!();
                      },
                    ),
                  ],
                  Divider(height: 1, color: palette.dividerColor),
                  _SheetActionRow(
                    icon: Icons.label_outline_rounded,
                    title: l10n.manageTags,
                    trailingText: tagsPreview,
                    onTap: () {
                      Navigator.of(widget.sheetContext).pop();
                      widget.onEditTagsTap();
                    },
                  ),
                  if (widget.onAiEnrichTap != null) ...[
                    Divider(height: 1, color: palette.dividerColor),
                    _SheetActionRow(
                      key: const Key('playback_options_ai_enrich'),
                      icon: Icons.auto_awesome_outlined,
                      iconColor: palette.accent,
                      title: 'AI 识片 / 刮削打标',
                      onTap: () {
                        Navigator.of(widget.sheetContext).pop();
                        widget.onAiEnrichTap!();
                      },
                    ),
                  ],
                  if (widget.isNetworkCached != null &&
                      widget.onToggleNetworkCacheTap != null &&
                      widget.isNetworkDownloaded != true &&
                      !widget.isNetworkDownloading) ...[
                    Divider(height: 1, color: palette.dividerColor),
                    _SheetActionRow(
                      key: const Key('playback_options_network_cache'),
                      icon: widget.isNetworkCached!
                          ? Icons.cloud_done_rounded
                          : Icons.cloud_download_outlined,
                      iconColor: widget.isNetworkCached!
                          ? palette.cacheActiveColor
                          : null,
                      title: widget.isNetworkCached!
                          ? '已缓存到本地 · 删除缓存'
                          : '缓存到本地',
                      trailingText:
                          widget.isNetworkCached! ? '已缓存' : '临时可清理',
                      onTap: () {
                        Navigator.of(widget.sheetContext).pop();
                        widget.onToggleNetworkCacheTap!();
                      },
                    ),
                  ],
                  if (widget.isNetworkDownloaded != null &&
                      widget.onDownloadToLocalTap != null) ...[
                    Divider(height: 1, color: palette.dividerColor),
                    _SheetActionRow(
                      key: const Key('playback_options_network_download'),
                      icon: widget.isNetworkDownloaded!
                          ? Icons.download_done_rounded
                          : (widget.isNetworkDownloading
                              ? Icons.downloading_rounded
                              : Icons.save_alt_rounded),
                      iconColor: widget.isNetworkDownloaded! ||
                              widget.isNetworkDownloading
                          ? palette.downloadActiveColor
                          : null,
                      title: widget.isNetworkDownloaded!
                          ? '已永久下载到相册'
                          : (widget.isNetworkDownloading
                              ? '正在永久下载到相册…'
                              : (widget.isNetworkCached == true
                                  ? '将缓存转存为永久下载'
                                  : '下载到相册（永久保存）')),
                      trailingText: widget.isNetworkDownloaded!
                          ? '已下载'
                          : (widget.isNetworkDownloading
                              ? '下载中'
                              : (widget.isNetworkCached == true
                                  ? '秒转存'
                                  : '不受清理')),
                      onTap: () {
                        Navigator.of(widget.sheetContext).pop();
                        widget.onDownloadToLocalTap!();
                      },
                    ),
                  ],
                  if (widget.onShowVideoDetailsTap != null) ...[
                    Divider(height: 1, color: palette.dividerColor),
                    _SheetActionRow(
                      key: const Key('playback_options_video_details'),
                      icon: Icons.info_outline_rounded,
                      title: '视频详情',
                      trailingText: '编码 / 分辨率 / 码率',
                      onTap: () {
                        Navigator.of(widget.sheetContext).pop();
                        widget.onShowVideoDetailsTap!();
                      },
                    ),
                  ],
                  Divider(height: 1, color: palette.dividerColor),
                  _SheetActionRow(
                    icon: Icons.delete_outline_rounded,
                    iconColor: palette.deleteColor,
                    title: l10n.cleanupToTrash,
                    onTap: () {
                      Navigator.of(widget.sheetContext).pop();
                      widget.onDeleteTap();
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Main settings card
            Container(
              decoration: BoxDecoration(
                color: palette.cardBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Compact Douyin-style single-line speed selector row
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    child: Row(
                      children: [
                        Icon(
                          Icons.fast_forward_rounded,
                          color: palette.primaryText,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '倍速',
                          style: TextStyle(
                            color: palette.primaryText,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                for (final rate in kPlaybackSpeedOptions)
                                  Padding(
                                    padding: const EdgeInsets.only(right: 4),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(14),
                                      onTap: () {
                                        setState(() => _selectedRate = rate);
                                        widget.onSelectRate(rate);
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        child: Text(
                                          rate == rate.roundToDouble()
                                              ? rate.toStringAsFixed(1)
                                              : rate.toString(),
                                          style: TextStyle(
                                            color: (_selectedRate - rate).abs() <
                                                    0.05
                                                ? palette.accent
                                                : palette.pillText,
                                            fontSize: 14,
                                            fontWeight:
                                                (_selectedRate - rate).abs() <
                                                        0.05
                                                    ? FontWeight.w700
                                                    : FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: palette.dividerColor),
                  if (widget.onBrightnessChanged != null) ...[
                    Padding(
                      key: const Key('playback_options_brightness_row'),
                      padding: const EdgeInsets.fromLTRB(16, 10, 12, 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.brightness_6_rounded,
                                color: _isCustomBrightness
                                    ? palette.accent
                                    : palette.primaryText,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                '提高亮度',
                                style: TextStyle(
                                  color: palette.primaryText,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _isCustomBrightness
                                    ? '${(_brightness * 100).round()}%'
                                    : '跟随系统',
                                style: TextStyle(
                                  color: _isCustomBrightness
                                      ? palette.accent
                                      : palette.secondaryText,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Spacer(),
                              if (_isCustomBrightness)
                                TextButton(
                                  key: const Key(
                                    'playback_options_brightness_reset',
                                  ),
                                  style: TextButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                  ),
                                  onPressed: () {
                                    setState(() => _isCustomBrightness = false);
                                    widget.onBrightnessChanged!(-1.0);
                                  },
                                  child: const Text(
                                    '恢复默认',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          AppleCapsuleSlider(
                            key: const Key(
                              'playback_options_brightness_slider',
                            ),
                            value: _brightness.clamp(0.05, 1.0),
                            min: 0.05,
                            max: 1.0,
                            activeColor: palette.accent,
                            trackColor: palette.pillBg,
                            icon: Icons.brightness_6_rounded,
                            label: _isCustomBrightness
                                ? '${(_brightness * 100).round()}%'
                                : '跟随系统',
                            onChanged: (value) {
                              setState(() {
                                _brightness = value;
                                _isCustomBrightness = true;
                              });
                              widget.onBrightnessChanged!(value);
                            },
                          ),
                          const SizedBox(height: 4),
                        ],
                      ),
                    ),
                    Divider(height: 1, color: palette.dividerColor),
                  ],
                  if (widget.onVolumeChanged != null) ...[
                    Padding(
                      key: const Key('playback_options_volume_row'),
                      padding: const EdgeInsets.fromLTRB(16, 10, 12, 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _volume <= 0.5
                                    ? Icons.volume_off_rounded
                                    : Icons.volume_up_rounded,
                                color: _volume > 100.5
                                    ? palette.accent
                                    : palette.primaryText,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                '提高音量',
                                style: TextStyle(
                                  color: palette.primaryText,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _volume > 100.5
                                    ? '${_volume.round()}%（增益）'
                                    : '${_volume.round()}%',
                                style: TextStyle(
                                  color: _volume > 100.5
                                      ? palette.accent
                                      : palette.secondaryText,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Spacer(),
                              if ((_volume - 100.0).abs() > 1.0)
                                TextButton(
                                  key: const Key(
                                    'playback_options_volume_reset',
                                  ),
                                  style: TextButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                  ),
                                  onPressed: () {
                                    setState(() => _volume = 100.0);
                                    widget.onVolumeChanged!(100.0);
                                  },
                                  child: const Text(
                                    '100%',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          AppleCapsuleSlider(
                            key: const Key('playback_options_volume_slider'),
                            value: _volume.clamp(0.0, 200.0),
                            min: 0.0,
                            max: 200.0,
                            divisions: 40,
                            markerFraction: 0.5,
                            activeColor: palette.accent,
                            trackColor: palette.pillBg,
                            icon: _volume <= 0.5
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            label: _volume > 100.5
                                ? '${_volume.round()}% 增益'
                                : '${_volume.round()}%',
                            onChanged: (value) {
                              setState(() => _volume = value);
                              widget.onVolumeChanged!(value);
                            },
                          ),
                          const SizedBox(height: 4),
                        ],
                      ),
                    ),
                    Divider(height: 1, color: palette.dividerColor),
                  ],
                  if (widget.onSelectFit != null && _selectedFit != null) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.aspect_ratio_rounded,
                                color: palette.primaryText,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                '画面比例',
                                style: TextStyle(
                                  color: palette.primaryText,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                for (final mode in VideoFitMode.values)
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: _SheetOptionPill(
                                      label: mode.label,
                                      selected: _selectedFit == mode,
                                      onTap: () {
                                        setState(() => _selectedFit = mode);
                                        widget.onSelectFit!(mode);
                                      },
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1, color: palette.dividerColor),
                  ],
                  // Playback mode selector row
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.repeat_rounded,
                              color: palette.primaryText,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '播放顺序',
                              style: TextStyle(
                                color: palette.primaryText,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final mode in FeedPlaybackMode.values)
                              _SheetOptionPill(
                                label: mode.label,
                                selected: _selectedMode == mode,
                                onTap: () {
                                  setState(() => _selectedMode = mode);
                                  widget.onSelectMode(mode);
                                },
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: palette.dividerColor),
                  // Auto-play next video toggle
                  _SheetSwitchRow(
                    icon: Icons.skip_next_rounded,
                    title: l10n.autoPlayNext,
                    subtitle: l10n.autoPlayNextHint,
                    value: _autoPlay,
                    onChanged: (v) {
                      setState(() => _autoPlay = v);
                      widget.onToggleAutoPlayNext(v);
                    },
                  ),
                  Divider(height: 1, color: palette.dividerColor),
                  // System wireless cast
                  _SheetActionRow(
                    icon: Icons.cast_rounded,
                    title: '投屏',
                    trailingText: '无线投屏设置',
                    onTap: () {
                      Navigator.of(widget.sheetContext).pop();
                      widget.onCastTap();
                    },
                  ),
                  Divider(height: 1, color: palette.dividerColor),
                  // Audio-only background mode
                  _SheetActionRow(
                    icon: Icons.headphones_rounded,
                    title: '听视频',
                    trailingText: _audioOnly ? '已开启 (点击关闭)' : '省电熄屏/后台听音',
                    highlighted: _audioOnly,
                    onTap: () {
                      final next = !_audioOnly;
                      setState(() => _audioOnly = next);
                      Navigator.of(widget.sheetContext).pop();
                      widget.onToggleAudioOnly(next);
                    },
                  ),
                  Divider(height: 1, color: palette.dividerColor),
                  // Clear screen mode
                  _SheetActionRow(
                    icon: Icons.crop_free_rounded,
                    title: '清屏播放',
                    trailingText: _clearScreen ? '退出清屏' : '隐藏按钮与文字',
                    highlighted: _clearScreen,
                    onTap: () {
                      final next = !_clearScreen;
                      setState(() => _clearScreen = next);
                      Navigator.of(widget.sheetContext).pop();
                      widget.onToggleClearScreen(next);
                    },
                  ),
                ],
              ),
            ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
          ),
        ),
      ),
    );
  }
}

class _SheetSwitchRow extends StatelessWidget {
  const _SheetSwitchRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = _SheetPalette.of(context);
    return InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 10, 8),
        child: Row(
          children: [
            Icon(
              icon,
              color: value ? palette.accent : palette.primaryText,
              size: 21,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: palette.primaryText,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: palette.secondaryText,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              activeThumbColor: Colors.white,
              activeTrackColor: palette.accent,
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: palette.switchInactiveTrack,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetOptionPill extends StatelessWidget {
  const _SheetOptionPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = _SheetPalette.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? palette.pillSelectedBg : palette.pillBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? palette.accent : Colors.transparent,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? palette.pillSelectedText : palette.pillText,
            fontSize: 13,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _SheetActionRow extends StatelessWidget {
  const _SheetActionRow({
    super.key,
    required this.icon,
    required this.title,
    this.iconColor,
    this.trailingText,
    this.highlighted = false,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final Color? iconColor;
  final String? trailingText;
  final bool highlighted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = _SheetPalette.of(context);
    final accent = highlighted ? palette.accent : palette.primaryText;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? accent, size: 21),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                color: accent,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: trailingText != null
                  ? Text(
                      trailingText!,
                      textAlign: TextAlign.end,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: highlighted
                            ? palette.accent
                            : palette.secondaryText,
                        fontSize: 12,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.chevron_right_rounded,
              color: palette.chevronColor,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

/// Displays a structured media telemetry dialog combining live `libmpv`
/// [VideoDetails] with persisted [MediaItem] metadata fallbacks.
Future<void> showVideoDetailsDialog({
  required BuildContext context,
  required MediaItem item,
  required Future<VideoDetails> Function() loadDetails,
}) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => _VideoDetailsDialog(
      item: item,
      detailsFuture: loadDetails(),
    ),
  );
}

class _VideoDetailsDialog extends StatelessWidget {
  const _VideoDetailsDialog({
    required this.item,
    required this.detailsFuture,
  });

  final MediaItem item;
  final Future<VideoDetails> detailsFuture;

  String _inferContainerFormat(VideoDetails details) {
    final fromEngine = details.containerFormat?.trim();
    if (fromEngine != null && fromEngine.isNotEmpty) {
      return fromEngine.toUpperCase();
    }
    final rawPath =
        item.relativePath.isNotEmpty ? item.relativePath : item.uri;
    final clean = rawPath.split('?').first;
    final ext = p.extension(clean).replaceFirst('.', '').trim().toUpperCase();
    if (ext.isNotEmpty) return ext;
    return '未知';
  }

  String _formatDuration(Duration d) {
    final total = d.inSeconds;
    if (total <= 0) return '未知';
    final h = total ~/ 3600;
    final m = (total % 3600) ~/ 60;
    final s = total % 60;
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:'
          '${m.toString().padLeft(2, '0')}:'
          '${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  String _formatFileSize(int bytes) {
    if (bytes <= 0) return '未知';
    if (bytes >= 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    }
    if (bytes >= 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '$bytes B';
  }

  String _formatBitrate(int? bps) {
    if (bps == null || bps <= 0) return '未知';
    if (bps >= 1000 * 1000) {
      return '${(bps / (1000 * 1000)).toStringAsFixed(2)} Mbps';
    }
    return '${(bps / 1000).toStringAsFixed(0)} kbps';
  }

  String _formatSourceType(MediaSourceType type) => switch (type) {
        MediaSourceType.local => '本地媒体库',
        MediaSourceType.smb => 'SMB 局域网共享',
        MediaSourceType.webdav => 'WebDAV 远程库',
        MediaSourceType.remoteFeed => '网络订阅 / 嗅探流',
        MediaSourceType.script => '扩展源',
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return AlertDialog(
      key: const Key('video_details_dialog'),
      title: const Row(
        children: [
          Icon(Icons.info_outline_rounded, size: 22),
          SizedBox(width: 8),
          Text('视频详情'),
        ],
      ),
      content: SizedBox(
        width: 360,
        child: FutureBuilder<VideoDetails>(
          future: detailsFuture,
          builder: (context, snapshot) {
            final details = snapshot.data ?? const VideoDetails();
            final effectiveDuration = details.duration > Duration.zero
                ? details.duration
                : Duration(milliseconds: item.durationMs);
            final resolution = details.width > 0 && details.height > 0
                ? '${details.width} × ${details.height}'
                : '未知';
            final videoCodec =
                (details.videoCodec?.trim().isNotEmpty == true
                        ? details.videoCodec!.trim()
                        : item.codec.trim())
                    .toUpperCase();
            final audioParts = <String>[
              if (details.audioCodec?.trim().isNotEmpty == true)
                details.audioCodec!.trim().toUpperCase(),
              if (details.audioSampleRate != null &&
                  details.audioSampleRate! > 0)
                '${(details.audioSampleRate! / 1000).toStringAsFixed(1)} kHz',
              if (details.audioChannels?.trim().isNotEmpty == true)
                details.audioChannels!.trim(),
            ];
            final fpsLabel = details.fps != null && details.fps! > 0
                ? '${details.fps!.toStringAsFixed(2)} fps'
                : '未知';
            int? overallBitrate = details.overallBitrateBps;
            if ((overallBitrate == null || overallBitrate <= 0) &&
                item.sizeBytes > 0 &&
                effectiveDuration.inMilliseconds > 0) {
              overallBitrate =
                  ((item.sizeBytes * 8) / (effectiveDuration.inMilliseconds / 1000.0))
                      .round();
            }
            final bitrateParts = <String>[
              if (overallBitrate != null && overallBitrate > 0)
                _formatBitrate(overallBitrate),
              if (details.videoBitrateBps != null &&
                  details.videoBitrateBps! > 0)
                '视频 ${_formatBitrate(details.videoBitrateBps)}',
              if (details.audioBitrateBps != null &&
                  details.audioBitrateBps! > 0)
                '音频 ${_formatBitrate(details.audioBitrateBps)}',
            ];
            final pathValue = item.uri.isNotEmpty ? item.uri : item.relativePath;

            final rows = <(String, String)>[
              ('标题', item.title),
              ('封装格式', _inferContainerFormat(details)),
              ('视频编码', videoCodec.isEmpty ? '未知' : videoCodec),
              ('音频编码', audioParts.isEmpty ? '未知' : audioParts.join(' · ')),
              ('分辨率', resolution),
              ('帧率', fpsLabel),
              ('码率', bitrateParts.isEmpty ? '未知' : bitrateParts.join(' / ')),
              ('时长', _formatDuration(effectiveDuration)),
              ('文件大小', _formatFileSize(item.sizeBytes)),
              ('来源', _formatSourceType(item.sourceType)),
              ('路径 / 地址', pathValue.isEmpty ? '未知' : pathValue),
            ];

            return SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const Padding(
                      padding: EdgeInsets.only(bottom: 12),
                      child: LinearProgressIndicator(minHeight: 2),
                    ),
                  for (final entry in rows)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 82,
                            child: Text(
                              entry.$1,
                              style: TextStyle(
                                color: scheme.onSurface.withValues(alpha: 0.62),
                                fontSize: 13,
                              ),
                            ),
                          ),
                          Expanded(
                            child: SelectableText(
                              entry.$2,
                              style: TextStyle(
                                color: scheme.onSurface,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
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
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('关闭'),
        ),
      ],
    );
  }
}


/// Apple iOS Control Center–style thick capsule slider without a circular thumb.
/// Supports tapping or dragging horizontally anywhere along the bar.
class AppleCapsuleSlider extends StatefulWidget {
  const AppleCapsuleSlider({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.activeColor,
    required this.trackColor,
    required this.onChanged,
    this.divisions,
    this.markerFraction,
    this.icon,
    this.label,
    this.height = 36.0,
  });

  final double value;
  final double min;
  final double max;
  final Color activeColor;
  final Color trackColor;
  final ValueChanged<double> onChanged;
  final int? divisions;
  final double? markerFraction;
  final IconData? icon;
  final String? label;
  final double height;

  @override
  State<AppleCapsuleSlider> createState() => _AppleCapsuleSliderState();
}

class _AppleCapsuleSliderState extends State<AppleCapsuleSlider> {
  bool _dragging = false;

  void _updateFromDx(double dx, double width) {
    if (width <= 0 || widget.max <= widget.min) return;
    final ratio = (dx / width).clamp(0.0, 1.0);
    var next = widget.min + ratio * (widget.max - widget.min);
    if (widget.divisions != null && widget.divisions! > 0) {
      final step = (widget.max - widget.min) / widget.divisions!;
      next = (widget.min + ((next - widget.min) / step).round() * step)
          .clamp(widget.min, widget.max);
    }
    widget.onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final span = widget.max - widget.min;
    final fraction =
        span > 0 ? ((widget.value - widget.min) / span).clamp(0.0, 1.0) : 0.0;
    final radius = BorderRadius.circular(13);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fgColor = isDark ? Colors.white : Colors.black87;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (details) =>
              _updateFromDx(details.localPosition.dx, width),
          onHorizontalDragStart: (details) {
            setState(() => _dragging = true);
            _updateFromDx(details.localPosition.dx, width);
          },
          onHorizontalDragUpdate: (details) =>
              _updateFromDx(details.localPosition.dx, width),
          onHorizontalDragEnd: (_) => setState(() => _dragging = false),
          onHorizontalDragCancel: () => setState(() => _dragging = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 110),
            height: _dragging ? widget.height + 2 : widget.height,
            decoration: BoxDecoration(
              color: widget.trackColor,
              borderRadius: radius,
              border: Border.all(
                color: _dragging
                    ? widget.activeColor.withValues(alpha: 0.65)
                    : Colors.white.withValues(alpha: isDark ? 0.10 : 0.16),
                width: _dragging ? 1.2 : 0.8,
              ),
            ),
            child: ClipRRect(
              borderRadius: radius,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: fraction,
                    child: Container(
                      color: widget.activeColor.withValues(
                        alpha: _dragging ? 0.92 : 0.82,
                      ),
                    ),
                  ),
                  if (widget.markerFraction != null)
                    Align(
                      alignment: Alignment(widget.markerFraction! * 2 - 1, 0),
                      child: Container(
                        width: 1.5,
                        height: widget.height * 0.44,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.50),
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        if (widget.icon != null)
                          Icon(
                            widget.icon,
                            size: 17,
                            color: fraction > 0.12
                                ? Colors.white
                                : fgColor.withValues(alpha: 0.78),
                          ),
                        const Spacer(),
                        if (widget.label != null)
                          Text(
                            widget.label!,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: fraction > 0.82
                                  ? Colors.white
                                  : fgColor.withValues(alpha: 0.84),
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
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
      },
    );
  }
}
