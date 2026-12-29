import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_update_downloader.dart';
import '../../../core/config/app_update_service.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/ui/quick_snackbar.dart';

/// Opens [url] inside the built-in Browser tab (tab 2) when [ref] is provided,
/// falling back to the system browser or clipboard copy otherwise.
Future<void> openUpdatePageInBrowser(
  BuildContext context,
  String url, {
  WidgetRef? ref,
}) async {
  if (ref != null) {
    ref.read(pendingBrowserUrlProvider.notifier).open(url);
    ref.read(navigationTabProvider.notifier).selectTab(2);
    if (context.mounted) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
    return;
  }
  await launchUpdateUrlOrCopy(context, url);
}

/// Opens the in-app APK download + install progress dialog for a direct [url]
/// (e.g. intercepted from the built-in browser when downloading from PGYER).
Future<void> showAppUpdateUrlDownloadDialog({
  required BuildContext context,
  required String url,
  required String tagName,
  int? sizeBytes,
}) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _AppUpdateDownloadDialog(
      info: AppUpdateInfo(
        tagName: tagName,
        releaseNotes: '',
        htmlUrl: kPgyerDownloadPageUrl,
        apkUrl: url,
        apkSizeBytes: sizeBytes,
      ),
    ),
  );
}

/// Opens [url] in the system browser, or copies it to clipboard if the platform
/// cannot launch external browsers directly.
Future<void> launchUpdateUrlOrCopy(BuildContext context, String url) async {
  final opened = await openExternalUpdateUrl(url);
  if (opened || !context.mounted) return;
  await Clipboard.setData(ClipboardData(text: url));
  if (!context.mounted) return;
  showQuickFeedbackSnackBar(
    ScaffoldMessenger.of(context),
    message: AppLocalizations.of(context).s.setUpdateCopiedUrlSnack,
  );
}

/// Cleans raw GitHub Release markdown for everyday users:
/// strips technical noise (`SHA-256`, `arm64-v8a`, `.apk` bullet lines,
/// `Full Changelog`, redundant download/title headers) and markdown markers.
String formatReleaseNotesForUser(String raw) {
  final lines = raw.replaceAll('\r\n', '\n').split('\n');
  final cleaned = <String>[];
  var inDownloadSection = false;

  for (final rawLine in lines) {
    final trimmed = rawLine.trim();
    if (trimmed.isEmpty) {
      if (cleaned.isNotEmpty && cleaned.last.isNotEmpty) {
        cleaned.add('');
      }
      continue;
    }

    final lower = trimmed.toLowerCase();
    // Drop top-level version header duplicated in dialog title.
    if (lower.startsWith('## aixplayer ')) continue;

    // Detect and skip technical download section header.
    if (trimmed.startsWith('#') &&
        (trimmed.contains('安装包下载') || lower.contains('download'))) {
      inDownloadSection = true;
      continue;
    }
    if (trimmed.startsWith('#')) {
      inDownloadSection = false;
    }

    // Skip technical lines users don't care about.
    if (lower.contains('sha-256') ||
        lower.contains('sha256') ||
        lower.contains('arm64-v8a') ||
        lower.contains('armeabi-v7a') ||
        lower.contains('full changelog') ||
        lower.contains('pgyer.com/') ||
        lower.contains('.apk')) {
      continue;
    }

    // Skip leftover lines inside the download section unless it's a helpful note.
    if (inDownloadSection && !trimmed.startsWith('>')) continue;

    var line = trimmed;
    // Strip markdown heading / blockquote markers.
    line = line.replaceFirst(RegExp(r'^#{1,6}\s*'), '');
    line = line.replaceFirst(RegExp(r'^>\s*'), '');
    // Replace markdown bullet with clean dot.
    line = line.replaceFirst(RegExp(r'^[-*]\s+'), '• ');
    // Strip bold / inline code markers.
    line = line.replaceAll('**', '').replaceAll('`', '');
    if (line.trim().isNotEmpty) {
      cleaned.add(line.trim());
    }
  }

  while (cleaned.isNotEmpty && cleaned.first.isEmpty) {
    cleaned.removeAt(0);
  }
  while (cleaned.isNotEmpty && cleaned.last.isEmpty) {
    cleaned.removeLast();
  }
  return cleaned.join('\n');
}

