import 'dart:convert';

import 'adblock_filter.dart';

/// A video stream discovered by [VideoSniffer] inside [InAppBrowserPage].
class SniffedVideo {
  const SniffedVideo({
    required this.url,
    required this.title,
    required this.isHls,
    required this.headers,
    required this.discoveredAt,
    this.mimeType = '',
  });

  final String url;
  final String title;
  final bool isHls;
  final Map<String, String> headers;
  final DateTime discoveredAt;
  final String mimeType;

  String get headersJson => jsonEncode(headers);
}

/// Inspects WebView resource requests/responses and collects playable video URLs.
class VideoSniffer {
  VideoSniffer({AdblockFilter? adblockFilter})
      : _adblock = adblockFilter ?? AdblockFilter();

  final AdblockFilter _adblock;
  final Map<String, SniffedVideo> _found = {};

  List<SniffedVideo> get items => _found.values.toList(growable: false);
  int get count => _found.length;

  void clear() => _found.clear();

  /// Inspects a loaded URL / MIME type and records it if it is a playable video.
  SniffedVideo? inspectRequest({
    required Uri url,
    String? mimeType,
    String? pageTitle,
    Map<String, String> headers = const {},
  }) {
    if (url.scheme != 'http' && url.scheme != 'https') return null;
    if (_adblock.shouldBlock(url)) return null;

    final pathLower = url.path.toLowerCase();
    final mimeLower = (mimeType ?? '').toLowerCase();

    final isHls = pathLower.endsWith('.m3u8') ||
        mimeLower.contains('mpegurl') ||
        mimeLower.contains('vnd.apple.mpegurl');
    final isDirectVideo = pathLower.endsWith('.mp4') ||
        pathLower.endsWith('.webm') ||
        pathLower.endsWith('.mov') ||
        pathLower.endsWith('.flv') ||
        pathLower.endsWith('.m4v') ||
        mimeLower.startsWith('video/');

    if (!isHls && !isDirectVideo) return null;

    final key = url.toString();
    if (_found.containsKey(key)) return null;

    final fallbackTitle = url.pathSegments.isNotEmpty
        ? Uri.decodeComponent(url.pathSegments.last)
        : url.host;
    final cleanTitle =
        (pageTitle != null && pageTitle.trim().isNotEmpty) ? pageTitle.trim() : fallbackTitle;

    final item = SniffedVideo(
      url: key,
      title: cleanTitle,
      isHls: isHls,
      mimeType: mimeType ?? '',
      headers: Map<String, String>.from(headers),
      discoveredAt: DateTime.now(),
    );
    _found[key] = item;
    return item;
  }
}
