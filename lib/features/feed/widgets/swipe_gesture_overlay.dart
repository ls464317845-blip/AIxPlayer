import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/providers/app_providers.dart';

/// Fullscreen TikTok-style gesture overlay supporting:
/// - Single tap: toggle play/pause with transient center icon.
/// - Double tap: toggle favorite with heart burst animation.
/// - Horizontal drag: scrub seek position with center time HUD.
/// - Long press: hold-to-speed (with slide-down-to-lock / slide-down-to-unlock
///   target zone) or open unified playback options sheet.
/// - Pinch zoom & pan via [InteractiveViewer] (`1.0x ~ 4.0x`).
class SwipeGestureOverlay extends StatefulWidget {
  const SwipeGestureOverlay({
    super.key,
    required this.child,
    required this.isPlaying,
    required this.currentPosition,
    required this.totalDuration,
    required this.onTogglePlayPause,
    required this.onDoubleTapFavorite,
    required this.onSeek,
    this.onLongPressMenu,
    this.gesturePreset = GesturePreset.classicSwipe,
    this.isLandscape = false,
    this.longPressSpeed = 2.0,
    this.speedBarStyle = EdgeSpeedBarStyle.tiered,
    this.isSpeedLocked = false,
    this.lockedSpeed,
    this.onToggleControls,
    this.onHoldSpeedStart,
    this.onHoldSpeedEnd,
    this.onHoldSpeedChange,
    this.onLockSpeed,
    this.onUnlockSpeed,
    this.onHoldSpeedActiveChanged,
  });

  /// 5-tier speeds displayed on the vertical edge speed bar (top = fastest).
  static const List<double> edgeSpeedTiers = <double>[
    2.0,
    1.5,
    1.25,
    1.0,
    0.75,
  ];

  final Widget child;
  final bool isPlaying;
  final Duration currentPosition;
  final Duration totalDuration;
  final VoidCallback onTogglePlayPause;
  final VoidCallback onDoubleTapFavorite;
  final ValueChanged<Duration> onSeek;
  final VoidCallback? onLongPressMenu;
  final GesturePreset gesturePreset;
  final bool isLandscape;
  final double longPressSpeed;
  final EdgeSpeedBarStyle speedBarStyle;
  final bool isSpeedLocked;
  final double? lockedSpeed;
  final VoidCallback? onToggleControls;
  final VoidCallback? onHoldSpeedStart;
  final VoidCallback? onHoldSpeedEnd;
  final ValueChanged<double>? onHoldSpeedChange;
  final ValueChanged<double>? onLockSpeed;
  final VoidCallback? onUnlockSpeed;
  final ValueChanged<bool>? onHoldSpeedActiveChanged;

  @override
  State<SwipeGestureOverlay> createState() => _SwipeGestureOverlayState();
}

class _SwipeGestureOverlayState extends State<SwipeGestureOverlay> {
  bool _isSeeking = false;
  Duration _seekPreview = Duration.zero;
  int _seekDeltaSeconds = 0;

  bool _showHeartBurst = false;
  bool _isHoldSpeeding = false;
  bool _showSpeedBarAfterRelease = false;
  bool _holdOnLeftSide = false;
  double _activeHoldSpeed = 2.0;
  double _initialHoldSpeed = 2.0;
  String? _speedToastMessage;
  Timer? _speedToastTimer;
  Timer? _speedBarHideTimer;

  @override
  void dispose() {
    _speedToastTimer?.cancel();
    _speedBarHideTimer?.cancel();
    super.dispose();
  }

  void _setHoldSpeeding(bool active) {
    if (_isHoldSpeeding == active) return;
    _isHoldSpeeding = active;
    widget.onHoldSpeedActiveChanged?.call(active);
  }

  void _showTransientSpeedToast(String message) {
    _speedToastTimer?.cancel();
    setState(() => _speedToastMessage = message);
    _speedToastTimer = Timer(const Duration(milliseconds: 1800), () {
      if (mounted) {
        setState(() => _speedToastMessage = null);
      }
    });
  }

  void _handleHorizontalDragStart(DragStartDetails details) {
    setState(() {
      _isSeeking = true;
      _seekPreview = widget.currentPosition;
      _seekDeltaSeconds = 0;
    });
  }

