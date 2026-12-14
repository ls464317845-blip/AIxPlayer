import 'package:flutter/material.dart';

import 'library_page.dart';

/// Unified Resource Library tab combining Local and Network libraries via a
/// compact segmented switcher at the top.
class ResourceHubPage extends StatefulWidget {
  const ResourceHubPage({super.key});

  @override
  State<ResourceHubPage> createState() => _ResourceHubPageState();
}

class _ResourceHubPageState extends State<ResourceHubPage> {
  LibraryScope _scope = LibraryScope.local;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: SegmentedButton<LibraryScope>(
              segments: const [
                ButtonSegment(
                  value: LibraryScope.local,
                  icon: Icon(Icons.folder_outlined, size: 18),
                  label: Text('本地库'),
                ),
                ButtonSegment(
                  value: LibraryScope.network,
                  icon: Icon(Icons.cloud_outlined, size: 18),
                  label: Text('网络库'),
                ),
              ],
              selected: {_scope},
              onSelectionChanged: (sel) => setState(() => _scope = sel.first),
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
