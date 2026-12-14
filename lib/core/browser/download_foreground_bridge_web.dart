/// Web no-op stub for [DownloadForegroundBridge].
class DownloadForegroundBridge {
  const DownloadForegroundBridge._();

  static Future<bool> ensureNotificationPermission() async => true;

  static Future<void> startOrUpdate({
    required String title,
    required int progressPercent,
    required int activeCount,
  }) async {}

  static Future<void> stop() async {}
}
