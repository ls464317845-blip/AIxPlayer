import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../core/ui/quick_snackbar.dart';

/// Settings page for the QuickJS extension script sandbox engine.
class ScriptEngineSettingsPage extends ConsumerStatefulWidget {
  const ScriptEngineSettingsPage({super.key});

  @override
  ConsumerState<ScriptEngineSettingsPage> createState() =>
      _ScriptEngineSettingsPageState();
}

class _ScriptEngineSettingsPageState
    extends ConsumerState<ScriptEngineSettingsPage> {
  late bool _enabled;
  late int _timeoutSeconds;
  late int _maxRequests;
  late final TextEditingController _domainsCtrl;

  @override
  void initState() {
    super.initState();
    final current = ref.read(appPreferencesProvider).scriptEngineSettings;
    _enabled = current.enabled;
    _timeoutSeconds = current.timeoutSeconds;
    _maxRequests = current.maxRequestsPerRun;
    _domainsCtrl = TextEditingController(text: current.allowedDomains.join('\n'));
  }

  @override
  void dispose() {
    _domainsCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final domains = _domainsCtrl.text
        .split(RegExp(r'[\n,]+'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList(growable: false);
    final next = ScriptEngineSettings(
      enabled: _enabled,
      timeoutSeconds: _timeoutSeconds,
      maxRequestsPerRun: _maxRequests,
      allowedDomains: domains,
    );
    ref.read(appPreferencesProvider.notifier).setScriptEngineSettings(next);
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: 'JS 扩展脚本引擎设置已保存',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JS 扩展脚本引擎设置'),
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
          if (kIsWeb)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Text('Web 预览环境不支持 QuickJS 引擎，脚本源仅在客户端可用。'),
              ),
            ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('启用 QuickJS 扩展脚本引擎'),
            subtitle: const Text('关闭后将禁止执行任何 JS 插件脚本，并在添加源中隐藏脚本入口'),
            value: _enabled,
            onChanged: (v) => setState(() => _enabled = v),
          ),
          const Divider(),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('单次脚本执行超时'),
            subtitle: Text('$_timeoutSeconds 秒'),
            trailing: DropdownButton<int>(
              value: _timeoutSeconds,
              items: const [
                DropdownMenuItem(value: 5, child: Text('5 秒')),
                DropdownMenuItem(value: 10, child: Text('10 秒（默认）')),
                DropdownMenuItem(value: 20, child: Text('20 秒')),
                DropdownMenuItem(value: 30, child: Text('30 秒')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _timeoutSeconds = v);
              },
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('单次执行最大网络请求数'),
            subtitle: Text('最多 $_maxRequests 次 HTTP 请求（防死循环刷接口）'),
            trailing: DropdownButton<int>(
              value: _maxRequests,
              items: const [
                DropdownMenuItem(value: 5, child: Text('5 次')),
                DropdownMenuItem(value: 15, child: Text('15 次（默认）')),
                DropdownMenuItem(value: 30, child: Text('30 次')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _maxRequests = v);
              },
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _domainsCtrl,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: '域名白名单（留空不限制，每行或逗号分隔）',
              hintText: 'example.com\ncdn.example.org',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}
