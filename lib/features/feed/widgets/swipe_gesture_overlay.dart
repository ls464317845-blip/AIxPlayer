import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_localizations.dart';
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
    this.shouldShowHeartBurst,
    required this.onSeek,
    this.onLongPressMenu,
    this.gesturePreset = GesturePreset.classicSwipe,
    this.isLandscape = false,
    this.longPressSpeed = 2.0,
    this.speedBarStyle = EdgeSpeedBarStyle.capsule,
    this.leftEdgeAction = EdgeLongPressAction.fixed2xLock,
    this.rightEdgeAction = EdgeLongPressAction.fixed2xLock,
    this.enableLeftSwipeBrightness = false,
    this.enableRightSwipeVolume = false,
    this.currentVolume = 100.0,
    this.currentBrightness = 0.5,
    this.onVolumeChange,
    this.onBrightnessChange,
    this.onDeleteCurrentVideo,
    this.isSpeedLocked = false,
    this.lockedSpeed,
    this.onToggleControls,
    this.onHoldSpeedStart,
    this.onHoldSpeedEnd,
    this.onHoldSpeedChange,
    this.onLockSpeed,
    this.onUnlockSpeed,
    this.onHoldSpeedActiveChanged,
    this.onMultiTouchChanged,
    this.showZoomResetButton = true,
    this.showCenterPlayButton = true,
    this.zoomScale = 1.0,
    this.onZoomScaleChanged,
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
  /// Optional gate evaluated right before [onDoubleTapFavorite] runs; when it
  /// returns `false`, the center heart burst animation is skipped.
  final bool Function()? shouldShowHeartBurst;
  final ValueChanged<Duration> onSeek;
  final VoidCallback? onLongPressMenu;
  final GesturePreset gesturePreset;
  final bool isLandscape;
  final double longPressSpeed;
  final EdgeSpeedBarStyle speedBarStyle;
  final EdgeLongPressAction leftEdgeAction;
  final EdgeLongPressAction rightEdgeAction;
  final bool enableLeftSwipeBrightness;
  final bool enableRightSwipeVolume;
  final double currentVolume;
  final double currentBrightness;
  final ValueChanged<double>? onVolumeChange;
  final ValueChanged<double>? onBrightnessChange;
  final VoidCallback? onDeleteCurrentVideo;
  final bool isSpeedLocked;
  final double? lockedSpeed;
  final VoidCallback? onToggleControls;
  final VoidCallback? onHoldSpeedStart;
  final VoidCallback? onHoldSpeedEnd;
  final ValueChanged<double>? onHoldSpeedChange;
  final ValueChanged<double>? onLockSpeed;
  final VoidCallback? onUnlockSpeed;
  final ValueChanged<bool>? onHoldSpeedActiveChanged;
  final ValueChanged<bool>? onMultiTouchChanged;
  final bool showZoomResetButton;
  final bool showCenterPlayButton;
  final double zoomScale;
  final ValueChanged<double>? onZoomScaleChanged;

  @override
  State<SwipeGestureOverlay> createState() => _SwipeGestureOverlayState();
}