  void _handleHorizontalDragUpdate(
    DragUpdateDetails details,
    double viewportWidth,
  ) {
    if (!_isSeeking || viewportWidth <= 0) return;
    final totalMs = widget.totalDuration.inMilliseconds;
    final maxMs = totalMs > 0 ? totalMs : 60000;
    final deltaFraction = details.delta.dx / viewportWidth;
    final deltaMs = (deltaFraction * maxMs * 0.6).round();
    final nextMs = (_seekPreview.inMilliseconds + deltaMs).clamp(0, maxMs);
    setState(() {
      _seekPreview = Duration(milliseconds: nextMs);
      _seekDeltaSeconds =
          ((nextMs - widget.currentPosition.inMilliseconds) / 1000).round();
    });
  }

  void _handleHorizontalDragEnd(DragEndDetails details) {
    if (!_isSeeking) return;
    final target = _seekPreview;
    setState(() => _isSeeking = false);
    widget.onSeek(target);
  }

  void _handleDoubleTap() {
    widget.onDoubleTapFavorite();
    setState(() => _showHeartBurst = true);
    Future<void>.delayed(const Duration(milliseconds: 550), () {
      if (mounted) {
        setState(() => _showHeartBurst = false);
      }
    });
  }

  String _formatDuration(Duration d) {
    final totalSeconds = d.inSeconds.clamp(0, 359999);
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  bool get _canLock => widget.onLockSpeed != null;

  double _clampEdgeSpeed(double raw) {
    var best = SwipeGestureOverlay.edgeSpeedTiers.first;
    var bestDiff = (raw - best).abs();
    for (final s in SwipeGestureOverlay.edgeSpeedTiers) {
      final diff = (raw - s).abs();
      if (diff < bestDiff) {
        best = s;
        bestDiff = diff;
      }
    }
    return best;
  }

  String _formatEdgeSpeed(double speed) {
    if (speed == speed.roundToDouble()) return '${speed.toInt()}x';
    final s = speed.toStringAsFixed(2);
    return s.endsWith('0') ? '${s.substring(0, s.length - 1)}x' : '${s}x';
  }

  void _beginHoldSpeed({required bool onLeftSide}) {
    HapticFeedback.mediumImpact();
    _speedBarHideTimer?.cancel();
    // Start from the currently locked speed (so 1.5x -> 2x or 1.5x -> 1x is
    // one single gesture), or the default longPressSpeed when at normal speed.
    final startSpeed = widget.isSpeedLocked
        ? _clampEdgeSpeed(widget.lockedSpeed ?? widget.longPressSpeed)
        : _clampEdgeSpeed(widget.longPressSpeed);
    setState(() {
      _setHoldSpeeding(true);
      _showSpeedBarAfterRelease = false;
      _holdOnLeftSide = onLeftSide;
      _activeHoldSpeed = startSpeed;
      _initialHoldSpeed = startSpeed;
    });
    if (widget.onHoldSpeedChange != null) {
      widget.onHoldSpeedChange!(startSpeed);
    } else {
      widget.onHoldSpeedStart?.call();
    }
  }

  void _handleLongPressMoveUpdate(
    LongPressMoveUpdateDetails details,
    double viewportHeight,
  ) {
    if (!_isHoldSpeeding || viewportHeight <= 0) return;
    final localY = details.localPosition.dy;
    const barHeight = 200.0; // 5 tiers * 40px
    final barTop = (viewportHeight - barHeight) / 2;
    final normalized = ((localY - barTop) / barHeight).clamp(0.0, 0.9999);
    final idx = (normalized * SwipeGestureOverlay.edgeSpeedTiers.length)
        .floor()
        .clamp(0, SwipeGestureOverlay.edgeSpeedTiers.length - 1);
    final nextSpeed = SwipeGestureOverlay.edgeSpeedTiers[idx];
    if ((nextSpeed - _activeHoldSpeed).abs() >= 0.05) {
      HapticFeedback.selectionClick();
      setState(() => _activeHoldSpeed = nextSpeed);
      widget.onHoldSpeedChange?.call(nextSpeed);
    }
  }

  void _scheduleSpeedBarHide() {
    _speedBarHideTimer?.cancel();
    _speedBarHideTimer = Timer(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() => _showSpeedBarAfterRelease = false);
      }
    });
  }

  void _finishHoldSpeed({required bool cancelled}) {
    if (!_isHoldSpeeding) return;
    final selectedSpeed = _activeHoldSpeed;
    final prevSpeed = _initialHoldSpeed;
    setState(() {
      _setHoldSpeeding(false);
      _showSpeedBarAfterRelease = !cancelled;
    });

    if (cancelled) {
      widget.onHoldSpeedEnd?.call();
      return;
    }

    _scheduleSpeedBarHide();

    // Direct release-to-apply: releasing keeps the selected speed immediately.
    if (widget.onLockSpeed != null) {
      if ((selectedSpeed - 1.0).abs() < 0.01 && widget.onUnlockSpeed != null) {
        widget.onUnlockSpeed!();
        if ((prevSpeed - selectedSpeed).abs() >= 0.05) {
          _showTransientSpeedToast('已恢复 1 倍速');
        }
      } else {
        widget.onLockSpeed!(selectedSpeed);
        if ((prevSpeed - selectedSpeed).abs() >= 0.05 || !widget.isSpeedLocked) {
          _showTransientSpeedToast(
            '已切换为 ${_formatEdgeSpeed(selectedSpeed)}',
          );
        }
      }
    } else {
      widget.onHoldSpeedEnd?.call();
    }
  }

  Widget _buildTieredSpeedBar() {
    return Container(
      key: const Key('hold_speed_tier_bar'),
      width: 50,
      height: 200,
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.56),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.16),
          width: 0.8,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (final tier in SwipeGestureOverlay.edgeSpeedTiers)
            AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              width: 42,
              height: 34,
              decoration: BoxDecoration(
                color: (tier - _activeHoldSpeed).abs() < 0.01
                    ? Colors.white.withValues(alpha: 0.90)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(17),
              ),
              alignment: Alignment.center,
              child: Text(
                _formatEdgeSpeed(tier),
                style: TextStyle(
                  color: (tier - _activeHoldSpeed).abs() < 0.01
                      ? Colors.black
                      : Colors.white.withValues(alpha: 0.78),
                  fontSize: (tier - _activeHoldSpeed).abs() < 0.01 ? 12.5 : 11.5,
                  fontWeight: (tier - _activeHoldSpeed).abs() < 0.01
                      ? FontWeight.w700
                      : FontWeight.w500,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCapsuleSpeedBar() {
    const minSpeed = 0.75;
    const maxSpeed = 2.0;
    final fillFraction =
        ((_activeHoldSpeed - minSpeed) / (maxSpeed - minSpeed)).clamp(0.0, 1.0);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.48),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            _formatEdgeSpeed(_activeHoldSpeed),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ),
        Container(
          key: const Key('hold_speed_tier_bar'),
          width: 32,
          height: 180,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.36),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.16),
              width: 0.8,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                FractionallySizedBox(
                  alignment: Alignment.bottomCenter,
                  heightFactor: fillFraction,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(
                        alpha: _isHoldSpeeding ? 0.84 : 0.64,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDouyin = widget.gesturePreset == GesturePreset.douyinSelected;
    final speedLabel = _formatEdgeSpeed(_activeHoldSpeed);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;
        final sideZoneWidth = math.min(width * 0.20, 120.0);
        return GestureDetector(
          key: const Key('swipe_gesture_detector'),
          behavior: HitTestBehavior.opaque,
          onTap: isDouyin ? widget.onToggleControls : widget.onTogglePlayPause,
          onDoubleTap: isDouyin ? widget.onTogglePlayPause : _handleDoubleTap,
          onHorizontalDragStart: _handleHorizontalDragStart,
          onHorizontalDragUpdate: (d) => _handleHorizontalDragUpdate(d, width),
          onHorizontalDragEnd: _handleHorizontalDragEnd,
          onLongPressStart: (details) {
            final x = details.localPosition.dx;
            final onLeft = x <= width / 2;
            if (isDouyin) {
              _beginHoldSpeed(onLeftSide: onLeft);
              return;
            }
            final inSideZone = !widget.isLandscape &&
                (x <= sideZoneWidth || x >= width - sideZoneWidth);
            if (inSideZone &&
                (widget.onHoldSpeedStart != null ||
                    widget.onHoldSpeedChange != null ||
                    widget.isSpeedLocked)) {
              _beginHoldSpeed(onLeftSide: onLeft);
            } else {
              widget.onLongPressMenu?.call();
            }
          },
          onLongPressMoveUpdate: (details) =>
              _handleLongPressMoveUpdate(details, height),
          onLongPressEnd: (_) => _finishHoldSpeed(cancelled: false),
          onLongPressCancel: () => _finishHoldSpeed(cancelled: true),
          child: Stack(
            fit: StackFit.expand,
            children: [
              InteractiveViewer(
                minScale: 1.0,
                maxScale: 4.0,
                panEnabled: true,
                child: widget.child,
              ),
              if (_isHoldSpeeding || _showSpeedBarAfterRelease)
                Positioned(
                  left: _holdOnLeftSide ? 12 : null,
                  right: _holdOnLeftSide ? null : 12,
                  top: (height -
                          (widget.speedBarStyle == EdgeSpeedBarStyle.capsule
                              ? 180.0
                              : 200.0)) /
                      2,
                  child: IgnorePointer(
                    child: widget.speedBarStyle == EdgeSpeedBarStyle.capsule
                        ? _buildCapsuleSpeedBar()
                        : _buildTieredSpeedBar(),
                  ),
                ),
              if (_isHoldSpeeding && _canLock)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: Builder(
                      builder: (context) {
                        final bottomInset =
                            MediaQuery.paddingOf(context).bottom;
                        final totalMs = widget.totalDuration.inMilliseconds;
                        final progress = totalMs > 0
                            ? (widget.currentPosition.inMilliseconds / totalMs)
                                .clamp(0.0, 1.0)
                            : 0.0;
                        return Container(
                          color: Colors.black,
                          padding: EdgeInsets.only(bottom: bottomInset),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Sleek Douyin-style thin progress line during hold-to-speed.
                              SizedBox(
                                key: const Key('hold_speed_thin_progress'),
                                height: 6,
                                child: LayoutBuilder(
                                  builder: (context, barConstraints) {
                                    final barWidth = barConstraints.maxWidth;
                                    final dotSize = 5.0;
                                    final dotLeft =
                                        (progress * barWidth - dotSize / 2)
                                            .clamp(
                                      0.0,
                                      (barWidth - dotSize).clamp(0.0, barWidth),
                                    );
                                    return Stack(
                                      alignment: Alignment.centerLeft,
                                      children: [
                                        Container(
                                          height: 2,
                                          color: Colors.white
                                              .withValues(alpha: 0.26),
                                        ),
                                        FractionallySizedBox(
                                          alignment: Alignment.centerLeft,
                                          widthFactor: progress,
                                          child: Container(
                                            height: 2,
                                            color: Colors.white
                                                .withValues(alpha: 0.92),
                                          ),
                                        ),
                                        if (totalMs > 0)
                                          Positioned(
                                            left: dotLeft,
                                            child: Container(
                                              width: dotSize,
                                              height: dotSize,
                                              decoration: const BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                              SizedBox(
                                key: const Key('hold_speed_lock_zone'),
                                height: 68,
                                child: Center(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.swap_vert_rounded,
                                        color: Colors.white70,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        '上下滑选档 · 松手生效 $speedLabel',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              if (!_isHoldSpeeding && _speedToastMessage != null)
                Positioned(
                  top: MediaQuery.paddingOf(context).top + 54,
                  left: 24,
                  right: 24,
                  child: IgnorePointer(
                    child: Center(
                      child: Container(
                        key: const Key('speed_locked_badge'),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xCC2C2C30),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Text(
                          _speedToastMessage!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              if (!widget.isPlaying && !_isSeeking)
                Center(
                  child: GestureDetector(
                    key: const Key('center_play_button'),
                    behavior: HitTestBehavior.opaque,
                    onTap: widget.onTogglePlayPause,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        size: 56,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              if (_showHeartBurst)
                const Center(
                  child: Icon(
                    Icons.favorite,
                    key: Key('heart_burst_icon'),
                    size: 96,
                    color: Colors.pinkAccent,
                  ),
                ),
              if (_isSeeking)
                Center(
                  child: Container(
                    key: const Key('seek_hud'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${_formatDuration(_seekPreview)} / ${_formatDuration(widget.totalDuration)} '
                      '(${_seekDeltaSeconds >= 0 ? '+' : ''}${_seekDeltaSeconds}s)',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
