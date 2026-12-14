import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Persists browser JSON blobs (bookmarks, history, userscripts) in app
/// support storage without hitting Keystore/SharedPreferences size limits.
class BrowserPersistence {
  Future<File> _file(String name) async {
    final dir = await getApplicationSupportDirectory();
    final browserDir = Directory(p.join(dir.path, 'browser_data'));
    if (!await browserDir.exists()) {
      await browserDir.create(recursive: true);
    }
    return File(p.join(browserDir.path, '$name.json'));
  }

  Future<String?> read(String name) async {
    try {
      final f = await _file(name);
      if (!await f.exists()) return null;
      return await f.readAsString();
    } catch (_) {
      return null;
    }
  }

  Future<void> write(String name, String content) async {
    final f = await _file(name);
    await f.writeAsString(content, flush: true);
  }
}
