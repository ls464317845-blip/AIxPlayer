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
import '../../core/browser/local_video_downloader.dart';
import '../../core/browser/userscript_manager.dart';
import '../../core/browser/video_sniffer.dart';
import '../../core/cache/network_cache_policy.dart';
import '../../core/models/media_item.dart';
import '../../core/models/source_config.dart';
import '../../core/providers/app_providers.dart';
import '../../core/sources/media_source.dart';
import '../../core/ui/quick_snackbar.dart';
import '../feed/feed_controller.dart';
import '../library/cache_tasks_page.dart';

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
  final AdblockFilter _adblock = AdblockFilter();
  late final VideoSniffer _sniffer = VideoSniffer(adblockFilter: _adblock);
  final BrowserPersistence _persistence = BrowserPersistence();

  List<BrowserBookmark> _bookmarks = [];
  List<BrowserHistoryEntry> _history = [];
  List<BrowserUserscript> _scripts = [];

  InAppWebViewController? _webCtrl;
  bool _showHome = true;
  String _currentUrl = '';
  String _pageTitle = '';
  String? _loadError;
  bool _adblockEnabled = true;
  double _progress = 1.0;

  @override
  void initState() {
    super.initState();
    _urlCtrl = TextEditingController();
    _loadPersistedBrowserData();
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    super.dispose();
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

  void _toggleCurrentBookmark() {
    if (_showHome || _currentUrl.isEmpty) return;
    setState(() {
      if (_isCurrentBookmarked) {
        _bookmarks.removeWhere((b) => b.url == _currentUrl);
      } else {
        _bookmarks.insert(
          0,
          BrowserBookmark(
            id: 'bm_${DateTime.now().millisecondsSinceEpoch}',
            title: _pageTitle.trim().isNotEmpty ? _pageTitle.trim() : _currentUrl,
            url: _currentUrl,
            createdAt: DateTime.now(),
          ),
        );
      }
    });
    _persistBookmarks();
    showQuickFeedbackSnackBar(
      ScaffoldMessenger.of(context),
      message: _isCurrentBookmarked ? '已添加到书签' : '已取消书签收藏',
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
    _sniffer.clear();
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
    _sniffer.clear();
    _persistLastUrl('');
    setState(() {
      _showHome = true;
      _loadError = null;
      _progress = 1.0;
      _currentUrl = '';
      _pageTitle = '';
      _urlCtrl.clear();
    });
  }

  MediaItem _toMediaItem(SniffedVideo video) {
    return MediaItem(
      id: computeMediaId(_browserSourceId, video.url),
      sourceId: _browserSourceId,
      sourceType: MediaSourceType.remoteFeed,
      relativePath: video.url,
      title: video.title,
      uri: video.url,
      headersJson: video.headersJson,
      tags: [video.isHls ? 'HLS' : 'MP4', '浏览器嗅探'],
      updatedAt: DateTime.now(),
    );
  }

  Future<void> _playVideo(SniffedVideo video) async {
    final item = _toMediaItem(video);
    ref.read(feedControllerProvider.notifier).setQueue(
      [item],
      initialIndex: 0,
    );
    if (!mounted) return;
    ref.read(navigationTabProvider.notifier).selectTab(0);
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
    final cache = ref.read(networkVideoCacheProvider);
    final taskId =
        'local_dl_${video.url.hashCode}_${DateTime.now().millisecondsSinceEpoch}';
    cache.upsertExternalTask(
      NetworkCacheTaskInfo(
        itemId: taskId,
        title: video.title,
        status: CacheTaskStatus.downloading,
        triggerSource: CacheTriggerSource.manual,
        isLocalDownload: true,
        updatedAt: DateTime.now(),
      ),
    );

    final messenger = ScaffoldMessenger.of(context);
    showQuickFeedbackSnackBar(
      messenger,
      message: '开始下载到 Movies/SwipeNasPlayer…',
      action: SnackBarAction(
        label: '查看进度',
        onPressed: _openDownloadTasksPage,
      ),
    );

    var lastReportMs = 0;
    var lastTotalBytes = 0;

    try {
      final res = await LocalVideoDownloader.downloadToPublicMovies(
        url: video.url,
        title: video.title,
        isHls: video.isHls,
        headers: video.headers,
        isCancelled: () => cache.isExternalTaskCancelled(taskId),
        onProgress: (receivedBytes, totalBytes) {
          final nowMs = DateTime.now().millisecondsSinceEpoch;
          if (nowMs - lastReportMs < 250 && totalBytes == lastTotalBytes) {
            return;
          }
          lastReportMs = nowMs;
          lastTotalBytes = totalBytes;
          cache.upsertExternalTask(
            NetworkCacheTaskInfo(
              itemId: taskId,
              title: video.title,
              status: CacheTaskStatus.downloading,
              triggerSource: CacheTriggerSource.manual,
              receivedBytes: receivedBytes,
              totalBytes: totalBytes,
              isLocalDownload: true,
              updatedAt: DateTime.now(),
            ),
          );
        },
      );
      final repo = ref.read(mediaStatsRepositoryProvider);
      await repo.upsertSource(
        const SourceConfig(
          id: kDefaultDeviceMediaSourceId,
          name: '本机媒体库（默认）',
          type: MediaSourceType.local,
          rootPath: kDefaultDeviceMediaRoot,
        ),
      );
      final relPath = 'Movies/SwipeNasPlayer/${res.fileName}';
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
      await repo.upsertDiscoveredItems([localItem]);
      cache.upsertExternalTask(
        NetworkCacheTaskInfo(
          itemId: taskId,
          title: video.title,
          status: CacheTaskStatus.completed,
          triggerSource: CacheTriggerSource.manual,
          receivedBytes: res.sizeBytes,
          totalBytes: res.sizeBytes,
          localUri: res.uri,
          isLocalDownload: true,
          updatedAt: DateTime.now(),
        ),
      );
      if (!mounted) return;
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message: '已下载到 Movies/SwipeNasPlayer',
        action: SnackBarAction(
          label: '立即播放',
          onPressed: () {
            ref.read(feedControllerProvider.notifier).setQueue(
              [localItem],
              initialIndex: 0,
            );
            ref.read(navigationTabProvider.notifier).selectTab(0);
          },
        ),
      );
    } catch (e) {
      if (cache.isExternalTaskCancelled(taskId)) {
        cache.upsertExternalTask(
          NetworkCacheTaskInfo(
            itemId: taskId,
            title: video.title,
            status: CacheTaskStatus.cancelled,
            triggerSource: CacheTriggerSource.manual,
            isLocalDownload: true,
            updatedAt: DateTime.now(),
          ),
        );
        return;
      }
      cache.upsertExternalTask(
        NetworkCacheTaskInfo(
          itemId: taskId,
          title: video.title,
          status: CacheTaskStatus.failed,
          triggerSource: CacheTriggerSource.manual,
          errorMessage: '$e',
          isLocalDownload: true,
          updatedAt: DateTime.now(),
        ),
      );
      if (!mounted) return;
      showQuickFeedbackSnackBar(
        ScaffoldMessenger.of(context),
        message: '下载失败：$e',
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
    final items = _sniffer.items;
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              '嗅探到 ${items.length} 个视频',
              style: Theme.of(ctx).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final video in items)
              Card(
                child: ListTile(
                  title: Text(video.title, maxLines: 1),
                  subtitle: Text(
                    '${video.isHls ? 'HLS (.m3u8)' : 'MP4 直链'} · ${video.url}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Wrap(
                    spacing: 4,
                    children: [
                      IconButton(
                        tooltip: '立即播放',
                        icon: const Icon(Icons.play_arrow_rounded),
                        onPressed: () {
                          Navigator.pop(ctx);
                          _playVideo(video);
                        },
                      ),
                      IconButton(
                        tooltip: '加入资源库',
                        icon: const Icon(Icons.library_add_outlined),
                        onPressed: () {
                          Navigator.pop(ctx);
                          _saveToLibrary(video);
                        },
                      ),
                      IconButton(
                        tooltip: '下载到本地',
                        icon: const Icon(Icons.download_outlined),
                        onPressed: () {
                          Navigator.pop(ctx);
                          _downloadToLocalMovies(video);
                        },
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _openBookmarksSheet() {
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
                const SizedBox(height: 8),
                if (_bookmarks.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: Text('暂无书签，浏览网页时点击地址栏星标即可收藏')),
                  )
                else
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 360),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _bookmarks.length,
                      itemBuilder: (_, idx) {
                        final bm = _bookmarks[idx];
                        return ListTile(
                          dense: true,
                          leading: const Icon(Icons.bookmark_outline),
                          title: Text(bm.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                          subtitle: Text(bm.url, maxLines: 1, overflow: TextOverflow.ellipsis),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, size: 18),
                            onPressed: () {
                              setState(() => _bookmarks.removeAt(idx));
                              setSheetState(() {});
                              _persistBookmarks();
                            },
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
        ),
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
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
      children: [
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 8,
        title: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _urlCtrl,
                textInputAction: TextInputAction.go,
                onSubmitted: _navigateToInput,
                decoration: InputDecoration(
                  hintText: '输入网址或搜索关键词',
                  isDense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  border: const OutlineInputBorder(),
                  prefixIcon: IconButton(
                    tooltip: '主页',
                    icon: const Icon(Icons.home_outlined, size: 18),
                    onPressed: _goHome,
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: '前往',
              icon: const Icon(Icons.arrow_forward_rounded, size: 20),
              onPressed: () {
                FocusScope.of(context).unfocus();
                _navigateToInput(_urlCtrl.text);
              },
            ),
          ],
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
              ),
              onPressed: _toggleCurrentBookmark,
            ),
          IconButton(
            tooltip: '后退',
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            onPressed: () async {
              if (await _webCtrl?.canGoBack() ?? false) {
                await _webCtrl?.goBack();
              } else {
                _goHome();
              }
            },
          ),
          IconButton(
            tooltip: '刷新',
            icon: const Icon(Icons.refresh_rounded, size: 20),
            onPressed: () {
              if (_showHome) return;
              setState(() => _loadError = null);
              _webCtrl?.reload();
            },
          ),
          IconButton(
            tooltip: '下载与缓存任务',
            onPressed: _openDownloadTasksPage,
            icon: ValueListenableBuilder<List<NetworkCacheTaskInfo>>(
              valueListenable:
                  ref.read(networkVideoCacheProvider).tasksNotifier,
              builder: (ctx, tasks, _) {
                final activeCount = tasks.where((t) => t.isActive).length;
                return Badge(
                  isLabelVisible: activeCount > 0,
                  label: Text('$activeCount'),
                  child: const Icon(Icons.download_for_offline_outlined),
                );
              },
            ),
          ),
          PopupMenuButton<String>(
            tooltip: '浏览器菜单',
            onSelected: (value) {
              Future<void>.delayed(Duration.zero, () {
                if (!mounted) return;
                switch (value) {
                  case 'home':
                    _goHome();
                  case 'bookmarks':
                    _openBookmarksSheet();
                  case 'history':
                    _openHistorySheet();
                  case 'scripts':
                    _openUserscriptSheet();
                  case 'adblock':
                    setState(() => _adblockEnabled = !_adblockEnabled);
                }
              });
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'home', child: Text('回到主页')),
              const PopupMenuItem(value: 'bookmarks', child: Text('书签与导出 Chrome')),
              const PopupMenuItem(value: 'history', child: Text('浏览历史')),
              const PopupMenuItem(value: 'scripts', child: Text('Via 用户脚本')),
              PopupMenuItem(
                value: 'adblock',
                child: Text(_adblockEnabled ? '去广告：已开启' : '去广告：已关闭'),
              ),
            ],
          ),
        ],
      ),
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
                  final current = active.first;
                  final pct = current.progress;
                  final mb = (current.receivedBytes / (1024 * 1024))
                      .toStringAsFixed(1);
                  final label = pct != null
                      ? '正在下载 (${active.length})：${current.title} · ${(pct * 100).toStringAsFixed(0)}%'
                      : '正在下载 (${active.length})：${current.title} · $mb MB';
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
                        vertical: 6,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.downloading_rounded, size: 16),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                              const Text(
                                '查看',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(value: pct, minHeight: 2),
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
                                  final hit = _sniffer.inspectRequest(
                                    url: uri,
                                    pageTitle: _pageTitle,
                                    headers: {'Referer': _currentUrl},
                                  );
                                  if (hit != null && mounted) setState(() {});
                                },
                              );
                            },
                            onProgressChanged: (_, p) {
                              if (mounted) setState(() => _progress = p / 100.0);
                            },
                            onLoadStart: (ctrl, url) {
                              if (url != null && mounted) {
                                final urlStr = url.toString();
                                _recordHistory(urlStr, _pageTitle);
                                setState(() {
                                  _loadError = null;
                                  _currentUrl = urlStr;
                                  _urlCtrl.text = urlStr;
                                });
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
                              final hit = _sniffer.inspectRequest(
                                url: uri,
                                mimeType: req.mimeType,
                                pageTitle: _pageTitle,
                                headers: {'Referer': _currentUrl},
                              );
                              if (hit != null && mounted) {
                                setState(() {});
                                _downloadToLocalMovies(hit);
                              }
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
                              final hit = _sniffer.inspectRequest(
                                url: uri,
                                pageTitle: _pageTitle,
                                headers: {'Referer': _currentUrl},
                              );
                              if (hit != null && mounted) setState(() {});
                            },
                            onLoadStop: (ctrl, url) async {
                              if (url != null) {
                                _recordHistory(url.toString(), _pageTitle);
                              }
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
          if (!_showHome && _sniffer.count > 0)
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
