import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit/media_kit.dart';

import 'app.dart';
import 'core/privacy/credential_vault.dart';
import 'core/privacy/privacy_guard.dart';
import 'core/providers/app_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();

  final vault = CredentialVault();
  final initialPrefs = await loadPersistedAppPreferences(vault);
  unawaited(PrivacyGuard().setSecureScreen(initialPrefs.secureScreenEnabled));

  runApp(
    ProviderScope(
      overrides: [
        credentialVaultProvider.overrideWithValue(vault),
        initialAppPreferencesProvider.overrideWithValue(initialPrefs),
      ],
      child: const AIxPlayerApp(),
    ),
  );
}