class _SwipeGestureOverlayState extends State<SwipeGestureOverlay>
    with SingleTickerProviderStateMixin {
  bool _isSeeking = false;
  Duration _seekPreview = Duration.zero;
  int _seekDeltaSeconds = 0;

  bool _showHeartBurst = false;
  bool _isHoldSpeeding = false;
  bool _showSpeedBarAfterRelease = false;
  bool _holdOnLeftSide = false;
  EdgeLongPressAction _activeEdgeAction = EdgeLongPressAction.fixed2xLock;
  bool _isInFixed2xLockZone = false;
  bool _isHoldingDelete = false;
  bool _isInDeleteZone = false;
  bool _deleteNearBottom = false;
  Offset _deleteStartPos = Offset.zero;
  Offset _deleteTargetPos = Offset.zero;
  Offset _deletePointerPos = Offset.zero;
  bool _isAdjustingEdgeValue = false;
  bool _showValueBarAfterRelease = false;
  bool _activeVerticalValueIsVolume = false;
  double _activeEdgeValue = 100.0;
  double _edgeStartValue = 100.0;
  double _edgeDragStartY = 0.0;
  double _activeHoldSpeed = 2.0;
  double _initialHoldSpeed = 2.0;
  String? _speedToastMessage;
  Timer? _speedToastTimer;
  Timer? _speedBarHideTimer;

  // Pinch zoom & two-finger tap reset state.
  final TransformationController _transformCtrl = TransformationController();
  late final AnimationController _zoomResetAnim;
  Animation<Matrix4>? _zoomResetTween;
  Size _viewportSize = Size.zero;
  bool _isZoomed = false;
  int _lastZoomPct = 100;
  String? _zoomToastText;
  Timer? _zoomToastTimer;
  final Map<int, Offset> _activePointers = <int, Offset>{};
  Map<int, Offset> _twoFingerStart = <int, Offset>{};
  DateTime? _twoFingerStartTime;
  bool _sawTwoFingers = false;
  bool _twoFingerMoved = false;
  bool _isMultiTouch = false;

  @override
  void initState() {
    super.initState();
    _zoomResetAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    )..addListener(() {
        final anim = _zoomResetTween;
        if (anim != null) {
          _transformCtrl.value = anim.value;
        }
      });
    if ((widget.zoomScale - 1.0).abs() > 0.015) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _applyExternalZoomScale(widget.zoomScale);
      });
    }
  }

  @override
  void didUpdateWidget(covariant SwipeGestureOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isLandscape != widget.isLandscape) {
      if ((widget.zoomScale - 1.0).abs() > 0.015) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _applyExternalZoomScale(widget.zoomScale);
        });
      } else if (_isZoomed) {
        _zoomResetAnim.stop();
        _transformCtrl.value = Matrix4.identity();
        _isZoomed = false;
        _lastZoomPct = 100;
        _zoomToastText = null;
      }
    } else if ((oldWidget.zoomScale - widget.zoomScale).abs() > 0.005) {
      final currentScale = _transformCtrl.value.getMaxScaleOnAxis();
      if ((widget.zoomScale - currentScale).abs() > 0.01) {
        _applyExternalZoomScale(widget.zoomScale, syncBuild: true);
      }
    }
    if (oldWidget.leftEdgeAction != widget.leftEdgeAction ||
        oldWidget.rightEdgeAction != widget.rightEdgeAction) {
      _showValueBarAfterRelease = false;
      _showSpeedBarAfterRelease = false;
      if (!_isHoldSpeeding && !_isHoldingDelete && !_isAdjustingEdgeValue) {
        _activeEdgeAction = widget.rightEdgeAction;
      }
    }
  }

  @override
  void dispose() {
    if (_isMultiTouch) {
      _isMultiTouch = false;
      widget.onMultiTouchChanged?.call(false);
    }
    _speedToastTimer?.cancel();
    _speedBarHideTimer?.cancel();
    _zoomToastTimer?.cancel();
    _zoomResetAnim.dispose();
    _transformCtrl.dispose();
    super.dispose();
  }

  void _setMultiTouch(bool active) {
    if (_isMultiTouch == active) return;
    setState(() {
      _isMultiTouch = active;
      if (active && _isSeeking) {
        _isSeeking = false;
      }
    });
    if (active && (_isHoldSpeeding || _isHoldingDelete || _isAdjustingEdgeValue)) {
      _finishHoldSpeed(cancelled: true);
    }
    widget.onMultiTouchChanged?.call(active);
  }

  bool _isLiveZoomToast = false;

  void _showZoomToast(
    String text, {
    Duration? autoHideAfter,
    bool isLiveZoom = false,
  }) {
    _zoomToastTimer?.cancel();
    if (!mounted) return;
    setState(() {
      _zoomToastText = text;
      _isLiveZoomToast = isLiveZoom;
    });
    if (autoHideAfter != null) {
      _zoomToastTimer = Timer(autoHideAfter, () {
        if (mounted) {
          setState(() {
            _zoomToastText = null;
            _isLiveZoomToast = false;
          });
        }
      });
    }
  }

  Matrix4 _centeredScaleMatrix(double scale, Size size) {
    final clamped = scale.clamp(0.5, 4.0);
    if ((clamped - 1.0).abs() <= 0.015 || size.isEmpty) {
      return Matrix4.identity();
    }
    final dx = size.width * (1.0 - clamped) / 2.0;
    final dy = size.height * (1.0 - clamped) / 2.0;
    return Matrix4.identity()
      ..translateByDouble(dx, dy, 0.0, 1.0)
      ..scaleByDouble(clamped, clamped, 1.0, 1.0);
  }

  void _applyExternalZoomScale(double targetScale, {bool syncBuild = false}) {
    final clamped = targetScale.clamp(0.5, 4.0);
    final isNormalized = (clamped - 1.0).abs() <= 0.015;
    final nextScale = isNormalized ? 1.0 : clamped;
    _zoomResetAnim.stop();
    if (_viewportSize.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _viewportSize.isEmpty) return;
        _applyExternalZoomScale(nextScale);
      });
      return;
    }
    _transformCtrl.value = _centeredScaleMatrix(nextScale, _viewportSize);
    final nextZoomed = !isNormalized;
    final nextPct = (nextScale * 100).round().clamp(50, 400);
    if (syncBuild) {
      _isZoomed = nextZoomed;
      _lastZoomPct = nextPct;
    } else if (_isZoomed != nextZoomed || _lastZoomPct != nextPct) {
      setState(() {
        _isZoomed = nextZoomed;
        _lastZoomPct = nextPct;
      });
    }
  }

  void _resetZoom({bool showToast = true}) {
    if (!_isZoomed && _transformCtrl.value.isIdentity()) return;
    _zoomResetAnim.stop();
    _zoomResetTween = Matrix4Tween(
      begin: _transformCtrl.value.clone(),
      end: Matrix4.identity(),
    ).animate(
      CurvedAnimation(parent: _zoomResetAnim, curve: Curves.easeOutCubic),
    );
    _zoomResetAnim.forward(from: 0);
    setState(() {
      _isZoomed = false;
      _lastZoomPct = 100;
    });
    widget.onZoomScaleChanged?.call(1.0);
    if (showToast) {
      _showZoomToast(
        AppLocalizations.of(context).s.feedZoomRestoredToast,
        autoHideAfter: const Duration(milliseconds: 1600),
      );
    }
  }

  void _handleZoomInteractionUpdate(ScaleUpdateDetails details) {
    final scale = _transformCtrl.value.getMaxScaleOnAxis().clamp(0.5, 4.0);
    final zoomed = (scale - 1.0).abs() > 0.015;
    final pct = ((scale * 20).round() * 5).clamp(50, 400);
    if (zoomed != _isZoomed) {
      setState(() => _isZoomed = zoomed);
    }
    if (details.pointerCount >= 2 && (pct != _lastZoomPct || _zoomToastText == null)) {
      _lastZoomPct = pct;
      _showZoomToast(
        AppLocalizations.of(context).s.feedZoomPercentToast(pct.toString()),
        isLiveZoom: true,
      );
    }
  }

  void _handleZoomInteractionEnd(ScaleEndDetails details) {
    final scale = _transformCtrl.value.getMaxScaleOnAxis().clamp(0.5, 4.0);
    final double reportedScale;
    if ((scale - 1.0).abs() <= 0.02) {
      _transformCtrl.value = Matrix4.identity();
      reportedScale = 1.0;
      if (_isZoomed) {
        setState(() {
          _isZoomed = false;
          _lastZoomPct = 100;
        });
      }
    } else {
      reportedScale = scale;
      if (scale < 1.0 && !_viewportSize.isEmpty) {
        // Keep zoomed-out video centered instead of pinned to top-left.
        _transformCtrl.value = _centeredScaleMatrix(scale, _viewportSize);
      } else if (scale > 1.02 && !_viewportSize.isEmpty) {
        final minX = _viewportSize.width * (1.0 - scale);
        final minY = _viewportSize.height * (1.0 - scale);
        final m = _transformCtrl.value.clone();
        final t = m.getTranslation();
        final clampedX = t.x.clamp(minX, 0.0);
        final clampedY = t.y.clamp(minY, 0.0);
        if ((clampedX - t.x).abs() > 0.5 || (clampedY - t.y).abs() > 0.5) {
          m.setTranslationRaw(clampedX, clampedY, t.z);
          _transformCtrl.value = m;
        }
      }
      if (!_isZoomed) {
        setState(() => _isZoomed = true);
      }
    }
    widget.onZoomScaleChanged?.call(reportedScale);
    if (_zoomToastText != null && _isLiveZoomToast) {
      _zoomToastTimer?.cancel();
      _zoomToastTimer = Timer(const Duration(milliseconds: 350), () {
        if (mounted && _zoomToastText != null && _isLiveZoomToast) {
          setState(() {
            _zoomToastText = null;
            _isLiveZoomToast = false;
          });
        }
      });
    }
  }

  void _onRawPointerDown(PointerDownEvent event) {
    _activePointers[event.pointer] = event.position;
    if (_activePointers.length >= 2) {
      _setMultiTouch(true);
    }
    if (_activePointers.length == 2) {
      _sawTwoFingers = true;
      _twoFingerMoved = false;
      _twoFingerStartTime = DateTime.now();
      _twoFingerStart = Map<int, Offset>.of(_activePointers);
    } else if (_activePointers.length > 2) {
      _twoFingerMoved = true;
    }
  }

  void _onRawPointerMove(PointerMoveEvent event) {
    if (!_activePointers.containsKey(event.pointer)) return;
    _activePointers[event.pointer] = event.position;
    if (_sawTwoFingers && !_twoFingerMoved) {
      final origin = _twoFingerStart[event.pointer];
      if (origin != null && (event.position - origin).distance > 12.0) {
        _twoFingerMoved = true;
      }
    }
  }

  void _onRawPointerEnd(int pointerId) {
    _activePointers.remove(pointerId);
    if (_activePointers.isNotEmpty) return;
    _setMultiTouch(false);
    final wasTwoFingerTap = _sawTwoFingers &&
        !_twoFingerMoved &&
        _twoFingerStartTime != null &&
        DateTime.now().difference(_twoFingerStartTime!) <
            const Duration(milliseconds: 350);
    _sawTwoFingers = false;
    _twoFingerMoved = false;
    _twoFingerStartTime = null;
    _twoFingerStart = <int, Offset>{};
    if (wasTwoFingerTap && _isZoomed) {
      _resetZoom(showToast: true);
    }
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
    if (_isMultiTouch || _activePointers.length >= 2) return;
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
    if (_isMultiTouch || _activePointers.length >= 2) {
      if (_isSeeking) setState(() => _isSeeking = false);
      return;
    }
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
    final showBurst = widget.shouldShowHeartBurst?.call() ?? true;
    widget.onDoubleTapFavorite();
    if (!showBurst) return;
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

  void _beginHoldAction({
    required bool onLeftSide,
    required EdgeLongPressAction action,
    required Offset startPos,
    required double viewportWidth,
    required double viewportHeight,
  }) {
    if (action == EdgeLongPressAction.menu) {
      widget.onLongPressMenu?.call();
      return;
    }
    if (action == EdgeLongPressAction.deleteSlide) {
      if (widget.onDeleteCurrentVideo == null) return;
      HapticFeedback.mediumImpact();
      _speedBarHideTimer?.cancel();
      final nearBottom = startPos.dy > viewportHeight - 170.0;
      final minX = math.min(56.0, viewportWidth / 2);
      final maxX = math.max(minX, viewportWidth - 56.0);
      final minY = math.min(72.0, viewportHeight / 2);
      final maxY = math.max(minY, viewportHeight - 72.0);
      final targetX = (startPos.dx +
              (nearBottom
                  ? (onLeftSide ? 96.0 : -96.0)
                  : (onLeftSide ? 56.0 : -56.0)))
          .clamp(minX, maxX);
      final targetY = (startPos.dy + (nearBottom ? -32.0 : 88.0))
          .clamp(minY, maxY);
      setState(() {
        _activeEdgeAction = action;
        _holdOnLeftSide = onLeftSide;
        _isHoldingDelete = true;
        _isInDeleteZone = false;
        _deleteNearBottom = nearBottom;
        _deleteStartPos = startPos;
        _deleteTargetPos = Offset(targetX, targetY);
        _deletePointerPos = startPos;
        _isAdjustingEdgeValue = false;
        _showValueBarAfterRelease = false;
        _showSpeedBarAfterRelease = false;
      });
      widget.onHoldSpeedActiveChanged?.call(true);
      return;
    }
    _activeEdgeAction = action;
    _isInFixed2xLockZone = false;
    _isAdjustingEdgeValue = false;
    _showValueBarAfterRelease = false;
    if (action == EdgeLongPressAction.fixed2xLock) {
      HapticFeedback.mediumImpact();
      _speedBarHideTimer?.cancel();
      const targetSpeed = 2.0;
      final prevSpeed = widget.isSpeedLocked
          ? (widget.lockedSpeed ?? 1.0)
          : 1.0;
      setState(() {
        _setHoldSpeeding(true);
        _showSpeedBarAfterRelease = false;
        _holdOnLeftSide = onLeftSide;
        _activeHoldSpeed = targetSpeed;
        _initialHoldSpeed = prevSpeed;
      });
      if (widget.onHoldSpeedChange != null) {
        widget.onHoldSpeedChange!(targetSpeed);
      } else {
        widget.onHoldSpeedStart?.call();
      }
      return;
    }
    _beginHoldSpeed(onLeftSide: onLeftSide);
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
    if (viewportHeight <= 0) return;
    final localY = details.localPosition.dy;
    if (_isHoldingDelete) {
      final pos = details.localPosition;
      final dist = (pos - _deleteTargetPos).distance;
      final slideThrough = !_deleteNearBottom &&
          (pos.dy - _deleteStartPos.dy) >= 88.0 &&
          (pos.dx - _deleteTargetPos.dx).abs() <= 96.0;
      final inDeleteZone = _isInDeleteZone
          ? (dist <= 66.0 || slideThrough)
          : (dist <= 52.0 || slideThrough);
      if (inDeleteZone != _isInDeleteZone) {
        if (inDeleteZone) {
          HapticFeedback.heavyImpact();
        } else {
          HapticFeedback.lightImpact();
        }
      }
      setState(() {
        _deletePointerPos = pos;
        _isInDeleteZone = inDeleteZone;
      });
      return;
    }
    if (!_isHoldSpeeding) return;
    if (_activeEdgeAction == EdgeLongPressAction.fixed2xLock) {
      final inLockZone = localY >= viewportHeight - 130.0;
      if (inLockZone != _isInFixed2xLockZone) {
        HapticFeedback.selectionClick();
        setState(() => _isInFixed2xLockZone = inLockZone);
      }
      return;
    }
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
        setState(() {
          _showSpeedBarAfterRelease = false;
          _showValueBarAfterRelease = false;
        });
      }
    });
  }

  void _finishHoldSpeed({required bool cancelled}) {
    if (_isHoldingDelete) {
      final shouldDelete = !cancelled && _isInDeleteZone;
      setState(() {
        _isHoldingDelete = false;
        _isInDeleteZone = false;
      });
      widget.onHoldSpeedActiveChanged?.call(false);
      if (shouldDelete) {
        HapticFeedback.heavyImpact();
        widget.onDeleteCurrentVideo?.call();
      }
      return;
    }
    if (_isAdjustingEdgeValue) {
      setState(() {
        _isAdjustingEdgeValue = false;
        _showValueBarAfterRelease = !cancelled;
      });
      widget.onHoldSpeedActiveChanged?.call(false);
      if (!cancelled) {
        _scheduleSpeedBarHide();
      }
      return;
    }
    if (!_isHoldSpeeding) return;
    final action = _activeEdgeAction;
    final lockedZoneHit = _isInFixed2xLockZone;
    final wasAlreadyLocked2x =
        widget.isSpeedLocked && (_initialHoldSpeed - 2.0).abs() < 0.05;
    final selectedSpeed = _activeHoldSpeed;
    final prevSpeed = _initialHoldSpeed;
    setState(() {
      _setHoldSpeeding(false);
      _isInFixed2xLockZone = false;
      _showSpeedBarAfterRelease =
          !cancelled && action == EdgeLongPressAction.variableSpeed;
    });

    if (cancelled) {
      widget.onHoldSpeedEnd?.call();
      return;
    }

    if (action == EdgeLongPressAction.fixed2xLock) {
      final l10n = AppLocalizations.of(context);
      if (lockedZoneHit) {
        if (wasAlreadyLocked2x && widget.onUnlockSpeed != null) {
          widget.onUnlockSpeed!();
          _showTransientSpeedToast(l10n.s.feedSpeedRestored1xToast);
        } else if (widget.onLockSpeed != null) {
          widget.onLockSpeed!(2.0);
          _showTransientSpeedToast(l10n.s.feedSpeedLocked2xToast);
        }
      } else if (wasAlreadyLocked2x) {
        // Stay locked at 2x when released outside lock zone.
        widget.onLockSpeed?.call(2.0);
      } else {
        if ((prevSpeed - 1.0).abs() < 0.05 && widget.onUnlockSpeed != null) {
          widget.onUnlockSpeed!();
        } else if (widget.onLockSpeed != null) {
          widget.onLockSpeed!(prevSpeed);
        } else {
          widget.onHoldSpeedEnd?.call();
        }
      }
      return;
    }

    _scheduleSpeedBarHide();

    // Direct release-to-apply: releasing keeps the selected speed immediately.
    if (widget.onLockSpeed != null) {
      final l10n = AppLocalizations.of(context);
      if ((selectedSpeed - 1.0).abs() < 0.01 && widget.onUnlockSpeed != null) {
        widget.onUnlockSpeed!();
        if ((prevSpeed - selectedSpeed).abs() >= 0.05) {
          _showTransientSpeedToast(l10n.s.feedSpeedRestored1xToast);
        }
      } else {
        widget.onLockSpeed!(selectedSpeed);
        if ((prevSpeed - selectedSpeed).abs() >= 0.05 || !widget.isSpeedLocked) {
          _showTransientSpeedToast(
            l10n.s.feedSpeedSwitchedToast(_formatEdgeSpeed(selectedSpeed)),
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

  Widget _buildFloatingSpeedBubble(String label) {
    return Container(
      key: const Key('hold_speed_floating_bubble'),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.24),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.32),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          fontFeatures: [FontFeature.tabularFigures()],
        ),
      ),
    );
  }

  Widget _buildCapsuleSpeedBar() {
    const minSpeed = 0.75;
    const maxSpeed = 2.0;
    final fillFraction =
        ((_activeHoldSpeed - minSpeed) / (maxSpeed - minSpeed)).clamp(0.0, 1.0);
    return Container(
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
                    alpha: _isHoldSpeeding ? 0.86 : 0.64,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEdgeValueCapsuleBar() {
    final isVolume = _activeVerticalValueIsVolume;
    final fillFraction = isVolume
        ? (_activeEdgeValue / 200.0).clamp(0.0, 1.0)
        : ((_activeEdgeValue - 0.05) / 0.95).clamp(0.0, 1.0);
    return Container(
      key: Key(isVolume ? 'edge_volume_bar' : 'edge_brightness_bar'),
      width: 32,
      height: 180,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.42),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.18),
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
                color: Colors.white.withValues(
                  alpha: _isAdjustingEdgeValue ? 0.88 : 0.65,
                ),
              ),
            ),
            if (isVolume)
              Positioned(
                bottom: 90,
                left: 0,
                right: 0,
                child: Container(height: 1.5, color: Colors.black38),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEdgeValueBubble() {
    final isVolume = _activeVerticalValueIsVolume;
    final pct = isVolume
        ? _activeEdgeValue.round()
        : (_activeEdgeValue * 100).round();
    final icon = isVolume
        ? (pct <= 0 ? Icons.volume_off_rounded : Icons.volume_up_rounded)
        : Icons.brightness_high_rounded;
    return Container(
      key: const Key('edge_value_bubble'),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.22),
          width: 1.0,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            '$pct%',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }

  void _handleZoneVerticalDragStart(
    DragStartDetails details, {
    required bool isVolume,
  }) {
    if (_isMultiTouch || _isZoomed) return;
    _speedBarHideTimer?.cancel();
    final startValue = isVolume
        ? widget.currentVolume.clamp(0.0, 200.0)
        : widget.currentBrightness.clamp(0.05, 1.0);
    setState(() {
      _activeVerticalValueIsVolume = isVolume;
      _holdOnLeftSide = !isVolume;
      _isAdjustingEdgeValue = true;
      _showValueBarAfterRelease = false;
      _activeEdgeValue = startValue;
      _edgeStartValue = startValue;
      _edgeDragStartY = details.localPosition.dy;
    });
    widget.onHoldSpeedActiveChanged?.call(true);
  }

  void _handleZoneVerticalDragUpdate(DragUpdateDetails details) {
    if (!_isAdjustingEdgeValue) return;
    final localY = details.localPosition.dy;
    final isVolume = _activeVerticalValueIsVolume;
    const dragSpan = 220.0;
    final deltaFrac = (_edgeDragStartY - localY) / dragSpan;
    if (isVolume) {
      final next = (_edgeStartValue + deltaFrac * 200.0).clamp(0.0, 200.0);
      if ((next - _activeEdgeValue).abs() >= 1.0 || next == 0.0 || next == 200.0) {
        setState(() => _activeEdgeValue = next);
        widget.onVolumeChange?.call(next);
      }
    } else {
      final next = (_edgeStartValue + deltaFrac * 0.95).clamp(0.05, 1.0);
      if ((next - _activeEdgeValue).abs() >= 0.01 || next == 0.05 || next == 1.0) {
        setState(() => _activeEdgeValue = next);
        widget.onBrightnessChange?.call(next);
      }
    }
  }

  void _handleZoneVerticalDragEnd({required bool cancelled}) {
    if (!_isAdjustingEdgeValue) return;
    setState(() {
      _isAdjustingEdgeValue = false;
      _showValueBarAfterRelease = !cancelled;
    });
    widget.onHoldSpeedActiveChanged?.call(false);
    if (!cancelled) {
      _scheduleSpeedBarHide();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDouyin = widget.gesturePreset == GesturePreset.douyinSelected;
    final speedLabel = _formatEdgeSpeed(_activeHoldSpeed);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;
        final nextSize = Size(width, height);
        if (_viewportSize != nextSize) {
          _viewportSize = nextSize;
          if ((widget.zoomScale - 1.0).abs() > 0.015 && !_isMultiTouch) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) _applyExternalZoomScale(widget.zoomScale);
            });
          }
        }
        final sideZoneWidth = width * 0.25;
        return Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: _onRawPointerDown,
          onPointerMove: _onRawPointerMove,
          onPointerUp: (e) => _onRawPointerEnd(e.pointer),
          onPointerCancel: (e) => _onRawPointerEnd(e.pointer),
          child: GestureDetector(
            key: const Key('swipe_gesture_detector'),
            behavior: HitTestBehavior.opaque,
            onTap: _isMultiTouch
                ? null
                : (isDouyin ? widget.onToggleControls : widget.onTogglePlayPause),
            onDoubleTap: _isMultiTouch
                ? null
                : (isDouyin ? widget.onTogglePlayPause : _handleDoubleTap),
            onHorizontalDragStart:
                _isMultiTouch ? null : _handleHorizontalDragStart,
            onHorizontalDragUpdate: _isMultiTouch
                ? null
                : (d) => _handleHorizontalDragUpdate(d, width),
            onHorizontalDragEnd:
                _isMultiTouch ? null : _handleHorizontalDragEnd,
            onLongPressStart: (details) {
              if (_isMultiTouch || _activePointers.length >= 2) return;
              final x = details.localPosition.dx;
              final onLeft = x <= width / 2;
              if (isDouyin) {
                _activeEdgeAction = EdgeLongPressAction.variableSpeed;
                _beginHoldSpeed(onLeftSide: onLeft);
                return;
              }
              final inSideZone =
                  x <= sideZoneWidth || x >= width - sideZoneWidth;
              if (inSideZone &&
                  (widget.onHoldSpeedStart != null ||
                      widget.onHoldSpeedChange != null ||
                      widget.onVolumeChange != null ||
                      widget.onBrightnessChange != null ||
                      widget.onDeleteCurrentVideo != null ||
                      widget.isSpeedLocked)) {
                final action =
                    onLeft ? widget.leftEdgeAction : widget.rightEdgeAction;
                _beginHoldAction(
                  onLeftSide: onLeft,
                  action: action,
                  startPos: details.localPosition,
                  viewportWidth: width,
                  viewportHeight: height,
                );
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
                  transformationController: _transformCtrl,
                  minScale: 0.5,
                  maxScale: 4.0,
                  // Expand boundaryRect to 2x viewport so InteractiveViewer._matrixScale
                  // permits two-finger pinch-out down to minScale (0.5) instead of
                  // clamping at viewport / boundaryRect == 1.0.
                  boundaryMargin: width > 0 && height > 0
                      ? EdgeInsets.symmetric(
                          horizontal: width * 0.5,
                          vertical: height * 0.5,
                        )
                      : EdgeInsets.zero,
                  panEnabled: _isMultiTouch && _transformCtrl.value.getMaxScaleOnAxis() > 1.01,
                  scaleEnabled: true,
                  onInteractionUpdate: _handleZoomInteractionUpdate,
                  onInteractionEnd: _handleZoomInteractionEnd,
                  child: widget.child,
                ),
                if (widget.enableLeftSwipeBrightness &&
                    widget.onBrightnessChange != null &&
                    !_isMultiTouch &&
                    !_isZoomed)
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    width: width * 0.25,
                    child: GestureDetector(
                      key: const Key('left_vertical_brightness_zone'),
                      behavior: HitTestBehavior.translucent,
                      onVerticalDragStart: (d) =>
                          _handleZoneVerticalDragStart(d, isVolume: false),
                      onVerticalDragUpdate: _handleZoneVerticalDragUpdate,
                      onVerticalDragEnd: (_) =>
                          _handleZoneVerticalDragEnd(cancelled: false),
                      onVerticalDragCancel: () =>
                          _handleZoneVerticalDragEnd(cancelled: true),
                    ),
                  ),
                if (widget.enableRightSwipeVolume &&
                    widget.onVolumeChange != null &&
                    !_isMultiTouch &&
                    !_isZoomed)
                  Positioned(
                    right: 0,
                    top: 0,
                    bottom: 0,
                    width: width * 0.25,
                    child: GestureDetector(
                      key: const Key('right_vertical_volume_zone'),
                      behavior: HitTestBehavior.translucent,
                      onVerticalDragStart: (d) =>
                          _handleZoneVerticalDragStart(d, isVolume: true),
                      onVerticalDragUpdate: _handleZoneVerticalDragUpdate,
                      onVerticalDragEnd: (_) =>
                          _handleZoneVerticalDragEnd(cancelled: false),
                      onVerticalDragCancel: () =>
                          _handleZoneVerticalDragEnd(cancelled: true),
                    ),
                  ),
                if (_zoomToastText != null)
                  Positioned(
                    top: height * 0.15,
                    left: 24,
                    right: 24,
                    child: IgnorePointer(
                      child: Center(
                        child: Text(
                          _zoomToastText!,
                          key: const Key('zoom_status_toast'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            shadows: [
                              Shadow(
                                color: Color(0x88000000),
                                blurRadius: 4,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                if (widget.showZoomResetButton && _isZoomed && !_isHoldSpeeding)
                  Positioned(
                    left: widget.isLandscape ? null : 16,
                    right: widget.isLandscape
                        ? MediaQuery.paddingOf(context).right + 20
                        : null,
                    bottom: widget.isLandscape
                        ? MediaQuery.paddingOf(context).bottom + 24
                        : MediaQuery.paddingOf(context).bottom + 72,
                    child: GestureDetector(
                      key: const Key('zoom_reset_button'),
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _resetZoom(showToast: true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.16),
                            width: 0.8,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.refresh_rounded,
                              size: 15,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              AppLocalizations.of(context).s.feedZoomResetButton,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              if ((_isHoldSpeeding || _showSpeedBarAfterRelease) &&
                  _activeEdgeAction == EdgeLongPressAction.variableSpeed)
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
              if ((_isAdjustingEdgeValue || _showValueBarAfterRelease) &&
                  !_isHoldingDelete)
                Positioned(
                  left: _holdOnLeftSide ? 14 : null,
                  right: _holdOnLeftSide ? null : 14,
                  top: (height - 180.0) / 2,
                  child: IgnorePointer(
                    child: _buildEdgeValueCapsuleBar(),
                  ),
                ),
              if (_isAdjustingEdgeValue)
                Positioned(
                  left: _holdOnLeftSide ? 58 : null,
                  right: _holdOnLeftSide ? null : 58,
                  top: (height - 44.0) / 2,
                  child: IgnorePointer(
                    child: _buildEdgeValueBubble(),
                  ),
                ),
              if (_isHoldSpeeding &&
                  _activeEdgeAction == EdgeLongPressAction.variableSpeed)
                Builder(
                  builder: (context) {
                    final isCapsule =
                        widget.speedBarStyle == EdgeSpeedBarStyle.capsule;
                    final barHeight = isCapsule ? 180.0 : 200.0;
                    final barTop = (height - barHeight) / 2;
                    final tierIdx = SwipeGestureOverlay.edgeSpeedTiers
                        .indexWhere((t) => (t - _activeHoldSpeed).abs() < 0.01);
                    final normalizedY = tierIdx >= 0
                        ? (tierIdx + 0.5) /
                            SwipeGestureOverlay.edgeSpeedTiers.length
                        : 0.5;
                    final bubbleTop =
                        (barTop + normalizedY * barHeight - 21).clamp(
                      12.0,
                      (height - 54.0).clamp(12.0, height),
                    );
                    final horizontalOffset = isCapsule ? 56.0 : 72.0;
                    return AnimatedPositioned(
                      duration: const Duration(milliseconds: 100),
                      curve: Curves.easeOutCubic,
                      left: _holdOnLeftSide ? horizontalOffset : null,
                      right: _holdOnLeftSide ? null : horizontalOffset,
                      top: bubbleTop,
                      child: IgnorePointer(
                        child: _buildFloatingSpeedBubble(speedLabel),
                      ),
                    );
                  },
                ),
              if (_isHoldingDelete)
                Positioned.fill(
                  child: IgnorePointer(
                    child: Builder(
                      builder: (context) {
                        final delta = _deletePointerPos - _deleteTargetPos;
                        final dist = delta.distance;
                        final proximity =
                            (1.0 - (dist - 52.0) / 52.0).clamp(0.0, 1.0);
                        final pull = _isInDeleteZone && dist > 1.0
                            ? delta / dist * math.min(dist * 0.14, 7.0)
                            : Offset.zero;
                        final bubbleCenter = _deleteTargetPos + pull;
                        final diameter = _isInDeleteZone
                            ? 74.0
                            : (60.0 + proximity * 6.0);
                        final labelTop = math.max(
                          MediaQuery.paddingOf(context).top + 12.0,
                          bubbleCenter.dy - diameter / 2 - 30.0,
                        );
                        final fillColor = _isInDeleteZone
                            ? const Color(0xFFFF3B30)
                            : Color.lerp(
                                Colors.black.withValues(alpha: 0.62),
                                const Color(0xFFD93025).withValues(alpha: 0.72),
                                proximity * 0.65,
                              )!;
                        return Stack(
                          key: const Key('hold_delete_zone'),
                          children: [
                            Positioned(
                              left: bubbleCenter.dx - diameter / 2,
                              top: bubbleCenter.dy - diameter / 2,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 130),
                                curve: Curves.easeOutCubic,
                                width: diameter,
                                height: diameter,
                                decoration: BoxDecoration(
                                  color: fillColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(
                                      alpha: _isInDeleteZone ? 0.95 : 0.42,
                                    ),
                                    width: _isInDeleteZone ? 2.0 : 1.0,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: (_isInDeleteZone
                                              ? const Color(0xFFFF3B30)
                                              : Colors.black)
                                          .withValues(alpha: 0.36),
                                      blurRadius: _isInDeleteZone ? 18 : 12,
                                      spreadRadius: _isInDeleteZone ? 2 : 0,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  _isInDeleteZone
                                      ? Icons.delete_forever_rounded
                                      : Icons.delete_outline_rounded,
                                  color: Colors.white,
                                  size: _isInDeleteZone ? 34 : 28,
                                ),
                              ),
                            ),
                            Positioned(
                              left: (bubbleCenter.dx - 52.0)
                                  .clamp(8.0, math.max(8.0, width - 112.0)),
                              width: 104.0,
                              top: labelTop,
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.56),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    _isInDeleteZone
                                        ? AppLocalizations.of(context)
                                            .s
                                            .feedDeleteReleaseConfirm
                                        : AppLocalizations.of(context)
                                            .s
                                            .feedDeleteSlideInHint,
                                    style: TextStyle(
                                      color: _isInDeleteZone
                                          ? const Color(0xFFFFB4AB)
                                          : Colors.white.withValues(alpha: 0.94),
                                      fontSize: 12.5,
                                      fontWeight: _isInDeleteZone
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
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
                                      if (_activeEdgeAction ==
                                          EdgeLongPressAction.fixed2xLock) ...[
                                        Icon(
                                          _isInFixed2xLockZone
                                              ? Icons.lock_rounded
                                              : Icons.lock_open_rounded,
                                          color: _isInFixed2xLockZone
                                              ? Colors.amberAccent
                                              : Colors.white70,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          _isInFixed2xLockZone
                                              ? ((widget.isSpeedLocked &&
                                                      (_initialHoldSpeed - 2.0)
                                                              .abs() <
                                                          0.05)
                                                  ? AppLocalizations.of(context)
                                                      .s
                                                      .feedSpeedReleaseRestore1x
                                                  : AppLocalizations.of(context)
                                                      .s
                                                      .feedSpeedReleaseLock2x)
                                              : AppLocalizations.of(context)
                                                  .s
                                                  .feedSpeedSlideDownLock2x,
                                          style: TextStyle(
                                            color: _isInFixed2xLockZone
                                                ? Colors.amberAccent
                                                : Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ] else ...[
                                        const Icon(
                                          Icons.swap_vert_rounded,
                                          color: Colors.white70,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          AppLocalizations.of(context)
                                              .s
                                              .feedSpeedSlideSelectHint(
                                                speedLabel,
                                              ),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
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
              if (widget.showCenterPlayButton && !widget.isPlaying && !_isSeeking)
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
          ),
        );
      },
    );
  }
}
