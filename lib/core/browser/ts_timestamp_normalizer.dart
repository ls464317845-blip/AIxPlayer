import 'dart:math' as math;
import 'dart:typed_data';

/// Rewrites MPEG-TS PES `PTS`/`DTS` and adaptation-field `PCR` timestamps
/// so that streams concatenated across `#EXT-X-DISCONTINUITY` boundaries (or
/// containing unexpected PTS resets) have a strictly monotonic timeline.
///
/// Operates in-place on 188-byte aligned MPEG-TS packets with zero extra
/// native dependencies.
class TsTimestampNormalizer {
  TsTimestampNormalizer();

  static const int packetSize = 188;
  static const int _syncByte = 0x47;
  static const int _ptsMask = 0x1FFFFFFFF; // 33-bit clock at 90 kHz
  static const int _ptsJumpBackThreshold = 45000; // 0.5 seconds at 90 kHz
  static const int _segmentGapTicks = 3600; // 40 ms (1 frame at 25 fps)

  final Map<int, int> _lastRawPtsByPid = {};
  final Map<int, int> _pidEpoch = {};
  final Map<int, int> _pcrPidEpoch = {};
  final Map<int, int> _lastRawPcrByPid = {};

  int _segmentOffset90k = 0;
  int _maxOutPts90k = 0;
  int _currentEpoch = 0;
  bool _hasOutputAnyPts = false;
  bool _pendingDiscontinuity = false;

  /// Number of timestamp discontinuities rewritten so far.
  int discontinuityCount = 0;

  final List<int> _carry = [];

  /// Marks the start of a new HLS `#EXT-X-DISCONTINUITY` boundary so the next
  /// segment's timestamps are seamlessly offset after the previous segment.
  void beginDiscontinuity() {
    if (!_hasOutputAnyPts) return;
    _pendingDiscontinuity = true;
  }

  /// Processes an arbitrary chunk of MPEG-TS bytes and returns normalized
  /// complete 188-byte packets. Any trailing partial packet is buffered until
  /// the next [process] or [flush] call.
  Uint8List process(List<int> input) {
    if (input.isEmpty) return Uint8List(0);

    Uint8List buffer;
    if (_carry.isEmpty) {
      buffer = input is Uint8List ? input : Uint8List.fromList(input);
    } else {
      buffer = Uint8List(_carry.length + input.length);
      buffer.setRange(0, _carry.length, _carry);
      buffer.setRange(_carry.length, buffer.length, input);
      _carry.clear();
    }

    final completeLen = (buffer.length ~/ packetSize) * packetSize;
    if (completeLen < buffer.length) {
      _carry.addAll(buffer.sublist(completeLen));
    }
    if (completeLen == 0) return Uint8List(0);

    // Clone only when caller gave us a shared buffer we shouldn't mutate.
    final out = Uint8List.fromList(Uint8List.sublistView(buffer, 0, completeLen));
    for (var offset = 0; offset < out.length; offset += packetSize) {
      if (out[offset] != _syncByte) continue;
      _processPacket(out, offset);
    }
    return out;
  }

  /// Flushes any buffered trailing bytes unchanged.
  Uint8List flush() {
    if (_carry.isEmpty) return Uint8List(0);
    final out = Uint8List.fromList(_carry);
    _carry.clear();
    return out;
  }

  void _processPacket(Uint8List data, int base) {
    final pid = ((data[base + 1] & 0x1F) << 8) | data[base + 2];
    if (pid == 0 || pid == 0x1FFF) return; // PAT / null packet

    final pusi = (data[base + 1] & 0x40) != 0;
    final afc = (data[base + 3] >> 4) & 0x03;

    var payloadOffset = base + 4;
    if (afc == 2 || afc == 3) {
      final afl = data[base + 4];
      if (afl >= 7 && base + 12 <= base + packetSize) {
        final flags = data[base + 5];
        if ((flags & 0x10) != 0) {
          _rewritePcr(data, base + 6, pid);
        }
      }
      payloadOffset = base + 5 + afl;
    }

    if (!pusi || (afc != 1 && afc != 3)) return;
    if (payloadOffset + 14 > base + packetSize) return;

    // PES start code: 0x00 0x00 0x01
    if (data[payloadOffset] != 0x00 ||
        data[payloadOffset + 1] != 0x00 ||
        data[payloadOffset + 2] != 0x01) {
      return;
    }

    final ptsDtsFlags = (data[payloadOffset + 7] >> 6) & 0x03;
    if (ptsDtsFlags == 0 || ptsDtsFlags == 1) return;

    final ptsPos = payloadOffset + 9;
    if (ptsPos + 5 > base + packetSize) return;

    final rawPts = _readPts(data, ptsPos);
    final appliedOffset = _resolveOffsetForPts(pid, rawPts);

    final outPts = _applyOffset(rawPts, appliedOffset);
    _writePts(data, ptsPos, outPts, prefix: ptsDtsFlags == 3 ? 0x3 : 0x2);

    _hasOutputAnyPts = true;
    _lastRawPtsByPid[pid] = rawPts;
    _maxOutPts90k = math.max(_maxOutPts90k, outPts);

    if (ptsDtsFlags == 3 && ptsPos + 10 <= base + packetSize) {
      final rawDts = _readPts(data, ptsPos + 5);
      final outDts = _applyOffset(rawDts, appliedOffset);
      _writePts(data, ptsPos + 5, outDts, prefix: 0x1);
    }
  }

