import 'package:flutter/material.dart';

import '../../../core/config/pro_features.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/models/media_item.dart';
import '../../../core/models/source_config.dart';
import '../../../core/sources/media_source.dart';
import '../../../core/theme/app_themes.dart';

/// Represents a direct child folder inside the current directory view.
class FolderNodeEntry {
  const FolderNodeEntry({
    required this.name,
    required this.path,
    required this.recursiveItems,
    required this.directSubfolderNames,
  });

  final String name;
  final String path;
  final List<MediaItem> recursiveItems;
  final Set<String> directSubfolderNames;

  int get videoCount => recursiveItems.length;
  int get subfolderCount => directSubfolderNames.length;
  int get totalBytes =>
      recursiveItems.fold<int>(0, (sum, item) => sum + item.sizeBytes);
}

/// Result of slicing a flat [MediaItem] list at [currentFolderPath].
class DirectorySlice {
  const DirectorySlice({
    required this.folders,
    required this.directFiles,
  });

  final List<FolderNodeEntry> folders;
  final List<MediaItem> directFiles;
}

/// Builds direct subfolders and direct files for [currentFolderPath]
/// from [items] using each item's `relativePath`.
DirectorySlice buildDirectorySlice(
  List<MediaItem> items,
  String currentFolderPath,
) {
  final normalizedCurrent = _normalizeFolderPath(currentFolderPath);
  final prefix = normalizedCurrent.isEmpty ? '' : '$normalizedCurrent/';

  final folderBuckets = <String, List<MediaItem>>{};
  final folderSubfolders = <String, Set<String>>{};
  final directFiles = <MediaItem>[];

  for (final item in items) {
    final rel = _normalizeFolderPath(item.relativePath);
    if (rel.isEmpty) {
      if (normalizedCurrent.isEmpty) {
        directFiles.add(item);
      }
      continue;
    }

    final segments = rel.split('/').where((s) => s.isNotEmpty).toList();
    if (segments.length <= 1) {
      if (normalizedCurrent.isEmpty) {
        directFiles.add(item);
      }
      continue;
    }

    final dirPath = segments.sublist(0, segments.length - 1).join('/');
    if (dirPath == normalizedCurrent) {
      directFiles.add(item);
      continue;
    }

    if (normalizedCurrent.isNotEmpty && !dirPath.startsWith(prefix)) {
      continue;
    }

    final remainder =
        normalizedCurrent.isEmpty ? dirPath : dirPath.substring(prefix.length);
    final remSegments = remainder.split('/').where((s) => s.isNotEmpty).toList();
    if (remSegments.isEmpty) continue;

    final childName = remSegments.first;
    final childPath =
        normalizedCurrent.isEmpty ? childName : '$normalizedCurrent/$childName';

    folderBuckets.putIfAbsent(childPath, () => []).add(item);
    final subSet = folderSubfolders.putIfAbsent(childPath, () => <String>{});
    if (remSegments.length >= 2) {
      subSet.add(remSegments[1]);
    }
  }

  final folders = folderBuckets.entries.map((entry) {
    final name = entry.key.split('/').last;
    return FolderNodeEntry(
      name: name,
      path: entry.key,
      recursiveItems: List<MediaItem>.unmodifiable(entry.value),
      directSubfolderNames:
          Set<String>.unmodifiable(folderSubfolders[entry.key] ?? const {}),
    );
  }).toList()
    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  return DirectorySlice(
    folders: List<FolderNodeEntry>.unmodifiable(folders),
    directFiles: List<MediaItem>.unmodifiable(directFiles),
  );
}

String _normalizeFolderPath(String raw) {
  return raw
      .replaceAll('\\', '/')
      .trim()
      .replaceAll(RegExp(r'^/+|/+$'), '');
}

/// Extracts the normalized directory path containing [item], or `''` at root.
String extractItemFolderPath(MediaItem item) {
  final rel = _normalizeFolderPath(item.relativePath);
  if (rel.isEmpty) return '';
  final segments = rel.split('/').where((s) => s.isNotEmpty).toList();
  if (segments.length <= 1) return '';
  return segments.sublist(0, segments.length - 1).join('/');
}

