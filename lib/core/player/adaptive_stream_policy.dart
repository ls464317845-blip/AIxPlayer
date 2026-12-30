import 'dart:math' as math;

import '../models/media_item.dart';
import 'video_engine.dart';

/// Real-time link classification derived passively from streaming telemetry.
enum NetworkLinkTier {
  unknown,
  fastLan,
  balanced,
  constrained,
}

/// Dynamic streaming & buffering parameters computed for a specific [MediaItem]
/// under current observed network and swipe conditions.
class AdaptiveStreamDecision {
  const AdaptiveStreamDecision({
    required this.tier,
    required this.startupTuning,
    required this.steadyTuning,
    required this.preloadTuning,
    required this.httpWindowBytes,
    required this.smbMaxSockets,
    required this.allowNeighborPreload,
    required this.allowMetadataLookahead,
    required this.isRapidSwiping,
    this.estimatedThroughputBps = 0,
    this.videoBitrateBps = 0,
    this.lastTtfbMs,
  });

  final NetworkLinkTier tier;
  final PlayerBufferTuning startupTuning;
  final PlayerBufferTuning steadyTuning;
  final PlayerBufferTuning preloadTuning;
  final int httpWindowBytes;
  final int smbMaxSockets;
  final bool allowNeighborPreload;
  final bool allowMetadataLookahead;
  final bool isRapidSwiping;

  /// EWMA upstream throughput in bytes/sec (`0` when no sample yet).
  final double estimatedThroughputBps;

  /// Estimated media bitrate in bits/sec (`0` when size/duration unknown).
  final int videoBitrateBps;
  final int? lastTtfbMs;

  double get headroomRatio {
    if (estimatedThroughputBps <= 0 || videoBitrateBps <= 0) return 0;
    return (estimatedThroughputBps * 8.0) / videoBitrateBps;
  }
}

/// Passive, zero-overhead network quality estimator and adaptive buffer
/// controller modeled after production short-video streaming pipelines.
///
/// Observes real playback throughput, TTFB latency, rebuffer stalls, and swipe
/// cadence on demand (zero background probing traffic) and applies hysteresis
/// so rapid micro-fluctuations never thrash `libmpv` or proxy parameters.
class AdaptiveStreamPolicyEngine {
  AdaptiveStreamPolicyEngine({
    this.tierCooldown = const Duration(seconds: 3),
    this.sampleIdleExpiry = const Duration(minutes: 5),
    this.rapidSwipeWindow = const Duration(milliseconds: 1200),
    this.rapidSwipeHold = const Duration(milliseconds: 1500),
  });

  final Duration tierCooldown;
  final Duration sampleIdleExpiry;
  final Duration rapidSwipeWindow;
  final Duration rapidSwipeHold;

  static const int _mb = 1024 * 1024;
  static const int _defaultFallbackBitrateBps = 8 * 1000 * 1000; // 8 Mbps

  double _ewmaThroughputBps = 0;
  int? _lastTtfbMs;
  DateTime? _lastSampleAt;

  final List<DateTime> _recentRebuffers = [];
  final List<DateTime> _recentSwipes = [];
  DateTime? _rapidSwipeUntil;

  NetworkLinkTier _stableTier = NetworkLinkTier.unknown;
  NetworkLinkTier? _pendingTier;
  int _pendingTierStreak = 0;
  DateTime? _lastTierChangeAt;

  NetworkLinkTier get currentTier => _stableTier;
  double get estimatedThroughputBps => _ewmaThroughputBps;
  int? get lastTtfbMs => _lastTtfbMs;

  /// Records a passive first-byte / header round-trip latency sample in ms.
  void recordProbeSample({required int ttfbMs, DateTime? now}) {
    if (ttfbMs < 0) return;
    final ts = now ?? DateTime.now();
    _expireIfIdle(ts);
    _lastTtfbMs = _lastTtfbMs == null
        ? ttfbMs
        : (_lastTtfbMs! * 0.6 + ttfbMs * 0.4).round();
    _lastSampleAt = ts;
  }

