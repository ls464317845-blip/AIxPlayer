import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:path/path.dart' as p;

/// Standalone local web-UI license key manager for AIxPlayer Pro.
///
/// Compiles to a single dependency-free native `.exe` via:
///   dart compile exe tool/license_gui.dart -o .keys/AIxPlayer激活码工具.exe
///
/// Place the compiled binary inside `.keys/` (gitignored) or run from the
/// repository root with `dart run tool/license_gui.dart`.
/// Strictly binds to `127.0.0.1` with a per-launch random session token and
/// never exposes the Ed25519 private key over HTTP or stdout.
Future<void> main(List<String> args) async {
  final options = _parseArgs(args);
  final keysDir = _resolveKeysDir(options['keys-dir']);
  final port = int.tryParse(options['port'] ?? '0') ?? 0;
  final autoOpen = !options.containsKey('no-open');

  final service = _LicenseToolService(keysDir: keysDir);
  await service.init();

  final token = _randomToken();
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  final url = 'http://127.0.0.1:${server.port}/?t=$token';

  stdout.writeln('AIxPlayer Pro 激活码管理工具已启动');
  stdout.writeln('密钥目录: ${keysDir.path}');
  stdout.writeln('访问地址: $url');
  stdout.writeln('保持此窗口开启以使用工具，关闭窗口或点击网页「退出工具」即可停止。');

  if (autoOpen) {
    _openBrowser(url);
  }

  await for (final request in server) {
    try {
      await _handleRequest(request, server, service, token);
    } catch (e) {
      await _sendJson(
        request.response,
        HttpStatus.internalServerError,
        {'ok': false, 'error': '内部错误: $e'},
      );
    }
  }
}

class _TierSpec {
  const _TierSpec({
    required this.key,
    required this.label,
    required this.prefix,
    required this.defaultDays,
    required this.priceLabel,
    this.recommended = false,
    this.legacy = false,
  });

  final String key;
  final String label;
  final String prefix;
  final int defaultDays;
  final String priceLabel;
  final bool recommended;
  final bool legacy;

  Map<String, Object> toJson() => {
        'key': key,
        'label': label,
        'prefix': prefix,
        'defaultDays': defaultDays,
        'priceLabel': priceLabel,
        'recommended': recommended,
        'legacy': legacy,
      };
}

const List<_TierSpec> _kTiers = [
  _TierSpec(
    key: 'year1',
    label: '1 年会员（含 15 天库存宽限）',
    prefix: 'Y1',
    defaultDays: 380,
    priceLabel: '¥4.9',
  ),
  _TierSpec(
    key: 'lifetime',
    label: '永久会员（真·永久，exp=0）',
    prefix: 'L',
    defaultDays: 0,
    priceLabel: '¥9.9',
    recommended: true,
  ),
  _TierSpec(
    key: 'year3',
    label: '3 年会员（旧）',
    prefix: 'Y3',
    defaultDays: 1110,
    priceLabel: '旧档',
    legacy: true,
  ),
  _TierSpec(
    key: 'founder50',
    label: '首发创世会员（旧）',
    prefix: 'F',
    defaultDays: 0,
    priceLabel: '旧档',
    legacy: true,
  ),
  _TierSpec(
    key: 'early100',
    label: '创世早鸟会员（旧）',
    prefix: 'E',
    defaultDays: 0,
    priceLabel: '旧档',
    legacy: true,
  ),
  _TierSpec(
    key: 'pro',
    label: '通用 Pro 永久（旧）',
    prefix: 'P',
    defaultDays: 0,
    priceLabel: '旧档',
    legacy: true,
  ),
];

String _tierLabelFor(String tier) {
  for (final t in _kTiers) {
    if (t.key == tier.toLowerCase()) return t.label;
  }
  return tier;
}

class _LedgerEntry {
  const _LedgerEntry({
    required this.issuedAt,
    required this.id,
    required this.tier,
    required this.days,
    required this.expiresAt,
    required this.note,
    required this.key,
  });

  final String issuedAt;
  final String id;
  final String tier;
  final String days;
  final String expiresAt;
  final String note;
  final String key;

  Map<String, String> toJson() => {
        'issuedAt': issuedAt,
        'id': id,
        'tier': tier,
        'tierLabel': _tierLabelFor(tier),
        'days': days,
        'expiresAt': expiresAt,
        'note': note,
        'key': key,
      };
}

class _LicenseToolService {
  _LicenseToolService({required this.keysDir});

  final Directory keysDir;
  final Ed25519 _ed25519 = Ed25519();

  File get _keyFile => File(p.join(keysDir.path, 'aixplayer_ed25519_private.json'));
  File get _counterFile => File(p.join(keysDir.path, 'license_counter.json'));
  File get _ledgerFile => File(p.join(keysDir.path, 'issued_ledger.csv'));
  Directory get _batchesDir => Directory(p.join(keysDir.path, 'batches'));

  SimpleKeyPairData? _keyPair;
  String _publicKeyBase64 = '';
  bool _keyReady = false;
  String _keyError = '';

