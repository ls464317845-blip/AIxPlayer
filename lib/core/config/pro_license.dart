import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';

import '../l10n/app_localizations.dart';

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

/// Pure clock-rollback protection helper for time-limited (`exp > 0`) offline
/// licenses. Lifetime (`exp == 0`) licenses are never affected.
class ProLicenseClockGuard {
  const ProLicenseClockGuard._();

  /// 5-minute tolerance to avoid false positives from NTP clock adjustments.
  static const int kClockRollbackToleranceSec = 300;

  /// Returns `true` when [nowSec] moved backwards more than
  /// [kClockRollbackToleranceSec] relative to [highWaterSec].
  static bool isClockRolledBack({
    required int nowSec,
    required int highWaterSec,
  }) {
    if (highWaterSec <= 0) return false;
    return nowSec < highWaterSec - kClockRollbackToleranceSec;
  }

  /// Returns the updated high-water timestamp when [nowSec] advances beyond
  /// [currentHighWaterSec] by more than [kClockRollbackToleranceSec].
  static int nextHighWaterSec({
    required int nowSec,
    required int currentHighWaterSec,
  }) {
    if (nowSec > currentHighWaterSec + kClockRollbackToleranceSec) {
      return nowSec;
    }
    return currentHighWaterSec;
  }
}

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

  /// Returns `true` when this license is time-limited and has expired at [now].
  bool isExpiredAt(DateTime now) {
    if (isLifetime) return false;
    final nowSec = now.toUtc().millisecondsSinceEpoch ~/ 1000;
    return nowSec > expiresAtEpochSec;
  }

  /// Remaining whole days (rounded up) at [now], or `null` for lifetime keys.
  int? remainingDaysAt(DateTime now) {
    if (isLifetime) return null;
    final nowSec = now.toUtc().millisecondsSinceEpoch ~/ 1000;
    final diffSec = expiresAtEpochSec - nowSec;
    if (diffSec <= 0) return 0;
    return (diffSec + 86399) ~/ 86400;
  }

  /// Formats the expiry date in local calendar time as `YYYY-MM-DD`, or `null`
  /// for lifetime keys.
  String? formattedExpireDate() {
    if (isLifetime) return null;
    final dt = DateTime.fromMillisecondsSinceEpoch(
      expiresAtEpochSec * 1000,
      isUtc: true,
    ).toLocal();
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  String get tierDisplayName => switch (tier.toLowerCase()) {
        'year1' => '1 年会员',
        'year3' => '3 年会员',
        'year5' => '5 年会员',
        'lifetime' => 'Pro 永久会员',
        'founder50' => '首发创世会员',
        'early100' => '创世早鸟会员',
        'early300' => '早鸟永久会员',
        'early500' => '抢先永久会员',
        _ => 'Pro 永久会员',
      };

  String localizedTierDisplayName(AppLocalizations l10n) =>
      switch (tier.toLowerCase()) {
        'year1' => l10n.s.proTierYear1,
        'year3' => l10n.s.proTierYear3,
        'year5' => l10n.s.proTierYear5,
        'lifetime' => l10n.s.proTierDefault,
        'founder50' => l10n.s.proTierFounder50,
        'early100' => l10n.s.proTierEarly100,
        'early300' => l10n.s.proTierEarly300,
        'early500' => l10n.s.proTierEarly500,
        _ => l10n.s.proTierDefault,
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