  /// Records an upstream throughput observation in bytes/sec (`bytesPerSec`).
  void recordThroughputSample(double bytesPerSec, {DateTime? now}) {
    if (bytesPerSec <= 0 || !bytesPerSec.isFinite) return;
    final clamped = bytesPerSec.clamp(1.0, 500.0 * _mb);
    final ts = now ?? DateTime.now();
    _expireIfIdle(ts);
    _ewmaThroughputBps = _ewmaThroughputBps <= 0
        ? clamped
        : (_ewmaThroughputBps * 0.60 + clamped * 0.40);
    _lastSampleAt = ts;
  }

  /// Records a genuine active wire-transfer burst (`bytes` transferred in
  /// `elapsedMicroseconds`), avoiding idle-window dilution when the player
  /// demuxer pauses pulling between chunks.
  void recordBurstTransfer({
    required int bytes,
    required int elapsedMicroseconds,
    DateTime? now,
  }) {
    // Ignore tiny metadata/header reads (< 48 KB) whose sub-millisecond timing
    // is dominated by scheduling jitter rather than wire bandwidth.
    if (bytes < 48 * 1024 || elapsedMicroseconds < 500) return;
    final bps = (bytes * 1000000.0) / elapsedMicroseconds;
    recordThroughputSample(bps, now: now);
  }

  /// Records a mid-playback rebuffer stall after playback had already started.
  void recordRebufferEvent({DateTime? now}) {
    final ts = now ?? DateTime.now();
    _expireIfIdle(ts);
    _recentRebuffers.add(ts);
    _pruneOldEvents(_recentRebuffers, ts, const Duration(seconds: 45));
    _lastSampleAt = ts;
    // Two or more stalls inside 45s force immediate downgrade to constrained.
    if (_recentRebuffers.length >= 2 &&
        _stableTier != NetworkLinkTier.constrained) {
      _stableTier = NetworkLinkTier.constrained;
      _pendingTier = null;
      _pendingTierStreak = 0;
      _lastTierChangeAt = ts;
    }
  }

  /// Records a vertical feed page transition to detect rapid skimming.
  void recordSwipeTransition({DateTime? now}) {
    final ts = now ?? DateTime.now();
    _recentSwipes.add(ts);
    _pruneOldEvents(_recentSwipes, ts, rapidSwipeWindow);
    if (_recentSwipes.length >= 2) {
      _rapidSwipeUntil = ts.add(rapidSwipeHold);
    }
  }

  /// Whether the user is currently in rapid-swipe debounce state.
  bool isRapidSwipingAt([DateTime? now]) {
    final until = _rapidSwipeUntil;
    if (until == null) return false;
    return (now ?? DateTime.now()).isBefore(until);
  }

  /// Estimates average bitrate in bits/sec from persisted [MediaItem] metadata.
  static int estimateVideoBitrateBps(MediaItem item) {
    if (item.sizeBytes > 0 && item.durationMs > 0) {
      final bps = (item.sizeBytes * 8.0) / (item.durationMs / 1000.0);
      return bps.round().clamp(300 * 1000, 160 * 1000 * 1000);
    }
    return _defaultFallbackBitrateBps;
  }