  Future<void> init() async {
    if (!await _keyFile.exists()) {
      _keyReady = false;
      _keyError = '未找到私钥文件：${_keyFile.path}';
      return;
    }
    try {
      final raw = jsonDecode(await _keyFile.readAsString()) as Map<String, dynamic>;
      final privBytes = base64Decode(raw['privateKeyBase64'] as String);
      final pubBytes = base64Decode(raw['publicKeyBase64'] as String);
      _publicKeyBase64 = raw['publicKeyBase64'] as String;
      _keyPair = SimpleKeyPairData(
        privBytes,
        publicKey: SimplePublicKey(pubBytes, type: KeyPairType.ed25519),
        type: KeyPairType.ed25519,
      );
      _keyReady = true;
      _keyError = '';
    } catch (e) {
      _keyReady = false;
      _keyError = '读取私钥失败：$e';
    }
  }

  Future<Map<String, int>> readCounters() async {
    if (!await _counterFile.exists()) return {};
    try {
      final decoded = jsonDecode(await _counterFile.readAsString());
      if (decoded is! Map) return {};
      final out = <String, int>{};
      for (final entry in decoded.entries) {
        final v = entry.value;
        if (v is num) {
          out[entry.key.toString()] = v.toInt();
        }
      }
      return out;
    } catch (_) {
      return {};
    }
  }

  Future<void> writeCounters(Map<String, int> counters) async {
    await keysDir.create(recursive: true);
    await _counterFile.writeAsString(
      const JsonEncoder.withIndent('  ').convert(counters),
    );
  }

