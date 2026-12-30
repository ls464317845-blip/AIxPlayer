import 'package:aix_player/core/config/app_version_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('dev.aixplayer.app/local_media');

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('loadAppVersionInfo parses Android/iOS payload and formats diagnostics', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'getAppVersion');
      return <String, dynamic>{
        'version': '0.2.10',
        'buildNumber': '14',
        'osVersion': 'Android 16',
      };
    });

    final info = await loadAppVersionInfo(channel: channel);
    expect(info.displayVersion, 'v0.2.10 (Build 14)');
    expect(info.osVersion, 'Android 16');
    expect(info.summarySubtitle, contains('v0.2.10 (Build 14)'));

    final snippet = info.formatDiagnosticText(licenseLabel: '免费版');
    expect(snippet, contains('AIxPlayer v0.2.10 (Build 14)'));
    expect(snippet, contains('平台：Android 16'));
    expect(snippet, contains('构建：'));
    expect(snippet, contains('授权：免费版'));
  });

  test('loadAppVersionInfo falls back gracefully when channel is unavailable', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async => null);

    final info = await loadAppVersionInfo(channel: channel);
    expect(info.displayVersion, '未知版本');
  });

  test('displayVersion handles existing v prefix and empty build number', () {
    const info = AppVersionInfo(
      version: 'v1.0.0',
      buildNumber: '',
      platformLabel: 'iOS',
      osVersion: 'iOS 26.3.1',
      buildMode: 'Release',
    );
    expect(info.displayVersion, 'v1.0.0');
    expect(info.summarySubtitle, 'v1.0.0 · iOS · Release');
  });
}
