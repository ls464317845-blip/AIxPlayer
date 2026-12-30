import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_providers.dart';
import 'library_page.dart';

/// Unified Resource Library tab combining Local and Network libraries via a
/// full-width segmented switcher at the top for comfortable one-handed use.
class ResourceHubPage extends ConsumerStatefulWidget {
  const ResourceHubPage({super.key});

  @override
  ConsumerState<ResourceHubPage> createState() => _ResourceHubPageState();
}

class _ResourceHubPageState extends ConsumerState<ResourceHubPage> {
  late LibraryScope _scope;

  @override
  void initState() {
    super.initState();
    final savedScope = ref.read(appPreferencesProvider).lastLibraryScope;
    _scope = savedScope == 'network'
        ? LibraryScope.network
        : LibraryScope.local;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<LibraryScope>(
                style: ButtonStyle(
                  visualDensity: VisualDensity.comfortable,
                  padding: WidgetStateProperty.all(
                    const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
                segments: [
                  ButtonSegment(
                    value: LibraryScope.local,
                    icon: const Icon(Icons.folder_outlined, size: 18),
                    label: Text(l10n.tabLocalLibrary),
                  ),
                  ButtonSegment(
                    value: LibraryScope.network,
                    icon: const Icon(Icons.cloud_outlined, size: 18),
                    label: Text(l10n.tabNetworkLibrary),
                  ),
                ],
                selected: {_scope},
                onSelectionChanged: (sel) {
                  final next = sel.first;
                  setState(() => _scope = next);
                  ref
                      .read(appPreferencesProvider.notifier)
                      .setLastLibraryScope(next.name);
                },
              ),
            ),
          ),
        ),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: LibraryPage(
              key: ValueKey(_scope),
              scope: _scope,
            ),
          ),
        ),
      ],
    );
  }
}