  /// Computes the active [AdaptiveStreamDecision] for [item].
  ///
  /// When [autoBufferEnabled] is `false`, [manualActiveTuning] is preserved for
  /// steady-state playback while adaptive windowing, preload gating, and rapid
  /// swipe debounce continue protecting the link.
  AdaptiveStreamDecision evaluate({
    required MediaItem item,
    required bool autoBufferEnabled,
    required PlayerBufferTuning manualActiveTuning,
    required bool preloadEnabled,
    DateTime? now,
  }) {
    final ts = now ?? DateTime.now();
    _expireIfIdle(ts);
    _pruneOldEvents(_recentRebuffers, ts, const Duration(seconds: 45));

    final isLocal = !item.sourceType.isNetworkSource;
    final isRapid = isRapidSwipingAt(ts);
    final bitrateBps = estimateVideoBitrateBps(item);

    if (isLocal) {
      final steady = autoBufferEnabled
          ? const PlayerBufferTuning(
              maxBytes: 32 * _mb,
              maxBackBytes: 16 * _mb,
              readaheadSeconds: 20,
            )
          : manualActiveTuning;
      return AdaptiveStreamDecision(
        tier: NetworkLinkTier.fastLan,
        startupTuning: PlayerBufferTuning.startup,
        steadyTuning: steady,
        preloadTuning: PlayerBufferTuning.preload,
        httpWindowBytes: 8 * _mb,
        smbMaxSockets: 3,
        // Local storage has abundant I/O bandwidth; never freeze neighbor
        // preloading during fast swiping so rapid local skimming stays instant.
        allowNeighborPreload: preloadEnabled,
        allowMetadataLookahead: false,
        isRapidSwiping: false,
        estimatedThroughputBps: _ewmaThroughputBps,
        videoBitrateBps: bitrateBps,
        lastTtfbMs: _lastTtfbMs,
      );
    }

    final rawTier = _classifyRawTier(bitrateBps: bitrateBps, now: ts);
    final effectiveTier = _applyHysteresis(rawTier, ts);
    final headroom = _ewmaThroughputBps > 0
        ? (_ewmaThroughputBps * 8.0) / math.max(1, bitrateBps)
        : 0.0;
    final severeDeficit =
        _recentRebuffers.length >= 2 || (_ewmaThroughputBps > 0 && headroom < 1.05);

    final (
      PlayerBufferTuning startup,
      PlayerBufferTuning autoSteady,
      PlayerBufferTuning preload,
      int httpWindow,
      int smbSockets,
      bool allowPreload,
      bool allowLookahead,
    ) = switch (effectiveTier) {
      NetworkLinkTier.fastLan => (
          const PlayerBufferTuning(
            maxBytes: 6 * _mb,
            maxBackBytes: 2 * _mb,
            readaheadSeconds: 4,
          ),
          const PlayerBufferTuning(
            maxBytes: 64 * _mb,
            maxBackBytes: 48 * _mb,
            readaheadSeconds: 45,
          ),
          const PlayerBufferTuning(
            maxBytes: 6 * _mb,
            maxBackBytes: 1 * _mb,
            readaheadSeconds: 3,
          ),
          16 * _mb,
          3,
          preloadEnabled && !isRapid,
          preloadEnabled && !isRapid,
        ),
      NetworkLinkTier.balanced => (
          PlayerBufferTuning.startup,
          const PlayerBufferTuning(
            maxBytes: 32 * _mb,
            maxBackBytes: 32 * _mb,
            readaheadSeconds: 25,
          ),
          PlayerBufferTuning.preload,
          8 * _mb,
          3,
          preloadEnabled && !isRapid,
          preloadEnabled && !isRapid,
        ),
      NetworkLinkTier.constrained => (
          const PlayerBufferTuning(
            maxBytes: 12 * _mb,
            maxBackBytes: 4 * _mb,
            readaheadSeconds: 8,
          ),
          const PlayerBufferTuning(
            maxBytes: 48 * _mb,
            maxBackBytes: 16 * _mb,
            readaheadSeconds: 35,
          ),
          const PlayerBufferTuning(
            maxBytes: 2 * _mb,
            maxBackBytes: 1 * _mb,
            readaheadSeconds: 1,
          ),
          _ewmaThroughputBps > 0 && _ewmaThroughputBps < 1.5 * _mb
              ? 2 * _mb
              : 4 * _mb,
          severeDeficit ? 1 : 2,
          // Freeze neighbor preloading only under severe deficit (< 1.05x
          // bitrate or repeated stalls); otherwise allow a tiny 2MB/1s warm-up
          // after the active video finishes buffering.
          !severeDeficit && preloadEnabled && !isRapid,
          false,
        ),
      NetworkLinkTier.unknown => (
          PlayerBufferTuning.startup,
          PlayerBufferTuning.defaultActive,
          PlayerBufferTuning.preload,
          8 * _mb,
          3,
          preloadEnabled && !isRapid,
          preloadEnabled && !isRapid,
        ),
    };

    final finalStartup = isRapid
        ? const PlayerBufferTuning(
            maxBytes: 4 * _mb,
            maxBackBytes: 1 * _mb,
            readaheadSeconds: 3,
          )
        : startup;
    final finalSteady = autoBufferEnabled ? autoSteady : manualActiveTuning;

    return AdaptiveStreamDecision(
      tier: effectiveTier,
      startupTuning: finalStartup,
      steadyTuning: finalSteady,
      preloadTuning: preload,
      httpWindowBytes: httpWindow,
      smbMaxSockets: smbSockets,
      allowNeighborPreload: allowPreload,
      allowMetadataLookahead: allowLookahead,
      isRapidSwiping: isRapid,
      estimatedThroughputBps: _ewmaThroughputBps,
      videoBitrateBps: bitrateBps,
      lastTtfbMs: _lastTtfbMs,
    );
  }

