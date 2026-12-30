import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/pro_features.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_themes.dart';
import '../../core/ui/custom_icon_storage.dart';
import '../../core/ui/quick_snackbar.dart';
import '../feed/widgets/favorite_icon_widget.dart';

/// Sub-page under Settings -> 高级功能 -> 收藏图标样式, allowing users to
/// choose from built-in soft icon styles or import a custom image icon.
class FavoriteIconSettingsPage extends ConsumerWidget {
  const FavoriteIconSettingsPage({super.key});

  Future<void> _importCustomIcon(
    BuildContext context,
    WidgetRef ref,
    AppPreferencesNotifier notifier,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (!ref.read(proEntitlementProvider).canUseCustomFavoriteIcon) {
      await showProFeatureDialog(
        context,
        featureName: l10n.s.setFavIconCustomFeatureName,
        description: l10n.s.setFavIconCustomProDesc,
      );
      return;
    }
    if (kIsWeb) {
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message: l10n.s.setFavIconWebUnsupported,
      );
      return;
    }
    final result = await FilePicker.pickFiles(
      type: FileType.image,
      dialogTitle: l10n.s.setFavIconPickerTitle,
    );
    final path = result.singleOrNull?.path;
    if (path == null || path.isEmpty) return;

    final savedPath = await importCustomFavoriteIcon(path);
    if (savedPath == null) return;
    notifier.setCustomFavoriteIconPath(savedPath);
    if (!context.mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: l10n.s.setFavIconImportedSnack,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;

    final builtInStyles = FavoriteIconStyle.values
        .where(
          (s) =>
              s != FavoriteIconStyle.custom && s != FavoriteIconStyle.hidden,
        )
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.s.setFavIconTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: Text(
              l10n.s.setFavIconBuiltinSection,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: tokens.mutedText,
              ),
            ),
          ),
          Material(
            color: tokens.cardBackground,
            borderRadius: BorderRadius.circular(14),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < builtInStyles.length; i++) ...[
                  if (i > 0)
                    Divider(
                      height: 1,
                      indent: 56,
                      color: tokens.hairlineSeparator,
                    ),
                  ListTile(
                    key: Key('favorite_icon_style_${builtInStyles[i].name}'),
                    leading: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FavoriteIconWidget(
                          style: builtInStyles[i],
                          isFavorite: false,
                          size: 22,
                          unfavoritedColor: tokens.mutedText,
                        ),
                        const SizedBox(width: 8),
                        FavoriteIconWidget(
                          style: builtInStyles[i],
                          isFavorite: true,
                          size: 22,
                        ),
                      ],
                    ),
                    title: Text(
                      builtInStyles[i].localizedLabel(l10n),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: prefs.favoriteIconStyle == builtInStyles[i]
                        ? Icon(Icons.check_circle_rounded, color: accent)
                        : null,
                    onTap: () =>
                        notifier.setFavoriteIconStyle(builtInStyles[i]),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: Text(
              l10n.s.setFavIconCustomSection,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: tokens.mutedText,
              ),
            ),
          ),
          Material(
            color: tokens.cardBackground,
            borderRadius: BorderRadius.circular(14),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  key: const Key('favorite_icon_import_custom'),
                  leading: prefs.customFavoriteIconPath != null
                      ? FavoriteIconWidget(
                          style: FavoriteIconStyle.custom,
                          customPath: prefs.customFavoriteIconPath,
                          isFavorite: true,
                          size: 28,
                        )
                      : Icon(
                          Icons.add_photo_alternate_outlined,
                          color: accent,
                        ),
                  title: Text(
                    l10n.s.setFavIconImportRowTitle,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    prefs.customFavoriteIconPath != null
                        ? l10n.s.setFavIconImportSelectedSub
                        : l10n.s.setFavIconImportEmptySub,
                    style: TextStyle(fontSize: 12, color: tokens.mutedText),
                  ),
                  trailing: prefs.favoriteIconStyle == FavoriteIconStyle.custom
                      ? Icon(Icons.check_circle_rounded, color: accent)
                      : Icon(
                          Icons.chevron_right_rounded,
                          color: tokens.mutedText,
                        ),
                  onTap: () => _importCustomIcon(context, ref, notifier),
                ),
                if (prefs.customFavoriteIconPath != null) ...[
                  Divider(
                    height: 1,
                    indent: 56,
                    color: tokens.hairlineSeparator,
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.delete_outline_rounded,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    title: Text(
                      l10n.s.setFavIconClearRestore,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 14,
                      ),
                    ),
                    onTap: () {
                      notifier.setCustomFavoriteIconPath(null);
                      notifier.setFavoriteIconStyle(FavoriteIconStyle.heart);
                    },
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: Text(
              l10n.s.setFavIconDisplayModeSection,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: tokens.mutedText,
              ),
            ),
          ),
          Material(
            color: tokens.cardBackground,
            borderRadius: BorderRadius.circular(14),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              key: const Key('favorite_icon_style_hidden'),
              leading: Icon(
                Icons.visibility_off_outlined,
                color: prefs.favoriteIconStyle == FavoriteIconStyle.hidden
                    ? accent
                    : tokens.mutedText,
              ),
              title: Text(
                l10n.s.favIconHidden,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                l10n.s.setFavIconHiddenSub,
                style: TextStyle(fontSize: 12, color: tokens.mutedText),
              ),
              trailing: prefs.favoriteIconStyle == FavoriteIconStyle.hidden
                  ? Icon(Icons.check_circle_rounded, color: accent)
                  : null,
              onTap: () =>
                  notifier.setFavoriteIconStyle(FavoriteIconStyle.hidden),
            ),
          ),
        ],
      ),
    );
  }
}
