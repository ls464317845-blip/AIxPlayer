import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const MethodChannel _kUpdateInstallChannel =
    MethodChannel('dev.aixplayer.app/local_media');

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
bool get isInAppApkUpdateSupported => Platform.isAndroid;

/// Downloads the APK at [url] into `<cache>/updates/AIxPlayer-<tag>.apk`.
///
/// Cleans up partial files on failure or cancellation.
Future<String> downloadUpdateApk({
  required String url,
  required String tagName,
  required UpdateDownloadProgress onProgress,
  UpdateDownloadCancelToken? cancelToken,
  http.Client? client,
}) async {
  if (!Platform.isAndroid) {
    throw UnsupportedError('当前平台不支持应用内下载安装 APK');
  }

  final cacheDir = await getTemporaryDirectory();
  final updatesDir = Directory(p.join(cacheDir.path, 'updates'));
  if (!await updatesDir.exists()) {
    await updatesDir.create(recursive: true);
  }

  final safeTag = tagName.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
  final targetFile = File(p.join(updatesDir.path, 'AIxPlayer-$safeTag.apk'));
  final partFile = File('${targetFile.path}.part');
  if (await partFile.exists()) {
    await partFile.delete();
  }

  final ownedClient = client == null;
  final httpClient = client ?? http.Client();
  IOSink? sink;
  try {
    final request = http.Request('GET', Uri.parse(url))
      ..headers['User-Agent'] = 'AIxPlayer-Updater';
    final response = await httpClient
        .send(request)
        .timeout(const Duration(seconds: 25));

    if (response.statusCode != 200) {
      throw HttpException(
        '下载失败（HTTP ${response.statusCode}）',
        uri: Uri.parse(url),
      );
    }

    final totalBytes = response.contentLength ?? -1;
    var receivedBytes = 0;
    sink = partFile.openWrite();

    await for (final chunk in response.stream) {
      if (cancelToken?.isCancelled == true) {
        throw const _DownloadCancelledException();
      }
      sink.add(chunk);
      receivedBytes += chunk.length;
      onProgress(receivedBytes, totalBytes);
    }

    await sink.flush();
    await sink.close();
    sink = null;

    if (receivedBytes <= 0) {
      throw const FormatException('下载文件为空');
    }
    if (await targetFile.exists()) {
      await targetFile.delete();
    }
    await partFile.rename(targetFile.path);
    return targetFile.path;
  } catch (_) {
    if (sink != null) {
      try {
        await sink.close();
      } catch (_) {}
    }
    if (await partFile.exists()) {
      try {
        await partFile.delete();
      } catch (_) {}
    }
    rethrow;
  } finally {
    if (ownedClient) httpClient.close();
  }
}

class _DownloadCancelledException implements Exception {
  const _DownloadCancelledException();
  @override
  String toString() => '已取消下载';
}

/// Hands the downloaded APK file at [filePath] to Android's package installer.
Future<ApkInstallResult> installDownloadedApk(
  String filePath, {
  MethodChannel channel = _kUpdateInstallChannel,
}) async {
  if (!Platform.isAndroid) return ApkInstallResult.unsupported;
  try {
    final code = await channel.invokeMethod<String>(
      'installApk',
      {'path': filePath},
    );
    switch (code) {
      case 'launched':
        return ApkInstallResult.launched;
      case 'permission_required':
        return ApkInstallResult.permissionRequired;
      default:
        return ApkInstallResult.failed;
    }
  } on MissingPluginException {
    return ApkInstallResult.unsupported;
  } on PlatformException catch (err) {
    debugPrint('[AppUpdate] installApk failed: $err');
    return ApkInstallResult.failed;
  }
}
