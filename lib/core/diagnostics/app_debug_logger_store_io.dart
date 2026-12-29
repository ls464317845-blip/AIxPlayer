import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const String kDebugLogDirName = 'debug_logs';
const String kDebugLogFileName = 'aixplayer_debug.log';

Future<File?> _resolveLogFile({bool ensureDir = false}) async {
  try {
    final supportDir = await getApplicationSupportDirectory();
    final dir = Directory(p.join(supportDir.path, kDebugLogDirName));
    if (ensureDir && !await dir.exists()) {
      await dir.create(recursive: true);
      // Prevent media scanners from indexing debug logs directory.
      final nomedia = File(p.join(dir.path, '.nomedia'));
      if (!await nomedia.exists()) {
        unawaited(nomedia.writeAsString(''));
      }
    }
    return File(p.join(dir.path, kDebugLogFileName));
  } catch (_) {
    return null;
  }
}

Future<String?> readDebugLogFile() async {
  final file = await _resolveLogFile();
  if (file == null) return null;
  try {
    if (!await file.exists()) return null;
    return await file.readAsString();
  } catch (_) {
    return null;
  }
}

Future<void> writeDebugLogFile(String content) async {
  final file = await _resolveLogFile(ensureDir: true);
  if (file == null) return;
  try {
    await file.writeAsString(content, flush: true);
  } catch (_) {}
}

Future<void> appendDebugLogFile(String chunk) async {
  if (chunk.isEmpty) return;
  final file = await _resolveLogFile(ensureDir: true);
  if (file == null) return;
  try {
    await file.writeAsString(chunk, mode: FileMode.append, flush: true);
  } catch (_) {}
}

Future<void> clearDebugLogFile() async {
  final file = await _resolveLogFile();
  if (file == null) return;
  try {
    if (await file.exists()) {
      await file.delete();
    }
  } catch (_) {}
}

/// Optional helper used by unit tests to bypass `path_provider` using a temp file.
Future<void> writeDebugLogLinesToRing(
  List<String> lines, {
  required int maxLines,
}) async {
  final bounded = Queue<String>.from(
    lines.length > maxLines ? lines.sublist(lines.length - maxLines) : lines,
  );
  await writeDebugLogFile(bounded.isEmpty ? '' : '${bounded.join('\n')}\n');
}
