import 'dart:async';
import 'dart:convert';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../l10n/app_localizations.dart';
import 'app_version_service.dart';

/// Official GitHub repository metadata used for update checks.
///
/// Uses the releases list endpoint instead of `/releases/latest` so Android
/// update checks ignore releases for other platforms (such as `ios-v-...`).
const String kGithubReleasesApiUrl =
    'https://api.github.com/repos/youppos/AIxPlayer/releases?per_page=20';
const String kGithubReleasesPageUrl =
    'https://github.com/youppos/AIxPlayer/releases';

/// Fixed domestic download page hosted on PGYER (synced automatically by CI).
const String kPgyerDownloadPageUrl = 'https://www.pgyer.com/aixplayer';

/// Release tag baked into CI builds via `--dart-define=RELEASE_TAG=<tag>`.
/// Empty for local builds or legacy releases built before tag embedding.
const String kBuiltReleaseTag = String.fromEnvironment('RELEASE_TAG');

/// Default cooldown between automatic background update checks.
const Duration kAutoUpdateCheckInterval = Duration(hours: 24);

/// Default network timeout for update check requests.
const Duration kUpdateCheckTimeout = Duration(seconds: 8);

const MethodChannel _kExternalUrlChannel =
    MethodChannel('dev.aixplayer.app/local_media');

/// Metadata describing an available newer release.
class AppUpdateInfo {
  const AppUpdateInfo({
    required this.tagName,
    required this.releaseNotes,
    required this.htmlUrl,
    this.apkUrl,
    this.apkSizeBytes,
  });

  final String tagName;
  final String releaseNotes;
  final String htmlUrl;
  final String? apkUrl;
  final int? apkSizeBytes;

  /// Preferred browser download link: direct arm64 APK if present, else page.
  String get preferredDownloadUrl {
    final direct = apkUrl?.trim();
    if (direct != null && direct.isNotEmpty) return direct;
    return htmlUrl.trim().isNotEmpty ? htmlUrl.trim() : kGithubReleasesPageUrl;
  }

  /// Concise human-readable APK size (e.g. `42.5 MB`), or empty if unknown.
  String get formattedSize {
    final bytes = apkSizeBytes;
    if (bytes == null || bytes <= 0) return '';
    final mb = bytes / (1024 * 1024);
    return '${mb.toStringAsFixed(1)} MB';
  }
}

enum AppUpdateCheckStatus {
  updateAvailable,
  upToDate,
  failed,
}

/// Outcome returned by [checkForAppUpdate]. Never throws on network failures.
class AppUpdateCheckResult {
  const AppUpdateCheckResult._({
    required this.status,
    this.update,
    this.errorMessage,
  });

  const AppUpdateCheckResult.updateAvailable(AppUpdateInfo info)
      : this._(status: AppUpdateCheckStatus.updateAvailable, update: info);

  const AppUpdateCheckResult.upToDate()
      : this._(status: AppUpdateCheckStatus.upToDate);

  const AppUpdateCheckResult.failed(String message)
      : this._(status: AppUpdateCheckStatus.failed, errorMessage: message);

  final AppUpdateCheckStatus status;
  final AppUpdateInfo? update;
  final String? errorMessage;
}

/// Parsed representation of the unified platform tag format
/// `<os>-v-<YYMMDD>-<sequence>` (e.g. `android-v-261226-1`).
class PlatformReleaseTag {
  const PlatformReleaseTag({
    required this.platform,
    required this.dateCode,
    required this.sequence,
  });

  final String platform;
  final int dateCode;
  final int sequence;

  /// Compares two tags chronologically (`dateCode`, then `sequence`).
  int compareOrder(PlatformReleaseTag other) {
    final dateCmp = dateCode.compareTo(other.dateCode);
    if (dateCmp != 0) return dateCmp;
    return sequence.compareTo(other.sequence);
  }
}

final RegExp _platformTagRegex = RegExp(
  r'^([a-z0-9_]+)-v-(\d{6})-(\d+)$',
  caseSensitive: false,
);

/// Parses `<os>-v-<YYMMDD>-<N>` tags. Returns `null` if [raw] does not match.
PlatformReleaseTag? parsePlatformReleaseTag(String raw) {
  final match = _platformTagRegex.firstMatch(raw.trim());
  if (match == null) return null;
  final platform = match.group(1)!.toLowerCase();
  final dateCode = int.tryParse(match.group(2)!);
  final sequence = int.tryParse(match.group(3)!);
  if (dateCode == null || sequence == null || sequence <= 0) return null;
  return PlatformReleaseTag(
    platform: platform,
    dateCode: dateCode,
    sequence: sequence,
  );
}

/// Returns `true` when enough time has elapsed since the last automatic check.
bool shouldRunAutoUpdateCheck({
  required int lastCheckAtMs,
  required DateTime now,
  Duration interval = kAutoUpdateCheckInterval,
}) {
  if (lastCheckAtMs <= 0) return true;
  final elapsedMs = now.millisecondsSinceEpoch - lastCheckAtMs;
  if (elapsedMs < 0) return true;
  return elapsedMs >= interval.inMilliseconds;
}

