/// Abstraction over a JS runtime backend (QuickJS on native, stub on Web,
/// or a deterministic fake in unit tests).
abstract interface class JsRuntimeAdapter {
  /// Registers an async host callback invoked by JS via `sendMessage(channel, payload)`.
  void onHostMessage(
    String channel,
    Future<dynamic> Function(dynamic args) handler,
  );

  /// Evaluates [code] and awaits any returned Promise up to [timeout].
  Future<String> evaluateAsync(
    String code, {
    Duration timeout = const Duration(seconds: 10),
  });

  /// Releases native runtime resources.
  Future<void> dispose();
}
