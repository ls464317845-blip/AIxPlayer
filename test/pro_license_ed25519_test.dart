import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/config/pro_license.dart';

Future<String> _signLicense({
  required Ed25519 ed,
  required SimpleKeyPair keyPair,
  required String id,
  required String tier,
  int exp = 0,
}) async {
  final payloadBytes = utf8.encode(
    jsonEncode({'id': id, 'tier': tier, 'exp': exp}),
  );
  final sig = await ed.sign(payloadBytes, keyPair: keyPair);
  final pB64 = base64UrlEncode(payloadBytes).replaceAll('=', '');
  final sB64 = base64UrlEncode(sig.bytes).replaceAll('=', '');
  return 'AIX-$pB64.$sB64';
}

void main() {
  group('ProLicenseVerifier (offline Ed25519)', () {
    test('verifies valid lifetime license, rejects tampered/wrong-key/revoked/expired keys', () async {
      final ed = Ed25519();
      final keyPair = await ed.newKeyPair();
      final pubKey = await keyPair.extractPublicKey();
      final pubB64 = base64Encode(pubKey.bytes);

      final otherKeyPair = await ed.newKeyPair();
      final otherPub = await otherKeyPair.extractPublicKey();
      final otherPubB64 = base64Encode(otherPub.bytes);

      // 1. Valid lifetime founder license (tolerates whitespace)
      final validKey = await _signLicense(
        ed: ed,
        keyPair: keyPair,
        id: 'F001',
        tier: 'founder50',
      );
      final verified = await ProLicenseVerifier.verify(
        '  $validKey\n',
        publicKeyBase64: pubB64,
      );
      expect(verified, isNotNull);
      expect(verified!.id, 'F001');
      expect(verified.tier, 'founder50');
      expect(verified.isLifetime, isTrue);
      expect(verified.tierDisplayName, '首发创世会员');

      // 2. Wrong public key fails
      final wrongKeyRes = await ProLicenseVerifier.verify(
        validKey,
        publicKeyBase64: otherPubB64,
      );
      expect(wrongKeyRes, isNull);

      // 3. Tampered payload fails
      final parts = validKey.split('.');
      final fakePayload = base64UrlEncode(
        utf8.encode(jsonEncode({'id': 'F999', 'tier': 'founder50', 'exp': 0})),
      ).replaceAll('=', '');
      final tamperedRes = await ProLicenseVerifier.verify(
        'AIX-$fakePayload.${parts[1]}',
        publicKeyBase64: pubB64,
      );
      expect(tamperedRes, isNull);

      // 4. Revoked license ID fails
      final revokedRes = await ProLicenseVerifier.verify(
        validKey,
        publicKeyBase64: pubB64,
        revokedIds: const {'F001'},
      );
      expect(revokedRes, isNull);

      // 5. Expired license fails
      final expiredKey = await _signLicense(
        ed: ed,
        keyPair: keyPair,
        id: 'T001',
        tier: 'pro',
        exp: 1700000000,
      );
      final expiredRes = await ProLicenseVerifier.verify(
        expiredKey,
        publicKeyBase64: pubB64,
        now: DateTime.fromMillisecondsSinceEpoch(1700000100 * 1000, isUtc: true),
      );
      expect(expiredRes, isNull);
    });
  });
}