/// Resolves the physical local directory path for [folder] using its items'
/// URIs and configured [sources], suitable for `.nomedia` hiding and rescanning.
String resolveLocalFolderAbsolutePath(
  FolderNodeEntry folder,
  List<SourceConfig> sources,
) {
  final folderRel = _normalizeFolderPath(folder.path);
  var hasPhasset = false;
  for (final item in folder.recursiveItems) {
    final rawUri = item.uri.trim();
    if (rawUri.isEmpty || rawUri.startsWith('content://')) continue;
    if (rawUri.startsWith('phasset://')) {
      hasPhasset = true;
      continue;
    }
    var fsPath = rawUri;
    if (rawUri.startsWith('file://')) {
      final parsed = Uri.tryParse(rawUri);
      if (parsed != null) {
        fsPath = Uri.decodeComponent(parsed.path);
      }
    }
    fsPath = fsPath.replaceAll('\\', '/');
    const privateMarker = '/PrivateMedia/';
    final privateIdx = fsPath.indexOf(privateMarker);
    if (privateIdx != -1) {
      final afterMarker = fsPath.substring(privateIdx + privateMarker.length);
      final slashIdx = afterMarker.indexOf('/');
      if (slashIdx > 0) {
        final privateRoot = fsPath.substring(
          0,
          privateIdx + privateMarker.length + slashIdx,
        );
        final folderParts =
            folderRel.split('/').where((e) => e.isNotEmpty).toList();
        if (folderParts.length <= 1) {
          return privateRoot;
        }
        return '$privateRoot/${folderParts.sublist(1).join('/')}';
      }
    }
    final itemRel = _normalizeFolderPath(item.relativePath);
    if (itemRel.isNotEmpty) {
      if (fsPath.endsWith('/$itemRel')) {
        final rootPrefix = fsPath.substring(0, fsPath.length - itemRel.length - 1);
        return rootPrefix.isEmpty ? '/$folderRel' : '$rootPrefix/$folderRel';
      }
      if (fsPath.endsWith(itemRel) && fsPath.length >= itemRel.length) {
        final rootPrefix = fsPath
            .substring(0, fsPath.length - itemRel.length)
            .replaceAll(RegExp(r'/+$'), '');
        return rootPrefix.isEmpty ? '/$folderRel' : '$rootPrefix/$folderRel';
      }
    }
  }

  if (hasPhasset) {
    return 'phasset-album://$folderRel';
  }

  final firstSourceId = folder.recursiveItems.firstOrNull?.sourceId;
  final cfg = firstSourceId == null
      ? null
      : sources.where((s) => s.id == firstSourceId).firstOrNull;
  if (cfg != null &&
      cfg.rootPath.trim().isNotEmpty &&
      cfg.rootPath != kDefaultDeviceMediaRoot) {
    final cleanRoot = cfg.rootPath
        .replaceAll('\\', '/')
        .trim()
        .replaceAll(RegExp(r'/+$'), '');
    if (cleanRoot.isNotEmpty && !cleanRoot.startsWith('content://')) {
      return '$cleanRoot/$folderRel';
    }
  }

  return '/storage/emulated/0/$folderRel';
}

/// Apple-inspired theme-adaptive folder icon with soft Morandi-slate blending,
/// smooth organic tab, subtle depth shadow, and translucent play glyph.
class IosFolderIcon extends StatelessWidget {
  const IosFolderIcon({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = theme.colorScheme.primary;
    return SizedBox(
      width: size,
      height: size * 0.84,
      child: CustomPaint(
        painter: _IosFolderPainter(isDark: isDark, accent: accent),
      ),
    );
  }
}

class _IosFolderPainter extends CustomPainter {
  const _IosFolderPainter({
    required this.isDark,
    required this.accent,
  });

  final bool isDark;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final baseSlate =
        isDark ? const Color(0xFF5D6B7A) : const Color(0xFF7B8C9E);
    final tabColor = Color.lerp(baseSlate, accent, isDark ? 0.28 : 0.32)!;
    final bodyTop = Color.lerp(
      isDark ? const Color(0xFF8394A6) : const Color(0xFFA2B4C7),
      accent,
      isDark ? 0.34 : 0.38,
    )!;
    final bodyBottom = Color.lerp(
      isDark ? const Color(0xFF5A6B7D) : const Color(0xFF75899E),
      accent,
      isDark ? 0.40 : 0.42,
    )!;

