import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'random_access_byte_source.dart';

/// Half-open byte interval `[start, end)`.
class ByteRange {
  const ByteRange(this.start, this.end);

  final int start;
  final int end;

  int get length => end - start;

  Map<String, int> toJson() => {'s': start, 'e': end};

  static ByteRange? fromJson(Object? raw) {
    if (raw is Map) {
      final s = raw['s'];
      final e = raw['e'];
      if (s is int && e is int && s >= 0 && e > s) {
        return ByteRange(s, e);
      }
    } else if (raw is List && raw.length == 2) {
      final s = raw[0];
      final e = raw[1];
      if (s is int && e is int && s >= 0 && e > s) {
        return ByteRange(s, e);
      }
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is ByteRange && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => '[$start, $end)';
}

/// A slice within a requested `[start, end)` read, indicating whether bytes
/// are already present on local disk ([isCached] == true) or must be fetched.
typedef ByteSegment = ({int start, int end, bool isCached});

/// Sorts and merges overlapping or directly adjacent [ranges].
List<ByteRange> mergeByteRanges(List<ByteRange> ranges) {
  if (ranges.length <= 1) {
    return ranges.where((r) => r.end > r.start).toList(growable: false);
  }
  final valid = ranges.where((r) => r.end > r.start).toList()
    ..sort((a, b) {
      final cmp = a.start.compareTo(b.start);
      return cmp != 0 ? cmp : a.end.compareTo(b.end);
    });
  if (valid.isEmpty) return const [];
  final merged = <ByteRange>[valid.first];
  for (var i = 1; i < valid.length; i++) {
    final cur = valid[i];
    final prev = merged.last;
    if (cur.start <= prev.end) {
      merged[merged.length - 1] =
          ByteRange(prev.start, math.max(prev.end, cur.end));
    } else {
      merged.add(cur);
    }
  }
  return merged;
}

/// Partitions `[start, end)` into ordered cached/uncovered [ByteSegment]s.
List<ByteSegment> planByteSegments(
  int start,
  int end,
  List<ByteRange> coveredRanges,
) {
  if (end <= start) return const [];
  final merged = mergeByteRanges(coveredRanges);
  final out = <ByteSegment>[];
  var cursor = start;
  for (final r in merged) {
    if (r.end <= cursor) continue;
    if (r.start >= end) break;
    if (r.start > cursor) {
      out.add((start: cursor, end: math.min(r.start, end), isCached: false));
    }
    final covStart = math.max(cursor, r.start);
    final covEnd = math.min(end, r.end);
    if (covEnd > covStart) {
      out.add((start: covStart, end: covEnd, isCached: true));
      cursor = covEnd;
    }
  }
  if (cursor < end) {
    out.add((start: cursor, end: end, isCached: false));
  }
  return out;
}

class _CacheExtent {
  const _CacheExtent({
    required this.start,
    required this.end,
    required this.physicalOffset,
  });

  final int start;
  final int end;
  final int physicalOffset;

  int get length => end - start;

  Map<String, int> toJson() => {
        's': start,
        'e': end,
        'p': physicalOffset,
      };

  static _CacheExtent? fromJson(Object? raw) {
    if (raw is Map) {
      final s = raw['s'];
      final e = raw['e'];
      final p = raw['p'];
      if (s is int && e is int && p is int && s >= 0 && e > s && p >= 0) {
        return _CacheExtent(start: s, end: e, physicalOffset: p);
      }
    }
    return null;
  }
}

/// Persistent interval disk cache backing a single remote video.
///
/// Stores raw byte extents sequentially in `<basePath>.rcache` (append-only,
/// avoiding POSIX `O_APPEND` + `lseek` offset corruption on Android/Linux) and
/// maps logical `[start, end)` intervals to physical `.rcache` offsets in
/// `<basePath>.rcache.idx`. All file mutations and index updates are serialized
/// through an async lock so concurrent HTTP Range requests remain consistent
/// and crash-safe.
class RangeDiskCache {
  RangeDiskCache({
    required this.basePath,
    this.flushThresholdBytes = 256 * 1024,
    this.readChunkSize = 64 * 1024,
  });

  static const int _formatVersion = 2;

  /// File path prefix without extension (e.g. `/cache/<sha256>`).
  final String basePath;
  final int flushThresholdBytes;
  final int readChunkSize;

  String get dataPath => '$basePath.rcache';
  String get indexPath => '$basePath.rcache.idx';

  bool _loaded = false;
  int _totalLength = 0;
  String? _contentType;
  int _dataFileLength = 0;
  List<_CacheExtent> _extents = const [];
  List<ByteRange> _ranges = const [];
  int _bytesSinceFlush = 0;
  Future<void> _ioChain = Future<void>.value();
  RandomAccessFile? _appendRaf;
  Timer? _idleRafTimer;
  Timer? _debouncedFlushTimer;

  Future<void> _closeAppendRafLocked() async {
    _idleRafTimer?.cancel();
    _idleRafTimer = null;
    final raf = _appendRaf;
    _appendRaf = null;
    if (raf != null) {
      try {
        await raf.close();
      } catch (_) {}
    }
  }

  void _scheduleAppendRafIdleClose() {
    _idleRafTimer?.cancel();
    _idleRafTimer = Timer(const Duration(milliseconds: 1500), () {
      unawaited(_synchronized(() async {
        await _closeAppendRafLocked();
        if (_loaded && _bytesSinceFlush > 0) {
          await _writeIndexLocked();
        }
      }));
    });
  }

  /// Schedules an asynchronous index flush after active range seeks settle,
  /// avoiding synchronous flash `fsync` stalls between `ftyp` and `moov` reads.
  void scheduleIndexFlush([Duration delay = const Duration(milliseconds: 900)]) {
    if (_bytesSinceFlush <= 0) return;
    _debouncedFlushTimer?.cancel();
    _debouncedFlushTimer = Timer(delay, () {
      _debouncedFlushTimer = null;
      unawaited(flushIndex().catchError((_) {}));
    });
  }

  Future<T> _synchronized<T>(Future<T> Function() action) {
    final completer = Completer<T>();
    _ioChain = _ioChain.then((_) async {
      try {
        completer.complete(await action());
      } catch (e, st) {
        completer.completeError(e, st);
      }
    });
    return completer.future;
  }

  Future<void> _deleteFilesLocked() async {
    _debouncedFlushTimer?.cancel();
    _debouncedFlushTimer = null;
    await _closeAppendRafLocked();
    _extents = const [];
    _ranges = const [];
    _totalLength = 0;
    _contentType = null;
    _dataFileLength = 0;
    _bytesSinceFlush = 0;
    for (final path in [dataPath, indexPath, '$indexPath.tmp']) {
      try {
        final f = File(path);
        if (await f.exists()) await f.delete();
      } catch (_) {}
    }
  }

  Future<void> _ensureLoaded() async {
    if (_loaded) return;
    _loaded = true;
    final idxFile = File(indexPath);
    final dataFile = File(dataPath);
    if (!await idxFile.exists() || !await dataFile.exists()) {
      _extents = const [];
      _ranges = const [];
      _totalLength = 0;
      _dataFileLength = 0;
      return;
    }
    try {
      final raw = jsonDecode(await idxFile.readAsString());
      if (raw is! Map || raw['version'] != _formatVersion) {
        // Legacy v1 caches written with FileMode.append + setPosition can have
        // mis-offset bytes on POSIX/Android O_APPEND; purge and self-heal.
        await _deleteFilesLocked();
        return;
      }
      final len = raw['length'];
      final type = raw['contentType'];
      final rawExtents = raw['extents'];
      final fileLen = await dataFile.length();
      final parsed = <_CacheExtent>[];
      if (rawExtents is List) {
        for (final entry in rawExtents) {
          final ext = _CacheExtent.fromJson(entry);
          if (ext != null && ext.physicalOffset + ext.length <= fileLen) {
            parsed.add(ext);
          }
        }
      }
      _totalLength = len is int && len > 0 ? len : 0;
      _contentType = type is String && type.isNotEmpty ? type : null;
      _dataFileLength = fileLen;
      _extents = parsed;
      _ranges = mergeByteRanges(
        parsed.map((e) => ByteRange(e.start, e.end)).toList(growable: false),
      );
    } catch (_) {
      await _deleteFilesLocked();
    }
  }

  Future<int> getTotalLength() {
    if (_loaded) return Future<int>.value(_totalLength);
    return _synchronized(() async {
      await _ensureLoaded();
      return _totalLength;
    });
  }

  Future<String?> getContentType() {
    if (_loaded) return Future<String?>.value(_contentType);
    return _synchronized(() async {
      await _ensureLoaded();
      return _contentType;
    });
  }

  Future<List<ByteRange>> getCoveredRanges() {
    if (_loaded) {
      return Future<List<ByteRange>>.value(
        List<ByteRange>.unmodifiable(_ranges),
      );
    }
    return _synchronized(() async {
      await _ensureLoaded();
      return List<ByteRange>.unmodifiable(_ranges);
    });
  }

  Future<bool> isComplete() => _synchronized(() async {
        await _ensureLoaded();
        if (_totalLength <= 0 || _ranges.length != 1) return false;
        return _ranges.first.start == 0 && _ranges.first.end >= _totalLength;
      });

  Future<void> setMetadata({
    required int totalLength,
    String? contentType,
  }) =>
      _synchronized(() async {
        await _ensureLoaded();
        var changed = false;
        if (totalLength > 0 && _totalLength != totalLength) {
          _totalLength = totalLength;
          changed = true;
        }
        if (contentType != null &&
            contentType.isNotEmpty &&
            _contentType != contentType) {
          _contentType = contentType;
          changed = true;
        }
        if (changed && _ranges.isNotEmpty) {
          await _writeIndexLocked();
        }
      });

  /// Writes [bytes] at logical file [offset] without relying on `O_APPEND`
  /// `lseek` behavior, appending only uncovered sub-intervals to `.rcache`.
  Future<void> writeBytes(int offset, Uint8List bytes) {
    if (bytes.isEmpty || offset < 0) return Future<void>.value();
    return _synchronized(() async {
      await _ensureLoaded();
      final dataFile = File(dataPath);
      final dataExists = await dataFile.exists();
      if (!dataExists &&
          (_extents.isNotEmpty || _ranges.isNotEmpty || _dataFileLength != 0)) {
        _extents = const [];
        _ranges = const [];
        _dataFileLength = 0;
        await _closeAppendRafLocked();
      }
      final uncovered = planByteSegments(
        offset,
        offset + bytes.length,
        _ranges,
      ).where((s) => !s.isCached).toList(growable: false);
      if (uncovered.isEmpty) return;

      if (!dataExists) {
        if (!await dataFile.parent.exists()) {
          await dataFile.parent.create(recursive: true);
        }
        _dataFileLength = 0;
      } else if (_appendRaf == null) {
        _dataFileLength = await dataFile.length();
      }

      final nextExtents = List<_CacheExtent>.of(_extents);
      var writtenBytes = 0;
      _idleRafTimer?.cancel();
      var raf = _appendRaf;
      if (raf == null || !dataExists) {
        await _closeAppendRafLocked();
        raf = await dataFile.open(mode: FileMode.append);
        _appendRaf = raf;
      }
      try {
        for (final seg in uncovered) {
          final sliceStart = seg.start - offset;
          final sliceEnd = seg.end - offset;
          final slice = Uint8List.sublistView(bytes, sliceStart, sliceEnd);
          final physStart = _dataFileLength;
          await raf.writeFrom(slice);
          _dataFileLength += slice.length;
          writtenBytes += slice.length;

          if (nextExtents.isNotEmpty &&
              nextExtents.last.end == seg.start &&
              nextExtents.last.physicalOffset + nextExtents.last.length ==
                  physStart) {
            final prev = nextExtents.removeLast();
            nextExtents.add(
              _CacheExtent(
                start: prev.start,
                end: seg.end,
                physicalOffset: prev.physicalOffset,
              ),
            );
          } else {
            nextExtents.add(
              _CacheExtent(
                start: seg.start,
                end: seg.end,
                physicalOffset: physStart,
              ),
            );
          }
        }
        if (Platform.isWindows) {
          await _closeAppendRafLocked();
        } else {
          _scheduleAppendRafIdleClose();
        }
      } catch (_) {
        await _closeAppendRafLocked();
        rethrow;
      }

      _extents = nextExtents;
      _ranges = mergeByteRanges([
        ..._ranges,
        for (final seg in uncovered) ByteRange(seg.start, seg.end),
      ]);
      _bytesSinceFlush += writtenBytes;
      if (_bytesSinceFlush >= flushThresholdBytes) {
        await _writeIndexLocked();
      }
    });
  }

  /// Reads `[start, end)` from local disk if present.
  Future<Uint8List> readSlice(int start, int end) => _synchronized(() async {
        await _ensureLoaded();
        final length = end - start;
        if (length <= 0 || _extents.isEmpty) return Uint8List(0);
        final dataFile = File(dataPath);
        if (!await dataFile.exists()) return Uint8List(0);

        final out = Uint8List(length);
        var cursor = start;
        final raf = await dataFile.open(mode: FileMode.read);
        try {
          while (cursor < end) {
            _CacheExtent? match;
            for (final ext in _extents) {
              if (ext.start <= cursor && cursor < ext.end) {
                match = ext;
                break;
              }
            }
            if (match == null) break;
            final take = math.min(end - cursor, match.end - cursor);
            final physPos = match.physicalOffset + (cursor - match.start);
            await raf.setPosition(physPos);
            final outOffset = cursor - start;
            var readTotal = 0;
            while (readTotal < take) {
              final n = await raf.readInto(
                out,
                outOffset + readTotal,
                outOffset + take,
              );
              if (n <= 0) break;
              readTotal += n;
            }
            if (readTotal <= 0) break;
            cursor += readTotal;
            if (readTotal < take) break;
          }
        } finally {
          await raf.close();
        }
        final totalRead = cursor - start;
        return totalRead == length
            ? out
            : Uint8List.sublistView(out, 0, totalRead);
      });

  /// Persists any pending interval index changes to disk.
  Future<void> flushIndex() {
    _debouncedFlushTimer?.cancel();
    _debouncedFlushTimer = null;
    return _synchronized(() async {
      await _closeAppendRafLocked();
      if (!_loaded || _bytesSinceFlush == 0) return;
      await _writeIndexLocked();
    });
  }

  Future<void> _writeIndexLocked() async {
    final idxFile = File(indexPath);
    if (!await idxFile.parent.exists()) {
      await idxFile.parent.create(recursive: true);
    }
    final payload = jsonEncode({
      'version': _formatVersion,
      'length': _totalLength,
      if (_contentType != null) 'contentType': _contentType,
      'extents': _extents.map((e) => e.toJson()).toList(growable: false),
      'updatedAt': DateTime.now().toIso8601String(),
    });
    final tmp = File('$indexPath.tmp');
    await tmp.writeAsString(payload, flush: true);
    await tmp.rename(indexPath);
    _bytesSinceFlush = 0;
  }

  /// Removes both `.rcache` and `.rcache.idx` files from disk.
  Future<void> delete() => _synchronized(_deleteFilesLocked);
}

/// Decorates any [RandomAccessByteSource] with persistent interval-based disk
/// caching so repeated playback (even after pausing/exiting mid-video) serves
/// already-fetched byte ranges directly from local storage with zero network I/O.
class CachingRandomAccessByteSource implements RandomAccessByteSource {
  CachingRandomAccessByteSource({
    required this.inner,
    required this.diskCache,
    this.isCacheEnabled,
  });

  final RandomAccessByteSource inner;
  final RangeDiskCache diskCache;
  final bool Function()? isCacheEnabled;

  @override
  String get contentType => inner.contentType;

  bool get _cacheOn => isCacheEnabled?.call() ?? true;

  @override
  Future<int> getLength() async {
    if (_cacheOn) {
      final cachedLen = await diskCache.getTotalLength();
      if (cachedLen > 0) return cachedLen;
    }
    final len = await inner.getLength();
    if (_cacheOn && len > 0) {
      await diskCache.setMetadata(
        totalLength: len,
        contentType: inner.contentType,
      );
    }
    return len;
  }

  @override
  Stream<Uint8List> openRange(int start, int end) async* {
    if (end <= start) return;
    if (!_cacheOn) {
      yield* inner.openRange(start, end);
      return;
    }

    final covered = await diskCache.getCoveredRanges();
    final segments = planByteSegments(start, end, covered);
    final pendingWrites = <Future<void>>[];
    var pendingQueuedBytes = 0;

    try {
      for (final seg in segments) {
        if (seg.isCached) {
          var cursor = seg.start;
          while (cursor < seg.end) {
            final next = math.min(cursor + diskCache.readChunkSize, seg.end);
            final bytes = await diskCache.readSlice(cursor, next);
            if (bytes.isEmpty) {
              // Underlying file was pruned/missing: fall back to upstream.
              await for (final chunk in inner.openRange(cursor, seg.end)) {
                if (chunk.isEmpty) continue;
                yield chunk;
                if (_cacheOn) {
                  final writeCursor = cursor;
                  pendingQueuedBytes += chunk.length;
                  pendingWrites.add(
                    diskCache.writeBytes(writeCursor, chunk).whenComplete(() {
                      pendingQueuedBytes -= chunk.length;
                    }),
                  );
                  if (pendingQueuedBytes >= 4 * 1024 * 1024) {
                    await Future.wait(pendingWrites.toList(growable: false));
                    pendingWrites.clear();
                  }
                }
                cursor += chunk.length;
              }
              break;
            }
            yield bytes;
            cursor += bytes.length;
          }
        } else {
          var cursor = seg.start;
          await for (final chunk in inner.openRange(seg.start, seg.end)) {
            if (chunk.isEmpty) continue;
            // Yield immediately to the loopback proxy so disk I/O never stalls
            // libmpv streaming; apply light backpressure only above 4 MB backlog.
            yield chunk;
            if (_cacheOn) {
              final writeCursor = cursor;
              pendingQueuedBytes += chunk.length;
              pendingWrites.add(
                diskCache.writeBytes(writeCursor, chunk).whenComplete(() {
                  pendingQueuedBytes -= chunk.length;
                }),
              );
              if (pendingQueuedBytes >= 4 * 1024 * 1024) {
                await Future.wait(pendingWrites.toList(growable: false));
                pendingWrites.clear();
              }
            }
            cursor += chunk.length;
          }
        }
      }
    } finally {
      if (pendingWrites.isNotEmpty) {
        await Future.wait(pendingWrites).catchError((_) => <void>[]);
      }
      diskCache.scheduleIndexFlush();
    }
  }
}
