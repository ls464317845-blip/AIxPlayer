import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/player/adaptive_stream_policy.dart';
import 'package:aix_player/core/player/video_engine.dart';
import 'package:flutter_test/flutter_test.dart';

MediaItem _networkItem({
  String id = 'net_1',
  int sizeBytes = 60 * 1024 * 1024, // 60 MB
  int durationMs = 60 * 1000, // 60 s -> ~8 Mbps
}) {
  return MediaItem(
    id: id,
    sourceId: 'smb_1',
    sourceType: MediaSourceType.smb,
    relativePath: '$id.mp4',
    title: id,
    uri: 'smb://nas/share/$id.mp4',
    sizeBytes: sizeBytes,
    durationMs: durationMs,
  );
}

void main() {
  group('AdaptiveStreamPolicyEngine', () {
    test('classifies fast LAN high-headroom link and enables lookahead', () {
      final engine = AdaptiveStreamPolicyEngine();
      final t0 = DateTime(2026, 12, 27, 18, 0, 0);
      final item = _networkItem(); // 8 Mbps (~1 MB/s)

      engine.recordProbeSample(ttfbMs: 12, now: t0);
      engine.recordThroughputSample(35 * 1024 * 1024, now: t0); // 35 MB/s

      final decision = engine.evaluate(
        item: item,
        autoBufferEnabled: true,
        manualActiveTuning: PlayerBufferTuning.defaultActive,
        preloadEnabled: true,
        now: t0,
      );

      expect(decision.tier, NetworkLinkTier.fastLan);
      expect(decision.steadyTuning.maxBytes, 64 * 1024 * 1024);
      expect(decision.startupTuning.maxBytes, 6 * 1024 * 1024);
      expect(decision.httpWindowBytes, 16 * 1024 * 1024);
      expect(decision.smbMaxSockets, 3);
      expect(decision.allowNeighborPreload, isTrue);
      expect(decision.allowMetadataLookahead, isTrue);
    });

    test('freezes neighbor preload and narrows window on constrained links', () {
      final engine = AdaptiveStreamPolicyEngine();
      final t0 = DateTime(2026, 12, 27, 18, 0, 0);
      final highBitrateItem = _networkItem(
        sizeBytes: 300 * 1024 * 1024, // 300 MB / 60s = 40 Mbps (5 MB/s)
        durationMs: 60 * 1000,
      );

      engine.recordProbeSample(ttfbMs: 280, now: t0);
      engine.recordThroughputSample(1.1 * 1024 * 1024, now: t0); // 1.1 MB/s

      final decision = engine.evaluate(
        item: highBitrateItem,
        autoBufferEnabled: true,
        manualActiveTuning: PlayerBufferTuning.defaultActive,
        preloadEnabled: true,
        now: t0,
      );

      expect(decision.tier, NetworkLinkTier.constrained);
      expect(decision.httpWindowBytes, 2 * 1024 * 1024);
      expect(decision.smbMaxSockets, 1);
      expect(decision.allowNeighborPreload, isFalse);
      expect(decision.allowMetadataLookahead, isFalse);
      expect(decision.steadyTuning.maxBytes, 48 * 1024 * 1024);
    });

    test('applies hysteresis on normal transitions but downgrades immediately on stalls', () {
      final engine = AdaptiveStreamPolicyEngine(
        tierCooldown: const Duration(seconds: 3),
      );
      final t0 = DateTime(2026, 12, 27, 18, 0, 0);
      final item = _networkItem();

      // Establish fastLan initially.
      engine.recordProbeSample(ttfbMs: 10, now: t0);
      engine.recordThroughputSample(30 * 1024 * 1024, now: t0);
      expect(
        engine
            .evaluate(
              item: item,
              autoBufferEnabled: true,
              manualActiveTuning: PlayerBufferTuning.defaultActive,
              preloadEnabled: true,
              now: t0,
            )
            .tier,
        NetworkLinkTier.fastLan,
      );

      // Single moderate sample inside cooldown should NOT flip tier.
      final t1 = t0.add(const Duration(seconds: 1));
      engine.recordProbeSample(ttfbMs: 80, now: t1);
      engine.recordThroughputSample(2 * 1024 * 1024, now: t1);
      expect(
        engine
            .evaluate(
              item: item,
              autoBufferEnabled: true,
              manualActiveTuning: PlayerBufferTuning.defaultActive,
              preloadEnabled: true,
              now: t1,
            )
            .tier,
        NetworkLinkTier.fastLan,
      );

      // Repeated mid-playback stalls force immediate downgrade to constrained.
      final t2 = t1.add(const Duration(milliseconds: 500));
      engine.recordRebufferEvent(now: t2);
      engine.recordRebufferEvent(now: t2.add(const Duration(milliseconds: 200)));
      expect(
        engine
            .evaluate(
              item: item,
              autoBufferEnabled: true,
              manualActiveTuning: PlayerBufferTuning.defaultActive,
              preloadEnabled: true,
              now: t2.add(const Duration(milliseconds: 300)),
            )
            .tier,
        NetworkLinkTier.constrained,
      );
    });

    test('rapid swipe debounce suppresses preload and recovers after dwell', () {
      final engine = AdaptiveStreamPolicyEngine();
      final t0 = DateTime(2026, 12, 27, 18, 0, 0);
      final item = _networkItem();
      engine.recordProbeSample(ttfbMs: 15, now: t0);
      engine.recordThroughputSample(25 * 1024 * 1024, now: t0);

      engine.recordSwipeTransition(now: t0);
      engine.recordSwipeTransition(now: t0.add(const Duration(milliseconds: 400)));

      final duringRapid = engine.evaluate(
        item: item,
        autoBufferEnabled: true,
        manualActiveTuning: PlayerBufferTuning.defaultActive,
        preloadEnabled: true,
        now: t0.add(const Duration(milliseconds: 600)),
      );
      expect(duringRapid.isRapidSwiping, isTrue);
      expect(duringRapid.allowNeighborPreload, isFalse);
      expect(duringRapid.startupTuning.maxBytes, 4 * 1024 * 1024);

      final afterDwell = engine.evaluate(
        item: item,
        autoBufferEnabled: true,
        manualActiveTuning: PlayerBufferTuning.defaultActive,
        preloadEnabled: true,
        now: t0.add(const Duration(seconds: 3)),
      );
      expect(afterDwell.isRapidSwiping, isFalse);
      expect(afterDwell.allowNeighborPreload, isTrue);
    });

    test('preserves manual active tuning when autoBufferEnabled is false', () {
      final engine = AdaptiveStreamPolicyEngine();
      final t0 = DateTime(2026, 12, 27, 18, 0, 0);
      final item = _networkItem();
      engine.recordProbeSample(ttfbMs: 10, now: t0);
      engine.recordThroughputSample(30 * 1024 * 1024, now: t0);

      const manual = PlayerBufferTuning(
        maxBytes: 128 * 1024 * 1024,
        maxBackBytes: 64 * 1024 * 1024,
        readaheadSeconds: 60,
      );
      final decision = engine.evaluate(
        item: item,
        autoBufferEnabled: false,
        manualActiveTuning: manual,
        preloadEnabled: true,
        now: t0,
      );
      expect(decision.steadyTuning, manual);
      expect(decision.httpWindowBytes, 16 * 1024 * 1024);
    });

    test('recognizes 39ms 16.7 MB/s NAS burst transfer as fastLan without idle dilution', () {
      final engine = AdaptiveStreamPolicyEngine();
      final t0 = DateTime(2026, 12, 27, 18, 30, 0);
      final instaItem = _networkItem(
        sizeBytes: 15 * 1024 * 1024, // 15 MB
        durationMs: 25 * 1000, // 25 s (~4.8 Mbps)
      );

      engine.recordProbeSample(ttfbMs: 39, now: t0);
      // 512 KB transferred in 30.6 ms -> ~16.7 MB/s burst wire speed
      engine.recordBurstTransfer(
        bytes: 512 * 1024,
        elapsedMicroseconds: 30600,
        now: t0,
      );

      final decision = engine.evaluate(
        item: instaItem,
        autoBufferEnabled: true,
        manualActiveTuning: PlayerBufferTuning.defaultActive,
        preloadEnabled: true,
        now: t0.add(const Duration(seconds: 4)),
      );

      expect(decision.tier, NetworkLinkTier.fastLan);
      expect(decision.smbMaxSockets, 3);
      expect(decision.allowNeighborPreload, isTrue);
      expect(decision.allowMetadataLookahead, isTrue);
    });
  });
}