/// Dialog shown when a newer release is found.
Future<void> showAppUpdateAvailableDialog({
  required BuildContext context,
  required AppUpdateInfo info,
  required String currentVersionDisplay,
  required VoidCallback onIgnoreVersion,
  WidgetRef? ref,
}) async {
  final notes = formatReleaseNotesForUser(info.releaseNotes);
  final sizeSuffix = info.formattedSize.isNotEmpty
      ? ' · ${info.formattedSize}'
      : '';
  final canDirectInstall =
      isInAppApkUpdateSupported && (info.apkUrl?.trim().isNotEmpty ?? false);

  await showDialog<void>(
    context: context,
    builder: (dialogCtx) {
      final l10n = AppLocalizations.of(dialogCtx);
      final theme = Theme.of(dialogCtx);
      final accent = theme.colorScheme.primary;
      return AlertDialog(
        title: Text(
          l10n.s.setUpdateAvailableTitle(info.tagName),
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
        ),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 320),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.s.setUpdateCurrentVersion(
                    currentVersionDisplay,
                    sizeSuffix,
                  ),
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                Text(
                  notes.isNotEmpty ? notes : l10n.s.setUpdateDefaultNotes,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 12),
                InkWell(
                  key: const Key('update_dialog_pgyer_link'),
                  borderRadius: BorderRadius.circular(8),
                  onTap: () {
                    Navigator.of(dialogCtx).pop();
                    launchUpdateUrlOrCopy(context, kPgyerDownloadPageUrl);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          l10n.s.setUpdateMirrorLinkLabel,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          kPgyerDownloadPageUrl,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: accent,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                            decorationColor: accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(18, 4, 18, 16),
        actions: [
          SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FilledButton.icon(
                  key: const Key('update_dialog_inapp_browser_btn'),
                  onPressed: () {
                    Navigator.of(dialogCtx).pop();
                    openUpdatePageInBrowser(
                      context,
                      kPgyerDownloadPageUrl,
                      ref: ref,
                    );
                  },
                  icon: const Icon(Icons.open_in_browser_rounded, size: 18),
                  label: Text(l10n.s.setUpdateInAppBrowserDlBtn),
                ),
                const SizedBox(height: 8),
                FilledButton.tonalIcon(
                  key: const Key('update_dialog_ext_browser_btn'),
                  onPressed: () {
                    Navigator.of(dialogCtx).pop();
                    launchUpdateUrlOrCopy(context, kPgyerDownloadPageUrl);
                  },
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  label: Text(l10n.s.setUpdateExtBrowserDlBtn),
                ),
                const SizedBox(height: 6),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 4,
                  runSpacing: 0,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(dialogCtx).pop();
                        if (canDirectInstall) {
                          showDialog<void>(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => _AppUpdateDownloadDialog(info: info),
                          );
                        } else {
                          launchUpdateUrlOrCopy(
                            context,
                            info.preferredDownloadUrl,
                          );
                        }
                      },
                      child: Text(l10n.s.setUpdateGithubDlBtn),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(dialogCtx).pop(),
                      child: Text(l10n.s.setUpdateLaterBtn),
                    ),
                    TextButton(
                      onPressed: () {
                        onIgnoreVersion();
                        Navigator.of(dialogCtx).pop();
                      },
                      child: Text(l10n.s.setUpdateIgnoreBtn),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}

/// Dialog shown only when a **manual** update check fails or times out.
Future<void> showAppUpdateFailedDialog({
  required BuildContext context,
  required String message,
  required VoidCallback onRetry,
  WidgetRef? ref,
}) async {
  await showDialog<void>(
    context: context,
    builder: (dialogCtx) {
      final l10n = AppLocalizations.of(dialogCtx);
      return AlertDialog(
        title: Text(l10n.s.setUpdateCheckFailedTitle),
        content: Text(l10n.s.setUpdateCheckFailedBody(message)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: Text(l10n.s.commonClose),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogCtx).pop();
              launchUpdateUrlOrCopy(context, kGithubReleasesPageUrl);
            },
            child: Text(l10n.s.setUpdateGithubDlBtn),
          ),
          FilledButton.tonal(
            onPressed: () {
              Navigator.of(dialogCtx).pop();
              openUpdatePageInBrowser(context, kPgyerDownloadPageUrl, ref: ref);
            },
            child: Text(l10n.s.setUpdateMirrorDlBtn),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(dialogCtx).pop();
              onRetry();
            },
            child: Text(l10n.s.commonRetry),
          ),
        ],
      );
    },
  );
}

enum _DownloadPhase { downloading, needsPermission, failed }

class _AppUpdateDownloadDialog extends StatefulWidget {
  const _AppUpdateDownloadDialog({required this.info});

