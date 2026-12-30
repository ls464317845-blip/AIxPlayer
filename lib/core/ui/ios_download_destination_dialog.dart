import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../providers/app_providers.dart';

Future<IosDownloadSaveLocation?> resolveIosDestination(
  BuildContext context,
  WidgetRef ref,
) async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.iOS) {
    return IosDownloadSaveLocation.photos;
  }
  final saved = ref.read(appPreferencesProvider).iosDownloadSaveLocation;
  if (saved != IosDownloadSaveLocation.ask) return saved;
  final choice =
      await showDialog<({IosDownloadSaveLocation location, bool remember})>(
        context: context,
        builder: (_) => const _IosDownloadDestinationDialog(),
      );
  if (choice == null) return null;
  if (choice.remember && context.mounted) {
    ref
        .read(appPreferencesProvider.notifier)
        .setIosDownloadSaveLocation(choice.location);
  }
  return choice.location;
}

/// Formats a user-facing destination label after saving a video.
String formatDownloadDestinationLabel(String savedUri) {
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
    if (savedUri.contains('/PrivateMedia/私密下载/')) {
      return IosDownloadSaveLocation.privateMedia.label;
    }
    return savedUri.startsWith('phasset://') ? '系统相册' : '文件 App · AIxPlayer';
  }
  return 'Movies/AIxPlayer';
}

/// Formats a user-facing destination label before starting a download.
String formatPendingDownloadTargetLabel(IosDownloadSaveLocation destination) {
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
    return destination.label;
  }
  return 'Movies/AIxPlayer';
}

class _IosDownloadDestinationDialog extends StatefulWidget {
  const _IosDownloadDestinationDialog();

  @override
  State<_IosDownloadDestinationDialog> createState() =>
      _IosDownloadDestinationDialogState();
}

class _IosDownloadDestinationDialogState
    extends State<_IosDownloadDestinationDialog> {
  var _location = IosDownloadSaveLocation.photos;
  bool _remember = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final s = l10n.s;
    final accent = Theme.of(context).colorScheme.primary;
    return AlertDialog(
      scrollable: true,
      title: Text(s.iosDestDialogTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final loc in IosDownloadSaveLocation.values)
            if (loc != IosDownloadSaveLocation.ask)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _DestinationOptionTile(
                  icon: switch (loc) {
                    IosDownloadSaveLocation.photos =>
                      Icons.photo_library_outlined,
                    IosDownloadSaveLocation.privateMedia => Icons.lock_outline,
                    _ => Icons.folder_outlined,
                  },
                  title: loc.localizedLabel(l10n),
                  subtitle: loc.localizedSubtitle(l10n),
                  selected: _location == loc,
                  accent: accent,
                  onTap: () => setState(() => _location = loc),
                ),
              ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _remember,
            onChanged: (v) => setState(() => _remember = v ?? true),
            title: Text(s.iosDestRemember, style: const TextStyle(fontSize: 14)),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(s.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(
            context,
          ).pop((location: _location, remember: _remember)),
          child: Text(s.commonConfirm),
        ),
      ],
    );
  }
}

class _DestinationOptionTile extends StatelessWidget {
  const _DestinationOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? accent
                : Theme.of(context).dividerColor.withValues(alpha: 0.4),
            width: selected ? 1.5 : 1,
          ),
          color: selected ? accent.withValues(alpha: 0.08) : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: selected ? accent : null),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            if (selected)
              Icon(Icons.check_circle_rounded, color: accent, size: 20),
          ],
        ),
      ),
    );
  }
}
