import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/models/media_item.dart';
import '../../../core/models/source_config.dart';
import '../../../core/sources/media_source.dart';

/// Result returned when the user submits [AddSourceDialog].
///
/// When editing an existing SMB source, [password] is `null` if the user left
/// the password field blank (meaning keep the existing saved password).
class AddSourceResult {
  const AddSourceResult({
    required this.config,
    this.password,
  });

  final SourceConfig config;
  final String? password;
}

/// Dialog allowing users to add or edit a Local Directory or an SMB v2/v3 share.
class AddSourceDialog extends StatefulWidget {
  const AddSourceDialog({
    super.key,
    this.initialConfig,
    this.defaultType = MediaSourceType.local,
    this.lockType = false,
    this.onTestSmbConnection,
  });

  final SourceConfig? initialConfig;
  final MediaSourceType defaultType;
  final bool lockType;
  final Future<String?> Function(SourceConfig config, String password)?
      onTestSmbConnection;

  @override
  State<AddSourceDialog> createState() => _AddSourceDialogState();
}

class _AddSourceDialogState extends State<AddSourceDialog> {
  late MediaSourceType _type;
  late final TextEditingController _nameCtrl;
  late final TextEditingController _pathCtrl;
  late final TextEditingController _hostCtrl;
  late final TextEditingController _portCtrl;
  late final TextEditingController _shareCtrl;
  late final TextEditingController _userCtrl;
  final _passCtrl = TextEditingController();
  late final TextEditingController _domainCtrl;
  late final TextEditingController _refererCtrl;
  String _feedFormat = 'auto';
  bool _testing = false;
  String? _testStatus;
  bool _testSuccess = false;

  bool get _isEditing => widget.initialConfig != null;

  Future<void> _runConnectionTest() async {
    final host = _hostCtrl.text.trim();
    final share = _shareCtrl.text.trim();
    if (host.isEmpty || share.isEmpty || widget.onTestSmbConnection == null) {
      setState(() {
        _testStatus = '请先填写主机地址和共享名';
        _testSuccess = false;
      });
      return;
    }
    setState(() {
      _testing = true;
      _testStatus = '正在测试连接…';
      _testSuccess = false;
    });
    final cfg = SourceConfig(
      id: widget.initialConfig?.id ?? 'test_smb',
      name: _nameCtrl.text.trim().isEmpty ? '$host/$share' : _nameCtrl.text.trim(),
      type: MediaSourceType.smb,
      host: host,
      port: int.tryParse(_portCtrl.text.trim()) ?? 445,
      shareName: share,
      rootPath: _pathCtrl.text.trim(),
      username: _userCtrl.text.trim(),
      domain: _domainCtrl.text.trim(),
    );
    final error = await widget.onTestSmbConnection!(cfg, _passCtrl.text);
    if (!mounted) return;
    setState(() {
      _testing = false;
      if (error == null) {
        _testSuccess = true;
        _testStatus = '连接成功，共享目录可访问';
      } else {
        _testSuccess = false;
        _testStatus = '连接失败：$error';
      }
    });
  }

