import 'package:aix_player/core/diagnostics/app_debug_logger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDebugLogger logger;

  setUp(() {
    logger = AppDebugLogger.instance;
    logger.resetForTesting();
  });

  tearDown(() {
    logger.resetForTesting();
  });

  test('sanitizeLogText redacts keys, tokens, headers, URL credentials, and optional paths', () {
    const raw =
        'key=AIX-1234-ABCD-EFGH Authorization: Bearer super.secret.token '
        'api_key=sk-123456 password="myPassword" '
        'smb://admin:p@ss@192.168.1.2/share '
        '/storage/emulated/0/Movies/private_clip.mp4 '
        r'C:\Videos\secret.mkv '
        'content://media/external/video/media/99';

    expect(sanitizeLogText('Authorization: Basic dXNlcjpwYXNz ok'), 'Authorization: Basic *** ok');
    final defaultSanitized = sanitizeLogText(raw);
    expect(defaultSanitized, contains('AIX-***'));
    expect(defaultSanitized, isNot(contains('AIX-1234')));
    expect(defaultSanitized, contains('Bearer ***'));
    expect(defaultSanitized, isNot(contains('super.secret.token')));
    expect(defaultSanitized, contains('api_key=***'));
    expect(defaultSanitized, isNot(contains('sk-123456')));
    expect(defaultSanitized, contains('password="***"'));
    expect(defaultSanitized, isNot(contains('myPassword')));
    expect(defaultSanitized, contains('smb://***:***@192.168.1.2/share'));
    expect(defaultSanitized, contains('private_clip.mp4'));

    final pathMasked = sanitizeLogText(raw, maskPaths: true);
    expect(pathMasked, isNot(contains('private_clip.mp4')));
    expect(pathMasked, contains('/.../<masked>.mp4'));
    expect(pathMasked, isNot(contains('secret.mkv')));
    expect(pathMasked, contains(r'C:\.../<masked>.mkv'));
    expect(pathMasked, contains('content://<masked>'));
  });

  test('classifyRawLog parses tags and infers severity levels', () {
    final perf = classifyRawLog('[PerfTrace] activate idx=2 in 18ms');
    expect(perf.level, DebugLogLevel.perf);
    expect(perf.tag, 'PerfTrace');

    final err = classifyRawLog('[FeedPage] retry open failed: timeout');
    expect(err.level, DebugLogLevel.error);
    expect(err.tag, 'FeedPage');

    final warn = classifyRawLog('[WebDAV] request timeout, retrying');
    expect(warn.level, DebugLogLevel.warn);
    expect(warn.tag, 'WebDAV');

    final info = classifyRawLog('[App] initialized cleanly');
    expect(info.level, DebugLogLevel.info);
    expect(info.tag, 'App');
  });

  test('disabled logger skips info/perf logs but keeps bounded recent errors', () {
    logger.install();
    debugPrint('[PerfTrace] ignored while disabled');
    debugPrint('[App] ordinary info');
    expect(logger.entryCount, 0);

    for (var i = 0; i < AppDebugLogger.disabledErrorRingSize + 15; i++) {
      logger.logError('boom #$i', tag: 'Crash');
    }
    expect(logger.entryCount, AppDebugLogger.disabledErrorRingSize);
    expect(logger.entries.first.message, 'boom #15');
    expect(logger.entries.last.message, 'boom #114');
  });

  test('enabled logger captures debugPrint and enforces maxLines ring buffer', () async {
    logger.install();
    await logger.configure(enabled: true, maxLines: 100, loadExisting: false);

    for (var i = 0; i < 120; i++) {
      debugPrint('[PerfTrace] step #$i');
    }
    expect(logger.entryCount, 100);
    expect(logger.entries.first.message, contains('#20'));
    expect(logger.entries.last.message, contains('#119'));
  });

  test('parseFormattedLogLine round-trips formatted entries', () {
    final entry = DebugLogEntry(
      timestamp: DateTime(2026, 12, 29, 13, 5, 6, 789),
      level: DebugLogLevel.perf,
      tag: 'PerfTrace',
      message: 'activate idx=1 preloaded=true in 42ms',
    );
    final line = entry.toFormattedLine();
    final parsed = parseFormattedLogLine(line);
    expect(parsed, isNotNull);
    expect(parsed!.level, DebugLogLevel.perf);
    expect(parsed.tag, 'PerfTrace');
    expect(parsed.message, entry.message);
    expect(parsed.formattedTimestamp, entry.formattedTimestamp);
  });

  test('exportText and buildFeedbackTemplate include device info and redaction', () async {
    await logger.configure(enabled: true, maxLines: 500, loadExisting: false);
    logger.logInfo('token=secret_value', tag: 'Auth');
    logger.logPerf('activate idx=0 in 120ms');
    logger.logError('decode failed: code=-1', tag: 'Player');

    final header = logger.buildEnvironmentHeader(
      appVersion: 'v0.2.27 (Build 31)',
      osVersion: 'Android 15 (API 35)',
      deviceModel: 'Xiaomi 23127PN0CC',
      buildMode: 'Release',
      licenseLabel: '免费版',
      abis: 'arm64-v8a',
      bufferPreset: 'adaptiveAuto',
      preloadMode: 'light',
      gesturePreset: 'classicSwipe',
      localeCode: 'zh_CN',
    );
    final exported = logger.exportText(header: header);
    expect(exported, contains('Xiaomi 23127PN0CC'));
    expect(exported, contains('Android 15 (API 35)'));
    expect(exported, contains('token=***'));
    expect(exported, isNot(contains('secret_value')));

    final template = logger.buildFeedbackTemplate(
      appVersion: 'v0.2.27 (Build 31)',
      osVersion: 'Android 15 (API 35)',
      deviceModel: 'Xiaomi 23127PN0CC',
      bufferPreset: 'adaptiveAuto',
      preloadMode: 'light',
      gesturePreset: 'classicSwipe',
    );
    expect(template, contains('1. 设备与版本：Xiaomi 23127PN0CC / Android 15 (API 35) / v0.2.27 (Build 31)'));
    expect(template, contains('2. 当前设置：'));
    expect(template, contains('adaptiveAuto'));
    expect(template, contains('decode failed'));
    expect(template, contains('activate idx=0'));
  });
}
