import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
      message: '网络订阅与 WebDAV 设置已保存',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('网络订阅与 WebDAV 设置'),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('保存'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '为 M3U/JSON 订阅源与远程流媒体配置全局默认请求头与刷新策略。单个源可独立覆盖这些参数。',
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _uaCtrl,
            decoration: const InputDecoration(
              labelText: '默认 User-Agent（可选）',
              hintText: 'Mozilla/5.0 ...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _refererCtrl,
            decoration: const InputDecoration(
              labelText: '默认 Referer（防盗链，可选）',
              hintText: 'https://example.com/',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 18),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('订阅自动刷新周期'),
            subtitle: Text('每 $_refreshHours 小时检查更新'),
            trailing: DropdownButton<int>(
              value: _refreshHours,
              items: const [
                DropdownMenuItem(value: 1, child: Text('1 小时')),
                DropdownMenuItem(value: 6, child: Text('6 小时')),
                DropdownMenuItem(value: 12, child: Text('12 小时')),
                DropdownMenuItem(value: 24, child: Text('24 小时')),
                DropdownMenuItem(value: 72, child: Text('3 天')),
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
