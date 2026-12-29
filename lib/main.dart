import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit/media_kit.dart';

import 'app.dart';
import 'core/diagnostics/app_debug_logger.dart';
import 'core/privacy/credential_vault.dart';
import 'core/privacy/privacy_guard.dart';
import 'core/providers/app_providers.dart';
import 'core/ui/animated_splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppDebugLogger.instance.install();
  runApp(const _BootstrapApp());
}

class _BootstrapApp extends StatefulWidget {
  const _BootstrapApp();

  @override
  State<_BootstrapApp> createState() => _BootstrapAppState();
}

class _BootstrapAppState extends State<_BootstrapApp> {
  final CredentialVault _vault = CredentialVault();
  AppPreferences? _initialPrefs;
  bool _fadeOutStarted = false;
  bool _splashRemoved = false;

  @override
  void initState() {
    super.initState();
    // Let the first splash frame paint cleanly before loading native libraries.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_initialize());
    });
  }

  Future<void> _initialize() async {
    final prefsFuture = loadPersistedAppPreferences(_vault);
    MediaKit.ensureInitialized();
    final prefs = await prefsFuture;
    unawaited(
      AppDebugLogger.instance.configure(
        enabled: prefs.debugLoggingEnabled,
        maxLines: prefs.debugLogMaxLines,
      ),
    );
    unawaited(PrivacyGuard().setSecureScreen(prefs.secureScreenEnabled));
    if (!mounted) return;
    setState(() => _initialPrefs = prefs);
    // Give AIxPlayerApp one frame to lay out beneath the splash before fading.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => _fadeOutStarted = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ready = _initialPrefs != null;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (ready)
            ProviderScope(
              overrides: [
                credentialVaultProvider.overrideWithValue(_vault),
                initialAppPreferencesProvider.overrideWithValue(_initialPrefs!),
              ],
              child: const AIxPlayerApp(),
            ),
          if (!_splashRemoved)
            IgnorePointer(
              ignoring: _fadeOutStarted,
              child: AnimatedOpacity(
                opacity: _fadeOutStarted ? 0.0 : 1.0,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                onEnd: () {
                  if (_fadeOutStarted && mounted) {
                    setState(() => _splashRemoved = true);
                  }
                },
                child: AnimatedSplashScreen(exiting: ready),
              ),
            ),
        ],
      ),
    );
  }
}