  Future<List<_LedgerEntry>> readLedger() async {
    if (!await _ledgerFile.exists()) return const [];
    final lines = await _ledgerFile.readAsLines(encoding: utf8);
    final entries = <_LedgerEntry>[];
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      if (line.isEmpty) continue;
      if (i == 0 && line.startsWith('issuedAt,')) continue;
      final cols = _parseCsvRow(line);
      if (cols.length < 7) continue;
      entries.add(
        _LedgerEntry(
          issuedAt: cols[0],
          id: cols[1],
          tier: cols[2],
          days: cols[3],
          expiresAt: cols[4],
          note: cols[5],
          key: cols[6],
        ),
      );
    }
    return entries;
  }

  Future<Map<String, Object?>> getState() async {
    final counters = await readCounters();
    final ledger = await readLedger();
    final stats = <String, int>{};
    for (final e in ledger) {
      stats[e.tier] = (stats[e.tier] ?? 0) + 1;
    }
    final batches = <Map<String, Object>>[];
    if (await _batchesDir.exists()) {
      final files = await _batchesDir
          .list()
          .where((e) => e is File && e.path.toLowerCase().endsWith('.txt'))
          .cast<File>()
          .toList();
      files.sort((a, b) => b.path.compareTo(a.path));
      for (final f in files.take(20)) {
        final stat = await f.stat();
        batches.add({
          'name': p.basename(f.path),
          'size': stat.size,
          'modified': stat.modified.toLocal().toIso8601String().substring(0, 19).replaceAll('T', ' '),
        });
      }
    }
    final pubPreview = _publicKeyBase64.length > 14
        ? '${_publicKeyBase64.substring(0, 8)}...${_publicKeyBase64.substring(_publicKeyBase64.length - 6)}'
        : _publicKeyBase64;
    return {
      'ok': true,
      'keyReady': _keyReady,
      'keyError': _keyError,
      'publicKeyPreview': pubPreview,
      'keysDir': keysDir.path,
      'counters': counters,
      'stats': stats,
      'ledgerCount': ledger.length,
      'tiers': _kTiers.map((t) => t.toJson()).toList(),
      'batches': batches,
    };
  }

  Future<Map<String, Object?>> generateBatch({
    required String tier,
    required String prefix,
    required int startNo,
    required int count,
    required int days,
    required String note,
    required bool saveBatchFile,
  }) async {
    if (!_keyReady || _keyPair == null) {
      throw StateError(_keyError.isNotEmpty ? _keyError : '签名私钥未就绪');
    }
    final cleanTier = tier.trim();
    final cleanPrefix = prefix.trim().toUpperCase();
    if (cleanTier.isEmpty || cleanPrefix.isEmpty) {
      throw ArgumentError('档位和前缀不能为空');
    }
    if (count < 1 || count > 500) {
      throw ArgumentError('生成数量需在 1 ~ 500 之间');
    }
    if (startNo < 1) {
      throw ArgumentError('起始编号必须 >= 1');
    }
    if (days < 0 || days > 36500) {
      throw ArgumentError('有效天数范围需在 0 ~ 36500 之间（0 表示真永久）');
    }

    final nowUtc = DateTime.now().toUtc();
    final expDateUtc = days > 0 ? nowUtc.add(Duration(days: days)) : null;
    final expEpochSec =
        expDateUtc != null ? expDateUtc.millisecondsSinceEpoch ~/ 1000 : 0;
    final issuedAtIso = nowUtc.toIso8601String();
    final expiresAtIso = expDateUtc?.toIso8601String() ?? 'lifetime';

    final keys = <String>[];
    final entries = <_LedgerEntry>[];
    final csvBuffer = StringBuffer();

    final existsLedger = await _ledgerFile.exists();
    if (!existsLedger) {
      csvBuffer.writeln('issuedAt,id,tier,days,expiresAt,note,key');
    }

    for (var i = 0; i < count; i++) {
      final id = '$cleanPrefix${(startNo + i).toString().padLeft(3, '0')}';
      final payloadBytes = utf8.encode(
        jsonEncode({'id': id, 'tier': cleanTier, 'exp': expEpochSec}),
      );
      final sig = await _ed25519.sign(payloadBytes, keyPair: _keyPair!);
      final pB64 = base64UrlEncode(payloadBytes).replaceAll('=', '');
      final sB64 = base64UrlEncode(sig.bytes).replaceAll('=', '');
      final key = 'AIX-$pB64.$sB64';
      keys.add(key);
      final entry = _LedgerEntry(
        issuedAt: issuedAtIso,
        id: id,
        tier: cleanTier,
        days: days.toString(),
        expiresAt: expiresAtIso,
        note: note.trim(),
        key: key,
      );
      entries.add(entry);
      csvBuffer.writeln([
        _csvCell(entry.issuedAt),
        _csvCell(entry.id),
        _csvCell(entry.tier),
        _csvCell(entry.days),
        _csvCell(entry.expiresAt),
        _csvCell(entry.note),
        _csvCell(entry.key),
      ].join(','));
    }

    await keysDir.create(recursive: true);
    await _ledgerFile.writeAsString(csvBuffer.toString(), mode: FileMode.append);

    final counters = await readCounters();
    final nextNo = startNo + count;
    if (nextNo > (counters[cleanTier] ?? 1)) {
      counters[cleanTier] = nextNo;
      await writeCounters(counters);
    }

    String batchFileName = '';
    if (saveBatchFile) {
      await _batchesDir.create(recursive: true);
      final local = nowUtc.toLocal();
      final ts =
          '${local.year}${_two(local.month)}${_two(local.day)}_${_two(local.hour)}${_two(local.minute)}${_two(local.second)}';
      final safeNote = note
          .trim()
          .replaceAll(RegExp(r'[^\w\-]+'), '_')
          .replaceAll(RegExp(r'^_+|_+$'), '');
      final suffix = safeNote.isEmpty ? '' : '_$safeNote';
      batchFileName = '${ts}_${cleanTier}_${count}x$suffix.txt';
      final outFile = File(p.join(_batchesDir.path, batchFileName));
      await outFile.writeAsString('${keys.join('\n')}\n');
    }

    final state = await getState();
    return {
      'ok': true,
      'keys': keys,
      'entries': entries.map((e) => e.toJson()).toList(),
      'batchFile': batchFileName,
      'state': state,
    };
  }

  Future<Map<String, Object?>> verifyKey(String rawKey) async {
    if (!_keyReady || _keyPair == null) {
      return {'ok': true, 'valid': false, 'reason': '本地公钥未就绪'};
    }
    final cleaned = rawKey.replaceAll(RegExp(r'\s+'), '');
    if (!cleaned.startsWith('AIX-')) {
      return {'ok': true, 'valid': false, 'reason': '格式不正确：必须以 AIX- 开头'};
    }
    final body = cleaned.substring(4);
    final dotIdx = body.indexOf('.');
    if (dotIdx <= 0 || dotIdx >= body.length - 1) {
      return {'ok': true, 'valid': false, 'reason': '格式不正确：缺少签名分隔符 .'};
    }
    try {
      final payloadBytes = base64Url.decode(base64Url.normalize(body.substring(0, dotIdx)));
      final sigBytes = base64Url.decode(base64Url.normalize(body.substring(dotIdx + 1)));
      if (sigBytes.length != 64) {
        return {'ok': true, 'valid': false, 'reason': '签名长度异常'};
      }
      final pubBytes = base64Decode(_publicKeyBase64);
      final pubKey = SimplePublicKey(pubBytes, type: KeyPairType.ed25519);
      final ok = await _ed25519.verify(
        payloadBytes,
        signature: Signature(sigBytes, publicKey: pubKey),
      );
      if (!ok) {
        return {'ok': true, 'valid': false, 'reason': 'Ed25519 签名校验未通过（可能被篡改或非本私钥签发）'};
      }
      final decoded = jsonDecode(utf8.decode(payloadBytes));
      if (decoded is! Map) {
        return {'ok': true, 'valid': false, 'reason': '载荷格式不是有效 JSON'};
      }
      final id = (decoded['id'] ?? '').toString();
      final tier = (decoded['tier'] ?? 'pro').toString();
      final exp = (decoded['exp'] as num?)?.toInt() ?? 0;
      final nowSec = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
      final expired = exp > 0 && nowSec > exp;
      String expiresAt = '真·永久（无到期日）';
      int? remainingDays;
      if (exp > 0) {
        final dt = DateTime.fromMillisecondsSinceEpoch(exp * 1000, isUtc: true).toLocal();
        expiresAt = '${dt.year}-${_two(dt.month)}-${_two(dt.day)} ${_two(dt.hour)}:${_two(dt.minute)}';
        final diff = exp - nowSec;
        remainingDays = diff <= 0 ? 0 : (diff + 86399) ~/ 86400;
      }
      return {
        'ok': true,
        'valid': !expired,
        'signatureValid': true,
        'expired': expired,
        'id': id,
        'tier': tier,
        'tierLabel': _tierLabelFor(tier),
        'isLifetime': exp == 0,
        'expiresAt': expiresAt,
        'remainingDays': remainingDays,
        'reason': expired ? '签名有效，但该激活码已过期' : '签名合法，可正常激活',
      };
    } catch (e) {
      return {'ok': true, 'valid': false, 'reason': '解析失败：$e'};
    }
  }

  Future<void> openBatchesFolder() async {
    await _batchesDir.create(recursive: true);
    if (Platform.isWindows) {
      await Process.start('explorer.exe', [_batchesDir.path]);
    } else if (Platform.isMacOS) {
      await Process.start('open', [_batchesDir.path]);
    } else {
      await Process.start('xdg-open', [_batchesDir.path]);
    }
  }
}

