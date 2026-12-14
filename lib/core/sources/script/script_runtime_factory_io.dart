import 'script_runtime_adapter.dart';

/// Native stub after migrating from QuickJS to the built-in sniffing browser.
JsRuntimeAdapter createPlatformJsRuntime() => _StubJsRuntimeAdapter();

class _StubJsRuntimeAdapter implements JsRuntimeAdapter {
  @override
  void onHostMessage(
    String channel,
    Future<dynamic> Function(dynamic args) handler,
  ) {}

  @override
  Future<String> evaluateAsync(
    String code, {
    Duration timeout = const Duration(seconds: 10),
  }) async {
    throw UnsupportedError('已切换为内置嗅探浏览器方案');
  }

  @override
  Future<void> dispose() async {}
}