  /// Resets all observed telemetry (primarily for tests or network switches).
  void reset() {
    _ewmaThroughputBps = 0;
    _lastTtfbMs = null;
    _lastSampleAt = null;
    _recentRebuffers.clear();
    _recentSwipes.clear();
    _rapidSwipeUntil = null;
    _stableTier = NetworkLinkTier.unknown;
    _pendingTier = null;
    _pendingTierStreak = 0;
    _lastTierChangeAt = null;
  }

  void _expireIfIdle(DateTime now) {
    final last = _lastSampleAt;
    if (last != null && now.difference(last) > sampleIdleExpiry) {
      _ewmaThroughputBps = 0;
      _lastTtfbMs = null;
      _recentRebuffers.clear();
      _stableTier = NetworkLinkTier.unknown;
      _pendingTier = null;
      _pendingTierStreak = 0;
      _lastTierChangeAt = null;
    }
  }

  static void _pruneOldEvents(
    List<DateTime> list,
    DateTime now,
    Duration maxAge,
  ) {
    list.removeWhere((t) => now.difference(t) > maxAge);
  }

  NetworkLinkTier _classifyRawTier({
    required int bitrateBps,
    required DateTime now,
  }) {
    final ttfb = _lastTtfbMs;
    final bps = _ewmaThroughputBps;
    if (_recentRebuffers.length >= 2) {
      return NetworkLinkTier.constrained;
    }
    if (bps <= 0 && ttfb == null) {
      return NetworkLinkTier.unknown;
    }

    final headroom = bps > 0 ? (bps * 8.0) / math.max(1, bitrateBps) : 0.0;
    if (bps > 0 && headroom < 1.35) {
      return NetworkLinkTier.constrained;
    }
    if (ttfb != null && ttfb > 420 && headroom < 2.5) {
      return NetworkLinkTier.constrained;
    }
    // Support both sub-10ms local LANs and 30-120ms high-bandwidth Wi-Fi /
    // Tailscale / WireGuard NAS links (e.g. 16.7 MB/s @ 39ms).
    if ((bps <= 0 || headroom >= 2.5) &&
        (ttfb == null || ttfb <= 130) &&
        _recentRebuffers.isEmpty &&
        bps >= 5 * _mb) {
      return NetworkLinkTier.fastLan;
    }
    return NetworkLinkTier.balanced;
  }

  NetworkLinkTier _applyHysteresis(NetworkLinkTier raw, DateTime now) {
    if (raw == NetworkLinkTier.unknown) {
      return _stableTier;
    }
    if (_stableTier == NetworkLinkTier.unknown) {
      _stableTier = raw;
      _lastTierChangeAt = now;
      _pendingTier = null;
      _pendingTierStreak = 0;
      return _stableTier;
    }
    if (raw == _stableTier) {
      _pendingTier = null;
      _pendingTierStreak = 0;
      return _stableTier;
    }
    final lastChange = _lastTierChangeAt;
    if (lastChange != null && now.difference(lastChange) < tierCooldown) {
      return _stableTier;
    }
    if (_pendingTier == raw) {
      _pendingTierStreak++;
    } else {
      _pendingTier = raw;
      _pendingTierStreak = 1;
    }
    if (_pendingTierStreak >= 2) {
      _stableTier = raw;
      _pendingTier = null;
      _pendingTierStreak = 0;
      _lastTierChangeAt = now;
    }
    return _stableTier;
  }
}
