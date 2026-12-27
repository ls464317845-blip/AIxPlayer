import 'dart:convert';
import 'dart:io';

import 'package:cryptography/cryptography.dart';

/// Local offline Ed25519 license key generator for AIxPlayer Pro.
///
/// The private key is stored under `.keys/aixplayer_ed25519_private.json`
/// (gitignored) and MUST NEVER be committed to the repository.
///
/// Standard 3-tier batch examples (with 15-day stock buffer on term keys):
///   # 1-Year (¥4.9, 365 + 15 = 380 days)
///   dart run tool/generate_license_key.dart --tier year1 --prefix Y1 --start 1 --count 30 --days 380 --note mall-30-b1 --out .keys/batches/y1_b1.txt
///   # 3-Year (¥9.9, 1095 + 15 = 1110 days)
///   dart run tool/generate_license_key.dart --tier year3 --prefix Y3 --start 1 --count 30 --days 1110 --note mall-30-b1 --out .keys/batches/y3_b1.txt
///   # Lifetime (¥19.9, exp = 0)
///   dart run tool/generate_license_key.dart --tier lifetime --prefix L --start 1 --count 20 --days 0 --note mall-30-b1 --out .keys/batches/life_b1.txt
///
/// Other examples:
///   dart run tool/generate_license_key.dart --init
///   dart run tool/generate_license_key.dart --tier founder50 --prefix F --start 1 --count 5
///   dart run tool/generate_license_key.dart --tier early100 --id E001
Future<void> main(List<String> args) async {
  final options = _parseArgs(args);
  final keyPath = options['key-file'] ?? '.keys/aixplayer_ed25519_private.json';
  final keyFile = File(keyPath);
  final algorithm = Ed25519();

  if (options.containsKey('init')) {
    if (await keyFile.exists() && !options.containsKey('force')) {
      stderr.writeln('Private key already exists at $keyPath (use --force to overwrite).');
      exitCode = 1;
      return;
    }
    final keyPair = await algorithm.newKeyPair();
    final privateBytes = await keyPair.extractPrivateKeyBytes();
    final publicKey = await keyPair.extractPublicKey();
    final pubBase64 = base64Encode(publicKey.bytes);
    final privBase64 = base64Encode(privateBytes);

    await keyFile.parent.create(recursive: true);
    await keyFile.writeAsString(
      const JsonEncoder.withIndent('  ').convert({
        'algorithm': 'ed25519',
        'createdAt': DateTime.now().toUtc().toIso8601String(),
        'publicKeyBase64': pubBase64,
        'privateKeyBase64': privBase64,
      }),
    );

    stdout.writeln('Generated Ed25519 keypair at $keyPath (GITIGNORED - keep backed up securely!).');
    stdout.writeln('Public key (safe to embed in app): $pubBase64');
    return;
  }

  if (!await keyFile.exists()) {
    stderr.writeln('Missing private key at $keyPath. Run with --init first.');
    exitCode = 1;
    return;
  }

  final rawJson = jsonDecode(await keyFile.readAsString()) as Map<String, dynamic>;
  final privBytes = base64Decode(rawJson['privateKeyBase64'] as String);
  final pubBytes = base64Decode(rawJson['publicKeyBase64'] as String);
  final keyPair = SimpleKeyPairData(
    privBytes,
    publicKey: SimplePublicKey(pubBytes, type: KeyPairType.ed25519),
    type: KeyPairType.ed25519,
  );

  final tier = (options['tier'] ?? 'pro').trim();
  final prefix = (options['prefix'] ?? 'P').trim().toUpperCase();
  final start = int.tryParse(options['start'] ?? '1') ?? 1;
  final count = int.tryParse(options['count'] ?? '1') ?? 1;
  final explicitId = options['id']?.trim();
  final expDays = int.tryParse(options['days'] ?? '0') ?? 0;
  final note = (options['note'] ?? '').trim();
  final outPath = options['out']?.trim();
  final ledgerPath = (options['ledger'] ?? '.keys/issued_ledger.csv').trim();
  final nowUtc = DateTime.now().toUtc();
  final expDateUtc = expDays > 0 ? nowUtc.add(Duration(days: expDays)) : null;
  final expEpochSec = expDateUtc != null ? expDateUtc.millisecondsSinceEpoch ~/ 1000 : 0;
  final issuedAtIso = nowUtc.toIso8601String();
  final expiresAtIso = expDateUtc?.toIso8601String() ?? 'lifetime';

  final generatedKeys = <String>[];
  final ledgerRows = <String>[];

  for (var i = 0; i < count; i++) {
    final id = (explicitId != null && count == 1)
        ? explicitId
        : '$prefix${(start + i).toString().padLeft(3, '0')}';
    final payloadJson = jsonEncode({
      'id': id,
      'tier': tier,
      'exp': expEpochSec,
    });
    final payloadBytes = utf8.encode(payloadJson);
    final signature = await algorithm.sign(payloadBytes, keyPair: keyPair);
    final payloadB64 = base64UrlEncode(payloadBytes).replaceAll('=', '');
    final sigB64 = base64UrlEncode(signature.bytes).replaceAll('=', '');
    final key = 'AIX-$payloadB64.$sigB64';
    generatedKeys.add(key);
    ledgerRows.add([
      _csvCell(issuedAtIso),
      _csvCell(id),
      _csvCell(tier),
      _csvCell(expDays.toString()),
      _csvCell(expiresAtIso),
      _csvCell(note),
      _csvCell(key),
    ].join(','));
  }

  if (outPath != null && outPath.isNotEmpty) {
    final outFile = File(outPath);
    await outFile.parent.create(recursive: true);
    await outFile.writeAsString('${generatedKeys.join('\n')}\n');
    stdout.writeln('Wrote ${generatedKeys.length} keys to $outPath');
  } else {
    for (final key in generatedKeys) {
      stdout.writeln(key);
    }
  }

  if (ledgerPath.isNotEmpty && ledgerPath.toLowerCase() != 'none') {
    final ledgerFile = File(ledgerPath);
    final exists = await ledgerFile.exists();
    await ledgerFile.parent.create(recursive: true);
    final buffer = StringBuffer();
    if (!exists) {
      buffer.writeln('issuedAt,id,tier,days,expiresAt,note,key');
    }
    for (final row in ledgerRows) {
      buffer.writeln(row);
    }
    await ledgerFile.writeAsString(buffer.toString(), mode: FileMode.append);
    if (outPath != null && outPath.isNotEmpty) {
      stdout.writeln('Appended ${ledgerRows.length} rows to ledger $ledgerPath');
    }
  }
}

String _csvCell(String value) {
  if (value.contains(',') || value.contains('"') || value.contains('\n')) {
    return '"${value.replaceAll('"', '""')}"';
  }
  return value;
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
