// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppStringsHi extends AppStrings {
  AppStringsHi([String locale = 'hi']) : super(locale);

  @override
  String get tabFeed => 'फ़ीड';

  @override
  String get tabLibrary => 'लाइब्रेरी';

  @override
  String get tabLocalLibrary => 'लोकल';

  @override
  String get tabNetworkLibrary => 'नेटवर्क';

  @override
  String get tabBrowser => 'ब्राउज़र';

  @override
  String get tabSettings => 'सेटिंग्स';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get sectionAppearanceLanguage => 'दिखावट और भाषा';

  @override
  String get themeTitle => 'ऐप थीम';

  @override
  String get languageTitle => 'ऐप भाषा';

  @override
  String get followSystem => 'सिस्टम के अनुसार (अनुशंसित)';

  @override
  String get followSystemShort => 'सिस्टम';

  @override
  String get followSystemSubtitle =>
      'डिवाइस की भाषा से स्वतः मिलान, शीर्ष 20 भाषाएँ परिष्कृत';

  @override
  String get searchLanguageHint => 'देश या भाषा खोजें…';

  @override
  String get languagePickerTitle => 'भाषा चुनें (शीर्ष 20 परिष्कृत)';

  @override
  String get themeIosDark => 'iOS डार्क';

  @override
  String get themeIosLight => 'iOS लाइट';

  @override
  String get themeObsidian => 'सिनेमा ऑब्सीडियन';

  @override
  String get themeAurora => 'ऑरोरा सियान';

  @override
  String get themeSakura => 'मिस्टी साकुरा';

  @override
  String get themeCatppuccin => 'Catppuccin मोका';

  @override
  String get themeTokyoNight => 'टोक्यो नाइट';

  @override
  String get themeNordFrost => 'नॉर्ड फ्रॉस्ट';

  @override
  String get themeRosePineDawn => 'रोज़ पाइन डॉन';

  @override
  String get themeEverforest => 'एवरफ़ॉरेस्ट';

  @override
  String get sectionPlaybackStorage => 'हटाने की नीति और कैश';

  @override
  String get deleteMoveToTrashTitle => '.swipe_trash में भेजें (अनुशंसित)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'बाद में रीस्टोर या क्लीनअप बिन से साफ़ किया जा सकता है';

  @override
  String get deletePermanentTitle => 'पुष्टि के बाद स्थायी रूप से हटाएँ';

  @override
  String get deletePermanentSubtitle =>
      'लोकल स्टोरेज या NAS से सीधे हटाता है, वापस नहीं लाया जा सकता';

  @override
  String get thumbnailCacheTitle => 'थंबनेल कैश';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return '.nomedia से अलग · सीमा $cap · उपयोग $size MB';
  }

  @override
  String get clearCacheButton => 'साफ़ करें';

  @override
  String get cacheClearedSnack => 'थंबनेल कैश साफ़ हो गया';

  @override
  String get sectionPrivacy => 'गोपनीयता और सुरक्षा';

  @override
  String get privacyCurtainTitle => 'बैकग्राउंड में ब्लर करें और रोकें';

  @override
  String get privacyCurtainSubtitle =>
      'ऐप छोड़ते ही स्क्रीन धुंधली करता है ताकि कोई झांक न सके';

  @override
  String get secureScreenTitle => 'स्क्रीनशॉट रोकें और प्रीव्यू छुपाएँ';

  @override
  String get secureScreenSubtitle =>
      'Android रीसेंट्स कार्ड में स्क्रीन नहीं दिखती';

  @override
  String get appLockTitle => 'ऐप लॉक (PIN कोड)';

  @override
  String get appLockSubtitle => 'ऐप खोलने या लौटने पर अनलॉक माँगें';

  @override
  String get biometricTitle => 'फ़िंगरप्रिंट / फ़ेस अनलॉक की अनुमति दें';

  @override
  String get sectionAiEngine => 'AI पहचान और मॉडल सेटिंग्स';

  @override
  String get aiSubtitle =>
      'मल्टीमॉडल विज़न मॉडल (लोकल या ऑनलाइन API) का उपयोग कर विवरण, टैग और स्मार्ट खोज देता है।';

  @override
  String get saveAndTestConnection => 'सहेजें और कनेक्शन जाँचें';

  @override
  String get testingConnection => 'जाँच हो रही है…';

  @override
  String get favorite => 'पसंदीदा';

  @override
  String get favorited => 'पसंदीदा में';

  @override
  String get notInterested => 'दिलचस्पी नहीं';

  @override
  String get undoNotInterested => 'वापस पसंद करें';

  @override
  String get markedNotInterestedSnack => 'दिलचस्पी नहीं के रूप में चिह्नित';

  @override
  String get undoAction => 'पूर्ववत करें';

  @override
  String get manageTags => 'टैग प्रबंधित करें';

  @override
  String get tagInputHint => 'टैग लिखें (कॉमा से अलग)…';

  @override
  String get addTagButton => 'जोड़ें';

  @override
  String get saveButton => 'सहेजें';

  @override
  String get existingTagsTitle => 'मौजूदा टैग';

  @override
  String get enterFullscreen => 'फ़ुलस्क्रीन';

  @override
  String get exitFullscreen => 'फ़ुलस्क्रीन बंद करें';

  @override
  String get exitClearScreen => 'कंट्रोल दिखाएँ';

  @override
  String get audioOnlyHeader => 'ऑडियो मोड · बैकग्राउंड में चल रहा है';

  @override
  String get switchToVideo => 'वीडियो पर लौटें';

  @override
  String get emptyFeedTitle => 'चलाने के लिए कोई वीडियो नहीं';

  @override
  String get emptyFeedSubtitle =>
      'स्वाइप करके देखने के लिए «लाइब्रेरी» में लोकल फ़ोल्डर या NAS (SMB) जोड़ें।';

  @override
  String get scanLocalNow => 'डिवाइस वीडियो लोड करें';

  @override
  String get goToLibrary => 'लाइब्रेरी खोलें';

  @override
  String get viewsUnit => 'बार';

  @override
  String get libraryTitle => 'लाइब्रेरी';

  @override
  String get localLibraryTitle => 'लोकल';

  @override
  String get networkLibraryTitle => 'नेटवर्क';

  @override
  String get allSources => 'सभी स्रोत';

  @override
  String get filterAll => 'सभी';

  @override
  String get filterFavorites => 'पसंदीदा';

  @override
  String get filterDisliked => 'दिलचस्पी नहीं';

  @override
  String get filterTrash => 'क्लीनअप बिन';

  @override
  String get searchLibraryHint => 'शीर्षक या टैग खोजें…';

  @override
  String get tagMatchAny => 'कोई भी मिलान';

  @override
  String get tagMatchAll => 'सभी मिलान';

  @override
  String get clearTagFilter => 'टैग फ़िल्टर हटाएँ';

  @override
  String get batchSelect => 'बहु-चयन';

  @override
  String get exitBatchSelect => 'चयन बंद करें';

  @override
  String get selectAll => 'सभी चुनें';

  @override
  String get deselectAll => 'चयन हटाएँ';

  @override
  String get restoreInterested => 'सुझावों में लौटाएँ';

  @override
  String get deleteSelected => 'चयनित हटाएँ';

  @override
  String get autoPlayNext => 'ऑटो प्ले';

  @override
  String get autoPlayNextHint => 'समाप्त होने पर अगला वीडियो अपने आप चलाएँ';

  @override
  String get cleanupToTrash => 'साफ़ करें / बिन में भेजें';

  @override
  String get tagFilterLabel => 'टैग';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonConfirm => 'पुष्टि करें';

  @override
  String get commonSave => 'सहेजें';

  @override
  String get commonCopy => 'कॉपी करें';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonDelete => 'हटाएँ';

  @override
  String get commonEdit => 'संपादित करें';

  @override
  String get commonAdd => 'जोड़ें';

  @override
  String get commonRetry => 'पुनः प्रयास';

  @override
  String get commonDone => 'हो गया';

  @override
  String get commonReset => 'रीसेट';

  @override
  String get commonClear => 'साफ़ करें';

  @override
  String get commonBack => 'वापस';

  @override
  String get commonGotIt => 'समझ गया';

  @override
  String get commonUnknown => 'अज्ञात';

  @override
  String get commonEnabled => 'चालू';

  @override
  String get commonDisabled => 'बंद';

  @override
  String get commonLoading => 'लोड हो रहा है…';

  @override
  String get commonRefresh => 'रीफ़्रेश';

  @override
  String get commonSearch => 'खोजें';

  @override
  String get commonMore => 'अधिक';

  @override
  String get commonOk => 'ठीक है';

  @override
  String get commonYes => 'हाँ';

  @override
  String get commonNo => 'नहीं';

  @override
  String get commonNever => 'कभी नहीं';

  @override
  String commonSeconds(String count) {
    return '$count सेकंड';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro आजीवन सदस्य';

  @override
  String get proHeroSubtitle =>
      'एक बार भुगतान · ऑफ़लाइन उपयोग · भविष्य के सभी फ़ीचर मुफ़्त';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'सक्रिय: $tier (ID $id)';
  }

  @override
  String get proPromoBanner =>
      'प्रचार ऑफ़र ¥4.9 (मूल मूल्य ¥24.9), 3 महीने में समाप्त, आजीवन मान्य।';

  @override
  String get proBenefitsTitle => 'Pro विशेष लाभ';

  @override
  String get proBenefitVaultTitle => 'निजी फ़ोल्डर लॉक और छुपाना';

  @override
  String get proBenefitVaultSub =>
      '.nomedia जोड़कर केवल AIxPlayer में दिखाता है, गैलरी में नहीं';

  @override
  String get proBenefitAiTitle => 'AI स्मार्ट संगठन और खोज सूट';

  @override
  String get proBenefitAiSub =>
      'कीफ़्रेम ऑटो-टैगिंग, प्राकृतिक भाषा खोज, स्मार्ट सुझाव और AI श्रेणियाँ';

  @override
  String get proBenefitThemesTitle => '10 प्रीमियम थीम और कस्टम लुक';

  @override
  String get proBenefitThemesSub =>
      'Catppuccin, Tokyo Night, Nord, Rosé Pine थीम और कस्टम पसंदीदा आइकन अनलॉक करें';

  @override
  String get proBenefitDownloadsTitle => 'असीमित हाई-स्पीड स्ट्रीम डाउनलोड';

  @override
  String get proBenefitDownloadsSub =>
      'दैनिक 3 डाउनलोड की सीमा हटाएँ, मल्टी-थ्रेड और रिज़्यूम का लाभ लें';

  @override
  String get proBenefitStatsTitle => 'गहन रिपोर्ट और स्टोरेज क्लीनअप';

  @override
  String get proBenefitStatsSub =>
      'फ़िंगरप्रिंट डुप्लीकेट जाँच, बड़ी पुरानी फ़ाइलें और दैनिक/वार्षिक रिपोर्ट';

  @override
  String get proBenefitPriorityTitle => 'प्राथमिकता अनुरोध और बीटा एक्सेस';

  @override
  String get proBenefitPrioritySub =>
      'साझा फ़ीचर अनुरोधों को प्राथमिकता और नए फ़ीचर का पहले अनुभव';

  @override
  String get proPromoSectionTitle => 'प्रचार अवधि आजीवन ऑफ़र';

  @override
  String get proPromoSectionSub =>
      '3 महीने में समाप्त, खरीदारों के लिए बिना अतिरिक्त शुल्क के आजीवन मान्य';

  @override
  String get proPromoTag => 'प्रचार ऑफ़र';

  @override
  String get proPromoPermanentNote =>
      'स्थायी खरीद · 3 महीने बाद मूल मूल्य ¥24.9 लागू';

  @override
  String get proPromoOriginalPrice => 'मूल मूल्य ¥24.9';

  @override
  String get proHowToBuyTitle => 'एक्टिवेशन कोड कैसे प्राप्त करें';

  @override
  String get proHowToBuyStepsZh =>
      '1. नीचे आधिकारिक QQ ग्रुप नंबर कॉपी करें और जुड़ें\n2. एडमिन से अपना निजी कोड (AIX-...) प्राप्त करें\n3. ऐप में कोड पेस्ट करें और ऑफ़लाइन सभी Pro फ़ीचर अनलॉक करें';

  @override
  String proOfficialQqGroup(String group) {
    return 'आधिकारिक QQ ग्रुप: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'QQ ग्रुप कॉपी हुआ: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'QQ ग्रुप $group कॉपी हुआ, QQ में खोजकर जुड़ें और एडमिन से संपर्क करें';
  }

  @override
  String get proCopyQqBuyBtn => 'खरीदने के लिए QQ ग्रुप कॉपी करें';

  @override
  String get proHowToBuyStepsIntl =>
      '1. नीचे आधिकारिक GitHub रिपॉज़िटरी कॉपी करें या खोलें\n2. लेखक से संपर्क करने के लिए Issue खोलें और Pro लाइसेंस कुंजी (AIX-...) माँगें\n3. ऐप में कुंजी पेस्ट करके ऑफ़लाइन सभी Pro फ़ीचर अनलॉक करें';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'GitHub लिंक कॉपी हुआ: $url';
  }

  @override
  String get proCopyGithubBtn => 'लेखक से संपर्क हेतु GitHub लिंक कॉपी करें';

  @override
  String get proEnterExistingKeyBtn => 'मेरे पास कोड है, अभी सक्रिय करें';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro फ़ीचर)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '«$feature» Pro विशेष फ़ीचर है। बेसिक प्लेबैक, मैनुअल टैग, लोकल .nfo, बेसिक थीम और प्रतिदिन 3 डाउनलोड मुफ़्त रहेंगे।';
  }

  @override
  String get proFeatureDialogPromo =>
      'आजीवन प्रचार ऑफ़र:\n· ऑफ़र मूल्य ¥4.9 (मूल मूल्य ¥24.9)\n· 3 महीने बाद समाप्त होगा';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'एक्टिवेशन कोड के लिए संपर्क करें:\nQQ ग्रुप: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'लाइसेंस कुंजी के लिए GitHub पर संपर्क करें:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'कोड दर्ज करें';

  @override
  String get proBuyCodeBtn => 'कोड खरीदें';

  @override
  String get proActivateDialogTitle => 'AIxPlayer Pro सक्रिय करें';

  @override
  String get proActivateDesc =>
      'सभी Pro फ़ीचर ऑफ़लाइन अनलॉक करने के लिए AIX- से शुरू होने वाला कोड पेस्ट करें।';

  @override
  String get proActivateEmptyErr =>
      'कृपया एक्टिवेशन कोड दर्ज करें (AIX- से शुरू)';

  @override
  String get proActivateInvalidErr =>
      'कोड अमान्य, समाप्त या गलत प्रारूप में है, जाँचकर पुनः प्रयास करें';

  @override
  String proActivatedSnack(String tier, String id) {
    return '$tier सक्रिय हुआ (ID $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'कोड नहीं है? प्रचार आजीवन मूल्य ¥4.9 (मूल ¥24.9, 3 महीने में समाप्त)। आधिकारिक QQ ग्रुप $group से जुड़ें।';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'अभी तक लाइसेंस कुंजी नहीं है? आजीवन Pro कुंजी के लिए GitHub ($url) पर लेखक से संपर्क करें।';
  }

  @override
  String get proActivateBuyRowBtn => 'कोड खरीदें · Pro लाभ और मूल्य देखें';

  @override
  String get proClearLicenseBtn => 'लाइसेंस हटाएँ';

  @override
  String get proActivateNowBtn => 'अभी सक्रिय करें';

  @override
  String get proTierFounder50 => 'फ़ाउंडर सदस्य';

  @override
  String get proTierEarly100 => 'प्रारंभिक फ़ाउंडर सदस्य';

  @override
  String get proTierEarly300 => 'अर्ली आजीवन सदस्य';

  @override
  String get proTierEarly500 => 'प्रायोरिटी आजीवन सदस्य';

  @override
  String get proTierDefault => 'Pro आजीवन सदस्य';

  @override
  String get speedQualityLatencyOnly => 'केवल लेटेंसी जाँच पूर्ण';

  @override
  String get speedQualityUltra => 'अल्ट्रा (4K बिना रुकावट)';

  @override
  String get speedQualitySmooth => 'स्मूद (1080p / 4K आसान)';

  @override
  String get speedQualityGood => 'अच्छा (1080p स्मूद)';

  @override
  String get speedQualitySlow => 'धीमा (उच्च बिटरेट पर अटक सकता है)';

  @override
  String get cacheStrategyInstant => 'तुरंत कैश करें';

  @override
  String get cacheStrategyBalanced => 'स्मार्ट संतुलित';

  @override
  String get cacheStrategyDeepWatch => 'गहरी देखने के बाद कैश (डिफ़ॉल्ट)';

  @override
  String get cacheStrategyDisabled => 'केवल स्ट्रीम (कैश नहीं)';

  @override
  String get cacheStrategyInstantDesc =>
      'प्ले शुरू होते ही बैकग्राउंड में कैश, तेज़ Wi-Fi के लिए उपयुक्त';

  @override
  String get cacheStrategyBalancedDesc =>
      '≥ 5 सेकंड या ≥ 30% देखने पर कैश, व्यर्थ जगह बचाता है';

  @override
  String get cacheStrategyDeepWatchDesc =>
      '≥ 15 सेकंड या ≥ 60% देखने पर कैश, अधिक स्टोरेज बचता है';

  @override
  String get cacheStrategyDisabledDesc =>
      'केवल लाइव स्ट्रीम, लोकल कैश जगह नहीं लेता';

  @override
  String get cacheRetention1Day => '1 दिन';

  @override
  String get cacheRetention3Days => '3 दिन';

  @override
  String get cacheRetention7Days => '7 दिन (डिफ़ॉल्ट)';

  @override
  String get cacheRetention30Days => '30 दिन';

  @override
  String get cacheRetentionForever => 'हमेशा रखें';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (डिफ़ॉल्ट)';

  @override
  String get cacheTriggerAuto => 'ऑटो कैश';

  @override
  String get cacheTriggerManual => 'मैनुअल कैश';

  @override
  String get cachePausedDownload => 'डाउनलोड रोका गया';

  @override
  String get cacheCanceledDownload => 'डाउनलोड रद्द किया गया';

  @override
  String get aiModeStrict => 'केवल मौजूदा टैग तक सीमित';

  @override
  String get aiModePreferExisting => 'मौजूदा को प्राथमिकता + कुछ नए';

  @override
  String get aiModeFree => 'स्वतंत्र जनरेशन';

  @override
  String get aiModeStrictDesc =>
      'केवल चुनी गई श्रेणियों के तय टैग इस्तेमाल करता है, नए टैग नहीं बनाता।';

  @override
  String get aiModePreferExistingDesc =>
      'मौजूदा टैग को प्राथमिकता देता है और कमी होने पर ही 1–2 नए टैग जोड़ता है।';

  @override
  String get aiModeFreeDesc =>
      'वीडियो के दृश्य और शीर्षक से पूरी तरह स्वतंत्र रूप से टैग बनाता है।';

  @override
  String get portraitAutoClear1s => '1 सेकंड';

  @override
  String get portraitAutoClear3s => '3 सेकंड (डिफ़ॉल्ट)';

  @override
  String get portraitAutoClear5s => '5 सेकंड';

  @override
  String get portraitAutoClear10s => '10 सेकंड';

  @override
  String get portraitAutoClearNever => 'कभी न छुपाएँ';

  @override
  String get favIconHeart => 'कोमल दिल';

  @override
  String get favIconStar => 'गोल सितारा';

  @override
  String get favIconBookmark => 'बुकमार्क रिबन';

  @override
  String get favIconDiamond => 'चमकदार हीरा';

  @override
  String get favIconSparkle => 'चमकता तारा';

  @override
  String get favIconCustom => 'कस्टम आइकन';

  @override
  String get favIconHidden => 'आइकन छुपाएँ';

  @override
  String get edgeSpeedTiered => 'स्टेप्ड वर्टिकल बार (अनुशंसित)';

  @override
  String get edgeSpeedCapsule => 'कैप्सूल बार';

  @override
  String get edgeSpeedTieredDesc =>
      '2x / 1.5x / 1.25x / 1x / 0.75x साफ़ दिखाता है, बिना देखे नियंत्रण आसान';

  @override
  String get edgeSpeedCapsuleDesc =>
      'हल्का पारदर्शी कैप्सूल बार, 1 सेकंड बाद अपने आप गायब होता है';

  @override
  String get edgeActionVariableSpeed => 'मल्टी-स्पीड बार';

  @override
  String get edgeActionFixed2xLock => 'स्थिर 2x गति (लॉक करने को नीचे स्वाइप)';

  @override
  String get edgeActionMenu => 'प्लेबैक मेनू खोलें';

  @override
  String get edgeActionDeleteSlide => 'वीडियो हटाएँ (पुष्टि को स्वाइप करें)';

  @override
  String get edgeActionFixed2xLockShort => 'स्थिर 2x';

  @override
  String get edgeActionMenuShort => 'प्लेबैक मेनू';

  @override
  String get edgeActionDeleteSlideShort => 'स्वाइप डिलीट';

  @override
  String get edgeActionVariableSpeedDesc =>
      'लॉन्ग-प्रेस पर 5-स्पीड बार खुलता है, ऊपर/नीचे स्वाइप करके छोड़ें';

  @override
  String get edgeActionFixed2xLockDesc =>
      'लॉन्ग-प्रेस पर 2x, लॉक करने हेतु नीचे लॉक तक स्वाइप करें; वरना सामान्य गति';

  @override
  String get edgeActionMenuDesc =>
      'किसी भी किनारे से प्लेबैक विकल्प मेनू खोलता है';

  @override
  String get edgeActionDeleteSlideDesc =>
      'लॉन्ग-प्रेस पर अंगूठे के पास डिलीट बबल दिखता है, उसमें स्वाइप कर छोड़ें';

  @override
  String get videoFitContain => 'फ़िट स्क्रीन';

  @override
  String get videoFitCover => 'फ़ुल स्क्रीन भरें';

  @override
  String get videoFitFill => 'खींचकर भरें';

  @override
  String get libBrowseFolder => 'फ़ोल्डर दृश्य';

  @override
  String get libBrowseGrid2 => '2-कॉलम ग्रिड';

  @override
  String get libBrowseGrid3 => '3-कॉलम ग्रिड';

  @override
  String get libBrowseList => 'विस्तृत सूची';

  @override
  String get feedSourceAll => 'सभी वीडियो';

  @override
  String get feedSourceLocalOnly => 'केवल लोकल';

  @override
  String get feedSourceNetworkOnly => 'केवल नेटवर्क';

  @override
  String get feedSourceCustom => 'कस्टम स्रोत';

  @override
  String get feedSourceAllDesc =>
      'लोकल और नेटवर्क दोनों लाइब्रेरी के वीडियो मिलाएँ';

  @override
  String get feedSourceLocalOnlyDesc =>
      'केवल डिवाइस और लोकल फ़ोल्डर के वीडियो दिखाएँ';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'केवल SMB / WebDAV / नेटवर्क फ़ीड वीडियो दिखाएँ';

  @override
  String get feedSourceCustomDesc => 'केवल चुने गए स्रोतों के वीडियो दिखाएँ';

  @override
  String get netThumbAlways => 'हमेशा ऑटो निकालें';

  @override
  String get netThumbCachedOnly => 'ज़रूरत पर निकालें (अनुशंसित)';

  @override
  String get netThumbDisabled => 'नेटवर्क कवर बंद';

  @override
  String get netThumbAlwaysDesc =>
      'ब्राउज़ करते और चलाते समय दिखने वाले वीडियो के कवर निकालता है';

  @override
  String get netThumbCachedOnlyDesc =>
      'बैकग्राउंड में नहीं खींचता; कैश होने या 3 सेकंड चलने पर कवर सहेजता है';

  @override
  String get netThumbDisabledDesc =>
      'नेटवर्क वीडियो कवर नहीं निकालता, केवल प्लेसहोल्डर दिखाता है';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (डिफ़ॉल्ट)';

  @override
  String get iosDestAsk => 'हर डाउनलोड पर पूछें';

  @override
  String get iosDestAskDesc => 'हर डाउनलोड से पहले सेव करने की जगह चुनें';

  @override
  String get iosDestPhotos => 'सिस्टम फ़ोटो गैलरी';

  @override
  String get iosDestPhotosDesc =>
      'सेव करने के बाद iPhone «फ़ोटो» ऐप में दिखता है';

  @override
  String get iosDestFiles => 'फ़ाइलें ऐप · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'केवल ऐप फ़ोल्डर में सहेजता है, गैलरी में नहीं जोड़ता';

  @override
  String get iosDestPrivate => 'केवल AIxPlayer में दृश्य';

  @override
  String get iosDestPrivateDesc =>
      'निजी फ़ोल्डर में सहेजता है; ऐप हटाने पर वीडियो मिट जाएंगे';

  @override
  String get iosDestDialogTitle => 'डाउनलोड सेव स्थान चुनें';

  @override
  String get iosDestRemember => 'मेरी पसंद याद रखें';

  @override
  String get dupReasonFingerprint =>
      'आकार और स्टार्ट/एंड फ़िंगरप्रिंट बिल्कुल समान';

  @override
  String get dupReasonNameSize => 'फ़ाइल नाम और आकार बिल्कुल समान';

  @override
  String get dupReasonSimilarTitle =>
      'मिलता-जुलता शीर्षक (अलग क्वालिटी या कॉपी हो सकती है)';

  @override
  String get updateErrRateLimited =>
      'GitHub पर बहुत अधिक अनुरोध, कृपया बाद में प्रयास करें';

  @override
  String updateErrHttp(String code) {
    return 'जाँच विफल (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'रिमोट वर्ज़न नंबर नहीं मिल सका';

  @override
  String get updateErrTimeout =>
      'कनेक्शन टाइमआउट, शायद GitHub पहुँच से बाहर है';

  @override
  String get updateErrParse => 'वर्ज़न जानकारी पढ़ने में विफल';

  @override
  String get updateErrNetwork => 'नेटवर्क त्रुटि, शायद GitHub पहुँच से बाहर है';

  @override
  String get updateUnknownVersion => 'अज्ञात वर्ज़न';

  @override
  String get updateDlUnsupported =>
      'यह प्लेटफ़ॉर्म ऐप के अंदर APK इंस्टॉल सपोर्ट नहीं करता';

  @override
  String get updateDlUnsupportedWeb =>
      'Web प्लेटफ़ॉर्म पर APK डाउनलोड/इंस्टॉल समर्थित नहीं';

  @override
  String updateDlFailedHttp(String code) {
    return 'डाउनलोड विफल (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'डाउनलोड फ़ाइल खाली है';

  @override
  String get updateDlCanceled => 'डाउनलोड रद्द किया गया';

  @override
  String get privacyBiometricReason =>
      'AIxPlayer अनलॉक करने के लिए फ़िंगरप्रिंट या फ़ेस सत्यापित करें';

  @override
  String get privacyLockTitle => 'AIxPlayer लॉक है';

  @override
  String get privacyLockSubtitle =>
      'अनलॉक करने के लिए PIN दर्ज करें या बायोमेट्रिक उपयोग करें';

  @override
  String get privacyPinHint => 'PIN दर्ज करें';

  @override
  String get privacyPinWrong => 'गलत PIN, कृपया पुनः प्रयास करें';

  @override
  String get privacyUnlockBtn => 'अनलॉक करें';

  @override
  String get privacyBiometricBtn => 'बायोमेट्रिक अनलॉक';

  @override
  String get privacyVaultUnavailableWeb =>
      'Web प्रीव्यू में फ़ोल्डर छुपाना समर्थित नहीं';

  @override
  String get defaultLocalSourceName => 'डिवाइस लाइब्रेरी (डिफ़ॉल्ट)';

  @override
  String get defaultBrowserDownloadTag => 'ब्राउज़र डाउनलोड';

  @override
  String get folderHideInvalidPath => 'अमान्य फ़ोल्डर पथ';

  @override
  String get folderHideWebUnsupported =>
      'Web प्रीव्यू सिस्टम गैलरी दृश्यता नहीं बदल सकता';

  @override
  String get folderHideSimulated =>
      'छुपा हुआ चिह्नित (गैर-मोबाइल पर सिम्युलेटेड)';

  @override
  String get folderUnhideDone => 'फ़ोल्डर फिर से दृश्यमान';

  @override
  String get folderHideCleared => 'छुपाने की स्थिति हटाई गई';

  @override
  String get folderHideNoNativeResult => 'नेटिव चैनल से कोई परिणाम नहीं मिला';

  @override
  String get folderHideIosHint =>
      'iOS पर .nomedia से गैलरी छुपाना समर्थित नहीं; सेटिंग्स में ऐप लॉक (Face ID) चालू करें';

  @override
  String get folderHideRecorded => 'छुपा फ़ोल्डर दर्ज किया गया';

  @override
  String get folderUnhideRecorded => 'छुपा फ़ोल्डर हटाया गया';

  @override
  String get folderHideFailed => 'फ़ोल्डर स्थिति बदलने में विफल';

  @override
  String llmTestConnected(String code) {
    return 'कनेक्शन सफल (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'सर्वर से असामान्य स्थिति कोड: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'कनेक्शन विफल: $error';
  }

  @override
  String get errNetworkOpenStream => 'नेटवर्क वीडियो स्ट्रीम नहीं खुल सकी';

  @override
  String get errNetworkEmptyStream => 'खाली वीडियो स्ट्रीम';

  @override
  String errSmbConnectFailed(String detail) {
    return 'SMB कनेक्शन विफल: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'SMB प्रमाणीकरण विफल, यूज़रनेम और पासवर्ड जाँचें';

  @override
  String get errSmbShareNotFound => 'निर्दिष्ट SMB शेयर फ़ोल्डर नहीं मिला';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'WebDAV कनेक्शन विफल: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'WebDAV प्रमाणीकरण विफल, क्रेडेंशियल या टोकन जाँचें';

  @override
  String get errWebdavNotFound => 'WebDAV पथ मौजूद नहीं है (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'NFS कनेक्शन विफल: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'NFS माउंट विफल, एक्सपोर्ट पथ और अनुमति जाँचें';

  @override
  String get errSourceTimeout => 'कनेक्शन टाइमआउट, नेटवर्क या सर्वर पता जाँचें';

  @override
  String errGenericFailed(String detail) {
    return 'क्रिया विफल: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing खोज';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'बुकमार्क हटाया गया';

  @override
  String get brwBookmarkAdded => 'बुकमार्क में जोड़ा गया';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return '«$folder» फ़ोल्डर में जोड़ा गया';
  }

  @override
  String get brwSniffedTag => 'ब्राउज़र स्निफ़्ड';

  @override
  String get brwSniffedSourceName => 'ब्राउज़र स्निफ़्ड संसाधन';

  @override
  String get brwSavedToNetworkLib => '«लाइब्रेरी → नेटवर्क» में सहेजा गया';

  @override
  String get brwDailyLimitTitle => 'आज की डाउनलोड सीमा पूरी हुई';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'मुफ़्त संस्करण में प्रतिदिन $limit डाउनलोड (आज $usedToday/$limit उपयोग) मिलते हैं, जो 0:00 बजे रीसेट होते हैं। ऑनलाइन प्ले और नेटवर्क लाइब्रेरी में सेव असीमित हैं। असीमित डाउनलोड के लिए Pro में अपग्रेड करें।';
  }

  @override
  String get brwViewProBenefits => 'Pro लाभ देखें';

  @override
  String brwDownloadStartedTo(String target) {
    return '$target में डाउनलोड शुरू…';
  }

  @override
  String get brwViewProgress => 'प्रगति देखें';

  @override
  String brwDownloadedTo(String target) {
    return '$target में डाउनलोड हुआ';
  }

  @override
  String get brwPlayNow => 'अभी चलाएँ';

  @override
  String brwDownloadInterrupted(String error) {
    return 'डाउनलोड रुका (टास्क पेज से जारी रखें): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle =>
      'Chrome बुकमार्क फ़ाइल निर्यात करें';

  @override
  String get brwBookmarksExported => 'बुकमार्क निर्यात हुए (Chrome/Edge संगत)';

  @override
  String get brwBookmarksCopiedHtml =>
      'Chrome बुकमार्क HTML क्लिपबोर्ड पर कॉपी हुआ';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Chrome / Edge बुकमार्क HTML आयात करें';

  @override
  String get brwImportNoValidBookmarks =>
      'फ़ाइल में कोई मान्य बुकमार्क नहीं मिला';

  @override
  String brwBookmarksImportedCount(String count) {
    return '$count नए बुकमार्क आयात हुए';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'बुकमार्क ($count)';
  }

  @override
  String get brwImportBtn => 'आयात';

  @override
  String get brwExportChromeBtn => 'Chrome निर्यात';

  @override
  String brwAllCount(String count) {
    return 'सभी ($count)';
  }

  @override
  String get brwUngrouped => 'बिना समूह';

  @override
  String get brwBookmarksEmpty =>
      'कोई बुकमार्क नहीं; सहेजने हेतु एड्रेस बार का स्टार दबाएँ';

  @override
  String get brwBookmarkFolderEmpty => 'इस समूह में कोई बुकमार्क नहीं';

  @override
  String get brwMoveFolderTooltip => 'समूह बदलें';

  @override
  String brwHistorySheetTitle(String count) {
    return 'ब्राउज़िंग इतिहास ($count)';
  }

  @override
  String get brwClearAll => 'सभी साफ़ करें';

  @override
  String get brwHistoryEmpty => 'कोई ब्राउज़िंग इतिहास नहीं';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Eruda चलाने में विफल: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'स्क्रिप्ट चलाने से पहले कोई वेब पेज खोलें';

  @override
  String brwScriptRanOnPage(String name) {
    return 'इस पेज पर «$name» चलाई गई';
  }

  @override
  String get brwHome => 'होम';

  @override
  String get brwHomeSearchHint => 'खोजें या URL दर्ज करें';

  @override
  String get brwGoTooltip => 'जाएँ';

  @override
  String get brwFrequentSites => 'अक्सर खोली गई साइटें';

  @override
  String get brwMyBookmarks => 'मेरे बुकमार्क';

  @override
  String get brwManageExport => 'प्रबंधन / निर्यात';

  @override
  String get brwNavBack => 'पीछे';

  @override
  String get brwNavForward => 'आगे';

  @override
  String get brwStopLoading => 'लोडिंग रोकें';

  @override
  String get brwMenuTooltip => 'ब्राउज़र मेनू';

  @override
  String get brwMenuBookmarks => 'बुकमार्क';

  @override
  String get brwMenuHistory => 'इतिहास';

  @override
  String get brwMenuDownloads => 'डाउनलोड';

  @override
  String get brwMenuUserscripts => 'Via स्क्रिप्ट';

  @override
  String get brwAdblockOn => 'ऐडब्लॉक: चालू';

  @override
  String get brwAdblockOff => 'ऐडब्लॉक: बंद';

  @override
  String get brwAddBookmark => 'बुकमार्क जोड़ें';

  @override
  String get brwReloadPage => 'पेज रीलोड करें';

  @override
  String get brwBackToHome => 'होम पर लौटें';

  @override
  String get brwAddressBarHint => 'URL या खोज शब्द दर्ज करें';

  @override
  String get brwUnbookmarkTooltip => 'बुकमार्क हटाएँ';

  @override
  String get brwBookmarkTooltip => 'बुकमार्क जोड़ें';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'डाउनलोड हो रहा है ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'डाउनलोड हो रहा है ($count): $title · $size';
  }

  @override
  String get brwView => 'देखें';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'पेज लोड विफल: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'होम लौटें';

  @override
  String brwFoundVideosCount(String count) {
    return '$count वीडियो मिले';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '$count वीडियो पकड़े गए';
  }

  @override
  String get brwProbingDurationSize => 'अवधि और आकार जाँचा जा रहा है…';

  @override
  String get brwNoSniffedVideos => 'अभी कोई डाउनलोड योग्य वीडियो नहीं मिला';

  @override
  String get brwRenameFileTooltip => 'फ़ाइल नाम बदलें';

  @override
  String get brwProbing => 'जाँच जारी…';

  @override
  String brwVariantHighest(String label) {
    return '$label (सर्वोच्च)';
  }

  @override
  String get brwPlay => 'चलाएँ';

  @override
  String get brwDownload => 'डाउनलोड';

  @override
  String get brwCustomFileNameTitle => 'फ़ाइल का नाम बदलें';

  @override
  String get brwDownloadFileNameLabel => 'फ़ाइल नाम (एक्सटेंशन के बिना)';

  @override
  String get brwSelectedFileEmpty => 'चुनी गई फ़ाइल खाली है';

  @override
  String brwScriptImported(String name) {
    return 'स्क्रिप्ट आयात हुई: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'आयात विफल: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Via / यूज़रस्क्रिप्ट ($count)';
  }

  @override
  String get brwErudaTitle => 'पेज डिबगर (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'CDN से ज़रूरत पर लोड होता है, फ़्लोटिंग डिबग बटन दिखाता है';

  @override
  String get brwRun => 'चलाएँ';

  @override
  String get brwPasteUserscriptLabel =>
      'JS यूज़रस्क्रिप्ट पेस्ट करें (// ==UserScript== समर्थित)';

  @override
  String get brwImportFile => 'फ़ाइल आयात';

  @override
  String get brwAddScript => 'स्क्रिप्ट जोड़ें';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'कंसोल लॉग ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'अभी कोई लॉग नहीं (वेब console और स्क्रिप्ट त्रुटियाँ यहाँ दिखेंगी)';

  @override
  String get brwEditScriptTitle => 'स्क्रिप्ट संपादित करें';

  @override
  String get brwScriptNameLabel => 'स्क्रिप्ट का नाम';

  @override
  String get brwScriptMatchesLabel => 'मैच नियम (कॉमा से अलग, जैसे *://*/*)';

  @override
  String get brwScriptCodeLabel => 'JS कोड';

  @override
  String get brwNameLabel => 'नाम';

  @override
  String get brwFolderInputLabel =>
      'समूह (बिना समूह हेतु खाली छोड़ें या नया नाम लिखें)';

  @override
  String get brwMoveBookmarkFolderTitle => 'बुकमार्क समूह बदलें';

  @override
  String get brwFolderNameInputLabel => 'समूह का नाम (खाली = बिना समूह)';

  @override
  String get brwOpenWindowTitle => 'विंडो खोलें';

  @override
  String get brwCloseWindowTooltip => 'विंडो बंद करें';

  @override
  String get feedModeSequential => 'क्रम से चलाएँ';

  @override
  String get feedModeListLoop => 'लिस्ट लूप';

  @override
  String get feedModeSingleLoop => 'एकल लूप';

  @override
  String get feedModeShuffleNoRepeat => 'बिना दोहराव रैंडम';

  @override
  String get feedModeSmartRecommend => 'स्मार्ट सुझाव';

  @override
  String get feedModeUnwatchedRecommend => 'अनदेखे सुझाव';

  @override
  String get feedDefaultLocalSourceName => 'डिवाइस लाइब्रेरी (डिफ़ॉल्ट)';

  @override
  String get feedAiNotConfiguredTitle => 'AI कॉन्फ़िगर नहीं है';

  @override
  String get feedAiNotConfiguredContent =>
      'AI अभी सेट नहीं है, कृपया पहले सेटिंग्स में कॉन्फ़िगर करें';

  @override
  String get feedAiGoToSettingsBtn => 'सेटिंग्स खोलें';

  @override
  String get feedIntroTitle => 'देखने के सुझाव';

  @override
  String get feedIntroContent =>
      '· स्क्रीन को लॉन्ग-प्रेस करके कभी भी «फ़ीड स्रोत» (लोकल या NAS फ़ोल्डर तक), गति, विवरण, ब्राइटनेस और 200% वॉल्यूम बूस्ट बदलें।\n· स्पीड के लिए दबाकर रखें और लॉक/अनलॉक के लिए नीचे लॉक क्षेत्र तक स्वाइप करें।';

  @override
  String get feedIntroDontShowAgain => 'दोबारा न दिखाएँ';

  @override
  String get feedIntroConfirm => 'ठीक है';

  @override
  String get feedLocalCacheDeleted => 'लोकल कैश हटाया गया';

  @override
  String get feedLocalCacheStarted => 'बैकग्राउंड में लोकल कैशिंग शुरू';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'यह वीडियो पहले से स्थायी रूप से डाउनलोड है';

  @override
  String get feedPromotingCacheToDownload =>
      'कैश को स्थायी डाउनलोड में बदला जा रहा है…';

  @override
  String feedPromotedToDestination(String dest) {
    return '$dest में स्थायी रूप से सहेजा गया';
  }

  @override
  String get feedPromoteFailedRetry => 'रूपांतरण विफल, पुनः प्रयास करें';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return '$dest में स्थायी डाउनलोड शुरू';
  }

  @override
  String feedResumedAtPosition(String time) {
    return '$time से फिर शुरू किया गया';
  }

  @override
  String get feedProSmartRecommendTitle => 'AI स्मार्ट सुझाव फ़ीड';

  @override
  String get feedProSmartRecommendDesc =>
      'AI स्मार्ट सुझाव Pro में उपलब्ध हैं। क्रमिक, लूप और रैंडम प्ले मुफ़्त हैं।';

  @override
  String get feedProAiEnrichTitle => 'AI पहचान और ऑटो-टैगिंग';

  @override
  String get feedProAiEnrichDesc =>
      'मल्टीमॉडल AI कीफ़्रेम टैगिंग Pro में उपलब्ध है। मैनुअल टैग और .nfo पढ़ना मुफ़्त है।';

  @override
  String get feedCastSystemHint =>
      'कास्ट करने के लिए सिस्टम सेटिंग्स में «वायरलेस डिस्प्ले / स्क्रीन मिररिंग» खोलें';

  @override
  String get feedAiEnriching => 'पहचानकर टैग बनाए जा रहे हैं…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source पूर्ण: $count टैग बने';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'पहचान/स्क्रैप विफल: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'स्थायी रूप से हटाने की पुष्टि?';

  @override
  String feedDeletePermanentContent(String title) {
    return '«$title» स्थायी रूप से हट जाएगा। SMB से हटाने पर रीसायकल बिन में नहीं जाता और वापस नहीं लाया जा सकता।';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'स्थायी हटाएँ';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'फ़ाइल पहले से गायब थी, बचा रिकॉर्ड हटाया गया: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'हटाना विफल: फ़ाइल मौजूद नहीं या अनुमति नहीं';

  @override
  String feedDeletePermanentDone(String title) {
    return 'स्थायी रूप से हटाया गया: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'हटाना विफल: $error';
  }

  @override
  String get feedTrashCanceled => 'क्लीनअप रद्द, वीडियो नहीं हिलाया गया';

  @override
  String feedTrashFailed(String error) {
    return 'क्लीनअप विफल: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'क्लीनअप बिन में भेजा गया: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'पूर्ववत विफल: $error';
  }

  @override
  String get feedUnfavoritedToast => 'पसंदीदा से हटाया गया';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'नेटवर्क धीमा · ~$speed सुझाया, लॉन्ग-प्रेस से कैश करें';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'नेटवर्क धीमा · स्थिर नेटवर्क चुनें या लॉन्ग-प्रेस से कैश करें';

  @override
  String get feedVideoLoadFailed => 'वीडियो लोड विफल';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'वीडियो लोड विफल: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'नेटवर्क वीडियो अभी नहीं चल सका, नेटवर्क या सर्वर जाँचकर पुनः प्रयास करें';

  @override
  String get feedReloadVideo => 'पुनः लोड करें';

  @override
  String get feedUnlockScreenTooltip => 'स्क्रीन अनलॉक करें';

  @override
  String get feedLockScreenTooltip => 'स्क्रीन लॉक करें';

  @override
  String get feedSpeedLabel => 'गति';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'AI सुझाव · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'कोई चलाने योग्य वीडियो नहीं';

  @override
  String get feedSourceSummaryAll => 'सभी वीडियो (लोकल + नेटवर्क)';

  @override
  String get feedSourceSummaryCustomEmpty => 'कस्टम (कुछ नहीं चुना)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'कस्टम ($sources स्रोत · $folders फ़ोल्डर)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'कस्टम ($count स्रोत चयनित)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'कस्टम: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'कस्टम: $names और कुल $count स्रोत';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(रूट फ़ोल्डर)';

  @override
  String get feedSourceSheetTitle => 'फ़ीड सामग्री स्रोत';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'स्रोत और फ़ोल्डर चुनें ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'सभी अचयनित करें';

  @override
  String get feedSourceNoConfigured =>
      'कोई स्रोत सेट नहीं है; पहले «लाइब्रेरी» में स्कैन करें या नेटवर्क स्रोत जोड़ें।';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · सभी फ़ोल्डर';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count फ़ोल्डर सीमित';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'फ़ोल्डर समेटें';

  @override
  String get feedSourceExpandFoldersTooltip => 'ट्री दृश्य में फ़ोल्डर चुनें';

  @override
  String get feedSourceCollapseAll => 'सभी समेटें';

  @override
  String get feedSourceExpandAll => 'सभी फैलाएँ';

  @override
  String get feedSourceRestoreAllFolders => 'सभी फ़ोल्डर बहाल करें';

  @override
  String get feedOptFavoriteTapToCancel => 'हटाने हेतु टैप करें';

  @override
  String get feedOptNotFavorited => 'पसंदीदा नहीं';

  @override
  String get feedOptAiEnrichTitle => 'AI पहचान / टैग स्क्रैपिंग';

  @override
  String get feedOptCachedDeleteTitle => 'लोकल कैश मौजूद · कैश हटाएँ';

  @override
  String get feedOptCacheToLocalTitle => 'लोकल कैश करें';

  @override
  String get feedOptCachedBadge => 'कैश्ड';

  @override
  String get feedOptTempCleanableBadge => 'अस्थायी';

  @override
  String get feedOptDownloadedTitle => 'गैलरी में स्थायी डाउनलोड';

  @override
  String get feedOptDownloadingTitle => 'गैलरी में स्थायी डाउनलोड जारी…';

  @override
  String get feedOptPromoteCacheTitle => 'कैश को स्थायी डाउनलोड बनाएँ';

  @override
  String get feedOptDownloadPermanentTitle => 'गैलरी में डाउनलोड (स्थायी)';

  @override
  String get feedOptDownloadedBadge => 'डाउनलोड';

  @override
  String get feedOptDownloadingBadge => 'जारी';

  @override
  String get feedOptQuickPromoteBadge => 'त्वरित सहेजें';

  @override
  String get feedOptExemptCleanBadge => 'सफ़ाई से सुरक्षित';

  @override
  String get feedOptVideoDetailsTitle => 'वीडियो विवरण';

  @override
  String get feedOptVideoDetailsTrailing => 'कोडेक / रिज़ॉल्यूशन / बिटरेट';

  @override
  String get feedOptBrightnessTitle => 'ब्राइटनेस';

  @override
  String get feedOptResetDefault => 'डिफ़ॉल्ट';

  @override
  String get feedOptVolumeTitle => 'वॉल्यूम';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (बूस्ट)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return '$percent% बूस्ट';
  }

  @override
  String get feedOptVideoFitTitle => 'स्क्रीन अनुपात';

  @override
  String get feedOptVideoZoomTitle => 'वीडियो ज़ूम';

  @override
  String get feedOptPlaybackOrderTitle => 'प्लेबैक क्रम';

  @override
  String get feedOptCastTitle => 'कास्ट';

  @override
  String get feedOptCastTrailing => 'वायरलेस डिस्प्ले सेटिंग्स';

  @override
  String get feedOptAudioOnlyTitle => 'केवल ऑडियो';

  @override
  String get feedOptAudioOnlyOnTrailing => 'चालू (बंद करने हेतु टैप करें)';

  @override
  String get feedOptAudioOnlyOffTrailing =>
      'बैकग्राउंड में सुनें / बैटरी बचाएँ';

  @override
  String get feedOptClearScreenTitle => 'साफ़ स्क्रीन';

  @override
  String get feedOptRotateScreenTitle => 'स्क्रीन घुमाएँ';

  @override
  String get feedOptClearScreenOffTrailing => 'बटन और टेक्स्ट छुपाएँ';

  @override
  String get feedDetailsSourceLocal => 'लोकल लाइब्रेरी';

  @override
  String get feedDetailsSourceSmb => 'SMB लोकल शेयर';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV रिमोट लाइब्रेरी';

  @override
  String get feedDetailsSourceNfs => 'NFS लोकल शेयर';

  @override
  String get feedDetailsSourceRemoteFeed => 'नेटवर्क फ़ीड / स्निफ़्ड स्ट्रीम';

  @override
  String get feedDetailsSourceScript => 'एक्सटेंशन स्रोत';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'वीडियो $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'ऑडियो $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'शीर्षक';

  @override
  String get feedDetailsFieldContainer => 'कंटेनर';

  @override
  String get feedDetailsFieldVideoCodec => 'वीडियो कोडेक';

  @override
  String get feedDetailsFieldAudioCodec => 'ऑडियो कोडेक';

  @override
  String get feedDetailsFieldResolution => 'रिज़ॉल्यूशन';

  @override
  String get feedDetailsFieldFps => 'फ़्रेम दर';

  @override
  String get feedDetailsFieldBitrate => 'बिटरेट';

  @override
  String get feedDetailsFieldDuration => 'अवधि';

  @override
  String get feedDetailsFieldSize => 'फ़ाइल आकार';

  @override
  String get feedDetailsFieldSource => 'स्रोत';

  @override
  String get feedDetailsFieldPath => 'पथ / पता';

  @override
  String get feedSpeedPickerTitle => 'प्लेबैक गति';

  @override
  String get feedSpeedNormal1x => '1.0x सामान्य';

  @override
  String get feedZoomRestoredToast => 'सामान्य दृश्य';

  @override
  String feedZoomPercentToast(String pct) {
    return 'ज़ूम $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => '1x गति बहाल हुई';

  @override
  String get feedSpeedLocked2xToast => '2x गति लॉक हुई';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return '$speed पर बदला गया';
  }

  @override
  String get feedZoomResetButton => 'रीसेट';

  @override
  String get feedDeleteReleaseConfirm => 'हटाने हेतु छोड़ें';

  @override
  String get feedDeleteSlideInHint => 'हटाने को यहाँ स्वाइप करें';

  @override
  String get feedSpeedReleaseRestore1x => '1x पर लौटने हेतु छोड़ें';

  @override
  String get feedSpeedReleaseLock2x => '2x लॉक करने हेतु छोड़ें';

  @override
  String get feedSpeedSlideDownLock2x => '2x लॉक हेतु नीचे स्वाइप करें';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'ऊपर/नीचे चुनें · छोड़ने पर $speed';
  }

  @override
  String get setFavIconTitle => 'पसंदीदा आइकन शैली';

  @override
  String get setFavIconBuiltinSection => 'अंतर्निहित आइकन';

  @override
  String get setFavIconCustomSection => 'कस्टम आयातित आइकन';

  @override
  String get setFavIconCustomFeatureName => 'कस्टम पसंदीदा आइकन';

  @override
  String get setFavIconCustomProDesc =>
      'लोकल इमेज को पसंदीदा आइकन बनाना Pro में उपलब्ध है। अंतर्निहित आइकन मुफ़्त हैं।';

  @override
  String get setFavIconWebUnsupported =>
      'Web प्रीव्यू में लोकल इमेज आयात समर्थित नहीं';

  @override
  String get setFavIconPickerTitle => 'कस्टम पसंदीदा आइकन चुनें';

  @override
  String get setFavIconImportedSnack => 'कस्टम पसंदीदा आइकन लागू हो गया';

  @override
  String get setFavIconImportRowTitle => 'गैलरी से आइकन चुनें (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'आइकन आयातित है, बदलने हेतु टैप करें';

  @override
  String get setFavIconImportEmptySub => 'पारदर्शी PNG आइकन सर्वोत्तम रहता है';

  @override
  String get setFavIconClearRestore => 'कस्टम आइकन हटाएँ और डिफ़ॉल्ट बहाल करें';

  @override
  String get setFavIconDisplayModeSection => 'प्रदर्शन मोड';

  @override
  String get setFavIconHiddenSub =>
      'प्लेयर पर आइकन छुपाता है; लॉन्ग-प्रेस मेनू में स्थिति और डबल-टैप पर टेक्स्ट संकेत दिखेगा';

  @override
  String get setGestureTitle => 'जेस्चर सेटिंग्स';

  @override
  String get setGesturePortraitSection => 'पोर्ट्रेट फ़ीड मोड';

  @override
  String get setGestureLandscapeSection => 'लैंडस्केप फ़ुलस्क्रीन मोड';

  @override
  String get setGestureVerticalSection =>
      'वर्टिकल स्वाइप नियंत्रण (बायाँ 1/4 · दायाँ 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'बाएँ स्वाइप से ब्राइटनेस';

  @override
  String get setGestureLeftBrightnessSub =>
      'बाएँ चौथाई में ऊपर/नीचे स्वाइप से ब्राइटनेस (5%~100%)';

  @override
  String get setGestureRightVolumeTitle => 'दाएँ स्वाइप से वॉल्यूम';

  @override
  String get setGestureRightVolumeSub =>
      'दाएँ चौथाई में ऊपर/नीचे स्वाइप से वॉल्यूम (0%~200%)';

  @override
  String get setGestureEdgeSection => 'किनारे पर लॉन्ग-प्रेस (क्लासिक मोड)';

  @override
  String get setGestureLeftEdgeTitle => 'बायाँ किनारा लॉन्ग-प्रेस';

  @override
  String get setGestureLeftEdgeSheetTitle => 'बाएँ किनारे की क्रिया';

  @override
  String get setGestureRightEdgeTitle => 'दायाँ किनारा लॉन्ग-प्रेस';

  @override
  String get setGestureRightEdgeSheetTitle => 'दाएँ किनारे की क्रिया';

  @override
  String get setGestureQuickBothVariable => 'दोनों ओर मल्टी-स्पीड';

  @override
  String get setGestureQuickBothFixed2x => 'दोनों ओर स्थिर 2x';

  @override
  String get setGestureSpeedBarSection => 'साइड स्पीड बार शैली';

  @override
  String get setGestureClassicTitle => 'क्लासिक फ़ीड जेस्चर';

  @override
  String get setGestureClassicSub =>
      'सिंगल-टैप प्ले/पॉज़ · डबल-टैप पसंदीदा · लॉन्ग-प्रेस मेनू';

  @override
  String get setGestureDouyinTitle => 'Douyin फ़ीड मोड';

  @override
  String get setGestureDouyinSub =>
      'सिंगल-टैप कंट्रोल · डबल-टैप प्ले/पॉज़ · लॉन्ग-प्रेस स्पीड';

  @override
  String get setVideoFitTitle => 'वीडियो अनुपात और फ़िट';

  @override
  String get setVideoFitLandscapeSection =>
      'लैंडस्केप मोड (अनुशंसित: फ़ुल स्क्रीन भरें)';

  @override
  String get setVideoFitPortraitSection =>
      'पोर्ट्रेट मोड (अनुशंसित: फ़िट स्क्रीन)';

  @override
  String get setVideoFitContainTitle => 'फ़िट स्क्रीन (मूल अनुपात)';

  @override
  String get setVideoFitContainSub =>
      'पूरा दृश्य सुरक्षित रखता है; अनुपात अलग होने पर काले किनारे दिख सकते हैं';

  @override
  String get setVideoFitCoverTitle => 'फ़ुल स्क्रीन भरें (अनुपातिक क्रॉप)';

  @override
  String get setVideoFitCoverSub =>
      'काले किनारे हटाता है, हल्का किनारा क्रॉप हो सकता है';

  @override
  String get setVideoFitFillTitle => 'खींचकर भरें';

  @override
  String get setVideoFitFillSub =>
      'बिना क्रॉप किए भरता है; अनुपात अलग होने पर दृश्य खिंच सकता है';

  @override
  String get setNetFeedTitle => 'नेटवर्क फ़ीड और WebDAV सेटिंग्स';

  @override
  String get setNetFeedSavedSnack =>
      'नेटवर्क फ़ीड और WebDAV सेटिंग्स सहेजी गईं';

  @override
  String get setNetFeedIntro =>
      'M3U/JSON फ़ीड और रिमोट स्ट्रीम के लिए डिफ़ॉल्ट हेडर और रीफ़्रेश नीति सेट करें। हर स्रोत इन्हें ओवरराइड कर सकता है।';

  @override
  String get setNetFeedUaLabel => 'डिफ़ॉल्ट User-Agent (वैकल्पिक)';

  @override
  String get setNetFeedRefererLabel => 'डिफ़ॉल्ट Referer (वैकल्पिक)';

  @override
  String get setNetFeedRefreshTitle => 'ऑटो रीफ़्रेश अंतराल';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'हर $hours घंटे में जाँचें';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours घंटे';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days दिन';
  }

  @override
  String get setNetCacheTitle => 'नेटवर्क कैश सेटिंग्स';

  @override
  String get setNetCacheThumbClearedSnack => 'वीडियो कवर कैश साफ़ हो गया';

  @override
  String get setNetCacheClearedSnack => 'नेटवर्क वीडियो कैश साफ़ हो गया';

  @override
  String get setNetCacheStrategySheetTitle => 'नेटवर्क वीडियो कैश नीति';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'नेटवर्क कवर निष्कर्षण नीति';

  @override
  String get setNetCacheRetentionSheetTitle => 'कैश रखने की अवधि';

  @override
  String get setNetCacheThumbCapSheetTitle => 'कवर कैश सीमा';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'प्रीव्यू उप-फ़ोल्डर अपडेट हुए; नेटवर्क लाइब्रेरी पुनः स्कैन करें';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'नेटवर्क वीडियो कैश सीमा';

  @override
  String get setNetCacheIosLocTitle => 'iOS डाउनलोड सेव स्थान';

  @override
  String get setNetCacheStorageSection => 'स्टोरेज उपयोग और सफ़ाई';

  @override
  String get setNetCacheUsageTitle => 'नेटवर्क वीडियो कैश उपयोग';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return 'उपयोग $size ($count वीडियो) · सीमा $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'कैश टास्क और प्रगति';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count सक्रिय';
  }

  @override
  String get setNetCacheTasksViewList => 'सूची देखें';

  @override
  String get setNetCachePolicySection => 'ऑटो कैश और प्रतिधारण नीति';

  @override
  String get setNetCacheStrategyTitle => 'कैश ट्रिगर नीति';

  @override
  String get setNetCacheRetentionTitle => 'रखने की अवधि';

  @override
  String get setNetCacheMaxSizeTitle => 'क्षमता सीमा';

  @override
  String get setNetCacheThumbPolicyTitle => 'नेटवर्क कवर निष्कर्षण';

  @override
  String get setNetCacheSidecarTitle =>
      'NAS के तैयार प्रीव्यू चित्र को प्राथमिकता';

  @override
  String get setNetCacheSidecarSub =>
      'समान फ़ोल्डर व प्रीव्यू उप-फ़ोल्डर की समान नाम वाली छवियों से स्वतः मिलान';

  @override
  String get setNetCacheRemoteFolderTitle => 'प्रीव्यू उप-फ़ोल्डर नाम';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'वर्तमान उपयोग $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'कॉमा से अलग नाम लिखें। उसी फ़ोल्डर व इन उप-फ़ोल्डरों में समान नाम वाली JPG/PNG/WebP छवियाँ ढूँढी जाएँगी।';

  @override
  String get setNetCacheRestoreDefault => 'डिफ़ॉल्ट बहाल करें';

  @override
  String get setPlaybackTitle => 'प्लेबैक और डिस्प्ले सेटिंग्स';

  @override
  String get setPlaybackImmersiveSection => 'इमर्सिव फ़ुलस्क्रीन';

  @override
  String get setPlaybackImmersiveTitle =>
      'इमर्सिव फ़ुलस्क्रीन (स्टेटस बार छुपाएँ)';

  @override
  String get setPlaybackImmersiveSub =>
      'वीडियो चलने पर स्टेटस बार छुपाता है; ऊपर से स्वाइप कर अस्थायी रूप से देखें';

  @override
  String get setPlaybackAutoClearSection => 'पोर्ट्रेट ऑटो-हाइड (क्लासिक मोड)';

  @override
  String get setPlaybackAutoClearDesc =>
      'निष्क्रिय समय के बाद कंट्रोल और नीचे की पट्टी स्वतः छुपाता है, टैप करके वापस लाएँ।';

  @override
  String get setPlaybackAutoClearCustomChip => 'टाइमर ऑटो-हाइड';

  @override
  String get setPlaybackAutoClearDelayLabel => 'ऑटो-हाइड विलंब';

  @override
  String get setPlaybackAutoClearDelayHint => 'उदाहरण: 3';

  @override
  String get setPlaybackSecondsSuffix => 'सेकंड';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'सीमा 1 ~ 600 सेकंड (डिफ़ॉल्ट 3 सेकंड)';

  @override
  String get setPlaybackHideBottomBarTitle =>
      'फ़ीड में नीचे का नेविगेशन बार छुपाएँ';

  @override
  String get setPlaybackHideBottomBarSub =>
      'फ़ीड खोलते ही चारों टैब बिना झिलमिलाहट छुप जाते हैं';

  @override
  String get setPlaybackBottomBarWakeLabel => 'बॉटम बार दिखाने का तरीका';

  @override
  String get setPlaybackWakeBackOnly => 'केवल बैक बटन से';

  @override
  String get setPlaybackWakeTapOrBack => 'टैप / बैक बटन से';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'टैप करने पर बॉटम बार नहीं आएगा; केवल बैक बटन दबाने पर दिखेगा।';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'कंट्रोल जगाने हेतु टैप करने या बैक बटन दबाने पर बॉटम बार दिखेगा।';

  @override
  String get setPlaybackAutoResumeSection => 'ऑटो रिज़्यूम (प्रगति याद रखें)';

  @override
  String get setPlaybackAutoResumeTitle => 'ऑटो रिज़्यूम चालू करें';

  @override
  String get setPlaybackAutoResumeSub =>
      'दोबारा खोलने पर पिछली स्थिति से स्वतः चलाएँ';

  @override
  String get setPlaybackResumeMinLabel => 'रिज़्यूम हेतु न्यूनतम अवधि';

  @override
  String get setPlaybackMinutesSuffix => 'मिनट';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = कोई सीमा नहीं (डिफ़ॉल्ट ≥ 3 मिनट)';

  @override
  String get setPlaybackResumeToastTitle => 'रिज़्यूम पर छोटा संकेत दिखाएँ';

  @override
  String get setPlaybackResumeToastSub =>
      'आगे बढ़ने पर कोने में «XX:XX से फिर शुरू» संकेत दिखाएँ';

  @override
  String get setPlaybackResumeSafeRule =>
      'सुरक्षा नियम: केवल तब जब ≥ 10 सेकंड चल चुका हो और ≥ 15 सेकंड शेष हो (< 95%)।';

  @override
  String get setPlaybackInfoSection => 'स्क्रीन सूचना संकेत';

  @override
  String get setPlaybackResBadgeTitle => 'शुरुआत में रिज़ॉल्यूशन दिखाएँ';

  @override
  String get setPlaybackResBadgeSub =>
      'वीडियो शुरू या बदलने पर ऊपर 3 सेकंड के लिए रिज़ॉल्यूशन (जैसे 1920 x 1080) दिखेगा';

  @override
  String get setPlaybackZoomResetTitle => 'ज़ूम रीसेट बटन दिखाएँ';

  @override
  String get setPlaybackZoomResetSub =>
      'दो अंगुलियों से ज़ूम के बाद «रीसेट» बटन दिखाएँ; डबल-टैप से भी रीसेट होता है';

  @override
  String get setPlaybackVisualSection => 'स्क्रीन और आइकन';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'पोर्ट्रेट $portrait · लैंडस्केप $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'डाउनलोड लिंक कॉपी हुआ, ब्राउज़र में खोलें';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'नया वर्ज़न उपलब्ध $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'वर्तमान वर्ज़न: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'नया वर्ज़न जारी है। सीधे अपडेट करने पर लाइब्रेरी, टैग और बुकमार्क सुरक्षित रहेंगे।';

  @override
  String get setUpdateIgnoreBtn => 'यह वर्ज़न छोड़ें';

  @override
  String get setUpdateLaterBtn => 'बाद में';

  @override
  String get setUpdateNowBtn => 'अभी अपडेट करें';

  @override
  String get setUpdateCheckFailedTitle => 'अपडेट जाँच विफल';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nबाद में प्रयास करें या मिरर डाउनलोड पेज / GitHub Releases अथवा QQ ग्रुप फ़ाइल से डाउनलोड करें।';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub डाउनलोड';

  @override
  String get setUpdateMirrorDlBtn => 'मिरर डाउनलोड पेज';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'सिस्टम इंस्टॉलर स्वतः नहीं खुला, कृपया ब्राउज़र से डाउनलोड कर इंस्टॉल करें।';

  @override
  String get setUpdateDownloadingPct => 'डाउनलोड हो रहा है…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return '$tag डाउनलोड हो रहा है';
  }

  @override
  String get setUpdateNeedsPermTitle => 'इंस्टॉल अनुमति आवश्यक';

  @override
  String get setUpdateDlFailedTitle => 'अपडेट डाउनलोड विफल';

  @override
  String get setUpdateNeedsPermBody =>
      'पैकेज डाउनलोड पूरा हुआ।\n\nसिस्टम सेटिंग्स में «AIxPlayer को अज्ञात ऐप इंस्टॉल करने की अनुमति दें» चालू करें और «पुनः प्रयास» दबाएँ।';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nआप ब्राउज़र में डाउनलोड पेज भी खोल सकते हैं।';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'नेटवर्क त्रुटि';

  @override
  String get setUpdateRetryInstallBtn => 'पुनः इंस्टॉल करें';

  @override
  String get setStatsTitle => 'देखने की प्राथमिकताएँ और आँकड़े';

  @override
  String get setStatsPeriodDay => 'दिन';

  @override
  String get setStatsPeriodWeek => 'सप्ताह';

  @override
  String get setStatsPeriodMonth => 'माह';

  @override
  String get setStatsPeriodYear => 'वर्ष';

  @override
  String get setStatsPeriodCustom => 'कस्टम';

  @override
  String get setStatsWindowAll => 'संपूर्ण इतिहास';

  @override
  String setStatsWindowYear(String year) {
    return 'वर्ष $year';
  }

  @override
  String get setStatsWindowCustom => 'कस्टम अवधि';

  @override
  String get setStatsAdvFilterTitle => 'उन्नत समय फ़िल्टर';

  @override
  String get setStatsQuickRanges => 'त्वरित अवधि';

  @override
  String get setStatsYesterday => 'कल';

  @override
  String get setStatsLast7Days => 'पिछले 7 दिन';

  @override
  String get setStatsLast30Days => 'पिछले 30 दिन';

  @override
  String get setStatsLastMonth => 'पिछला माह';

  @override
  String get setStatsLastYear => 'पिछला वर्ष';

  @override
  String get setStatsDatePickerHelp => 'कोई भी दिन / सप्ताह / माह चुनें';

  @override
  String get setStatsCustomRangeBtn => 'कस्टम तिथि सीमा चुनें';

  @override
  String get setStatsDurZeroMin => '0 मिनट';

  @override
  String setStatsDurMin(String mins) {
    return '$mins मिनट';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours घंटे';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours घं $mins मि';
  }

  @override
  String get setStatsAdvFilterTooltip => 'उन्नत फ़िल्टर (कस्टम तिथि)';

  @override
  String get setStatsPeriodHint =>
      'अंतिम बार देखे जाने के आधार पर · उन्नत फ़िल्टर हेतु तिथि दबाएँ';

  @override
  String get setStatsHeroAllLabel => 'कुल अनुमानित देखने का समय';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return '$period का अनुमानित समय';
  }

  @override
  String get setStatsMetricPlays => 'कुल प्ले';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count बार';
  }

  @override
  String get setStatsMetricCompletion => 'औसत पूर्णता';

  @override
  String get setStatsMetricFavRatio => 'पसंदीदा अनुपात';

  @override
  String get setStatsRankTitle => 'शीर्ष वीडियो (चलाने हेतु टैप करें)';

  @override
  String get setStatsRankRewatched => 'सबसे ज़्यादा दोहराए';

  @override
  String get setStatsRankLongest => 'सबसे लंबा समय';

  @override
  String get setStatsRankRecent => 'हाल में देखे';

  @override
  String get setStatsRankEmptyAll =>
      'अभी कोई रिकॉर्ड नहीं; कुछ वीडियो देखकर फिर आएँ';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return '$period में कोई रिकॉर्ड नहीं';
  }

  @override
  String get setStatsRankPlayerTitle => 'वीडियो रैंकिंग';

  @override
  String get setStatsLibraryTitle => 'लाइब्रेरी संरचना और आकार';

  @override
  String get setStatsNetworkLibLabel => 'नेटवर्क लाइब्रेरी (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count वीडियो · $size';
  }

  @override
  String get setStatsCatRankTitle => 'पसंदीदा श्रेणियाँ';

  @override
  String get setStatsCatRankSub => 'प्ले संख्या, पूर्णता और पसंदीदा के आधार पर';

  @override
  String get setStatsCatRankEmpty => 'पर्याप्त डेटा उपलब्ध नहीं';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% मिलान';
  }

  @override
  String get setStatsTagRankTitle => 'शीर्ष 8 पसंदीदा टैग';

  @override
  String get setStatsTagRankEmpty => 'कोई टैग रिकॉर्ड नहीं';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'बिना समूह';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return 'प्ले $plays · समय $watch · पूर्णता $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'PIN सहेजा नहीं जा सका, सुरक्षित स्टोरेज अनुमति जाँचें';

  @override
  String get setPinSavedSnack =>
      'PIN एन्क्रिप्ट कर सहेजा गया और ऐप लॉक चालू हुआ';

  @override
  String get setLlmTestingStatus => 'API कनेक्टिविटी जाँची जा रही है...';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'पहले से नवीनतम वर्ज़न है ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'नेटवर्क त्रुटि, बाद में पुनः प्रयास करें';

  @override
  String get setLangSectionTop20 => 'लोकप्रिय भाषाएँ (शीर्ष 20 · परिष्कृत)';

  @override
  String get setLangSectionExtended => 'अन्य भाषाएँ (विस्तारित समर्थन)';

  @override
  String get setGestureShortClassic => 'क्लासिक';

  @override
  String get setGestureShortDouyin => 'Douyin';

  @override
  String get setStartupTabTitle => 'डिफ़ॉल्ट स्टार्टअप पेज';

  @override
  String setStartupTabSub(String tab) {
    return 'ऐप खोलने पर खुलेगा: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'सभी वीडियो (लोकल + नेटवर्क)';

  @override
  String get setFeedSourceCustomEmpty => 'कस्टम (कुछ नहीं चुना)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'कस्टम ($sources स्रोत · $folders फ़ोल्डर)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'कस्टम ($sources स्रोत चयनित)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'कस्टम: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'कस्टम: $names और कुल $count स्रोत';
  }

  @override
  String get setAiHelpTitle => 'समर्थित प्रोटोकॉल और मॉडल';

  @override
  String get setAiHelpS1Title => '1. API प्रोटोकॉल';

  @override
  String get setAiHelpS1Body =>
      'मानक OpenAI संगत Chat Completions प्रोटोकॉल:\n• कनेक्शन जाँच: GET <Base URL>/models\n• विश्लेषण/खोज/सुझाव: POST <Base URL>/chat/completions\n• प्रमाणीकरण: Authorization: Bearer <API Key> (लोकल सर्वर के लिए खाली छोड़ सकते हैं)';

  @override
  String get setAiHelpS2Title => '2. मॉडल आवश्यकता (महत्वपूर्ण)';

  @override
  String get setAiHelpS2Body =>
      'AI पहचान image_url (data:image/jpeg;base64,...) के ज़रिए कीफ़्रेम भेजती है, इसलिए विज़न/मल्टीमॉडल मॉडल चुनें। केवल टेक्स्ट मॉडल केवल खोज और सुझाव में काम करेंगे।';

  @override
  String get setAiHelpS3Title => '3. सामान्य Base URL उदाहरण';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (लोकल/LAN): http://192.168.1.100:11434/v1\n  लोकप्रिय विज़न मॉडल: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (Gemini संगत):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• अन्य संगत सेवाएँ (vLLM, OpenAI, OpenRouter आदि): /v1 पर समाप्त Base URL, API Key और विज़न मॉडल नाम दर्ज करें।';

  @override
  String get setAiHelpS4Title => '4. गोपनीयता नोट';

  @override
  String get setAiHelpS4Body =>
      'केवल आपके द्वारा AI सुविधा चलाने पर ही फ़्रेम या मेटाडेटा भेजा जाता है; लोकल LAN पते पर डेटा बाहर नहीं जाता।';

  @override
  String setThemeLockedFeatureName(String name) {
    return '$name थीम';
  }

  @override
  String get setThemeLockedProDesc =>
      'मुफ़्त संस्करण में 3 बेसिक थीम (iOS डार्क / iOS लाइट / ऑरोरा सियान) मिलती हैं; बाकी 7 थीम Pro में उपलब्ध हैं।';

  @override
  String get setSectionAdvanced => 'उन्नत सुविधाएँ';

  @override
  String get setAutoPlayEnterFeedTitle => 'फ़ीड खोलते ही ऑटो प्ले';

  @override
  String get setAutoPlayEnterFeedSub =>
      'बंद करने पर सार्वजनिक जगहों पर अचानक आवाज़ रोकने हेतु वीडियो रुका रहेगा';

  @override
  String get setFeedSourceTitle => 'फ़ीड सामग्री स्रोत';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'पोर्ट्रेट $portrait · लैंडस्केप $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'इमर्सिव · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'हाइड $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'रिज़्यूम ≥$min मि';
  }

  @override
  String get setPlaybackResumeAnyShort => 'रिज़्यूम सभी अवधि';

  @override
  String get setPlaybackResumeOffShort => 'रिज़्यूम बंद';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'उपयोग $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'नेटवर्क स्रोत और स्क्रिप्ट';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'M3U/JSON हेडर और हर $hours घंटे रीफ़्रेश';
  }

  @override
  String get setSectionStats => 'देखने के आँकड़े और पसंद';

  @override
  String get setStatsEntryTitle => 'देखने का समय और पसंद रिपोर्ट';

  @override
  String get setStatsEntrySub =>
      'कुल समय, पूर्णता दर, पसंदीदा श्रेणियाँ और शीर्ष टैग देखें';

  @override
  String get setStatsProFeatureName => 'देखने के आँकड़े रिपोर्ट';

  @override
  String get setStatsProDesc =>
      'कुल समय, रैंकिंग और लाइब्रेरी विश्लेषण रिपोर्ट Pro में उपलब्ध है।';

  @override
  String get setAiHelpEntrySub =>
      'OpenAI प्रोटोकॉल, विज़न मॉडल और Base URL उदाहरण देखें';

  @override
  String get setAiModelLabel => 'मॉडल का नाम';

  @override
  String get setAiApiKeyLabel => 'API Key (वैकल्पिक)';

  @override
  String get setAiTmdbKeyLabel =>
      'TMDB API Key (वैकल्पिक · पोस्टर और टैग हेतु)';

  @override
  String get setAiTmdbKeyHint =>
      'खाली रहने पर पहले लोकल .nfo, फिर AI पहचान उपयोग होगी';

  @override
  String get setAiStrategyTitle => 'AI श्रेणी और टैग नीति';

  @override
  String get setAiCategoryMgrTitle => 'श्रेणियाँ और टैग प्रबंधन';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats श्रेणियाँ · $tags AI टैग (बैच निर्माण समर्थित)';
  }

  @override
  String get setSectionCommunityPro => 'कम्युनिटी और Pro लाइसेंस';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · सक्रिय';

  @override
  String get setProActivateTileTitle => 'AIxPlayer Pro सक्रिय करें';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (ID $id)';
  }

  @override
  String get setProActivateTileSub =>
      'सभी उन्नत फ़ीचर अनलॉक हेतु ऑफ़लाइन कोड (AIX-...) दर्ज करें';

  @override
  String get setQqGroupTitle => 'AIxPlayer आधिकारिक QQ ग्रुप';

  @override
  String setQqGroupSub(String group) {
    return 'ग्रुप: $group (फ़ीडबैक, चर्चा, Pro कोड)';
  }

  @override
  String get setVersionLoading => 'वर्ज़न जानकारी पढ़ी जा रही है…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (डेवलपमेंट डीबग)';

  @override
  String get setLicenseFree => 'मुफ़्त';

  @override
  String get setAppVersionTitle => 'ऐप वर्ज़न';

  @override
  String get setVersionCopiedSnack => 'वर्ज़न और पर्यावरण जानकारी कॉपी हुई';

  @override
  String get setCheckUpdateTitle => 'अपडेट जाँचें';

  @override
  String get setCheckUpdateChecking => 'नवीनतम वर्ज़न जाँचा जा रहा है…';

  @override
  String get setCheckUpdateIdle =>
      'बैकग्राउंड जाँच मौन रहती है; मैनुअल जाँच पर ही सूचना दिखती है';

  @override
  String get setPinDialogTitle => 'गोपनीयता PIN सेट करें';

  @override
  String get setPinDialogLabel => '4 से 6 अंकों का PIN दर्ज करें';

  @override
  String get setPinDialogMinErr => 'कृपया कम से कम 4 अंकों का PIN दर्ज करें';

  @override
  String get libSizeFilterLabel => 'आकार';

  @override
  String get libSizeUnlimited => 'असीमित';

  @override
  String get libSizeFilterTitle => 'फ़ाइल आकार फ़िल्टर';

  @override
  String get libSizeRangeInvalid => 'अमान्य सीमा';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return 'मिलान $matched / $total';
  }

  @override
  String get libSizeQuickRanges => 'त्वरित सीमा';

  @override
  String get libSizeDragToAdjust => 'सीमा बदलने हेतु खींचें';

  @override
  String get libSizeNoLimit => 'कोई आकार सीमा नहीं';

  @override
  String get libSizeExactInputHint => 'सटीक मान (असीमित हेतु खाली छोड़ें)';

  @override
  String get libSizeMin => 'न्यूनतम';

  @override
  String get libSizeMax => 'अधिकतम';

  @override
  String get libSizeMinGreaterThanMax =>
      'न्यूनतम मान अधिकतम से बड़ा नहीं हो सकता';

  @override
  String get libSizeIncludeUnknown => 'अज्ञात आकार के वीडियो शामिल करें';

  @override
  String get libSizeIncludeUnknownSub =>
      'सीमा लगाने पर 0 आकार वाली प्रविष्टियाँ रखें';

  @override
  String libSizeApplyMatched(String matched) {
    return 'लागू करें ($matched मिले)';
  }

  @override
  String get libSizeApplyUnlimited => 'लागू करें (असीमित)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | प्ले $count';
  }

  @override
  String libColdExportCopied(String count) {
    return 'H.265 संपीड़न हेतु $count पथ क्लिपबोर्ड पर कॉपी हुए';
  }

  @override
  String get libColdConfirmMoveTitle => 'बिन में भेजने की पुष्टि';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return 'आपने $count वीडियो ($size) चुने हैं।\nबाद में इन्हें क्लीनअप बिन से बहाल किया जा सकता है। जारी रखें?';
  }

  @override
  String get libColdConfirmMoveBtn => 'भेजें';

  @override
  String get libColdConfirmEmptyTitle => 'क्लीनअप बिन खाली करने की पुष्टि';

  @override
  String get libColdConfirmEmptyBody =>
      'बिन खाली करने से सभी वीडियो स्थायी रूप से हट जाएँगे, वापस नहीं आएँगे! जारी रखें?';

  @override
  String get libColdEmptyConfirmBtn => 'स्थायी खाली करें';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return 'चयनित $selected / $total ($size)';
  }

  @override
  String get libColdEmptyState =>
      'कोई बड़ी पुरानी फ़ाइल नहीं, स्टोरेज स्वस्थ है!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · प्ले $count · $path';
  }

  @override
  String get libDupNoneFound => 'कोई डुप्लीकेट वीडियो नहीं मिला';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return 'सटीक डुप्लीकेट $exact (बचत $reclaim) · संदिग्ध $suspected';
  }

  @override
  String get libDupSelectExtras => 'अतिरिक्त कॉपी चुनें';

  @override
  String get libDupEmptyState => 'बढ़िया! कोई डुप्लीकेट वीडियो नहीं मिला।';

  @override
  String get libDupExactBadge => 'सटीक समान';

  @override
  String get libDupSuspectedBadge => 'संदिग्ध';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count कॉपी';
  }

  @override
  String get libDupRecommendedKeep => 'रखने योग्य';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · प्ले $count · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'स्टोरेज क्लीनअप सहायक';

  @override
  String get libColdEmptyTrashBtn => 'बिन खाली करें';

  @override
  String libCleanupTabCold(String count) {
    return 'पुरानी बड़ी फ़ाइलें ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'डुप्लीकेट ($count)';
  }

  @override
  String get libColdExportBtn => 'ट्रांसकोड सूची निर्यात';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'बिन में भेजें ($count)';
  }

  @override
  String get libFolderGoUp => 'ऊपर जाएँ';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos वीडियो · $subs उप-फ़ोल्डर · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos वीडियो · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'केवल ऐप';

  @override
  String get libFolderActions => 'फ़ोल्डर क्रियाएँ';

  @override
  String get libFolderOpen => 'फ़ोल्डर खोलें';

  @override
  String get libFolderPlayAll => 'इस फ़ोल्डर के सभी वीडियो चलाएँ';

  @override
  String get libFolderUnhideMenu => 'दिखाएँ (गैलरी में वापस)';

  @override
  String get libFolderHideMenu => 'लॉक कर छुपाएँ (केवल ऐप)';

  @override
  String get libAiSearchEx1 => 'हाल में देखे पसंदीदा वीडियो';

  @override
  String get libAiSearchEx2 => '10 मिनट से लंबी साइंस-फ़िक्शन या एक्शन';

  @override
  String get libAiSearchEx3 => 'NAS पर मज़ेदार वीडियो';

  @override
  String get libAiSearchEx4 => 'समुद्र तट या यात्रा टैग वाले HD वीडियो';

  @override
  String libAiSearchFailed(String error) {
    return 'AI खोज विफल: $error';
  }

  @override
  String get libAiSearchAllIndexed => 'इस सीमा के सभी वीडियो इंडेक्स हैं';

  @override
  String libAiSearchBackfillDone(String count) {
    return '$count वीडियो का इंडेक्स पूरा हुआ';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'इंडेक्स रुका: $error';
  }

  @override
  String get libAiSearchTitle => 'AI सिमैंटिक खोज';

  @override
  String libAiSearchPlayAll(String count) {
    return 'सभी चलाएँ ($count)';
  }

  @override
  String get libAiSearchHint => 'सामान्य भाषा में वीडियो खोजें…';

  @override
  String get libAiSearchSubmit => 'खोजें';

  @override
  String get libAiSearchScopeAll => 'सभी लाइब्रेरी';

  @override
  String get libAiSearchScopeLocal => 'केवल लोकल';

  @override
  String get libAiSearchScopeNetwork => 'केवल नेटवर्क (NAS)';

  @override
  String get libAiSearchTryLabel => 'ऐसे खोज कर देखें:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'AI सिमैंटिक विश्लेषण · $count परिणाम';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'ऑफ़लाइन विश्लेषण · $count परिणाम';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'बैकग्राउंड में इंडेक्स पूरा हो रहा है ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count वीडियो बिना विवरण/टैग के हैं';
  }

  @override
  String get libAiSearchBackfillBtn => 'पहले 10 पूरे करें';

  @override
  String get libAiSearchEmpty =>
      'कोई परिणाम नहीं मिला; विवरण बदलें या इंडेक्स पूरा करें';

  @override
  String get libBadgeLocal => 'लोकल';

  @override
  String libCachePromoteSuccess(String dest) {
    return '$dest में स्थायी रूप से सहेजा गया';
  }

  @override
  String get libCachePromoteFailed =>
      'रूपांतरण विफल, कैश फ़ाइल अमान्य हो सकती है';

  @override
  String get libCacheTasksTitle => 'डाउनलोड और कैश टास्क';

  @override
  String get libCacheClearFinished => 'पूर्ण हटाएँ';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'डाउनलोड ($total) · $active सक्रिय';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'डाउनलोड ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'कैश ($total) · $active सक्रिय';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'कैश ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'सभी ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'सक्रिय ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'पूर्ण ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'अभी कोई स्थायी डाउनलोड नहीं\nवीडियो Movies/AIxPlayer में सहेजे जाते हैं और स्वतः नहीं हटते';

  @override
  String get libCacheEmptyDownloadsActive => 'कोई सक्रिय डाउनलोड नहीं';

  @override
  String get libCacheEmptyDownloadsCompleted => 'कोई पूर्ण डाउनलोड नहीं';

  @override
  String get libCacheEmptyCachesAll =>
      'कोई अस्थायी कैश टास्क नहीं\nनेटवर्क वीडियो चलाने या «लोकल कैश करें» चुनने पर दिखेगा';

  @override
  String get libCacheEmptyCachesActive => 'कोई सक्रिय कैश टास्क नहीं';

  @override
  String get libCacheEmptyCachesCompleted => 'कोई पूर्ण कैश टास्क नहीं';

  @override
  String get libCacheStatusQueued => 'कतार में प्रतीक्षारत…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return '$received डाउनलोड हुआ…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'रोका गया · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'रोका गया · $received डाउनलोड हुआ';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'पूर्ण · $received';
  }

  @override
  String get libCacheStatusCancelled => 'रद्द';

  @override
  String libCacheStatusFailed(String error) {
    return 'विफल: $error';
  }

  @override
  String get libCacheUnknownError => 'अज्ञात त्रुटि';

  @override
  String get libCacheTooltipPause => 'रोकें';

  @override
  String get libCacheTooltipResume => 'जारी रखें';

  @override
  String get libCacheTooltipCancel => 'रद्द करें';

  @override
  String get libCacheTooltipDeleteTask => 'टास्क हटाएँ';

  @override
  String get libCacheTooltipPromote => 'स्थायी डाउनलोड बनाएँ';

  @override
  String get libCacheTooltipPlayDownload => 'डाउनलोड वीडियो चलाएँ';

  @override
  String get libCacheTooltipPlayCache => 'कैश वीडियो चलाएँ';

  @override
  String get libTagBatchCreateCatsTitle => 'एक साथ श्रेणी समूह बनाएँ';

  @override
  String get libTagBatchCreateCatsSub =>
      'कॉमा या नई लाइन से अलग करके कई समूह बनाएँ:';

  @override
  String get libTagBatchCreateCatsHint =>
      'उदाहरण: शैली, मूड, कलाकार\nया प्रति पंक्ति एक नाम';

  @override
  String get libTagCreateAction => 'बनाएँ';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '$count श्रेणी समूह जोड़े गए';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return '«$category» में कई टैग जोड़ें';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'कॉमा, # या नई लाइन से अलग लिखें (अन्य समूह के टैग स्वतः यहाँ आ जाएँगे):';

  @override
  String get libTagBatchAddToCatHint =>
      'उदाहरण: एक्शन, साइंस-फ़िक्शन, सस्पेंस\nया #ड्रामा #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '«$category» में $count टैग जोड़े गए';
  }

  @override
  String get libTagRenameCatTitle => 'श्रेणी का नाम बदलें';

  @override
  String get libTagCatNameLabel => 'श्रेणी का नाम';

  @override
  String libTagPickColorTitle(String category) {
    return '«$category» का रंग चुनें';
  }

  @override
  String get libTagApplyTplTitle => 'श्रेणी टेम्प्लेट लागू करें';

  @override
  String get libTagAiGenTplBtn => 'AI टेम्प्लेट बनाएँ';

  @override
  String get libTagTplMergeTitle => 'मौजूदा श्रेणियों में जोड़ें (अनुशंसित)';

  @override
  String get libTagTplMergeOnSub => 'मौजूदा टैग रखते हुए केवल नए जोड़ता है';

  @override
  String get libTagTplMergeOffSub =>
      'मौजूदा श्रेणियाँ हटाकर चुना टेम्प्लेट लागू करता है';

  @override
  String libTagTplAppliedSnack(String title) {
    return '«$title» टेम्प्लेट लागू हुआ';
  }

  @override
  String get libTagTplApplyBtn => 'लागू करें';

  @override
  String get libTagAiGenTplProName => 'AI श्रेणी टेम्प्लेट जनरेशन';

  @override
  String get libTagAiGenTplProDesc =>
      'AI से स्मार्ट टेम्प्लेट बनाना Pro में उपलब्ध है। अंतर्निहित टेम्प्लेट और मैनुअल प्रबंधन मुफ़्त हैं।';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return 'AI से $count श्रेणी समूह बनाए और मिलाए गए';
  }

  @override
  String get libTagNeedAtLeastOneCat => 'पहले कम से कम एक श्रेणी समूह बनाएँ';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'चयनित $count टैग कहाँ भेजें';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count टैग मौजूद';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '$count टैग स्थानांतरित किए गए';
  }

  @override
  String get libTagNeedTwoToMerge => 'मिलाने के लिए कम से कम 2 टैग चुनें';

  @override
  String libTagMergedSnack(String count, String target) {
    return '$count टैग को #$target में मिलाया गया';
  }

  @override
  String get libTagBatchDeleteTitle => 'टैग हटाने की पुष्टि';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'चयनित $count टैग सभी श्रेणियों और वीडियो से हट जाएँगे (वीडियो फ़ाइलें सुरक्षित रहेंगी)। जारी रखें?';
  }

  @override
  String get libTagRemoveBtn => 'हटाएँ';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '$count टैग हटाए गए';
  }

  @override
  String get libTagUngrouped => 'बिना समूह';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'श्रेणी: $category · $count वीडियो से जुड़ा';
  }

  @override
  String get libTagMoveToOtherCat => 'दूसरी श्रेणी में भेजें';

  @override
  String get libTagRenameSyncAll => 'नाम बदलें (सभी वीडियो अपडेट)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'श्रेणी से हटाएँ (बिना समूह में रखें)';

  @override
  String get libTagDeleteFromAllVideos => 'सभी वीडियो से स्थायी हटाएँ';

  @override
  String get libTagRenameTitle => 'टैग का नाम बदलें';

  @override
  String get libTagNewNameLabel => 'नया टैग नाम';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag का नाम #$newTag किया गया';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag को श्रेणी से हटाया गया';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag को सभी वीडियो से हटाया गया';
  }

  @override
  String get libTagAiPolicyTitle => 'AI श्रेणी नीति';

  @override
  String get libTagAiBuildTplShort => 'AI टेम्प्लेट';

  @override
  String libTagCatGroupHeader(String count) {
    return 'श्रेणी समूह ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'टेम्प्लेट';

  @override
  String get libTagBatchCreateShort => 'बैच बनाएँ';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count टैग · समेटने हेतु टैप करें';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count टैग · फैलाने हेतु टैप करें';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return '«$category» श्रेणी हटाई गई';
  }

  @override
  String get libTagBatchAddTagsMenu => 'बैच टैग जोड़ें';

  @override
  String get libTagDeleteCatMenu => 'श्रेणी हटाएँ';

  @override
  String get libTagCatEmptyHint => 'कोई टैग नहीं; नीचे बटन से बैच जोड़ें';

  @override
  String get libTagBatchAddShort => 'टैग जोड़ें';

  @override
  String get libTagSearchHint => 'टैग खोजें…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'बिना समूह ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'अप्रयुक्त ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'दिख रहे सभी चुनें';

  @override
  String get libTagEmptyFilter => 'इस फ़िल्टर में कोई टैग नहीं';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count वीडियो';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count चयनित';
  }

  @override
  String get libTagManagerTitle => 'श्रेणियाँ और टैग';

  @override
  String get libTagMultiSelectTooltip => 'बहु-चयन प्रबंधन';

  @override
  String libTagPoolTab(String count) {
    return 'सभी टैग ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'श्रेणी बदलें';

  @override
  String get libTagMergeBtn => 'मिलाएँ';

  @override
  String get libTagCleanupBtn => 'साफ़ करें';

  @override
  String libTagParsedCount(String count) {
    return '$count आइटम मिले:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return '$count टैग मिलाएँ';
  }

  @override
  String get libTagMergeDialogSub =>
      'ये टैग एक साझा टैग में मिला दिए जाएँगे और सभी वीडियो अपडेट होंगे:';

  @override
  String get libTagMergeTargetLabel => 'लक्ष्य टैग नाम';

  @override
  String get libTagMergeConfirmBtn => 'मिलाने की पुष्टि';

  @override
  String get libTagAiTplEmptyErr =>
      'AI ने मान्य संरचना नहीं दी, विवरण जोड़कर पुनः प्रयास करें';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'निर्माण विफल: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'AI श्रेणी योजना बनाएँ';

  @override
  String get libTagAiTplDialogSub =>
      'अपनी लाइब्रेरी का प्रकार या पसंद लिखें (वैकल्पिक; AI मौजूदा शीर्षक देखकर बनाएगा):';

  @override
  String get libTagAiTplDialogHint =>
      'उदाहरण: एनिमे व MMD, कैंपिंग व्लॉग, साइंस-फ़िक्शन फ़िल्में…';

  @override
  String get libTagAiTplGenerating => 'बन रहा है…';

  @override
  String get libTagAiTplGenAndMerge => 'बनाएँ और मिलाएँ';

  @override
  String get libSrcPasswordSavedKeep =>
      'पासवर्ड (सहेजा गया, रखने को खाली छोड़ें)';

  @override
  String get libSrcPasswordKeepOrig => 'पासवर्ड (पुराना रखने को खाली छोड़ें)';

  @override
  String get libSrcPasswordKeep => 'पासवर्ड (रखने को खाली छोड़ें)';

  @override
  String get libSrcPasswordOptional => 'पासवर्ड (वैकल्पिक)';

  @override
  String get libSrcNeedHost => 'पहले होस्ट / IP पता दर्ज करें';

  @override
  String get libSrcFetchingShares => 'शेयर फ़ोल्डर सूची लाई जा रही है…';

  @override
  String get libSrcNoSharesFound =>
      'कनेक्ट हुआ पर कोई शेयर फ़ोल्डर नहीं दिखा; मैनुअल लिखें या अनुमति जाँचें';

  @override
  String libSrcSharesFound(String count) {
    return '$count शेयर फ़ोल्डर मिले, चुनें';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count शेयर)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'चुना शेयर: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '$count शेयर चुने: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'शेयर सूची लाने में विफल: $error';
  }

  @override
  String get libSrcFetchingExports => 'NFS एक्सपोर्ट सूची लाई जा रही है…';

  @override
  String get libSrcNoExportsFound =>
      'कनेक्ट हुआ पर कोई एक्सपोर्ट नहीं दिखा; मैनुअल लिखें (जैसे /volume1/video)';

  @override
  String libSrcExportsFound(String count) {
    return '$count एक्सपोर्ट पथ मिले, चुनें';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'NFS एक्सपोर्ट पथ चुनें ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'चुना एक्सपोर्ट: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'एक्सपोर्ट सूची लाने में विफल: $error';
  }

  @override
  String get libSrcNeedHostAndExport =>
      'पहले होस्ट पता और एक्सपोर्ट पथ दर्ज करें';

  @override
  String get libSrcNeedExportPath => 'पहले एक्सपोर्ट पथ लिखें या ब्राउज़ करें';

  @override
  String get libSrcTestingNfs => 'NFS कनेक्शन जाँचा जा रहा है…';

  @override
  String get libSrcTestNfsOk => 'कनेक्शन सफल, NFS एक्सपोर्ट सुलभ है';

  @override
  String libSrcTestFailed(String error) {
    return 'कनेक्शन विफल: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'पहले WebDAV पता दर्ज करें';

  @override
  String get libSrcTestingWebDav => 'WebDAV कनेक्शन जाँचा जा रहा है…';

  @override
  String get libSrcDefaultWebDavName => 'WebDAV ड्राइव';

  @override
  String get libSrcTestWebDavOk => 'कनेक्शन सफल, WebDAV फ़ोल्डर सुलभ है';

  @override
  String get libSrcCloudGuideTitle => '115 / Quark / Aliyun Drive माउंट गाइड';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. कंप्यूटर या NAS पर OpenList (AList) या CloudDrive2 चलाएँ और अपने क्लाउड खाते से लॉगिन करें।';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. WebDAV सेवा चालू करें (OpenList में «302 रीडायरेक्ट» चालू करना बेहतर है)।';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. यहाँ http://IP:port/dav व लॉगिन विवरण भरें, «कनेक्शन जाँचें» दबाएँ और सहेजें।';

  @override
  String get libSrcCloudGuideNote =>
      'नोट: 115 का आधिकारिक API बंद है; WebDAV माउंट सबसे स्थिर तरीका है।';

  @override
  String get libSrcNeedHostAndShare =>
      'पहले होस्ट पता भरें और शेयर फ़ोल्डर चुनें';

  @override
  String get libSrcTestingConn => 'कनेक्शन जाँचा जा रहा है…';

  @override
  String get libSrcTestSmbOk => 'कनेक्शन सफल, शेयर फ़ोल्डर सुलभ है';

  @override
  String get libSrcWebDemoDir => 'Web डेमो फ़ोल्डर';

  @override
  String get libSrcPickLocalDirTitle => 'लोकल वीडियो फ़ोल्डर चुनें';

  @override
  String get libSrcDefaultLocalFolder => 'लोकल फ़ोल्डर';

  @override
  String get libSrcDefaultLocalDirName => 'लोकल डायरेक्टरी';

  @override
  String get libSrcDefaultFeedName => 'नेटवर्क फ़ीड स्रोत';

  @override
  String get libSrcNeedNfsExport => 'पहले NFS एक्सपोर्ट पथ लिखें या चुनें';

  @override
  String get libSrcNeedSmbShare => 'पहले शेयर फ़ोल्डर लिखें या चुनें';

  @override
  String get libSrcEditLocalTitle => 'लोकल फ़ोल्डर संपादित करें';

  @override
  String get libSrcEditNetworkTitle => 'नेटवर्क संसाधन संपादित करें';

  @override
  String get libAddLocalDir => 'लोकल फ़ोल्डर जोड़ें';

  @override
  String get libAddNetworkResource => 'नेटवर्क संसाधन जोड़ें';

  @override
  String get libSrcAddTitle => 'डेटा स्रोत जोड़ें';

  @override
  String get libSrcLocalFolderSeg => 'लोकल फ़ोल्डर';

  @override
  String get libSrcProtocolLabel => 'प्रोटोकॉल प्रकार';

  @override
  String get libSrcProtoWebDav => 'WebDAV (क्लाउड माउंट सहित)';

  @override
  String get libSrcProtoFeed => 'M3U / JSON फ़ीड';

  @override
  String get libSrcDisplayNameLabel => 'प्रदर्शित नाम (वैकल्पिक)';

  @override
  String get libSrcWebDavUrlLabel => 'WebDAV पता';

  @override
  String get libSrcUserOptionalLabel => 'यूज़रनेम (वैकल्पिक)';

  @override
  String get libSrcCloudHintTitle =>
      '115 / Quark / Aliyun / Baidu Netdisk देखें?';

  @override
  String get libSrcCloudGuideBtn => 'माउंट गाइड';

  @override
  String get libSrcCloudHintSub =>
      'OpenList / AList / CloudDrive2 से WebDAV बनाकर पता ऊपर भरें (302 डायरेक्ट लिंक समर्थित)।';

  @override
  String get libSrcOpenListName => 'OpenList ड्राइव';

  @override
  String get libSrcCloudDrive2Name => 'CloudDrive2 ड्राइव';

  @override
  String get libSrcHostRequiredLabel => 'होस्ट / IP पता *';

  @override
  String get libSrcPortLabel => 'पोर्ट';

  @override
  String get libSrcExportPathRequiredLabel => 'एक्सपोर्ट पथ *';

  @override
  String get libSrcNfsExportHelper =>
      'NAS पर insecure चालू करें; हटाने/बिन के लिए rw अनुमति ज़रूरी';

  @override
  String get libSrcBrowseBtn => 'ब्राउज़';

  @override
  String get libSrcSubdirOptionalLabel => 'उप-फ़ोल्डर (वैकल्पिक)';

  @override
  String get libSrcFeedUrlLabel => 'फ़ीड URL';

  @override
  String get libSrcFeedFormatLabel => 'फ़ीड प्रारूप';

  @override
  String get libSrcFeedFormatAuto => 'ऑटो पहचान (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'M3U / M3U8 सूची';

  @override
  String get libSrcFeedFormatJson => 'मानक JSON / AppleCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (वैकल्पिक)';

  @override
  String get libSrcAllLocalVideosChip => 'डिवाइस के सभी वीडियो';

  @override
  String get libSrcLocalLibraryShort => 'डिवाइस लाइब्रेरी';

  @override
  String get libSrcDirPathLabel => 'फ़ोल्डर पथ';

  @override
  String get libSrcPickBtn => 'चुनें';

  @override
  String get libSrcSmbUserLabel => 'यूज़रनेम (गुमनाम हेतु खाली)';

  @override
  String get libSrcShareRequiredLabel => 'शेयर फ़ोल्डर *';

  @override
  String get libSrcShareHint => 'movies या ब्राउज़ से चुनें';

  @override
  String get libSrcShareHelper =>
      'कई शेयर चुनने हेतु «ब्राउज़» दबाएँ, / न लिखें';

  @override
  String get libSrcMultiShareRootHelper =>
      'मल्टी-शेयर मोड में हर शेयर का रूट स्कैन होता है';

  @override
  String get libSrcDomainOptionalLabel => 'वर्कग्रुप / डोमेन (वैकल्पिक)';

  @override
  String get libSrcTestConnBtn => 'कनेक्शन जाँचें';

  @override
  String get libSrcSaveAndScanBtn => 'सहेजें और स्कैन करें';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'शेयर फ़ोल्डर चुनें ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return 'चयनित $selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'पुष्टि ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Web डेमो लाइब्रेरी';

  @override
  String libOfflineSourcesSuffix(String count) {
    return '($count नेटवर्क स्रोत अभी ऑफ़लाइन)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '$count वीडियो की AI पहचान/स्क्रैपिंग पूर्ण';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'पहचान/स्क्रैप विफल: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '$count नेटवर्क वीडियो लोकल कैश हुए';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'कैश विफल: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '$count लोकल कैश साफ़ किए गए';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '$count वीडियो बहाल किए गए';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'क्लीनअप बिन से $count वीडियो बहाल हुए';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '$restored बहाल हुए, $failed विफल रहे; मूल फ़ोल्डर या नाम जाँचें';
  }

  @override
  String get libRestoreCancelled => 'बहाली रद्द की गई';

  @override
  String libRestoreFailed(String error) {
    return 'बहाली विफल: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'स्थायी हटाने की पुष्टि';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'क्या आप चयनित $count वीडियो ($size) को स्थायी रूप से हटाना चाहते हैं? यह पूर्ववत नहीं होगा।';
  }

  @override
  String get libPermDeleteBtn => 'स्थायी हटाएँ';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '$count वीडियो स्थायी रूप से हटाए गए';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '$count वीडियो क्लीनअप बिन में भेजे गए';
  }

  @override
  String get libCleanupCancelled => 'क्लीनअप रद्द किया गया';

  @override
  String get libDeleteSourceTitle => 'डेटा स्रोत हटाएँ';

  @override
  String libDeleteSourceBody(String name) {
    return 'स्रोत «$name» को हटाएँ?\nइससे लाइब्रेरी का इंडेक्स हटेगा, डिवाइस या NAS की मूल फ़ाइलें सुरक्षित रहेंगी।';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'स्रोत «$name» हटाया गया';
  }

  @override
  String get libSourceEditConfig => 'सेटिंग बदलें';

  @override
  String get libSourceRescan => 'पुनः स्कैन करें';

  @override
  String get libSourceSpeedTest => 'स्पीड टेस्ट';

  @override
  String get libScanCancelledNote =>
      '(मैनुअल रोका गया, स्कैन किया भाग सहेजा गया)';

  @override
  String get libScanLimitNote =>
      '(एक बार की सीमा पूरी, उप-फ़ोल्डर निर्दिष्ट करें)';

  @override
  String libScanSkippedNote(String count) {
    return ', $count त्रुटि वाले फ़ोल्डर छोड़े गए';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', $count अमान्य रिकॉर्ड हटाए गए';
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
    return 'स्कैन पूर्ण: «$name» में $count वीडियो मिले$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'स्कैन पूर्ण: «$name» में $count वीडियो, $removed अमान्य रिकॉर्ड हटाए गए';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'स्कैन पूर्ण: «$name» में $count वीडियो मिले';
  }

  @override
  String libScanFailed(String error) {
    return 'स्कैन विफल: $error';
  }

  @override
  String get libAllFilesAccessTitle => '«सभी फ़ाइल पहुँच» अनुमति चालू करें';

  @override
  String get libAllFilesAccessBody =>
      'पहली बार फ़ोल्डर छुपाने के लिए एक बार यह अनुमति आवश्यक है; इसके बाद एक टैप में छुपा/दिखा सकेंगे।';

  @override
  String get libAllFilesAccessGrantBtn => 'अनुमति दें';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'सभी फ़ाइल पहुँच नहीं मिली, छुपाना रद्द किया गया';

  @override
  String get libMigrateLegacyTitle => 'पुराने निजी वीडियो माइग्रेट करें?';

  @override
  String get libMigrateLegacyBody =>
      'इसके बाद वे लाइब्रेरी और फ़ीड में सीधे चलेंगे और केवल ऐप लॉक से सुरक्षित रहेंगे।';

  @override
  String libMigrateLegacyDone(String count) {
    return '$count वीडियो निजी डाउनलोड में माइग्रेट हुए';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'माइग्रेशन अधूरा: $error';
  }

  @override
  String get libContinueBtn => 'जारी रखें';

  @override
  String get libLockHideShort => 'लॉक छुपाएँ';

  @override
  String get libIosMoveProDesc =>
      'गैलरी के वीडियो ऐप के निजी फ़ोल्डर में ले जाएँ।';

  @override
  String get libIosFilesAppName => '«फ़ाइलें» ऐप';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return '$count वीडियो को $dest में बहाल करें?';
  }

  @override
  String libIosLockTitle(String count) {
    return '$count वीडियो लॉक कर छुपाएँ?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'बहाली के बाद वीडियो $dest में दिखाई देंगे।';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'बहाली के बाद वीडियो $dest में दिखेंगे और गैलरी में नया आइटम बनेगा।';
  }

  @override
  String libIosLockBody(String size) {
    return 'लगभग $size वीडियो आयात होंगे और सत्यापन के बाद सिस्टम मूल हटाने की पुष्टि करेगा। यह iCloud को भी प्रभावित करेगा। AIxPlayer हटाने पर निजी वीडियो मिट जाएँगे, बैकअप रखें।';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return '$dest में बहाल हुआ';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'निजी एल्बम में ले जाया गया, केवल AIxPlayer में दृश्य';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'क्रिया अधूरी, लाइब्रेरी रीफ़्रेश कर जाँचें: $error';
  }

  @override
  String get libIosLockFolderTitle => 'पूरा फ़ोल्डर लॉक कर छुपाएँ?';

  @override
  String get libIosLockFolderBody =>
      'सभी फ़ाइलें «फ़ाइलें» ऐप से AIxPlayer में आ जाएँगी और ऐप हटाने पर मिट जाएँगी। पहले बैकअप रखें।';

  @override
  String get libToggleFolderVisFailed => 'फ़ोल्डर दृश्यता बदलने में विफल';

  @override
  String libFolderHiddenSnack(String name) {
    return '«$name» लॉक कर छुपाया गया (केवल ऐप में दृश्य)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '«$name» फिर से दृश्य (गैलरी रीस्कैन सूचित)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'रीफ़्रेश हुआ, $count नए लोकल वीडियो मिले';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'लोकल लाइब्रेरी अद्यतन है ($count वीडियो)';
  }

  @override
  String get libNetRefreshFailed =>
      'नेटवर्क लाइब्रेरी रीफ़्रेश विफल, कनेक्शन जाँचकर पुनः प्रयास करें';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count स्रोत विफल';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'नेटवर्क लाइब्रेरी रीफ़्रेश हुई ($count वीडियो$removed$failed)';
  }

  @override
  String get libCleanupProName => 'डुप्लीकेट पहचान और क्लीनअप सहायक';

  @override
  String get libCleanupProDesc =>
      'पुरानी बड़ी फ़ाइलें और फ़िंगरप्रिंट डुप्लीकेट सफ़ाई Pro में उपलब्ध है। सामान्य हटाना व बिन मुफ़्त हैं।';

  @override
  String libCleanupFailed(String error) {
    return 'क्लीनअप विफल: $error';
  }

  @override
  String get libIosUnknownLocalSource =>
      'लोकल वीडियो स्रोत की पुष्टि नहीं हो सकी';

  @override
  String libIosDeletedCount(String count) {
    return '$count वीडियो हटाए गए';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '$count हटाए गए, $failed विफल रहे (रिकॉर्ड सुरक्षित)';
  }

  @override
  String get libLocalTrashEmpty => 'लोकल क्लीनअप बिन खाली है';

  @override
  String get libEmptyLocalTrashTitle => 'लोकल क्लीनअप बिन खाली करें?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'सभी $count वीडियो ($size) हट जाएँगे, जिनमें फ़िल्टर से छुपे आइटम भी शामिल हैं। ऐप फ़ाइलें वापस नहीं आएँगी और फ़ोटो पुष्टि रद्द करने पर पूरा कार्य रुकेगा।';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'सभी $count वीडियो ($size) हट जाएँगे, जिनमें फ़िल्टर से छुपे आइटम भी शामिल हैं। इन्हें वापस नहीं लाया जा सकता।';
  }

  @override
  String get libConfirmEmptyBtn => 'खाली करें';

  @override
  String get libEmptyTrashCancelled =>
      'खाली करना रद्द, सभी वीडियो सुरक्षित रहे';

  @override
  String libEmptyTrashFailed(String error) {
    return 'खाली करना अधूरा: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash खाली हुआ, $count फ़ाइलें मुक्त हुईं';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'बहाल किया गया: $title';
  }

  @override
  String get libAiSearchProName => 'AI प्राकृतिक भाषा सिमैंटिक खोज';

  @override
  String get libAiSearchProDesc =>
      'क्रॉस-लाइब्रेरी AI सिमैंटिक खोज Pro में उपलब्ध है। कीवर्ड खोज और टैग फ़िल्टर मुफ़्त हैं।';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'दृश्य बदला: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'वीडियो दृश्य लेआउट चुनें';

  @override
  String get libSortNewestShort => 'नवीनतम';

  @override
  String get libSortOldestShort => 'सबसे पुराने';

  @override
  String get libSortNameAscShort => 'नाम A-Z';

  @override
  String get libSortNameDescShort => 'नाम Z-A';

  @override
  String get libSortSizeDescShort => 'सबसे बड़े';

  @override
  String get libSortSizeAscShort => 'सबसे छोटे';

  @override
  String get libSortDurationDescShort => 'सबसे लंबे';

  @override
  String get libSortDurationAscShort => 'सबसे छोटे';

  @override
  String get libSortLastPlayed => 'हाल में देखे';

  @override
  String get libSortPlayCountDescShort => 'सर्वाधिक देखे';

  @override
  String get libSortPlayCountAscShort => 'सबसे कम देखे';

  @override
  String get libSortColdLargeShort => 'बड़ी पुरानी';

  @override
  String get libEmptyTrashIos => 'क्लीनअप बिन खाली है';

  @override
  String get libEmptyTrashSwipe => 'क्लीनअप बिन (.swipe_trash) खाली है';

  @override
  String get libEmptyUnwatched => 'कोई अनदेखा वीडियो नहीं';

  @override
  String get libEmptyDisliked => '«दिलचस्पी नहीं» में कोई वीडियो नहीं';

  @override
  String get libEmptyCached => 'कोई कैश किया नेटवर्क वीडियो नहीं';

  @override
  String libEmptySizeFilter(String range) {
    return 'आकार सीमा ($range) से कोई वीडियो मेल नहीं खाता';
  }

  @override
  String get libEmptyTagFilter => 'चुने श्रेणी/टैग से कोई वीडियो मेल नहीं खाता';

  @override
  String get libEmptyNetwork =>
      'कोई नेटवर्क वीडियो नहीं; SMB / NFS / WebDAV समर्थित';

  @override
  String get libEmptyLocal =>
      'कोई लोकल वीडियो नहीं; स्कैन करें या लोकल फ़ोल्डर जोड़ें';

  @override
  String get libTagFilterSheetTitle => 'श्रेणी और टैग फ़िल्टर';

  @override
  String get libManageCatsBtn => 'श्रेणी प्रबंधन';

  @override
  String get libSearchCatOrTagHint => 'श्रेणी या टैग खोजें…';

  @override
  String get libCatGroupSelected => 'पूरा समूह चुना';

  @override
  String get libFilterWholeCat => 'पूरे समूह से फ़िल्टर';

  @override
  String get libCatTagFilterChip => 'श्रेणी/टैग';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'श्रेणी/टैग ($count)';
  }

  @override
  String get libSortNewestOpt => 'नवीनतम (तिथि अवरोही)';

  @override
  String get libSortOldestOpt => 'सबसे पुराने (तिथि आरोही)';

  @override
  String get libSortSizeDescOpt => 'आकार बड़े से छोटा';

  @override
  String get libSortSizeAscOpt => 'आकार छोटे से बड़ा';

  @override
  String get libSortNameAscOpt => 'नाम A-Z';

  @override
  String get libSortNameDescOpt => 'नाम Z-A';

  @override
  String get libSortDurationDescOpt => 'अवधि लंबी से छोटी';

  @override
  String get libSortDurationAscOpt => 'अवधि छोटी से लंबी';

  @override
  String get libSortPlayCountDescOpt => 'सर्वाधिक देखे पहले';

  @override
  String get libSortPlayCountAscOpt => 'सबसे कम देखे पहले';

  @override
  String get libSortColdLargeOpt => 'पुरानी बड़ी फ़ाइलें पहले';

  @override
  String get libCloseSortMenu => 'क्रम मेनू बंद करें';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count नेटवर्क स्रोत ऑफ़लाइन)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nलोकल कैश रिकॉर्ड दिख रहे हैं; कैश किए वीडियो चलाए जा सकते हैं।';
  }

  @override
  String get libCheckingSourcesBtn => 'जाँच जारी';

  @override
  String get libSortModeTooltip => 'क्रमबद्ध करें';

  @override
  String get libClearFiltersBtn => 'फ़िल्टर हटाएँ';

  @override
  String get libRestoreToPhotosBtn => 'गैलरी में बहाल करें';

  @override
  String get libRestoreBtn => 'बहाल करें';

  @override
  String get libBatchClearCacheBtn => 'कैश हटाएँ';

  @override
  String get libBatchCacheSelectedBtn => 'चयनित कैश करें';

  @override
  String get libBatchAiEnrichBtn => 'AI स्क्रैप';

  @override
  String get libIosMovingBanner =>
      'वीडियो ले जाए व जाँचे जा रहे हैं, ऐप खुला रखें';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (बदलने को टैप · चुनने को लॉन्ग-प्रेस)';
  }

  @override
  String get libSearchVideosHint => 'वीडियो खोजें…';

  @override
  String get libClearSearchTooltip => 'खोज साफ़ करें';

  @override
  String get libMoreActionsTooltip => 'अधिक क्रियाएँ';

  @override
  String libScanAllLocalDone(String count) {
    return 'डिवाइस लाइब्रेरी स्कैन पूर्ण: $count वीडियो मिले';
  }

  @override
  String get libMigrateLegacyMenu => 'पुराने निजी वीडियो माइग्रेट करें';

  @override
  String get libScanAllLocalMenu => 'सभी डिवाइस वीडियो स्कैन करें';

  @override
  String get libCacheTasksMenu => 'कैश टास्क और प्रगति';

  @override
  String get libManageSourceTooltip => 'स्रोत प्रबंधन';

  @override
  String get libFilterUnwatched => 'अनदेखे';

  @override
  String get libFilterCached => 'कैश्ड';

  @override
  String get libEmptyLocalTrashTooltip => 'लोकल क्लीनअप बिन खाली करें';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'WebDAV स्कैन: $dirs फ़ोल्डर · $videos वीडियो · समानांतर $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return '$protocol स्कैन: $dirs फ़ोल्डर · $videos वीडियो$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · छोड़े $count';
  }

  @override
  String get libStopBtn => 'रोकें';

  @override
  String get libAddNetworkSourceBtn => 'नेटवर्क स्रोत जोड़ें';

  @override
  String get libCurrentFolderEmpty => 'इस फ़ोल्डर में कोई वीडियो नहीं';

  @override
  String get libBackToRootBtn => 'रूट पर लौटें';

  @override
  String get libFolderLockProName => 'फ़ोल्डर लॉक कर छुपाना';

  @override
  String get libFolderLockProDesc =>
      'लॉक होने पर फ़ोल्डर के वीडियो केवल AIxPlayer में दिखेंगे, गैलरी में नहीं। Pro सक्रिय करें।';

  @override
  String libSpeedTestTitle(String name) {
    return 'स्पीड टेस्ट · $name';
  }

  @override
  String get libSpeedTestRunning =>
      'लेटेंसी और वास्तविक रीड स्पीड जाँची जा रही है…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'लेटेंसी: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'रीड स्पीड: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'सैंपल: $mb MB / $sec सेकंड';
  }

  @override
  String get libSpeedTestNoVideos => 'मापने हेतु इस स्रोत में कोई वीडियो नहीं';

  @override
  String get libSpeedTestNoSample => 'मान्य थ्रूपुट सैंपल नहीं मिल सका';

  @override
  String libSpeedTestQuality(String quality) {
    return 'स्मूदनेस मूल्यांकन: $quality';
  }

  @override
  String get libSpeedTestFailed => 'स्पीड टेस्ट विफल';

  @override
  String get libSpeedTestRetestBtn => 'पुनः जाँचें';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count बार चला';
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