Future<void> _handleRequest(
  HttpRequest req,
  HttpServer server,
  _LicenseToolService service,
  String expectedToken,
) async {
  final path = req.uri.path;
  if (req.method == 'GET' && path == '/') {
    final reqToken = req.uri.queryParameters['t'] ?? '';
    if (reqToken != expectedToken) {
      req.response
        ..statusCode = HttpStatus.forbidden
        ..headers.contentType = ContentType.text
        ..write('Forbidden: 请通过终端输出的完整链接打开本工具。');
      await req.response.close();
      return;
    }
    req.response
      ..statusCode = HttpStatus.ok
      ..headers.contentType = ContentType('text', 'html', charset: 'utf-8')
      ..write(_kHtmlPage.replaceAll('__SESSION_TOKEN__', expectedToken));
    await req.response.close();
    return;
  }

  if (!path.startsWith('/api/')) {
    req.response.statusCode = HttpStatus.notFound;
    await req.response.close();
    return;
  }

  final headerToken = req.headers.value('x-tool-token') ?? '';
  if (headerToken != expectedToken) {
    await _sendJson(req.response, HttpStatus.forbidden, {
      'ok': false,
      'error': '会话令牌无效',
    });
    return;
  }

  if (req.method == 'GET' && path == '/api/state') {
    await _sendJson(req.response, HttpStatus.ok, await service.getState());
    return;
  }

  if (req.method == 'GET' && path == '/api/ledger') {
    final tierFilter = (req.uri.queryParameters['tier'] ?? '').trim().toLowerCase();
    final q = (req.uri.queryParameters['q'] ?? '').trim().toLowerCase();
    final all = await service.readLedger();
    final filtered = all.reversed.where((e) {
      if (tierFilter.isNotEmpty && e.tier.toLowerCase() != tierFilter) {
        return false;
      }
      if (q.isNotEmpty) {
        final hay = '${e.id} ${e.tier} ${e.note} ${e.key} ${e.issuedAt}'.toLowerCase();
        if (!hay.contains(q)) return false;
      }
      return true;
    }).take(500).map((e) => e.toJson()).toList();
    await _sendJson(req.response, HttpStatus.ok, {
      'ok': true,
      'total': all.length,
      'rows': filtered,
    });
    return;
  }

  if (req.method == 'POST' && path == '/api/generate') {
    final body = await _readJsonBody(req);
    try {
      final result = await service.generateBatch(
        tier: (body['tier'] ?? '').toString(),
        prefix: (body['prefix'] ?? '').toString(),
        startNo: (body['startNo'] as num?)?.toInt() ?? 1,
        count: (body['count'] as num?)?.toInt() ?? 1,
        days: (body['days'] as num?)?.toInt() ?? 0,
        note: (body['note'] ?? '').toString(),
        saveBatchFile: body['saveBatchFile'] != false,
      );
      await _sendJson(req.response, HttpStatus.ok, result);
    } on ArgumentError catch (e) {
      await _sendJson(req.response, HttpStatus.badRequest, {
        'ok': false,
        'error': e.message.toString(),
      });
    } on StateError catch (e) {
      await _sendJson(req.response, HttpStatus.badRequest, {
        'ok': false,
        'error': e.message,
      });
    }
    return;
  }

  if (req.method == 'POST' && path == '/api/verify') {
    final body = await _readJsonBody(req);
    final res = await service.verifyKey((body['key'] ?? '').toString());
    await _sendJson(req.response, HttpStatus.ok, res);
    return;
  }

  if (req.method == 'POST' && path == '/api/open-batches') {
    await service.openBatchesFolder();
    await _sendJson(req.response, HttpStatus.ok, {'ok': true});
    return;
  }

  if (req.method == 'POST' && path == '/api/shutdown') {
    await _sendJson(req.response, HttpStatus.ok, {'ok': true});
    await server.close();
    return;
  }

  await _sendJson(req.response, HttpStatus.notFound, {
    'ok': false,
    'error': '接口不存在',
  });
}

Future<Map<String, dynamic>> _readJsonBody(HttpRequest req) async {
  final raw = await utf8.decoder.bind(req).join();
  if (raw.trim().isEmpty) return {};
  final decoded = jsonDecode(raw);
  return decoded is Map<String, dynamic> ? decoded : {};
}

Future<void> _sendJson(HttpResponse res, int status, Object payload) async {
  res
    ..statusCode = status
    ..headers.contentType = ContentType('application', 'json', charset: 'utf-8')
    ..write(jsonEncode(payload));
  await res.close();
}

Directory _resolveKeysDir(String? explicit) {
  if (explicit != null && explicit.trim().isNotEmpty) {
    return Directory(p.normalize(explicit.trim()));
  }
  final exeDir = File(Platform.resolvedExecutable).parent;
  if (File(p.join(exeDir.path, 'aixplayer_ed25519_private.json')).existsSync()) {
    return exeDir;
  }
  final nextToExe = Directory(p.join(exeDir.path, '.keys'));
  if (File(p.join(nextToExe.path, 'aixplayer_ed25519_private.json')).existsSync()) {
    return nextToExe;
  }
  final inCwd = Directory(p.join(Directory.current.path, '.keys'));
  return inCwd;
}

