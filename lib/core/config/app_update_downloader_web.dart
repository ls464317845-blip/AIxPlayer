/// Result of attempting to hand off a downloaded APK to the system installer.
enum ApkInstallResult {
  /// The system package installer UI was launched.
  launched,

  /// Android 8+ requires the user to enable "允许安装未知应用"; settings opened.
  permissionRequired,

  /// Platform does not support in-app APK installation.
  unsupported,

  /// File missing or installer could not be started.
  failed,
}

/// Cancellable handle shared between the downloader and the progress dialog.
class UpdateDownloadCancelToken {
  bool _cancelled = false;
  bool get isCancelled => _cancelled;
  void cancel() => _cancelled = true;
}

/// Callback invoked as bytes arrive from the server.
typedef UpdateDownloadProgress = void Function(int receivedBytes, int totalBytes);

/// Returns `true` when in-app APK download + install is supported on this host.
bool get isInAppApkUpdateSupported => false;

/// Web stub — always throws [UnsupportedError].
Future<String> downloadUpdateApk({
  required String url,
  required String tagName,
  required UpdateDownloadProgress onProgress,
  UpdateDownloadCancelToken? cancelToken,
}) {
  throw UnsupportedError('Web 平台不支持应用内下载安装 APK');
}

/// Web stub — always returns [ApkInstallResult.unsupported].
Future<ApkInstallResult> installDownloadedApk(String filePath) async {
  return ApkInstallResult.unsupported;
}
