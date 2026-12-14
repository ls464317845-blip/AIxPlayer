import 'script_runtime_adapter.dart';

/// Web preview stub for JS extension scripts.
JsRuntimeAdapter createPlatformJsRuntime() => _WebStubJsRuntimeAdapter();

class _WebStubJsRuntimeAdapter implements JsRuntimeAdapter {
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
    throw UnsupportedError('Web 预览环境不支持 QuickJS 扩展脚本，请在客户端运行');
  }

  @override
  Future<void> dispose() async {}
}
