import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';

/// Embedded Ed25519 public key (base64) used to verify offline Pro license keys.
///
/// The matching private key lives ONLY on the developer's machine inside the
/// gitignored `.keys/` directory. Can be overridden at build time via
/// `--dart-define=PRO_LICENSE_PUBLIC_KEY=<base64>`.
const String kProLicensePublicKeyBase64 = String.fromEnvironment(
  'PRO_LICENSE_PUBLIC_KEY',
  defaultValue: 'bjywehsY3bHAMfQyGCbZHN7FnhYpTslW72mAF5A56Zc=',
);

/// Optional set of revoked license IDs (e.g., publicly leaked keys).
const Set<String> kRevokedLicenseIds = <String>{};

/// Parsed and verified payload of an offline Ed25519 Pro license key.
@immutable
class VerifiedProLicense {
  const VerifiedProLicense({
    required this.id,
    required this.tier,
    required this.expiresAtEpochSec,
    required this.rawKey,
  });

  final String id;
  final String tier;

  /// `0` means permanent / lifetime membership.
  final int expiresAtEpochSec;
  final String rawKey;

  bool get isLifetime => expiresAtEpochSec == 0;

  String get tierDisplayName => switch (tier.toLowerCase()) {
        'founder50' => '首发创世会员',
        'early100' => '创世早鸟会员',
        'early300' => '早鸟永久会员',
        'early500' => '抢先永久会员',
        _ => 'Pro 永久会员',
      };
}

/// Offline Ed25519 license key verifier.
///
/// Expected format: `AIX-<base64url(payloadJson)>.<base64url(signature64)>`
class ProLicenseVerifier {
  const ProLicenseVerifier._();

  static final Ed25519 _ed25519 = Ed25519();

  static Uint8List _decodeBase64UrlLoose(String raw) {
    final normalized = base64Url.normalize(raw.trim());
    return Uint8List.fromList(base64Url.decode(normalized));
  }

  /// Verifies [rawLicenseKey] completely offline against [publicKeyBase64].
  ///
  /// Returns a [VerifiedProLicense] when valid, non-revoked, and non-expired,
  /// or `null` otherwise.
  static Future<VerifiedProLicense?> verify(
    String rawLicenseKey, {
    String publicKeyBase64 = kProLicensePublicKeyBase64,
    Set<String> revokedIds = kRevokedLicenseIds,
    DateTime? now,
  }) async {
    final cleaned = rawLicenseKey.replaceAll(RegExp(r'\s+'), '');
    if (!cleaned.startsWith('AIX-')) return null;

    final body = cleaned.substring(4);
    final dotIdx = body.indexOf('.');
    if (dotIdx <= 0 || dotIdx >= body.length - 1) return null;
    final payloadB64 = body.substring(0, dotIdx);
    final sigB64 = body.substring(dotIdx + 1);

    try {
      final payloadBytes = _decodeBase64UrlLoose(payloadB64);
      final sigBytes = _decodeBase64UrlLoose(sigB64);
      if (sigBytes.length != 64) return null;

      final pubBytes = base64Decode(publicKeyBase64.trim());
      if (pubBytes.length != 32) return null;

      final publicKey = SimplePublicKey(pubBytes, type: KeyPairType.ed25519);
      final isValid = await _ed25519.verify(
        payloadBytes,
        signature: Signature(sigBytes, publicKey: publicKey),
      );
      if (!isValid) return null;

      final decoded = jsonDecode(utf8.decode(payloadBytes));
      if (decoded is! Map) return null;
      final id = (decoded['id'] ?? '').toString().trim();
      final tier = (decoded['tier'] ?? 'pro').toString().trim();
      final exp = (decoded['exp'] as num?)?.toInt() ?? 0;

      if (id.isEmpty) return null;
      if (revokedIds.contains(id)) return null;
      if (exp > 0) {
        final nowSec =
            (now ?? DateTime.now()).toUtc().millisecondsSinceEpoch ~/ 1000;
        if (nowSec > exp) return null;
      }

      return VerifiedProLicense(
        id: id,
        tier: tier,
        expiresAtEpochSec: exp,
        rawKey: cleaned,
      );
    } catch (_) {
      return null;
    }
  }
}
