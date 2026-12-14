import 'dart:convert';

import 'package:http/http.dart' as http;

import 'script_runtime_adapter.dart';
import 'script_runtime_factory.dart';

/// Security and execution policy for [ScriptSandbox].
class ScriptSandboxPolicy {
  const ScriptSandboxPolicy({
    this.enabled = true,
    this.executionTimeout = const Duration(seconds: 10),
    this.maxHttpRequestsPerRun = 15,
    this.allowedDomains = const [],
  });

  final bool enabled;
  final Duration executionTimeout;
  final int maxHttpRequestsPerRun;
  final List<String> allowedDomains;

  bool isHostAllowed(String host) {
    if (allowedDomains.isEmpty) return true;
    final normalized = host.trim().toLowerCase();
    for (final raw in allowedDomains) {
      final domain = raw.trim().toLowerCase();
      if (domain.isEmpty) continue;
      if (normalized == domain || normalized.endsWith('.$domain')) {
        return true;
      }
    }
    return false;
  }
}

/// Restricted QuickJS sandbox executing user-supplied extension scripts.
///
/// Only exposes `httpGet` / `httpPost` (restricted to `http`/`https`, optional
/// domain allowlist, and per-run request cap) plus lightweight text helpers.
/// Never exposes local file access or [CredentialVault].
class ScriptSandbox {
  ScriptSandbox({
    JsRuntimeAdapter? runtime,
    http.Client? httpClient,
    this.policy = const ScriptSandboxPolicy(),
  })  : _runtime = runtime ?? createPlatformJsRuntime(),
        _http = httpClient ?? http.Client() {
    _registerBridge();
  }

  final JsRuntimeAdapter _runtime;
  final http.Client _http;
  final ScriptSandboxPolicy policy;
  int _httpCallCount = 0;
  bool _disposed = false;

  void _registerBridge() {
    _runtime.onHostMessage('__hostHttp', (dynamic args) async {
      return _handleHostHttp(args);
    });
  }

  Future<String> _handleHostHttp(dynamic rawArgs) async {
    _httpCallCount++;
    if (_httpCallCount > policy.maxHttpRequestsPerRun) {
      throw StateError(
        '脚本单次请求次数超出上限 (${policy.maxHttpRequestsPerRun})',
      );
    }

    final Map<String, dynamic> reqMap;
    if (rawArgs is String) {
      reqMap = jsonDecode(rawArgs) as Map<String, dynamic>;
    } else if (rawArgs is Map) {
      reqMap = Map<String, dynamic>.from(rawArgs);
    } else {
      throw ArgumentError('无效的 HTTP 请求参数');
    }

    final method = (reqMap['method'] ?? 'GET').toString().toUpperCase();
    final urlStr = (reqMap['url'] ?? '').toString().trim();
    final uri = Uri.tryParse(urlStr);
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
      throw StateError('沙箱仅允许 http/https 请求: $urlStr');
    }
    if (!policy.isHostAllowed(uri.host)) {
      throw StateError('域名未在允许白名单内: ${uri.host}');
    }

    final headers = <String, String>{};
    if (reqMap['headers'] is Map) {
      (reqMap['headers'] as Map).forEach((k, v) {
        final key = k.toString().trim();
        final val = v?.toString() ?? '';
        if (key.isNotEmpty) headers[key] = val;
      });
    }

    final timeout = policy.executionTimeout;
    late final http.Response resp;
    if (method == 'POST') {
      final body = reqMap['body']?.toString() ?? '';
      resp = await _http
          .post(uri, headers: headers, body: body)
          .timeout(timeout);
    } else {
      resp = await _http.get(uri, headers: headers).timeout(timeout);
    }

    return jsonEncode({
      'status': resp.statusCode,
      'headers': resp.headers,
      'body': utf8.decode(resp.bodyBytes),
    });
  }

  /// Evaluates [scriptCode] and invokes [entryCall] (e.g. `fetchFeed(1, "")`).
  Future<dynamic> runEntry({
    required String scriptCode,
    required String entryCall,
  }) async {
    if (_disposed) {
      throw StateError('ScriptSandbox 已释放');
    }
    if (!policy.enabled) {
      throw StateError('JS 扩展脚本引擎已在设置中关闭');
    }
    _httpCallCount = 0;

    // Strip ES module `export` keywords so scripts written with `export async function`
    // run cleanly in QuickJS non-module evaluation mode.
    final normalizedScript = scriptCode.replaceAll(
      RegExp(r'^\s*export\s+(?:default\s+)?', multiLine: true),
      '',
    );

    final wrappedCode = '''
$_sandboxPrelude
$normalizedScript
;(async function() {
  const __res = await ($entryCall);
  return JSON.stringify(__res === undefined ? null : __res);
})();
''';

    final rawOut = await _runtime.evaluateAsync(
      wrappedCode,
      timeout: policy.executionTimeout,
    );
    if (rawOut.isEmpty || rawOut == 'null' || rawOut == 'undefined') {
      return null;
    }
    try {
      final decoded = jsonDecode(rawOut);
      // Handle double-encoded JSON string returned by some JS runtimes.
      if (decoded is String &&
          (decoded.startsWith('[') || decoded.startsWith('{'))) {
        return jsonDecode(decoded);
      }
      return decoded;
    } catch (_) {
      return rawOut;
    }
  }

  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await _runtime.dispose();
    _http.close();
  }
}

const String _sandboxPrelude = '''
globalThis.httpGet = function(url, headers) {
  return sendMessage('__hostHttp', JSON.stringify({
    method: 'GET',
    url: String(url || ''),
    headers: headers || {},
    body: ''
  })).then(function(raw) {
    return typeof raw === 'string' ? JSON.parse(raw) : raw;
  });
};
globalThis.httpPost = function(url, body, headers) {
  return sendMessage('__hostHttp', JSON.stringify({
    method: 'POST',
    url: String(url || ''),
    headers: headers || {},
    body: typeof body === 'string' ? body : JSON.stringify(body || {})
  })).then(function(raw) {
    return typeof raw === 'string' ? JSON.parse(raw) : raw;
  });
};
''';
