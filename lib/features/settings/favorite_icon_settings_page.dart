import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../core/config/pro_features.dart';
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
    if (!ref.read(proEntitlementProvider).canUseCustomFavoriteIcon) {
      await showProFeatureDialog(
        context,
        featureName: '自定义收藏图标',
        description:
            '导入本地图片作为收藏图标将在 Pro 版本中开放。内置多种精致图标样式均可免费使用。',
      );
      return;
    }
    if (kIsWeb) {
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message: 'Web 预览暂不支持本地图片导入',
      );
      return;
    }
    final result = await FilePicker.pickFiles(
      type: FileType.image,
      dialogTitle: '选择自定义收藏图标',
    );
    final path = result.singleOrNull?.path;
    if (path == null || path.isEmpty) return;

    final savedPath = await importCustomFavoriteIcon(path);
    if (savedPath == null) return;
    notifier.setCustomFavoriteIconPath(savedPath);
    if (!context.mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: '已导入并应用自定义收藏图标',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final tokens = AppThemeTokens.of(context);
    final accent = Theme.of(context).colorScheme.primary;

    final builtInStyles = FavoriteIconStyle.values
        .where((s) => s != FavoriteIconStyle.custom)
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(title: const Text('收藏图标样式')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: Text(
              '内置柔和图标',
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
                      builtInStyles[i].label,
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
              '自定义导入图标',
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
                  title: const Text(
                    '从相册导入图标（PNG / JPG）',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    prefs.customFavoriteIconPath != null
                        ? '已导入自定义图标，点击可重新选择'
                        : '推荐使用透明背景 PNG 图标',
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
                      '清除自定义图标并恢复默认',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 14,
                      ),
                    ),
                    onTap: () {
                      notifier.setCustomFavoriteIconPath(null);
                      notifier.setFavoriteIconStyle(FavoriteIconStyle.star);
                    },
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