  int _resolveOffsetForPts(int pid, int rawPts) {
    if (_pendingDiscontinuity) {
      _pendingDiscontinuity = false;
      _currentEpoch++;
      discontinuityCount++;
      _segmentOffset90k = _maxOutPts90k + _segmentGapTicks - rawPts;
      _pidEpoch[pid] = _currentEpoch;
      return _segmentOffset90k;
    }

    final prevEpoch = _pidEpoch[pid];
    if (prevEpoch != null && prevEpoch < _currentEpoch) {
      // Another PID already triggered the jump for this new segment.
      _pidEpoch[pid] = _currentEpoch;
      return _segmentOffset90k;
    }

    final prevRaw = _lastRawPtsByPid[pid];
    if (prevRaw != null && rawPts < prevRaw - _ptsJumpBackThreshold) {
      // Ignore genuine 33-bit clock wrap-around near 2^33.
      final delta = prevRaw - rawPts;
      if (delta < 0x180000000) {
        _currentEpoch++;
        discontinuityCount++;
        _segmentOffset90k = _maxOutPts90k + _segmentGapTicks - rawPts;
      }
    }

    _pidEpoch[pid] = _currentEpoch;
    return _segmentOffset90k;
  }

  void _rewritePcr(Uint8List data, int pos, int pid) {
    final rawBase = (data[pos] << 25) |
        (data[pos + 1] << 17) |
        (data[pos + 2] << 9) |
        (data[pos + 3] << 1) |
        ((data[pos + 4] >> 7) & 0x01);

    final prevEpoch = _pcrPidEpoch[pid];
    final prevRaw = _lastRawPcrByPid[pid];
    var useOffset = _segmentOffset90k;

    if (!_hasOutputAnyPts) {
      useOffset = 0;
    } else if (prevEpoch != null && prevEpoch < _currentEpoch) {
      _pcrPidEpoch[pid] = _currentEpoch;
    } else if (prevRaw != null && rawBase < prevRaw - _ptsJumpBackThreshold) {
      // PCR jumped back before any PES PTS packet triggered a new epoch.
      _pcrPidEpoch[pid] = _currentEpoch;
    } else {
      _pcrPidEpoch[pid] = _currentEpoch;
    }

    _lastRawPcrByPid[pid] = rawBase;
    if (useOffset == 0) return;

    final outBase = _applyOffset(rawBase, useOffset);
    data[pos] = (outBase >> 25) & 0xFF;
    data[pos + 1] = (outBase >> 17) & 0xFF;
    data[pos + 2] = (outBase >> 9) & 0xFF;
    data[pos + 3] = (outBase >> 1) & 0xFF;
    data[pos + 4] = ((outBase & 0x01) << 7) | (data[pos + 4] & 0x7F);
  }

  static int _readPts(Uint8List data, int pos) {
    return ((data[pos] & 0x0E) << 29) |
        (data[pos + 1] << 22) |
        ((data[pos + 2] & 0xFE) << 14) |
        (data[pos + 3] << 7) |
        ((data[pos + 4] >> 1) & 0x7F);
  }

  static void _writePts(
    Uint8List data,
    int pos,
    int pts, {
    required int prefix,
  }) {
    final v = pts & _ptsMask;
    data[pos] = ((prefix & 0x0F) << 4) | (((v >> 30) & 0x07) << 1) | 0x01;
    data[pos + 1] = (v >> 22) & 0xFF;
    data[pos + 2] = (((v >> 15) & 0x7F) << 1) | 0x01;
    data[pos + 3] = (v >> 7) & 0xFF;
    data[pos + 4] = ((v & 0x7F) << 1) | 0x01;
  }

  static int _applyOffset(int raw, int offset) {
    return (raw + offset) & _ptsMask;
  }
}
