// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppStringsEn extends AppStrings {
  AppStringsEn([String locale = 'en']) : super(locale);

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabLibrary => 'Library';

  @override
  String get tabLocalLibrary => 'Local';

  @override
  String get tabNetworkLibrary => 'Network';

  @override
  String get tabBrowser => 'Browser';

  @override
  String get tabSettings => 'Settings';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get sectionAppearanceLanguage => 'Appearance & Language';

  @override
  String get themeTitle => 'Theme';

  @override
  String get languageTitle => 'Language';

  @override
  String get followSystem => 'Follow System (Recommended)';

  @override
  String get followSystemShort => 'System';

  @override
  String get followSystemSubtitle =>
      'Matches device language, with refined translations for top 20 languages';

  @override
  String get searchLanguageHint => 'Search language or region…';

  @override
  String get languagePickerTitle => 'Choose Language (Top 20 Refined)';

  @override
  String get themeIosDark => 'iOS Dark';

  @override
  String get themeIosLight => 'iOS Light';

  @override
  String get themeObsidian => 'Nebula Violet';

  @override
  String get themeAurora => 'Aurora Cyan';

  @override
  String get themeSakura => 'Sakura Mist';

  @override
  String get themeCatppuccin => 'Catppuccin Mocha';

  @override
  String get themeTokyoNight => 'Tokyo Night';

  @override
  String get themeNordFrost => 'Nord Frost';

  @override
  String get themeRosePineDawn => 'Rosé Pine Dawn';

  @override
  String get themeEverforest => 'Everforest';

  @override
  String get sectionPlaybackStorage => 'Deletion & Cache';

  @override
  String get deleteMoveToTrashTitle => 'Move to .swipe_trash (Recommended)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Restore or empty later from the Trash filter';

  @override
  String get deletePermanentTitle => 'Permanent Delete After Confirm';

  @override
  String get deletePermanentSubtitle =>
      'Immediately removes files from local storage or NAS (cannot be undone)';

  @override
  String get thumbnailCacheTitle => 'Thumbnail Cache';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return 'Hidden with .nomedia · Limit $cap · Using $size MB';
  }

  @override
  String get clearCacheButton => 'Clear';

  @override
  String get cacheClearedSnack => 'Thumbnail cache cleared';

  @override
  String get sectionPrivacy => 'Privacy & Security';

  @override
  String get privacyCurtainTitle => 'Blur & Pause in Background';

  @override
  String get privacyCurtainSubtitle =>
      'Blurs the screen as soon as you leave the app';

  @override
  String get secureScreenTitle => 'Block Screenshots & Recents Preview';

  @override
  String get secureScreenSubtitle =>
      'Hides current frame in Android app switcher (FLAG_SECURE)';

  @override
  String get appLockTitle => 'App Lock (PIN)';

  @override
  String get appLockSubtitle => 'Require unlock on launch or resume';

  @override
  String get biometricTitle => 'Allow Biometric Unlock';

  @override
  String get sectionAiEngine => 'AI Analysis & Model';

  @override
  String get aiSubtitle =>
      'Supports vision-capable multimodal models (local or cloud API) for auto summaries, tagging, and semantic search.';

  @override
  String get saveAndTestConnection => 'Save & Test';

  @override
  String get testingConnection => 'Testing…';

  @override
  String get favorite => 'Favorite';

  @override
  String get favorited => 'Favorited';

  @override
  String get notInterested => 'Not Interested';

  @override
  String get undoNotInterested => 'Undo Not Interested';

  @override
  String get markedNotInterestedSnack => 'Marked as not interested';

  @override
  String get undoAction => 'Undo';

  @override
  String get manageTags => 'Manage Tags';

  @override
  String get tagInputHint => 'Enter tags (comma-separated)…';

  @override
  String get addTagButton => 'Add';

  @override
  String get saveButton => 'Save';

  @override
  String get existingTagsTitle => 'Existing Tags';

  @override
  String get enterFullscreen => 'Fullscreen';

  @override
  String get exitFullscreen => 'Exit Fullscreen';

  @override
  String get exitClearScreen => 'Show Controls';

  @override
  String get audioOnlyHeader => 'Audio Mode · Playing in background';

  @override
  String get switchToVideo => 'Show Video';

  @override
  String get emptyFeedTitle => 'No Videos Yet';

  @override
  String get emptyFeedSubtitle =>
      'Go to Library to add local folders or a LAN NAS (SMB) share and start swiping.';

  @override
  String get scanLocalNow => 'Load Device Videos';

  @override
  String get goToLibrary => 'Open Library';

  @override
  String get viewsUnit => 'views';

  @override
  String get libraryTitle => 'Library';

  @override
  String get localLibraryTitle => 'Local';

  @override
  String get networkLibraryTitle => 'Network';

  @override
  String get allSources => 'All Sources';

  @override
  String get filterAll => 'All';

  @override
  String get filterFavorites => 'Favorites';

  @override
  String get filterDisliked => 'Disliked';

  @override
  String get filterTrash => 'Trash';

  @override
  String get searchLibraryHint => 'Search title or tags…';

  @override
  String get tagMatchAny => 'Match Any';

  @override
  String get tagMatchAll => 'Match All';

  @override
  String get clearTagFilter => 'Clear Tag Filter';

  @override
  String get batchSelect => 'Select';

  @override
  String get exitBatchSelect => 'Done';

  @override
  String get selectAll => 'Select All';

  @override
  String get deselectAll => 'Deselect All';

  @override
  String get restoreInterested => 'Restore';

  @override
  String get deleteSelected => 'Delete';

  @override
  String get autoPlayNext => 'Auto-Play Next';

  @override
  String get autoPlayNextHint => 'Advance automatically when a video ends';

  @override
  String get cleanupToTrash => 'Move to Trash';

  @override
  String get tagFilterLabel => 'Tags';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonSave => 'Save';

  @override
  String get commonCopy => 'Copy';

  @override
  String get commonClose => 'Close';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonDone => 'Done';

  @override
  String get commonReset => 'Reset';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonBack => 'Back';

  @override
  String get commonGotIt => 'Got It';

  @override
  String get commonUnknown => 'Unknown';

  @override
  String get commonEnabled => 'On';

  @override
  String get commonDisabled => 'Off';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get commonRefresh => 'Refresh';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonMore => 'More';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String get commonNever => 'Never';

  @override
  String commonSeconds(String count) {
    return '${count}s';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro';

  @override
  String get proHeroSubtitle =>
      'Offline activation · No account required · Core features stay free forever';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Active: $tier (ID $id)';
  }

  @override
  String get proPromoBanner =>
      'Fair AI-era pricing: 1-Year ¥4.9 · Lifetime ¥9.9';

  @override
  String get proBenefitsTitle => 'Pro Benefits';

  @override
  String get proBenefitVaultTitle => 'Hidden Private Folders';

  @override
  String get proBenefitVaultSub =>
      'Writes .nomedia so folders stay visible only inside AIxPlayer, hidden from system gallery';

  @override
  String get proBenefitAiTitle => 'AI Tagging & Search Suite';

  @override
  String get proBenefitAiSub =>
      'Keyframe auto-tagging, natural-language search, smart recommendations, and AI taxonomy templates';

  @override
  String get proBenefitThemesTitle => '10 Curated Themes & Custom Icons';

  @override
  String get proBenefitThemesSub =>
      'Includes 4 free themes (iOS Dark / Light / Aurora Cyan / Nebula Violet), plus 6 Pro themes and custom favorite icons';

  @override
  String get proBenefitDownloadsTitle => 'Unlimited Fast Downloads';

  @override
  String get proBenefitDownloadsSub =>
      'Removes the 3/day free limit with multi-threaded downloads and resume support';

  @override
  String get proBenefitStatsTitle => 'Deep Stats & Disk Cleanup';

  @override
  String get proBenefitStatsSub =>
      'Duplicate fingerprint finder, cold large-file cleanup, and daily/weekly/monthly/yearly reports';

  @override
  String get proBenefitPriorityTitle => 'Priority Support & Early Access';

  @override
  String get proBenefitPrioritySub =>
      'Common feature requests are prioritized, plus early access to new builds';

  @override
  String get proPromoSectionTitle => 'Simple 2-Tier Pricing';

  @override
  String get proPromoSectionSub =>
      'Pick your plan, receive an offline key (AIX-...) automatically, and activate with no account required.';

  @override
  String get proPromoTag => 'POPULAR';

  @override
  String get proPromoPermanentNote =>
      'True lifetime license · Never expires · Future updates included';

  @override
  String get proPromoOriginalPrice => 'Reg. ¥24.9';

  @override
  String get proHowToBuyTitle => 'How to Get a License Key';

  @override
  String get proHowToBuyStepsZh =>
      '1. Tap below to open the authorized store in your browser\n2. Choose a plan and receive your offline key (AIX-...) automatically\n3. Paste it back in the app to unlock all Pro features offline';

  @override
  String proOfficialQqGroup(String group) {
    return 'Official QQ Group: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'Copied QQ group: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'Copied QQ group $group. Search in QQ to join and contact the admin.';
  }

  @override
  String get proCopyQqBuyBtn => 'Copy QQ Group to Purchase';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Tap below to open the official GitHub repository in your browser\n2. Open an Issue to contact the author and request a Pro license key (AIX-...)\n3. Paste your key back in the app to unlock all Pro features offline';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'Copied GitHub URL: $url';
  }

  @override
  String get proCopyGithubBtn => 'Copy GitHub URL to Contact Author';

  @override
  String get proEnterExistingKeyBtn => 'I Have a Key · Activate Now';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '\"$feature\" is a Pro feature. Core playback, manual tags, local .nfo parsing, 4 free themes, and 3 sniffed downloads/day remain free.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Fair 2-tier offline pricing (core features stay free forever):\n· 1-Year ¥4.9\n· Lifetime ¥9.9 (Best Value)';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Official QQ Group (support · chat · feedback · custom requests):\n$group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Contact on GitHub to obtain a license key:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Enter Key';

  @override
  String get proBuyCodeBtn => 'Get Pro';

  @override
  String get proActivateDialogTitle => 'Activate AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'Paste your offline license key starting with AIX- to unlock all Pro features without internet.';

  @override
  String get proActivateEmptyErr =>
      'Please enter a license key starting with AIX-';

  @override
  String get proActivateInvalidErr =>
      'Invalid, expired, or malformed license key. Please double-check and try again.';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'Activated $tier (ID $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'No key yet? 1-Year ¥4.9 / Lifetime ¥9.9 — tap below for the authorized store. For support & custom requests, join QQ group $group.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'No license key yet? Contact the author via GitHub ($url) to request a lifetime Pro activation key.';
  }

  @override
  String get proActivateBuyRowBtn => 'Get a Key · View Pro Benefits & Pricing';

  @override
  String get proClearLicenseBtn => 'Clear License';

  @override
  String get proActivateNowBtn => 'Activate';

  @override
  String get proTierFounder50 => 'Founder Member';

  @override
  String get proTierEarly100 => 'Early Bird Founder';

  @override
  String get proTierEarly300 => 'Early Bird Lifetime';

  @override
  String get proTierEarly500 => 'Early Access Lifetime';

  @override
  String get proTierDefault => 'Pro Lifetime';

  @override
  String get speedQualityLatencyOnly => 'Latency test only';

  @override
  String get speedQualityUltra => 'Ultra (smooth 4K remux)';

  @override
  String get speedQualitySmooth => 'Smooth (easy 1080p / 4K)';

  @override
  String get speedQualityGood => 'Good (smooth 1080p)';

  @override
  String get speedQualitySlow => 'Slow (high bitrate may buffer)';

  @override
  String get cacheStrategyInstant => 'Cache Immediately';

  @override
  String get cacheStrategyBalanced => 'Smart Balanced';

  @override
  String get cacheStrategyDeepWatch => 'Deep Watch (Default)';

  @override
  String get cacheStrategyDisabled => 'Stream Only (No Cache)';

  @override
  String get cacheStrategyInstantDesc =>
      'Caches the full video in the background as soon as playback starts; ideal on fast Wi-Fi';

  @override
  String get cacheStrategyBalancedDesc =>
      'Caches after ≥ 5s or ≥ 30% played to avoid wasting space on quick skips';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Caches after ≥ 15s or ≥ 60% played to save storage';

  @override
  String get cacheStrategyDisabledDesc =>
      'Streams in real time without storing local cache files';

  @override
  String get cacheRetention1Day => '1 day';

  @override
  String get cacheRetention3Days => '3 days';

  @override
  String get cacheRetention7Days => '7 days (Default)';

  @override
  String get cacheRetention30Days => '30 days';

  @override
  String get cacheRetentionForever => 'Forever';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (Default)';

  @override
  String get cacheTriggerAuto => 'Auto cache';

  @override
  String get cacheTriggerManual => 'Manual cache';

  @override
  String get cachePausedDownload => 'Paused';

  @override
  String get cacheCanceledDownload => 'Canceled';

  @override
  String get aiModeStrict => 'Strict (Existing Only)';

  @override
  String get aiModePreferExisting => 'Prefer Existing + Few New';

  @override
  String get aiModeFree => 'Free Generation';

  @override
  String get aiModeStrictDesc =>
      'Assigns only preset tags from selected categories; never invents new tags.';

  @override
  String get aiModePreferExistingDesc =>
      'Matches existing tags first and adds 1–2 new tags only when clearly needed.';

  @override
  String get aiModeFreeDesc =>
      'Lets AI freely generate tags from frames and titles.';

  @override
  String get portraitAutoClear1s => '1s';

  @override
  String get portraitAutoClear3s => '3s (Default)';

  @override
  String get portraitAutoClear5s => '5s';

  @override
  String get portraitAutoClear10s => '10s';

  @override
  String get portraitAutoClearNever => 'Never';

  @override
  String get favIconHeart => 'Soft Heart';

  @override
  String get favIconStar => 'Rounded Star';

  @override
  String get favIconBookmark => 'Bookmark Ribbon';

  @override
  String get favIconDiamond => 'Bright Diamond';

  @override
  String get favIconSparkle => 'Sparkle';

  @override
  String get favIconCustom => 'Custom Icon';

  @override
  String get favIconHidden => 'Hidden';

  @override
  String get edgeSpeedTiered => 'Tiered Bar (Recommended)';

  @override
  String get edgeSpeedCapsule => 'Apple Capsule Bar';

  @override
  String get edgeSpeedTieredDesc =>
      'Clearly shows 2x / 1.5x / 1.25x / 1x / 0.75x tiers for easy eyes-free control';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Slim translucent fill bar with less screen obstruction; fades after 1s';

  @override
  String get edgeActionVariableSpeed => 'Multi-speed Bar';

  @override
  String get edgeActionFixed2xLock => 'Fixed 2x (Slide Down to Lock)';

  @override
  String get edgeActionMenu => 'Open Playback Menu';

  @override
  String get edgeActionDeleteSlide => 'Delete Video (Slide to Confirm)';

  @override
  String get edgeActionFixed2xLockShort => 'Fixed 2x';

  @override
  String get edgeActionMenuShort => 'Menu';

  @override
  String get edgeActionDeleteSlideShort => 'Slide Delete';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Hold to open a 5-step speed bar; slide up/down and release to apply';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Hold for 2x, slide down to lock icon to keep it; release in place to restore';

  @override
  String get edgeActionMenuDesc =>
      'Opens the playback options menu from either edge';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Shows a delete bubble beside your thumb; slide in and release to delete';

  @override
  String get videoFitContain => 'Fit';

  @override
  String get videoFitCover => 'Fill Screen';

  @override
  String get videoFitFill => 'Stretch';

  @override
  String get libBrowseFolder => 'Folders';

  @override
  String get libBrowseGrid2 => '2-Column Grid';

  @override
  String get libBrowseGrid3 => '3-Column Grid';

  @override
  String get libBrowseList => 'List';

  @override
  String get feedSourceAll => 'All Videos';

  @override
  String get feedSourceLocalOnly => 'Local Only';

  @override
  String get feedSourceNetworkOnly => 'Network Only';

  @override
  String get feedSourceCustom => 'Custom Sources';

  @override
  String get feedSourceAllDesc =>
      'Mix videos from both local and network libraries';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Only videos from this device and local folders';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'Only videos from SMB / WebDAV / NFS / remote feeds';

  @override
  String get feedSourceCustomDesc =>
      'Only videos from selected sources and folders';

  @override
  String get netThumbAlways => 'Always Extract';

  @override
  String get netThumbCachedOnly => 'On Demand (Recommended)';

  @override
  String get netThumbDisabled => 'Off';

  @override
  String get netThumbAlwaysDesc =>
      'Automatically extracts visible covers while browsing and during playback';

  @override
  String get netThumbCachedOnlyDesc =>
      'No background streaming while browsing; saves covers when cached, downloaded, or played for 3s';

  @override
  String get netThumbDisabledDesc =>
      'Do not extract or save network video covers; show poster placeholders only';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (Default)';

  @override
  String get iosDestAsk => 'Ask Each Time';

  @override
  String get iosDestAskDesc => 'Choose where to save before every download';

  @override
  String get iosDestPhotos => 'Photos';

  @override
  String get iosDestPhotosDesc =>
      'Saved videos appear directly in the iPhone Photos app';

  @override
  String get iosDestFiles => 'Files · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Saved in the app\'s Files folder without adding to Photos';

  @override
  String get iosDestPrivate => 'AIxPlayer Only';

  @override
  String get iosDestPrivateDesc =>
      'Stored privately inside the app; deleted if you uninstall';

  @override
  String get iosDestDialogTitle => 'Choose Download Destination';

  @override
  String get iosDestRemember => 'Remember my choice';

  @override
  String get dupReasonFingerprint => 'Identical size and head/tail fingerprint';

  @override
  String get dupReasonNameSize => 'Identical file name and size';

  @override
  String get dupReasonSimilarTitle =>
      'Matching normalized title (may differ in quality)';

  @override
  String get updateErrRateLimited =>
      'GitHub rate limit reached. Please try again later.';

  @override
  String updateErrHttp(String code) {
    return 'Check failed (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Could not read remote version';

  @override
  String get updateErrTimeout =>
      'Connection timed out. GitHub may be unreachable.';

  @override
  String get updateErrParse => 'Failed to parse version info';

  @override
  String get updateErrNetwork => 'Network error. GitHub may be unreachable.';

  @override
  String get updateUnknownVersion => 'Unknown version';

  @override
  String get updateDlUnsupported =>
      'In-app APK updates are not supported on this platform';

  @override
  String get updateDlUnsupportedWeb =>
      'In-app APK updates are not supported on Web';

  @override
  String updateDlFailedHttp(String code) {
    return 'Download failed (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'Downloaded file is empty';

  @override
  String get updateDlCanceled => 'Download canceled';

  @override
  String get privacyBiometricReason => 'Authenticate to unlock AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer Locked';

  @override
  String get privacyLockSubtitle =>
      'Enter your PIN or use biometrics to unlock';

  @override
  String get privacyPinHint => 'Enter PIN';

  @override
  String get privacyPinWrong => 'Incorrect PIN. Try again.';

  @override
  String get privacyUnlockBtn => 'Unlock';

  @override
  String get privacyBiometricBtn => 'Use Biometrics';

  @override
  String get privacyVaultUnavailableWeb =>
      'Hidden folders are not supported in Web preview';

  @override
  String get defaultLocalSourceName => 'Device Library (Default)';

  @override
  String get defaultBrowserDownloadTag => 'Browser Download';

  @override
  String get folderHideInvalidPath => 'Invalid folder path';

  @override
  String get folderHideWebUnsupported =>
      'Cannot change gallery visibility in Web preview';

  @override
  String get folderHideSimulated =>
      'Marked hidden (simulated on non-mobile platform)';

  @override
  String get folderUnhideDone => 'Unhidden';

  @override
  String get folderHideCleared => 'Cleared hidden state';

  @override
  String get folderHideNoNativeResult =>
      'No result returned from native bridge';

  @override
  String get folderHideIosHint =>
      'iOS does not support hiding Photos via .nomedia. Enable App Lock (Face ID) in Settings instead.';

  @override
  String get folderHideRecorded => 'Recorded hidden folder';

  @override
  String get folderUnhideRecorded => 'Removed hidden folder record';

  @override
  String get folderHideFailed => 'Could not update folder visibility';

  @override
  String llmTestConnected(String code) {
    return 'Connected (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Unexpected status: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Connection failed: $error';
  }

  @override
  String get errNetworkOpenStream => 'Unable to open network video stream';

  @override
  String get errNetworkEmptyStream => 'Empty video stream';

  @override
  String errSmbConnectFailed(String detail) {
    return 'SMB connection failed: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'SMB authentication failed. Check username and password.';

  @override
  String get errSmbShareNotFound => 'SMB share not found';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'WebDAV connection failed: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'WebDAV authentication failed. Check credentials or token.';

  @override
  String get errWebdavNotFound => 'WebDAV path not found (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'NFS connection failed: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'NFS mount failed. Check export path and permissions.';

  @override
  String get errSourceTimeout =>
      'Connection timed out. Check network or server address.';

  @override
  String errGenericFailed(String detail) {
    return 'Operation failed: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing Search';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Bookmark removed';

  @override
  String get brwBookmarkAdded => 'Bookmarked';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Added to \"$folder\"';
  }

  @override
  String get brwSniffedTag => 'Sniffed';

  @override
  String get brwSniffedSourceName => 'Sniffed Web Videos';

  @override
  String get brwSavedToNetworkLib => 'Saved to Library → Network';

  @override
  String get brwDailyLimitTitle => 'Daily Download Limit Reached';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'Free tier allows $limit downloads/day ($usedToday/$limit used today), resetting at 00:00. Online playback and saving to Network Library are unlimited. Upgrade to Pro for unlimited downloads.';
  }

  @override
  String get brwViewProBenefits => 'View Pro Benefits';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Downloading to $target…';
  }

  @override
  String get brwViewProgress => 'View Progress';

  @override
  String brwDownloadedTo(String target) {
    return 'Downloaded to $target';
  }

  @override
  String get brwPlayNow => 'Play';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Download interrupted (resume in Tasks): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Export Chrome Bookmarks';

  @override
  String get brwBookmarksExported =>
      'Bookmarks exported (compatible with Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml =>
      'Copied Chrome bookmark HTML to clipboard';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Import Chrome / Edge Bookmarks HTML';

  @override
  String get brwImportNoValidBookmarks => 'No valid bookmarks found in file';

  @override
  String brwBookmarksImportedCount(String count) {
    return 'Imported $count new bookmarks';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Bookmarks ($count)';
  }

  @override
  String get brwImportBtn => 'Import';

  @override
  String get brwExportChromeBtn => 'Export';

  @override
  String brwAllCount(String count) {
    return 'All ($count)';
  }

  @override
  String get brwUngrouped => 'Ungrouped';

  @override
  String get brwBookmarksEmpty =>
      'No bookmarks yet. Tap the star in the address bar to save a page.';

  @override
  String get brwBookmarkFolderEmpty => 'No bookmarks in this folder';

  @override
  String get brwMoveFolderTooltip => 'Move to Folder';

  @override
  String brwHistorySheetTitle(String count) {
    return 'History ($count)';
  }

  @override
  String get brwClearAll => 'Clear All';

  @override
  String get brwHistoryEmpty => 'No browsing history yet';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Eruda error: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Open a webpage before running a script';

  @override
  String brwScriptRanOnPage(String name) {
    return 'Ran \"$name\" on current page';
  }

  @override
  String get brwHome => 'Home';

  @override
  String get brwHomeSearchHint => 'Search or enter URL';

  @override
  String get brwGoTooltip => 'Go';

  @override
  String get brwFrequentSites => 'Quick Access';

  @override
  String get brwMyBookmarks => 'My Bookmarks';

  @override
  String get brwManageExport => 'Manage / Export';

  @override
  String get brwNavBack => 'Back';

  @override
  String get brwNavForward => 'Forward';

  @override
  String get brwStopLoading => 'Stop';

  @override
  String get brwMenuTooltip => 'Browser Menu';

  @override
  String get brwMenuBookmarks => 'Bookmarks';

  @override
  String get brwMenuHistory => 'History';

  @override
  String get brwMenuDownloads => 'Downloads';

  @override
  String get brwMenuUserscripts => 'Userscripts';

  @override
  String get brwAdblockOn => 'Adblock: On';

  @override
  String get brwAdblockOff => 'Adblock: Off';

  @override
  String get brwAddBookmark => 'Add Bookmark';

  @override
  String get brwReloadPage => 'Reload';

  @override
  String get brwBackToHome => 'Home';

  @override
  String get brwAddressBarHint => 'Enter URL or search query';

  @override
  String get brwUnbookmarkTooltip => 'Remove Bookmark';

  @override
  String get brwBookmarkTooltip => 'Bookmark Page';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Downloading ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Downloading ($count): $title · $size';
  }

  @override
  String get brwView => 'View';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Failed to load: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Go Home';

  @override
  String brwFoundVideosCount(String count) {
    return '$count videos found';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return 'Detected $count videos';
  }

  @override
  String get brwProbingDurationSize => 'Probing duration & size…';

  @override
  String get brwNoSniffedVideos => 'No downloadable videos detected yet';

  @override
  String get brwRenameFileTooltip => 'Rename File';

  @override
  String get brwProbing => 'Probing…';

  @override
  String brwVariantHighest(String label) {
    return '$label (Best)';
  }

  @override
  String get brwPlay => 'Play';

  @override
  String get brwDownload => 'Download';

  @override
  String get brwCustomFileNameTitle => 'Custom File Name';

  @override
  String get brwDownloadFileNameLabel => 'File name (without extension)';

  @override
  String get brwSelectedFileEmpty => 'Selected file is empty';

  @override
  String brwScriptImported(String name) {
    return 'Imported script: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Import failed: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Userscripts ($count)';
  }

  @override
  String get brwErudaTitle => 'Web Debugger (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Loads from CDN on demand (zero app size increase)';

  @override
  String get brwRun => 'Run';

  @override
  String get brwPasteUserscriptLabel =>
      'Paste JS userscript (supports // ==UserScript==)';

  @override
  String get brwImportFile => 'Import File';

  @override
  String get brwAddScript => 'Add Script';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Console Logs ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'No logs yet (console output and script errors appear here)';

  @override
  String get brwEditScriptTitle => 'Edit Script';

  @override
  String get brwScriptNameLabel => 'Script name';

  @override
  String get brwScriptMatchesLabel =>
      'Match patterns (comma-separated, e.g. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'JS code';

  @override
  String get brwNameLabel => 'Name';

  @override
  String get brwFolderInputLabel => 'Folder (leave blank for ungrouped)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Move Bookmark Folder';

  @override
  String get brwFolderNameInputLabel =>
      'Folder name (leave blank for ungrouped)';

  @override
  String get brwOpenWindowTitle => 'Open Window';

  @override
  String get brwCloseWindowTooltip => 'Close Window';

  @override
  String get feedModeSequential => 'Sequential';

  @override
  String get feedModeListLoop => 'Loop List';

  @override
  String get feedModeSingleLoop => 'Loop One';

  @override
  String get feedModeShuffleNoRepeat => 'Shuffle';

  @override
  String get feedModeSmartRecommend => 'Smart Picks';

  @override
  String get feedModeUnwatchedRecommend => 'Unwatched First';

  @override
  String get feedDefaultLocalSourceName => 'Device Library (Default)';

  @override
  String get feedAiNotConfiguredTitle => 'AI Not Configured';

  @override
  String get feedAiNotConfiguredContent =>
      'AI is not configured yet. Please set it up in Settings first.';

  @override
  String get feedAiGoToSettingsBtn => 'Open Settings';

  @override
  String get feedIntroTitle => 'Quick Tips';

  @override
  String get feedIntroContent =>
      '· Long-press anywhere to pick Feed Sources (down to local or NAS folders), speed, video details, brightness, and 200% volume boost.\n· Hold to speed up and slide to the bottom lock icon to lock/unlock speed.';

  @override
  String get feedIntroDontShowAgain => 'Don\'t Show Again';

  @override
  String get feedIntroConfirm => 'OK';

  @override
  String get feedLocalCacheDeleted => 'Local cache deleted';

  @override
  String get feedLocalCacheStarted => 'Caching locally in background';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'Already saved permanently on device';

  @override
  String get feedPromotingCacheToDownload =>
      'Saving cache as permanent download…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Saved to $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Save failed. Please retry.';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Downloading permanently to $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Resumed at $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'AI Smart Picks';

  @override
  String get feedProSmartRecommendDesc =>
      'AI Smart Picks is a Pro feature. Sequential, Loop List, Loop One, and Shuffle remain free.';

  @override
  String get feedProAiEnrichTitle => 'AI Vision Tagging';

  @override
  String get feedProAiEnrichDesc =>
      'Multimodal AI keyframe tagging is a Pro feature. Manual tags and local .nfo parsing remain free.';

  @override
  String get feedCastSystemHint =>
      'Open Wireless Display / Screen Mirroring in system settings to cast';

  @override
  String get feedAiEnriching => 'Analyzing & generating tags…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source done: generated $count tags';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Analysis failed: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Permanently Delete?';

  @override
  String feedDeletePermanentContent(String title) {
    return 'Permanently delete \"$title\"? Remote SMB deletions bypass the Trash and cannot be undone.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Delete Forever';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'File missing; cleaned up record: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Delete failed: file missing or permission denied';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Permanently deleted: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Delete failed: $error';
  }

  @override
  String get feedTrashCanceled => 'Canceled. Video was not moved.';

  @override
  String feedTrashFailed(String error) {
    return 'Move to Trash failed: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Moved to Trash: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Undo failed: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Removed from Favorites';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Slow network (~$speed). Long-press to cache.';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Slow network. Try a faster connection or long-press to cache.';

  @override
  String get feedVideoLoadFailed => 'Failed to load video';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Failed to load video: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Cannot play network video. Check your connection or server status.';

  @override
  String get feedReloadVideo => 'Reload';

  @override
  String get feedUnlockScreenTooltip => 'Unlock Screen';

  @override
  String get feedLockScreenTooltip => 'Lock Screen';

  @override
  String get feedSpeedLabel => 'Speed';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'AI Pick · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'No playable videos';

  @override
  String get feedSourceSummaryAll => 'All videos (Local + Network)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Custom (none selected)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Custom ($sources sources · $folders folders)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Custom ($count sources)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Custom: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Custom: $names +$count more';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Root)';

  @override
  String get feedSourceSheetTitle => 'Feed Sources';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Sources & Folders ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Clear All';

  @override
  String get feedSourceNoConfigured =>
      'No sources configured yet. Go to Library to scan device videos or add a network source.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · All folders';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count folders selected';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Collapse folders';

  @override
  String get feedSourceExpandFoldersTooltip => 'Select folders from tree';

  @override
  String get feedSourceCollapseAll => 'Collapse All';

  @override
  String get feedSourceExpandAll => 'Expand All';

  @override
  String get feedSourceRestoreAllFolders => 'Restore All Folders';

  @override
  String get feedOptFavoriteTapToCancel => 'Tap to remove';

  @override
  String get feedOptNotFavorited => 'Not saved';

  @override
  String get feedOptAiEnrichTitle => 'AI Analyze / Scrape Tags';

  @override
  String get feedOptCachedDeleteTitle => 'Cached Locally · Remove Cache';

  @override
  String get feedOptCacheToLocalTitle => 'Cache Locally';

  @override
  String get feedOptCachedBadge => 'Cached';

  @override
  String get feedOptTempCleanableBadge => 'Temporary';

  @override
  String get feedOptDownloadedTitle => 'Saved to Gallery';

  @override
  String get feedOptDownloadingTitle => 'Saving to Gallery…';

  @override
  String get feedOptPromoteCacheTitle => 'Keep Cache Permanently';

  @override
  String get feedOptDownloadPermanentTitle => 'Download to Gallery (Permanent)';

  @override
  String get feedOptDownloadedBadge => 'Saved';

  @override
  String get feedOptDownloadingBadge => 'Downloading';

  @override
  String get feedOptQuickPromoteBadge => 'Instant';

  @override
  String get feedOptExemptCleanBadge => 'Protected';

  @override
  String get feedOptVideoDetailsTitle => 'Video Details';

  @override
  String get feedOptVideoDetailsTrailing => 'Codec / Res / Bitrate';

  @override
  String get feedOptBrightnessTitle => 'Brightness';

  @override
  String get feedOptResetDefault => 'Reset';

  @override
  String get feedOptVolumeTitle => 'Volume';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (Boost)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return '$percent% boost';
  }

  @override
  String get feedOptVideoFitTitle => 'Aspect Ratio';

  @override
  String get feedOptVideoZoomTitle => 'Video Zoom';

  @override
  String get feedOptPlaybackOrderTitle => 'Playback Order';

  @override
  String get feedOptCastTitle => 'Cast';

  @override
  String get feedOptCastTrailing => 'Wireless Display';

  @override
  String get feedOptAudioOnlyTitle => 'Audio Mode';

  @override
  String get feedOptAudioOnlyOnTrailing => 'On (tap to turn off)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Background audio';

  @override
  String get feedOptClearScreenTitle => 'Clean View';

  @override
  String get feedOptRotateScreenTitle => 'Rotate Screen';

  @override
  String get feedOptClearScreenOffTrailing => 'Hide buttons & text';

  @override
  String get feedDetailsSourceLocal => 'Local Library';

  @override
  String get feedDetailsSourceSmb => 'SMB Share';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'NFS Share';

  @override
  String get feedDetailsSourceRemoteFeed => 'Remote Feed / Stream';

  @override
  String get feedDetailsSourceScript => 'Extension Source';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Video $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Audio $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Title';

  @override
  String get feedDetailsFieldContainer => 'Container';

  @override
  String get feedDetailsFieldVideoCodec => 'Video Codec';

  @override
  String get feedDetailsFieldAudioCodec => 'Audio Codec';

  @override
  String get feedDetailsFieldResolution => 'Resolution';

  @override
  String get feedDetailsFieldFps => 'Frame Rate';

  @override
  String get feedDetailsFieldBitrate => 'Bitrate';

  @override
  String get feedDetailsFieldDuration => 'Duration';

  @override
  String get feedDetailsFieldSize => 'File Size';

  @override
  String get feedDetailsFieldSource => 'Source';

  @override
  String get feedDetailsFieldPath => 'Path / URL';

  @override
  String get feedSpeedPickerTitle => 'Playback Speed';

  @override
  String get feedSpeedNormal1x => '1.0x Normal';

  @override
  String get feedZoomRestoredToast => 'Zoom reset';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Zoom $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Speed reset to 1x';

  @override
  String get feedSpeedLocked2xToast => 'Locked at 2x';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Speed set to $speed';
  }

  @override
  String get feedZoomResetButton => 'Reset';

  @override
  String get feedDeleteReleaseConfirm => 'Release to Delete';

  @override
  String get feedDeleteSlideInHint => 'Slide to Delete';

  @override
  String get feedSpeedReleaseRestore1x => 'Release for 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Release to lock 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'Slide down to lock 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Slide to select · Release for $speed';
  }

  @override
  String get setFavIconTitle => 'Favorite Icon';

  @override
  String get setFavIconBuiltinSection => 'Built-in Icons';

  @override
  String get setFavIconCustomSection => 'Custom Icon';

  @override
  String get setFavIconCustomFeatureName => 'Custom Favorite Icon';

  @override
  String get setFavIconCustomProDesc =>
      'Importing a custom image as your favorite icon is a Pro feature. Built-in icons remain free.';

  @override
  String get setFavIconWebUnsupported =>
      'Image import is not supported in Web preview';

  @override
  String get setFavIconPickerTitle => 'Pick Custom Favorite Icon';

  @override
  String get setFavIconImportedSnack => 'Custom favorite icon applied';

  @override
  String get setFavIconImportRowTitle => 'Import from Photos (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Custom icon active · Tap to replace';

  @override
  String get setFavIconImportEmptySub => 'Transparent PNG recommended';

  @override
  String get setFavIconClearRestore => 'Clear Custom Icon';

  @override
  String get setFavIconDisplayModeSection => 'Display Mode';

  @override
  String get setFavIconHiddenSub =>
      'Hides the button on the player; status remains in the long-press menu and double-tap toast';

  @override
  String get setGestureTitle => 'Gestures';

  @override
  String get setGesturePortraitSection => 'Portrait Feed';

  @override
  String get setGestureLandscapeSection => 'Landscape Fullscreen';

  @override
  String get setGestureVerticalSection => 'Vertical Swipes (Left / Right 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'Left Swipe for Brightness';

  @override
  String get setGestureLeftBrightnessSub =>
      'Swipe up/down on the left quarter (5%–100%)';

  @override
  String get setGestureRightVolumeTitle => 'Right Swipe for Volume';

  @override
  String get setGestureRightVolumeSub =>
      'Swipe up/down on the right quarter (0%–200%)';

  @override
  String get setGestureEdgeSection =>
      'Edge Long-Press (Classic · Left / Right 1/4)';

  @override
  String get setGestureLeftEdgeTitle => 'Left Edge Hold';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Left Edge Hold Action';

  @override
  String get setGestureRightEdgeTitle => 'Right Edge Hold';

  @override
  String get setGestureRightEdgeSheetTitle => 'Right Edge Hold Action';

  @override
  String get setGestureQuickBothVariable => 'Both Multi-speed';

  @override
  String get setGestureQuickBothFixed2x => 'Both Fixed 2x';

  @override
  String get setGestureSpeedBarSection => 'Edge Speed Bar Style';

  @override
  String get setGestureClassicTitle => 'Classic Swipe';

  @override
  String get setGestureClassicSub =>
      'Tap to pause/play · Double-tap to favorite · Hold for menu';

  @override
  String get setGestureDouyinTitle => 'Short-Video Mode';

  @override
  String get setGestureDouyinSub =>
      'Tap to toggle UI · Double-tap to pause/play · Hold for speed';

  @override
  String get setVideoFitTitle => 'Aspect Ratio & Scaling';

  @override
  String get setVideoFitLandscapeSection =>
      'Landscape Fullscreen (Recommended: Fill)';

  @override
  String get setVideoFitPortraitSection => 'Portrait Feed (Recommended: Fit)';

  @override
  String get setVideoFitContainTitle => 'Fit (Original Ratio)';

  @override
  String get setVideoFitContainSub =>
      'Shows the whole frame; may add black bars';

  @override
  String get setVideoFitCoverTitle => 'Fill Screen (Crop)';

  @override
  String get setVideoFitCoverSub =>
      'Scales proportionally to eliminate black bars with minor edge cropping';

  @override
  String get setVideoFitFillTitle => 'Stretch (Exact Fit)';

  @override
  String get setVideoFitFillSub =>
      'Fills screen without cropping; may slightly distort ratio';

  @override
  String get setNetFeedTitle => 'Feeds & WebDAV Settings';

  @override
  String get setNetFeedSavedSnack => 'Feed & WebDAV settings saved';

  @override
  String get setNetFeedIntro =>
      'Set global default headers and refresh intervals for M3U/JSON feeds and streams. Individual sources can override these.';

  @override
  String get setNetFeedUaLabel => 'Default User-Agent (optional)';

  @override
  String get setNetFeedRefererLabel => 'Default Referer (optional)';

  @override
  String get setNetFeedRefreshTitle => 'Auto-Refresh Interval';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Check for updates every $hours hours';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '${hours}h';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '${days}d';
  }

  @override
  String get setNetCacheTitle => 'Network Cache';

  @override
  String get setNetCacheThumbClearedSnack => 'Thumbnail cache cleared';

  @override
  String get setNetCacheClearedSnack => 'Network video cache cleared';

  @override
  String get setNetCacheStrategySheetTitle => 'Cache Trigger Policy';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'Network Cover Extraction';

  @override
  String get setNetCacheRetentionSheetTitle => 'Cache Retention';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Thumbnail Cache Limit';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Preview subfolders updated. Rescan network library to apply.';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Cache Size Limit';

  @override
  String get setNetCacheIosLocTitle => 'iOS Download Location';

  @override
  String get setNetCacheStorageSection => 'Storage & Cleanup';

  @override
  String get setNetCacheUsageTitle => 'Network Video Cache';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return 'Using $size ($count videos) · Limit $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Cache Tasks & Progress';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count active';
  }

  @override
  String get setNetCacheTasksViewList => 'View List';

  @override
  String get setNetCachePolicySection => 'Auto-Cache & Retention';

  @override
  String get setNetCacheStrategyTitle => 'Cache Trigger';

  @override
  String get setNetCacheRetentionTitle => 'Retention Period';

  @override
  String get setNetCacheMaxSizeTitle => 'Cache Limit';

  @override
  String get setNetCacheThumbPolicyTitle => 'Network Cover Extraction';

  @override
  String get setNetCacheSidecarTitle => 'Prefer NAS Preview Images';

  @override
  String get setNetCacheSidecarSub =>
      'Matches same-name images in the same folder or preview subfolders before falling back';

  @override
  String get setNetCacheRemoteFolderTitle => 'Preview Subfolder Names';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'Using $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Comma-separated folder names. Matching JPG/PNG/WebP images in the same folder or these subfolders are used first.';

  @override
  String get setNetCacheRestoreDefault => 'Reset Defaults';

  @override
  String get setPlaybackTitle => 'Playback & Display';

  @override
  String get setPlaybackImmersiveSection => 'Immersive Fullscreen';

  @override
  String get setPlaybackImmersiveTitle => 'Hide Status Bar in Video';

  @override
  String get setPlaybackImmersiveSub =>
      'Hides clock and battery while watching; swipe from top edge to peek';

  @override
  String get setPlaybackAutoClearSection => 'Auto-Hide UI (Classic Mode)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Hides overlays and bottom tabs after inactivity in Classic mode. Tap to bring them back.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Custom Delay';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Auto-hide delay';

  @override
  String get setPlaybackAutoClearDelayHint => 'e.g. 3';

  @override
  String get setPlaybackSecondsSuffix => 's';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'Range: 1–600 seconds (default 3s)';

  @override
  String get setPlaybackHideBottomBarTitle => 'Hide Bottom Tabs in Feed';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Hides the 4 tabs inside Feed so switching videos stays steady';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Show Bottom Tabs On';

  @override
  String get setPlaybackWakeBackOnly => 'Back Button Only';

  @override
  String get setPlaybackWakeTapOrBack => 'Tap or Back Button';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Tapping pause/play keeps tabs hidden; press Back to reveal the 4 tabs.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Tapping to show controls or pressing Back reveals the 4 tabs.';

  @override
  String get setPlaybackAutoResumeSection => 'Auto-Resume Playback';

  @override
  String get setPlaybackAutoResumeTitle => 'Resume Last Position';

  @override
  String get setPlaybackAutoResumeSub =>
      'Automatically jumps to where you left off';

  @override
  String get setPlaybackResumeMinLabel => 'Minimum video length';

  @override
  String get setPlaybackMinutesSuffix => 'min';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = no minimum (default ≥ 3 min to skip short clips)';

  @override
  String get setPlaybackResumeToastTitle => 'Show Resume Toast';

  @override
  String get setPlaybackResumeToastSub =>
      'Shows a brief \"Resumed at XX:XX\" hint in the bottom-right corner';

  @override
  String get setPlaybackResumeSafeRule =>
      'Safety rule: resumes only after ≥ 10s played and ≥ 15s remaining (< 95% progress).';

  @override
  String get setPlaybackInfoSection => 'On-Screen Info';

  @override
  String get setPlaybackResBadgeTitle => 'Resolution Badge';

  @override
  String get setPlaybackResBadgeSub =>
      'Briefly shows resolution (e.g. 1920 x 1080) at the top for 3s when a video starts';

  @override
  String get setPlaybackZoomResetTitle => 'Zoom Reset Button';

  @override
  String get setPlaybackZoomResetSub =>
      'Shows a Reset button when zoomed in; two-finger tap also resets';

  @override
  String get setPlaybackVisualSection => 'Display & Icons';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Portrait $portrait · Landscape $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'Download link copied. Open it in your browser.';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'New Version $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Current: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'A new release is available. Install over the current app to keep your library, tags, and bookmarks.';

  @override
  String get setUpdateIgnoreBtn => 'Ignore';

  @override
  String get setUpdateLaterBtn => 'Later';

  @override
  String get setUpdateNowBtn => 'Update';

  @override
  String get setUpdateCheckFailedTitle => 'Update Check Failed';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nRetry later, or download from GitHub Releases / the mirror page, or from the QQ group files.';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'Mirror';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'Could not launch the system installer. Please download and install via browser.';

  @override
  String get setUpdateDownloadingPct => 'Downloading…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Downloading $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Install Permission Needed';

  @override
  String get setUpdateDlFailedTitle => 'Update Download Failed';

  @override
  String get setUpdateNeedsPermBody =>
      'The APK has finished downloading.\n\nAllow AIxPlayer to install unknown apps in system settings, then tap Retry Install.';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nYou can also open the download page in your browser.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Network error';

  @override
  String get setUpdateRetryInstallBtn => 'Retry Install';

  @override
  String get setStatsTitle => 'Viewing Stats & Insights';

  @override
  String get setStatsPeriodDay => 'Day';

  @override
  String get setStatsPeriodWeek => 'Week';

  @override
  String get setStatsPeriodMonth => 'Month';

  @override
  String get setStatsPeriodYear => 'Year';

  @override
  String get setStatsPeriodCustom => 'Custom';

  @override
  String get setStatsWindowAll => 'All Time';

  @override
  String setStatsWindowYear(String year) {
    return '$year';
  }

  @override
  String get setStatsWindowCustom => 'Custom Range';

  @override
  String get setStatsAdvFilterTitle => 'Advanced Date Filter';

  @override
  String get setStatsQuickRanges => 'Quick Ranges';

  @override
  String get setStatsYesterday => 'Yesterday';

  @override
  String get setStatsLast7Days => 'Last 7 Days';

  @override
  String get setStatsLast30Days => 'Last 30 Days';

  @override
  String get setStatsLastMonth => 'Last Month';

  @override
  String get setStatsLastYear => 'Last Year';

  @override
  String get setStatsDatePickerHelp => 'Select any date range';

  @override
  String get setStatsCustomRangeBtn => 'Custom Date Range';

  @override
  String get setStatsDurZeroMin => '0 min';

  @override
  String setStatsDurMin(String mins) {
    return '$mins min';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours hr';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours hr $mins min';
  }

  @override
  String get setStatsAdvFilterTooltip => 'Advanced filter (custom date range)';

  @override
  String get setStatsPeriodHint =>
      'Grouped by last watched date · Tap date for custom filter';

  @override
  String get setStatsHeroAllLabel => 'Estimated Total Watch Time';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Watch Time ($period)';
  }

  @override
  String get setStatsMetricPlays => 'Plays';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Avg. Completion';

  @override
  String get setStatsMetricFavRatio => 'Favorites';

  @override
  String get setStatsRankTitle => 'Top Videos (Tap to Play)';

  @override
  String get setStatsRankRewatched => 'Most Rewatched';

  @override
  String get setStatsRankLongest => 'Longest Watch';

  @override
  String get setStatsRankRecent => 'Recently Watched';

  @override
  String get setStatsRankEmptyAll =>
      'No watch history yet. Watch a few videos to see stats here.';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'No watch history in $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'Top Videos';

  @override
  String get setStatsLibraryTitle => 'Library Breakdown';

  @override
  String get setStatsNetworkLibLabel => 'Network (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count videos · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Top Categories';

  @override
  String get setStatsCatRankSub =>
      'Weighted by play count, completion rate, and favorites';

  @override
  String get setStatsCatRankEmpty => 'Not enough watch and category data yet';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% match';
  }

  @override
  String get setStatsTagRankTitle => 'Top 8 Tags';

  @override
  String get setStatsTagRankEmpty => 'No tagged watch history yet';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Ungrouped';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '$plays plays · $watch · $completion% done · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'Failed to save PIN. Check secure storage permissions.';

  @override
  String get setPinSavedSnack => 'PIN encrypted and App Lock enabled';

  @override
  String get setLlmTestingStatus => 'Testing connection…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'You\'re up to date ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'Network error. Please retry later.';

  @override
  String get setLangSectionTop20 => 'Popular Languages (Top 20 · Refined)';

  @override
  String get setLangSectionExtended => 'More Languages (Extended)';

  @override
  String get setGestureShortClassic => 'Classic';

  @override
  String get setGestureShortDouyin => 'Short-Video';

  @override
  String get setStartupTabTitle => 'Startup Tab';

  @override
  String setStartupTabSub(String tab) {
    return 'Default tab on launch: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'All videos (Local + Network)';

  @override
  String get setFeedSourceCustomEmpty => 'Custom (none selected)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Custom ($sources sources · $folders folders)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Custom ($sources sources)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Custom: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Custom: $names +$count more';
  }

  @override
  String get setAiHelpTitle => 'Supported Protocols & Models';

  @override
  String get setAiHelpS1Title => '1. API Protocol';

  @override
  String get setAiHelpS1Body =>
      'Uses OpenAI-compatible Chat Completions:\n• Test: GET <Base URL>/models\n• Analyze / Search / Picks: POST <Base URL>/chat/completions\n• Auth: Authorization: Bearer <API Key> (optional for local servers)';

  @override
  String get setAiHelpS2Title => '2. Model Requirement (Important)';

  @override
  String get setAiHelpS2Body =>
      'Frame analysis sends image_url (data:image/jpeg;base64,...), so a vision/multimodal model is required. Text-only models work only for semantic search and recommendations.';

  @override
  String get setAiHelpS3Title => '3. Example Base URLs';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (local/LAN): http://192.168.1.100:11434/v1\n  Vision models: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (Gemini compatible):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Other compatible APIs (vLLM, OpenAI, OpenRouter, etc.): enter a Base URL ending in /v1, API key, and vision model ID.';

  @override
  String get setAiHelpS4Title => '4. Privacy';

  @override
  String get setAiHelpS4Body =>
      'Frames and metadata are sent only when you trigger AI analysis, search, or recommendations. LAN endpoints never send data to the public internet.';

  @override
  String setThemeLockedFeatureName(String name) {
    return '$name Theme';
  }

  @override
  String get setThemeLockedProDesc =>
      'Free tier includes 3 themes (iOS Dark, iOS Light, Aurora Cyan). The other 7 curated themes are unlocked with Pro.';

  @override
  String get setSectionAdvanced => 'Advanced';

  @override
  String get setAutoPlayEnterFeedTitle => 'Auto-Play on Feed Entry';

  @override
  String get setAutoPlayEnterFeedSub =>
      'When off, Feed stays paused when opened so audio doesn\'t play unexpectedly';

  @override
  String get setFeedSourceTitle => 'Feed Sources';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Portrait $portrait · Landscape $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Immersive · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Hide $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Resume ≥${min}m';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Resume any';

  @override
  String get setPlaybackResumeOffShort => 'Resume off';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'Using $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Network Sources & Scripts';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'M3U/JSON default headers · refresh every ${hours}h';
  }

  @override
  String get setSectionStats => 'Stats & Preferences';

  @override
  String get setStatsEntryTitle => 'Viewing Stats Report';

  @override
  String get setStatsEntrySub =>
      'Watch time, completion rate, top categories & tags';

  @override
  String get setStatsProFeatureName => 'Viewing Stats Report';

  @override
  String get setStatsProDesc =>
      'Total watch time, preference rankings, and library analytics are unlocked with Pro.';

  @override
  String get setAiHelpEntrySub =>
      'OpenAI-compatible protocols, vision requirements & URL examples';

  @override
  String get setAiModelLabel => 'Model Name';

  @override
  String get setAiApiKeyLabel => 'API Key (optional)';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key (optional · posters & tags)';

  @override
  String get setAiTmdbKeyHint =>
      'Leave empty to prefer local .nfo, falling back to AI analysis';

  @override
  String get setAiStrategyTitle => 'AI Tagging Policy';

  @override
  String get setAiCategoryMgrTitle => 'Categories & Tags';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats categories · $tags AI tags (batch create supported)';
  }

  @override
  String get setSectionCommunityPro => 'Community & Pro License';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · Active';

  @override
  String get setProActivateTileTitle => 'Activate AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (ID $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Enter offline key (AIX-...) to unlock all Pro features';

  @override
  String get setQqGroupTitle => 'AIxPlayer QQ Group';

  @override
  String setQqGroupSub(String group) {
    return 'Group: $group (support · chat · feedback · custom requests)';
  }

  @override
  String get setVersionLoading => 'Reading version…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (Debug)';

  @override
  String get setLicenseFree => 'Free';

  @override
  String get setAppVersionTitle => 'App Version';

  @override
  String get setVersionCopiedSnack => 'Copied version and environment info';

  @override
  String get setCheckUpdateTitle => 'Check for Updates';

  @override
  String get setCheckUpdateChecking => 'Checking for latest release…';

  @override
  String get setCheckUpdateIdle =>
      'Background checks stay silent; manual checks notify';

  @override
  String get setPinDialogTitle => 'Set Privacy PIN';

  @override
  String get setPinDialogLabel => 'Enter 4–6 digits';

  @override
  String get setPinDialogMinErr => 'Enter at least 4 digits';

  @override
  String get libSizeFilterLabel => 'Size';

  @override
  String get libSizeUnlimited => 'Any';

  @override
  String get libSizeFilterTitle => 'Filter by File Size';

  @override
  String get libSizeRangeInvalid => 'Invalid range';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '$matched / $total matched';
  }

  @override
  String get libSizeQuickRanges => 'Presets';

  @override
  String get libSizeDragToAdjust => 'Drag to adjust';

  @override
  String get libSizeNoLimit => 'No limit';

  @override
  String get libSizeExactInputHint => 'Exact value (blank = unlimited)';

  @override
  String get libSizeMin => 'Min';

  @override
  String get libSizeMax => 'Max';

  @override
  String get libSizeMinGreaterThanMax => 'Min cannot exceed Max';

  @override
  String get libSizeIncludeUnknown => 'Include unknown sizes';

  @override
  String get libSizeIncludeUnknownSub =>
      'Keep items with reported size 0 when filtering';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Apply ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Apply (Any)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | $count plays';
  }

  @override
  String libColdExportCopied(String count) {
    return 'Copied $count paths for H.265 transcoding';
  }

  @override
  String get libColdConfirmMoveTitle => 'Move to Trash?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '$count videos selected ($size).\nYou can still restore them from Trash. Continue?';
  }

  @override
  String get libColdConfirmMoveBtn => 'Move';

  @override
  String get libColdConfirmEmptyTitle => 'Empty Trash?';

  @override
  String get libColdConfirmEmptyBody =>
      'All videos in Trash will be permanently deleted. This cannot be undone.';

  @override
  String get libColdEmptyConfirmBtn => 'Empty Forever';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '$selected / $total selected ($size)';
  }

  @override
  String get libColdEmptyState =>
      'No large unwatched videos found. Storage looks great!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · $count plays · $path';
  }

  @override
  String get libDupNoneFound => 'No duplicates found';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '$exact exact groups (save $reclaim) · $suspected similar';
  }

  @override
  String get libDupSelectExtras => 'Select Extras';

  @override
  String get libDupEmptyState => 'Nice! No duplicate videos detected.';

  @override
  String get libDupExactBadge => 'Exact';

  @override
  String get libDupSuspectedBadge => 'Similar';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count copies';
  }

  @override
  String get libDupRecommendedKeep => 'Keep';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · $count plays · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Storage Cleanup';

  @override
  String get libColdEmptyTrashBtn => 'Empty Trash';

  @override
  String libCleanupTabCold(String count) {
    return 'Cold Large ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Duplicates ($count)';
  }

  @override
  String get libColdExportBtn => 'Export List';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'Trash ($count)';
  }

  @override
  String get libFolderGoUp => 'Up One Level';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos videos · $subs folders · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos videos · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'App Only';

  @override
  String get libFolderActions => 'Folder Actions';

  @override
  String get libFolderOpen => 'Open Folder';

  @override
  String get libFolderPlayAll => 'Play All in Folder';

  @override
  String get libFolderUnhideMenu => 'Unhide (Show in Gallery)';

  @override
  String get libFolderHideMenu => 'Lock & Hide (App Only)';

  @override
  String get libAiSearchEx1 => 'Favorites I watched recently';

  @override
  String get libAiSearchEx2 => 'Sci-fi or action over 10 min';

  @override
  String get libAiSearchEx3 => 'Funny NAS clips for lunch';

  @override
  String get libAiSearchEx4 => 'HD beach or travel videos';

  @override
  String libAiSearchFailed(String error) {
    return 'AI search failed: $error';
  }

  @override
  String get libAiSearchAllIndexed => 'All videos in scope are indexed';

  @override
  String libAiSearchBackfillDone(String count) {
    return 'Indexed $count videos';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Indexing interrupted: $error';
  }

  @override
  String get libAiSearchTitle => 'AI Semantic Search';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Play ($count)';
  }

  @override
  String get libAiSearchHint => 'Describe what you want to watch…';

  @override
  String get libAiSearchSubmit => 'Search';

  @override
  String get libAiSearchScopeAll => 'All';

  @override
  String get libAiSearchScopeLocal => 'Local';

  @override
  String get libAiSearchScopeNetwork => 'Network (NAS)';

  @override
  String get libAiSearchTryLabel => 'Try asking:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'AI intent · $count matches';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Offline intent · $count matches';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Indexing silently ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count videos have no summary/tag index yet';
  }

  @override
  String get libAiSearchBackfillBtn => 'Index Next 10';

  @override
  String get libAiSearchEmpty =>
      'No matches found. Try rephrasing or index more videos.';

  @override
  String get libBadgeLocal => 'Local';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Saved permanently to $dest';
  }

  @override
  String get libCachePromoteFailed =>
      'Save failed. Cached file may be missing.';

  @override
  String get libCacheTasksTitle => 'Downloads & Cache';

  @override
  String get libCacheClearFinished => 'Clear Finished';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Downloads ($total) · $active active';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Downloads ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Cache ($total) · $active active';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Cache ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'All ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Active ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Done ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'No permanent downloads yet\nSaved to Movies/AIxPlayer and exempt from cache cleanup';

  @override
  String get libCacheEmptyDownloadsActive => 'No active downloads';

  @override
  String get libCacheEmptyDownloadsCompleted => 'No completed downloads';

  @override
  String get libCacheEmptyCachesAll =>
      'No temporary caches yet\nPlay a network video or tap Cache Locally to see progress';

  @override
  String get libCacheEmptyCachesActive => 'No active cache tasks';

  @override
  String get libCacheEmptyCachesCompleted => 'No completed cache tasks';

  @override
  String get libCacheStatusQueued => 'Queued…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'Downloaded $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Paused · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Paused · $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Done · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Canceled';

  @override
  String libCacheStatusFailed(String error) {
    return 'Failed: $error';
  }

  @override
  String get libCacheUnknownError => 'Unknown error';

  @override
  String get libCacheTooltipPause => 'Pause';

  @override
  String get libCacheTooltipResume => 'Resume';

  @override
  String get libCacheTooltipCancel => 'Cancel';

  @override
  String get libCacheTooltipDeleteTask => 'Remove Task';

  @override
  String get libCacheTooltipPromote => 'Save Permanently';

  @override
  String get libCacheTooltipPlayDownload => 'Play Download';

  @override
  String get libCacheTooltipPlayCache => 'Play Cache';

  @override
  String get libTagBatchCreateCatsTitle => 'Batch Create Categories';

  @override
  String get libTagBatchCreateCatsSub =>
      'Separate with newlines or commas to create multiple categories at once:';

  @override
  String get libTagBatchCreateCatsHint =>
      'e.g. Genre, Style, Cast\nor one per line';

  @override
  String get libTagCreateAction => 'Create';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return 'Created $count categories';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Add Tags to \"$category\"';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Separate with commas, #, or newlines (tags in other categories will move here):';

  @override
  String get libTagBatchAddToCatHint =>
      'e.g. Action, Sci-Fi, Mystery\nor #Drama #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return 'Added $count tags to \"$category\"';
  }

  @override
  String get libTagRenameCatTitle => 'Rename Category';

  @override
  String get libTagCatNameLabel => 'Category name';

  @override
  String libTagPickColorTitle(String category) {
    return 'Pick Color for \"$category\"';
  }

  @override
  String get libTagApplyTplTitle => 'Apply Template';

  @override
  String get libTagAiGenTplBtn => 'AI Generate';

  @override
  String get libTagTplMergeTitle => 'Merge with existing (Recommended)';

  @override
  String get libTagTplMergeOnSub =>
      'Keeps current categories and tags; adds only missing ones';

  @override
  String get libTagTplMergeOffSub =>
      'Replaces current custom categories with the selected template';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Applied \"$title\" template';
  }

  @override
  String get libTagTplApplyBtn => 'Apply';

  @override
  String get libTagAiGenTplProName => 'AI Category Template Generator';

  @override
  String get libTagAiGenTplProDesc =>
      'Generating category templates from your library with AI is a Pro feature. Built-in templates remain free.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return 'Generated and merged $count categories';
  }

  @override
  String get libTagNeedAtLeastOneCat => 'Create at least one category first';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Move $count Selected Tags To';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count tags';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return 'Moved $count tags';
  }

  @override
  String get libTagNeedTwoToMerge => 'Select at least 2 tags to merge';

  @override
  String libTagMergedSnack(String count, String target) {
    return 'Merged $count tags into #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Delete Selected Tags?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Removes $count tags from categories and all videos (video files are not deleted).';
  }

  @override
  String get libTagRemoveBtn => 'Remove';

  @override
  String libTagBatchDeletedSnack(String count) {
    return 'Removed $count tags';
  }

  @override
  String get libTagUngrouped => 'Ungrouped';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Category: $category · $count videos';
  }

  @override
  String get libTagMoveToOtherCat => 'Move to Category';

  @override
  String get libTagRenameSyncAll => 'Rename (all videos)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Remove from Category (keep ungrouped)';

  @override
  String get libTagDeleteFromAllVideos => 'Delete from All Videos';

  @override
  String get libTagRenameTitle => 'Rename Tag';

  @override
  String get libTagNewNameLabel => 'New tag name';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return 'Renamed #$oldTag to #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return 'Removed #$tag from category';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return 'Deleted #$tag from all videos';
  }

  @override
  String get libTagAiPolicyTitle => 'AI Tagging Policy';

  @override
  String get libTagAiBuildTplShort => 'AI Template';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Categories ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Templates';

  @override
  String get libTagBatchCreateShort => 'Batch Add';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count tags · Tap to collapse';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count tags · Tap to expand';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Deleted category \"$category\"';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Batch Add Tags';

  @override
  String get libTagDeleteCatMenu => 'Delete Category';

  @override
  String get libTagCatEmptyHint => 'No tags yet. Tap below to add in bulk.';

  @override
  String get libTagBatchAddShort => 'Add Tags';

  @override
  String get libTagSearchHint => 'Search tags…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Ungrouped ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Unused ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Select Visible';

  @override
  String get libTagEmptyFilter => 'No matching tags';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count videos';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count selected';
  }

  @override
  String get libTagManagerTitle => 'Categories & Tags';

  @override
  String get libTagMultiSelectTooltip => 'Multi-Select';

  @override
  String libTagPoolTab(String count) {
    return 'All Tags ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Move';

  @override
  String get libTagMergeBtn => 'Merge';

  @override
  String get libTagCleanupBtn => 'Remove';

  @override
  String libTagParsedCount(String count) {
    return 'Detected $count:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'Merge $count Tags';
  }

  @override
  String get libTagMergeDialogSub =>
      'These tags will merge into one tag across all videos:';

  @override
  String get libTagMergeTargetLabel => 'Target tag name';

  @override
  String get libTagMergeConfirmBtn => 'Merge';

  @override
  String get libTagAiTplEmptyErr =>
      'AI returned no valid categories. Add a description and retry.';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Generation failed: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'AI Category Generator';

  @override
  String get libTagAiTplDialogSub =>
      'Describe your library type or preferences (optional; AI also checks existing titles and tags):';

  @override
  String get libTagAiTplDialogHint =>
      'e.g. Anime & MMD, Camping vlogs, Sci-fi movies…';

  @override
  String get libTagAiTplGenerating => 'Generating…';

  @override
  String get libTagAiTplGenAndMerge => 'Generate & Merge';

  @override
  String get libSrcPasswordSavedKeep => 'Password (saved · blank to keep)';

  @override
  String get libSrcPasswordKeepOrig => 'Password (blank to keep current)';

  @override
  String get libSrcPasswordKeep => 'Password (blank to keep)';

  @override
  String get libSrcPasswordOptional => 'Password (optional)';

  @override
  String get libSrcNeedHost => 'Enter a host or IP address first';

  @override
  String get libSrcFetchingShares => 'Fetching SMB shares…';

  @override
  String get libSrcNoSharesFound =>
      'Connected, but no visible shares found. Enter manually or check permissions.';

  @override
  String libSrcSharesFound(String count) {
    return 'Found $count shares. Select to add.';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count shares)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Selected share: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return 'Selected $count shares: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Failed to fetch shares: $error';
  }

  @override
  String get libSrcFetchingExports => 'Fetching NFS exports…';

  @override
  String get libSrcNoExportsFound =>
      'Connected, but no visible exports found. Enter manually (e.g. /volume1/video).';

  @override
  String libSrcExportsFound(String count) {
    return 'Found $count exports. Choose one.';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Pick NFS Export ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Selected export: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Failed to fetch exports: $error';
  }

  @override
  String get libSrcNeedHostAndExport => 'Enter host and export path first';

  @override
  String get libSrcNeedExportPath => 'Enter or browse an export path first';

  @override
  String get libSrcTestingNfs => 'Testing NFS connection…';

  @override
  String get libSrcTestNfsOk => 'Connected. NFS export is accessible.';

  @override
  String libSrcTestFailed(String error) {
    return 'Connection failed: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Enter WebDAV URL first';

  @override
  String get libSrcTestingWebDav => 'Testing WebDAV connection…';

  @override
  String get libSrcDefaultWebDavName => 'WebDAV Drive';

  @override
  String get libSrcTestWebDavOk => 'Connected. WebDAV directory is accessible.';

  @override
  String get libSrcCloudGuideTitle => 'Mounting Cloud Drives via WebDAV';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Run OpenList (AList) or CloudDrive2 on your PC, NAS, or router and sign in to your cloud drive account.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Enable WebDAV (302 redirect recommended on OpenList for direct CDN streaming).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Enter http://<LAN-IP>:<port>/dav and credentials here, tap Test, then save.';

  @override
  String get libSrcCloudGuideNote =>
      'Note: Mounting via WebDAV is the most stable and account-safe method when official cloud APIs are restricted.';

  @override
  String get libSrcNeedHostAndShare => 'Enter host and select a share first';

  @override
  String get libSrcTestingConn => 'Testing connection…';

  @override
  String get libSrcTestSmbOk => 'Connected. Share is accessible.';

  @override
  String get libSrcWebDemoDir => 'Web Demo Folder';

  @override
  String get libSrcPickLocalDirTitle => 'Select Local Video Folder';

  @override
  String get libSrcDefaultLocalFolder => 'Local Folder';

  @override
  String get libSrcDefaultLocalDirName => 'Local Directory';

  @override
  String get libSrcDefaultFeedName => 'Remote Feed';

  @override
  String get libSrcNeedNfsExport => 'Enter or select an NFS export path first';

  @override
  String get libSrcNeedSmbShare => 'Enter or select an SMB share first';

  @override
  String get libSrcEditLocalTitle => 'Edit Local Folder';

  @override
  String get libSrcEditNetworkTitle => 'Edit Network Source';

  @override
  String get libAddLocalDir => 'Add Local Folder';

  @override
  String get libAddNetworkResource => 'Add Network Source';

  @override
  String get libSrcAddTitle => 'Add Source';

  @override
  String get libSrcLocalFolderSeg => 'Local Folder';

  @override
  String get libSrcProtocolLabel => 'Protocol';

  @override
  String get libSrcProtoWebDav => 'WebDAV (incl. Cloud Mounts)';

  @override
  String get libSrcProtoFeed => 'M3U / JSON Feed';

  @override
  String get libSrcDisplayNameLabel => 'Display Name (optional)';

  @override
  String get libSrcWebDavUrlLabel => 'WebDAV URL';

  @override
  String get libSrcUserOptionalLabel => 'Username (optional)';

  @override
  String get libSrcCloudHintTitle => 'Streaming Cloud Drives?';

  @override
  String get libSrcCloudGuideBtn => 'Guide';

  @override
  String get libSrcCloudHintSub =>
      'Mount via OpenList / AList / CloudDrive2 as WebDAV and enter the URL above (302 redirect supported).';

  @override
  String get libSrcOpenListName => 'OpenList Drive';

  @override
  String get libSrcCloudDrive2Name => 'CloudDrive2 Drive';

  @override
  String get libSrcHostRequiredLabel => 'Host / IP *';

  @override
  String get libSrcPortLabel => 'Port';

  @override
  String get libSrcExportPathRequiredLabel => 'Export Path *';

  @override
  String get libSrcNfsExportHelper =>
      'Enable insecure ports on NAS; rw required for delete/trash';

  @override
  String get libSrcBrowseBtn => 'Browse';

  @override
  String get libSrcSubdirOptionalLabel => 'Subfolder (optional)';

  @override
  String get libSrcFeedUrlLabel => 'Feed URL';

  @override
  String get libSrcFeedFormatLabel => 'Format';

  @override
  String get libSrcFeedFormatAuto => 'Auto (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'M3U / M3U8 Playlist';

  @override
  String get libSrcFeedFormatJson => 'JSON / MacCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (optional)';

  @override
  String get libSrcAllLocalVideosChip => 'All Device Videos';

  @override
  String get libSrcLocalLibraryShort => 'Device Library';

  @override
  String get libSrcDirPathLabel => 'Folder Path';

  @override
  String get libSrcPickBtn => 'Browse';

  @override
  String get libSrcSmbUserLabel => 'Username (blank = guest)';

  @override
  String get libSrcShareRequiredLabel => 'Share *';

  @override
  String get libSrcShareHint => 'movies or browse';

  @override
  String get libSrcShareHelper => 'Tap Browse to pick multiple shares; omit /';

  @override
  String get libSrcMultiShareRootHelper => 'Scans root of each selected share';

  @override
  String get libSrcDomainOptionalLabel => 'Workgroup / Domain (optional)';

  @override
  String get libSrcTestConnBtn => 'Test';

  @override
  String get libSrcSaveAndScanBtn => 'Save & Scan';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Select Shares ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '$selected / $total selected';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'OK ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Web Demo Library';

  @override
  String libOfflineSourcesSuffix(String count) {
    return ' ($count offline)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return 'Analyzed $count videos';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Analysis failed: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return 'Cached $count videos locally';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Caching failed: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return 'Cleared $count local caches';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return 'Restored $count videos';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'Restored $count videos from Trash';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return 'Restored $restored, $failed failed. Check original folder or filename conflicts.';
  }

  @override
  String get libRestoreCancelled => 'Restore canceled';

  @override
  String libRestoreFailed(String error) {
    return 'Restore failed: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Permanently Delete?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'Permanently delete $count selected videos ($size)? This cannot be undone.';
  }

  @override
  String get libPermDeleteBtn => 'Delete Forever';

  @override
  String libBatchDeletedPermSnack(String count) {
    return 'Permanently deleted $count videos';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return 'Moved $count videos to Trash';
  }

  @override
  String get libCleanupCancelled => 'Canceled';

  @override
  String get libDeleteSourceTitle => 'Remove Source';

  @override
  String libDeleteSourceBody(String name) {
    return 'Remove \"$name\"?\nThis clears its library entries without deleting original files on your device or NAS.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'Removed \"$name\"';
  }

  @override
  String get libSourceEditConfig => 'Edit';

  @override
  String get libSourceRescan => 'Rescan';

  @override
  String get libSourceSpeedTest => 'Speed Test';

  @override
  String get libScanCancelledNote => ' (stopped early; scanned items kept)';

  @override
  String get libScanLimitNote => ' (scan limit reached; try a subfolder)';

  @override
  String libScanSkippedNote(String count) {
    return ', $count failed dirs skipped';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', $count stale entries cleaned';
  }

  @override
  String libScanDoneRemote(
    String name,
    String count,
    String removed,
    String skipped,
    String limit,
    String cancelled,
  ) {
    return 'Scan done: $count videos in \"$name\"$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Scan done: $count videos in \"$name\", $removed stale entries cleaned';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Scan done: $count videos in \"$name\"';
  }

  @override
  String libScanFailed(String error) {
    return 'Scan failed: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Allow All Files Access';

  @override
  String get libAllFilesAccessBody =>
      'Hiding folders requires All Files Access once. After that, hiding and restoring work in one tap.';

  @override
  String get libAllFilesAccessGrantBtn => 'Grant';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'All Files Access denied. Folder hiding canceled.';

  @override
  String get libMigrateLegacyTitle => 'Migrate Legacy Private Videos?';

  @override
  String get libMigrateLegacyBody =>
      'Migrated videos play directly in Library and Feed under your App Lock, without a separate prompt.';

  @override
  String libMigrateLegacyDone(String count) {
    return 'Migrated $count videos to private downloads';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Migration incomplete: $error';
  }

  @override
  String get libContinueBtn => 'Continue';

  @override
  String get libLockHideShort => 'Lock & Hide';

  @override
  String get libIosMoveProDesc =>
      'Move Photos videos into private app storage.';

  @override
  String get libIosFilesAppName => 'Files';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'Restore $count videos to $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return 'Lock & hide $count videos?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Restored videos will appear in $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Restored videos will appear in $dest as new items.';
  }

  @override
  String libIosLockBody(String size) {
    return 'About $size will be imported; iOS will ask to delete originals after verifying. Affects iCloud & synced devices. Uninstalling AIxPlayer deletes private videos—back up first.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Restored to $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Moved to private storage (AIxPlayer only)';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Incomplete. Refresh Library to check: $error';
  }

  @override
  String get libIosLockFolderTitle => 'Lock & Hide Entire Folder?';

  @override
  String get libIosLockFolderBody =>
      'All files move from Files into AIxPlayer and are removed if the app is uninstalled. Back up first.';

  @override
  String get libToggleFolderVisFailed => 'Failed to change folder visibility';

  @override
  String libFolderHiddenSnack(String name) {
    return 'Hidden \"$name\" (App only)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return 'Unhidden \"$name\" (gallery rescan triggered)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Refreshed: $count new local videos';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Local library is up to date ($count videos)';
  }

  @override
  String get libNetRefreshFailed =>
      'Network refresh failed. Check your connection.';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count sources failed';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Network refreshed ($count videos$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Duplicates & Storage Cleanup';

  @override
  String get libCleanupProDesc =>
      'Cold large-file analysis and duplicate fingerprint cleanup are Pro features. Regular delete and Trash remain free.';

  @override
  String libCleanupFailed(String error) {
    return 'Cleanup failed: $error';
  }

  @override
  String get libIosUnknownLocalSource => 'Could not verify local video source';

  @override
  String libIosDeletedCount(String count) {
    return 'Deleted $count videos';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return 'Deleted $count, $failed failed (records kept)';
  }

  @override
  String get libLocalTrashEmpty => 'Local Trash is empty';

  @override
  String get libEmptyLocalTrashTitle => 'Empty Local Trash?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Deletes all local Trash videos ($count, $size), including filtered-out items. In-app files cannot be recovered. Canceling the Photos prompt stops the entire operation.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Deletes all local Trash videos ($count, $size), including filtered-out items. In-app files cannot be recovered.';
  }

  @override
  String get libConfirmEmptyBtn => 'Empty';

  @override
  String get libEmptyTrashCancelled => 'Canceled. All videos kept.';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Incomplete: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return 'Emptied .swipe_trash ($count files freed)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Restored: $title';
  }

  @override
  String get libAiSearchProName => 'AI Semantic Search';

  @override
  String get libAiSearchProDesc =>
      'Cross-library AI semantic search and reranking are Pro features. Keyword search and tag filters remain free.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Layout: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Choose View Layout';

  @override
  String get libSortNewestShort => 'Newest';

  @override
  String get libSortOldestShort => 'Oldest';

  @override
  String get libSortNameAscShort => 'Name A–Z';

  @override
  String get libSortNameDescShort => 'Name Z–A';

  @override
  String get libSortSizeDescShort => 'Largest';

  @override
  String get libSortSizeAscShort => 'Smallest';

  @override
  String get libSortDurationDescShort => 'Longest';

  @override
  String get libSortDurationAscShort => 'Shortest';

  @override
  String get libSortLastPlayed => 'Recently Played';

  @override
  String get libSortPlayCountDescShort => 'Most Played';

  @override
  String get libSortPlayCountAscShort => 'Least Played';

  @override
  String get libSortColdLargeShort => 'Cold & Large';

  @override
  String get libEmptyTrashIos => 'Trash is empty';

  @override
  String get libEmptyTrashSwipe => 'Trash (.swipe_trash) is empty';

  @override
  String get libEmptyUnwatched => 'No unwatched videos';

  @override
  String get libEmptyDisliked => 'No disliked videos';

  @override
  String get libEmptyCached => 'No cached network videos';

  @override
  String libEmptySizeFilter(String range) {
    return 'No videos match size range ($range)';
  }

  @override
  String get libEmptyTagFilter => 'No videos match selected categories/tags';

  @override
  String get libEmptyNetwork =>
      'No network videos yet. Supports SMB / NFS / WebDAV.';

  @override
  String get libEmptyLocal =>
      'No local videos yet. Scan device or add a folder.';

  @override
  String get libTagFilterSheetTitle => 'Filter by Category & Tag';

  @override
  String get libManageCatsBtn => 'Manage';

  @override
  String get libSearchCatOrTagHint => 'Search categories or tags…';

  @override
  String get libCatGroupSelected => 'Group selected';

  @override
  String get libFilterWholeCat => 'Filter Group';

  @override
  String get libCatTagFilterChip => 'Tags';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Tags ($count)';
  }

  @override
  String get libSortNewestOpt => 'Newest First';

  @override
  String get libSortOldestOpt => 'Oldest First';

  @override
  String get libSortSizeDescOpt => 'Size: Largest First';

  @override
  String get libSortSizeAscOpt => 'Size: Smallest First';

  @override
  String get libSortNameAscOpt => 'Name: A–Z';

  @override
  String get libSortNameDescOpt => 'Name: Z–A';

  @override
  String get libSortDurationDescOpt => 'Duration: Longest First';

  @override
  String get libSortDurationAscOpt => 'Duration: Shortest First';

  @override
  String get libSortPlayCountDescOpt => 'Most Played First';

  @override
  String get libSortPlayCountAscOpt => 'Least Played First';

  @override
  String get libSortColdLargeOpt => 'Cold Large Files First';

  @override
  String get libCloseSortMenu => 'Close Sort Menu';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count offline)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nShowing cached entries; cached videos remain playable.';
  }

  @override
  String get libCheckingSourcesBtn => 'Checking';

  @override
  String get libSortModeTooltip => 'Sort';

  @override
  String get libClearFiltersBtn => 'Clear Filters';

  @override
  String get libRestoreToPhotosBtn => 'Restore to Photos';

  @override
  String get libRestoreBtn => 'Restore';

  @override
  String get libBatchClearCacheBtn => 'Clear Cache';

  @override
  String get libBatchCacheSelectedBtn => 'Cache';

  @override
  String get libBatchAiEnrichBtn => 'AI Tag';

  @override
  String get libIosMovingBanner => 'Moving & verifying videos. Keep app open.';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (tap to cycle · hold to pick)';
  }

  @override
  String get libSearchVideosHint => 'Search videos…';

  @override
  String get libClearSearchTooltip => 'Clear search';

  @override
  String get libMoreActionsTooltip => 'More';

  @override
  String libScanAllLocalDone(String count) {
    return 'Device scan done: $count videos found';
  }

  @override
  String get libMigrateLegacyMenu => 'Migrate Legacy Private Videos';

  @override
  String get libScanAllLocalMenu => 'Scan All Device Videos';

  @override
  String get libCacheTasksMenu => 'Downloads & Cache';

  @override
  String get libManageSourceTooltip => 'Source Options';

  @override
  String get libFilterUnwatched => 'Unwatched';

  @override
  String get libFilterCached => 'Cached';

  @override
  String get libEmptyLocalTrashTooltip => 'Empty Local Trash';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'Scanning WebDAV: $dirs dirs · $videos videos · $concurrency×';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return 'Scanning $protocol: $dirs dirs · $videos videos$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · $count skipped';
  }

  @override
  String get libStopBtn => 'Stop';

  @override
  String get libAddNetworkSourceBtn => 'Add Network Source';

  @override
  String get libCurrentFolderEmpty => 'No videos in this folder';

  @override
  String get libBackToRootBtn => 'Back to Root';

  @override
  String get libFolderLockProName => 'Hidden Private Folders';

  @override
  String get libFolderLockProDesc =>
      'Locked folders stay visible only inside AIxPlayer and hidden from the system gallery. Upgrade to Pro to unlock.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Speed Test · $name';
  }

  @override
  String get libSpeedTestRunning => 'Testing latency and read speed…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Latency: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Read speed: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Sample: $mb MB / ${sec}s';
  }

  @override
  String get libSpeedTestNoVideos =>
      'No videos in this source to benchmark throughput';

  @override
  String get libSpeedTestNoSample => 'Could not measure throughput';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Playback rating: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Speed test failed';

  @override
  String get libSpeedTestRetestBtn => 'Retest';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count plays';
  }

  @override
  String get proBenefitNasUploadTitle => 'Upload Local Videos to NAS';

  @override
  String get proBenefitNasUploadSub =>
      'Batch & folder upload to SMB, WebDAV, and NFS with optional local space cleanup.';

  @override
  String get nasUploadFeatureName => 'Upload to NAS';

  @override
  String get nasUploadProDesc =>
      'Upload single videos, multi-selected batches, or whole folders from your device to SMB, WebDAV, or NFS shares with remote folder browsing, conflict handling, and optional local cleanup.';

  @override
  String get nasUploadActionLabel => 'Upload to NAS';

  @override
  String get nasUploadFolderActionLabel => 'Upload folder to NAS';

  @override
  String get nasUploadPickLocalBtn => 'Upload local videos';

  @override
  String get nasUploadSheetTitle => 'Upload to NAS';

  @override
  String nasUploadSummaryCount(String count, String size) {
    return '$count video(s) to upload ($size)';
  }

  @override
  String get nasUploadNoSourcesTitle => 'No writable NAS sources configured';

  @override
  String get nasUploadNoSourcesSub =>
      'Add an SMB, WebDAV, or NFS source in Library → Network first to upload local videos.';

  @override
  String get nasUploadSelectTargetLabel => 'Target NAS source';

  @override
  String get nasUploadTargetDirLabel => 'Target folder';

  @override
  String get nasUploadRootDirLabel => 'Root';

  @override
  String get nasUploadNewFolderBtn => 'New folder';

  @override
  String get nasUploadNewFolderTitle => 'Create remote folder';

  @override
  String get nasUploadNewFolderHint => 'Folder name (e.g. PhoneBackup)';

  @override
  String get nasUploadDirEmpty => 'No subfolders here';

  @override
  String get nasUploadConflictLabel => 'If file exists';

  @override
  String get nasUploadConflictRename => 'Auto-rename';

  @override
  String get nasUploadConflictSkip => 'Skip';

  @override
  String get nasUploadConflictOverwrite => 'Overwrite';

  @override
  String get nasUploadDeleteLocalTitle => 'Clean up local source after upload';

  @override
  String get nasUploadDeleteLocalSub =>
      'Only removes successfully uploaded files per your delete preference to free phone storage';

  @override
  String get nasUploadStartBtn => 'Start upload';

  @override
  String nasUploadEnqueuedToast(String count) {
    return 'Added $count video(s) to upload queue';
  }

  @override
  String get nasUploadViewProgressBtn => 'View';

  @override
  String libCacheTabUploads(String count) {
    return 'Uploads ($count)';
  }

  @override
  String libCacheTabUploadsActive(String count, String active) {
    return 'Uploads ($count · $active active)';
  }

  @override
  String get proTierYear1 => '1-Year Pro';

  @override
  String get proTierYear3 => '3-Year Pro';

  @override
  String get proTierYear5 => '5-Year Pro';

  @override
  String proActivatedStatusWithExpiry(
    String tier,
    String id,
    String date,
    int days,
  ) {
    return 'Active: $tier (ID $id) · Valid until $date (${days}d left)';
  }

  @override
  String proValidUntilShort(String date) {
    return 'Valid until $date';
  }

  @override
  String get proClockRollbackWarning =>
      'System clock rollback detected. Term-based Pro access is paused until automatic date & time are restored (lifetime keys are unaffected).';

  @override
  String get proPlanYear1Title => '1-Year Plan';

  @override
  String get proPlanYear1Sub => 'Easy start · 1 full year of Pro';

  @override
  String get proPlanYear3Title => '3-Year Plan';

  @override
  String get proPlanYear3Sub => 'Legacy plan (discontinued)';

  @override
  String get proPlanLifetimeTitle => 'Lifetime Plan';

  @override
  String get proPlanLifetimeSub =>
      'Just ¥5 more · True lifetime · Future updates included';

  @override
  String get proPlanRecommendedBadge => 'BEST VALUE';

  @override
  String get proFreeAlwaysAvailableNote =>
      'Free tier includes local/NAS playback, manual tags, 4 themes, and 3 sniffed downloads/day. Core free features remain available forever even after a term plan expires.';

  @override
  String proCopiedMallUrl(String url) {
    return 'Copied store link: $url';
  }

  @override
  String get proCopiedMallUrlGuide =>
      'Copied authorized store link. Open in your browser to purchase and receive your key automatically.';

  @override
  String get proCopyMallBuyBtn => 'Copy Authorized Store Link';

  @override
  String get proOpenMallBuyBtn => 'Open Authorized Store';

  @override
  String get proOpenGithubBtn => 'Open GitHub Repository';

  @override
  String proSupportQqFooter(String group) {
    return 'Support · chat · feedback · custom requests: QQ Group $group (tap to copy)';
  }

  @override
  String get welcomeDialogTitle => 'Welcome to AIxPlayer';

  @override
  String get welcomeTagline =>
      'A local short-video player even better than TikTok';

  @override
  String get welcomePoint1Title => 'Privacy & Security Promise';

  @override
  String get welcomePoint1Body =>
      'AIxPlayer never uploads your local files. Zero ads, zero telemetry, zero hidden background malware — open source for full transparency.';

  @override
  String get welcomePoint2Title => 'Free Tier Covers Everyday Use';

  @override
  String get welcomePoint2Body =>
      'Local & NAS playback, manual tags, 4 free themes, and 3 sniffed downloads/day stay free — built with passion.';

  @override
  String get welcomePoint3Title => 'A Note from the Developer';

  @override
  String get welcomePoint3Body =>
      'Built by a developer with years of mobile experience, spending billions of tokens on top-tier paid AI models over weeks of late nights. If you enjoy it, consider a Pro plan to support ongoing updates — thanks to AI lowering software costs, great tools can stay affordable and keep evolving.';

  @override
  String get welcomeViewDetailsBtn => 'Learn More';

  @override
  String get welcomeConfirmBtn => 'Got It, Let\'s Go';

  @override
  String get aboutAppTitle => 'About App & Author';

  @override
  String get aboutAppEntrySub => 'Version, updates & developer note';

  @override
  String get aboutTrustBadges => 'No Ads · No Telemetry · Data Stays Local';

  @override
  String get aboutPrivacyTitle => 'Privacy & Security Promise';

  @override
  String get aboutPrivacyPoint1 =>
      'Never uploads your local videos, photos, or private files.';

  @override
  String get aboutPrivacyPoint2 =>
      'No background viruses, trojans, stealth tasks, or hidden tracking.';

  @override
  String get aboutPrivacyPoint3 =>
      'No splash ads or commercial telemetry — watch history stays strictly on your device.';

  @override
  String get aboutPrivacyPoint4 =>
      'Open-source codebase for auditing; Pro keys use offline Ed25519 verification with no account required.';

  @override
  String get aboutAuthorTitle => 'About the Author & Story';

  @override
  String get aboutAuthorParagraph1 =>
      'I am an indie developer with years of mobile engineering experience. To build a truly smooth, private, no-nonsense local & NAS short-video player, I spent weeks of late nights in the AI era leveraging top-tier paid models and billions of tokens to polish AIxPlayer.';

  @override
  String get aboutAuthorParagraph2 =>
      'The free tier already covers everyday needs for most users — feel free to enjoy it as long as you like.';

  @override
  String get aboutAuthorParagraph3 =>
      'If AIxPlayer genuinely helps you, consider supporting with a Pro plan. Pricing is kept modest (1-Year ¥4.9 / Lifetime ¥9.9) — AI has brought software costs down, and I hope fair pricing helps thoughtful indie software survive and keep improving.';

  @override
  String get aboutLinksTitle => 'Support & Community';

  @override
  String get aboutViewProBtn => 'View Pro Benefits & 2-Tier Pricing';

  @override
  String aboutCopyQqBtn(String group) {
    return 'Copy QQ Group $group';
  }

  @override
  String get aboutCopyQqSub => 'Support · chat · feedback · custom requests';

  @override
  String get aboutCopyGithubBtn => 'Copy GitHub Repository URL';

  @override
  String get proPasteKeyTooltip => 'Paste from clipboard';

  @override
  String get proActivateBuyCardTitle => 'No key yet? View Benefits & Plans';

  @override
  String get proActivateBuyCardSubZh => '1-Year ¥4.9 · Lifetime ¥9.9';

  @override
  String get proActivateBuyCardSubIntl =>
      'View Pro benefits & get a license key';

  @override
  String proActivateSupportQqLine(String group) {
    return 'QQ Group $group (support/custom · tap to copy)';
  }

  @override
  String proActivateSupportQqBuyLine(String group) {
    return 'QQ Group $group (buy/support/custom · tap to copy)';
  }

  @override
  String get proHowToBuyStepsQqZh =>
      '1. Copy the official QQ group number below and join\n2. Contact the admin to get your offline key (AIX-...)\n3. Paste it back in the app to unlock all Pro features';

  @override
  String proCopyQqGroupBuyBtn(String group) {
    return 'Copy QQ Group $group to Buy';
  }

  @override
  String proPlanSelectedDialogTitle(String plan, String price) {
    return '$plan ($price)';
  }

  @override
  String proPlanSelectedDialogBodyQq(String group, String plan) {
    return 'Offline license keys are issued via our community group. Join official QQ group $group and message the admin for \"$plan\". Paste your AIX-... key back here to unlock instantly.';
  }

  @override
  String proPlanSelectedDialogBodyMall(String plan) {
    return 'Tap below to open the authorized store, choose \"$plan\", and receive your offline key (AIX-...) automatically.';
  }

  @override
  String proPlanSelectedDialogBodyIntl(String plan) {
    return 'Tap below to open the official GitHub repository and open an Issue mentioning \"$plan\" to request your offline key (AIX-...).';
  }

  @override
  String get setNetCachePlaybackSection => 'Playback Buffer & Preload';

  @override
  String get setNetCacheBufferCapTitle => 'Player Buffer Limit';

  @override
  String get setNetCacheBufferCapSheetTitle => 'Select Player Buffer Limit';

  @override
  String get setNetCachePreloadModeTitle => 'Adjacent Video Preload';

  @override
  String get setNetCachePreloadModeSheetTitle => 'Select Preload Mode';

  @override
  String get playerBufferAdaptiveAuto => 'Smart Adaptive (Recommended)';

  @override
  String get playerBufferAdaptiveAutoDesc =>
      'Dynamically tunes buffer ceiling, HTTP window, and preload budget from live throughput, TTFB, and video bitrate';

  @override
  String get playerBufferLight8Mb => '8 MB (Fast Start)';

  @override
  String get playerBufferLight8MbDesc =>
      'Minimal memory & instant start, ideal for low-RAM phones or cellular networks';

  @override
  String get playerBufferBalanced32Mb => '32 MB (Balanced · Recommended)';

  @override
  String get playerBufferBalanced32MbDesc =>
      'Balanced first-frame speed and smooth seek-back caching (neighbor preloads stay 4 MB)';

  @override
  String get playerBufferLarge64Mb => '64 MB (Large)';

  @override
  String get playerBufferLarge64MbDesc =>
      'Larger read-ahead & seek-back window for high-bitrate 4K NAS streams';

  @override
  String get playerBufferUltra128Mb => '128 MB (Ultra)';

  @override
  String get playerBufferUltra128MbDesc =>
      'Maximum demuxer cache for high-RAM devices on fast wired/Wi-Fi LANs';

  @override
  String get feedPreloadOff => 'Off';

  @override
  String get feedPreloadOffDesc =>
      'Load only the active video; zero background bandwidth or NAS concurrency';

  @override
  String get feedPreloadLight => 'Light (Recommended)';

  @override
  String get feedPreloadLightDesc =>
      'Preloads 4 MB / 2 s of the next video only after the current video starts rendering';

  @override
  String get feedPreloadAggressive => 'Aggressive';

  @override
  String get feedPreloadAggressiveDesc =>
      'Preloads both adjacent directions after playback starts for instant back-and-forth swiping';

  @override
  String get libBatchMoveBtn => 'Move';

  @override
  String get moveToFolderSheetTitle => 'Move to Folder';

  @override
  String moveToFolderSummaryCount(String count) {
    return 'Move $count video(s) physically';
  }

  @override
  String get moveToFolderHintBanner =>
      'Files will be physically moved to the target folder (visible on other devices via NAS). Favorites, tags, progress, and covers are preserved.';

  @override
  String get moveToFolderConfirmBtn => 'Move Here';

  @override
  String get moveToFolderLocalRootLabel => 'Storage Root';

  @override
  String get moveToFolderNewFolderTitle => 'New Folder';

  @override
  String get moveToFolderNewFolderHint => 'Folder name (e.g. Favorites)';

  @override
  String get moveToFolderMultiSourceError =>
      'Selected videos belong to multiple sources. Please filter to a single source before moving.';

  @override
  String get moveToFolderUnsupportedSource =>
      'This source does not support moving files.';

  @override
  String get moveToFolderCrossShareUnsupported =>
      'Moving across SMB share roots is not supported yet.';

  @override
  String get moveToFolderWebDavUnsupported =>
      'This WebDAV server does not support server-side MOVE.';

  @override
  String get moveToFolderNeedPermissionTitle => 'All Files Access Required';

  @override
  String get moveToFolderNeedPermissionBody =>
      'On Android 11+, moving local videos to another folder requires All Files Access permission. Open settings now?';

  @override
  String moveToFolderProgress(String current, String total) {
    return 'Moving $current/$total…';
  }

  @override
  String moveToFolderDoneSummary(String moved, String skipped, String failed) {
    return 'Done: $moved moved, $skipped skipped, $failed failed';
  }

  @override
  String get debugLogTitle => 'Debug Logs';

  @override
  String get debugLogEntrySubOff =>
      'Disabled · Enable only for troubleshooting';

  @override
  String debugLogEntrySubOn(String count) {
    return 'Enabled · $count entries';
  }

  @override
  String get debugLogSearchHint => 'Search logs…';

  @override
  String get debugLogPrevMatch => 'Previous match';

  @override
  String get debugLogNextMatch => 'Next match';

  @override
  String get debugLogFilterAll => 'All';

  @override
  String get debugLogFilterError => 'Error';

  @override
  String get debugLogFilterWarn => 'Warn';

  @override
  String get debugLogFilterPerf => 'Perf';

  @override
  String get debugLogFilterInfo => 'Info';

  @override
  String get debugLogEmptyDisabled =>
      'Debug logging is off.\nEnable it below and reproduce the issue to collect diagnostic logs.';

  @override
  String get debugLogEmptyNoMatches =>
      'No log entries match your current filter or search.';

  @override
  String get debugLogEmptyWaiting =>
      'Logging is active. Waiting for new entries…\n(Play or swipe videos to capture timing and status logs)';

  @override
  String get debugLogCopyBtn => 'Copy Logs';

  @override
  String get debugLogExportBtn => 'Download / Export';

  @override
  String get debugLogFeedbackBtn => 'Copy Bug Report Template';

  @override
  String debugLogCopiedSnack(String count) {
    return 'Copied debug logs ($count entries, secrets redacted)';
  }

  @override
  String get debugLogLineCopiedSnack => 'Log entry copied';

  @override
  String get debugLogFeedbackCopiedSnack =>
      'Copied report template. Paste it and add issue details.';

  @override
  String get debugLogExportedSnack => 'Debug log exported to file';

  @override
  String get debugLogExportFallbackSnack =>
      'Save canceled — copied logs to clipboard instead';

  @override
  String get debugLogExportDialogTitle => 'Export Debug Logs';

  @override
  String get debugLogSwitchTitle => 'Enable Debug Logging';

  @override
  String debugLogSwitchSubOn(String count) {
    return 'Local only · $count entries captured';
  }

  @override
  String get debugLogSwitchSubOff =>
      'Off by default · Keeps recent errors in memory only';

  @override
  String get debugLogMaxLinesTitle => 'Max Log Lines';

  @override
  String debugLogMaxLinesSub(String current) {
    return 'Current $current lines (default 5000)';
  }

  @override
  String get debugLogMaskPathsTitle => 'Hide Filenames & Paths on Export';

  @override
  String get debugLogMaskPathsSub =>
      'Passwords, tokens, and license keys are always redacted';

  @override
  String get debugLogClearTitle => 'Clear All Logs';

  @override
  String get debugLogClearSub => 'Deletes both in-memory and local log file';

  @override
  String get debugLogClearConfirmTitle => 'Clear debug logs?';

  @override
  String get debugLogClearConfirmBody =>
      'All saved log entries will be deleted permanently.';

  @override
  String get debugLogClearedSnack => 'All debug logs cleared';

  @override
  String get debugLogPrivacyNotice =>
      'Stored locally only · Never auto-uploaded · Exported only when you tap Copy or Export';

  @override
  String get debugLogJumpBottomTooltip => 'Jump to latest';

  @override
  String get debugLogClearTooltip => 'Clear logs';
}
