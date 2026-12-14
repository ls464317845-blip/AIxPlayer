/// Web fallback persistence (no-op in-memory for preview).
class BrowserPersistence {
  static final Map<String, String> _mem = {};

  Future<String?> read(String name) async => _mem[name];

  Future<void> write(String name, String content) async {
    _mem[name] = content;
  }
}
