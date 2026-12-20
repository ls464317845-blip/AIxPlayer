import 'dart:async';
import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/browser/adblock_filter.dart';
import '../../core/browser/browser_persistence.dart';
import '../../core/browser/browser_storage.dart';
import '../../core/browser/userscript_manager.dart';
import '../../core/browser/video_sniffer.dart';
import '../../core/cache/network_cache_policy.dart';
import '../../core/config/pro_features.dart';
import '../../core/models/media_item.dart';
import '../../core/models/source_config.dart';
import '../../core/providers/app_providers.dart';
import '../../core/sources/media_source.dart';
import '../../core/ui/quick_snackbar.dart';
import '../feed/standalone_player_page.dart';
import '../library/cache_tasks_page.dart';
import '../settings/pro_purchase_page.dart';

/// Built-in sniffing browser with Via-style home shortcuts, bookmarks
/// (Chrome HTML import/export), history, userscripts, ad-blocking, and
/// one-tap video playback / library save / MP4 caching.
class InAppBrowserPage extends ConsumerStatefulWidget {
  const InAppBrowserPage({super.key});

  @override
  ConsumerState<InAppBrowserPage> createState() => _InAppBrowserPageState();
}

class _InAppBrowserPageState extends ConsumerState<InAppBrowserPage> {
  static const String _browserSourceId = 'browser_sniffed_source';
  static const String _prefBookmarksKey = 'browser_bookmarks_v1';
  static const String _prefHistoryKey = 'browser_history_v1';
  static const String _prefScriptsKey = 'browser_userscripts_v1';
  static const String _prefLastUrlKey = 'browser_last_url_v1';

  static const List<({String title, String url, IconData icon})> _defaultSites = [
    (title: 'Bing 搜索', url: 'https://www.bing.com', icon: Icons.search_rounded),
    (title: 'Google', url: 'https://www.google.com', icon: Icons.public_rounded),
    (title: '哔哩哔哩', url: 'https://m.bilibili.com', icon: Icons.live_tv_rounded),
    (title: 'YouTube', url: 'https://m.youtube.com', icon: Icons.play_circle_outline_rounded),
  ];

  late final TextEditingController _urlCtrl;
  late final TextEditingController _homeSearchCtrl;
  final AdblockFilter _adblock = AdblockFilter();
  late final VideoSniffer _sniffer = VideoSniffer(adblockFilter: _adblock);
  final ValueNotifier<int> _snifferRevision = ValueNotifier<int>(0);
  final BrowserPersistence _persistence = BrowserPersistence();

  List<BrowserBookmark> _bookmarks = [];
  List<BrowserHistoryEntry> _history = [];
  List<BrowserUserscript> _scripts = [];

  InAppWebViewController? _webCtrl;
  bool _showHome = true;
  bool _isFullscreen = false;
  bool _fullscreenLandscape = true;
  bool _canGoBack = false;
  bool _canGoForward = false;
  String _currentUrl = '';
  String _pageTitle = '';
  String? _loadError;
  bool _adblockEnabled = true;
  double _progress = 1.0;

  @override
  void initState() {
    super.initState();
    _urlCtrl = TextEditingController();
    _homeSearchCtrl = TextEditingController();
    _loadPersistedBrowserData();
  }

  @override
  void dispose() {
    if (_isFullscreen) {
      unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
      unawaited(SystemChrome.setPreferredOrientations(const []));
    }
    _urlCtrl.dispose();
    _homeSearchCtrl.dispose();
    _snifferRevision.dispose();
    super.dispose();
  }

  Future<void> _enterBrowserFullscreen(InAppWebViewController ctrl) async {
    if (mounted) {
      setState(() => _isFullscreen = true);
    } else {
      _isFullscreen = true;
    }
    ref.read(immersiveBrowserProvider.notifier).setImmersive(true);
    unawaited(
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky),
    );

    String orientationHint = 'unknown';
    try {
      final raw = await ctrl.evaluateJavascript(source: _jsFullscreenInspect);
      if (raw != null) {
        orientationHint = raw.toString().replaceAll('"', '').trim();
      }
    } catch (_) {}

