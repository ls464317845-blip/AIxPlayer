import 'dart:ui';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

/// Top-level privacy wrapper that:
/// 1. Covers the screen with a dark Gaussian blur curtain whenever the app
///    moves to `inactive`, `hidden`, or `paused` lifecycle states.
/// 2. Notifies [onBackgrounded] so active video playback pauses immediately.
/// 3. Shows a PIN / biometric unlock screen when [appLockEnabled] is active.
class PrivacyCurtainWrapper extends StatefulWidget {
  const PrivacyCurtainWrapper({
    super.key,
    required this.child,
    this.curtainEnabled = true,
    this.appLockEnabled = false,
    this.onBackgrounded,
    this.onVerifyPin,
    this.onRequestBiometric,
  });

  final Widget child;
  final bool curtainEnabled;
  final bool appLockEnabled;
  final VoidCallback? onBackgrounded;
  final Future<bool> Function(String pin)? onVerifyPin;
  final Future<bool> Function()? onRequestBiometric;

  @override
  State<PrivacyCurtainWrapper> createState() => _PrivacyCurtainWrapperState();
}

class _PrivacyCurtainWrapperState extends State<PrivacyCurtainWrapper>
    with WidgetsBindingObserver {
  bool _showCurtain = false;
  bool _locked = false;
  final TextEditingController _pinController = TextEditingController();
  String? _pinError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _locked = widget.appLockEnabled;
  }

  @override
  void didUpdateWidget(covariant PrivacyCurtainWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.appLockEnabled && _locked) {
      setState(() => _locked = false);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pinController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final isBackground = state == AppLifecycleState.inactive ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused;

    if (isBackground) {
      widget.onBackgrounded?.call();
      if (widget.curtainEnabled || widget.appLockEnabled) {
        setState(() {
          if (widget.curtainEnabled) _showCurtain = true;
          if (widget.appLockEnabled) _locked = true;
        });
      }
    } else if (state == AppLifecycleState.resumed) {
      if (_showCurtain) {
        setState(() => _showCurtain = false);
      }
    }
  }

  Future<void> _submitPin() async {
    final pin = _pinController.text.trim();
    final verifier = widget.onVerifyPin;
    final ok = verifier == null ? true : await verifier(pin);
    if (!mounted) return;
    if (ok) {
      _pinController.clear();
      setState(() {
        _locked = false;
        _pinError = null;
      });
    } else {
      setState(() => _pinError = AppLocalizations.of(context).s.privacyPinWrong);
    }
  }

  Future<void> _tryBiometric() async {
    final handler = widget.onRequestBiometric;
    if (handler == null) return;
    final ok = await handler();
    if (!mounted) return;
    if (ok) {
      setState(() {
        _locked = false;
        _pinError = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppLocalizations.of(context).s;
    return Stack(
      children: [
        widget.child,
        if (_showCurtain)
          Positioned.fill(
            key: const Key('privacy_curtain_overlay'),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
              child: Container(
                color: Colors.black.withValues(alpha: 0.92),
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.lock_outline, size: 56, color: Colors.white70),
                    const SizedBox(height: 12),
                    Text(
                      s.privacyCurtainTitle,
                      style: const TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (!_showCurtain && _locked)
          Positioned.fill(
            key: const Key('privacy_lock_overlay'),
            child: Material(
              color: Colors.black.withValues(alpha: 0.96),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.shield_outlined, size: 52),
                        const SizedBox(height: 12),
                        Text(
                          s.privacyLockTitle,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _pinController,
                          obscureText: true,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          decoration: InputDecoration(
                            labelText: s.privacyPinHint,
                            errorText: _pinError,
                            border: const OutlineInputBorder(),
                          ),
                          onSubmitted: (_) => _submitPin(),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FilledButton(
                              onPressed: _submitPin,
                              child: Text(s.privacyUnlockBtn),
                            ),
                            if (widget.onRequestBiometric != null) ...[
                              const SizedBox(width: 12),
                              OutlinedButton.icon(
                                onPressed: _tryBiometric,
                                icon: const Icon(Icons.fingerprint),
                                label: Text(s.privacyBiometricBtn),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