    // 1. Back tab silhouette with soft organic curve
    final tabPath = Path()
      ..moveTo(0, h * 0.20)
      ..quadraticBezierTo(0, 0, w * 0.16, 0)
      ..lineTo(w * 0.35, 0)
      ..cubicTo(w * 0.43, 0, w * 0.46, h * 0.05, w * 0.50, h * 0.11)
      ..lineTo(w * 0.53, h * 0.14)
      ..lineTo(w * 0.84, h * 0.14)
      ..quadraticBezierTo(w, h * 0.14, w, h * 0.30)
      ..lineTo(w, h * 0.84)
      ..quadraticBezierTo(w, h, w * 0.84, h)
      ..lineTo(w * 0.16, h)
      ..quadraticBezierTo(0, h, 0, h * 0.84)
      ..close();

    canvas.drawPath(tabPath, Paint()..color = tabColor);

    // 2. Front folder body with soft shadow & theme-blended gradient
    final bodyRect = RRect.fromLTRBR(
      0,
      h * 0.21,
      w,
      h,
      Radius.circular(w * 0.16),
    );
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: isDark ? 0.28 : 0.12)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5);
    canvas.drawRRect(bodyRect.shift(const Offset(0, 1.2)), shadowPaint);

    final bodyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [bodyTop, bodyBottom],
      ).createShader(bodyRect.outerRect);
    canvas.drawRRect(bodyRect, bodyPaint);

    // 3. Subtle inner top sheen
    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: isDark ? 0.24 : 0.42)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(w * 0.12, h * 0.225),
      Offset(w * 0.88, h * 0.225),
      highlightPaint,
    );

    // 4. Delicate translucent play glyph in lower-right
    final cx = w * 0.75;
    final cy = h * 0.74;
    final r = w * 0.095;
    final playPath = Path()
      ..moveTo(cx - r * 0.55, cy - r * 0.75)
      ..lineTo(cx + r * 0.85, cy)
      ..lineTo(cx - r * 0.55, cy + r * 0.75)
      ..close();
    canvas.drawPath(
      playPath,
      Paint()..color = Colors.white.withValues(alpha: isDark ? 0.34 : 0.48),
    );
  }

  @override
  bool shouldRepaint(covariant _IosFolderPainter oldDelegate) =>
      oldDelegate.isDark != isDark || oldDelegate.accent != accent;
}

/// Interactive breadcrumb bar shown when browsing inside a subfolder.
class FolderBreadcrumbBar extends StatelessWidget {
  const FolderBreadcrumbBar({
    super.key,
    required this.rootLabel,
    required this.currentPath,
    required this.onNavigate,
  });

  final String rootLabel;
  final String currentPath;
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final segments = _normalizeFolderPath(currentPath)
        .split('/')
        .where((s) => s.isNotEmpty)
        .toList(growable: false);

    final parentPath = segments.length <= 1
        ? ''
        : segments.sublist(0, segments.length - 1).join('/');

    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: tokens.hairlineSeparator, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: l10n.s.libFolderGoUp,
            visualDensity: VisualDensity.compact,
            onPressed: () => onNavigate(parentPath),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
          ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _BreadcrumbChip(
                    label: rootLabel,
                    isCurrent: segments.isEmpty,
                    accent: accent,
                    muted: tokens.mutedText,
                    onTap: () => onNavigate(''),
                  ),
                  for (var i = 0; i < segments.length; i++) ...[
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 16,
                      color: tokens.mutedText,
                    ),
                    _BreadcrumbChip(
                      label: segments[i],
                      isCurrent: i == segments.length - 1,
                      accent: accent,
                      muted: tokens.mutedText,
                      onTap: i == segments.length - 1
                          ? null
                          : () => onNavigate(
                                segments.sublist(0, i + 1).join('/'),
                              ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BreadcrumbChip extends StatelessWidget {
  const _BreadcrumbChip({
    required this.label,
    required this.isCurrent,
    required this.accent,
    required this.muted,
    required this.onTap,
  });

  final String label;
  final bool isCurrent;
  final Color accent;
  final Color muted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w500,
            color: isCurrent ? accent : muted,
          ),
        ),
      ),
    );
  }
}

