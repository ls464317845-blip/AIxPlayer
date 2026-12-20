import 'dart:typed_data';

import 'package:aix_player/core/browser/hls_downloader.dart';
import 'package:aix_player/core/browser/ts_timestamp_normalizer.dart';
import 'package:flutter_test/flutter_test.dart';

Uint8List _buildTsPacket({
  required int pid,
  required int pts90k,
  int? dts90k,
}) {
  final pkt = Uint8List(188);
  pkt[0] = 0x47;
  pkt[1] = 0x40 | ((pid >> 8) & 0x1F); // PUSI = 1
  pkt[2] = pid & 0xFF;
  pkt[3] = 0x10; // payload only

  // PES header
  pkt[4] = 0x00;
  pkt[5] = 0x00;
  pkt[6] = 0x01;
  pkt[7] = pid == 0x100 ? 0xE0 : 0xC0;
  pkt[8] = 0x00;
  pkt[9] = 0x00;
  pkt[10] = 0x80;
  final hasDts = dts90k != null;
  pkt[11] = hasDts ? 0xC0 : 0x80;
  pkt[12] = hasDts ? 10 : 5;

  _encodePts(pkt, 13, pts90k, prefix: hasDts ? 0x3 : 0x2);
  if (hasDts) {
    _encodePts(pkt, 18, dts90k, prefix: 0x1);
  }
  return pkt;
}

void _encodePts(Uint8List buf, int offset, int pts, {required int prefix}) {
  final v = pts & 0x1FFFFFFFF;
  buf[offset] = ((prefix & 0x0F) << 4) | (((v >> 30) & 0x07) << 1) | 0x01;
  buf[offset + 1] = (v >> 22) & 0xFF;
  buf[offset + 2] = (((v >> 15) & 0x7F) << 1) | 0x01;
  buf[offset + 3] = (v >> 7) & 0xFF;
  buf[offset + 4] = ((v & 0x7F) << 1) | 0x01;
}

int _readPts(Uint8List pkt, int offset) {
  return ((pkt[offset] & 0x0E) << 29) |
      (pkt[offset + 1] << 22) |
      ((pkt[offset + 2] & 0xFE) << 14) |
      (pkt[offset + 3] << 7) |
      ((pkt[offset + 4] >> 1) & 0x7F);
}

void main() {
  test('HlsSegmentStream.parseSegments marks #EXT-X-DISCONTINUITY boundaries', () {
    const m3u8 = '''
#EXTM3U
#EXT-X-TARGETDURATION:10
#EXTINF:5.0,
intro_0.ts
#EXT-X-DISCONTINUITY
#EXTINF:6.0,
main_0.ts
#EXTINF:6.0,
main_1.ts
#EXT-X-DISCONTINUITY
#EXTINF:4.0,
outro_0.ts
#EXT-X-ENDLIST
''';
    final segs = HlsSegmentStream.parseSegments(
      m3u8,
      baseUri: Uri.parse('https://example.com/live/index.m3u8'),
    );
    expect(segs.length, 4);
    expect(segs[0].isDiscontinuity, isFalse);
    expect(segs[1].isDiscontinuity, isTrue);
    expect(segs[2].isDiscontinuity, isFalse);
    expect(segs[3].isDiscontinuity, isTrue);
  });

  test('TsTimestampNormalizer fixes dual-track PTS resets across 3 segments', () {
    const t = 90000;
    final normalizer = TsTimestampNormalizer();

    final rawStream = BytesBuilder()
      // Intro: 1.48s -> 21.32s
      ..add(_buildTsPacket(pid: 0x100, pts90k: (1.48 * t).round()))
      ..add(_buildTsPacket(pid: 0x101, pts90k: (1.44 * t).round()))
      ..add(_buildTsPacket(pid: 0x100, pts90k: (21.32 * t).round()))
      ..add(_buildTsPacket(pid: 0x101, pts90k: (21.08 * t).round()))
      // Main reset: 1.48s -> 748.16s
      ..add(_buildTsPacket(pid: 0x100, pts90k: (1.48 * t).round()))
      ..add(_buildTsPacket(pid: 0x101, pts90k: (1.44 * t).round()))
      ..add(_buildTsPacket(pid: 0x100, pts90k: (748.16 * t).round()))
      ..add(_buildTsPacket(pid: 0x101, pts90k: (747.94 * t).round()))
      // Outro reset: 1.48s -> 20.56s
      ..add(_buildTsPacket(pid: 0x100, pts90k: (1.48 * t).round()))
      ..add(_buildTsPacket(pid: 0x101, pts90k: (1.44 * t).round()))
      ..add(_buildTsPacket(pid: 0x100, pts90k: (20.56 * t).round()));

    final out = normalizer.process(rawStream.takeBytes());
    expect(out.length % 188, 0);
    expect(normalizer.discontinuityCount, 2);

    final videoPts = <double>[];
    final audioPts = <double>[];
    for (var i = 0; i < out.length; i += 188) {
      final pkt = Uint8List.sublistView(out, i, i + 188);
      final pid = ((pkt[1] & 0x1F) << 8) | pkt[2];
      final sec = _readPts(pkt, 13) / t;
      if (pid == 0x100) videoPts.add(sec);
      if (pid == 0x101) audioPts.add(sec);
    }

    // Video PTS strictly increasing
    for (var i = 1; i < videoPts.length; i++) {
      expect(videoPts[i], greaterThan(videoPts[i - 1]));
    }
    // Audio PTS strictly increasing
    for (var i = 1; i < audioPts.length; i++) {
      expect(audioPts[i], greaterThan(audioPts[i - 1]));
    }
    // Total duration around 21.32 + 746.68 + 19.08 ≈ 787s
    expect(videoPts.last, greaterThan(780.0));
  });

  test('TsTimestampNormalizer handles explicit discontinuity and split chunks', () {
    const t = 90000;
    final normalizer = TsTimestampNormalizer();

    final seg1 = _buildTsPacket(pid: 0x100, pts90k: 10 * t);
    final seg2 = _buildTsPacket(pid: 0x100, pts90k: 12 * t);

    final part1 = normalizer.process(seg1.sublist(0, 100));
    final part2 = normalizer.process(seg1.sublist(100));
    expect(part1, isEmpty);
    expect(part2.length, 188);
    expect(_readPts(part2, 13) / t, closeTo(10.0, 0.001));

    normalizer.beginDiscontinuity();
    final part3 = normalizer.process(seg2);
    expect(part3.length, 188);
    expect(_readPts(part3, 13) / t, closeTo(10.04, 0.01));
    expect(normalizer.discontinuityCount, 1);
  });
}
