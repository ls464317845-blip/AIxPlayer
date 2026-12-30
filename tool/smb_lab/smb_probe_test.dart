// SMB 兼容性实验室探测脚本。
// 运行：flutter test tool/smb_lab/smb_probe_test.dart --no-pub --concurrency=1
// 可选环境变量：SMB_LAB_HOST（默认 127.0.0.1）、SMB_LAB_ONLY（逗号分隔的用例编号）。
import 'dart:io';

import 'package:aix_player/core/models/media_item.dart';
import 'package:aix_player/core/models/source_config.dart';
import 'package:aix_player/core/sources/media_source.dart';
import 'package:aix_player/core/sources/native/smb_media_source.dart';
import 'package:aix_player/core/sources/native/smb_stream_proxy.dart';
import 'package:flutter_test/flutter_test.dart';

class _Case {
  const _Case(
    this.id,
    this.port,
    this.share, {
    this.user = '',
    this.pass = '',
    this.note = '',
  });
  final String id;
  final int port;
  final String share;
  final String user;
  final String pass;
  final String note;
}

const _cases = <_Case>[
  _Case('A1', 1445, 'photo', note: '匿名'),
  _Case('A2', 1446, 'photo', user: 'guest', note: '访客 guest 空密码'),
  _Case('A3', 1447, 'photo', user: 'test', pass: '123456', note: '普通密码'),
  _Case('A4', 1448, 'photo', user: 'test', pass: 'P@ss#1!w0rd%', note: '特殊字符密码'),
  _Case('A5', 1449, '单位', user: 'test', pass: '123456', note: '中文共享名'),
  _Case('B1', 1450, 'photo', user: 'test', pass: '123456', note: '签名强制+NTLMv2'),
  _Case('B2', 1451, 'photo', user: 'test', pass: '123456', note: '仅SMB3'),
  _Case('B3', 1452, 'photo', user: 'test', pass: '123456', note: 'SMB3+加密'),
  _Case('C1', 1453, 'lexar', note: '老固件匿名 NT1-SMB2'),
  _Case('C2', 1454, 'lexar', user: 'test', pass: '123456', note: '仅SMB1+NTLMv1'),
  _Case('C3', 1455, 'lexar', user: 'test', pass: '123456', note: 'Samba 4.14 SMB2.1'),
];

SmbMediaSource _makeSource(_Case c, String host) => SmbMediaSource(
      config: SourceConfig(
        id: 'lab_${c.id}',
        name: c.id,
        type: MediaSourceType.smb,
        rootPath: '',
        host: host,
        port: c.port,
        shareName: c.share,
        username: c.user,
      ),
      password: c.pass,
      proxy: SmbStreamProxy(resolver: (_, _) async => null),
    );

Future<String> _run(_Case c, String host) async {
  final src = _makeSource(c, host);
  try {
    await src.testConnection().timeout(const Duration(seconds: 20));
    final items = await src.scanMedia().timeout(const Duration(seconds: 60));
    return 'PASS  items=${items.length}';
  } catch (e) {
    final extracted = extractSmbErrorMessage(e);
    return 'FAIL  ${e.runtimeType}: $extracted | UI显示: ${formatSmbErrorMessage(e)}';
  } finally {
    await src.dispose().catchError((_) {});
  }
}

void main() {
  test('smb lab matrix', () async {
    final host = Platform.environment['SMB_LAB_HOST'] ?? '127.0.0.1';
    final only = (Platform.environment['SMB_LAB_ONLY'] ?? '')
        .split(',')
        .where((s) => s.isNotEmpty)
        .toSet();
    final lines = <String>[];
    for (final c in _cases) {
      if (only.isNotEmpty && !only.contains(c.id)) continue;
      final r = await _run(c, host);
      lines.add('[${c.id}] :${c.port} ${c.note.padRight(18)} => $r');
    }
    // ignore: avoid_print
    print('\n===== SMB LAB RESULT =====\n${lines.join('\n')}\n==========================');
  }, timeout: const Timeout(Duration(minutes: 10)));

  test('smb lab listShares & progressive scan', () async {
    final host = Platform.environment['SMB_LAB_HOST'] ?? '127.0.0.1';

    // 1. listShares on A3 (English share) & A5 (Chinese share)
    for (final c in [_cases[2], _cases[4]]) {
      final src = _makeSource(c, host);
      try {
        final shares = await src.listShares().timeout(const Duration(seconds: 15));
        // ignore: avoid_print
        print('[listShares ${c.id}] => $shares');
        expect(shares, contains(c.share));
        expect(shares.any((s) => s.endsWith(r'$')), isFalse);
      } finally {
        await src.dispose().catchError((_) {});
      }
    }

    // 2. scanMediaWithProgress batching + progress + maxItems cap
    final src = _makeSource(_cases[2], host);
    try {
      var batchCount = 0;
      var batchedItems = 0;
      NetworkScanProgress? lastProgress;
      final items = await src.scanMediaWithProgress(
        batchSize: 5,
        onProgress: (p) => lastProgress = p,
        onBatch: (batch) async {
          batchCount++;
          batchedItems += batch.length;
        },
      );
      // ignore: avoid_print
      print(
        '[progressive A3] items=${items.length} batches=$batchCount '
        'batchedItems=$batchedItems dirs=${lastProgress?.scannedDirs}',
      );
      expect(items.length, greaterThan(0));
      expect(batchedItems, items.length);
      expect(batchCount, greaterThanOrEqualTo(2));
      expect(lastProgress?.scannedDirs ?? 0, greaterThanOrEqualTo(1));

      // Verify maxItems safety cap
      final capped = await src.scanMediaWithProgress(maxItems: 3, batchSize: 2);
      expect(capped.length, 3);
      expect(src.lastScanReachedLimit, isTrue);
    } finally {
      await src.dispose().catchError((_) {});
    }
  }, timeout: const Timeout(Duration(minutes: 3)));
}