/// Parses a standard semantic version like `0.2.18`, `v0.2.19`, or `0.2.19+23`.
/// Returns `null` for non-semver tags (such as `android-v-261226-1`).
List<int>? parseSemverParts(String raw) {
  var cleaned = raw.trim();
  if (cleaned.isEmpty) return null;
  if (cleaned.startsWith('v') || cleaned.startsWith('V')) {
    cleaned = cleaned.substring(1);
  }
  final plusIdx = cleaned.indexOf('+');
  if (plusIdx >= 0) cleaned = cleaned.substring(0, plusIdx);
  final dashIdx = cleaned.indexOf('-');
  if (dashIdx >= 0) cleaned = cleaned.substring(0, dashIdx);

  final segments = cleaned.split('.');
  if (segments.length < 2 || segments.length > 4) return null;
  final parsed = <int>[];
  for (final seg in segments) {
    final value = int.tryParse(seg);
    if (value == null || value < 0) return null;
    parsed.add(value);
  }
  while (parsed.length < 3) {
    parsed.add(0);
  }
  return parsed;
}

/// Compares [remoteTag] against the installed build.
///
/// Supports both:
/// - Unified platform tags (`android-v-261226-1` vs `android-v-261226-2`)
/// - Legacy semantic version tags (`v0.2.19` vs `0.2.18`)
///
/// If the installed app has no embedded platform tag (`currentReleaseTag` is
/// empty, e.g. legacy `0.2.18+22`) and [remoteTag] is a matching platform tag
/// like `android-v-261226-1`, returns `true` so existing users can upgrade.
bool isRemoteVersionNewer({
  required String currentVersion,
  required String remoteTag,
  String currentReleaseTag = kBuiltReleaseTag,
  String targetPlatform = 'android',
}) {
  final currentPlatformTag = parsePlatformReleaseTag(currentReleaseTag);
  final remotePlatformTag = parsePlatformReleaseTag(remoteTag);

  if (remotePlatformTag != null) {
    if (remotePlatformTag.platform != targetPlatform.toLowerCase()) {
      return false;
    }
    if (currentPlatformTag != null &&
        currentPlatformTag.platform == targetPlatform.toLowerCase()) {
      return remotePlatformTag.compareOrder(currentPlatformTag) > 0;
    }
    // Legacy semver build (no embedded RELEASE_TAG) -> treat platform tag as newer.
    return currentVersion.trim().isNotEmpty;
  }

  final currentParts = parseSemverParts(currentVersion);
  final remoteParts = parseSemverParts(remoteTag);
  if (currentParts == null || remoteParts == null) return false;

  final maxLen = currentParts.length > remoteParts.length
      ? currentParts.length
      : remoteParts.length;
  for (var i = 0; i < maxLen; i++) {
    final cur = i < currentParts.length ? currentParts[i] : 0;
    final rem = i < remoteParts.length ? remoteParts[i] : 0;
    if (rem > cur) return true;
    if (rem < cur) return false;
  }
  return false;
}

/// Checks whether a GitHub release JSON object applies to [targetPlatform].
bool _isReleaseForPlatform(Map<String, dynamic> release, String targetPlatform) {
  if (release['draft'] == true || release['prerelease'] == true) return false;
  final tagName = (release['tag_name'] ?? '').toString().trim();
  if (tagName.isEmpty) return false;

  final parsedPlatform = parsePlatformReleaseTag(tagName);
  if (parsedPlatform != null) {
    return parsedPlatform.platform == targetPlatform.toLowerCase();
  }

  // Legacy semver tag (e.g. `v0.2.18`): match Android only if it has an APK
  // asset or no other platform prefix.
  if (parseSemverParts(tagName) == null) return false;
  if (targetPlatform.toLowerCase() == 'android') {
    final assets = release['assets'];
    if (assets is List) {
      return assets.any(
        (a) =>
            a is Map &&
            (a['name'] ?? '').toString().toLowerCase().endsWith('.apk'),
      );
    }
  }
  return false;
}

/// Picks the newest matching release from a GitHub releases JSON list (or a
/// single release JSON object for backwards compatibility).
Map<String, dynamic>? _selectLatestRelease(
  Object? decoded,
  String targetPlatform,
) {
  if (decoded is Map<String, dynamic>) {
    return _isReleaseForPlatform(decoded, targetPlatform) ? decoded : null;
  }
  if (decoded is! List) return null;

  final candidates = <Map<String, dynamic>>[];
  for (final item in decoded) {
    if (item is Map<String, dynamic> &&
        _isReleaseForPlatform(item, targetPlatform)) {
      candidates.add(item);
    }
  }
  if (candidates.isEmpty) return null;

  candidates.sort((a, b) {
    final tagA = (a['tag_name'] ?? '').toString().trim();
    final tagB = (b['tag_name'] ?? '').toString().trim();
    final pA = parsePlatformReleaseTag(tagA);
    final pB = parsePlatformReleaseTag(tagB);
    if (pA != null && pB != null) {
      return pB.compareOrder(pA);
    }
    if (pA != null) return -1;
    if (pB != null) return 1;
    if (isRemoteVersionNewer(currentVersion: tagA, remoteTag: tagB)) return 1;
    if (isRemoteVersionNewer(currentVersion: tagB, remoteTag: tagA)) return -1;
    return 0;
  });

  return candidates.first;
}

