import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';

/// Runtime version and environment metadata read from the installed app bundle.
class AppVersionInfo {
  const AppVersionInfo({
    required this.version,
    required this.buildNumber,
    required this.platformLabel,
    required this.osVersion,
    required this.buildMode,
    this.deviceModel = '',
    this.abis = '',
  });

  final String version;
  final String buildNumber;
  final String platformLabel;
  final String osVersion;
  final String buildMode;
  final String deviceModel;
  final String abis;

  /// Human-friendly version string such as `v0.2.10 (Build 14)`.
  String get displayVersion {
    final trimmedVersion = version.trim();
    final trimmedBuild = buildNumber.trim();
    if (trimmedVersion.isEmpty) return '未知版本';
    final prefix = trimmedVersion.startsWith('v') ? trimmedVersion : 'v$trimmedVersion';
    return trimmedBuild.isEmpty ? prefix : '$prefix (Build $trimmedBuild)';
  }

  /// Concise single-line subtitle displayed in Settings.
  String get summarySubtitle => '$displayVersion · $platformLabel · $buildMode';

  /// Multi-line diagnostic snippet copied when the user taps the version row.
  String formatDiagnosticText({
    required String licenseLabel,
    AppLocalizations? l10n,
  }) {
    final osPart = osVersion.trim().isNotEmpty ? osVersion.trim() : platformLabel;
    final modelPart = deviceModel.trim();
    if (l10n == null || l10n.isChinese) {
      return [
        'AIxPlayer $displayVersion',
        if (modelPart.isNotEmpty) '设备：$modelPart',
        '平台：$osPart',
        '构建：$buildMode',
        '授权：$licenseLabel',
      ].join('\n');
    }
    return [
      'AIxPlayer $displayVersion',
      if (modelPart.isNotEmpty) 'Device: $modelPart',
      'Platform: $osPart',
      'Build: $buildMode',
      'License: $licenseLabel',
    ].join('\n');
  }
}

const MethodChannel _kAppVersionChannel =
    MethodChannel('dev.aixplayer.app/local_media');

String _resolveBuildModeLabel() {
  if (kReleaseMode) return 'Release';
  if (kProfileMode) return 'Profile';
  return 'Debug';
}

String _resolvePlatformLabel() {
  if (kIsWeb) return 'Web';
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      return 'Android';
    case TargetPlatform.iOS:
      return 'iOS';
    case TargetPlatform.macOS:
      return 'macOS';
    case TargetPlatform.windows:
      return 'Windows';
    case TargetPlatform.linux:
      return 'Linux';
    case TargetPlatform.fuchsia:
      return 'Fuchsia';
  }
}

/// Fetches the installed package version from the native Android/iOS host via
/// the existing `dev.aixplayer.app/local_media` method channel.
///
/// Falls back gracefully when running on Web, Desktop, or widget tests without
/// a registered platform handler.
Future<AppVersionInfo> loadAppVersionInfo({
  MethodChannel channel = _kAppVersionChannel,
}) async {
  final platformLabel = _resolvePlatformLabel();
  final buildMode = _resolveBuildModeLabel();

  if (kIsWeb) {
    return AppVersionInfo(
      version: '',
      buildNumber: '',
      platformLabel: platformLabel,
      osVersion: platformLabel,
      buildMode: buildMode,
    );
  }

  try {
    final raw = await channel.invokeMapMethod<String, dynamic>('getAppVersion');
    if (raw != null) {
      final version = raw['version']?.toString().trim() ?? '';
      final buildNumber = raw['buildNumber']?.toString().trim() ?? '';
      final osVersion = raw['osVersion']?.toString().trim() ?? platformLabel;
      final deviceModel = raw['deviceModel']?.toString().trim() ?? '';
      final abis = raw['abis']?.toString().trim() ?? '';
      return AppVersionInfo(
        version: version,
        buildNumber: buildNumber,
        platformLabel: platformLabel,
        osVersion: osVersion,
        buildMode: buildMode,
        deviceModel: deviceModel,
        abis: abis,
      );
    }
  } on MissingPluginException {
    // Expected on platforms or tests that do not register the native handler.
  } on PlatformException {
    // Ignore transient native read failures and show graceful fallback.
  }

  return AppVersionInfo(
    version: '',
    buildNumber: '',
    platformLabel: platformLabel,
    osVersion: platformLabel,
    buildMode: buildMode,
  );
}

final appVersionInfoProvider = FutureProvider<AppVersionInfo>((ref) {
  return loadAppVersionInfo();
});
