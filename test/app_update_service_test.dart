import 'dart:convert';

import 'package:aix_player/core/config/app_update_service.dart';
import 'package:aix_player/core/config/app_version_service.dart';
import 'package:aix_player/features/settings/widgets/app_update_dialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  const currentInfo = AppVersionInfo(
    version: '0.2.18',
    buildNumber: '22',
    platformLabel: 'Android',
    osVersion: 'Android 16',
    buildMode: 'Release',
  );

  group('parsePlatformReleaseTag', () {
    test('parses <os>-v-<YYMMDD>-<N> tags', () {
      final parsed = parsePlatformReleaseTag('android-v-261226-2');
      expect(parsed, isNotNull);
      expect(parsed!.platform, 'android');
      expect(parsed.dateCode, 261226);
      expect(parsed.sequence, 2);

      expect(parsePlatformReleaseTag('v0.2.18'), isNull);
      expect(parsePlatformReleaseTag('android-v-261226-0'), isNull);
    });
  });

  group('isRemoteVersionNewer', () {
    test('detects newer semver tags with or without v prefix', () {
      expect(
        isRemoteVersionNewer(currentVersion: '0.2.18', remoteTag: 'v0.2.19', currentReleaseTag: ''),
        isTrue,
      );
      expect(
        isRemoteVersionNewer(currentVersion: '0.2.18', remoteTag: '0.3.0', currentReleaseTag: ''),
        isTrue,
      );
      expect(
        isRemoteVersionNewer(currentVersion: '0.2.18', remoteTag: 'v0.2.18', currentReleaseTag: ''),
        isFalse,
      );
      expect(
        isRemoteVersionNewer(currentVersion: '0.2.18', remoteTag: 'v0.2.17', currentReleaseTag: ''),
        isFalse,
      );
    });

    test('compares android-v-<YYMMDD>-<N> tags chronologically', () {
      expect(
        isRemoteVersionNewer(
          currentVersion: '0.2.18',
          currentReleaseTag: 'android-v-261226-1',
          remoteTag: 'android-v-261226-2',
        ),
        isTrue,
      );
      expect(
        isRemoteVersionNewer(
          currentVersion: '0.2.18',
          currentReleaseTag: 'android-v-261226-3',
          remoteTag: 'android-v-261227-1',
        ),
        isTrue,
      );
      expect(
        isRemoteVersionNewer(
          currentVersion: '0.2.18',
          currentReleaseTag: 'android-v-261226-2',
          remoteTag: 'android-v-261226-2',
        ),
        isFalse,
      );
      expect(
        isRemoteVersionNewer(
          currentVersion: '0.2.18',
          currentReleaseTag: 'android-v-261227-1',
          remoteTag: 'android-v-261226-5',
        ),
        isFalse,
      );
    });

    test('ignores tags from other platforms', () {
      expect(
        isRemoteVersionNewer(
          currentVersion: '0.2.18',
          currentReleaseTag: 'android-v-261226-1',
          remoteTag: 'ios-v-261227-1',
        ),
        isFalse,
      );
    });

    test('treats android-v-... as newer for legacy semver builds without RELEASE_TAG', () {
      expect(
        isRemoteVersionNewer(
          currentVersion: '0.2.18',
          currentReleaseTag: '',
          remoteTag: 'android-v-261226-1',
        ),
        isTrue,
      );
    });
  });

  group('shouldRunAutoUpdateCheck', () {
    test('enforces 24h cooldown between auto checks', () {
      final now = DateTime.utc(2026, 12, 26, 12, 0);
      expect(shouldRunAutoUpdateCheck(lastCheckAtMs: 0, now: now), isTrue);
      final twelveHoursAgo = now.subtract(const Duration(hours: 12)).millisecondsSinceEpoch;
      expect(shouldRunAutoUpdateCheck(lastCheckAtMs: twelveHoursAgo, now: now), isFalse);
      final twentyFiveHoursAgo = now.subtract(const Duration(hours: 25)).millisecondsSinceEpoch;
      expect(shouldRunAutoUpdateCheck(lastCheckAtMs: twentyFiveHoursAgo, now: now), isTrue);
    });
  });

  group('checkForAppUpdate', () {
    test('selects newest android release from releases list and ignores iOS', () async {
      final client = MockClient((_) async {
        final body = jsonEncode([
          {
            'tag_name': 'ios-v-261227-1',
            'html_url': 'https://github.com/youppos/AIxPlayer/releases/tag/ios-v-261227-1',
            'body': 'iOS 发布',
            'draft': false,
            'prerelease': false,
            'assets': [
              {
                'name': 'AIxPlayer-ios-v-261227-1.ipa',
                'browser_download_url': 'https://example.com/app.ipa',
                'size': 25 * 1024 * 1024,
              },
            ],
          },
          {
            'tag_name': 'android-v-261226-2',
            'html_url': 'https://github.com/youppos/AIxPlayer/releases/tag/android-v-261226-2',
            'body': '新增检查更新功能',
            'draft': false,
            'prerelease': false,
            'assets': [
              {
                'name': 'AIxPlayer-android-v-261226-2-arm64-v8a.apk',
                'browser_download_url': 'https://example.com/arm64.apk',
                'size': 42 * 1024 * 1024,
              },
            ],
          },
          {
            'tag_name': 'android-v-261226-1',
            'html_url': 'https://github.com/youppos/AIxPlayer/releases/tag/android-v-261226-1',
            'body': '旧版',
            'draft': false,
            'prerelease': false,
            'assets': [],
          },
        ]);
        return http.Response.bytes(utf8.encode(body), 200);
      });

      final result = await checkForAppUpdate(
        currentInfo: currentInfo,
        currentReleaseTag: 'android-v-261226-1',
        client: client,
      );

      expect(result.status, AppUpdateCheckStatus.updateAvailable);
      expect(result.update?.tagName, 'android-v-261226-2');
      expect(result.update?.preferredDownloadUrl, 'https://example.com/arm64.apk');
      expect(result.update?.formattedSize, '42.0 MB');
      expect(result.update?.releaseNotes, '新增检查更新功能');
    });

    test('returns upToDate when installed tag matches newest android release', () async {
      final client = MockClient((_) async {
        return http.Response(
          jsonEncode([
            {
              'tag_name': 'android-v-261226-2',
              'html_url': 'https://github.com/youppos/AIxPlayer/releases/tag/android-v-261226-2',
              'assets': [],
            },
          ]),
          200,
        );
      });

      final result = await checkForAppUpdate(
        currentInfo: currentInfo,
        currentReleaseTag: 'android-v-261226-2',
        client: client,
      );

      expect(result.status, AppUpdateCheckStatus.upToDate);
    });

    test('returns failed without throwing on timeout', () async {
      final client = MockClient((_) async {
        await Future<void>.delayed(const Duration(milliseconds: 200));
        return http.Response('[]', 200);
      });

      final result = await checkForAppUpdate(
        currentInfo: currentInfo,
        client: client,
        timeout: const Duration(milliseconds: 20),
      );

      expect(result.status, AppUpdateCheckStatus.failed);
      expect(result.errorMessage, contains('超时'));
    });

    test('returns failed gracefully on rate limit', () async {
      final client = MockClient((_) async => http.Response('rate limit', 403));

      final result = await checkForAppUpdate(
        currentInfo: currentInfo,
        client: client,
      );

      expect(result.status, AppUpdateCheckStatus.failed);
      expect(result.errorMessage, contains('频繁'));
    });

    test('formatReleaseNotesForUser strips SHA-256, arm64, changelog, and markdown noise', () {
      const raw = '''
## AIxPlayer android-v-261229-1

### ✨ 新功能与优化
- **全新图标**：更新了 `AI+` 图标。
- **交互优化**：精简了 Pro 页面。

### 📥 安装包下载 (Android)
- **国内快速下载（蒲公英）**：https://www.pgyer.com/aixplayer
- **`AIxPlayer-android-v-261229-1-arm64-v8a.apk`**：适用于主流 64 位 Android 手机
- **SHA-256**：`2fc75eb50c167bfe415dc29d362fa366390c55ad7f09c45b1bd62987c9341f4e`

> 已使用官方 Release 签名证书签名，可直接覆盖安装升级。

**Full Changelog**: https://github.com/youppos/AIxPlayer/compare/a...b
''';
      final cleaned = formatReleaseNotesForUser(raw);
      expect(cleaned, contains('• 全新图标：更新了 AI+ 图标。'));
      expect(cleaned, contains('• 交互优化：精简了 Pro 页面。'));
      expect(cleaned, contains('可直接覆盖安装升级'));
      expect(cleaned, isNot(contains('SHA-256')));
      expect(cleaned, isNot(contains('arm64-v8a')));
      expect(cleaned, isNot(contains('Full Changelog')));
      expect(cleaned, isNot(contains('pgyer.com')));
      expect(cleaned, isNot(contains('##')));
      expect(cleaned, isNot(contains('**')));
    });
  });
}
