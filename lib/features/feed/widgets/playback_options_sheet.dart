import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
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
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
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
    ),
  );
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

  @override
  State<_PlaybackOptionsSheet> createState() => _PlaybackOptionsSheetState();
}

class _PlaybackOptionsSheetState extends State<_PlaybackOptionsSheet> {
  late double _selectedRate;
  late FeedPlaybackMode _selectedMode;
  late bool _audioOnly;
  late bool _clearScreen;
  late bool _autoPlay;
  VideoFitMode? _selectedFit;
  final ScrollController _scrollCtrl = ScrollController();
  double? _dragStartY;
  bool _dismissTriggered = false;

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _selectedRate = widget.currentRate;
    _selectedMode = widget.currentMode;
    _audioOnly = widget.isAudioOnly;
    _clearScreen = widget.isClearScreen;
    _autoPlay = widget.isAutoPlayNext;
    _selectedFit = widget.currentFit;
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    final l10n = AppLocalizations.of(context);
    final tagsPreview = widget.currentTags.isEmpty
        ? null
        : widget.currentTags.length <= 2
            ? widget.currentTags.map((t) => '#$t').join(' ')
            : '${widget.currentTags.take(2).map((t) => '#$t').join(' ')} +${widget.currentTags.length - 2}';
    return Listener(
      onPointerDown: (event) {
        _dragStartY = event.position.dy;
        _dismissTriggered = false;
      },
      onPointerMove: (event) {
        if (_dismissTriggered || _dragStartY == null) return;
        final atTop = !_scrollCtrl.hasClients || _scrollCtrl.offset <= 1.0;
        if (!atTop) {
          _dragStartY = null;
          return;
        }
        if (event.position.dy - _dragStartY! > 90) {
          _dismissTriggered = true;
          Navigator.of(widget.sheetContext).pop();
        }
      },
      onPointerUp: (_) => _dragStartY = null,
      onPointerCancel: (_) => _dragStartY = null,
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A1D),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: EdgeInsets.fromLTRB(16, 10, 16, 16 + bottomInset),
        child: SingleChildScrollView(
          controller: _scrollCtrl,
          physics: const ClampingScrollPhysics(),
          child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 38,
              height: 4,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Top quick action card: not interested, tags, delete / trash
            Material(
              color: const Color(0xFF28282D),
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
                  const Divider(height: 1, color: Colors.white12),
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
                    const Divider(height: 1, color: Colors.white12),
                    _SheetActionRow(
                      key: const Key('playback_options_ai_enrich'),
                      icon: Icons.auto_awesome_outlined,
                      iconColor: const Color(0xFF00E5D4),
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
                    const Divider(height: 1, color: Colors.white12),
                    _SheetActionRow(
                      key: const Key('playback_options_network_cache'),
                      icon: widget.isNetworkCached!
                          ? Icons.cloud_done_rounded
                          : Icons.cloud_download_outlined,
                      iconColor: widget.isNetworkCached!
                          ? Colors.lightGreenAccent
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
                    const Divider(height: 1, color: Colors.white12),
                    _SheetActionRow(
                      key: const Key('playback_options_network_download'),
                      icon: widget.isNetworkDownloaded!
                          ? Icons.download_done_rounded
                          : (widget.isNetworkDownloading
                              ? Icons.downloading_rounded
                              : Icons.save_alt_rounded),
                      iconColor: widget.isNetworkDownloaded! ||
                              widget.isNetworkDownloading
                          ? Colors.lightBlueAccent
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
                  const Divider(height: 1, color: Colors.white12),
                  _SheetActionRow(
                    icon: Icons.delete_outline_rounded,
                    iconColor: Colors.orangeAccent,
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
                color: const Color(0xFF28282D),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Speed selector row
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.fast_forward_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                            SizedBox(width: 10),
                            Text(
                              '倍速',
                              style: TextStyle(
                                color: Colors.white,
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
                              for (final rate in kPlaybackSpeedOptions)
                                Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: _SheetOptionPill(
                                    label: '${rate}x',
                                    selected:
                                        (_selectedRate - rate).abs() < 0.05,
                                    onTap: () {
                                      setState(() => _selectedRate = rate);
                                      widget.onSelectRate(rate);
                                    },
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: Colors.white12),
                  if (widget.onSelectFit != null && _selectedFit != null) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.aspect_ratio_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                              SizedBox(width: 10),
                              Text(
                                '画面比例',
                                style: TextStyle(
                                  color: Colors.white,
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
                    const Divider(height: 1, color: Colors.white12),
                  ],
                  // Playback mode selector row
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.repeat_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                            SizedBox(width: 10),
                            Text(
                              '播放顺序',
                              style: TextStyle(
                                color: Colors.white,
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
                  const Divider(height: 1, color: Colors.white12),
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
                  const Divider(height: 1, color: Colors.white12),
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
                  const Divider(height: 1, color: Colors.white12),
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
                  const Divider(height: 1, color: Colors.white12),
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
    return InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 10, 8),
        child: Row(
          children: [
            Icon(
              icon,
              color: value ? const Color(0xFF00E5D4) : Colors.white,
              size: 21,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              activeThumbColor: Colors.white,
              activeTrackColor: const Color(0xFF00C2B3),
              inactiveThumbColor: Colors.white70,
              inactiveTrackColor: Colors.white24,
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
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF00D1C1).withValues(alpha: 0.2)
              : Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? const Color(0xFF00D1C1) : Colors.transparent,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? const Color(0xFF00E5D4) : Colors.white70,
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
    final accent = highlighted ? const Color(0xFF00E5D4) : Colors.white;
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
                            ? const Color(0xFF00E5D4)
                            : Colors.white54,
                        fontSize: 12,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.white38,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
