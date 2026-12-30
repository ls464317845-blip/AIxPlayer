import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';

import 'app_debug_logger_store_web.dart'
    if (dart.library.io) 'app_debug_logger_store_io.dart' as store;

/// Severity level for entries stored in [AppDebugLogger].
enum DebugLogLevel {
  info,
  perf,
  warn,
  error,
}

extension DebugLogLevelX on DebugLogLevel {
  String get shortTag => switch (this) {
        DebugLogLevel.info => 'INFO',
        DebugLogLevel.perf => 'PERF',
        DebugLogLevel.warn => 'WARN',
        DebugLogLevel.error => 'ERROR',
      };
}

/// Structured single log record held in memory and optionally persisted.
class DebugLogEntry {
  const DebugLogEntry({
    required this.timestamp,
    required this.level,
    required this.tag,
    required this.message,
  });

  final DateTime timestamp;
  final DebugLogLevel level;
  final String tag;
  final String message;

  String get formattedTimestamp {
    final y = timestamp.year.toString().padLeft(4, '0');
    final m = timestamp.month.toString().padLeft(2, '0');
    final d = timestamp.day.toString().padLeft(2, '0');
    final h = timestamp.hour.toString().padLeft(2, '0');
    final min = timestamp.minute.toString().padLeft(2, '0');
    final s = timestamp.second.toString().padLeft(2, '0');
    final ms = timestamp.millisecond.toString().padLeft(3, '0');
    return '$y-$m-$d $h:$min:$s.$ms';
  }

  String toFormattedLine({bool sanitize = false, bool maskPaths = false}) {
    final tagPart = tag.isNotEmpty ? '[$tag] ' : '';
    final raw = '[$formattedTimestamp] [${level.shortTag}] $tagPart$message';
    return sanitize ? sanitizeLogText(raw, maskPaths: maskPaths) : raw;
  }

  bool matchesQuery(String lowerQuery) {
    if (lowerQuery.isEmpty) return true;
    return message.toLowerCase().contains(lowerQuery) ||
        tag.toLowerCase().contains(lowerQuery) ||
        level.shortTag.toLowerCase().contains(lowerQuery) ||
        formattedTimestamp.contains(lowerQuery);
  }
}

final RegExp _reLicenseKey = RegExp(r'AIX-[A-Za-z0-9\-]+');
final RegExp _reBearer =
    RegExp(r'Bearer\s+[A-Za-z0-9._\-+=]+', caseSensitive: false);
final RegExp _reAuthHeader = RegExp(
  r'(Authorization\s*[:=])(?!\s*Bearer\s+\*\*\*)(\s*)(?:(Basic|Digest|Token)\s+[^\s,;}"\x27\r\n]+|[^\s,;}"\x27\r\n]+)',
  caseSensitive: false,
);
final RegExp _reSecretKv = RegExp(
  r'((?:api[_-]?key|password|passwd|pwd|secret|access[_-]?token|refresh[_-]?token|token)\s*[:=]\s*)(["\x27]?)([^"\x27\s,&}\r\n]+)\2',
  caseSensitive: false,
);
final RegExp _reUrlCredentials =
    RegExp(r'([a-zA-Z][a-zA-Z0-9+.\-]*://)([^/\s:@]+):([^/\s]+)@');
final RegExp _reContentUri = RegExp(r'content://[^\s,\])"''>]+');
final RegExp _reFileUri = RegExp(r'file:///[^\s,\])"''>]+');
final RegExp _reUnixPath = RegExp(
  r'(/(?:storage|sdcard|data|mnt|Users|home|var|private|Volumes)/[^\s"''<>|]+)',
);
final RegExp _reWinPath = RegExp(
  r'([A-Za-z]:\\[^\s"''<>|]+)',
);

/// Redacts credentials, API keys, authorization headers, and AIxPlayer license
/// keys from [raw]. Optionally masks local file paths and filenames when
/// [maskPaths] is `true`.
String sanitizeLogText(String raw, {bool maskPaths = false}) {
  if (raw.isEmpty) return raw;
  var out = raw
      .replaceAll(_reLicenseKey, 'AIX-***')
      .replaceAll(_reBearer, 'Bearer ***')
      .replaceAllMapped(_reAuthHeader, (m) {
        final scheme = m[3];
        return scheme != null ? '${m[1]}${m[2]}$scheme ***' : '${m[1]}${m[2]}***';
      })
      .replaceAllMapped(_reSecretKv, (m) => '${m[1]}${m[2]}***${m[2]}')
      .replaceAllMapped(_reUrlCredentials, (m) => '${m[1]}***:***@');
  if (maskPaths) {
    out = out
        .replaceAll(_reContentUri, 'content://<masked>')
        .replaceAllMapped(_reFileUri, (m) => _maskPathSegment(m[0]!, 'file:///'))
        .replaceAllMapped(_reUnixPath, (m) => _maskPathSegment(m[0]!, '/'))
        .replaceAllMapped(
          _reWinPath,
          (m) => _maskPathSegment(m[0]!, m[0]!.substring(0, 3)),
        );
  }
  return out;
}