  final AppUpdateInfo info;

  @override
  State<_AppUpdateDownloadDialog> createState() =>
      _AppUpdateDownloadDialogState();
}

class _AppUpdateDownloadDialogState extends State<_AppUpdateDownloadDialog> {
  final UpdateDownloadCancelToken _cancelToken = UpdateDownloadCancelToken();
  _DownloadPhase _phase = _DownloadPhase.downloading;
  int _receivedBytes = 0;
  int _totalBytes = 0;
  String? _downloadedPath;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _startDownload();
  }

  String _formatMb(int bytes) => (bytes / (1024 * 1024)).toStringAsFixed(1);

  Future<void> _startDownload() async {
    setState(() {
      _phase = _DownloadPhase.downloading;
      _receivedBytes = 0;
      _totalBytes = widget.info.apkSizeBytes ?? 0;
      _errorMessage = null;
    });

    try {
      final path = await downloadUpdateApk(
        url: widget.info.apkUrl!.trim(),
        tagName: widget.info.tagName,
        cancelToken: _cancelToken,
        onProgress: (received, total) {
          if (!mounted) return;
          setState(() {
            _receivedBytes = received;
            if (total > 0) _totalBytes = total;
          });
        },
      );
      if (!mounted) return;
      _downloadedPath = path;
      await _launchInstaller(path);
    } catch (err) {
      if (!mounted || _cancelToken.isCancelled) return;
      setState(() {
        _phase = _DownloadPhase.failed;
        _errorMessage = err.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  Future<void> _launchInstaller(String path) async {
    final result = await installDownloadedApk(path);
    if (!mounted) return;
    switch (result) {
      case ApkInstallResult.launched:
        Navigator.of(context).pop();
      case ApkInstallResult.permissionRequired:
        setState(() => _phase = _DownloadPhase.needsPermission);
      case ApkInstallResult.unsupported:
      case ApkInstallResult.failed:
        setState(() {
          _phase = _DownloadPhase.failed;
          _errorMessage =
              AppLocalizations.of(context).s.setUpdateInstallLaunchFailed;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final progress = _totalBytes > 0
        ? (_receivedBytes / _totalBytes).clamp(0.0, 1.0)
        : null;
    final pctText = progress != null
        ? '${(progress * 100).round()}%'
        : l10n.s.setUpdateDownloadingPct;
    final sizeText = _totalBytes > 0
        ? '${_formatMb(_receivedBytes)} / ${_formatMb(_totalBytes)} MB'
        : '${_formatMb(_receivedBytes)} MB';

    return AlertDialog(
      title: Text(
        switch (_phase) {
          _DownloadPhase.downloading =>
            l10n.s.setUpdateDownloadingTitle(widget.info.tagName),
          _DownloadPhase.needsPermission => l10n.s.setUpdateNeedsPermTitle,
          _DownloadPhase.failed => l10n.s.setUpdateDlFailedTitle,
        },
      ),
      content: switch (_phase) {
        _DownloadPhase.downloading => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LinearProgressIndicator(value: progress),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(sizeText, style: Theme.of(context).textTheme.bodySmall),
                  Text(pctText, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ],
          ),
        _DownloadPhase.needsPermission => Text(l10n.s.setUpdateNeedsPermBody),
        _DownloadPhase.failed => Text(
            l10n.s.setUpdateDlFailedBody(
              _errorMessage ?? l10n.s.setUpdateNetworkErrorFallback,
            ),
          ),
      },
      actions: switch (_phase) {
        _DownloadPhase.downloading => [
            TextButton(
              onPressed: () {
                _cancelToken.cancel();
                Navigator.of(context).pop();
              },
              child: Text(l10n.s.commonCancel),
            ),
          ],
        _DownloadPhase.needsPermission => [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.s.setUpdateLaterBtn),
            ),
            FilledButton(
              onPressed: () {
                final path = _downloadedPath;
                if (path != null) {
                  _launchInstaller(path);
                } else {
                  _startDownload();
                }
              },
              child: Text(l10n.s.setUpdateRetryInstallBtn),
            ),
          ],
        _DownloadPhase.failed => [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.s.commonClose),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                launchUpdateUrlOrCopy(context, kPgyerDownloadPageUrl);
              },
              child: Text(l10n.s.setUpdateMirrorDlBtn),
            ),
            FilledButton(
              onPressed: _startDownload,
              child: Text(l10n.s.commonRetry),
            ),
          ],
      },
    );
  }
}
