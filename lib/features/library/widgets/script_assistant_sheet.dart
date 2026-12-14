import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../core/models/media_item.dart';
import '../../../core/models/source_config.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/sources/remote/remote_feed_source.dart';
import '../../../core/sources/script/script_media_source.dart';

/// Result returned by [ScriptAssistantSheet] after sandbox verification.
class ScriptAssistantResult {
  const ScriptAssistantResult({
    required this.mode,
    required this.scriptCode,
    required this.format,
    required this.headers,
    required this.targetUrl,
  });

  final String mode;
  final String scriptCode;
  final String format;
  final Map<String, String> headers;
  final String targetUrl;
}

/// Interactive AI wizard to generate or repair a `ScriptMediaSource` or
/// `RemoteFeedSource` from a user-supplied URL and preview sandbox output.
class ScriptAssistantSheet extends ConsumerStatefulWidget {
  const ScriptAssistantSheet({
    super.key,
    this.initialUrl = '',
    this.existingScript = '',
  });

  final String initialUrl;
  final String existingScript;

  @override
  ConsumerState<ScriptAssistantSheet> createState() =>
      _ScriptAssistantSheetState();
}

class _ScriptAssistantSheetState extends ConsumerState<ScriptAssistantSheet> {
  late final TextEditingController _urlCtrl;
  late final TextEditingController _scriptCtrl;

  bool _busy = false;
  String _mode = 'script';
  String _format = 'auto';
  Map<String, String> _headers = const {};
  String _explanation = '';
  String _lastError = '';
  String _cachedSample = '';
  List<MediaItem> _previewItems = const [];

  @override
  void initState() {
    super.initState();
    _urlCtrl = TextEditingController(text: widget.initialUrl);
    _scriptCtrl = TextEditingController(text: widget.existingScript);
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    _scriptCtrl.dispose();
    super.dispose();
  }

  Future<void> _generateAndVerify({bool useLastError = false}) async {
    final targetUrl = _urlCtrl.text.trim();
    if (targetUrl.isEmpty) {
      setState(() => _lastError = '请先输入目标网页或接口 URL');
      return;
    }

    setState(() {
      _busy = true;
      _previewItems = const [];
      if (!useLastError) _lastError = '';
    });

    try {
      if (_cachedSample.isEmpty || !useLastError) {
        final uri = Uri.parse(targetUrl);
        final resp = await http.get(uri).timeout(const Duration(seconds: 12));
        if (resp.statusCode >= 400) {
          throw StateError('抓取目标页面失败 (HTTP ${resp.statusCode})');
        }
        _cachedSample = utf8.decode(resp.bodyBytes);
      }

      final llm = ref.read(localLlmClientProvider);
      final config = ref.read(appPreferencesProvider).llmConfig;
      final generated = await llm.generateOrRepairSourceScript(
        config: config,
        targetUrl: targetUrl,
        samplePayload: _cachedSample,
        existingScript: _scriptCtrl.text.trim(),
        lastError: useLastError ? _lastError : '',
      );

      _mode = generated.mode;
      _format = generated.format;
      _headers = generated.headers;
      _explanation = generated.explanation;
      _scriptCtrl.text = generated.scriptCode;

      await _runSandboxPreview(targetUrl);
    } catch (e) {
      if (!mounted) return;
      setState(() => _lastError = '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _runSandboxPreview(String targetUrl) async {
    if (_mode == 'remoteFeed') {
      final items = RemoteFeedSource.parseFeedBody(
        body: _cachedSample,
        sourceId: 'preview',
        baseHeaders: _headers,
      );
      if (items.isEmpty) {
        throw StateError('标准订阅解析未命中任何视频条目');
      }
      if (!mounted) return;
      setState(() {
        _previewItems = items.take(5).toList(growable: false);
        _lastError = '';
      });
      return;
    }

    final policy =
        ref.read(appPreferencesProvider).scriptEngineSettings.toSandboxPolicy();
    final source = ScriptMediaSource(
      SourceConfig(
        id: 'preview',
        name: 'AI 试跑预览',
        type: MediaSourceType.script,
        rootPath: targetUrl,
        extraConfigJson: ScriptSourceConfig(
          scriptCode: _scriptCtrl.text,
          headers: _headers,
        ).toJsonString(),
      ),
      policy: policy,
    );
    try {
      final items = await source.fetchPage(page: 1);
      if (items.isEmpty) {
        throw StateError('脚本试跑返回空列表');
      }
      if (!mounted) return;
      setState(() {
        _previewItems = items.take(5).toList(growable: false);
        _lastError = '';
      });
    } finally {
      await source.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.viewInsetsOf(context).bottom + 16,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_awesome),
                  const SizedBox(width: 8),
                  Text(
                    'AI 脚本生成与修复助手',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _urlCtrl,
                decoration: const InputDecoration(
                  labelText: '目标网址或接口 URL',
                  hintText: 'https://example.com/videos',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _scriptCtrl,
                maxLines: 6,
                decoration: const InputDecoration(
                  labelText: '扩展脚本草稿（可手动微调）',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: _busy ? null : () => _generateAndVerify(),
                    icon: const Icon(Icons.bolt),
                    label: Text(_busy ? '分析试跑中...' : '抓取样本并 AI 生成'),
                  ),
                  if (_lastError.isNotEmpty)
                    OutlinedButton.icon(
                      onPressed: _busy
                          ? null
                          : () => _generateAndVerify(useLastError: true),
                      icon: const Icon(Icons.refresh),
                      label: const Text('带报错重试修复'),
                    ),
                ],
              ),
              if (_explanation.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text('AI 说明：$_explanation', style: const TextStyle(fontSize: 12)),
              ],
              if (_lastError.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  _lastError,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              if (_previewItems.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text('沙箱试跑命中 ${_previewItems.length} 条预览：'),
                for (final item in _previewItems)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(item.title, maxLines: 1),
                    subtitle: Text(item.uri, maxLines: 1),
                  ),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                      ScriptAssistantResult(
                        mode: _mode,
                        scriptCode: _scriptCtrl.text,
                        format: _format,
                        headers: _headers,
                        targetUrl: _urlCtrl.text.trim(),
                      ),
                    );
                  },
                  child: const Text('确认应用此配置'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