String _maskPathSegment(String path, String prefix) {
  final dotIdx = path.lastIndexOf('.');
  final slashIdx = path.lastIndexOf(RegExp(r'[/\\]'));
  if (dotIdx > slashIdx && dotIdx >= 0 && path.length - dotIdx <= 8) {
    final ext = path.substring(dotIdx);
    return '$prefix.../<masked>$ext';
  }
  return '$prefix.../<masked>';
}

final RegExp _reTagPrefix = RegExp(r'^\[([A-Za-z0-9_.\- ]{1,32})\]\s*(.*)$');
final RegExp _reFormattedLine = RegExp(
  r'^\[(\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{3})\] \[([A-Z]+)\] (?:\[([^\]]+)\] )?(.*)$',
);

/// Parses tag prefix and classifies severity level for a free-form message.
({DebugLogLevel level, String tag, String message}) classifyRawLog(
  String raw, {
  DebugLogLevel? explicitLevel,
  String? explicitTag,
}) {
  var body = raw.trimRight();
  var tag = explicitTag ?? '';
  if (tag.isEmpty) {
    final match = _reTagPrefix.firstMatch(body);
    if (match != null) {
      tag = match.group(1)!.trim();
      body = match.group(2) ?? '';
    }
  }

  final level = explicitLevel ?? _inferLevel(tag, body);
  return (level: level, tag: tag, message: body);
}

DebugLogLevel _inferLevel(String tag, String body) {
  final lowerTag = tag.toLowerCase();
  if (lowerTag == 'perftrace' || lowerTag == 'perf') {
    return DebugLogLevel.perf;
  }
  if (lowerTag == 'error' || lowerTag == 'crash' || lowerTag == 'fluttererror') {
    return DebugLogLevel.error;
  }
  final lowerBody = body.toLowerCase();
  if (lowerBody.contains('unhandled exception') ||
      lowerBody.contains('fatal') ||
      lowerBody.contains('exception:') ||
      lowerBody.contains('error:') ||
      lowerBody.contains('failed:') ||
      lowerBody.contains(' failed ') ||
      lowerBody.contains('stacktrace')) {
    return DebugLogLevel.error;
  }
  if (lowerBody.contains('warn') ||
      lowerBody.contains('timeout') ||
      lowerBody.contains('timed out') ||
      lowerBody.contains('retry') ||
      lowerBody.contains('fallback')) {
    return DebugLogLevel.warn;
  }
  return DebugLogLevel.info;
}

/// Attempts to parse a line serialized by [DebugLogEntry.toFormattedLine].
DebugLogEntry? parseFormattedLogLine(String line) {
  final m = _reFormattedLine.firstMatch(line);
  if (m == null) return null;
  final ts = DateTime.tryParse(m.group(1)!.replaceFirst(' ', 'T'));
  if (ts == null) return null;
  final level = switch (m.group(2)) {
    'PERF' => DebugLogLevel.perf,
    'WARN' => DebugLogLevel.warn,
    'ERROR' => DebugLogLevel.error,
    _ => DebugLogLevel.info,
  };
  return DebugLogEntry(
    timestamp: ts,
    level: level,
    tag: m.group(3) ?? '',
    message: m.group(4) ?? '',
  );
}

/// Local-only debug logger with ring-buffer capping, optional disk persistence,
/// `debugPrint` / global error hooks, sensitive data redaction, and structured
/// feedback template export.
class AppDebugLogger extends ChangeNotifier {
  AppDebugLogger._();

  static final AppDebugLogger instance = AppDebugLogger._();

  static const List<int> supportedMaxLines = <int>[1000, 2000, 5000, 10000];
  static const int defaultMaxLines = 5000;
  static const int disabledErrorRingSize = 100;

  final ListQueue<DebugLogEntry> _entries = ListQueue<DebugLogEntry>();
  final List<String> _pendingDiskLines = <String>[];

  bool _installed = false;
  bool _enabled = false;
  bool _inCapture = false;
  bool _diskLoaded = false;
  int _maxLines = defaultMaxLines;
  int _appendedSinceRewrite = 0;

  Timer? _flushTimer;
  Timer? _notifyTimer;

