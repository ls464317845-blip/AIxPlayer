/// Web no-op implementation of [LocalMediaWatcher].
class LocalMediaWatcher {
  const LocalMediaWatcher._();

  static Stream<String> watchChanges() => const Stream<String>.empty();

  static Future<void> updateWatchedFolders(List<String> paths) async {}
}