  @override
  void initState() {
    super.initState();
    final cfg = widget.initialConfig;
    _type = cfg?.type ?? widget.defaultType;
    _nameCtrl = TextEditingController(text: cfg?.name ?? '');
    _pathCtrl = TextEditingController(text: cfg?.rootPath ?? '');
    _hostCtrl = TextEditingController(text: cfg?.host ?? '');
    _portCtrl = TextEditingController(text: '${cfg?.port ?? 445}');
    _shareCtrl = TextEditingController(text: cfg?.shareName ?? '');
    _userCtrl = TextEditingController(text: cfg?.username ?? '');
    _domainCtrl = TextEditingController(text: cfg?.domain ?? '');
    var initialReferer = '';
    if (cfg?.extraConfigJson.isNotEmpty ?? false) {
      try {
        final decoded = jsonDecode(cfg!.extraConfigJson);
        if (decoded is Map) {
          _feedFormat = decoded['format']?.toString() ?? 'auto';
          if (decoded['headers'] is Map) {
            initialReferer =
                (decoded['headers'] as Map)['Referer']?.toString() ?? initialReferer;
          }
        }
      } catch (_) {}
    }
    _refererCtrl = TextEditingController(text: initialReferer);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _pathCtrl.dispose();
    _hostCtrl.dispose();
    _portCtrl.dispose();
    _shareCtrl.dispose();
    _userCtrl.dispose();
    _passCtrl.dispose();
    _domainCtrl.dispose();
    _refererCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickLocalDirectory() async {
    if (kIsWeb) {
      _pathCtrl.text = '/demo_videos';
      if (_nameCtrl.text.isEmpty) _nameCtrl.text = 'Web 演示目录';
      setState(() {});
      return;
    }
    final picked = await FilePicker.pickDirectory(
      dialogTitle: '选择本地视频文件夹',
    );
    if (picked != null) {
      final resolved = _normalizePickedDirectoryUri(picked);
      _pathCtrl.text = resolved;
      if (_nameCtrl.text.isEmpty) {
        final parts =
            resolved.split(RegExp(r'[/\\]')).where((e) => e.isNotEmpty);
        _nameCtrl.text = parts.isNotEmpty ? parts.last : '本地文件夹';
      }
      setState(() {});
    }
  }

  /// Normalizes Android SAF tree URIs such as
  /// `content://com.android.externalstorage.documents/tree/primary%3ADCIM`
  /// into readable `/storage/emulated/0/DCIM` paths.
  String _normalizePickedDirectoryUri(Uri uri) {
    if (uri.scheme == 'file') return uri.toFilePath();
    final raw = Uri.decodeFull(uri.toString());
    final treeIdx = raw.indexOf('/tree/');
    if (treeIdx != -1) {
      final docId = raw.substring(treeIdx + '/tree/'.length);
      final colonIdx = docId.indexOf(':');
      if (colonIdx != -1) {
        final volume = docId.substring(0, colonIdx);
        final subPath = docId.substring(colonIdx + 1).replaceAll(RegExp(r'^/+|/+$'), '');
        if (volume.toLowerCase() == 'primary') {
          return subPath.isEmpty
              ? '/storage/emulated/0'
              : '/storage/emulated/0/$subPath';
        }
        return subPath.isEmpty ? '/storage/$volume' : '/storage/$volume/$subPath';
      }
    }
    return raw;
  }

  void _submit() {
    final existing = widget.initialConfig;
    final sourceId = existing?.id ?? 'src_${DateTime.now().millisecondsSinceEpoch}';
    final createdAt = existing?.createdAt ?? DateTime.now();
    if (_type == MediaSourceType.local) {
      final path = _pathCtrl.text.trim();
      if (path.isEmpty) return;
      final name = _nameCtrl.text.trim().isEmpty ? '本地目录' : _nameCtrl.text.trim();
      Navigator.of(context).pop(
        AddSourceResult(
          config: SourceConfig(
            id: sourceId,
            name: name,
            type: MediaSourceType.local,
            rootPath: path,
            createdAt: createdAt,
          ),
        ),
      );
      return;
    }

    if (_type == MediaSourceType.webdav) {
      final url = _pathCtrl.text.trim();
      if (url.isEmpty) return;
      final name = _nameCtrl.text.trim().isEmpty ? 'WebDAV 网盘' : _nameCtrl.text.trim();
      final enteredPass = _passCtrl.text;
      Navigator.of(context).pop(
        AddSourceResult(
          config: SourceConfig(
            id: sourceId,
            name: name,
            type: MediaSourceType.webdav,
            rootPath: url,
            username: _userCtrl.text.trim(),
            createdAt: createdAt,
          ),
          password: _isEditing && enteredPass.isEmpty ? null : enteredPass,
        ),
      );
      return;
    }

    if (_type == MediaSourceType.remoteFeed) {
      final url = _pathCtrl.text.trim();
      if (url.isEmpty) return;
      final name = _nameCtrl.text.trim().isEmpty ? '网络订阅源' : _nameCtrl.text.trim();
      final headers = <String, String>{};
      if (_refererCtrl.text.trim().isNotEmpty) {
        headers['Referer'] = _refererCtrl.text.trim();
      }
      Navigator.of(context).pop(
        AddSourceResult(
          config: SourceConfig(
            id: sourceId,
            name: name,
            type: MediaSourceType.remoteFeed,
            rootPath: url,
            extraConfigJson: jsonEncode({
              'format': _feedFormat,
              'headers': headers,
            }),
            createdAt: createdAt,
          ),
        ),
      );
      return;
    }

    final host = _hostCtrl.text.trim();
    final share = _shareCtrl.text.trim();
    if (host.isEmpty || share.isEmpty) return;
    final name = _nameCtrl.text.trim().isEmpty ? '$host/$share' : _nameCtrl.text.trim();
    final port = int.tryParse(_portCtrl.text.trim()) ?? 445;
    final enteredPass = _passCtrl.text;
    Navigator.of(context).pop(
      AddSourceResult(
        config: SourceConfig(
          id: sourceId,
          name: name,
          type: MediaSourceType.smb,
          host: host,
          port: port,
          shareName: share,
          rootPath: _pathCtrl.text.trim(),
          username: _userCtrl.text.trim(),
          domain: _domainCtrl.text.trim(),
          createdAt: createdAt,
        ),
        password: _isEditing && enteredPass.isEmpty ? null : enteredPass,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dialogTitle = _isEditing
        ? (_type == MediaSourceType.local ? '编辑本地目录' : '编辑网络资源')
        : (widget.lockType
            ? (_type == MediaSourceType.local ? '添加本地目录' : '添加网络资源')
            : '添加数据源');
    return AlertDialog(
      title: Text(dialogTitle),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!widget.lockType && !_isEditing) ...[
                SegmentedButton<MediaSourceType>(
                  segments: const [
                    ButtonSegment(
                      value: MediaSourceType.local,
                      icon: Icon(Icons.folder_outlined),
                      label: Text('本地文件夹'),
                    ),
                    ButtonSegment(
                      value: MediaSourceType.smb,
                      icon: Icon(Icons.dns_outlined),
                      label: Text('SMB / NAS'),
                    ),
                  ],
                  selected: {_type},
                  onSelectionChanged: (sel) => setState(() => _type = sel.first),
                ),
                const SizedBox(height: 16),
              ],
              if (_type != MediaSourceType.local && !_isEditing) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    ChoiceChip(
                      label: const Text('SMB / NAS'),
                      selected: _type == MediaSourceType.smb,
                      onSelected: (_) => setState(() => _type = MediaSourceType.smb),
                    ),
                    ChoiceChip(
                      label: const Text('WebDAV'),
                      selected: _type == MediaSourceType.webdav,
                      onSelected: (_) => setState(() => _type = MediaSourceType.webdav),
                    ),
                    ChoiceChip(
                      label: const Text('M3U/JSON 订阅'),
                      selected: _type == MediaSourceType.remoteFeed,
                      onSelected: (_) =>
                          setState(() => _type = MediaSourceType.remoteFeed),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: '显示名称（可选）',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              if (_type == MediaSourceType.webdav) ...[
                TextField(
                  controller: _pathCtrl,
                  decoration: const InputDecoration(
                    labelText: 'WebDAV 地址',
                    hintText: 'https://pan.example.com/dav',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _userCtrl,
                  decoration: const InputDecoration(
                    labelText: '用户名（可选）',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _passCtrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: _isEditing ? '密码（留空保留原密码）' : '密码（可选）',
                    border: const OutlineInputBorder(),
                  ),
                ),
              ] else if (_type == MediaSourceType.remoteFeed) ...[
                TextField(
                  controller: _pathCtrl,
                  decoration: const InputDecoration(
                    labelText: '订阅 URL (M3U / JSON API)',
                    hintText: 'https://example.com/feed.m3u',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _feedFormat,
                  decoration: const InputDecoration(
                    labelText: '订阅格式',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'auto', child: Text('自动识别 (M3U/JSON)')),
                    DropdownMenuItem(value: 'm3u', child: Text('M3U / M3U8 列表')),
                    DropdownMenuItem(value: 'json', child: Text('标准 JSON / 苹果 CMS')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _feedFormat = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _refererCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Referer 请求头（可选）',
                    border: OutlineInputBorder(),
                  ),
                ),
              ] else if (_type == MediaSourceType.local) ...[
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    ActionChip(
                      label: const Text('本机全部视频'),
                      onPressed: () {
                        setState(() {
                          _pathCtrl.text = kDefaultDeviceMediaRoot;
                          if (_nameCtrl.text.isEmpty) {
                            _nameCtrl.text = '本机媒体库';
                          }
                        });
                      },
                    ),
                    ActionChip(
                      label: const Text('DCIM'),
                      onPressed: () {
                        setState(() {
                          _pathCtrl.text = '/storage/emulated/0/DCIM';
                          if (_nameCtrl.text.isEmpty) _nameCtrl.text = 'DCIM';
                        });
                      },
                    ),
                    ActionChip(
                      label: const Text('Movies'),
                      onPressed: () {
                        setState(() {
                          _pathCtrl.text = '/storage/emulated/0/Movies';
                          if (_nameCtrl.text.isEmpty) _nameCtrl.text = 'Movies';
                        });
                      },
                    ),
                    ActionChip(
                      label: const Text('Download'),
                      onPressed: () {
                        setState(() {
                          _pathCtrl.text = '/storage/emulated/0/Download';
                          if (_nameCtrl.text.isEmpty) {
                            _nameCtrl.text = 'Download';
                          }
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _pathCtrl,
                        decoration: const InputDecoration(
                          labelText: '目录路径',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.tonalIcon(
                      onPressed: _pickLocalDirectory,
                      icon: const Icon(Icons.folder_open),
                      label: const Text('选择'),
                    ),
                  ],
                ),
              ] else ...[
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: TextField(
                        controller: _hostCtrl,
                        decoration: const InputDecoration(
                          labelText: 'NAS / 电脑 IP 或主机名 *',
                          hintText: '192.168.1.100',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _portCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: '端口',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _shareCtrl,
                  decoration: const InputDecoration(
                    labelText: '共享名 (Share Name) *',
                    hintText: 'movies',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _pathCtrl,
                  decoration: const InputDecoration(
                    labelText: '子目录路径（可选，默认共享根目录）',
                    hintText: '/collection',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _userCtrl,
                        decoration: const InputDecoration(
                          labelText: '用户名（匿名留空）',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _passCtrl,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: _isEditing ? '密码（留空不修改）' : '密码（加密存储）',
                          hintText: _isEditing ? '留空则保留原密码' : null,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _domainCtrl,
                  decoration: const InputDecoration(
                    labelText: '工作组 / 域（可选）',
                    border: OutlineInputBorder(),
                  ),
                ),
                if (_testStatus != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _testStatus!,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: _testSuccess
                          ? Colors.green
                          : Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
      actions: [
        if (_type == MediaSourceType.smb && widget.onTestSmbConnection != null)
          TextButton.icon(
            key: const Key('add_source_test_connection'),
            onPressed: _testing ? null : _runConnectionTest,
            icon: _testing
                ? const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.network_check_rounded, size: 17),
            label: const Text('测试连接'),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('保存并扫描'),
        ),
      ],
    );
  }
}
