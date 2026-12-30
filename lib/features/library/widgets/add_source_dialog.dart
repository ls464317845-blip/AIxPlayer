import 'dart:convert';
import 'dart:math' as math;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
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
    this.hasSavedPassword = false,
    this.onTestSmbConnection,
    this.onListSmbShares,
    this.onTestNfsConnection,
    this.onListNfsExports,
    this.onTestWebDavConnection,
  });

  final SourceConfig? initialConfig;
  final MediaSourceType defaultType;
  final bool lockType;
  final bool hasSavedPassword;
  final Future<String?> Function(SourceConfig config, String password)?
      onTestSmbConnection;
  final Future<List<String>> Function(SourceConfig config, String password)?
      onListSmbShares;
  final Future<String?> Function(SourceConfig config)? onTestNfsConnection;
  final Future<List<String>> Function(SourceConfig config)? onListNfsExports;
  final Future<String?> Function(SourceConfig config, String password)?
      onTestWebDavConnection;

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
  bool _browsingShares = false;
  String? _testStatus;
  bool _testSuccess = false;

  bool get _isEditing => widget.initialConfig != null;

  List<String> get _parsedShares =>
      SourceConfig.parseSmbShareInput(_shareCtrl.text);

  InputDecoration _fieldDecoration({
    required String labelText,
    String? hintText,
    String? helperText,
    int? helperMaxLines,
    bool enabled = true,
    FloatingLabelBehavior? floatingLabelBehavior,
  }) {
    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      helperText: helperText,
      helperMaxLines: helperMaxLines,
      enabled: enabled,
      floatingLabelBehavior: floatingLabelBehavior,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      labelStyle: const TextStyle(fontSize: 13),
      hintStyle: const TextStyle(fontSize: 13),
      helperStyle: const TextStyle(fontSize: 11.5),
      border: const OutlineInputBorder(),
    );
  }

  InputDecoration _passwordDecoration(
    AppLocalizations l10n, {
    required bool isSmb,
  }) {
    final showSavedMask = _isEditing && widget.hasSavedPassword;
    return _fieldDecoration(
      labelText: showSavedMask
          ? l10n.s.libSrcPasswordSavedKeep
          : (_isEditing
              ? (isSmb
                  ? l10n.s.libSrcPasswordKeepOrig
                  : l10n.s.libSrcPasswordKeep)
              : l10n.s.libSrcPasswordOptional),
      hintText: showSavedMask ? '******' : null,
      floatingLabelBehavior:
          showSavedMask ? FloatingLabelBehavior.always : null,
    );
  }

  Future<bool> _browseSmbShares() async {
    final l10n = AppLocalizations.of(context);
    final host = _hostCtrl.text.trim();
    if (host.isEmpty || widget.onListSmbShares == null) {
      setState(() {
        _testStatus = l10n.s.libSrcNeedHost;
        _testSuccess = false;
      });
      return false;
    }
    setState(() {
      _browsingShares = true;
      _testStatus = l10n.s.libSrcFetchingShares;
      _testSuccess = false;
    });
    final cfg = SourceConfig(
      id: widget.initialConfig?.id ?? 'test_smb',
      name: host,
      type: MediaSourceType.smb,
      host: host,
      port: int.tryParse(_portCtrl.text.trim()) ?? 445,
      shareName: _shareCtrl.text.trim(),
      rootPath: '',
      username: _userCtrl.text.trim(),
      domain: _domainCtrl.text.trim(),
    );
    try {
      final shares = await widget.onListSmbShares!(cfg, _passCtrl.text);
      if (!mounted) return false;
      if (shares.isEmpty) {
        setState(() {
          _browsingShares = false;
          _testSuccess = false;
          _testStatus = l10n.s.libSrcNoSharesFound;
        });
        return false;
      }
      setState(() {
        _browsingShares = false;
        _testSuccess = true;
        _testStatus = l10n.s.libSrcSharesFound('${shares.length}');
      });
      final initialSelected = _parsedShares.toSet();
      final picked = await showDialog<List<String>>(
        context: context,
        builder: (_) => _SmbShareMultiSelectDialog(
          host: host,
          availableShares: shares,
          initialSelected: initialSelected,
        ),
      );
      if (!mounted || picked == null || picked.isEmpty) return false;
      setState(() {
        _shareCtrl.text = picked.join(', ');
        if (_nameCtrl.text.trim().isEmpty) {
          _nameCtrl.text = picked.length == 1
              ? '$host/${picked.first}'
              : l10n.s.libSrcHostMultiSharesName(host, '${picked.length}');
        }
        _testSuccess = true;
        _testStatus = picked.length == 1
            ? l10n.s.libSrcSelectedOneShare(picked.first)
            : l10n.s.libSrcSelectedMultiShares(
                '${picked.length}',
                picked.join(', '),
              );
      });
      return true;
    } catch (e) {
      if (!mounted) return false;
      setState(() {
        _browsingShares = false;
        _testSuccess = false;
        _testStatus = l10n.s.libSrcFetchSharesFailed(
          localizeNetworkSourceError(e, l10n),
        );
      });
      return false;
    }
  }

  Future<bool> _browseNfsExports() async {
    final l10n = AppLocalizations.of(context);
    final host = _hostCtrl.text.trim();
    if (host.isEmpty || widget.onListNfsExports == null) {
      setState(() {
        _testStatus = l10n.s.libSrcNeedHost;
        _testSuccess = false;
      });
      return false;
    }
    setState(() {
      _browsingShares = true;
      _testStatus = l10n.s.libSrcFetchingExports;
      _testSuccess = false;
    });
    final cfg = SourceConfig(
      id: widget.initialConfig?.id ?? 'test_nfs',
      name: host,
      type: MediaSourceType.nfs,
      host: host,
      port: int.tryParse(_portCtrl.text.trim()) ?? 2049,
      shareName: _shareCtrl.text.trim(),
      rootPath: '',
      extraConfigJson: widget.initialConfig?.extraConfigJson ?? '',
    );
    try {
      final exports = await widget.onListNfsExports!(cfg);
      if (!mounted) return false;
      if (exports.isEmpty) {
        setState(() {
          _browsingShares = false;
          _testSuccess = false;
          _testStatus = l10n.s.libSrcNoExportsFound;
        });
        return false;
      }
      setState(() {
        _browsingShares = false;
        _testSuccess = true;
        _testStatus = l10n.s.libSrcExportsFound('${exports.length}');
      });
      final picked = await showDialog<String>(
        context: context,
        builder: (ctx) => SimpleDialog(
          title: Text(
            AppLocalizations.of(ctx).s.libSrcPickNfsExportTitle(host),
            style: const TextStyle(fontSize: 18),
          ),
          children: [
            for (final exportPath in exports)
              SimpleDialogOption(
                onPressed: () => Navigator.of(ctx).pop(exportPath),
                child: Row(
                  children: [
                    const Icon(Icons.folder_shared_outlined, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        exportPath,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
      if (!mounted || picked == null) return false;
      setState(() {
        _shareCtrl.text = picked;
        if (_nameCtrl.text.trim().isEmpty) {
          _nameCtrl.text = '$host:$picked';
        }
        _testSuccess = true;
        _testStatus = l10n.s.libSrcSelectedExport(picked);
      });
      return true;
    } catch (e) {
      if (!mounted) return false;
      setState(() {
        _browsingShares = false;
        _testSuccess = false;
        _testStatus = l10n.s.libSrcFetchExportsFailed(
          localizeNetworkSourceError(e, l10n),
        );
      });
      return false;
    }
  }

  Future<void> _runNfsConnectionTest() async {
    final l10n = AppLocalizations.of(context);
    final host = _hostCtrl.text.trim();
    if (host.isEmpty || widget.onTestNfsConnection == null) {
      setState(() {
        _testStatus = l10n.s.libSrcNeedHostAndExport;
        _testSuccess = false;
      });
      return;
    }
    var exportPath = _shareCtrl.text.trim();
    if (exportPath.isEmpty && widget.onListNfsExports != null) {
      final ok = await _browseNfsExports();
      if (!mounted || !ok) return;
      exportPath = _shareCtrl.text.trim();
    }
    if (exportPath.isEmpty) {
      setState(() {
        _testStatus = l10n.s.libSrcNeedExportPath;
        _testSuccess = false;
      });
      return;
    }
    setState(() {
      _testing = true;
      _testStatus = l10n.s.libSrcTestingNfs;
      _testSuccess = false;
    });
    final cfg = SourceConfig(
      id: widget.initialConfig?.id ?? 'test_nfs',
      name: _nameCtrl.text.trim().isEmpty ? '$host:$exportPath' : _nameCtrl.text.trim(),
      type: MediaSourceType.nfs,
      host: host,
      port: int.tryParse(_portCtrl.text.trim()) ?? 2049,
      shareName: exportPath,
      rootPath: _pathCtrl.text.trim(),
      extraConfigJson: widget.initialConfig?.extraConfigJson ?? '',
    );
    final error = await widget.onTestNfsConnection!(cfg);
    if (!mounted) return;
    setState(() {
      _testing = false;
      if (error == null) {
        _testSuccess = true;
        _testStatus = l10n.s.libSrcTestNfsOk;
      } else {
        _testSuccess = false;
        _testStatus = l10n.s.libSrcTestFailed(
          localizeNetworkSourceError(error, l10n),
        );
      }
    });
  }

  Future<void> _runWebDavConnectionTest() async {
    final l10n = AppLocalizations.of(context);
    final url = _pathCtrl.text.trim();
    if (url.isEmpty || widget.onTestWebDavConnection == null) {
      setState(() {
        _testStatus = l10n.s.libSrcNeedWebDavUrl;
        _testSuccess = false;
      });
      return;
    }
    setState(() {
      _testing = true;
      _testStatus = l10n.s.libSrcTestingWebDav;
      _testSuccess = false;
    });
    final cfg = SourceConfig(
      id: widget.initialConfig?.id ?? 'test_webdav',
      name: _nameCtrl.text.trim().isEmpty
          ? l10n.s.libSrcDefaultWebDavName
          : _nameCtrl.text.trim(),
      type: MediaSourceType.webdav,
      rootPath: url,
      username: _userCtrl.text.trim(),
    );
    final error = await widget.onTestWebDavConnection!(cfg, _passCtrl.text);
    if (!mounted) return;
    setState(() {
      _testing = false;
      if (error == null) {
        _testSuccess = true;
        _testStatus = l10n.s.libSrcTestWebDavOk;
      } else {
        _testSuccess = false;
        _testStatus = l10n.s.libSrcTestFailed(
          localizeNetworkSourceError(error, l10n),
        );
      }
    });
  }

  Future<void> _showCloudMountGuideDialog() async {
    await showDialog<void>(
      context: context,
      builder: (ctx) {
        final dL10n = AppLocalizations.of(ctx);
        return AlertDialog(
          title: Text(dL10n.s.libSrcCloudGuideTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dL10n.s.libSrcCloudGuideStep1,
                  style: const TextStyle(fontSize: 13.5, height: 1.5),
                ),
                const SizedBox(height: 10),
                Text(
                  dL10n.s.libSrcCloudGuideStep2,
                  style: const TextStyle(fontSize: 13.5, height: 1.5),
                ),
                const SizedBox(height: 10),
                Text(
                  dL10n.s.libSrcCloudGuideStep3,
                  style: const TextStyle(fontSize: 13.5, height: 1.5),
                ),
                const SizedBox(height: 12),
                Text(
                  dL10n.s.libSrcCloudGuideNote,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(dL10n.s.commonGotIt),
            ),
          ],
        );
      },
    );
  }

  Future<void> _runConnectionTest() async {
    final l10n = AppLocalizations.of(context);
    final host = _hostCtrl.text.trim();
    if (host.isEmpty || widget.onTestSmbConnection == null) {
      setState(() {
        _testStatus = l10n.s.libSrcNeedHostAndShare;
        _testSuccess = false;
      });
      return;
    }
    var shares = _parsedShares;
    if (shares.isEmpty) {
      if (widget.onListSmbShares != null) {
        final ok = await _browseSmbShares();
        if (!mounted || !ok) return;
        shares = _parsedShares;
      }
      if (shares.isEmpty) {
        setState(() {
          _testStatus = l10n.s.libSrcNeedHostAndShare;
          _testSuccess = false;
        });
        return;
      }
    }
    setState(() {
      _testing = true;
      _testStatus = l10n.s.libSrcTestingConn;
      _testSuccess = false;
    });
    final shareText = shares.join(', ');
    final cfg = SourceConfig(
      id: widget.initialConfig?.id ?? 'test_smb',
      name: _nameCtrl.text.trim().isEmpty ? '$host/$shareText' : _nameCtrl.text.trim(),
      type: MediaSourceType.smb,
      host: host,
      port: int.tryParse(_portCtrl.text.trim()) ?? 445,
      shareName: shareText,
      rootPath: shares.length > 1 ? '' : _pathCtrl.text.trim(),
      username: _userCtrl.text.trim(),
      domain: _domainCtrl.text.trim(),
      extraConfigJson: SourceConfig.encodeSmbSharesExtraJson(
        shares,
        existingExtraJson: widget.initialConfig?.extraConfigJson ?? '',
      ),
    );
    final error = await widget.onTestSmbConnection!(cfg, _passCtrl.text);
    if (!mounted) return;
    setState(() {
      _testing = false;
      if (error == null) {
        _testSuccess = true;
        _testStatus = l10n.s.libSrcTestSmbOk;
      } else {
        _testSuccess = false;
        _testStatus = l10n.s.libSrcTestFailed(
          localizeNetworkSourceError(error, l10n),
        );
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
    final l10n = AppLocalizations.of(context);
    if (kIsWeb) {
      _pathCtrl.text = '/demo_videos';
      if (_nameCtrl.text.isEmpty) _nameCtrl.text = l10n.s.libSrcWebDemoDir;
      setState(() {});
      return;
    }
    final picked = await FilePicker.pickDirectory(
      dialogTitle: l10n.s.libSrcPickLocalDirTitle,
    );
    if (picked != null) {
      final resolved = _normalizePickedDirectoryUri(picked);
      _pathCtrl.text = resolved;
      if (_nameCtrl.text.isEmpty) {
        final parts =
            resolved.split(RegExp(r'[/\\]')).where((e) => e.isNotEmpty);
        _nameCtrl.text =
            parts.isNotEmpty ? parts.last : l10n.s.libSrcDefaultLocalFolder;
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

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final existing = widget.initialConfig;
    final sourceId = existing?.id ?? 'src_${DateTime.now().millisecondsSinceEpoch}';
    final createdAt = existing?.createdAt ?? DateTime.now();
    if (_type == MediaSourceType.local) {
      final path = _pathCtrl.text.trim();
      if (path.isEmpty) return;
      final name = _nameCtrl.text.trim().isEmpty
          ? l10n.s.libSrcDefaultLocalDirName
          : _nameCtrl.text.trim();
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
      final name = _nameCtrl.text.trim().isEmpty
          ? l10n.s.libSrcDefaultWebDavName
          : _nameCtrl.text.trim();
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
      final name = _nameCtrl.text.trim().isEmpty
          ? l10n.s.libSrcDefaultFeedName
          : _nameCtrl.text.trim();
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
    if (host.isEmpty) {
      setState(() {
        _testStatus = l10n.s.libSrcNeedHost;
        _testSuccess = false;
      });
      return;
    }
    if (_type == MediaSourceType.nfs) {
      final exportPath = _shareCtrl.text.trim();
      if (exportPath.isEmpty) {
        if (widget.onListNfsExports != null) {
          final picked = await _browseNfsExports();
          if (!mounted || !picked) return;
        }
      }
      final finalExport = _shareCtrl.text.trim();
      if (finalExport.isEmpty) {
        setState(() {
          _testStatus = l10n.s.libSrcNeedNfsExport;
          _testSuccess = false;
        });
        return;
      }
      final defaultName = '$host:$finalExport';
      final name = _nameCtrl.text.trim().isEmpty ? defaultName : _nameCtrl.text.trim();
      final port = int.tryParse(_portCtrl.text.trim()) ?? 2049;
      Navigator.of(context).pop(
        AddSourceResult(
          config: SourceConfig(
            id: sourceId,
            name: name,
            type: MediaSourceType.nfs,
            host: host,
            port: port,
            shareName: finalExport,
            rootPath: _pathCtrl.text.trim(),
            extraConfigJson: existing?.extraConfigJson ?? '',
            createdAt: createdAt,
          ),
        ),
      );
      return;
    }
    var shares = _parsedShares;
    if (shares.isEmpty) {
      if (widget.onListSmbShares != null) {
        final picked = await _browseSmbShares();
        if (!mounted || !picked) return;
        shares = _parsedShares;
      }
      if (shares.isEmpty) {
        setState(() {
          _testStatus = l10n.s.libSrcNeedSmbShare;
          _testSuccess = false;
        });
        return;
      }
    }
    final shareText = shares.join(', ');
    final defaultName = shares.length == 1
        ? '$host/${shares.first}'
        : l10n.s.libSrcHostMultiSharesName(host, '${shares.length}');
    final name = _nameCtrl.text.trim().isEmpty ? defaultName : _nameCtrl.text.trim();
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
          shareName: shareText,
          rootPath: shares.length > 1 ? '' : _pathCtrl.text.trim(),
          username: _userCtrl.text.trim(),
          domain: _domainCtrl.text.trim(),
          extraConfigJson: SourceConfig.encodeSmbSharesExtraJson(
            shares,
            existingExtraJson: existing?.extraConfigJson ?? '',
          ),
          createdAt: createdAt,
        ),
        password: _isEditing && enteredPass.isEmpty ? null : enteredPass,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dialogTitle = _isEditing
        ? (_type == MediaSourceType.local
            ? l10n.s.libSrcEditLocalTitle
            : l10n.s.libSrcEditNetworkTitle)
        : (widget.lockType
            ? (_type == MediaSourceType.local
                ? l10n.s.libAddLocalDir
                : l10n.s.libAddNetworkResource)
            : l10n.s.libSrcAddTitle);
    return AlertDialog(
      title: Text(dialogTitle),
      content: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!widget.lockType && !_isEditing) ...[
                SegmentedButton<MediaSourceType>(
                  segments: [
                    ButtonSegment(
                      value: MediaSourceType.local,
                      icon: const Icon(Icons.folder_outlined),
                      label: Text(l10n.s.libSrcLocalFolderSeg),
                    ),
                    const ButtonSegment(
                      value: MediaSourceType.smb,
                      icon: Icon(Icons.dns_outlined),
                      label: Text('SMB'),
                    ),
                  ],
                  selected: {_type},
                  onSelectionChanged: (sel) => setState(() => _type = sel.first),
                ),
                const SizedBox(height: 16),
              ],
              if (_type != MediaSourceType.local && !_isEditing) ...[
                DropdownButtonFormField<MediaSourceType>(
                  key: ValueKey('add_source_protocol_dropdown_$_type'),
                  initialValue: _type,
                  isExpanded: true,
                  decoration: _fieldDecoration(labelText: l10n.s.libSrcProtocolLabel),
                  items: [
                    const DropdownMenuItem(
                      value: MediaSourceType.smb,
                      child: Text('SMB'),
                    ),
                    DropdownMenuItem(
                      value: MediaSourceType.webdav,
                      child: Text(l10n.s.libSrcProtoWebDav),
                    ),
                    const DropdownMenuItem(
                      value: MediaSourceType.nfs,
                      child: Text('NFS'),
                    ),
                    DropdownMenuItem(
                      value: MediaSourceType.remoteFeed,
                      child: Text(l10n.s.libSrcProtoFeed),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) {
                      setState(() {
                        _type = v;
                        _testStatus = null;
                        if (v == MediaSourceType.nfs &&
                            (_portCtrl.text.trim().isEmpty ||
                                _portCtrl.text.trim() == '445')) {
                          _portCtrl.text = '2049';
                        } else if (v == MediaSourceType.smb &&
                            _portCtrl.text.trim() == '2049') {
                          _portCtrl.text = '445';
                        }
                      });
                    }
                  },
                ),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: _nameCtrl,
                decoration: _fieldDecoration(labelText: l10n.s.libSrcDisplayNameLabel),
              ),
              const SizedBox(height: 12),
              if (_type == MediaSourceType.webdav) ...[
                TextField(
                  controller: _pathCtrl,
                  decoration: _fieldDecoration(
                    labelText: l10n.s.libSrcWebDavUrlLabel,
                    hintText: 'https://pan.example.com/dav',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _userCtrl,
                  decoration: _fieldDecoration(labelText: l10n.s.libSrcUserOptionalLabel),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _passCtrl,
                  obscureText: true,
                  obscuringCharacter: '*',
                  decoration: _passwordDecoration(l10n, isSmb: false),
                ),
                const SizedBox(height: 12),
                Container(
                  key: const Key('add_source_cloud_drive_hint'),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest
                        .withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Theme.of(context)
                          .colorScheme
                          .outlineVariant
                          .withValues(alpha: 0.6),
                      width: 0.7,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.cloud_outlined,
                            size: 16,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              l10n.s.libSrcCloudHintTitle,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          TextButton(
                            key: const Key('add_source_cloud_mount_guide'),
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 6),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            onPressed: _showCloudMountGuideDialog,
                            child: Text(
                              l10n.s.libSrcCloudGuideBtn,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.s.libSrcCloudHintSub,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          ActionChip(
                            label: const Text(
                              'OpenList (:5244/dav)',
                              style: TextStyle(fontSize: 11.5),
                            ),
                            visualDensity: VisualDensity.compact,
                            onPressed: () {
                              setState(() {
                                _pathCtrl.text = 'http://192.168.1.100:5244/dav';
                                if (_nameCtrl.text.trim().isEmpty) {
                                  _nameCtrl.text = l10n.s.libSrcOpenListName;
                                }
                              });
                            },
                          ),
                          ActionChip(
                            label: const Text(
                              'CloudDrive2 (:19798/dav)',
                              style: TextStyle(fontSize: 11.5),
                            ),
                            visualDensity: VisualDensity.compact,
                            onPressed: () {
                              setState(() {
                                _pathCtrl.text =
                                    'http://192.168.1.100:19798/dav';
                                if (_nameCtrl.text.trim().isEmpty) {
                                  _nameCtrl.text = l10n.s.libSrcCloudDrive2Name;
                                }
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (_testStatus != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _testStatus!,
                    style: TextStyle(
                      fontSize: 12,
                      color: _testSuccess
                          ? Colors.green
                          : Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ] else if (_type == MediaSourceType.nfs) ...[
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _hostCtrl,
                        decoration: _fieldDecoration(
                          labelText: l10n.s.libSrcHostRequiredLabel,
                          hintText: '192.168.1.100',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 86,
                      child: TextField(
                        controller: _portCtrl,
                        keyboardType: TextInputType.number,
                        decoration: _fieldDecoration(labelText: l10n.s.libSrcPortLabel),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _shareCtrl,
                        decoration: _fieldDecoration(
                          labelText: l10n.s.libSrcExportPathRequiredLabel,
                          hintText: '/volume1/video',
                          helperText: l10n.s.libSrcNfsExportHelper,
                          helperMaxLines: 2,
                        ),
                      ),
                    ),
                    if (widget.onListNfsExports != null) ...[
                      const SizedBox(width: 8),
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: FilledButton.tonalIcon(
                          key: const Key('add_source_browse_nfs_exports'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 11,
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                          onPressed:
                              _browsingShares ? null : _browseNfsExports,
                          icon: _browsingShares
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.folder_shared_outlined, size: 17),
                          label: Text(l10n.s.libSrcBrowseBtn),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _pathCtrl,
                  decoration: _fieldDecoration(
                    labelText: l10n.s.libSrcSubdirOptionalLabel,
                    hintText: '/movies',
                  ),
                ),
                if (_testStatus != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _testStatus!,
                    style: TextStyle(
                      fontSize: 12,
                      color: _testSuccess
                          ? Colors.green
                          : Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ] else if (_type == MediaSourceType.remoteFeed) ...[
                TextField(
                  controller: _pathCtrl,
                  decoration: _fieldDecoration(
                    labelText: l10n.s.libSrcFeedUrlLabel,
                    hintText: 'https://example.com/feed.m3u',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _feedFormat,
                  isExpanded: true,
                  decoration: _fieldDecoration(labelText: l10n.s.libSrcFeedFormatLabel),
                  items: [
                    DropdownMenuItem(
                      value: 'auto',
                      child: Text(l10n.s.libSrcFeedFormatAuto),
                    ),
                    DropdownMenuItem(
                      value: 'm3u',
                      child: Text(l10n.s.libSrcFeedFormatM3u),
                    ),
                    DropdownMenuItem(
                      value: 'json',
                      child: Text(l10n.s.libSrcFeedFormatJson),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _feedFormat = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _refererCtrl,
                  decoration: _fieldDecoration(labelText: l10n.s.libSrcRefererOptionalLabel),
                ),
              ] else if (_type == MediaSourceType.local) ...[
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    ActionChip(
                      label: Text(l10n.s.libSrcAllLocalVideosChip),
                      onPressed: () {
                        setState(() {
                          _pathCtrl.text = kDefaultDeviceMediaRoot;
                          if (_nameCtrl.text.isEmpty) {
                            _nameCtrl.text = l10n.s.libSrcLocalLibraryShort;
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
                        decoration: InputDecoration(
                          labelText: l10n.s.libSrcDirPathLabel,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.tonalIcon(
                      onPressed: _pickLocalDirectory,
                      icon: const Icon(Icons.folder_open),
                      label: Text(l10n.s.libSrcPickBtn),
                    ),
                  ],
                ),
              ] else ...[
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _hostCtrl,
                        decoration: _fieldDecoration(
                          labelText: l10n.s.libSrcHostRequiredLabel,
                          hintText: '192.168.1.100',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 86,
                      child: TextField(
                        controller: _portCtrl,
                        keyboardType: TextInputType.number,
                        decoration: _fieldDecoration(labelText: l10n.s.libSrcPortLabel),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _userCtrl,
                  decoration: _fieldDecoration(labelText: l10n.s.libSrcSmbUserLabel),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _passCtrl,
                  obscureText: true,
                  obscuringCharacter: '*',
                  decoration: _passwordDecoration(l10n, isSmb: true),
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _shareCtrl,
                        onChanged: (_) => setState(() {}),
                        decoration: _fieldDecoration(
                          labelText: l10n.s.libSrcShareRequiredLabel,
                          hintText: l10n.s.libSrcShareHint,
                          helperText: l10n.s.libSrcShareHelper,
                          helperMaxLines: 2,
                        ),
                      ),
                    ),
                    if (widget.onListSmbShares != null) ...[
                      const SizedBox(width: 8),
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: FilledButton.tonalIcon(
                          key: const Key('add_source_browse_smb_shares'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 11,
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                          onPressed:
                              _browsingShares ? null : _browseSmbShares,
                          icon: _browsingShares
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.folder_shared_outlined, size: 17),
                          label: Text(l10n.s.libSrcBrowseBtn),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _pathCtrl,
                  enabled: _parsedShares.length <= 1,
                  decoration: _fieldDecoration(
                    labelText: l10n.s.libSrcSubdirOptionalLabel,
                    hintText: '/movies',
                    helperText: _parsedShares.length > 1
                        ? l10n.s.libSrcMultiShareRootHelper
                        : null,
                    enabled: _parsedShares.length <= 1,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _domainCtrl,
                  decoration: _fieldDecoration(labelText: l10n.s.libSrcDomainOptionalLabel),
                ),
                if (_testStatus != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _testStatus!,
                    style: TextStyle(
                      fontSize: 12,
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
            label: Text(l10n.s.libSrcTestConnBtn),
          ),
        if (_type == MediaSourceType.nfs && widget.onTestNfsConnection != null)
          TextButton.icon(
            key: const Key('add_source_test_nfs_connection'),
            onPressed: _testing ? null : _runNfsConnectionTest,
            icon: _testing
                ? const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.network_check_rounded, size: 17),
            label: Text(l10n.s.libSrcTestConnBtn),
          ),
        if (_type == MediaSourceType.webdav &&
            widget.onTestWebDavConnection != null)
          TextButton.icon(
            key: const Key('add_source_test_webdav_connection'),
            onPressed: _testing ? null : _runWebDavConnectionTest,
            icon: _testing
                ? const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.network_check_rounded, size: 17),
            label: Text(l10n.s.libSrcTestConnBtn),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.s.commonCancel),
        ),
        FilledButton(
          onPressed: _browsingShares ? null : _submit,
          child: Text(l10n.s.libSrcSaveAndScanBtn),
        ),
      ],
    );
  }
}

class _SmbShareMultiSelectDialog extends StatefulWidget {
  const _SmbShareMultiSelectDialog({
    required this.host,
    required this.availableShares,
    required this.initialSelected,
  });

  final String host;
  final List<String> availableShares;
  final Set<String> initialSelected;

  @override
  State<_SmbShareMultiSelectDialog> createState() =>
      _SmbShareMultiSelectDialogState();
}

class _SmbShareMultiSelectDialogState extends State<_SmbShareMultiSelectDialog> {
  late final Set<String> _selected;

  @override
  void initState() {
    super.initState();
    final matched = widget.availableShares
        .where(widget.initialSelected.contains)
        .toSet();
    if (matched.isNotEmpty) {
      _selected = matched;
    } else if (widget.availableShares.length == 1) {
      _selected = {widget.availableShares.first};
    } else {
      _selected = <String>{};
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final allSelected = _selected.length == widget.availableShares.length;
    return AlertDialog(
      title: Text(
        l10n.s.libSrcPickSmbSharesTitle(widget.host),
        style: const TextStyle(fontSize: 18),
      ),
      content: SizedBox(
        width: math.min(360.0, MediaQuery.sizeOf(context).width - 88),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  l10n.s.libSrcSelectedSharesCount(
                    '${_selected.length}',
                    '${widget.availableShares.length}',
                  ),
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                TextButton(
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  onPressed: () {
                    setState(() {
                      if (allSelected) {
                        _selected.clear();
                      } else {
                        _selected.addAll(widget.availableShares);
                      }
                    });
                  },
                  child: Text(
                    allSelected ? l10n.s.commonClear : l10n.selectAll,
                  ),
                ),
              ],
            ),
            const Divider(height: 1),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: widget.availableShares.length,
                itemBuilder: (context, index) {
                  final share = widget.availableShares[index];
                  final checked = _selected.contains(share);
                  return CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    secondary: const Icon(
                      Icons.folder_shared_outlined,
                      size: 20,
                    ),
                    title: Text(
                      share,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    value: checked,
                    onChanged: (v) {
                      setState(() {
                        if (v == true) {
                          _selected.add(share);
                        } else {
                          _selected.remove(share);
                        }
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.s.commonCancel),
        ),
        FilledButton(
          onPressed: _selected.isEmpty
              ? null
              : () {
                  final ordered = widget.availableShares
                      .where(_selected.contains)
                      .toList();
                  Navigator.of(context).pop(ordered);
                },
          child: Text(l10n.s.libSrcConfirmCountBtn('${_selected.length}')),
        ),
      ],
    );
  }
}