/// List tile rendering a folder with [IosFolderIcon], video/subfolder counts,
/// optional gallery-hide lock badge, and a `⋮` context menu.
class FolderListTile extends StatelessWidget {
  const FolderListTile({
    super.key,
    required this.folder,
    required this.sizeText,
    required this.onOpen,
    required this.onPlayAll,
    required this.onBatchSelect,
    this.isHiddenFromGallery = false,
    this.showFolderLockProBadge = false,
    this.onToggleHideFromGallery,
    this.showUploadToNasProBadge = false,
    this.onUploadToNas,
  });

  final FolderNodeEntry folder;
  final String sizeText;
  final VoidCallback onOpen;
  final VoidCallback onPlayAll;
  final VoidCallback onBatchSelect;
  final bool isHiddenFromGallery;
  final bool showFolderLockProBadge;
  final VoidCallback? onToggleHideFromGallery;
  final bool showUploadToNasProBadge;
  final VoidCallback? onUploadToNas;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final subInfo = folder.subfolderCount > 0
        ? l10n.s.libFolderSubInfoWithSubs(
            '${folder.videoCount}',
            '${folder.subfolderCount}',
            sizeText,
          )
        : l10n.s.libFolderSubInfo('${folder.videoCount}', sizeText);

    return InkWell(
      onTap: onOpen,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                const IosFolderIcon(size: 42),
                if (isHiddenFromGallery)
                  PositionedDirectional(
                    end: -4,
                    bottom: -4,
                    child: Container(
                      key: ValueKey('folder_lock_badge_${folder.path}'),
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: accent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: tokens.groupedBackground,
                          width: 1.5,
                        ),
                      ),
                      child: Icon(
                        Icons.lock_rounded,
                        size: 11,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          folder.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (isHiddenFromGallery) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1.5,
                          ),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.visibility_off_outlined,
                                size: 11,
                                color: accent,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                l10n.s.libFolderAppOnlyBadge,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: accent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subInfo,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: tokens.mutedText,
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuButton<String>(
              key: ValueKey('folder_menu_${folder.path}'),
              tooltip: l10n.s.libFolderActions,
              color: tokens.cardBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              icon: Icon(
                Icons.more_vert_rounded,
                size: 20,
                color: tokens.mutedText,
              ),
              onSelected: (action) {
                switch (action) {
                  case 'open':
                    onOpen();
                  case 'play':
                    onPlayAll();
                  case 'select':
                    onBatchSelect();
                  case 'upload_nas':
                    onUploadToNas?.call();
                  case 'toggle_hide':
                    onToggleHideFromGallery?.call();
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: 'open',
                  child: Row(
                    children: [
                      const Icon(Icons.folder_open_rounded, size: 18),
                      const SizedBox(width: 10),
                      Text(l10n.s.libFolderOpen),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'play',
                  child: Row(
                    children: [
                      const Icon(Icons.play_circle_outline_rounded, size: 18),
                      const SizedBox(width: 10),
                      Text(l10n.s.libFolderPlayAll),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'select',
                  child: Row(
                    children: [
                      const Icon(Icons.checklist_rounded, size: 18),
                      const SizedBox(width: 10),
                      Text(l10n.s.batchSelect),
                    ],
                  ),
                ),
                if (onUploadToNas != null)
                  PopupMenuItem(
                    value: 'upload_nas',
                    child: Row(
                      children: [
                        Icon(
                          Icons.cloud_upload_outlined,
                          size: 18,
                          color: accent,
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            l10n.s.nasUploadFolderActionLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (showUploadToNasProBadge) ...[
                          const SizedBox(width: 6),
                          const ProBadge(),
                        ],
                      ],
                    ),
                  ),
                if (onToggleHideFromGallery != null)
                  PopupMenuItem(
                    value: 'toggle_hide',
                    child: Row(
                      children: [
                        Icon(
                          isHiddenFromGallery
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          size: 18,
                          color: accent,
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            isHiddenFromGallery
                                ? l10n.s.libFolderUnhideMenu
                                : l10n.s.libFolderHideMenu,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (showFolderLockProBadge && !isHiddenFromGallery) ...[
                          const SizedBox(width: 6),
                          const ProBadge(),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