String _randomToken() {
  final rng = Random.secure();
  final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
  return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}

void _openBrowser(String url) {
  try {
    if (Platform.isWindows) {
      Process.start('cmd', ['/c', 'start', '', url]);
    } else if (Platform.isMacOS) {
      Process.start('open', [url]);
    } else {
      Process.start('xdg-open', [url]);
    }
  } catch (_) {}
}

String _two(int n) => n.toString().padLeft(2, '0');

String _csvCell(String value) {
  if (value.contains(',') || value.contains('"') || value.contains('\n')) {
    return '"${value.replaceAll('"', '""')}"';
  }
  return value;
}

List<String> _parseCsvRow(String line) {
  final out = <String>[];
  final sb = StringBuffer();
  var inQuotes = false;
  for (var i = 0; i < line.length; i++) {
    final ch = line[i];
    if (inQuotes) {
      if (ch == '"') {
        if (i + 1 < line.length && line[i + 1] == '"') {
          sb.write('"');
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        sb.write(ch);
      }
    } else {
      if (ch == '"') {
        inQuotes = true;
      } else if (ch == ',') {
        out.add(sb.toString());
        sb.clear();
      } else {
        sb.write(ch);
      }
    }
  }
  out.add(sb.toString());
  return out;
}

Map<String, String> _parseArgs(List<String> args) {
  final out = <String, String>{};
  for (var i = 0; i < args.length; i++) {
    final arg = args[i];
    if (!arg.startsWith('--')) continue;
    final key = arg.substring(2);
    if (i + 1 < args.length && !args[i + 1].startsWith('--')) {
      out[key] = args[++i];
    } else {
      out[key] = 'true';
    }
  }
  return out;
}

const String _kHtmlPage = r'''<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>AIxPlayer Pro 激活码管理工具</title>
<style>
  :root {
    --bg: #0d1224;
    --card: #171d35;
    --card-2: #202744;
    --border: #2d3659;
    --text: #eef1fa;
    --muted: #939db8;
    --cyan: #00d1c1;
    --violet: #b366ff;
    --amber: #f5b942;
    --danger: #ff6b7a;
    --ok: #3ad996;
  }
  * { box-sizing: border-box; }
  body {
    margin: 0;
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "PingFang SC", "Microsoft YaHei", sans-serif;
    background: radial-gradient(circle at top left, rgba(0,209,193,0.10), transparent 36%),
                radial-gradient(circle at top right, rgba(179,102,255,0.14), transparent 40%),
                var(--bg);
    color: var(--text);
    min-height: 100vh;
  }
  .wrap { max-width: 1040px; margin: 0 auto; padding: 24px 20px 60px; }
  header {
    display: flex; align-items: center; justify-content: space-between;
    gap: 16px; margin-bottom: 20px; flex-wrap: wrap;
  }
  .brand { display: flex; align-items: center; gap: 12px; }
  .logo {
    width: 44px; height: 44px; border-radius: 12px;
    background: linear-gradient(135deg, var(--cyan), var(--violet));
    display: grid; place-items: center; font-weight: 800; font-size: 16px; color: #09101f;
  }
  h1 { margin: 0; font-size: 20px; }
  .sub { color: var(--muted); font-size: 12.5px; margin-top: 2px; }
  .tabs { display: flex; gap: 8px; margin-bottom: 18px; flex-wrap: wrap; }
  .tab {
    background: var(--card); border: 1px solid var(--border); color: var(--muted);
    padding: 9px 16px; border-radius: 10px; cursor: pointer; font-size: 13.5px; font-weight: 600;
  }
  .tab.active {
    color: var(--text);
    border-color: var(--violet);
    background: linear-gradient(135deg, rgba(0,209,193,0.15), rgba(179,102,255,0.2));
  }
  .card {
    background: var(--card); border: 1px solid var(--border); border-radius: 16px;
    padding: 18px; margin-bottom: 16px;
  }
  .tiers { display: grid; grid-template-columns: repeat(auto-fit, minmax(210px, 1fr)); gap: 10px; margin-bottom: 16px; }
  .tier-card {
    background: var(--card-2); border: 1.5px solid var(--border); border-radius: 12px;
    padding: 12px 14px; cursor: pointer; transition: 0.15s;
  }
  .tier-card:hover { border-color: var(--cyan); }
  .tier-card.active {
    border-color: var(--amber);
    background: rgba(245, 185, 66, 0.10);
  }
  .tier-top { display: flex; justify-content: space-between; align-items: center; gap: 6px; }
  .tier-price { font-weight: 800; font-size: 17px; color: var(--amber); }
  .badge {
    font-size: 10.5px; padding: 2px 6px; border-radius: 6px;
    background: rgba(245, 185, 66, 0.22); color: var(--amber); font-weight: 700;
  }
  .tier-name { font-size: 13px; margin-top: 4px; font-weight: 600; }
  .tier-meta { font-size: 11.5px; color: var(--muted); margin-top: 3px; }
  .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(170px, 1fr)); gap: 12px; }
  label { display: block; font-size: 12px; color: var(--muted); margin-bottom: 5px; }
  input, select, textarea {
    width: 100%; background: var(--card-2); border: 1px solid var(--border);
    color: var(--text); border-radius: 10px; padding: 9px 11px; font-size: 13.5px;
    font-family: inherit;
  }
  textarea { font-family: ui-monospace, SFMono-Regular, Consolas, monospace; font-size: 12px; }
  input:focus, select:focus, textarea:focus { outline: none; border-color: var(--cyan); }
  .row { display: flex; gap: 10px; align-items: center; flex-wrap: wrap; }
  .btn {
    border: 1px solid var(--border); background: var(--card-2); color: var(--text);
    padding: 9px 16px; border-radius: 10px; cursor: pointer; font-weight: 600; font-size: 13.5px;
  }
  .btn:hover { border-color: var(--cyan); }
  .btn-primary {
    border: none;
    background: linear-gradient(135deg, var(--cyan), var(--violet));
    color: #08101e; font-weight: 800;
  }
  .btn-danger { border-color: rgba(255,107,122,0.5); color: var(--danger); }
  .stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(140px, 1fr)); gap: 10px; margin-bottom: 16px; }
  .stat { background: var(--card-2); border-radius: 12px; padding: 12px 14px; border: 1px solid var(--border); }
  .stat-k { font-size: 11.5px; color: var(--muted); }
  .stat-v { font-size: 22px; font-weight: 800; margin-top: 2px; }
  table { width: 100%; border-collapse: collapse; font-size: 12.5px; }
  th, td { padding: 9px 8px; border-bottom: 1px solid var(--border); text-align: left; }
  th { color: var(--muted); font-weight: 600; }
  .mono { font-family: ui-monospace, SFMono-Regular, Consolas, monospace; font-size: 11.5px; }
  .pill-ok { color: var(--ok); font-weight: 700; }
  .pill-bad { color: var(--danger); font-weight: 700; }
  .toast {
    position: fixed; bottom: 20px; right: 20px; background: #1e2847;
    border: 1px solid var(--cyan); padding: 10px 16px; border-radius: 10px;
    font-size: 13px; display: none; box-shadow: 0 8px 24px rgba(0,0,0,0.4);
  }
  .hidden { display: none; }
</style>
</head>
<body>
<div class="wrap">
  <header>
    <div class="brand">
      <div class="logo">AI+</div>
      <div>
        <h1>AIxPlayer Pro 激活码管理工具</h1>
        <div class="sub" id="statusLine">正在加载本地密钥信息…</div>
      </div>
    </div>
    <div class="row">
      <button class="btn" onclick="openBatches()">打开批次文件夹</button>
      <button class="btn btn-danger" onclick="shutdownTool()">退出工具</button>
    </div>
  </header>

  <div class="tabs">
    <button class="tab active" data-tab="gen" onclick="switchTab('gen')">批量发码</button>
    <button class="tab" data-tab="ledger" onclick="switchTab('ledger')">发码台账与统计</button>
    <button class="tab" data-tab="verify" onclick="switchTab('verify')">卡密验签</button>
  </div>

  <div id="tab-gen">
    <div class="card">
      <div style="font-weight:700;margin-bottom:10px;">1. 选择档位</div>
      <div class="tiers" id="tierCards"></div>

      <div style="font-weight:700;margin:14px 0 10px;">2. 批次参数</div>
      <div class="grid">
        <div>
          <label>档位标识 (tier)</label>
          <input id="fTier" value="year3" />
        </div>
        <div>
          <label>编号前缀 (prefix)</label>
          <input id="fPrefix" value="Y3" />
        </div>
        <div>
          <label>起始编号（自动延续）</label>
          <input id="fStart" type="number" min="1" value="1" />
        </div>
        <div>
          <label>生成数量 (1~500)</label>
          <input id="fCount" type="number" min="1" max="500" value="30" />
        </div>
        <div>
          <label>有效天数（0 = 真永久）</label>
          <input id="fDays" type="number" min="0" value="1110" />
        </div>
        <div>
          <label>批次备注（选填）</label>
          <input id="fNote" placeholder="如 mall-30-b1" />
        </div>
      </div>

      <div class="row" style="margin-top:14px;justify-content:space-between;">
        <label style="display:flex;align-items:center;gap:8px;margin:0;cursor:pointer;color:var(--text);">
          <input id="fSaveFile" type="checkbox" checked style="width:auto;" />
          同时导出 txt 文件到 <span class="mono">.keys/batches/</span>（方便直接导入商城）
        </label>
        <button class="btn btn-primary" onclick="generateKeys()">立即生成签名激活码</button>
      </div>
    </div>

    <div class="card hidden" id="resultCard">
      <div class="row" style="justify-content:space-between;margin-bottom:10px;">
        <div style="font-weight:700;" id="resultTitle">生成完成</div>
        <div class="row">
          <button class="btn" onclick="copyText(document.getElementById('resultBox').value, '已复制全部激活码')">复制全部</button>
          <button class="btn" onclick="downloadResultTxt()">下载 TXT</button>
        </div>
      </div>
      <textarea id="resultBox" rows="10" readonly></textarea>
    </div>

    <div class="card">
      <div style="font-weight:700;margin-bottom:10px;">最近导出的批次文件</div>
      <div id="batchList" class="sub">暂无批次文件</div>
    </div>
  </div>

  <div id="tab-ledger" class="hidden">
    <div class="stats" id="statsCards"></div>
    <div class="card">
      <div class="row" style="margin-bottom:12px;">
        <select id="lTier" style="width:200px;" onchange="loadLedger()">
          <option value="">全部档位</option>
        </select>
        <input id="lQuery" placeholder="搜索编号 / 备注 / 卡密…" style="flex:1;min-width:200px;" oninput="loadLedger()" />
        <button class="btn" onclick="loadLedger()">刷新</button>
      </div>
      <div style="overflow-x:auto;">
        <table>
          <thead>
            <tr>
              <th>编号</th>
              <th>档位</th>
              <th>天数</th>
              <th>到期时间</th>
              <th>备注</th>
              <th>签发时间</th>
              <th>操作</th>
            </tr>
          </thead>
          <tbody id="ledgerBody"></tbody>
        </table>
      </div>
    </div>
  </div>

  <div id="tab-verify" class="hidden">
    <div class="card">
      <div style="font-weight:700;margin-bottom:10px;">粘贴任意 AIX- 激活码验证签名</div>
      <textarea id="vInput" rows="4" placeholder="AIX-..."></textarea>
      <div class="row" style="margin-top:12px;">
        <button class="btn btn-primary" onclick="verifyKey()">立即验签</button>
        <button class="btn" onclick="document.getElementById('vInput').value='';document.getElementById('vResult').innerHTML='';">清空</button>
      </div>
      <div id="vResult" style="margin-top:14px;"></div>
    </div>
  </div>
</div>

<div class="toast" id="toast"></div>

<script>
const TOKEN = '__SESSION_TOKEN__';
let appState = null;
let selectedTierKey = 'year3';
let lastBatchName = 'aixplayer_keys.txt';

async function api(path, opts = {}) {
  const headers = Object.assign({ 'X-Tool-Token': TOKEN }, opts.headers || {});
  if (opts.body) headers['Content-Type'] = 'application/json';
  const res = await fetch(path, Object.assign({}, opts, { headers }));
  const data = await res.json();
  if (!res.ok || data.ok === false) throw new Error(data.error || ('HTTP ' + res.status));
  return data;
}

function showToast(msg) {
  const el = document.getElementById('toast');
  el.textContent = msg;
  el.style.display = 'block';
  clearTimeout(window._tt);
  window._tt = setTimeout(() => el.style.display = 'none', 2400);
}

function copyText(txt, okMsg = '已复制') {
  navigator.clipboard.writeText(txt).then(() => showToast(okMsg)).catch(() => {
    const t = document.createElement('textarea');
    t.value = txt; document.body.appendChild(t); t.select();
    document.execCommand('copy'); document.body.removeChild(t);
    showToast(okMsg);
  });
}

function switchTab(id) {
  document.querySelectorAll('.tab').forEach(b => b.classList.toggle('active', b.dataset.tab === id));
  ['gen','ledger','verify'].forEach(t => document.getElementById('tab-' + t).classList.toggle('hidden', t !== id));
  if (id === 'ledger') loadLedger();
}

function renderState(s) {
  appState = s;
  document.getElementById('statusLine').innerHTML = s.keyReady
    ? `私钥就绪（公钥摘要 <span class="mono">${s.publicKeyPreview}</span>）· 累计台账 ${s.ledgerCount} 条 · 仅限本机访问`
    : `<span class="pill-bad">${s.keyError}</span>`;

  const tierWrap = document.getElementById('tierCards');
  tierWrap.innerHTML = '';
  for (const t of s.tiers) {
    if (t.legacy) continue;
    const nextNo = s.counters[t.key] || 1;
    const el = document.createElement('div');
    el.className = 'tier-card' + (selectedTierKey === t.key ? ' active' : '');
    el.innerHTML = `
      <div class="tier-top">
        <span class="tier-price">${t.priceLabel}</span>
        ${t.recommended ? '<span class="badge">主推</span>' : ''}
      </div>
      <div class="tier-name">${t.label}</div>
      <div class="tier-meta">前缀 ${t.prefix} · 下一个编号 ${t.prefix}${String(nextNo).padStart(3,'0')}</div>
    `;
    el.onclick = () => selectTier(t.key);
    tierWrap.appendChild(el);
  }

  const sel = document.getElementById('lTier');
  const prev = sel.value;
  sel.innerHTML = '<option value="">全部档位</option>' + s.tiers.map(t => `<option value="${t.key}">${t.label}</option>`).join('');
  sel.value = prev;

  const statsWrap = document.getElementById('statsCards');
  statsWrap.innerHTML = `<div class="stat"><div class="stat-k">台账总计</div><div class="stat-v">${s.ledgerCount}</div></div>` +
    s.tiers.filter(t => !t.legacy || s.stats[t.key]).map(t =>
      `<div class="stat"><div class="stat-k">${t.label}</div><div class="stat-v">${s.stats[t.key] || 0}</div></div>`
    ).join('');

  const bWrap = document.getElementById('batchList');
  bWrap.innerHTML = s.batches.length === 0
    ? '暂无批次文件'
    : s.batches.map(b => `<div class="row" style="justify-content:space-between;padding:6px 0;border-bottom:1px solid var(--border);"><span class="mono">${b.name}</span><span>${b.modified} · ${(b.size/1024).toFixed(1)} KB</span></div>`).join('');
}

function selectTier(key) {
  selectedTierKey = key;
  const t = appState.tiers.find(x => x.key === key);
  if (!t) return;
  document.getElementById('fTier').value = t.key;
  document.getElementById('fPrefix').value = t.prefix;
  document.getElementById('fDays').value = t.defaultDays;
  document.getElementById('fStart').value = appState.counters[t.key] || 1;
  renderState(appState);
}

async function generateKeys() {
  try {
    const payload = {
      tier: document.getElementById('fTier').value.trim(),
      prefix: document.getElementById('fPrefix').value.trim(),
      startNo: parseInt(document.getElementById('fStart').value, 10) || 1,
      count: parseInt(document.getElementById('fCount').value, 10) || 1,
      days: parseInt(document.getElementById('fDays').value, 10) || 0,
      note: document.getElementById('fNote').value.trim(),
      saveBatchFile: document.getElementById('fSaveFile').checked,
    };
    const res = await api('/api/generate', { method: 'POST', body: JSON.stringify(payload) });
    document.getElementById('resultCard').classList.remove('hidden');
    document.getElementById('resultTitle').textContent =
      `已生成 ${res.keys.length} 张` + (res.batchFile ? ` · 已保存 .keys/batches/${res.batchFile}` : '');
    document.getElementById('resultBox').value = res.keys.join('\n');
    lastBatchName = res.batchFile || 'aixplayer_keys.txt';
    renderState(res.state);
    document.getElementById('fStart').value = res.state.counters[payload.tier] || (payload.startNo + payload.count);
    showToast(`成功生成 ${res.keys.length} 张激活码并已记入台账`);
  } catch (e) {
    showToast('生成失败：' + e.message);
  }
}

function downloadResultTxt() {
  const txt = document.getElementById('resultBox').value;
  if (!txt) return;
  const a = document.createElement('a');
  a.href = URL.createObjectURL(new Blob([txt + '\n'], { type: 'text/plain;charset=utf-8' }));
  a.download = lastBatchName;
  a.click();
}

async function loadLedger() {
  try {
    const tier = document.getElementById('lTier').value;
    const q = document.getElementById('lQuery').value.trim();
    const res = await api(`/api/ledger?tier=${encodeURIComponent(tier)}&q=${encodeURIComponent(q)}`);
    const body = document.getElementById('ledgerBody');
    body.innerHTML = res.rows.length === 0
      ? '<tr><td colspan="7" style="color:var(--muted);text-align:center;padding:20px;">暂无记录</td></tr>'
      : res.rows.map(r => `
        <tr>
          <td class="mono">${r.id}</td>
          <td>${r.tierLabel}</td>
          <td>${r.days === '0' ? '永久' : r.days}</td>
          <td class="mono">${r.expiresAt === 'lifetime' ? '永久' : r.expiresAt.slice(0,10)}</td>
          <td>${r.note || '-'}</td>
          <td class="mono">${r.issuedAt.slice(0,19).replace('T',' ')}</td>
          <td><button class="btn" style="padding:4px 10px;font-size:12px;" data-k="${r.key}" onclick="copyText(this.dataset.k,'已复制 '+ '${r.id}')">复制</button></td>
        </tr>
      `).join('');
  } catch (e) {
    showToast('读取台账失败：' + e.message);
  }
}

async function verifyKey() {
  try {
    const key = document.getElementById('vInput').value.trim();
    const res = await api('/api/verify', { method: 'POST', body: JSON.stringify({ key }) });
    const box = document.getElementById('vResult');
    if (res.valid) {
      box.innerHTML = `<div class="stat" style="border-color:var(--ok);">
        <div class="pill-ok">✓ ${res.reason}</div>
        <div style="margin-top:8px;font-size:13px;line-height:1.8;">
          编号：<span class="mono">${res.id}</span><br/>
          档位：${res.tierLabel}<br/>
          到期时间：${res.expiresAt}${res.remainingDays != null ? `（剩余 ${res.remainingDays} 天）` : ''}
        </div>
      </div>`;
    } else {
      box.innerHTML = `<div class="stat" style="border-color:var(--danger);">
        <div class="pill-bad">✕ ${res.reason}</div>
        ${res.id ? `<div style="margin-top:6px;font-size:12.5px;">编号：<span class="mono">${res.id}</span> · 档位：${res.tierLabel} · 到期：${res.expiresAt}</div>` : ''}
      </div>`;
    }
  } catch (e) {
    showToast('验签出错：' + e.message);
  }
}

async function openBatches() {
  try { await api('/api/open-batches', { method: 'POST' }); } catch (e) { showToast(e.message); }
}

async function shutdownTool() {
  if (!confirm('确认关闭本地激活码管理工具？')) return;
  try { await api('/api/shutdown', { method: 'POST' }); } catch (_) {}
  document.body.innerHTML = '<div style="padding:60px;text-align:center;color:#939db8;">工具已退出，可关闭此标签页。</div>';
}

(async function init() {
  try {
    const s = await api('/api/state');
    renderState(s);
    selectTier('year3');
  } catch (e) {
    document.getElementById('statusLine').innerHTML = `<span class="pill-bad">启动失败：${e.message}</span>`;
  }
})();
</script>
</body>
</html>
''';
