import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_providers.dart';
import '../../core/ui/quick_snackbar.dart';

/// Settings page for WebDAV and standard M3U / JSON remote feed subscriptions.
class NetworkFeedSettingsPage extends ConsumerStatefulWidget {
  const NetworkFeedSettingsPage({super.key});

  @override
  ConsumerState<NetworkFeedSettingsPage> createState() =>
      _NetworkFeedSettingsPageState();
}

class _NetworkFeedSettingsPageState
    extends ConsumerState<NetworkFeedSettingsPage> {
  late final TextEditingController _uaCtrl;
  late final TextEditingController _refererCtrl;
  late int _refreshHours;

  @override
  void initState() {
    super.initState();
    final current = ref.read(appPreferencesProvider).networkFeedSettings;
    _uaCtrl = TextEditingController(text: current.defaultUserAgent);
    _refererCtrl = TextEditingController(text: current.defaultReferer);
    _refreshHours = current.autoRefreshHours;
  }

  @override
  void dispose() {
    _uaCtrl.dispose();
    _refererCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final next = NetworkFeedSettings(
      defaultUserAgent: _uaCtrl.text.trim(),
      defaultReferer: _refererCtrl.text.trim(),
      autoRefreshHours: _refreshHours,
    );
    ref.read(appPreferencesProvider.notifier).setNetworkFeedSettings(next);
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: AppLocalizations.of(context).s.setNetFeedSavedSnack,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.s.setNetFeedTitle),
        actions: [
          TextButton(
            onPressed: _save,
            child: Text(l10n.s.commonSave),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.s.setNetFeedIntro),
          const SizedBox(height: 16),
          TextField(
            controller: _uaCtrl,
            decoration: InputDecoration(
              labelText: l10n.s.setNetFeedUaLabel,
              hintText: 'Mozilla/5.0 ...',
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _refererCtrl,
            decoration: InputDecoration(
              labelText: l10n.s.setNetFeedRefererLabel,
              hintText: 'https://example.com/',
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 18),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.s.setNetFeedRefreshTitle),
            subtitle: Text(l10n.s.setNetFeedRefreshSub('$_refreshHours')),
            trailing: DropdownButton<int>(
              value: _refreshHours,
              items: [
                DropdownMenuItem(value: 1, child: Text(l10n.s.setNetFeedHoursUnit('1'))),
                DropdownMenuItem(value: 6, child: Text(l10n.s.setNetFeedHoursUnit('6'))),
                DropdownMenuItem(value: 12, child: Text(l10n.s.setNetFeedHoursUnit('12'))),
                DropdownMenuItem(value: 24, child: Text(l10n.s.setNetFeedHoursUnit('24'))),
                DropdownMenuItem(value: 72, child: Text(l10n.s.setNetFeedDaysUnit('3'))),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _refreshHours = v);
              },
            ),
          ),
        ],
      ),
    );
  }
}