/// Checks GitHub Releases for a newer version of AIxPlayer.
///
/// Always catches timeouts, connectivity issues, rate limits, and JSON errors,
/// returning [AppUpdateCheckResult.failed] instead of throwing.
Future<AppUpdateCheckResult> checkForAppUpdate({
  required AppVersionInfo currentInfo,
  http.Client? client,
  String apiUrl = kGithubReleasesApiUrl,
  Duration timeout = kUpdateCheckTimeout,
  String currentReleaseTag = kBuiltReleaseTag,
  String targetPlatform = 'android',
  AppLocalizations? l10n,
}) async {
  final effectiveL10n = l10n ?? AppLocalizations(const Locale('zh', 'CN'));
  final s = effectiveL10n.s;
  final ownedClient = client == null;
  final httpClient = client ?? http.Client();
  try {
    final response = await httpClient
        .get(
          Uri.parse(apiUrl),
          headers: const {
            'Accept': 'application/vnd.github+json',
            'User-Agent': 'AIxPlayer-UpdateChecker',
          },
        )
        .timeout(timeout);

    if (response.statusCode == 403 || response.statusCode == 429) {
      return AppUpdateCheckResult.failed(s.updateErrRateLimited);
    }
    if (response.statusCode != 200) {
      return AppUpdateCheckResult.failed(
        s.updateErrHttp('${response.statusCode}'),
      );
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    final latest = _selectLatestRelease(decoded, targetPlatform);
    if (latest == null) {
      return const AppUpdateCheckResult.upToDate();
    }

    final tagName = (latest['tag_name'] ?? '').toString().trim();
    if (tagName.isEmpty) {
      return AppUpdateCheckResult.failed(s.updateErrNoVersion);
    }

    if (currentInfo.version.trim().isEmpty &&
        currentReleaseTag.trim().isEmpty) {
      return const AppUpdateCheckResult.upToDate();
    }

    if (!isRemoteVersionNewer(
      currentVersion: currentInfo.version,
      remoteTag: tagName,
      currentReleaseTag: currentReleaseTag,
      targetPlatform: targetPlatform,
    )) {
      return const AppUpdateCheckResult.upToDate();
    }

    final htmlUrl = (latest['html_url'] ?? kGithubReleasesPageUrl)
        .toString()
        .trim();
    final body = (latest['body'] ?? '').toString().trim();

    String? apkUrl;
    int? apkSizeBytes;
    final assets = latest['assets'];
    if (assets is List) {
      for (final asset in assets) {
        if (asset is! Map) continue;
        final name = (asset['name'] ?? '').toString().toLowerCase();
        if (name.endsWith('.apk')) {
          final url = (asset['browser_download_url'] ?? '').toString().trim();
          if (url.isNotEmpty) {
            apkUrl = url;
            final rawSize = asset['size'];
            if (rawSize is num) apkSizeBytes = rawSize.toInt();
            // Prefer arm64-v8a asset if multiple APKs exist.
            if (name.contains('arm64')) break;
          }
        }
      }
    }

    return AppUpdateCheckResult.updateAvailable(
      AppUpdateInfo(
        tagName: tagName,
        releaseNotes: body,
        htmlUrl: htmlUrl,
        apkUrl: apkUrl,
        apkSizeBytes: apkSizeBytes,
      ),
    );
  } on TimeoutException {
    return AppUpdateCheckResult.failed(s.updateErrTimeout);
  } on FormatException {
    return AppUpdateCheckResult.failed(s.updateErrParse);
  } catch (err) {
    debugPrint('[AppUpdate] check failed: $err');
    return AppUpdateCheckResult.failed(s.updateErrNetwork);
  } finally {
    if (ownedClient) httpClient.close();
  }
}

/// Attempts to open an external http(s) URL in the system browser via the
/// native Android bridge. Returns `false` if unsupported or failed.
Future<bool> openExternalUpdateUrl(
  String url, {
  MethodChannel channel = _kExternalUrlChannel,
}) async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
    return false;
  }
  try {
    final opened = await channel.invokeMethod<bool>(
      'openExternalUrl',
      {'url': url},
    );
    return opened == true;
  } on MissingPluginException {
    return false;
  } on PlatformException {
    return false;
  }
}
