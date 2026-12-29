import 'package:aix_player/core/config/app_version_service.dart';
import 'package:aix_player/core/diagnostics/app_debug_logger.dart';
import 'package:aix_player/core/l10n/app_localizations.dart';
import 'package:aix_player/core/providers/app_providers.dart';
import 'package:aix_player/core/theme/app_themes.dart';
import 'package:aix_player/features/settings/debug_log_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  String? lastClipboardText;

  setUp(() {
    lastClipboardText = null;
    AppDebugLogger.instance.resetForTesting();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        final args = call.arguments as Map<dynamic, dynamic>?;
        lastClipboardText = args?['text']?.toString();
      }
      return null;
    });
  });

  tearDown(() {
    AppDebugLogger.instance.resetForTesting();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  Widget buildHarness({AppPreferences? prefs}) {
    return ProviderScope(
      overrides: [
        initialAppPreferencesProvider.overrideWithValue(
          prefs ??
              const AppPreferences(
                localeCode: 'zh_CN',
                debugLoggingEnabled: false,
                debugLogMaxLines: 5000,
              ),
        ),
        appVersionInfoProvider.overrideWith(
          (_) async => const AppVersionInfo(
            version: '0.2.27',
            buildNumber: '31',
            platformLabel: 'Android',
            osVersion: 'Android 15 (API 35)',
            buildMode: 'Release',
            deviceModel: 'Xiaomi 14',
            abis: 'arm64-v8a',
          ),
        ),
      ],
      child: MaterialApp(
        theme: buildAppTheme(AppThemePreset.obsidianGold),
        locale: const Locale('zh', 'CN'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const DebugLogPage(),
      ),
    );
  }

  testWidgets('toggle enable, search, filter, copy logs and copy feedback template', (tester) async {
    tester.view.physicalSize = const Size(430, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(buildHarness());
    await tester.pumpAndSettle();

    expect(find.text('调试日志'), findsOneWidget);
    expect(find.textContaining('调试日志已关闭'), findsOneWidget);

    final pageScrollable = find.byType(Scrollable).first;

    // Enable logging via bottom switch card
    final enableSwitch = find.byKey(const Key('debug_log_enable_switch'));
    await tester.scrollUntilVisible(
      enableSwitch,
      200,
      scrollable: pageScrollable,
    );
    await tester.tap(enableSwitch);
    await tester.pumpAndSettle();
    expect(AppDebugLogger.instance.enabled, isTrue);

    AppDebugLogger.instance.logPerf('activate idx=0 in 35ms');
    AppDebugLogger.instance.logError('open failed token=abc123', tag: 'Player');
    AppDebugLogger.instance.logInfo('ready for playback', tag: 'App');
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    // Filter by error level
    tester.state<ScrollableState>(pageScrollable).position.jumpTo(0);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('debug_log_filter_error')));
    await tester.pumpAndSettle();
    expect(find.textContaining('open failed'), findsOneWidget);
    expect(find.textContaining('ready for playback'), findsNothing);

    // Back to all and search with match counter + jump buttons
    await tester.tap(find.byKey(const Key('debug_log_filter_all')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('debug_log_search_field')),
      'activate',
    );
    await tester.pumpAndSettle();
    expect(find.text('0/1'), findsOneWidget);
    await tester.tap(find.byKey(const Key('debug_log_next_match')));
    await tester.pumpAndSettle();
    expect(find.text('1/1'), findsOneWidget);

    // Clear search and copy all logs
    await tester.enterText(find.byKey(const Key('debug_log_search_field')), '');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('debug_log_copy_button')));
    await tester.pumpAndSettle();
    expect(lastClipboardText, isNotNull);
    expect(lastClipboardText, contains('Xiaomi 14'));
    expect(lastClipboardText, contains('token=***'));
    expect(lastClipboardText, isNot(contains('abc123')));

    // Copy feedback template (ensure clear of transient SnackBar at bottom)
    final feedbackBtn = find.byKey(const Key('debug_log_feedback_button'));
    await tester.ensureVisible(feedbackBtn);
    await tester.scrollUntilVisible(
      feedbackBtn,
      120,
      scrollable: pageScrollable,
    );
    await tester.pumpAndSettle();
    await tester.tap(feedbackBtn);
    await tester.pumpAndSettle();
    expect(lastClipboardText, contains('1. 设备与版本：Xiaomi 14 / Android 15 (API 35) / v0.2.27 (Build 31)'));
    expect(lastClipboardText, contains('open failed'));

    // Change max lines limit
    final maxTile = find.byKey(const Key('debug_log_max_lines_tile'));
    await tester.scrollUntilVisible(
      maxTile,
      200,
      scrollable: pageScrollable,
    );
    await tester.tap(maxTile);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('debug_log_max_lines_2000')));
    await tester.pumpAndSettle();
    expect(AppDebugLogger.instance.maxLines, 2000);
    expect(find.textContaining('当前 2000 行'), findsOneWidget);

    // Clear logs with confirmation
    await tester.tap(find.byKey(const Key('debug_log_appbar_clear')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('debug_log_clear_confirm_button')));
    await tester.pumpAndSettle();
    expect(AppDebugLogger.instance.entryCount, 0);
  });
}