    if (!_isFullscreen) return;
    if (orientationHint == 'portrait') {
      _fullscreenLandscape = false;
      unawaited(
        SystemChrome.setPreferredOrientations(const [
          DeviceOrientation.portraitUp,
        ]),
      );
    } else if (orientationHint == 'landscape') {
      _fullscreenLandscape = true;
      unawaited(
        SystemChrome.setPreferredOrientations(const [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]),
      );
    } else {
      // Cross-origin iframe or uninitialized stream: allow free sensor rotation.
      _fullscreenLandscape = true;
      unawaited(SystemChrome.setPreferredOrientations(const []));
    }
  }

  void _toggleFullscreenOrientation() {
    if (!_isFullscreen) return;
    _fullscreenLandscape = !_fullscreenLandscape;
    if (_fullscreenLandscape) {
      unawaited(
        SystemChrome.setPreferredOrientations(const [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]),
      );
    } else {
      unawaited(
        SystemChrome.setPreferredOrientations(const [
          DeviceOrientation.portraitUp,
        ]),
      );
    }
  }

  void _exitBrowserFullscreen(InAppWebViewController? ctrl) {
    if (!_isFullscreen) return;
    if (mounted) {
      setState(() => _isFullscreen = false);
    } else {
      _isFullscreen = false;
    }
    ref.read(immersiveBrowserProvider.notifier).setImmersive(false);
    unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
    unawaited(
      SystemChrome.setPreferredOrientations(const [
        DeviceOrientation.portraitUp,
      ]),
    );
    if (ctrl != null) {
      unawaited(
        ctrl.evaluateJavascript(
          source:
              "var b=document.getElementById('__swipeRotateBtn');if(b)b.remove();",
        ),
      );
    }
  }

  Future<void> _loadPersistedBrowserData() async {
    try {
      final rawBm = await _persistence.read(_prefBookmarksKey);
      final rawHist = await _persistence.read(_prefHistoryKey);
      final rawScripts = await _persistence.read(_prefScriptsKey);
      final rawLastUrl = await _persistence.read(_prefLastUrlKey);
      List<BrowserUserscript> parsedScripts = [];
      if (rawScripts != null && rawScripts.trim().isNotEmpty) {
        final decoded = jsonDecode(rawScripts);
        if (decoded is List) {
          parsedScripts = decoded
              .whereType<Map>()
              .map((e) => BrowserUserscript.fromJson(Map<String, dynamic>.from(e)))
              .toList();
        }
      }
      if (!mounted) return;
      final restoredUrl = (rawLastUrl ?? '').trim();
      final shouldRestore = _showHome &&
          _currentUrl.isEmpty &&
          (restoredUrl.startsWith('http://') ||
              restoredUrl.startsWith('https://'));
      setState(() {
        _bookmarks = BrowserDataCodec.decodeBookmarks(rawBm);
        _history = BrowserDataCodec.decodeHistory(rawHist);
        _scripts = parsedScripts;
        if (shouldRestore) {
          _showHome = false;
          _currentUrl = restoredUrl;
          _urlCtrl.text = restoredUrl;
          _progress = 0.05;
        }
      });
    } catch (_) {}
  }

  Future<void> _persistLastUrl(String url) async {
    try {
      await _persistence.write(_prefLastUrlKey, url);
    } catch (_) {}
  }

  Future<void> _persistBookmarks() async {
    try {
      await _persistence.write(
        _prefBookmarksKey,
        BrowserDataCodec.encodeBookmarks(_bookmarks),
      );
    } catch (_) {}
  }

  Future<void> _persistHistory() async {
    try {
      await _persistence.write(
        _prefHistoryKey,
        BrowserDataCodec.encodeHistory(_history),
      );
    } catch (_) {}
  }

  Future<void> _persistScripts() async {
    try {
      await _persistence.write(
        _prefScriptsKey,
        jsonEncode(_scripts.map((e) => e.toJson()).toList(growable: false)),
      );
    } catch (_) {}
  }

  bool get _isCurrentBookmarked =>
      _currentUrl.isNotEmpty && _bookmarks.any((b) => b.url == _currentUrl);

  List<String> get _bookmarkFolders {
    final seen = <String>{};
    final result = <String>[];
    for (final bm in _bookmarks) {
      final f = bm.folder.trim();
      if (f.isNotEmpty && seen.add(f)) {
        result.add(f);
      }
    }
    result.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return result;
  }

  Future<void> _toggleCurrentBookmark() async {
    if (_showHome || _currentUrl.isEmpty) return;
    if (_isCurrentBookmarked) {
      setState(() {
        _bookmarks.removeWhere((b) => b.url == _currentUrl);
      });
      _persistBookmarks();
      if (!mounted) return;
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message: '已取消书签收藏',
      );
      return;
    }

    final defaultTitle =
        _pageTitle.trim().isNotEmpty ? _pageTitle.trim() : _currentUrl;
    final saved = await showDialog<({String title, String folder})>(
      context: context,
      builder: (_) => _BookmarkSaveDialog(
        initialTitle: defaultTitle,
        existingFolders: _bookmarkFolders,
      ),
    );
    if (saved == null || !mounted) return;
    setState(() {
      _bookmarks.insert(
        0,
        BrowserBookmark(
          id: 'bm_${DateTime.now().millisecondsSinceEpoch}',
          title: saved.title.isNotEmpty ? saved.title : defaultTitle,
          url: _currentUrl,
          createdAt: DateTime.now(),
          folder: saved.folder,
        ),
      );
    });
    _persistBookmarks();
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: saved.folder.isEmpty
          ? '已添加到书签'
          : '已添加到「${saved.folder}」分组',
    );
  }

  void _recordHistory(String url, String title) {
    if (url.isEmpty || (!url.startsWith('http://') && !url.startsWith('https://'))) {
      return;
    }
    _history.removeWhere((h) => h.url == url);
    _history.insert(
      0,
      BrowserHistoryEntry(
        url: url,
        title: title.trim().isNotEmpty ? title.trim() : url,
        visitedAt: DateTime.now(),
      ),
    );
    if (_history.length > 200) {
      _history = _history.sublist(0, 200);
    }
    _persistHistory();
    _persistLastUrl(url);
  }

  void _clearSniffedVideos() {
    _sniffer.clear();
    _snifferRevision.value++;
  }

  void _handleSniffedRequest({
    required Uri url,
    String? mimeType,
    bool autoDownload = false,
  }) {
    final hit = _sniffer.inspectRequest(
      url: url,
      mimeType: mimeType,
      pageTitle: _pageTitle,
      headers: _currentUrl.isNotEmpty ? {'Referer': _currentUrl} : const {},
    );
    if (hit == null) return;
    _snifferRevision.value++;
    if (mounted) setState(() {});
    unawaited(_probeSniffedVideo(hit.url));
    if (autoDownload && mounted) {
      _downloadToLocalMovies(hit);
    }
  }

  Future<void> _probeSniffedVideo(String itemUrl) async {
    await _sniffer.probeItem(itemUrl);
    _snifferRevision.value++;
    if (mounted) setState(() {});
  }

  void _navigateToInput(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return;
    final Uri target;
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      target = Uri.parse(trimmed);
    } else if (trimmed.contains('.') && !trimmed.contains(' ')) {
      target = Uri.parse('https://$trimmed');
    } else {
      target = Uri.https('www.bing.com', '/search', {'q': trimmed});
    }
    _clearSniffedVideos();
    final targetStr = target.toString();
    _recordHistory(targetStr, targetStr);
    setState(() {
      _showHome = false;
      _loadError = null;
      _progress = 0.05;
      _currentUrl = targetStr;
      _urlCtrl.text = targetStr;
    });
    _webCtrl?.loadUrl(urlRequest: URLRequest(url: WebUri(targetStr)));
  }

  void _goHome() {
    _clearSniffedVideos();
    _persistLastUrl('');
    _homeSearchCtrl.clear();
    setState(() {
      _showHome = true;
      _canGoBack = false;
      _canGoForward = false;
      _loadError = null;
      _progress = 1.0;
      _currentUrl = '';
      _pageTitle = '';
      _urlCtrl.clear();
    });
  }

  Future<void> _syncNavAvailability() async {
    final ctrl = _webCtrl;
    if (ctrl == null) return;
    final back = await ctrl.canGoBack();
    final forward = await ctrl.canGoForward();
    if (!mounted) return;
    if (back != _canGoBack || forward != _canGoForward) {
      setState(() {
        _canGoBack = back;
        _canGoForward = forward;
      });
    }
  }

  MediaItem _toMediaItem(SniffedVideo video) {
    final streamUrl = video.effectiveUrl;
    return MediaItem(
      id: computeMediaId(_browserSourceId, streamUrl),
      sourceId: _browserSourceId,
      sourceType: MediaSourceType.remoteFeed,
      relativePath: streamUrl,
      title: video.title,
      uri: streamUrl,
      sizeBytes: video.estimatedSizeBytes ?? 0,
      durationMs: video.durationSeconds != null
          ? (video.durationSeconds! * 1000).round()
          : 0,
      headersJson: video.headersJson,
      tags: [video.displayFormat, '浏览器嗅探'],
      updatedAt: DateTime.now(),
    );
  }

  Future<void> _playVideo(SniffedVideo video) async {
    if (!mounted) return;
    final item = _toMediaItem(video);
    await StandaloneVideoPlayerPage.open(
      context,
      items: [item],
      initialIndex: 0,
      title: video.title,
    );
  }

  Future<void> _saveToLibrary(
    SniffedVideo video, {
    bool showSnack = true,
  }) async {
    final repo = ref.read(mediaStatsRepositoryProvider);
    await repo.upsertSource(
      const SourceConfig(
        id: _browserSourceId,
        name: '浏览器嗅探资源',
        type: MediaSourceType.remoteFeed,
        rootPath: 'browser://sniffed',
      ),
    );
    await repo.upsertDiscoveredItems([_toMediaItem(video)]);
    if (!mounted || !showSnack) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: '已保存到「资源库 → 网络库」',
    );
  }

  void _openDownloadTasksPage() {
    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const CacheTasksPage(),
      ),
    );
  }

  Future<void> _downloadToLocalMovies(SniffedVideo video) async {
    final entitlement = ref.read(proEntitlementProvider);
    final prefs = ref.read(appPreferencesProvider);
    final usedToday = prefs.downloadsUsedOn();
    if (!entitlement.canStartDownload(usedToday)) {
      final limit = entitlement.dailyDownloadLimit ?? 0;
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.workspace_premium_rounded, color: Colors.amber),
              SizedBox(width: 8),
              Expanded(child: Text('今日下载次数已用完')),
            ],
          ),
          content: Text(
            '免费版每日可下载 $limit 次（今日已用 $usedToday/$limit 次），明日 0:00 自动重置。'
            '嗅探在线播放与收藏到网络库不受次数限制，升级 Pro 即可解锁无限次下载。',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('知道了'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                showProActivationDialog(context);
              },
              child: const Text('输入激活码'),
            ),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ProPurchasePage(),
                  ),
                );
              },
              icon: const Icon(Icons.workspace_premium_rounded, size: 16),
              label: const Text('查看 Pro 权益'),
            ),
          ],
        ),
      );
      return;
    }

    if (!entitlement.hasUnlimitedDownloads) {
      ref.read(appPreferencesProvider.notifier).recordDailyDownload();
    }

    final cache = ref.read(networkVideoCacheProvider);
    final messenger = ScaffoldMessenger.of(context);
    showQuickFeedbackSnackBar(
      messenger,
      message: '开始下载到 Movies/AIxPlayer…',
      action: SnackBarAction(
        label: '查看进度',
        onPressed: _openDownloadTasksPage,
      ),
    );

    try {
      final res = await cache.enqueueLocalDownload(
        url: video.effectiveUrl,
        title: video.title,
        isHls: video.isHls,
        headers: video.headers,
      );
      if (res == null || !mounted) return;
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message: '已下载到 Movies/AIxPlayer',
        action: SnackBarAction(
          label: '立即播放',
          onPressed: () {
            if (!mounted) return;
            final relPath = 'Movies/AIxPlayer/${res.fileName}';
            final localItem = MediaItem(
              id: computeMediaId(kDefaultDeviceMediaSourceId, relPath),
              sourceId: kDefaultDeviceMediaSourceId,
              sourceType: MediaSourceType.local,
              relativePath: relPath,
              title: video.title,
              uri: res.uri,
              sizeBytes: res.sizeBytes,
              tags: const ['浏览器下载'],
              updatedAt: DateTime.now(),
            );
            unawaited(
              StandaloneVideoPlayerPage.open(
                context,
                items: [localItem],
                initialIndex: 0,
                title: video.title,
              ),
            );
          },
        ),
      );
    } catch (e) {
      if (!mounted) return;
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message: '下载中断（可前往任务页断点续传）：$e',
      );
    }
  }

  Future<void> _exportBookmarksHtml() async {
    final html = BrowserDataCodec.exportBookmarksToNetscapeHtml(_bookmarks);
    if (!kIsWeb) {
      final savedUri = await FilePicker.saveFile(
        dialogTitle: '导出 Chrome 通用书签文件',
        fileName: 'swipe_bookmarks.html',
        bytes: Uint8List.fromList(utf8.encode(html)),
      );
      if (!mounted) return;
      if (savedUri != null) {
        showQuickFeedbackSnackBar(
          ScaffoldMessenger.of(context),
          message: '书签已导出（可直接导入 Chrome/Edge）',
        );
        return;
      }
    }
    await Clipboard.setData(ClipboardData(text: html));
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: '已复制 Chrome 书签 HTML 到剪贴板',
    );
  }

  Future<void> _importBookmarksHtml() async {
    final files = await FilePicker.pickFiles(
      dialogTitle: '导入 Chrome / Edge 书签 HTML 文件',
      type: FileType.custom,
      allowedExtensions: const ['html', 'htm'],
    );
    if (files.isEmpty || !mounted) return;
    final bytes = await files.first.xFile.readAsBytes();
    final content = utf8.decode(bytes, allowMalformed: true);
    final imported = BrowserDataCodec.importBookmarksFromNetscapeHtml(content);
    if (imported.isEmpty) {
      if (!mounted) return;
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message: '未在文件中解析到有效书签',
      );
      return;
    }
    final existingUrls = _bookmarks.map((e) => e.url).toSet();
    final added = imported.where((b) => !existingUrls.contains(b.url)).toList();
    setState(() => _bookmarks.insertAll(0, added));
    await _persistBookmarks();
    if (!mounted) return;
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: '成功导入 ${added.length} 条新书签',
    );
  }

  void _openSniffedSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SniffedVideosSheet(
        sniffer: _sniffer,
        revision: _snifferRevision,
        onPlay: (video) {
          Navigator.pop(ctx);
          _playVideo(video);
        },
        onSaveToLibrary: (video) {
          Navigator.pop(ctx);
          _saveToLibrary(video);
        },
        onDownload: (video) {
          Navigator.pop(ctx);
          _downloadToLocalMovies(video);
        },
        onMutated: () {
          _snifferRevision.value++;
          if (mounted) setState(() {});
        },
      ),
    );
  }

  void _openBookmarksSheet() {
    // '__all__' = all, '' = ungrouped, otherwise folder name
    String selectedFolder = '__all__';
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final folders = _bookmarkFolders;
          final hasUngrouped = _bookmarks.any((b) => b.folder.trim().isEmpty);
          if (selectedFolder != '__all__' &&
              selectedFolder != '' &&
              !folders.contains(selectedFolder)) {
            selectedFolder = '__all__';
          }
          final visible = _bookmarks.where((bm) {
            if (selectedFolder == '__all__') return true;
            return bm.folder.trim() == selectedFolder;
          }).toList(growable: false);

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Text(
                        '书签收藏 (${_bookmarks.length})',
                        style: Theme.of(ctx).textTheme.titleMedium,
                      ),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () async {
                          Navigator.pop(ctx);
                          await _importBookmarksHtml();
                        },
                        icon: const Icon(Icons.file_upload_outlined, size: 18),
                        label: const Text('导入'),
                      ),
                      TextButton.icon(
                        onPressed: _bookmarks.isEmpty
                            ? null
                            : () async {
                                Navigator.pop(ctx);
                                await _exportBookmarksHtml();
                              },
                        icon: const Icon(Icons.file_download_outlined, size: 18),
                        label: const Text('导出 Chrome'),
                      ),
                    ],
                  ),
                  if (_bookmarks.isNotEmpty &&
                      (folders.isNotEmpty || hasUngrouped)) ...[
                    const SizedBox(height: 6),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: ChoiceChip(
                              label: Text('全部 (${_bookmarks.length})'),
                              selected: selectedFolder == '__all__',
                              onSelected: (_) =>
                                  setSheetState(() => selectedFolder = '__all__'),
                            ),
                          ),
                          for (final folder in folders)
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: ChoiceChip(
                                label: Text(folder),
                                selected: selectedFolder == folder,
                                onSelected: (_) =>
                                    setSheetState(() => selectedFolder = folder),
                              ),
                            ),
                          if (hasUngrouped && folders.isNotEmpty)
                            ChoiceChip(
                              label: const Text('未分组'),
                              selected: selectedFolder == '',
                              onSelected: (_) =>
                                  setSheetState(() => selectedFolder = ''),
                            ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  if (_bookmarks.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(child: Text('暂无书签，浏览网页时点击地址栏星标即可收藏')),
                    )
                  else if (visible.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(child: Text('当前分组暂无书签')),
                    )
                  else
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 360),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: visible.length,
                        itemBuilder: (_, idx) {
                          final bm = visible[idx];
                          final folderLabel = bm.folder.trim();
                          return ListTile(
                            dense: true,
                            leading: const Icon(Icons.bookmark_outline),
                            title: Text(
                              bm.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              folderLabel.isNotEmpty &&
                                      selectedFolder == '__all__'
                                  ? '[$folderLabel] ${bm.url}'
                                  : bm.url,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: '移动分组',
                                  icon: const Icon(
                                    Icons.drive_file_move_outlined,
                                    size: 18,
                                  ),
                                  onPressed: () async {
                                    final targetFolder =
                                        await showDialog<String>(
                                      context: ctx,
                                      builder: (_) =>
                                          _BookmarkFolderPickerDialog(
                                        initialFolder: bm.folder,
                                        existingFolders: _bookmarkFolders,
                                      ),
                                    );
                                    if (targetFolder == null) return;
                                    final realIndex = _bookmarks.indexWhere(
                                      (b) => b.id == bm.id,
                                    );
                                    if (realIndex >= 0) {
                                      setState(() {
                                        _bookmarks[realIndex] =
                                            _bookmarks[realIndex].copyWith(
                                          folder: targetFolder,
                                        );
                                      });
                                      setSheetState(() {});
                                      _persistBookmarks();
                                    }
                                  },
                                ),
                                IconButton(
                                  tooltip: '删除',
                                  icon: const Icon(Icons.delete_outline, size: 18),
                                  onPressed: () {
                                    setState(() {
                                      _bookmarks.removeWhere((b) => b.id == bm.id);
                                    });
                                    setSheetState(() {});
                                    _persistBookmarks();
                                  },
                                ),
                              ],
                            ),
                            onTap: () {
                              Navigator.pop(ctx);
                              _navigateToInput(bm.url);
                            },
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openHistorySheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Text(
                      '浏览历史 (${_history.length})',
                      style: Theme.of(ctx).textTheme.titleMedium,
                    ),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: _history.isEmpty
                          ? null
                          : () {
                              setState(() => _history.clear());
                              setSheetState(() {});
                              _persistHistory();
                            },
                      icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                      label: const Text('一键清空'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (_history.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: Text('暂无浏览历史')),
                  )
                else
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 360),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _history.length,
                      itemBuilder: (_, idx) {
                        final entry = _history[idx];
                        return ListTile(
                          dense: true,
                          leading: const Icon(Icons.history_rounded),
                          title: Text(entry.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                          subtitle: Text(entry.url, maxLines: 1, overflow: TextOverflow.ellipsis),
                          trailing: IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () {
                              setState(() => _history.removeAt(idx));
                              setSheetState(() {});
                              _persistHistory();
                            },
                          ),
                          onTap: () {
                            Navigator.pop(ctx);
                            _navigateToInput(entry.url);
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openUserscriptSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _UserscriptSheet(
        scripts: _scripts,
        onChanged: () {
          setState(() {});
          _persistScripts();
        },
      ),
    );
  }

  Widget _buildHomeView() {
    final colorScheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
      children: [
        const SizedBox(height: 12),
        Center(
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  Icons.explore_rounded,
                  size: 32,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '主页',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _homeSearchCtrl,
          textInputAction: TextInputAction.go,
          onSubmitted: (value) {
            _navigateToInput(value);
            _homeSearchCtrl.clear();
          },
          decoration: InputDecoration(
            hintText: '搜索或输入网址',
            filled: true,
            fillColor:
                colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.5),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.5),
              ),
            ),
            prefixIcon: const Icon(Icons.search_rounded, size: 20),
            suffixIcon: IconButton(
              tooltip: '前往',
              icon: const Icon(Icons.arrow_forward_rounded, size: 20),
              onPressed: () {
                FocusScope.of(context).unfocus();
                _navigateToInput(_homeSearchCtrl.text);
                _homeSearchCtrl.clear();
              },
            ),
          ),
        ),
        const SizedBox(height: 28),
        Text(
          '常用站点',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: [
            for (final site in _defaultSites)
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => _navigateToInput(site.url),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 22,
                      child: Icon(site.icon, size: 22),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      site.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
          ],
        ),
        if (_bookmarks.isNotEmpty) ...[
          const SizedBox(height: 24),
          Row(
            children: [
              Text(
                '我的书签',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const Spacer(),
              TextButton(
                onPressed: _openBookmarksSheet,
                child: const Text('管理 / 导出'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              for (final bm in _bookmarks.take(8))
                InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => _navigateToInput(bm.url),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircleAvatar(
                        radius: 22,
                        child: Icon(Icons.bookmark_rounded, size: 20),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        bm.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildBrowserBottomBar() {
    final colorScheme = Theme.of(context).colorScheme;
    final isLoading = !_showHome && _progress < 0.99;
    final disabledColor = colorScheme.onSurface.withValues(alpha: 0.3);
    final activeColor = colorScheme.onSurface;

    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.4),
            width: 0.6,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            tooltip: '后退',
            icon: Icon(
              Icons.chevron_left_rounded,
              size: 26,
              color: _showHome ? disabledColor : activeColor,
            ),
            onPressed: _showHome
                ? null
                : () async {
                    if (await _webCtrl?.canGoBack() ?? false) {
                      await _webCtrl?.goBack();
                      await _syncNavAvailability();
                    } else {
                      _goHome();
                    }
                  },
          ),
          IconButton(
            tooltip: '前进',
            icon: Icon(
              Icons.chevron_right_rounded,
              size: 26,
              color: (!_showHome && _canGoForward) ? activeColor : disabledColor,
            ),
            onPressed: (!_showHome && _canGoForward)
                ? () async {
                    await _webCtrl?.goForward();
                    await _syncNavAvailability();
                  }
                : null,
          ),
          IconButton(
            tooltip: isLoading ? '停止加载' : '刷新',
            icon: Icon(
              isLoading ? Icons.close_rounded : Icons.refresh_rounded,
              size: 22,
              color: _showHome ? disabledColor : activeColor,
            ),
            onPressed: _showHome
                ? null
                : () {
                    if (isLoading) {
                      _webCtrl?.stopLoading();
                    } else {
                      setState(() => _loadError = null);
                      _webCtrl?.reload();
                    }
                  },
          ),
          IconButton(
            tooltip: '主页',
            icon: Icon(
              _showHome ? Icons.home_rounded : Icons.home_outlined,
              size: 23,
              color: _showHome ? colorScheme.primary : activeColor,
            ),
            onPressed: _goHome,
          ),
          ValueListenableBuilder<List<NetworkCacheTaskInfo>>(
            valueListenable:
                ref.read(networkVideoCacheProvider).tasksNotifier,
            builder: (ctx, tasks, _) {
              final activeCount = tasks.where((t) => t.isActive).length;
              return IconButton(
                tooltip: '浏览器菜单',
                onPressed: _openBrowserMenuSheet,
                icon: Badge(
                  isLabelVisible: activeCount > 0,
                  label: Text('$activeCount'),
                  child: Icon(
                    Icons.menu_rounded,
                    size: 23,
                    color: activeColor,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _openBrowserMenuSheet() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final colorScheme = Theme.of(ctx).colorScheme;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 36,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 8,
                    childAspectRatio: 1.0,
                    children: [
                      _BrowserMenuTile(
                        icon: Icons.bookmarks_outlined,
                        label: '书签',
                        onTap: () {
                          Navigator.pop(ctx);
                          _openBookmarksSheet();
                        },
                      ),
                      _BrowserMenuTile(
                        icon: Icons.history_rounded,
                        label: '历史记录',
                        onTap: () {
                          Navigator.pop(ctx);
                          _openHistorySheet();
                        },
                      ),
                      ValueListenableBuilder<List<NetworkCacheTaskInfo>>(
                        valueListenable:
                            ref.read(networkVideoCacheProvider).tasksNotifier,
                        builder: (_, tasks, _) {
                          final activeCount =
                              tasks.where((t) => t.isActive).length;
                          return _BrowserMenuTile(
                            icon: Icons.download_for_offline_outlined,
                            label: '下载任务',
                            badgeCount: activeCount,
                            onTap: () {
                              Navigator.pop(ctx);
                              _openDownloadTasksPage();
                            },
                          );
                        },
                      ),
                      _BrowserMenuTile(
                        icon: Icons.code_rounded,
                        label: 'Via 脚本',
                        onTap: () {
                          Navigator.pop(ctx);
                          _openUserscriptSheet();
                        },
                      ),
                      _BrowserMenuTile(
                        icon: _adblockEnabled
                            ? Icons.shield_rounded
                            : Icons.shield_outlined,
                        label: _adblockEnabled ? '去广告: 开' : '去广告: 关',
                        isActive: _adblockEnabled,
                        onTap: () {
                          setState(() => _adblockEnabled = !_adblockEnabled);
                          setSheetState(() {});
                          if (!_showHome) {
                            _webCtrl?.reload();
                          }
                        },
                      ),
                      _BrowserMenuTile(
                        icon: _isCurrentBookmarked
                            ? Icons.star_rounded
                            : Icons.star_border_rounded,
                        label: _isCurrentBookmarked ? '已收藏' : '添加书签',
                        enabled: !_showHome,
                        isActive: _isCurrentBookmarked,
                        onTap: () {
                          Navigator.pop(ctx);
                          _toggleCurrentBookmark();
                        },
                      ),
                      _BrowserMenuTile(
                        icon: Icons.refresh_rounded,
                        label: '刷新页面',
                        enabled: !_showHome,
                        onTap: () {
                          Navigator.pop(ctx);
                          setState(() => _loadError = null);
                          _webCtrl?.reload();
                        },
                      ),
                      _BrowserMenuTile(
                        icon: Icons.home_outlined,
                        label: '回到主页',
                        onTap: () {
                          Navigator.pop(ctx);
                          _goHome();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isBrowserTabActive = ref.watch(navigationTabProvider) == 2;
    return PopScope(
      canPop: !isBrowserTabActive || _showHome,
      onPopInvokedWithResult: isBrowserTabActive
          ? (didPop, _) async {
              if (didPop || _showHome) return;
              if (await _webCtrl?.canGoBack() ?? false) {
                await _webCtrl?.goBack();
                await _syncNavAvailability();
              } else {
                _goHome();
              }
            }
          : null,
      child: Scaffold(
        appBar: _isFullscreen
            ? null
            : AppBar(
                toolbarHeight: 54,
        titleSpacing: 12,
        title: TextField(
          controller: _urlCtrl,
          textInputAction: TextInputAction.go,
          onSubmitted: _navigateToInput,
          style: const TextStyle(fontSize: 14),
          decoration: InputDecoration(
            hintText: '输入网址或搜索关键词',
            isDense: true,
            filled: true,
            fillColor:
                colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: BorderSide.none,
            ),
            prefixIcon: Icon(
              _showHome ? Icons.search_rounded : Icons.public_rounded,
              size: 18,
            ),
            suffixIcon: ValueListenableBuilder<TextEditingValue>(
              valueListenable: _urlCtrl,
              builder: (_, value, _) {
                if (value.text.isEmpty) return const SizedBox.shrink();
                return IconButton(
                  tooltip: '清空',
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: () => _urlCtrl.clear(),
                );
              },
            ),
          ),
        ),
        actions: [
          if (!_showHome)
            IconButton(
              tooltip: _isCurrentBookmarked ? '取消收藏' : '收藏书签',
              icon: Icon(
                _isCurrentBookmarked
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,
                size: 22,
                color: _isCurrentBookmarked ? colorScheme.primary : null,
              ),
              onPressed: _toggleCurrentBookmark,
            ),
          const SizedBox(width: 4),
        ],
      ),
      bottomNavigationBar: _isFullscreen ? null : _buildBrowserBottomBar(),
      body: Stack(
        children: [
          Column(
            children: [
              if (!_showHome && _progress < 1.0)
                LinearProgressIndicator(value: _progress, minHeight: 2),
              ValueListenableBuilder<List<NetworkCacheTaskInfo>>(
                valueListenable:
                    ref.read(networkVideoCacheProvider).tasksNotifier,
                builder: (ctx, tasks, _) {
                  final active = tasks.where((t) => t.isActive).toList();
                  if (active.isEmpty) return const SizedBox.shrink();
                  final cache = ref.read(networkVideoCacheProvider);
                  final current = active.first;
                  final pct = current.progress;
                  final sizePart = current.totalBytes > 0
                      ? '${formatDownloadBytes(current.receivedBytes)} / ${formatDownloadBytes(current.totalBytes)}'
                      : formatDownloadBytes(current.receivedBytes);
                  final speedPart = current.speedBytesPerSec > 0
                      ? formatDownloadSpeed(current.speedBytesPerSec)
                      : '';
                  final label = pct != null
                      ? '正在下载 (${active.length})：${current.title} · ${(pct * 100).toStringAsFixed(0)}%'
                      : '正在下载 (${active.length})：${current.title} · $sizePart';
                  return InkWell(
                    onTap: _openDownloadTasksPage,
                    child: Container(
                      width: double.infinity,
                      color: Theme.of(context)
                          .colorScheme
                          .primaryContainer
                          .withValues(alpha: 0.55),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.downloading_rounded,
                                size: 16,
                                color: Color(0xFF22C55E),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              if (speedPart.isNotEmpty) ...[
                                const SizedBox(width: 6),
                                Text(
                                  speedPart,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF22C55E),
                                    fontFeatures: [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ],
                              const SizedBox(width: 6),
                              InkWell(
                                onTap: () => cache.pauseTask(current.itemId),
                                borderRadius: BorderRadius.circular(12),
                                child: const Padding(
                                  padding: EdgeInsets.all(2),
                                  child: Icon(Icons.pause_rounded, size: 16),
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                '查看',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          SegmentedDownloadProgressBar(
                            segments: current.segmentProgress,
                            fallbackProgress: pct,
                            activeColor: const Color(0xFF22C55E),
                            height: 4,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              Expanded(
                child: _showHome
                    ? _buildHomeView()
                    : Stack(
                        children: [
                          InAppWebView(
                            initialUrlRequest: URLRequest(
                              url: WebUri(_currentUrl),
                            ),
                            initialSettings: InAppWebViewSettings(
                              useHybridComposition: true,
                              useShouldOverrideUrlLoading: true,
                              useOnLoadResource: true,
                              useOnDownloadStart: true,
                              javaScriptEnabled: true,
                              domStorageEnabled: true,
                              databaseEnabled: true,
                              thirdPartyCookiesEnabled: true,
                              mixedContentMode:
                                  MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW,
                              mediaPlaybackRequiresUserGesture: false,
                              allowsInlineMediaPlayback: true,
                              contentBlockers: _adblockEnabled
                                  ? [
                                      for (final host
                                          in AdblockFilter.defaultBlockedHosts)
                                        ContentBlocker(
                                          trigger: ContentBlockerTrigger(
                                            urlFilter: '.*$host.*',
                                          ),
                                          action: ContentBlockerAction(
                                            type: ContentBlockerActionType.BLOCK,
                                          ),
                                        ),
                                    ]
                                  : const [],
                              userAgent:
                                  'Mozilla/5.0 (Linux; Android 14; Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Mobile Safari/537.36',
                            ),
                            onWebViewCreated: (ctrl) {
                              _webCtrl = ctrl;
                              ctrl.addJavaScriptHandler(
                                handlerName: 'onVideoSniffed',
                                callback: (args) {
                                  if (args.isEmpty) return;
                                  final rawUrl = args.first?.toString().trim() ?? '';
                                  final uri = Uri.tryParse(rawUrl);
                                  if (uri == null) return;
                                  _handleSniffedRequest(url: uri);
                                },
                              );
                              ctrl.addJavaScriptHandler(
                                handlerName: 'onToggleFullscreenOrientation',
                                callback: (_) {
                                  _toggleFullscreenOrientation();
                                },
                              );
                            },
                            shouldOverrideUrlLoading: (ctrl, navAction) async {
                              final uri = navAction.request.url;
                              if (uri == null) {
                                return NavigationActionPolicy.ALLOW;
                              }
                              final scheme = uri.scheme.toLowerCase();
                              if (const {
                                'http',
                                'https',
                                'about',
                                'data',
                                'blob',
                                'javascript',
                              }.contains(scheme)) {
                                return NavigationActionPolicy.ALLOW;
                              }

                              // Convert bilibili://video/<aid|bvid> deep links back to web URL.
                              if (scheme == 'bilibili' &&
                                  uri.host == 'video' &&
                                  uri.pathSegments.isNotEmpty) {
                                final vid = uri.pathSegments.first.trim();
                                if (vid.isNotEmpty) {
                                  final webUrl = RegExp(r'^\d+$').hasMatch(vid)
                                      ? 'https://m.bilibili.com/video/av$vid'
                                      : 'https://m.bilibili.com/video/$vid';
                                  await ctrl.loadUrl(
                                    urlRequest: URLRequest(url: WebUri(webUrl)),
                                  );
                                }
                              } else if (scheme == 'intent') {
                                final raw = uri.toString();
                                final match = RegExp(
                                  r'S\.browser_fallback_url=([^;]+)',
                                ).firstMatch(raw);
                                if (match != null) {
                                  final fallback =
                                      Uri.decodeComponent(match.group(1)!);
                                  if (fallback.startsWith('http://') ||
                                      fallback.startsWith('https://')) {
                                    await ctrl.loadUrl(
                                      urlRequest:
                                          URLRequest(url: WebUri(fallback)),
                                    );
                                  }
                                }
                              }
                              // Block unknown app-scheme hijacking so WebView never hits ERR_UNKNOWN_URL_SCHEME.
                              return NavigationActionPolicy.CANCEL;
                            },
                            onEnterFullscreen: (ctrl) {
                              unawaited(_enterBrowserFullscreen(ctrl));
                            },
                            onExitFullscreen: (ctrl) {
                              _exitBrowserFullscreen(ctrl);
                            },
                            onProgressChanged: (_, p) {
                              if (mounted) setState(() => _progress = p / 100.0);
                            },
                            onLoadStart: (ctrl, url) {
                              if (url != null && mounted) {
                                final urlStr = url.toString();
                                if (urlStr != _currentUrl) {
                                  _clearSniffedVideos();
                                }
                                _recordHistory(urlStr, _pageTitle);
                                setState(() {
                                  _loadError = null;
                                  _currentUrl = urlStr;
                                  _urlCtrl.text = urlStr;
                                });
                                _syncNavAvailability();
                              }
                            },
                            onUpdateVisitedHistory: (ctrl, url, isReload) {
                              if (url != null && mounted) {
                                final urlStr = url.toString();
                                if (urlStr != _currentUrl && isReload != true) {
                                  _clearSniffedVideos();
                                  _recordHistory(urlStr, _pageTitle);
                                  setState(() {
                                    _currentUrl = urlStr;
                                    _urlCtrl.text = urlStr;
                                  });
                                  _syncNavAvailability();
                                }
                              }
                            },
                            onTitleChanged: (_, title) {
                              if (title != null && title.trim().isNotEmpty) {
                                _pageTitle = title.trim();
                                if (_currentUrl.isNotEmpty) {
                                  _recordHistory(_currentUrl, _pageTitle);
                                }
                              }
                            },
                            onDownloadStartRequest: (_, req) {
                              final uri = req.url.uriValue;
                              _handleSniffedRequest(
                                url: uri,
                                mimeType: req.mimeType,
                                autoDownload: true,
                              );
                            },
                            onReceivedError: (_, request, error) {
                              if (request.isForMainFrame ?? true) {
                                if (!mounted) return;
                                setState(() {
                                  _loadError =
                                      '页面加载失败：${error.description} (${error.type})';
                                });
                              }
                            },
                            onLoadResource: (_, resource) {
                              final uri = resource.url?.uriValue;
                              if (uri == null) return;
                              _handleSniffedRequest(url: uri);
                            },
                            onLoadStop: (ctrl, url) async {
                              if (url != null) {
                                _recordHistory(url.toString(), _pageTitle);
                              }
                              await _syncNavAvailability();
                              await ctrl.evaluateJavascript(
                                source: _jsSnifferHook,
                              );
                              if (_adblockEnabled) {
                                await ctrl.evaluateJavascript(
                                  source: _adblock.buildCssHideScript(),
                                );
                              }
                              if (url != null) {
                                final uri = url.uriValue;
                                for (final script in _scripts) {
                                  if (script.matchesUri(uri)) {
                                    await ctrl.evaluateJavascript(
                                      source: script.code,
                                    );
                                  }
                                }
                              }
                            },
                          ),
                          if (_loadError != null)
                            ColoredBox(
                              color: Theme.of(context).colorScheme.surface,
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.wifi_off_rounded,
                                        size: 42,
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        _loadError!,
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 16),
                                      Wrap(
                                        spacing: 12,
                                        children: [
                                          FilledButton.icon(
                                            onPressed: () {
                                              setState(() => _loadError = null);
                                              _webCtrl?.reload();
                                            },
                                            icon: const Icon(
                                              Icons.refresh_rounded,
                                            ),
                                            label: const Text('重试'),
                                          ),
                                          OutlinedButton(
                                            onPressed: _goHome,
                                            child: const Text('返回主页'),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
              ),
            ],
          ),
          if (!_showHome && !_isFullscreen && _sniffer.count > 0)
            Positioned(
              right: 16,
              bottom: 16,
              child: FloatingActionButton.extended(
                onPressed: _openSniffedSheet,
                icon: const Icon(Icons.video_library_rounded),
                label: Text('发现 ${_sniffer.count} 个视频'),
              ),
            ),
        ],
      ),
      ),
    );
  }
}

/// Rich bottom sheet displaying deduplicated sniffed video resources with
/// probed duration, estimated file size, format/resolution badges, HLS variant
/// selector, and pencil-icon filename customization before download.
class SniffedVideosSheet extends StatelessWidget {
  const SniffedVideosSheet({
    super.key,
    required this.sniffer,
    required this.revision,
    required this.onPlay,
    required this.onSaveToLibrary,
    required this.onDownload,
    required this.onMutated,
  });

  final VideoSniffer sniffer;
  final ValueListenable<int> revision;
  final ValueChanged<SniffedVideo> onPlay;
  final ValueChanged<SniffedVideo> onSaveToLibrary;
  final ValueChanged<SniffedVideo> onDownload;
  final VoidCallback onMutated;

  Future<void> _renameVideo(BuildContext context, SniffedVideo video) async {
    final renamed = await showDialog<String>(
      context: context,
      builder: (_) => _RenameSniffedVideoDialog(initialTitle: video.title),
    );
    if (renamed != null && renamed.trim().isNotEmpty) {
      if (sniffer.renameItem(video.url, renamed)) {
        onMutated();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ValueListenableBuilder<int>(
      valueListenable: revision,
      builder: (ctx, _, _) {
        final items = sniffer.items;
        final anyProbing = items.any((v) => v.isProbing);
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(ctx).height * 0.72,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        '嗅探到 ${items.length} 个视频',
                        style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      if (anyProbing) ...[
                        const SizedBox(width: 8),
                        const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '探测时长与大小…',
                          style: TextStyle(
                            fontSize: 12,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (items.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 28),
                      child: Center(child: Text('暂未嗅探到可下载的视频资源')),
                    )
                  else
                    Flexible(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (_, idx) {
                          final video = items[idx];
                          final activeVariantUrl = video.effectiveUrl;
                          return Card(
                            margin: EdgeInsets.zero,
                            elevation: 0,
                            color: colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.45),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          video.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        key: Key('sniffed_rename_btn_$idx'),
                                        tooltip: '修改文件名',
                                        visualDensity: VisualDensity.compact,
                                        icon: const Icon(
                                          Icons.edit_outlined,
                                          size: 18,
                                        ),
                                        onPressed: () =>
                                            _renameVideo(ctx, video),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 4,
                                    children: [
                                      _SniffedMetaChip(
                                        label: video.displayFormat,
                                        highlight: true,
                                      ),
                                      if (video.resolution.isNotEmpty)
                                        _SniffedMetaChip(
                                          label: video.resolution,
                                        ),
                                      if (video.formattedDuration.isNotEmpty)
                                        _SniffedMetaChip(
                                          icon: Icons.schedule_rounded,
                                          label: video.formattedDuration,
                                        ),
                                      if (video.formattedSize.isNotEmpty)
                                        _SniffedMetaChip(
                                          icon: Icons.data_usage_rounded,
                                          label: video.formattedSize,
                                        ),
                                      if (video.isProbing)
                                        const _SniffedMetaChip(
                                          label: '探测中…',
                                        ),
                                    ],
                                  ),
                                  if (video.variants.length > 1) ...[
                                    const SizedBox(height: 6),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          for (var vIdx = 0;
                                              vIdx < video.variants.length;
                                              vIdx++)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                right: 6,
                                              ),
                                              child: ChoiceChip(
                                                visualDensity:
                                                    VisualDensity.compact,
                                                label: Text(
                                                  vIdx == 0
                                                      ? '${video.variants[vIdx].label} (最高清)'
                                                      : video.variants[vIdx].label,
                                                  style: const TextStyle(
                                                    fontSize: 11.5,
                                                  ),
                                                ),
                                                selected: activeVariantUrl ==
                                                    video.variants[vIdx].url,
                                                onSelected: (_) {
                                                  if (sniffer.selectVariant(
                                                    video.url,
                                                    video.variants[vIdx].url,
                                                  )) {
                                                    onMutated();
                                                  }
                                                },
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 6),
                                  Text(
                                    activeVariantUrl,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      OutlinedButton.icon(
                                        style: OutlinedButton.styleFrom(
                                          visualDensity: VisualDensity.compact,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 6,
                                          ),
                                        ),
                                        icon: const Icon(
                                          Icons.play_arrow_rounded,
                                          size: 18,
                                        ),
                                        label: const Text('播放'),
                                        onPressed: () => onPlay(video),
                                      ),
                                      const SizedBox(width: 8),
                                      OutlinedButton.icon(
                                        style: OutlinedButton.styleFrom(
                                          visualDensity: VisualDensity.compact,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 6,
                                          ),
                                        ),
                                        icon: const Icon(
                                          Icons.library_add_outlined,
                                          size: 16,
                                        ),
                                        label: const Text('网络库'),
                                        onPressed: () => onSaveToLibrary(video),
                                      ),
                                      const Spacer(),
                                      FilledButton.icon(
                                        key: Key('sniffed_download_btn_$idx'),
                                        style: FilledButton.styleFrom(
                                          visualDensity: VisualDensity.compact,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                        ),
                                        icon: const Icon(
                                          Icons.download_rounded,
                                          size: 17,
                                        ),
                                        label: const Text('下载'),
                                        onPressed: () => onDownload(video),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SniffedMetaChip extends StatelessWidget {
  const _SniffedMetaChip({
    required this.label,
    this.icon,
    this.highlight = false,
  });

  final String label;
  final IconData? icon;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bg = highlight
        ? colorScheme.primary.withValues(alpha: 0.16)
        : colorScheme.surface.withValues(alpha: 0.7);
    final fg = highlight ? colorScheme.primary : colorScheme.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 3),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: highlight ? FontWeight.w600 : FontWeight.w500,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

class _RenameSniffedVideoDialog extends StatefulWidget {
  const _RenameSniffedVideoDialog({required this.initialTitle});

  final String initialTitle;

  @override
  State<_RenameSniffedVideoDialog> createState() =>
      _RenameSniffedVideoDialogState();
}

class _RenameSniffedVideoDialogState extends State<_RenameSniffedVideoDialog> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.initialTitle);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('自定义文件名'),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        textInputAction: TextInputAction.done,
        onSubmitted: (v) => Navigator.pop(context, v.trim()),
        decoration: const InputDecoration(
          labelText: '下载文件名（不含扩展名）',
          border: OutlineInputBorder(),
          isDense: true,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _ctrl.text.trim()),
          child: const Text('确定'),
        ),
      ],
    );
  }
}

class _UserscriptSheet extends StatefulWidget {
  const _UserscriptSheet({
    required this.scripts,
    required this.onChanged,
  });

  final List<BrowserUserscript> scripts;
  final VoidCallback onChanged;

  @override
  State<_UserscriptSheet> createState() => _UserscriptSheetState();
}

class _UserscriptSheetState extends State<_UserscriptSheet> {
  final _codeCtrl = TextEditingController();

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  void _addScript() {
    final code = _codeCtrl.text.trim();
    if (code.isEmpty) return;
    widget.scripts.add(BrowserUserscript.parseFromCode(code));
    _codeCtrl.clear();
    widget.onChanged();
    setState(() {});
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
              Text(
                'Via / 用户脚本管理 (${widget.scripts.length})',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              for (var i = 0; i < widget.scripts.length; i++)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(widget.scripts[i].name),
                  subtitle: Text(widget.scripts[i].matches.join(', ')),
                  value: widget.scripts[i].enabled,
                  onChanged: (v) {
                    widget.scripts[i] = widget.scripts[i].copyWith(enabled: v);
                    widget.onChanged();
                    setState(() {});
                  },
                ),
              const SizedBox(height: 8),
              TextField(
                controller: _codeCtrl,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: '粘贴 JS 用户脚本（支持 // ==UserScript==）',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: _addScript,
                child: const Text('添加脚本'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookmarkSaveDialog extends StatefulWidget {
  const _BookmarkSaveDialog({
    required this.initialTitle,
    required this.existingFolders,
  });

  final String initialTitle;
  final List<String> existingFolders;

  @override
  State<_BookmarkSaveDialog> createState() => _BookmarkSaveDialogState();
}

class _BookmarkSaveDialogState extends State<_BookmarkSaveDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _folderCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.initialTitle);
    _folderCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _folderCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('添加书签'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                labelText: '名称',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _folderCtrl,
              decoration: const InputDecoration(
                labelText: '分组（留空为未分组，或输入新分组名）',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            if (widget.existingFolders.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  ActionChip(
                    label: const Text('未分组'),
                    onPressed: () => _folderCtrl.clear(),
                  ),
                  for (final folder in widget.existingFolders)
                    ActionChip(
                      label: Text(folder),
                      onPressed: () => _folderCtrl.text = folder,
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            (title: _titleCtrl.text.trim(), folder: _folderCtrl.text.trim()),
          ),
          child: const Text('保存'),
        ),
      ],
    );
  }
}

class _BookmarkFolderPickerDialog extends StatefulWidget {
  const _BookmarkFolderPickerDialog({
    required this.initialFolder,
    required this.existingFolders,
  });

  final String initialFolder;
  final List<String> existingFolders;

  @override
  State<_BookmarkFolderPickerDialog> createState() =>
      _BookmarkFolderPickerDialogState();
}

class _BookmarkFolderPickerDialogState
    extends State<_BookmarkFolderPickerDialog> {
  late final TextEditingController _folderCtrl;

  @override
  void initState() {
    super.initState();
    _folderCtrl = TextEditingController(text: widget.initialFolder);
  }

  @override
  void dispose() {
    _folderCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('移动书签分组'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _folderCtrl,
              decoration: const InputDecoration(
                labelText: '分组名称（留空为未分组）',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            if (widget.existingFolders.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  ActionChip(
                    label: const Text('未分组'),
                    onPressed: () => _folderCtrl.clear(),
                  ),
                  for (final folder in widget.existingFolders)
                    ActionChip(
                      label: Text(folder),
                      onPressed: () => _folderCtrl.text = folder,
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _folderCtrl.text.trim()),
          child: const Text('确定'),
        ),
      ],
    );
  }
}

class _BrowserMenuTile extends StatelessWidget {
  const _BrowserMenuTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.enabled = true,
    this.isActive = false,
    this.badgeCount = 0,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool enabled;
  final bool isActive;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final fgColor = !enabled
        ? colorScheme.onSurface.withValues(alpha: 0.35)
        : (isActive ? colorScheme.primary : colorScheme.onSurface);
    final bgColor = isActive && enabled
        ? colorScheme.primaryContainer.withValues(alpha: 0.45)
        : colorScheme.surfaceContainerHighest.withValues(alpha: 0.45);

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: enabled ? onTap : null,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Badge(
            isLabelVisible: badgeCount > 0,
            label: Text('$badgeCount'),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, size: 22, color: fgColor),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, color: fgColor),
          ),
        ],
      ),
    );
  }
}

const String _jsFullscreenInspect = r'''
(function() {
  try {
    var fs = document.fullscreenElement || document.webkitFullscreenElement;
    var vid = null;
    if (fs) {
      if (fs.tagName === 'VIDEO') {
        vid = fs;
      } else if (fs.querySelector) {
        vid = fs.querySelector('video');
      }
    }
    if (!vid || !vid.videoWidth) {
      var vids = Array.from(document.querySelectorAll('video'));
      vid = vids.find(function(v) { return !v.paused && v.videoWidth > 0; }) ||
            vids.find(function(v) { return v.videoWidth > 0; }) ||
            null;
    }
    if (fs && fs.tagName !== 'IFRAME' && !document.getElementById('__swipeRotateBtn')) {
      var host = fs.tagName === 'VIDEO' ? (fs.parentElement || document.body) : fs;
      if (host && host.appendChild) {
        var btn = document.createElement('button');
        btn.id = '__swipeRotateBtn';
        btn.type = 'button';
        btn.title = '切换横竖屏';
        btn.innerHTML =
          '<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">' +
          '<rect x="3" y="4" width="9" height="13" rx="2"/>' +
          '<path d="M12 11h7a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-9a2 2 0 0 1-2-2v-1"/>' +
          '</svg>';
        btn.style.cssText =
          'position:fixed;bottom:68px;right:16px;z-index:2147483647;' +
          'width:38px;height:38px;border-radius:19px;border:none;padding:0;' +
          'display:flex;align-items:center;justify-content:center;' +
          'background:rgba(0,0,0,0.48);color:#fff;' +
          'backdrop-filter:blur(6px);' +
          'box-shadow:0 2px 8px rgba(0,0,0,0.3);cursor:pointer;';
        btn.addEventListener('click', function(e) {
          e.stopPropagation();
          e.preventDefault();
          if (window.flutter_inappwebview) {
            window.flutter_inappwebview.callHandler('onToggleFullscreenOrientation');
          }
        });
        host.appendChild(btn);
      }
    }
    if (vid && vid.videoWidth > 0 && vid.videoHeight > 0) {
      return vid.videoHeight > vid.videoWidth ? 'portrait' : 'landscape';
    }
  } catch (_) {}
  return 'unknown';
})();
''';

const String _jsSnifferHook = r'''
(function() {
  if (window.__swipeSnifferInstalled) return;
  window.__swipeSnifferInstalled = true;
  function report(u) {
    if (!u || typeof u !== 'string') return;
    if (/(\.m3u8|\.mp4|\.webm|\.mov|\.flv)(\?|$|#)/i.test(u)) {
      try {
        window.flutter_inappwebview && window.flutter_inappwebview.callHandler('onVideoSniffed', u);
      } catch (_) {}
    }
  }
  function scanDom() {
    document.querySelectorAll('video, source').forEach(function(el) {
      report(el.currentSrc || el.src);
    });
  }
  scanDom();
  setInterval(scanDom, 2000);
  if (window.fetch) {
    var origFetch = window.fetch;
    window.fetch = function(input) {
      try { report(typeof input === 'string' ? input : (input && input.url)); } catch (_) {}
      return origFetch.apply(this, arguments);
    };
  }
  if (window.XMLHttpRequest) {
    var origOpen = XMLHttpRequest.prototype.open;
    XMLHttpRequest.prototype.open = function(method, url) {
      try { report(url); } catch (_) {}
      return origOpen.apply(this, arguments);
    };
  }
})();
''';
