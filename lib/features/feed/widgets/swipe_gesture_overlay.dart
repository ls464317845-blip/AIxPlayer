import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/providers/app_providers.dart';

/// Fullscreen TikTok-style gesture overlay supporting:
/// - Single tap: toggle play/pause with transient center icon.
/// - Double tap: toggle favorite with heart burst animation.
/// - Horizontal drag: scrub seek position with center time HUD.
/// - Long press: open unified playback options sheet (speed, cast, audio-only,
///   clear-screen, playback mode, delete).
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
    this.onToggleControls,
    this.onHoldSpeedStart,
    this.onHoldSpeedEnd,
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
  final VoidCallback? onToggleControls;
  final VoidCallback? onHoldSpeedStart;
  final VoidCallback? onHoldSpeedEnd;

  @override
  State<SwipeGestureOverlay> createState() => _SwipeGestureOverlayState();
}

class _SwipeGestureOverlayState extends State<SwipeGestureOverlay> {
  bool _isSeeking = false;
  Duration _seekPreview = Duration.zero;
  int _seekDeltaSeconds = 0;

  bool _showHeartBurst = false;
  bool _isHoldSpeeding = false;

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

  @override
  Widget build(BuildContext context) {
    final isDouyin = widget.gesturePreset == GesturePreset.douyinSelected;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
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
              HapticFeedback.mediumImpact();
              setState(() => _isHoldSpeeding = true);
              widget.onHoldSpeedStart?.call();
              return;
            }
            final x = details.localPosition.dx;
            final inSideZone = !widget.isLandscape &&
                (x <= sideZoneWidth || x >= width - sideZoneWidth);
            if (inSideZone && widget.onHoldSpeedStart != null) {
              HapticFeedback.mediumImpact();
              setState(() => _isHoldSpeeding = true);
              widget.onHoldSpeedStart?.call();
            } else {
              widget.onLongPressMenu?.call();
            }
          },
          onLongPressEnd: (_) {
            if (_isHoldSpeeding) {
              setState(() => _isHoldSpeeding = false);
              widget.onHoldSpeedEnd?.call();
            }
          },
          onLongPressCancel: () {
            if (_isHoldSpeeding) {
              setState(() => _isHoldSpeeding = false);
              widget.onHoldSpeedEnd?.call();
            }
          },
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
                  top: 36,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      key: const Key('hold_speed_hud'),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '⚡ ${widget.longPressSpeed}x 倍速播放中',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              if (!widget.isPlaying && !_isSeeking)
                Center(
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
