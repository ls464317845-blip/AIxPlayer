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
    this.isSpeedLocked = false,
    this.lockedSpeed,
    this.onToggleControls,
    this.onHoldSpeedStart,
    this.onHoldSpeedEnd,
    this.onLockSpeed,
    this.onUnlockSpeed,
  });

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
  final bool isSpeedLocked;
  final double? lockedSpeed;
  final VoidCallback? onToggleControls;
  final VoidCallback? onHoldSpeedStart;
  final VoidCallback? onHoldSpeedEnd;
  final ValueChanged<double>? onLockSpeed;
  final VoidCallback? onUnlockSpeed;

  @override
  State<SwipeGestureOverlay> createState() => _SwipeGestureOverlayState();
}

class _SwipeGestureOverlayState extends State<SwipeGestureOverlay> {
  bool _isSeeking = false;
  Duration _seekPreview = Duration.zero;
  int _seekDeltaSeconds = 0;

  bool _showHeartBurst = false;
  bool _isHoldSpeeding = false;
  bool _inLockTargetZone = false;
  bool _holdStartedWhileLocked = false;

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

  String _formatSpeed(double speed) {
    return speed == speed.roundToDouble()
        ? speed.toStringAsFixed(1)
        : speed.toString();
  }

  bool get _canToggleLock => _holdStartedWhileLocked
      ? widget.onUnlockSpeed != null
      : widget.onLockSpeed != null;

  void _beginHoldSpeed() {
    HapticFeedback.mediumImpact();
    final wasLocked = widget.isSpeedLocked;
    setState(() {
      _isHoldSpeeding = true;
      _inLockTargetZone = false;
      _holdStartedWhileLocked = wasLocked;
    });
    if (!wasLocked) {
      widget.onHoldSpeedStart?.call();
    }
  }

  void _handleLongPressMoveUpdate(
    LongPressMoveUpdateDetails details,
    double viewportHeight,
  ) {
    if (!_isHoldSpeeding || !_canToggleLock || viewportHeight <= 0) return;
    final dy = details.offsetFromOrigin.dy;
    final localY = details.localPosition.dy;
    final inZone = dy >= 36.0 &&
        (localY >= viewportHeight * 0.68 ||
            dy >= math.min(120.0, viewportHeight * 0.24));
    if (inZone != _inLockTargetZone) {
      if (inZone) {
        HapticFeedback.heavyImpact();
      } else {
        HapticFeedback.selectionClick();
      }
      setState(() => _inLockTargetZone = inZone);
    }
  }

  void _finishHoldSpeed({required bool cancelled}) {
    if (!_isHoldSpeeding) return;
    final inZone = _inLockTargetZone;
    final startedLocked = _holdStartedWhileLocked;
    setState(() {
      _isHoldSpeeding = false;
      _inLockTargetZone = false;
      _holdStartedWhileLocked = false;
    });

    if (cancelled) {
      if (!startedLocked) {
        widget.onHoldSpeedEnd?.call();
      }
      return;
    }

    if (startedLocked) {
      if (inZone && widget.onUnlockSpeed != null) {
        HapticFeedback.mediumImpact();
        widget.onUnlockSpeed!();
      }
      return;
    }

    if (inZone && widget.onLockSpeed != null) {
      HapticFeedback.mediumImpact();
      widget.onLockSpeed!(widget.longPressSpeed);
    } else {
      widget.onHoldSpeedEnd?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDouyin = widget.gesturePreset == GesturePreset.douyinSelected;
    final effectiveLockedSpeed = widget.lockedSpeed ?? widget.longPressSpeed;
    final accent = Theme.of(context).colorScheme.primary;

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
            if (isDouyin) {
              _beginHoldSpeed();
              return;
            }
            final x = details.localPosition.dx;
            final inSideZone = !widget.isLandscape &&
                (x <= sideZoneWidth || x >= width - sideZoneWidth);
            if (inSideZone &&
                (widget.onHoldSpeedStart != null || widget.isSpeedLocked)) {
              _beginHoldSpeed();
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
              if (_isHoldSpeeding)
                Positioned(
                  top: MediaQuery.paddingOf(context).top + 20,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: Center(
                      child: Container(
                        key: const Key('hold_speed_hud'),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _holdStartedWhileLocked
                              ? '🔒 ${_formatSpeed(effectiveLockedSpeed)}x 倍速已锁定'
                              : '⚡ ${_formatSpeed(widget.longPressSpeed)}x 倍速播放中',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              if (_isHoldSpeeding && _canToggleLock)
                Positioned(
                  bottom: 76,
                  left: 24,
                  right: 24,
                  child: IgnorePointer(
                    child: Center(
                      child: AnimatedContainer(
                        key: const Key('hold_speed_lock_zone'),
                        duration: const Duration(milliseconds: 140),
                        curve: Curves.easeOutCubic,
                        padding: EdgeInsets.symmetric(
                          horizontal: _inLockTargetZone ? 22 : 18,
                          vertical: _inLockTargetZone ? 14 : 11,
                        ),
                        decoration: BoxDecoration(
                          color: _inLockTargetZone
                              ? accent.withValues(alpha: 0.90)
                              : Colors.black.withValues(alpha: 0.74),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: _inLockTargetZone
                                ? Colors.white.withValues(alpha: 0.85)
                                : Colors.white.withValues(alpha: 0.24),
                            width: _inLockTargetZone ? 1.5 : 1.0,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: (_inLockTargetZone ? accent : Colors.black)
                                  .withValues(alpha: 0.42),
                              blurRadius: _inLockTargetZone ? 18 : 10,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _holdStartedWhileLocked
                                  ? (_inLockTargetZone
                                      ? Icons.lock_open_rounded
                                      : Icons.lock_rounded)
                                  : (_inLockTargetZone
                                      ? Icons.lock_rounded
                                      : Icons.lock_open_rounded),
                              color: Colors.white,
                              size: _inLockTargetZone ? 22 : 19,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _holdStartedWhileLocked
                                  ? (_inLockTargetZone
                                      ? '松手恢复 1.0x'
                                      : '下滑解锁原速')
                                  : (_inLockTargetZone
                                      ? '松手锁定倍速'
                                      : '下滑锁定倍速'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (!_inLockTargetZone) ...[
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: Colors.white70,
                                size: 18,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              if (!_isHoldSpeeding && widget.isSpeedLocked)
                Positioned(
                  top: MediaQuery.paddingOf(context).top + 14,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: Center(
                      child: Container(
                        key: const Key('speed_locked_badge'),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.56),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: accent.withValues(alpha: 0.55),
                            width: 0.8,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.lock_rounded,
                              size: 13,
                              color: accent,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              '${_formatSpeed(effectiveLockedSpeed)}x 已锁定 · 长按下滑解锁',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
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