  DebugPrintCallback? _originalDebugPrint;
  FlutterExceptionHandler? _originalFlutterError;
  bool Function(Object, StackTrace)? _originalPlatformError;

  bool get enabled => _enabled;
  int get maxLines => _maxLines;
  int get entryCount => _entries.length;
  List<DebugLogEntry> get entries => List<DebugLogEntry>.unmodifiable(_entries);

  /// Installs global `debugPrint`, `FlutterError.onError`, and
  /// `PlatformDispatcher.instance.onError` hooks. Idempotent.
  void install() {
    if (_installed) return;
    _installed = true;

    _originalDebugPrint = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      _originalDebugPrint?.call(message, wrapWidth: wrapWidth);
      if (message != null && message.isNotEmpty) {
        _captureRaw(message);
      }
    };

    _originalFlutterError = FlutterError.onError;
    FlutterError.onError = (FlutterErrorDetails details) {
      _recordFlutterError(details);
      final prev = _originalFlutterError;
      if (prev != null) {
        prev(details);
      } else {
        FlutterError.presentError(details);
      }
    };

    _originalPlatformError = PlatformDispatcher.instance.onError;
    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      logError(
        error.toString(),
        tag: 'PlatformError',
        stackTrace: stack,
      );
      final prev = _originalPlatformError;
      if (prev != null) {
        return prev(error, stack);
      }
      return false;
    };
  }

  /// Applies persisted preferences after app startup.
  Future<void> configure({
    required bool enabled,
    required int maxLines,
    bool loadExisting = true,
  }) async {
    _maxLines = _normalizeMaxLines(maxLines);
    _enabled = enabled;
    _trimToCapacity();
    if (enabled && loadExisting && !_diskLoaded) {
      await _loadFromDisk();
    }
    _notifyNow();
  }

  /// Enables or disables full logging and disk persistence.
  void setEnabled(bool enabled) {
    if (_enabled == enabled) return;
    _enabled = enabled;
    if (enabled) {
      logInfo('调试日志已开启 (上限 $_maxLines 行)', tag: 'DebugLog');
      if (!_diskLoaded) {
        unawaited(_loadFromDisk());
      } else {
        unawaited(_rewriteDisk());
      }
    } else {
      _flushTimer?.cancel();
      _flushTimer = null;
      _pendingDiskLines.clear();
      _trimToCapacity();
    }
    _notifyNow();
  }

  /// Updates the ring-buffer line limit and trims existing records if needed.
  void setMaxLines(int maxLines) {
    final normalized = _normalizeMaxLines(maxLines);
    if (_maxLines == normalized) return;
    _maxLines = normalized;
    final trimmed = _trimToCapacity();
    if (_enabled && trimmed) {
      unawaited(_rewriteDisk());
    }
    _notifyNow();
  }

  void logInfo(String message, {String tag = ''}) {
    _addEntry(level: DebugLogLevel.info, tag: tag, message: message);
  }

  void logPerf(String message, {String tag = 'PerfTrace'}) {
    _addEntry(level: DebugLogLevel.perf, tag: tag, message: message);
  }

  void logWarn(String message, {String tag = ''}) {
    _addEntry(level: DebugLogLevel.warn, tag: tag, message: message);
  }

  void logError(
    String message, {
    String tag = '',
    StackTrace? stackTrace,
  }) {
    final full = stackTrace != null
        ? '$message\n${_compactStack(stackTrace)}'
        : message;
    _addEntry(
      level: DebugLogLevel.error,
      tag: tag,
      message: full,
      forceWhenDisabled: true,
    );
  }

  /// Clears both in-memory entries and persisted log file.
  Future<void> clear() async {
    _flushTimer?.cancel();
    _flushTimer = null;
    _pendingDiskLines.clear();
    _entries.clear();
    _appendedSinceRewrite = 0;
    await store.clearDebugLogFile();
    _notifyNow();
  }

  /// Flushes any pending debounced writes to disk immediately.
  Future<void> flush() async {
    _flushTimer?.cancel();
    _flushTimer = null;
    if (!_enabled || _pendingDiskLines.isEmpty) return;
    final batch = List<String>.from(_pendingDiskLines);
    _pendingDiskLines.clear();
    _appendedSinceRewrite += batch.length;
    if (_appendedSinceRewrite > (_maxLines ~/ 4).clamp(100, 1000)) {
      await _rewriteDisk();
    } else {
      await store.appendDebugLogFile('${batch.join('\n')}\n');
    }
  }

  void _captureRaw(String raw) {
    if (_inCapture) return;
    final parsed = classifyRawLog(raw);
    if (!_enabled && parsed.level != DebugLogLevel.error) return;
    _addEntry(
      level: parsed.level,
      tag: parsed.tag,
      message: parsed.message,
      forceWhenDisabled: parsed.level == DebugLogLevel.error,
    );
  }

  void _recordFlutterError(FlutterErrorDetails details) {
    final summary = details.exceptionAsString();
    final stack = details.stack;
    final msg = stack != null ? '$summary\n${_compactStack(stack)}' : summary;
    _addEntry(
      level: DebugLogLevel.error,
      tag: 'FlutterError',
      message: msg,
      forceWhenDisabled: true,
    );
  }

  void _addEntry({
    required DebugLogLevel level,
    required String tag,
    required String message,
    bool forceWhenDisabled = false,
  }) {
    if (_inCapture) return;
    if (!_enabled && !forceWhenDisabled) return;

    _inCapture = true;
    try {
      final entry = DebugLogEntry(
        timestamp: DateTime.now(),
        level: level,
        tag: tag,
        message: message,
      );
      _entries.addLast(entry);
      _trimToCapacity();
      if (_enabled) {
        _pendingDiskLines.add(entry.toFormattedLine(sanitize: true));
        _scheduleFlush();
      }
      _scheduleNotify();
    } finally {
      _inCapture = false;
    }
  }

  bool _trimToCapacity() {
    final cap = _enabled ? _maxLines : disabledErrorRingSize;
    var removed = false;
    while (_entries.length > cap) {
      _entries.removeFirst();
      removed = true;
    }
    return removed;
  }

  int _normalizeMaxLines(int value) {
    return value.clamp(100, 20000);
  }

  String _compactStack(StackTrace stack) {
    final lines = stack.toString().split('\n');
    const maxStackLines = 10;
    if (lines.length <= maxStackLines) return stack.toString().trimRight();
    return '${lines.take(maxStackLines).join('\n')}\n... (${lines.length - maxStackLines} more frames)';
  }

  void _scheduleFlush() {
    _flushTimer?.cancel();
    _flushTimer = Timer(const Duration(milliseconds: 500), () {
      unawaited(flush());
    });
  }

  void _scheduleNotify() {
    if (_notifyTimer?.isActive == true) return;
    _notifyTimer = Timer(const Duration(milliseconds: 120), () {
      if (hasListeners) notifyListeners();
    });
  }

  void _notifyNow() {
    _notifyTimer?.cancel();
    _notifyTimer = null;
    if (hasListeners) notifyListeners();
  }

  Future<void> _loadFromDisk() async {
    _diskLoaded = true;
    final raw = await store.readDebugLogFile();
    if (raw == null || raw.isEmpty) return;

    final restored = <DebugLogEntry>[];
    for (final line in raw.split('\n')) {
      final trimmed = line.trimRight();
      if (trimmed.isEmpty) continue;
      final parsed = parseFormattedLogLine(trimmed);
      if (parsed != null) {
        restored.add(parsed);
      } else if (restored.isNotEmpty) {
        // Re-attach multi-line stack trace continuation lines.
        final prev = restored.removeLast();
        restored.add(
          DebugLogEntry(
            timestamp: prev.timestamp,
            level: prev.level,
            tag: prev.tag,
            message: '${prev.message}\n$trimmed',
          ),
        );
      }
    }
    if (restored.isEmpty) return;

    final liveTail = List<DebugLogEntry>.from(_entries);
    _entries
      ..clear()
      ..addAll(restored)
      ..addAll(liveTail);
    _trimToCapacity();
    _notifyNow();
  }

  Future<void> _rewriteDisk() async {
    _appendedSinceRewrite = 0;
    final lines = _entries
        .map((e) => e.toFormattedLine(sanitize: true))
        .join('\n');
    await store.writeDebugLogFile(lines.isEmpty ? '' : '$lines\n');
  }

  /// Builds a concise diagnostic environment header included in exported logs.
  String buildEnvironmentHeader({
    required String appVersion,
    required String osVersion,
    required String deviceModel,
    required String buildMode,
    required String licenseLabel,
    String abis = '',
    String bufferPreset = '',
    String preloadMode = '',
    String gesturePreset = '',
    String localeCode = '',
    bool isChinese = true,
  }) {
    final now = DateTime.now().toIso8601String();
    final devicePart = deviceModel.trim().isNotEmpty ? deviceModel.trim() : '-';
    final abiPart = abis.trim().isNotEmpty ? abis.trim() : '-';
    if (isChinese) {
      return [
        '=== AIxPlayer 调试日志 ===',
        '导出时间：$now',
        '应用版本：$appVersion ($buildMode)',
        '设备型号：$devicePart',
        '系统版本：$osVersion (ABI: $abiPart)',
        '授权状态：$licenseLabel',
        if (bufferPreset.isNotEmpty || preloadMode.isNotEmpty)
          '播放配置：缓冲=$bufferPreset · 预加载=$preloadMode · 手势=$gesturePreset',
        if (localeCode.isNotEmpty) '界面语言：$localeCode',
        '日志状态：${_enabled ? "已开启" : "已关闭（仅保留最近异常）"} · 共 ${_entries.length} 条（上限 $_maxLines）',
        '========================',
      ].join('\n');
    }
    return [
      '=== AIxPlayer Debug Log ===',
      'Exported: $now',
      'Version: $appVersion ($buildMode)',
      'Device: $devicePart',
      'OS: $osVersion (ABI: $abiPart)',
      'License: $licenseLabel',
      if (bufferPreset.isNotEmpty || preloadMode.isNotEmpty)
        'Playback: buffer=$bufferPreset · preload=$preloadMode · gesture=$gesturePreset',
      if (localeCode.isNotEmpty) 'Locale: $localeCode',
      'Logging: ${_enabled ? "ON" : "OFF (recent errors only)"} · ${_entries.length} entries (max $_maxLines)',
      '===========================',
    ].join('\n');
  }

  /// Exports full environment header + sanitized log entries.
  String exportText({
    required String header,
    bool maskPaths = false,
    DebugLogLevel? levelFilter,
    String query = '',
  }) {
    final lowerQ = query.trim().toLowerCase();
    final filtered = _entries.where((e) {
      if (levelFilter != null && e.level != levelFilter) return false;
      return e.matchesQuery(lowerQ);
    });
    final body = filtered
        .map((e) => e.toFormattedLine(sanitize: true, maskPaths: maskPaths))
        .join('\n');
    return body.isEmpty ? '$header\n(empty)' : '$header\n$body';
  }

  /// Generates a ready-to-paste issue report formatted for community QQ groups
  /// or GitHub Issues.
  String buildFeedbackTemplate({
    required String appVersion,
    required String osVersion,
    required String deviceModel,
    required String bufferPreset,
    required String preloadMode,
    required String gesturePreset,
    bool maskPaths = false,
    bool isChinese = true,
  }) {
    final deviceLabel = [
      if (deviceModel.trim().isNotEmpty) deviceModel.trim(),
      if (osVersion.trim().isNotEmpty) osVersion.trim(),
      appVersion.trim(),
    ].join(' / ');

    final highlights = _entries
        .where((e) =>
            e.level == DebugLogLevel.error ||
            e.level == DebugLogLevel.warn ||
            e.level == DebugLogLevel.perf)
        .toList();
    final tail = highlights.length > 8
        ? highlights.sublist(highlights.length - 8)
        : highlights;
    final summary = tail.isEmpty
        ? (isChinese ? '暂无异常或性能记录' : 'None')
        : tail
            .map((e) => e.toFormattedLine(sanitize: true, maskPaths: maskPaths))
            .join('\n');

    if (isChinese) {
      return [
        '1. 设备与版本：$deviceLabel',
        '2. 当前设置：缓冲=$bufferPreset · 预加载=$preloadMode · 手势=$gesturePreset',
        '3. 问题类型：本地视频 / SMB / WebDAV / 浏览器嗅探 / 其他',
        '4. 具体现象与复现步骤：（请简述）',
        '5. 自动附带摘要（最近 ${tail.length} 条）：',
        summary,
      ].join('\n');
    }
    return [
      '1. Device & Version: $deviceLabel',
      '2. Settings: buffer=$bufferPreset · preload=$preloadMode · gesture=$gesturePreset',
      '3. Issue Type: Local / SMB / WebDAV / Browser Sniffer / Other',
      '4. Details & Repro Steps: (briefly describe)',
      '5. Auto-attached Summary (last ${tail.length}):',
      summary,
    ].join('\n');
  }

  /// Restores original global error hooks and resets memory state for unit tests.
  @visibleForTesting
  void resetForTesting() {
    _flushTimer?.cancel();
    _flushTimer = null;
    _notifyTimer?.cancel();
    _notifyTimer = null;
    _pendingDiskLines.clear();
    _entries.clear();
    _enabled = false;
    _maxLines = defaultMaxLines;
    _diskLoaded = false;
    _appendedSinceRewrite = 0;
    if (_installed) {
      if (_originalDebugPrint != null) debugPrint = _originalDebugPrint!;
      FlutterError.onError = _originalFlutterError;
      PlatformDispatcher.instance.onError = _originalPlatformError;
      _installed = false;
    }
  }
}
