/// Lightweight ad & tracker blocker for [InAppBrowserPage].
class AdblockFilter {
  AdblockFilter({
    Set<String>? customBlockedHosts,
    List<String>? customCssSelectors,
  })  : _customBlockedHosts = customBlockedHosts ?? <String>{},
        _customCssSelectors = customCssSelectors ?? <String>[];

  static const Set<String> defaultBlockedHosts = {
    'doubleclick.net',
    'googlesyndication.com',
    'googleadservices.com',
    'google-analytics.com',
    'googletagmanager.com',
    'adservice.google.com',
    'ads.yahoo.com',
    'adnxs.com',
    'criteo.com',
    'outbrain.com',
    'taboola.com',
    'popads.net',
    'popcash.net',
    'propellerads.com',
    'exoclick.com',
    'juicyads.com',
    'trafficjunky.net',
    'adsterra.com',
    'pos.baidu.com',
    'cpro.baidu.com',
    'hm.baidu.com',
    'cnzz.com',
    'umeng.com',
  };

  static const List<String> defaultCssSelectors = [
    'ins.adsbygoogle',
    '[id^="div-gpt-ad"]',
    '[class*="ad-banner"]',
    '[class*="ad_banner"]',
    '[class*="popup-ad"]',
    '[id*="ad_float"]',
    '.ad-container',
    '.ads-box',
  ];

  final Set<String> _customBlockedHosts;
  final List<String> _customCssSelectors;

  /// Builds a domain-bounded regex for WebView `ContentBlockerTrigger` so
  /// redirect/OAuth query parameters containing an ad host are not blocked.
  static String buildUrlFilterRegex(String host) {
    final escaped = RegExp.escape(host.trim().toLowerCase());
    return '^https?://([^/]+\\.)?$escaped([/:?#]|\$)';
  }

  /// Returns `true` if [uri] matches a blocked ad/tracker host.
  bool shouldBlock(Uri uri) {
    final host = uri.host.trim().toLowerCase();
    if (host.isEmpty) return false;
    for (final blocked in defaultBlockedHosts) {
      if (host == blocked || host.endsWith('.$blocked')) return true;
    }
    for (final blocked in _customBlockedHosts) {
      final b = blocked.trim().toLowerCase();
      if (b.isNotEmpty && (host == b || host.endsWith('.$b'))) return true;
    }
    return false;
  }

  /// Generates a small JS snippet that injects CSS rules to hide ad elements.
  String buildCssHideScript() {
    final allSelectors = <String>[
      ...defaultCssSelectors,
      ..._customCssSelectors.where((s) => s.trim().isNotEmpty),
    ];
    final css = '${allSelectors.join(', ')} { display: none !important; visibility: hidden !important; }';
    final escaped = css.replaceAll("'", "\\'");
    return '''
(function() {
  if (document.getElementById('__swipe_adblock_css')) return;
  var style = document.createElement('style');
  style.id = '__swipe_adblock_css';
  style.textContent = '$escaped';
  (document.head || document.documentElement).appendChild(style);
})();
''';
  }
}
