// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppStringsAr extends AppStrings {
  AppStringsAr([String locale = 'ar']) : super(locale);

  @override
  String get tabFeed => 'المشاهدة';

  @override
  String get tabLibrary => 'المكتبة';

  @override
  String get tabLocalLibrary => 'محلي';

  @override
  String get tabNetworkLibrary => 'الشبكة';

  @override
  String get tabBrowser => 'المتصفح';

  @override
  String get tabSettings => 'الإعدادات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get sectionAppearanceLanguage => 'المظهر واللغة';

  @override
  String get themeTitle => 'سمة الواجهة';

  @override
  String get languageTitle => 'لغة التطبيق';

  @override
  String get followSystem => 'اتباع النظام (مفضّل)';

  @override
  String get followSystemShort => 'النظام';

  @override
  String get followSystemSubtitle =>
      'مطابقة لغة الجهاز تلقائيًا مع تدقيق أفضل 20 لغة عالمية';

  @override
  String get searchLanguageHint => 'ابحث عن دولة أو لغة…';

  @override
  String get languagePickerTitle => 'اختر اللغة (أفضل 20 لغة مدققة)';

  @override
  String get themeIosDark => 'iOS داكن';

  @override
  String get themeIosLight => 'iOS فاتح';

  @override
  String get themeObsidian => 'سينما أوبسيديان';

  @override
  String get themeAurora => 'شفق سماوي';

  @override
  String get themeSakura => 'ساكورا ضبابية';

  @override
  String get themeCatppuccin => 'Catppuccin موكا';

  @override
  String get themeTokyoNight => 'ليل طوكيو';

  @override
  String get themeNordFrost => 'صقيع الشمال';

  @override
  String get themeRosePineDawn => 'فجر الورد والصنوبر';

  @override
  String get themeEverforest => 'غابة دائمة الخضرة';

  @override
  String get sectionPlaybackStorage => 'سياسة الحذف والتخزين المؤقت';

  @override
  String get deleteMoveToTrashTitle => 'نقل إلى .swipe_trash (موصى به)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'يمكن الاستعادة لاحقًا أو التفريغ من سلة التنظيف';

  @override
  String get deletePermanentTitle => 'حذف نهائي بعد التأكيد';

  @override
  String get deletePermanentSubtitle =>
      'حذف مباشر من التخزين المحلي أو NAS ولا يمكن التراجع عنه';

  @override
  String get thumbnailCacheTitle => 'ذاكرة الصور المصغرة';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return 'معزول بـ .nomedia · الحد $cap · المستخدم $size MB';
  }

  @override
  String get clearCacheButton => 'تنظيف';

  @override
  String get cacheClearedSnack => 'تم مسح ذاكرة الصور المصغرة';

  @override
  String get sectionPrivacy => 'الخصوصية والأمان';

  @override
  String get privacyCurtainTitle => 'تمويه الشاشة وإيقاف مؤقت في الخلفية';

  @override
  String get privacyCurtainSubtitle =>
      'يموّه الشاشة فورًا عند مغادرة التطبيق لمنع التطفل';

  @override
  String get secureScreenTitle => 'منع لقطات الشاشة وإخفاء المعاينة';

  @override
  String get secureScreenSubtitle =>
      'إخفاء المحتوى في شاشة المهام المتعددة على Android';

  @override
  String get appLockTitle => 'قفل التطبيق (رمز PIN)';

  @override
  String get appLockSubtitle => 'طلب الفتح عند التشغيل أو العودة للواجهة';

  @override
  String get biometricTitle => 'السماح بالبصمة أو الوجه';

  @override
  String get sectionAiEngine => 'تحليل AI وإعدادات النموذج';

  @override
  String get aiSubtitle =>
      'يدعم نماذج الرؤية متعددة الوسائط (محلي أو API عبر الإنترنت) لتوليد الوصف والوسوم والبحث الدلالي.';

  @override
  String get saveAndTestConnection => 'حفظ واختبار الاتصال';

  @override
  String get testingConnection => 'جارٍ الاختبار…';

  @override
  String get favorite => 'مفضلة';

  @override
  String get favorited => 'في المفضلة';

  @override
  String get notInterested => 'غير مهتم';

  @override
  String get undoNotInterested => 'تراجع عن عدم الاهتمام';

  @override
  String get markedNotInterestedSnack => 'تم التمييز كغير مهتم';

  @override
  String get undoAction => 'تراجع';

  @override
  String get manageTags => 'إدارة الوسوم';

  @override
  String get tagInputHint => 'أدخل وسومًا (مفصولة بفواصل)…';

  @override
  String get addTagButton => 'إضافة';

  @override
  String get saveButton => 'حفظ';

  @override
  String get existingTagsTitle => 'الوسوم الحالية';

  @override
  String get enterFullscreen => 'ملء الشاشة';

  @override
  String get exitFullscreen => 'إنهاء ملء الشاشة';

  @override
  String get exitClearScreen => 'إظهار العناصر';

  @override
  String get audioOnlyHeader => 'وضع الاستماع · تشغيل في الخلفية';

  @override
  String get switchToVideo => 'العودة للفيديو';

  @override
  String get emptyFeedTitle => 'لا توجد فيديوهات للعرض';

  @override
  String get emptyFeedSubtitle =>
      'انتقل إلى «المكتبة» لإضافة مجلد محلي أو مشاركة NAS (SMB) لبدء المشاهدة.';

  @override
  String get scanLocalNow => 'تحميل فيديوهات الجهاز الآن';

  @override
  String get goToLibrary => 'الذهاب إلى المكتبة';

  @override
  String get viewsUnit => 'مشاهدة';

  @override
  String get libraryTitle => 'المكتبة';

  @override
  String get localLibraryTitle => 'محلي';

  @override
  String get networkLibraryTitle => 'الشبكة';

  @override
  String get allSources => 'كل المصادر';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterFavorites => 'المفضلة';

  @override
  String get filterDisliked => 'غير مهتم';

  @override
  String get filterTrash => 'سلة التنظيف';

  @override
  String get searchLibraryHint => 'ابحث بالعنوان أو الوسم…';

  @override
  String get tagMatchAny => 'مطابقة أي وسم';

  @override
  String get tagMatchAll => 'مطابقة الكل';

  @override
  String get clearTagFilter => 'مسح تصفية الوسوم';

  @override
  String get batchSelect => 'تحديد متعدد';

  @override
  String get exitBatchSelect => 'إنهاء التحديد';

  @override
  String get selectAll => 'تحديد الكل';

  @override
  String get deselectAll => 'إلغاء التحديد';

  @override
  String get restoreInterested => 'استعادة للاقتراحات';

  @override
  String get deleteSelected => 'حذف المحدد';

  @override
  String get autoPlayNext => 'تشغيل تلقائي';

  @override
  String get autoPlayNextHint =>
      'الانتقال تلقائيًا إلى الفيديو التالي عند الانتهاء';

  @override
  String get cleanupToTrash => 'تنظيف / نقل إلى سلة التنظيف';

  @override
  String get tagFilterLabel => 'وسم';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonConfirm => 'تأكيد';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonCopy => 'نسخ';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonEdit => 'تعديل';

  @override
  String get commonAdd => 'إضافة';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonDone => 'تم';

  @override
  String get commonReset => 'إعادة ضبط';

  @override
  String get commonClear => 'مسح';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonGotIt => 'فهمت';

  @override
  String get commonUnknown => 'غير معروف';

  @override
  String get commonEnabled => 'مفعّل';

  @override
  String get commonDisabled => 'معطّل';

  @override
  String get commonLoading => 'جارٍ التحميل…';

  @override
  String get commonRefresh => 'تحديث';

  @override
  String get commonSearch => 'بحث';

  @override
  String get commonMore => 'المزيد';

  @override
  String get commonOk => 'حسنًا';

  @override
  String get commonYes => 'نعم';

  @override
  String get commonNo => 'لا';

  @override
  String get commonNever => 'أبدًا';

  @override
  String commonSeconds(String count) {
    return '$count ثانية';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'عضوية AIxPlayer Pro مدى الحياة';

  @override
  String get proHeroSubtitle =>
      'شراء لمرة واحدة · يعمل دون إنترنت · كل المزايا القادمة مشمولة';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'المفعّل حاليًا: $tier (رقم $id)';
  }

  @override
  String get proPromoBanner =>
      'عرض ترويجي محدود ¥4.9 (السعر الأصلي ¥24.9)، ينتهي بعد 3 أشهر، صلاحية دائمة.';

  @override
  String get proBenefitsTitle => 'مزايا Pro الحصرية';

  @override
  String get proBenefitVaultTitle => 'قفل وإخفاء المجلدات الخاصة';

  @override
  String get proBenefitVaultSub =>
      'يكتب ملف .nomedia لتظهر داخل AIxPlayer فقط وتختفي من معرض النظام';

  @override
  String get proBenefitAiTitle => 'حزمة AI للتنظيم والبحث الذكي';

  @override
  String get proBenefitAiSub =>
      'وسم تلقائي للإطارات، بحث دلالي طبيعي، توصيات ذكية وقوالب تصنيف AI';

  @override
  String get proBenefitThemesTitle => '10 سمات مميزة ومظهر مخصص';

  @override
  String get proBenefitThemesSub =>
      'افتح سمات Catppuccin وTokyo Night وNord وRosé Pine وأيقونة مفضلة مخصصة';

  @override
  String get proBenefitDownloadsTitle => 'تنزيل بث غير محدود وسريع';

  @override
  String get proBenefitDownloadsSub =>
      'تجاوز حد 3 تنزيلات يوميًا مع تعدد الخيوط واستكمال التنزيل';

  @override
  String get proBenefitStatsTitle => 'تقارير مفصلة وتنظيف التخزين';

  @override
  String get proBenefitStatsSub =>
      'كشف المكررات بالبصمة، تنظيف الملفات الكبيرة المهملة وتقارير يومية/سنوية';

  @override
  String get proBenefitPriorityTitle => 'أولوية الطلبات والنسخ التجريبية';

  @override
  String get proBenefitPrioritySub =>
      'أولوية جدولة الطلبات المشتركة وتجربة المزايا الجديدة مبكرًا';

  @override
  String get proPromoSectionTitle => 'عرض التملك لفترة الترويج';

  @override
  String get proPromoSectionSub =>
      'عرض ترويجي ينتهي بعد 3 أشهر، صلاحية دائمة للمشترين دون رسوم إضافية';

  @override
  String get proPromoTag => 'عرض ترويجي';

  @override
  String get proPromoPermanentNote =>
      'تملك دائم · يعود للسعر الأصلي ¥24.9 بعد 3 أشهر';

  @override
  String get proPromoOriginalPrice => 'الأصلي ¥24.9';

  @override
  String get proHowToBuyTitle => 'كيفية الحصول على مفتاح التفعيل';

  @override
  String get proHowToBuyStepsZh =>
      '1. انسخ رقم مجموعة QQ الرسمية أدناه وانضم إليها\n2. تواصل مع المشرف للحصول على مفتاحك الخاص (AIX-...)\n3. الصق المفتاح في التطبيق لتفعيل جميع مزايا Pro فورًا دون إنترنت';

  @override
  String proOfficialQqGroup(String group) {
    return 'مجموعة QQ الرسمية: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'تم نسخ رقم مجموعة QQ: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'تم نسخ رقم مجموعة QQ $group، ابحث عنها في QQ وتواصل مع المشرف';
  }

  @override
  String get proCopyQqBuyBtn => 'نسخ رقم مجموعة QQ للشراء';

  @override
  String get proHowToBuyStepsIntl =>
      '1. انسخ رابط مستودع GitHub الرسمي أدناه أو زره\n2. افتح Issue للتواصل مع المطوّر وطلب مفتاح تفعيل Pro (AIX-...)\n3. الصق المفتاح في التطبيق لفتح جميع مزايا Pro دون إنترنت';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'تم نسخ رابط GitHub: $url';
  }

  @override
  String get proCopyGithubBtn => 'نسخ رابط GitHub للتواصل مع المطوّر';

  @override
  String get proEnterExistingKeyBtn => 'لديّ مفتاح تفعيل، تفعيل الآن';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (ميزة Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return 'ميزة «$feature» مخصصة لمشتركي Pro. يظل التشغيل الأساسي، الوسوم اليدوية، تحليل .nfo المحلي، السمات الأساسية و3 تنزيلات يوميًا مجانية.';
  }

  @override
  String get proFeatureDialogPromo =>
      'عرض التملك الدائم:\n· السعر الترويجي ¥4.9 (الأصلي ¥24.9)\n· ينتهي العرض بعد 3 أشهر ويعود للسعر الأصلي';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'للحصول على مفتاح التفعيل:\nمجموعة QQ: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'تواصل عبر GitHub للحصول على مفتاح التفعيل:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'إدخال مفتاح';

  @override
  String get proBuyCodeBtn => 'شراء مفتاح';

  @override
  String get proActivateDialogTitle => 'تفعيل AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'الصق مفتاح التفعيل دون إنترنت الذي يبدأ بـ AIX- لفتح جميع مزايا Pro.';

  @override
  String get proActivateEmptyErr => 'يرجى إدخال مفتاح التفعيل (يبدأ بـ AIX-)';

  @override
  String get proActivateInvalidErr =>
      'المفتاح غير صالح أو منتهي أو بصيغة خاطئة، تحقق وأعد المحاولة';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'تم تفعيل $tier (رقم $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'ليس لديك مفتاح بعد؟ العرض الترويجي الدائم ¥4.9 (الأصلي ¥24.9، ينتهي بعد 3 أشهر). انضم لمجموعة QQ الرسمية $group للتواصل مع المشرف.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'ليس لديك مفتاح تفعيل بعد؟ تواصل مع المطوّر عبر GitHub ($url) لطلب مفتاح Pro مدى الحياة.';
  }

  @override
  String get proActivateBuyRowBtn => 'شراء مفتاح · عرض مزايا وأسعار Pro';

  @override
  String get proClearLicenseBtn => 'مسح الترخيص';

  @override
  String get proActivateNowBtn => 'تفعيل الآن';

  @override
  String get proTierFounder50 => 'عضو مؤسس أول';

  @override
  String get proTierEarly100 => 'عضو مبكر مؤسس';

  @override
  String get proTierEarly300 => 'عضو مبكر دائم';

  @override
  String get proTierEarly500 => 'عضو سباق دائم';

  @override
  String get proTierDefault => 'عضو Pro دائم';

  @override
  String get speedQualityLatencyOnly => 'تم اختبار زمن الاستجابة فقط';

  @override
  String get speedQualityUltra => 'فائق (تشغيل سلس لـ 4K)';

  @override
  String get speedQualitySmooth => 'سلس (مريح لـ 1080p / 4K)';

  @override
  String get speedQualityGood => 'جيد (تشغيل سلس لـ 1080p)';

  @override
  String get speedQualitySlow => 'بطيء (قد يتقطع بمعدل بت مرتفع)';

  @override
  String get cacheStrategyInstant => 'تخزين فوري';

  @override
  String get cacheStrategyBalanced => 'متوازن ذكي';

  @override
  String get cacheStrategyDeepWatch => 'بعد المشاهدة العميقة (افتراضي)';

  @override
  String get cacheStrategyDisabled => 'بث مباشر دون تخزين';

  @override
  String get cacheStrategyInstantDesc =>
      'يبدأ التخزين المؤقت في الخلفية فور التشغيل، مناسب لـ Wi-Fi السريع';

  @override
  String get cacheStrategyBalancedDesc =>
      'يخزن بعد ≥ 5 ثوانٍ أو ≥ 30% لتجنب إهدار المساحة عند التمرير السريع';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'يخزن بعد ≥ 15 ثانية أو ≥ 60% لتوفير مساحة أكبر';

  @override
  String get cacheStrategyDisabledDesc =>
      'بث مباشر فقط دون استهلاك مساحة تخزين مؤقت محلية';

  @override
  String get cacheRetention1Day => 'يوم واحد';

  @override
  String get cacheRetention3Days => '3 أيام';

  @override
  String get cacheRetention7Days => '7 أيام (افتراضي)';

  @override
  String get cacheRetention30Days => '30 يومًا';

  @override
  String get cacheRetentionForever => 'الاحتفاظ دائمًا';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (افتراضي)';

  @override
  String get cacheTriggerAuto => 'تخزين تلقائي';

  @override
  String get cacheTriggerManual => 'تخزين يدوي';

  @override
  String get cachePausedDownload => 'تم إيقاف التنزيل مؤقتًا';

  @override
  String get cacheCanceledDownload => 'تم إلغاء التنزيل';

  @override
  String get aiModeStrict => 'مقيد بالموجود فقط';

  @override
  String get aiModePreferExisting => 'تفضيل الموجود + إضافة بسيطة';

  @override
  String get aiModeFree => 'توليد حر';

  @override
  String get aiModeStrictDesc =>
      'يستخدم فقط الوسوم المحددة مسبقًا في التصنيفات المختارة دون اختراع وسوم جديدة.';

  @override
  String get aiModePreferExistingDesc =>
      'يفضل التصنيفات والوسوم الحالية ويضيف 1–2 وسمًا جديدًا فقط عند النقص الواضح.';

  @override
  String get aiModeFreeDesc =>
      'يولّد AI الوسوم بحرية كاملة من الصورة والعنوان.';

  @override
  String get portraitAutoClear1s => 'ثانية واحدة';

  @override
  String get portraitAutoClear3s => '3 ثوانٍ (افتراضي)';

  @override
  String get portraitAutoClear5s => '5 ثوانٍ';

  @override
  String get portraitAutoClear10s => '10 ثوانٍ';

  @override
  String get portraitAutoClearNever => 'عدم الإخفاء أبدًا';

  @override
  String get favIconHeart => 'قلب ناعم';

  @override
  String get favIconStar => 'نجمة مستديرة';

  @override
  String get favIconBookmark => 'شريط إشارة مرجعية';

  @override
  String get favIconDiamond => 'ألماسة لامعة';

  @override
  String get favIconSparkle => 'بريق متلألئ';

  @override
  String get favIconCustom => 'أيقونة مخصصة';

  @override
  String get favIconHidden => 'إخفاء الأيقونة';

  @override
  String get edgeSpeedTiered => 'شريط عمودي متدرج (موصى به)';

  @override
  String get edgeSpeedCapsule => 'شريط كبسولة عريض';

  @override
  String get edgeSpeedTieredDesc =>
      'يعرض 2x / 1.5x / 1.25x / 1x / 0.75x بوضوح لسهولة التحكم دون نظر';

  @override
  String get edgeSpeedCapsuleDesc =>
      'شريط كبسولة شفاف أقل إشغالًا للشاشة ويختفي تلقائيًا بعد ثانية';

  @override
  String get edgeActionVariableSpeed => 'شريط سرعات متعددة';

  @override
  String get edgeActionFixed2xLock => 'سرعة 2x ثابتة (اسحب للقفل)';

  @override
  String get edgeActionMenu => 'فتح قائمة التشغيل';

  @override
  String get edgeActionDeleteSlide => 'حذف الفيديو الحالي (اسحب للتأكيد)';

  @override
  String get edgeActionFixed2xLockShort => 'سرعة 2x ثابتة';

  @override
  String get edgeActionMenuShort => 'قائمة التشغيل';

  @override
  String get edgeActionDeleteSlideShort => 'اسحب للحذف';

  @override
  String get edgeActionVariableSpeedDesc =>
      'اضغط مطولًا لإظهار شريط 5 سرعات، اسحب للأعلى أو الأسفل ثم أفلت';

  @override
  String get edgeActionFixed2xLockDesc =>
      'اضغط مطولًا لسرعة 2x مؤقتة واسحب لقفل الأسفل للتثبيت، أو أفلت للرجوع';

  @override
  String get edgeActionMenuDesc => 'يفتح قائمة خيارات التشغيل من أي حافة';

  @override
  String get edgeActionDeleteSlideDesc =>
      'اضغط مطولًا لإظهار فقاعة الحذف بجانب إبهامك واسحب داخلها للحذف';

  @override
  String get videoFitContain => 'ملاءمة الشاشة';

  @override
  String get videoFitCover => 'ملء الشاشة';

  @override
  String get videoFitFill => 'تمديد لملء الشاشة';

  @override
  String get libBrowseFolder => 'تسلسل المجلدات';

  @override
  String get libBrowseGrid2 => 'شبكة عمودين';

  @override
  String get libBrowseGrid3 => 'شبكة 3 أعمدة';

  @override
  String get libBrowseList => 'قائمة مفصلة';

  @override
  String get feedSourceAll => 'كل الفيديوهات';

  @override
  String get feedSourceLocalOnly => 'المحلي فقط';

  @override
  String get feedSourceNetworkOnly => 'الشبكة فقط';

  @override
  String get feedSourceCustom => 'مصادر مخصصة';

  @override
  String get feedSourceAllDesc =>
      'خلط الفيديوهات من المكتبة المحلية ومكتبة الشبكة';

  @override
  String get feedSourceLocalOnlyDesc =>
      'عرض فيديوهات الجهاز والمجلدات المحلية فقط';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'عرض فيديوهات SMB / WebDAV / خلاصات الشبكة فقط';

  @override
  String get feedSourceCustomDesc => 'عرض المصادر المحددة يدويًا فقط';

  @override
  String get netThumbAlways => 'استخراج تلقائي دائمًا';

  @override
  String get netThumbCachedOnly => 'عند الحاجة (موصى به)';

  @override
  String get netThumbDisabled => 'تعطيل صور الشبكة';

  @override
  String get netThumbAlwaysDesc =>
      'يستخرج أغلفة الفيديوهات المرئية تلقائيًا أثناء التصفح والتشغيل';

  @override
  String get netThumbCachedOnlyDesc =>
      'لا يسحب بالخلفية؛ يحفظ الغلاف بعد التخزين المؤقت أو التشغيل 3 ثوانٍ';

  @override
  String get netThumbDisabledDesc =>
      'لا يستخرج أغلفة فيديوهات الشبكة ويعرض صورة افتراضية فقط';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (افتراضي)';

  @override
  String get iosDestAsk => 'اسأل عند كل تنزيل';

  @override
  String get iosDestAskDesc => 'اختر مكان الحفظ قبل كل تنزيل';

  @override
  String get iosDestPhotos => 'معرض الصور';

  @override
  String get iosDestPhotosDesc => 'يظهر مباشرة في تطبيق «الصور» على iPhone';

  @override
  String get iosDestFiles => 'تطبيق الملفات · AIxPlayer';

  @override
  String get iosDestFilesDesc => 'يُحفظ في مجلد التطبيق دون إضافته إلى الصور';

  @override
  String get iosDestPrivate => 'مرئي في AIxPlayer فقط';

  @override
  String get iosDestPrivateDesc =>
      'يُحفظ في مجلد خاص بالتطبيق ويُحذف عند إزالته';

  @override
  String get iosDestDialogTitle => 'اختر مكان حفظ التنزيل';

  @override
  String get iosDestRemember => 'تذكّر اختياري';

  @override
  String get dupReasonFingerprint =>
      'الحجم وبصمة البداية والنهاية متطابقان تمامًا';

  @override
  String get dupReasonNameSize => 'اسم الملف وحجمه متطابقان تمامًا';

  @override
  String get dupReasonSimilarTitle =>
      'عنوان موحّد متطابق (قد يكون نسخة أو دقة مختلفة)';

  @override
  String get updateErrRateLimited =>
      'كثرة الطلبات إلى GitHub، يرجى المحاولة لاحقًا';

  @override
  String updateErrHttp(String code) {
    return 'فشل الفحص (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'تعذرت قراءة رقم الإصدار البعيد';

  @override
  String get updateErrTimeout =>
      'انتهت مهلة الاتصال، قد لا يمكن الوصول إلى GitHub';

  @override
  String get updateErrParse => 'فشل تحليل معلومات الإصدار';

  @override
  String get updateErrNetwork => 'خطأ في الشبكة، قد لا يمكن الوصول إلى GitHub';

  @override
  String get updateUnknownVersion => 'إصدار غير معروف';

  @override
  String get updateDlUnsupported =>
      'لا يدعم هذا النظام تنزيل وتثبيت APK داخل التطبيق';

  @override
  String get updateDlUnsupportedWeb => 'منصة Web لا تدعم تنزيل وتثبيت APK';

  @override
  String updateDlFailedHttp(String code) {
    return 'فشل التنزيل (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'الملف الذي تم تنزيله فارغ';

  @override
  String get updateDlCanceled => 'تم إلغاء التنزيل';

  @override
  String get privacyBiometricReason =>
      'يرجى التحقق بالبصمة أو الوجه لفتح AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer مقفل';

  @override
  String get privacyLockSubtitle =>
      'أدخل رمز PIN أو استخدم التحقق الحيوي للفتح';

  @override
  String get privacyPinHint => 'أدخل رمز PIN';

  @override
  String get privacyPinWrong => 'رمز PIN غير صحيح، أعد المحاولة';

  @override
  String get privacyUnlockBtn => 'فتح';

  @override
  String get privacyBiometricBtn => 'فتح بالبصمة / الوجه';

  @override
  String get privacyVaultUnavailableWeb =>
      'وضع معاينة Web لا يدعم إخفاء المجلدات';

  @override
  String get defaultLocalSourceName => 'مكتبة الجهاز (افتراضي)';

  @override
  String get defaultBrowserDownloadTag => 'تنزيل المتصفح';

  @override
  String get folderHideInvalidPath => 'مسار المجلد غير صالح';

  @override
  String get folderHideWebUnsupported =>
      'وضع معاينة Web لا يدعم تعديل ظهور معرض النظام';

  @override
  String get folderHideSimulated => 'تم التمييز كمخفي (محاكاة على غير الهواتف)';

  @override
  String get folderUnhideDone => 'تم إلغاء الإخفاء';

  @override
  String get folderHideCleared => 'تم مسح حالة الإخفاء';

  @override
  String get folderHideNoNativeResult => 'لم تُرجع القناة الأصلية نتيجة';

  @override
  String get folderHideIosHint =>
      'لا يدعم iOS إخفاء ألبوم الصور عبر .nomedia؛ فعّل قفل التطبيق (Face ID) من الإعدادات';

  @override
  String get folderHideRecorded => 'تم تسجيل المجلد المخفي';

  @override
  String get folderUnhideRecorded => 'تم إلغاء تسجيل المجلد المخفي';

  @override
  String get folderHideFailed => 'تعذر تعديل حالة إخفاء المجلد';

  @override
  String llmTestConnected(String code) {
    return 'تم الاتصال بنجاح (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'أرجع الخادم رمز حالة غير طبيعي: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'فشل الاتصال: $error';
  }

  @override
  String get errNetworkOpenStream => 'تعذر فتح بث الفيديو عبر الشبكة';

  @override
  String get errNetworkEmptyStream => 'بث فيديو فارغ';

  @override
  String errSmbConnectFailed(String detail) {
    return 'فشل اتصال SMB: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'فشلت مصادقة SMB، تحقق من اسم المستخدم وكلمة المرور';

  @override
  String get errSmbShareNotFound => 'لم يتم العثور على مجلد مشاركة SMB المحدد';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'فشل اتصال WebDAV: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'فشلت مصادقة WebDAV، تحقق من البيانات أو الرمز';

  @override
  String get errWebdavNotFound => 'مسار WebDAV غير موجود (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'فشل اتصال NFS: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'فشل تحميل NFS، تحقق من مسار التصدير والصلاحيات';

  @override
  String get errSourceTimeout =>
      'انتهت مهلة الاتصال، تحقق من الشبكة أو عنوان الخادم';

  @override
  String errGenericFailed(String detail) {
    return 'فشلت العملية: $detail';
  }

  @override
  String get brwSiteBingSearch => 'بحث Bing';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'تمت إزالة الإشارة المرجعية';

  @override
  String get brwBookmarkAdded => 'تمت الإضافة إلى الإشارات المرجعية';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'تمت الإضافة إلى مجلد «$folder»';
  }

  @override
  String get brwSniffedTag => 'ملتقط من المتصفح';

  @override
  String get brwSniffedSourceName => 'موارد المتصفح الملتقطة';

  @override
  String get brwSavedToNetworkLib => 'تم الحفظ في «المكتبة ← الشبكة»';

  @override
  String get brwDailyLimitTitle => 'اكتمل حد التنزيل اليومي';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'تسمح النسخة المجانية بـ $limit تنزيلات يوميًا (المستخدم اليوم $usedToday/$limit)، ويتجدد الساعة 0:00. التشغيل المباشر والحفظ في مكتبة الشبكة بلا حد؛ رقِّ إلى Pro لتنزيلات غير محدودة.';
  }

  @override
  String get brwViewProBenefits => 'عرض مزايا Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'بدأ التنزيل إلى $target…';
  }

  @override
  String get brwViewProgress => 'عرض التقدم';

  @override
  String brwDownloadedTo(String target) {
    return 'تم التنزيل إلى $target';
  }

  @override
  String get brwPlayNow => 'تشغيل الآن';

  @override
  String brwDownloadInterrupted(String error) {
    return 'توقف التنزيل (يمكن الاستكمال من صفحة المهام): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle =>
      'تصدير ملف إشارات Chrome المرجعية';

  @override
  String get brwBookmarksExported =>
      'تم تصدير الإشارات (متوافق مع Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml => 'تم نسخ HTML لإشارات Chrome إلى الحافظة';

  @override
  String get brwImportBookmarksDialogTitle =>
      'استيراد ملف HTML لإشارات Chrome / Edge';

  @override
  String get brwImportNoValidBookmarks =>
      'لم يتم العثور على إشارات صالحة في الملف';

  @override
  String brwBookmarksImportedCount(String count) {
    return 'تم استيراد $count إشارة جديدة';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'الإشارات المرجعية ($count)';
  }

  @override
  String get brwImportBtn => 'استيراد';

  @override
  String get brwExportChromeBtn => 'تصدير Chrome';

  @override
  String brwAllCount(String count) {
    return 'الكل ($count)';
  }

  @override
  String get brwUngrouped => 'غير مصنف';

  @override
  String get brwBookmarksEmpty =>
      'لا توجد إشارات بعد؛ اضغط النجمة في شريط العنوان للحفظ';

  @override
  String get brwBookmarkFolderEmpty => 'لا توجد إشارات في هذا المجلد';

  @override
  String get brwMoveFolderTooltip => 'نقل إلى مجلد';

  @override
  String brwHistorySheetTitle(String count) {
    return 'سجل التصفح ($count)';
  }

  @override
  String get brwClearAll => 'مسح الكل';

  @override
  String get brwHistoryEmpty => 'لا يوجد سجل تصفح';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] فشل تشغيل Eruda: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'افتح صفحة ويب أولًا قبل تشغيل السكربت';

  @override
  String brwScriptRanOnPage(String name) {
    return 'تم تشغيل «$name» على الصفحة الحالية';
  }

  @override
  String get brwHome => 'الرئيسية';

  @override
  String get brwHomeSearchHint => 'ابحث أو أدخل عنوان URL';

  @override
  String get brwGoTooltip => 'انتقال';

  @override
  String get brwFrequentSites => 'المواقع المتكررة';

  @override
  String get brwMyBookmarks => 'إشاراتي المرجعية';

  @override
  String get brwManageExport => 'إدارة / تصدير';

  @override
  String get brwNavBack => 'رجوع';

  @override
  String get brwNavForward => 'تقدم';

  @override
  String get brwStopLoading => 'إيقاف التحميل';

  @override
  String get brwMenuTooltip => 'قائمة المتصفح';

  @override
  String get brwMenuBookmarks => 'الإشارات';

  @override
  String get brwMenuHistory => 'السجل';

  @override
  String get brwMenuDownloads => 'التنزيلات';

  @override
  String get brwMenuUserscripts => 'سكربتات Via';

  @override
  String get brwAdblockOn => 'حجب الإعلانات: يعمل';

  @override
  String get brwAdblockOff => 'حجب الإعلانات: متوقف';

  @override
  String get brwAddBookmark => 'إضافة إشارة';

  @override
  String get brwReloadPage => 'إعادة تحميل';

  @override
  String get brwBackToHome => 'العودة للرئيسية';

  @override
  String get brwAddressBarHint => 'أدخل رابطًا أو كلمات بحث';

  @override
  String get brwUnbookmarkTooltip => 'إزالة الإشارة';

  @override
  String get brwBookmarkTooltip => 'إضافة إشارة';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'جارٍ التنزيل ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'جارٍ التنزيل ($count): $title · $size';
  }

  @override
  String get brwView => 'عرض';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'فشل تحميل الصفحة: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'العودة للرئيسية';

  @override
  String brwFoundVideosCount(String count) {
    return 'تم العثور على $count فيديو';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return 'تم التقاط $count فيديو';
  }

  @override
  String get brwProbingDurationSize => 'جارٍ فحص المدة والحجم…';

  @override
  String get brwNoSniffedVideos =>
      'لم يتم التقاط أي فيديوهات قابلة للتنزيل بعد';

  @override
  String get brwRenameFileTooltip => 'تعديل اسم الملف';

  @override
  String get brwProbing => 'جارٍ الفحص…';

  @override
  String brwVariantHighest(String label) {
    return '$label (أعلى جودة)';
  }

  @override
  String get brwPlay => 'تشغيل';

  @override
  String get brwDownload => 'تنزيل';

  @override
  String get brwCustomFileNameTitle => 'تخصيص اسم الملف';

  @override
  String get brwDownloadFileNameLabel => 'اسم ملف التنزيل (دون الامتداد)';

  @override
  String get brwSelectedFileEmpty => 'الملف المحدد فارغ';

  @override
  String brwScriptImported(String name) {
    return 'تم استيراد السكربت: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'فشل الاستيراد: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'إدارة سكربتات Via / المستخدم ($count)';
  }

  @override
  String get brwErudaTitle => 'مصحح الصفحة (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'يُحمّل عند الحاجة من CDN دون زيادة الحجم، يعرض زرًا عائمًا للتصحيح';

  @override
  String get brwRun => 'تشغيل';

  @override
  String get brwPasteUserscriptLabel =>
      'الصق سكربت JS (يدعم // ==UserScript==)';

  @override
  String get brwImportFile => 'استيراد ملف';

  @override
  String get brwAddScript => 'إضافة سكربت';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'سجلات وحدة التحكم ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'لا توجد سجلات بعد (تظهر هنا مخرجات console وأخطاء السكربت)';

  @override
  String get brwEditScriptTitle => 'تعديل السكربت';

  @override
  String get brwScriptNameLabel => 'اسم السكربت';

  @override
  String get brwScriptMatchesLabel =>
      'قواعد المطابقة (مفصولة بفاصلة مثل *://*/*)';

  @override
  String get brwScriptCodeLabel => 'شيفرة JS';

  @override
  String get brwNameLabel => 'الاسم';

  @override
  String get brwFolderInputLabel =>
      'المجلد (اتركه فارغًا لغير مصنف أو أدخل اسمًا جديدًا)';

  @override
  String get brwMoveBookmarkFolderTitle => 'نقل الإشارة إلى مجلد';

  @override
  String get brwFolderNameInputLabel => 'اسم المجلد (اتركه فارغًا لغير مصنف)';

  @override
  String get brwOpenWindowTitle => 'فتح نافذة';

  @override
  String get brwCloseWindowTooltip => 'إغلاق النافذة';

  @override
  String get feedModeSequential => 'تشغيل متسلسل';

  @override
  String get feedModeListLoop => 'تكرار القائمة';

  @override
  String get feedModeSingleLoop => 'تكرار الفيديو';

  @override
  String get feedModeShuffleNoRepeat => 'عشوائي دون تكرار';

  @override
  String get feedModeSmartRecommend => 'توصيات ذكية';

  @override
  String get feedModeUnwatchedRecommend => 'غير مشاهد مقترح';

  @override
  String get feedDefaultLocalSourceName => 'مكتبة الجهاز (افتراضي)';

  @override
  String get feedAiNotConfiguredTitle => 'AI غير مُعدّ بعد';

  @override
  String get feedAiNotConfiguredContent =>
      'لم يتم إعداد AI بعد، يرجى الانتقال إلى الإعدادات أولًا';

  @override
  String get feedAiGoToSettingsBtn => 'الإعداد';

  @override
  String get feedIntroTitle => 'تلميحات المشاهدة';

  @override
  String get feedIntroContent =>
      '· اضغط مطولًا على الشاشة في أي وقت لضبط «مصدر المحتوى» (حتى مجلدات محددة محليًا أو على NAS)، والسرعة، والتفاصيل، والسطوع، وتعزيز الصوت 200%.\n· اضغط مطولًا للتسريع واسحب لقفل الأسفل لتثبيت السرعة أو فكها.';

  @override
  String get feedIntroDontShowAgain => 'عدم الإظهار مجددًا';

  @override
  String get feedIntroConfirm => 'تأكيد';

  @override
  String get feedLocalCacheDeleted => 'تم حذف التخزين المؤقت المحلي';

  @override
  String get feedLocalCacheStarted => 'بدأ التخزين المؤقت المحلي في الخلفية';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'تم تنزيل هذا الفيديو محليًا بشكل دائم';

  @override
  String get feedPromotingCacheToDownload =>
      'جارٍ تحويل التخزين المؤقت إلى تنزيل دائم…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'تم الحفظ الدائم في $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'فشل التحويل، أعد المحاولة';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'بدأ التنزيل الدائم إلى $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'تم الاستئناف من $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'توصيات AI الذكية';

  @override
  String get feedProSmartRecommendDesc =>
      'توصيات AI متاحة في نسخة Pro. يظل التشغيل المتسلسل والتكرار والعشوائي دون تكرار مجانيًا.';

  @override
  String get feedProAiEnrichTitle => 'تحليل AI والوسم التلقائي';

  @override
  String get feedProAiEnrichDesc =>
      'تحليل إطارات الفيديو بـ AI والوسم التلقائي متاح في Pro. تظل الوسوم اليدوية وقراءة .nfo مجانية.';

  @override
  String get feedCastSystemHint =>
      'افتح «البث اللاسلكي / عكس الشاشة» من إعدادات النظام للبث';

  @override
  String get feedAiEnriching => 'جارٍ التحليل وتوليد الوسوم…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return 'اكتمل $source: تم توليد $count وسم';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'فشل التحليل/الجلب: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'تأكيد الحذف النهائي؟';

  @override
  String feedDeletePermanentContent(String title) {
    return 'سيتم حذف «$title» نهائيًا. لا ينتقل الحذف عن بُعد على SMB إلى سلة المحذوفات ولا يمكن التراجع.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'حذف نهائي';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'الملف غير موجود، تم تنظيف السجل المتبقي: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'فشل الحذف: الملف غير موجود أو لا توجد صلاحية';

  @override
  String feedDeletePermanentDone(String title) {
    return 'تم الحذف نهائيًا: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'فشل الحذف: $error';
  }

  @override
  String get feedTrashCanceled => 'تم إلغاء التنظيف ولم يُنقل الفيديو';

  @override
  String feedTrashFailed(String error) {
    return 'فشل التنظيف: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'تم النقل إلى سلة التنظيف: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'فشل التراجع: $error';
  }

  @override
  String get feedUnfavoritedToast => 'تمت الإزالة من المفضلة';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'الشبكة بطيئة · يوصى بـ $speed أو التخزين المؤقت بالضغط المطوّل';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'الشبكة بطيئة · بدّل لشبكة أثبت أو اضغط مطولًا للتخزين المؤقت';

  @override
  String get feedVideoLoadFailed => 'فشل تحميل الفيديو';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'فشل تحميل الفيديو: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'تعذر تشغيل فيديو الشبكة حاليًا، تحقق من الشبكة أو الخادم وأعد المحاولة';

  @override
  String get feedReloadVideo => 'إعادة التحميل';

  @override
  String get feedUnlockScreenTooltip => 'إلغاء قفل الشاشة';

  @override
  String get feedLockScreenTooltip => 'قفل الشاشة';

  @override
  String get feedSpeedLabel => 'السرعة';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'توصية AI · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'لا توجد فيديوهات قابلة للتشغيل';

  @override
  String get feedSourceSummaryAll => 'كل الفيديوهات (محلي + شبكة)';

  @override
  String get feedSourceSummaryCustomEmpty => 'مخصص (لم يُحدَّد شيء)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'مخصص ($sources مصدر · $folders مجلد)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'مخصص (محدد $count مصدر)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'مخصص: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'مخصص: $names وغيرها ($count مصادر)';
  }

  @override
  String get feedSourceListSeparator => '، ';

  @override
  String get feedFolderRootName => '(المجلد الجذري)';

  @override
  String get feedSourceSheetTitle => 'مصدر محتوى المشاهدة';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'اختر المصادر والمجلدات ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'إلغاء الكل';

  @override
  String get feedSourceNoConfigured =>
      'لا توجد مصادر مُعدة بعد، انتقل إلى «المكتبة» لفحص الجهاز أو إضافة مصدر شبكة.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · كل المجلدات';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · محدد بـ $count مجلد';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'طي المجلدات';

  @override
  String get feedSourceExpandFoldersTooltip => 'تحديد متعدد للمجلدات الشجرية';

  @override
  String get feedSourceCollapseAll => 'طي الكل';

  @override
  String get feedSourceExpandAll => 'توسيع الكل';

  @override
  String get feedSourceRestoreAllFolders => 'استعادة كل المجلدات';

  @override
  String get feedOptFavoriteTapToCancel => 'اضغط للإزالة';

  @override
  String get feedOptNotFavorited => 'غير مفضل';

  @override
  String get feedOptAiEnrichTitle => 'تحليل AI / جلب الوسوم';

  @override
  String get feedOptCachedDeleteTitle => 'مخزّن محليًا · حذف النسخة المؤقتة';

  @override
  String get feedOptCacheToLocalTitle => 'تخزين مؤقت محليًا';

  @override
  String get feedOptCachedBadge => 'مخزّن';

  @override
  String get feedOptTempCleanableBadge => 'مؤقت قابل للتنظيف';

  @override
  String get feedOptDownloadedTitle => 'منزّل دائمًا في المعرض';

  @override
  String get feedOptDownloadingTitle => 'جارٍ التنزيل الدائم إلى المعرض…';

  @override
  String get feedOptPromoteCacheTitle => 'تحويل التخزين المؤقت لتنزيل دائم';

  @override
  String get feedOptDownloadPermanentTitle => 'تنزيل إلى المعرض (حفظ دائم)';

  @override
  String get feedOptDownloadedBadge => 'منزّل';

  @override
  String get feedOptDownloadingBadge => 'جارٍ التنزيل';

  @override
  String get feedOptQuickPromoteBadge => 'تحويل فوري';

  @override
  String get feedOptExemptCleanBadge => 'محمي من التنظيف';

  @override
  String get feedOptVideoDetailsTitle => 'تفاصيل الفيديو';

  @override
  String get feedOptVideoDetailsTrailing => 'الترميز / الدقة / معدل البت';

  @override
  String get feedOptBrightnessTitle => 'السطوع';

  @override
  String get feedOptResetDefault => 'افتراضي';

  @override
  String get feedOptVolumeTitle => 'مستوى الصوت';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (تعزيز)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'تعزيز $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'نسبة العرض';

  @override
  String get feedOptVideoZoomTitle => 'تكبير الشاشة';

  @override
  String get feedOptPlaybackOrderTitle => 'ترتيب التشغيل';

  @override
  String get feedOptCastTitle => 'البث';

  @override
  String get feedOptCastTrailing => 'إعدادات البث اللاسلكي';

  @override
  String get feedOptAudioOnlyTitle => 'وضع الاستماع';

  @override
  String get feedOptAudioOnlyOnTrailing => 'مفعّل (اضغط للإيقاف)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'استماع في الخلفية وتوفير البطارية';

  @override
  String get feedOptClearScreenTitle => 'شاشة صافية';

  @override
  String get feedOptRotateScreenTitle => 'تدوير الشاشة';

  @override
  String get feedOptClearScreenOffTrailing => 'إخفاء الأزرار والنصوص';

  @override
  String get feedDetailsSourceLocal => 'مكتبة محلية';

  @override
  String get feedDetailsSourceSmb => 'مشاركة SMB محلية';

  @override
  String get feedDetailsSourceWebdav => 'مكتبة WebDAV بعيدة';

  @override
  String get feedDetailsSourceNfs => 'مشاركة NFS محلية';

  @override
  String get feedDetailsSourceRemoteFeed => 'اشتراك شبكة / بث ملتقط';

  @override
  String get feedDetailsSourceScript => 'مصدر إضافة';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'الفيديو $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'الصوت $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'العنوان';

  @override
  String get feedDetailsFieldContainer => 'الصيغة';

  @override
  String get feedDetailsFieldVideoCodec => 'ترميز الفيديو';

  @override
  String get feedDetailsFieldAudioCodec => 'ترميز الصوت';

  @override
  String get feedDetailsFieldResolution => 'الدقة';

  @override
  String get feedDetailsFieldFps => 'الإطارات/ث';

  @override
  String get feedDetailsFieldBitrate => 'معدل البت';

  @override
  String get feedDetailsFieldDuration => 'المدة';

  @override
  String get feedDetailsFieldSize => 'حجم الملف';

  @override
  String get feedDetailsFieldSource => 'المصدر';

  @override
  String get feedDetailsFieldPath => 'المسار / الرابط';

  @override
  String get feedSpeedPickerTitle => 'سرعة التشغيل';

  @override
  String get feedSpeedNormal1x => '1.0x عادي';

  @override
  String get feedZoomRestoredToast => 'استعادة الحجم';

  @override
  String feedZoomPercentToast(String pct) {
    return 'التكبير $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'تمت العودة لسرعة 1x';

  @override
  String get feedSpeedLocked2xToast => 'تم قفل السرعة عند 2x';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'تم التبديل إلى $speed';
  }

  @override
  String get feedZoomResetButton => 'إعادة ضبط';

  @override
  String get feedDeleteReleaseConfirm => 'أفلت للحذف';

  @override
  String get feedDeleteSlideInHint => 'اسحب هنا للحذف';

  @override
  String get feedSpeedReleaseRestore1x => 'أفلت للعودة لـ 1x';

  @override
  String get feedSpeedReleaseLock2x => 'أفلت لقفل 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'اسحب للأسفل لقفل 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'اسحب لاختيار السرعة · أفلت لتطبيق $speed';
  }

  @override
  String get setFavIconTitle => 'نمط أيقونة المفضلة';

  @override
  String get setFavIconBuiltinSection => 'أيقونات مدمجة ناعمة';

  @override
  String get setFavIconCustomSection => 'أيقونة مخصصة مستوردة';

  @override
  String get setFavIconCustomFeatureName => 'أيقونة مفضلة مخصصة';

  @override
  String get setFavIconCustomProDesc =>
      'استيراد صورة محلية كأيقونة مفضلة متاح في Pro. الأيقونات المدمجة مجانية تمامًا.';

  @override
  String get setFavIconWebUnsupported =>
      'معاينة Web لا تدعم استيراد الصور المحلية';

  @override
  String get setFavIconPickerTitle => 'اختر أيقونة مفضلة مخصصة';

  @override
  String get setFavIconImportedSnack =>
      'تم استيراد أيقونة المفضلة المخصصة وتطبيقها';

  @override
  String get setFavIconImportRowTitle => 'استيراد من المعرض (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'تم استيراد أيقونة، اضغط لإعادة الاختيار';

  @override
  String get setFavIconImportEmptySub => 'يوصى بأيقونة PNG بخلفية شفافة';

  @override
  String get setFavIconClearRestore =>
      'مسح الأيقونة المخصصة واستعادة الافتراضي';

  @override
  String get setFavIconDisplayModeSection => 'وضع العرض';

  @override
  String get setFavIconHiddenSub =>
      'يخفي أيقونة المفضلة من شاشة التشغيل مع بقائها في قائمة الضغط المطوّل وعند النقر المزدوج';

  @override
  String get setGestureTitle => 'إعدادات الإيماءات';

  @override
  String get setGesturePortraitSection => 'الوضع العمودي';

  @override
  String get setGestureLandscapeSection => 'ملء الشاشة الأفقي';

  @override
  String get setGestureVerticalSection => 'السحب العمودي (يسار 1/4 · يمين 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'سحب اليسار لضبط السطوع';

  @override
  String get setGestureLeftBrightnessSub =>
      'اسحب أعلى/أسفل في الربع الأيسر (5%~100%)';

  @override
  String get setGestureRightVolumeTitle => 'سحب اليمين لضبط الصوت';

  @override
  String get setGestureRightVolumeSub =>
      'اسحب أعلى/أسفل في الربع الأيمن (0%~200%)';

  @override
  String get setGestureEdgeSection =>
      'الضغط المطوّل على الحواف (الوضع الكلاسيكي)';

  @override
  String get setGestureLeftEdgeTitle => 'ضغط مطوّل على الحافة اليسرى';

  @override
  String get setGestureLeftEdgeSheetTitle => 'وظيفة الحافة اليسرى';

  @override
  String get setGestureRightEdgeTitle => 'ضغط مطوّل على الحافة اليمنى';

  @override
  String get setGestureRightEdgeSheetTitle => 'وظيفة الحافة اليمنى';

  @override
  String get setGestureQuickBothVariable => 'متعدد السرعات للجانبين';

  @override
  String get setGestureQuickBothFixed2x => 'سرعة 2x للجانبين';

  @override
  String get setGestureSpeedBarSection => 'نمط شريط السرعة الجانبي';

  @override
  String get setGestureClassicTitle => 'إيماءات كلاسيكية';

  @override
  String get setGestureClassicSub =>
      'نقرة إيقاف/تشغيل · نقرتان مفضلة · مطوّل قائمة التشغيل';

  @override
  String get setGestureDouyinTitle => 'وضع Douyin المميز';

  @override
  String get setGestureDouyinSub =>
      'نقرة إظهار/إخفاء الشريط · نقرتان إيقاف/تشغيل · مطوّل تسريع';

  @override
  String get setVideoFitTitle => 'نسبة العرض والملء';

  @override
  String get setVideoFitLandscapeSection =>
      'الوضع الأفقي (موصى به: ملء الشاشة)';

  @override
  String get setVideoFitPortraitSection =>
      'الوضع العمودي (موصى به: ملاءمة الشاشة)';

  @override
  String get setVideoFitContainTitle => 'ملاءمة الشاشة (النسبة الأصلية)';

  @override
  String get setVideoFitContainSub =>
      'يحفظ المحتوى كاملًا وقد يظهر شريط أسود عند اختلاف النسبة';

  @override
  String get setVideoFitCoverTitle => 'ملء الشاشة (قص متناسب)';

  @override
  String get setVideoFitCoverSub =>
      'يملأ الشاشة بالتناسب دون حواف سوداء مع قص طفيف';

  @override
  String get setVideoFitFillTitle => 'تمديد لملء الشاشة';

  @override
  String get setVideoFitFillSub =>
      'يملأ الشاشة دون قص وقد يحدث تشوه طفيف عند اختلاف النسبة';

  @override
  String get setNetFeedTitle => 'إعدادات اشتراكات الشبكة وWebDAV';

  @override
  String get setNetFeedSavedSnack => 'تم حفظ إعدادات اشتراكات الشبكة وWebDAV';

  @override
  String get setNetFeedIntro =>
      'اضبط الرؤوس الافتراضية وسياسة التحديث لاشتراكات M3U/JSON والبث البعيد. يمكن لكل مصدر تجاوزها.';

  @override
  String get setNetFeedUaLabel => 'User-Agent الافتراضي (اختياري)';

  @override
  String get setNetFeedRefererLabel => 'Referer الافتراضي (اختياري)';

  @override
  String get setNetFeedRefreshTitle => 'فترة التحديث التلقائي للاشتراك';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'فحص التحديثات كل $hours ساعة';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours ساعة';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days يوم';
  }

  @override
  String get setNetCacheTitle => 'إعدادات التخزين المؤقت للشبكة';

  @override
  String get setNetCacheThumbClearedSnack => 'تم مسح ذاكرة أغلفة الفيديو';

  @override
  String get setNetCacheClearedSnack => 'تم مسح ذاكرة فيديو الشبكة';

  @override
  String get setNetCacheStrategySheetTitle => 'سياسة تخزين فيديو الشبكة';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'سياسة استخراج أغلفة الشبكة';

  @override
  String get setNetCacheRetentionSheetTitle => 'مدة الاحتفاظ بالتخزين المؤقت';

  @override
  String get setNetCacheThumbCapSheetTitle => 'الحد الأقصى لذاكرة الأغلفة';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'تم تحديث مجلدات المعاينة؛ أعد فحص مكتبة الشبكة للتطبيق';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'الحد الأقصى لذاكرة فيديو الشبكة';

  @override
  String get setNetCacheIosLocTitle => 'مكان حفظ تنزيلات iOS';

  @override
  String get setNetCacheStorageSection => 'المساحة المستخدمة والتنظيف';

  @override
  String get setNetCacheUsageTitle => 'مساحة فيديو الشبكة المؤقتة';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return 'المستخدم $size ($count فيديو) · الحد $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'مهام التخزين والتقدم';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count قيد التنفيذ';
  }

  @override
  String get setNetCacheTasksViewList => 'عرض القائمة';

  @override
  String get setNetCachePolicySection => 'سياسة التخزين التلقائي والاحتفاظ';

  @override
  String get setNetCacheStrategyTitle => 'سياسة بدء التخزين';

  @override
  String get setNetCacheRetentionTitle => 'مدة الاحتفاظ';

  @override
  String get setNetCacheMaxSizeTitle => 'حد السعة';

  @override
  String get setNetCacheThumbPolicyTitle => 'استخراج أغلفة الشبكة';

  @override
  String get setNetCacheSidecarTitle => 'أولوية صور المعاينة الجاهزة من NAS';

  @override
  String get setNetCacheSidecarSub =>
      'يطابق الصور بنفس الاسم في نفس المجلد ومجلدات المعاينة تلقائيًا';

  @override
  String get setNetCacheRemoteFolderTitle => 'أسماء مجلدات صور المعاينة';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'المستخدم حاليًا $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'افصل الأسماء بفواصل. يبحث التطبيق عن صور JPG/PNG/WebP بنفس الاسم في المجلد نفسه وهذه المجلدات الفرعية.';

  @override
  String get setNetCacheRestoreDefault => 'استعادة الافتراضي';

  @override
  String get setPlaybackTitle => 'إعدادات التشغيل والعرض';

  @override
  String get setPlaybackImmersiveSection => 'ملء الشاشة الغامر';

  @override
  String get setPlaybackImmersiveTitle => 'وضع غامر (إخفاء شريط الحالة)';

  @override
  String get setPlaybackImmersiveSub =>
      'يخفي شريط الحالة أثناء التشغيل في المشاهدة والمكتبة والمتصفح؛ اسحب من الأعلى لإظهاره مؤقتًا';

  @override
  String get setPlaybackAutoClearSection =>
      'إخفاء تلقائي عمودي (الوضع الكلاسيكي)';

  @override
  String get setPlaybackAutoClearDesc =>
      'يخفي الأزرار والشريط السفلي تلقائيًا بعد فترة خمول، والمس الشاشة لإظهارها.';

  @override
  String get setPlaybackAutoClearCustomChip => 'إخفاء مؤقّت';

  @override
  String get setPlaybackAutoClearDelayLabel => 'تأخير الإخفاء التلقائي';

  @override
  String get setPlaybackAutoClearDelayHint => 'مثال: 3';

  @override
  String get setPlaybackSecondsSuffix => 'ثانية';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'النطاق 1 ~ 600 ثانية (افتراضي 3 ثوانٍ)';

  @override
  String get setPlaybackHideBottomBarTitle =>
      'إخفاء شريط التبويب أثناء المشاهدة';

  @override
  String get setPlaybackHideBottomBarSub =>
      'يخفي التبويبات الأربعة فور دخول صفحة المشاهدة دون وميض';

  @override
  String get setPlaybackBottomBarWakeLabel => 'طريقة إظهار الشريط السفلي';

  @override
  String get setPlaybackWakeBackOnly => 'زر الرجوع فقط';

  @override
  String get setPlaybackWakeTapOrBack => 'لمس الشاشة / زر الرجوع';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'النقر للتشغيل لا يُظهر الشريط؛ يظهر فقط عند الضغط على زر الرجوع.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'يظهر الشريط عند النقر لإظهار العناصر أو الضغط على زر الرجوع.';

  @override
  String get setPlaybackAutoResumeSection => 'الاستئناف التلقائي (حفظ التقدم)';

  @override
  String get setPlaybackAutoResumeTitle => 'تفعيل الاستئناف التلقائي';

  @override
  String get setPlaybackAutoResumeSub =>
      'الانتقال تلقائيًا إلى آخر موضع عند إعادة فتح الفيديو';

  @override
  String get setPlaybackResumeMinLabel => 'الحد الأدنى لمدة الاستئناف';

  @override
  String get setPlaybackMinutesSuffix => 'دقيقة';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 يعني بلا حد (افتراضي ≥ 3 دقائق لتجنب المقاطع القصيرة)';

  @override
  String get setPlaybackResumeToastTitle => 'تنبيه جانبي عند الاستئناف';

  @override
  String get setPlaybackResumeToastSub =>
      'يعرض تنبيهًا موجزًا «تم الاستئناف من XX:XX» أسفل الشاشة';

  @override
  String get setPlaybackResumeSafeRule =>
      'قاعدة الأمان: يعمل فقط عند تشغيل ≥ 10 ثوانٍ وتبقي ≥ 15 ثانية (أقل من 95%).';

  @override
  String get setPlaybackInfoSection => 'مؤشرات الشاشة';

  @override
  String get setPlaybackResBadgeTitle => 'عرض الدقة عند البدء';

  @override
  String get setPlaybackResBadgeSub =>
      'يعرض الدقة (مثل 1920 x 1080) أعلى الشاشة لمدة 3 ثوانٍ عند البدء أو التبديل';

  @override
  String get setPlaybackZoomResetTitle => 'عرض زر إعادة ضبط التكبير';

  @override
  String get setPlaybackZoomResetSub =>
      'يعرض زر «إعادة ضبط» بعد التكبير بإصبعين؛ يمكنك دائمًا النقر بإصبعين للإعادة';

  @override
  String get setPlaybackVisualSection => 'الشاشة والأيقونات';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'عمودي $portrait · أفقي $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack => 'تم نسخ رابط التنزيل، افتحه في المتصفح';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'إصدار جديد متاح $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'الإصدار الحالي: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'صدر تحديث جديد. التثبيت المباشر يحتفظ ببيانات المكتبة والوسوم والإشارات.';

  @override
  String get setUpdateIgnoreBtn => 'تجاهل هذا الإصدار';

  @override
  String get setUpdateLaterBtn => 'لاحقًا';

  @override
  String get setUpdateNowBtn => 'تحديث الآن';

  @override
  String get setUpdateCheckFailedTitle => 'فشل فحص التحديثات';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nيمكنك المحاولة لاحقًا أو فتح صفحة التنزيل البديلة / GitHub Releases، أو الحصول عليه من مجموعة QQ.';
  }

  @override
  String get setUpdateGithubDlBtn => 'تنزيل من GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'صفحة تنزيل بديلة';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'تعذر تشغيل مثبّت النظام تلقائيًا، نزّل وثبّت عبر المتصفح.';

  @override
  String get setUpdateDownloadingPct => 'جارٍ التنزيل…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'جارٍ تنزيل $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'يتطلب إذن التثبيت';

  @override
  String get setUpdateDlFailedTitle => 'فشل تنزيل التحديث';

  @override
  String get setUpdateNeedsPermBody =>
      'اكتمل تنزيل الحزمة.\n\nفعّل «السماح لـ AIxPlayer بتثبيت التطبيقات المجهولة» في إعدادات النظام ثم اضغط «إعادة المحاولة».';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nيمكنك فتح صفحة التنزيل عبر المتصفح بدلًا من ذلك.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'خطأ في الشبكة';

  @override
  String get setUpdateRetryInstallBtn => 'إعادة التثبيت';

  @override
  String get setStatsTitle => 'تفضيلات وإحصائيات المشاهدة';

  @override
  String get setStatsPeriodDay => 'يوم';

  @override
  String get setStatsPeriodWeek => 'أسبوع';

  @override
  String get setStatsPeriodMonth => 'شهر';

  @override
  String get setStatsPeriodYear => 'سنة';

  @override
  String get setStatsPeriodCustom => 'مخصص';

  @override
  String get setStatsWindowAll => 'كامل السجل';

  @override
  String setStatsWindowYear(String year) {
    return 'سنة $year';
  }

  @override
  String get setStatsWindowCustom => 'فترة مخصصة';

  @override
  String get setStatsAdvFilterTitle => 'تصفية زمنية متقدمة';

  @override
  String get setStatsQuickRanges => 'نطاقات سريعة';

  @override
  String get setStatsYesterday => 'أمس';

  @override
  String get setStatsLast7Days => 'آخر 7 أيام';

  @override
  String get setStatsLast30Days => 'آخر 30 يومًا';

  @override
  String get setStatsLastMonth => 'الشهر الماضي';

  @override
  String get setStatsLastYear => 'السنة الماضية';

  @override
  String get setStatsDatePickerHelp => 'اختر أي أيام / أسابيع / أشهر';

  @override
  String get setStatsCustomRangeBtn => 'نطاق تاريخ مخصص';

  @override
  String get setStatsDurZeroMin => '0 دقيقة';

  @override
  String setStatsDurMin(String mins) {
    return '$mins دقيقة';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours ساعة';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours س $mins د';
  }

  @override
  String get setStatsAdvFilterTooltip => 'تصفية متقدمة (نطاق مخصص)';

  @override
  String get setStatsPeriodHint =>
      'تُصنّف حسب آخر مشاهدة · اضغط التاريخ للتصفية المتقدمة';

  @override
  String get setStatsHeroAllLabel => 'إجمالي وقت المشاهدة التقديري';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'وقت المشاهدة التقديري ($period)';
  }

  @override
  String get setStatsMetricPlays => 'إجمالي التشغيل';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count مرة';
  }

  @override
  String get setStatsMetricCompletion => 'متوسط الإكمال';

  @override
  String get setStatsMetricFavRatio => 'نسبة المفضلة';

  @override
  String get setStatsRankTitle => 'ترتيب الفيديوهات (اضغط للتشغيل)';

  @override
  String get setStatsRankRewatched => 'الأكثر إعادةً';

  @override
  String get setStatsRankLongest => 'الأطول وقتًا';

  @override
  String get setStatsRankRecent => 'المشاهد مؤخرًا';

  @override
  String get setStatsRankEmptyAll =>
      'لا توجد سجلات بعد؛ شاهد بعض الفيديوهات وعد لاحقًا';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'لا توجد سجلات مشاهدة خلال $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'ترتيب المشاهدة';

  @override
  String get setStatsLibraryTitle => 'تكوين المكتبة وحجمها';

  @override
  String get setStatsNetworkLibLabel => 'مكتبة الشبكة (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count فيديو · $size';
  }

  @override
  String get setStatsCatRankTitle => 'التصنيفات المفضلة';

  @override
  String get setStatsCatRankSub => 'محسوبة حسب المشاهدات والإكمال والمفضلة';

  @override
  String get setStatsCatRankEmpty => 'لا توجد بيانات كافية بعد';

  @override
  String setStatsCatMatchPct(String pct) {
    return 'تطابق $pct%';
  }

  @override
  String get setStatsTagRankTitle => 'أبرز 8 وسوم مفضلة';

  @override
  String get setStatsTagRankEmpty => 'لا توجد سجلات وسوم بعد';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'غير مصنف';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return 'تشغيل $plays · وقت $watch · إكمال $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'فشل حفظ رمز PIN، تحقق من صلاحية التخزين الآمن';

  @override
  String get setPinSavedSnack => 'تم تشفير رمز PIN وحفظه وتفعيل قفل التطبيق';

  @override
  String get setLlmTestingStatus => 'جارٍ اختبار اتصال الواجهة...';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'لديك أحدث إصدار بالفعل ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'خطأ في الشبكة، أعد المحاولة لاحقًا';

  @override
  String get setLangSectionTop20 => 'اللغات الشائعة (أفضل 20 · مدققة)';

  @override
  String get setLangSectionExtended => 'لغات إضافية (دعم موسّع)';

  @override
  String get setGestureShortClassic => 'كلاسيكي';

  @override
  String get setGestureShortDouyin => 'Douyin';

  @override
  String get setStartupTabTitle => 'صفحة البدء الافتراضية';

  @override
  String setStartupTabSub(String tab) {
    return 'يُفتح التطبيق افتراضيًا على: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'كل الفيديوهات (محلي + شبكة)';

  @override
  String get setFeedSourceCustomEmpty => 'مخصص (لم يُحدَّد شيء)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'مخصص ($sources مصدر · $folders مجلد)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'مخصص (محدد $sources مصدر)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'مخصص: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'مخصص: $names وغيرها ($count مصادر)';
  }

  @override
  String get setAiHelpTitle => 'البروتوكولات والنماذج المدعومة';

  @override
  String get setAiHelpS1Title => '1. بروتوكول الواجهة';

  @override
  String get setAiHelpS1Body =>
      'يستخدم بروتوكول Chat Completions المتوافق مع OpenAI:\n• اختبار الاتصال: GET <Base URL>/models\n• التحليل والبحث والتوصيات: POST <Base URL>/chat/completions\n• المصادقة: Authorization: Bearer <API Key> (يمكن تركه فارغًا للخادم المحلي)';

  @override
  String get setAiHelpS2Title => '2. متطلبات النموذج (مهم)';

  @override
  String get setAiHelpS2Body =>
      'يرسل تحليل AI الإطارات عبر image_url (data:image/jpeg;base64,...)؛ لذا يجب اختيار نموذج يدعم الرؤية (Vision / متعدد الوسائط). النماذج النصية فقط تصلح للبحث والتوصيات.';

  @override
  String get setAiHelpS3Title => '3. أمثلة شائعة لـ Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (محلي/LAN): http://192.168.1.100:11434/v1\n  نماذج شائعة: qwen2.5-vl:7b وgemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (نقطة Gemini المتوافقة):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• خدمات متوافقة أخرى (vLLM، OpenAI، OpenRouter وغيرها): أدخل Base URL ينتهي بـ /v1 مع API Key واسم نموذج الرؤية.';

  @override
  String get setAiHelpS4Title => '4. الخصوصية';

  @override
  String get setAiHelpS4Body =>
      'لا تُرسل الإطارات أو البيانات الوصفية إلا عند تفعيل ميزات AI يدويًا، ولا تغادر شبكتك عند استخدام عنوان محلي.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'سمة $name';
  }

  @override
  String get setThemeLockedProDesc =>
      'تتضمن النسخة المجانية 3 سمات أساسية (iOS داكن / iOS فاتح / شفق سماوي)، والـ 7 سمات الأخرى متاحة في Pro.';

  @override
  String get setSectionAdvanced => 'مزايا متقدمة';

  @override
  String get setAutoPlayEnterFeedTitle => 'تشغيل تلقائي عند فتح المشاهدة';

  @override
  String get setAutoPlayEnterFeedSub =>
      'عند الإيقاف يبقى الفيديو متوقفًا مؤقتًا لتجنب الصوت المفاجئ في الأماكن العامة';

  @override
  String get setFeedSourceTitle => 'مصدر محتوى المشاهدة';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'عمودي $portrait · أفقي $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'وضع غامر · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'إخفاء $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'استئناف ≥$min د';
  }

  @override
  String get setPlaybackResumeAnyShort => 'استئناف بلا حد';

  @override
  String get setPlaybackResumeOffShort => 'الاستئناف متوقف';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'المستخدم $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'مصادر الشبكة والسكربتات';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'رؤوس M3U/JSON وتحديث كل $hours ساعة';
  }

  @override
  String get setSectionStats => 'إحصائيات وتفضيلات المشاهدة';

  @override
  String get setStatsEntryTitle => 'تقرير تفضيلات ووقت المشاهدة';

  @override
  String get setStatsEntrySub =>
      'عرض إجمالي الوقت ونسبة الإكمال والتصنيفات والوسوم المفضلة';

  @override
  String get setStatsProFeatureName => 'تقرير إحصائيات المشاهدة';

  @override
  String get setStatsProDesc =>
      'إجمالي وقت المشاهدة والترتيب وتحليل المكتبة متاح في نسخة Pro.';

  @override
  String get setAiHelpEntrySub =>
      'اطلع على بروتوكول OpenAI ومتطلبات الرؤية وأمثلة Base URL';

  @override
  String get setAiModelLabel => 'اسم النموذج';

  @override
  String get setAiApiKeyLabel => 'API Key (اختياري)';

  @override
  String get setAiTmdbKeyLabel =>
      'TMDB API Key (اختياري · لجلب الملصقات والوسوم)';

  @override
  String get setAiTmdbKeyHint =>
      'اتركه فارغًا لقراءة .nfo المحلي أولًا ثم AI عند عدم التطابق';

  @override
  String get setAiStrategyTitle => 'استراتيجية التصنيف والوسم بـ AI';

  @override
  String get setAiCategoryMgrTitle => 'إدارة التصنيفات والوسوم';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats تصنيف · $tags وسم لـ AI (يدعم الإنشاء المجمع)';
  }

  @override
  String get setSectionCommunityPro => 'المجتمع وترخيص Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · مفعّل';

  @override
  String get setProActivateTileTitle => 'تفعيل AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (رقم $id)';
  }

  @override
  String get setProActivateTileSub =>
      'أدخل مفتاح التفعيل دون إنترنت (AIX-...) لفتح كل المزايا';

  @override
  String get setQqGroupTitle => 'مجموعة QQ الرسمية لـ AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'المجموعة: $group (ملاحظات، نقاش، مفاتيح Pro)';
  }

  @override
  String get setVersionLoading => 'جارٍ قراءة معلومات الإصدار…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (تصحيح التطوير)';

  @override
  String get setLicenseFree => 'مجاني';

  @override
  String get setAppVersionTitle => 'إصدار التطبيق';

  @override
  String get setVersionCopiedSnack => 'تم نسخ معلومات الإصدار والبيئة';

  @override
  String get setCheckUpdateTitle => 'التحقق من التحديثات';

  @override
  String get setCheckUpdateChecking => 'جارٍ التحقق من أحدث إصدار…';

  @override
  String get setCheckUpdateIdle =>
      'الفحص الخلفي صامت؛ تظهر التنبيهات عند الفحص اليدوي فقط';

  @override
  String get setPinDialogTitle => 'تعيين رمز PIN للخصوصية';

  @override
  String get setPinDialogLabel => 'أدخل 4 إلى 6 أرقام لـ PIN';

  @override
  String get setPinDialogMinErr => 'يرجى إدخال 4 أرقام على الأقل';

  @override
  String get libSizeFilterLabel => 'الحجم';

  @override
  String get libSizeUnlimited => 'بلا حد';

  @override
  String get libSizeFilterTitle => 'تصفية حجم الملف';

  @override
  String get libSizeRangeInvalid => 'نطاق غير صالح';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return 'المطابق $matched / $total';
  }

  @override
  String get libSizeQuickRanges => 'نطاقات سريعة';

  @override
  String get libSizeDragToAdjust => 'اسحب لضبط النطاق';

  @override
  String get libSizeNoLimit => 'دون حد للحجم';

  @override
  String get libSizeExactInputHint => 'إدخال دقيق (اتركه فارغًا لبلا حد)';

  @override
  String get libSizeMin => 'الأدنى';

  @override
  String get libSizeMax => 'الأقصى';

  @override
  String get libSizeMinGreaterThanMax =>
      'لا يمكن أن يكون الأدنى أكبر من الأقصى';

  @override
  String get libSizeIncludeUnknown => 'تضمين الفيديوهات غير معروفة الحجم';

  @override
  String get libSizeIncludeUnknownSub =>
      'الاحتفاظ بالعناصر ذات الحجم 0 عند تصفية النطاق';

  @override
  String libSizeApplyMatched(String matched) {
    return 'تطبيق ($matched مطابق)';
  }

  @override
  String get libSizeApplyUnlimited => 'تطبيق (بلا حد)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | تشغيل $count مرة';
  }

  @override
  String libColdExportCopied(String count) {
    return 'تم نسخ $count مسارًا لضغط H.265 إلى الحافظة';
  }

  @override
  String get libColdConfirmMoveTitle => 'تأكيد النقل لسلة التنظيف';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return 'حددّت $count فيديو ($size).\nيمكن استعادتها لاحقًا من تصفية سلة التنظيف. هل تريد المتابعة؟';
  }

  @override
  String get libColdConfirmMoveBtn => 'تأكيد النقل';

  @override
  String get libColdConfirmEmptyTitle => 'تأكيد تفريغ سلة التنظيف';

  @override
  String get libColdConfirmEmptyBody =>
      'سيؤدي التفريغ لحذف جميع الفيديوهات بداخلها نهائيًا ولا يمكن التراجع! هل تريد المتابعة؟';

  @override
  String get libColdEmptyConfirmBtn => 'تفريغ نهائي';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return 'محدد $selected / $total ($size)';
  }

  @override
  String get libColdEmptyState =>
      'لا توجد فيديوهات كبيرة مهملة؛ مساحتك ممتازة!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · تشغيل $count · $path';
  }

  @override
  String get libDupNoneFound => 'لم يتم العثور على مكررات';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return 'مكررات دقيقة: $exact (توفير $reclaim) · مشتبه بها: $suspected';
  }

  @override
  String get libDupSelectExtras => 'تحديد النسخ الزائدة';

  @override
  String get libDupEmptyState => 'رائع، لم يتم العثور على فيديوهات مكررة!';

  @override
  String get libDupExactBadge => 'تطابق تام';

  @override
  String get libDupSuspectedBadge => 'مشتبه به';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count نسخ';
  }

  @override
  String get libDupRecommendedKeep => 'يوصى بإبقائه';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · تشغيل $count · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'مساعد تنظيف التخزين';

  @override
  String get libColdEmptyTrashBtn => 'تفريغ السلة';

  @override
  String libCleanupTabCold(String count) {
    return 'ملفات كبيرة مهملة ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'مكررات ($count)';
  }

  @override
  String get libColdExportBtn => 'تصدير قائمة الترميز';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'نقل للسلة ($count)';
  }

  @override
  String get libFolderGoUp => 'للأعلى';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos فيديو · $subs مجلد فرعي · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos فيديو · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'التطبيق فقط';

  @override
  String get libFolderActions => 'إجراءات المجلد';

  @override
  String get libFolderOpen => 'فتح المجلد';

  @override
  String get libFolderPlayAll => 'تشغيل كل فيديوهات المجلد';

  @override
  String get libFolderUnhideMenu => 'إلغاء الإخفاء (إظهار بالمعرض)';

  @override
  String get libFolderHideMenu => 'قفل وإخفاء (التطبيق فقط)';

  @override
  String get libAiSearchEx1 => 'مفضلاتي التي شاهدتها مؤخرًا';

  @override
  String get libAiSearchEx2 => 'أفلام خيال علمي أو حركة أطول من 10 دقائق';

  @override
  String get libAiSearchEx3 => 'فيديوهات مضحكة على NAS';

  @override
  String get libAiSearchEx4 => 'فيديوهات عالية الجودة بوسم شاطئ أو سفر';

  @override
  String libAiSearchFailed(String error) {
    return 'فشل بحث AI: $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'تمت فهرسة جميع الفيديوهات في النطاق الحالي';

  @override
  String libAiSearchBackfillDone(String count) {
    return 'تم إكمال فهرسة $count فيديو';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'توقف الإكمال: $error';
  }

  @override
  String get libAiSearchTitle => 'بحث AI الدلالي';

  @override
  String libAiSearchPlayAll(String count) {
    return 'تشغيل الكل ($count)';
  }

  @override
  String get libAiSearchHint => 'صف الفيديو الذي تبحث عنه بلغة طبيعية…';

  @override
  String get libAiSearchSubmit => 'بحث';

  @override
  String get libAiSearchScopeAll => 'كل المكتبات';

  @override
  String get libAiSearchScopeLocal => 'محلي فقط';

  @override
  String get libAiSearchScopeNetwork => 'الشبكة فقط (NAS)';

  @override
  String get libAiSearchTryLabel => 'جرّب البحث هكذا:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'تحليل AI الدلالي · $count نتيجة';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'تحليل محلي دون إنترنت · $count نتيجة';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'جارٍ إكمال الفهرس في الخلفية ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return 'يوجد $count فيديو بدون وصف أو وسوم';
  }

  @override
  String get libAiSearchBackfillBtn => 'إكمال أول 10';

  @override
  String get libAiSearchEmpty =>
      'لم يتم العثور على نتائج؛ جرّب وصفًا آخر أو أكمل الفهرس';

  @override
  String get libBadgeLocal => 'محلي';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'تم الحفظ الدائم في $dest';
  }

  @override
  String get libCachePromoteFailed =>
      'فشل التحويل، قد يكون الملف المؤقت غير صالح';

  @override
  String get libCacheTasksTitle => 'مهام التنزيل والتخزين';

  @override
  String get libCacheClearFinished => 'مسح المكتملة';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'التنزيلات ($total) · $active نشط';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'التنزيلات ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'المؤقت ($total) · $active نشط';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'المؤقت ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'الكل ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'نشط ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'مكتمل ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'لا توجد تنزيلات دائمة بعد\nتُحفظ الفيديوهات في Movies/AIxPlayer ولا يشملها التنظيف التلقائي';

  @override
  String get libCacheEmptyDownloadsActive => 'لا توجد تنزيلات نشطة حاليًا';

  @override
  String get libCacheEmptyDownloadsCompleted => 'لا توجد تنزيلات مكتملة بعد';

  @override
  String get libCacheEmptyCachesAll =>
      'لا توجد مهام تخزين مؤقت\nتظهر هنا عند تشغيل فيديو شبكة أو اختيار «تخزين مؤقت محليًا»';

  @override
  String get libCacheEmptyCachesActive => 'لا توجد مهام مؤقتة نشطة حاليًا';

  @override
  String get libCacheEmptyCachesCompleted => 'لا توجد مهام مؤقتة مكتملة بعد';

  @override
  String get libCacheStatusQueued => 'في قائمة الانتظار…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'تم تنزيل $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'متوقف مؤقتًا · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'متوقف مؤقتًا · تم تنزيل $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'مكتمل · $received';
  }

  @override
  String get libCacheStatusCancelled => 'ملغى';

  @override
  String libCacheStatusFailed(String error) {
    return 'فشل: $error';
  }

  @override
  String get libCacheUnknownError => 'خطأ غير معروف';

  @override
  String get libCacheTooltipPause => 'إيقاف مؤقت';

  @override
  String get libCacheTooltipResume => 'استكمال التنزيل';

  @override
  String get libCacheTooltipCancel => 'إلغاء التنزيل';

  @override
  String get libCacheTooltipDeleteTask => 'حذف المهمة';

  @override
  String get libCacheTooltipPromote => 'تحويل لتنزيل دائم';

  @override
  String get libCacheTooltipPlayDownload => 'تشغيل الفيديو المنزّل';

  @override
  String get libCacheTooltipPlayCache => 'تشغيل الفيديو المؤقت';

  @override
  String get libTagBatchCreateCatsTitle => 'إنشاء مجموعات تصنيف دفعة واحدة';

  @override
  String get libTagBatchCreateCatsSub =>
      'افصل بأسطر أو فواصل لإنشاء عدة مجموعات:';

  @override
  String get libTagBatchCreateCatsHint =>
      'مثال: النوع، الأسلوب، الشخصيات\nأو تصنيف في كل سطر';

  @override
  String get libTagCreateAction => 'إنشاء';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return 'تمت إضافة $count مجموعة تصنيف';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'إضافة وسوم مجمّعة إلى «$category»';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'افصل بفواصل أو # أو أسطر لاستيراد عدة وسوم (تُنقل الوسوم من التصنيفات الأخرى تلقائيًا):';

  @override
  String get libTagBatchAddToCatHint =>
      'مثال: حركة، خيال علمي، تشويق\nأو #دراما #دقة_عالية';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return 'تمت إضافة $count وسم إلى «$category»';
  }

  @override
  String get libTagRenameCatTitle => 'إعادة تسمية التصنيف';

  @override
  String get libTagCatNameLabel => 'اسم التصنيف';

  @override
  String libTagPickColorTitle(String category) {
    return 'اختيار لون «$category»';
  }

  @override
  String get libTagApplyTplTitle => 'تطبيق قالب تصنيف';

  @override
  String get libTagAiGenTplBtn => 'توليد قالب AI';

  @override
  String get libTagTplMergeTitle => 'دمج مع التصنيفات الحالية (موصى به)';

  @override
  String get libTagTplMergeOnSub =>
      'يحفظ التصنيفات والوسوم الحالية ويضيف الجديد فقط';

  @override
  String get libTagTplMergeOffSub =>
      'يمسح التصنيفات الحالية ويستبدلها بالقالب المختار';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'تم تطبيق قالب «$title»';
  }

  @override
  String get libTagTplApplyBtn => 'تطبيق';

  @override
  String get libTagAiGenTplProName => 'توليد قالب تصنيف بـ AI';

  @override
  String get libTagAiGenTplProDesc =>
      'توليد القوالب تلقائيًا بالذكاء الاصطناعي متاح في Pro. القوالب المدمجة والإدارة اليدوية مجانية.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return 'تم توليد ودمج $count مجموعة تصنيف عبر AI';
  }

  @override
  String get libTagNeedAtLeastOneCat =>
      'أنشئ مجموعة تصنيف واحدة على الأقل أولًا';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'نقل $count وسم محدد إلى';
  }

  @override
  String libTagCatExistingCount(String count) {
    return 'يحتوي على $count وسم';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return 'تم نقل $count وسم';
  }

  @override
  String get libTagNeedTwoToMerge => 'اختر وسمين على الأقل للدمج';

  @override
  String libTagMergedSnack(String count, String target) {
    return 'تم دمج $count وسم في #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'تأكيد حذف الوسوم المجمع';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'ستُزال $count وسوم محددة من التصنيفات وكل الفيديوهات (لن تُحذف ملفات الفيديو). متابعة؟';
  }

  @override
  String get libTagRemoveBtn => 'إزالة';

  @override
  String libTagBatchDeletedSnack(String count) {
    return 'تمت إزالة $count وسم';
  }

  @override
  String get libTagUngrouped => 'غير مصنف';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'التصنيف الحالي: $category · مرتبط بـ $count فيديو';
  }

  @override
  String get libTagMoveToOtherCat => 'نقل إلى تصنيف آخر';

  @override
  String get libTagRenameSyncAll => 'إعادة تسمية (تحديث كل الفيديوهات)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'إزالة من التصنيف (إبقاء غير مصنف)';

  @override
  String get libTagDeleteFromAllVideos => 'إزالة نهائية من كل الفيديوهات';

  @override
  String get libTagRenameTitle => 'إعادة تسمية الوسم';

  @override
  String get libTagNewNameLabel => 'اسم الوسم الجديد';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return 'تمت إعادة تسمية #$oldTag إلى #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return 'تمت إزالة #$tag من التصنيف';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return 'تمت إزالة #$tag من كل الفيديوهات';
  }

  @override
  String get libTagAiPolicyTitle => 'سياسة تصنيف AI';

  @override
  String get libTagAiBuildTplShort => 'قالب AI';

  @override
  String libTagCatGroupHeader(String count) {
    return 'مجموعات التصنيف ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'قوالب';

  @override
  String get libTagBatchCreateShort => 'إنشاء مجمع';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count وسم · اضغط للطي';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count وسم · اضغط للتوسيع';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'تم حذف تصنيف «$category»';
  }

  @override
  String get libTagBatchAddTagsMenu => 'إضافة وسوم مجمّعة';

  @override
  String get libTagDeleteCatMenu => 'حذف التصنيف';

  @override
  String get libTagCatEmptyHint =>
      'لا توجد وسوم بعد؛ اضغط أدناه للإضافة المجمّعة';

  @override
  String get libTagBatchAddShort => 'إضافة وسوم';

  @override
  String get libTagSearchHint => 'ابحث عن وسم…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'غير مصنف ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'غير مستخدم ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'تحديد الظاهر';

  @override
  String get libTagEmptyFilter => 'لا توجد وسوم مطابقة للتصفية';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count فيديو';
  }

  @override
  String libTagSelectedCount(String count) {
    return 'محدد $count';
  }

  @override
  String get libTagManagerTitle => 'التصنيفات والوسوم';

  @override
  String get libTagMultiSelectTooltip => 'تنظيم متعدد';

  @override
  String libTagPoolTab(String count) {
    return 'كل الوسوم ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'نقل تصنيف';

  @override
  String get libTagMergeBtn => 'دمج';

  @override
  String get libTagCleanupBtn => 'تنظيف';

  @override
  String libTagParsedCount(String count) {
    return 'تم التعرف على $count عنصر:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'دمج $count وسوم';
  }

  @override
  String get libTagMergeDialogSub =>
      'ستُدمج الوسوم التالية في وسم موحّد وتُحدّث كل السجلات:';

  @override
  String get libTagMergeTargetLabel => 'اسم الوسم المستهدف';

  @override
  String get libTagMergeConfirmBtn => 'تأكيد الدمج';

  @override
  String get libTagAiTplEmptyErr =>
      'لم يُرجع AI بنية صالحة، أضف وصفًا وأعد المحاولة';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'فشل التوليد: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'توليد خطة تصنيف بـ AI';

  @override
  String get libTagAiTplDialogSub =>
      'أدخل نوع مكتبتك أو تفضيلك (اختياري؛ سيحلل AI العناوين والوسوم الحالية تلقائيًا):';

  @override
  String get libTagAiTplDialogHint =>
      'مثال: أنمي وMMD، ترحال وتخييم، أفلام خيال علمي…';

  @override
  String get libTagAiTplGenerating => 'جارٍ التوليد…';

  @override
  String get libTagAiTplGenAndMerge => 'توليد ودمج';

  @override
  String get libSrcPasswordSavedKeep => 'كلمة المرور (محفوظة، اتركها للإبقاء)';

  @override
  String get libSrcPasswordKeepOrig => 'كلمة المرور (اتركها لإبقاء الأصلية)';

  @override
  String get libSrcPasswordKeep => 'كلمة المرور (اتركها للإبقاء)';

  @override
  String get libSrcPasswordOptional => 'كلمة المرور (اختياري)';

  @override
  String get libSrcNeedHost => 'أدخل المضيف أو عنوان IP أولًا';

  @override
  String get libSrcFetchingShares => 'جارٍ جلب قائمة المجلدات المشتركة…';

  @override
  String get libSrcNoSharesFound =>
      'نجح الاتصال لكن لم يُعثر على مشاركات مرئية؛ أدخل يدويًا أو تحقق من الصلاحيات';

  @override
  String libSrcSharesFound(String count) {
    return 'تم العثور على $count مشاركة، يرجى التحديد';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count مشاركات)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'المشاركة المحددة: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return 'تم تحديد $count مشاركات: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'فشل جلب المشاركات: $error';
  }

  @override
  String get libSrcFetchingExports => 'جارٍ جلب قائمة تصديرات NFS…';

  @override
  String get libSrcNoExportsFound =>
      'نجح الاتصال لكن لم يُعثر على تصديرات مرئية؛ أدخل يدويًا (مثل /volume1/video)';

  @override
  String libSrcExportsFound(String count) {
    return 'تم العثور على $count مسار تصدير، يرجى الاختيار';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'اختر مسار تصدير NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'التصدير المحدد: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'فشل جلب التصديرات: $error';
  }

  @override
  String get libSrcNeedHostAndExport => 'أدخل عنوان المضيف ومسار التصدير أولًا';

  @override
  String get libSrcNeedExportPath =>
      'أدخل مسار التصدير أو اختره بالمتصفح أولًا';

  @override
  String get libSrcTestingNfs => 'جارٍ اختبار اتصال NFS…';

  @override
  String get libSrcTestNfsOk => 'نجح الاتصال ويمكن الوصول لتصدير NFS';

  @override
  String libSrcTestFailed(String error) {
    return 'فشل الاتصال: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'أدخل رابط WebDAV أولًا';

  @override
  String get libSrcTestingWebDav => 'جارٍ اختبار اتصال WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'قرص WebDAV';

  @override
  String get libSrcTestWebDavOk => 'نجح الاتصال ويمكن الوصول لمجلد WebDAV';

  @override
  String get libSrcCloudGuideTitle => 'خطوات ربط 115 / Quark / Aliyun Drive';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. ثبّت OpenList (AList) أو CloudDrive2 على الحاسوب أو NAS وسجّل الدخول لحساب السحابة.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. فعّل خدمة WebDAV (يوصى في OpenList بتفعيل «توجيه 302» للبث المباشر دون استهلاك نطاق الخادم).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. عُد وأدخل http://IP:port/dav مع بيانات الدخول ثم اضغط «اختبار الاتصال» واحفظ.';

  @override
  String get libSrcCloudGuideNote =>
      'ملاحظة: واجهة 115 الرسمية متوقفة حاليًا؛ الربط عبر WebDAV هو الأكثر استقرارًا وأمانًا.';

  @override
  String get libSrcNeedHostAndShare =>
      'أدخل عنوان المضيف واختر مجلد المشاركة أولًا';

  @override
  String get libSrcTestingConn => 'جارٍ اختبار الاتصال…';

  @override
  String get libSrcTestSmbOk => 'نجح الاتصال ويمكن الوصول لمجلد المشاركة';

  @override
  String get libSrcWebDemoDir => 'مجلد عرض Web';

  @override
  String get libSrcPickLocalDirTitle => 'اختر مجلد فيديو محلي';

  @override
  String get libSrcDefaultLocalFolder => 'مجلد محلي';

  @override
  String get libSrcDefaultLocalDirName => 'دليل محلي';

  @override
  String get libSrcDefaultFeedName => 'مصدر اشتراك شبكة';

  @override
  String get libSrcNeedNfsExport => 'أدخل أو اختر مسار تصدير NFS أولًا';

  @override
  String get libSrcNeedSmbShare => 'أدخل أو حدد مجلد مشاركة أولًا';

  @override
  String get libSrcEditLocalTitle => 'تعديل المجلد المحلي';

  @override
  String get libSrcEditNetworkTitle => 'تعديل مورد الشبكة';

  @override
  String get libAddLocalDir => 'إضافة مجلد محلي';

  @override
  String get libAddNetworkResource => 'إضافة مورد شبكة';

  @override
  String get libSrcAddTitle => 'إضافة مصدر بيانات';

  @override
  String get libSrcLocalFolderSeg => 'مجلد محلي';

  @override
  String get libSrcProtocolLabel => 'نوع البروتوكول';

  @override
  String get libSrcProtoWebDav => 'WebDAV (يشمل ربط السحابة)';

  @override
  String get libSrcProtoFeed => 'اشتراك M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'اسم العرض (اختياري)';

  @override
  String get libSrcWebDavUrlLabel => 'عنوان WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'اسم المستخدم (اختياري)';

  @override
  String get libSrcCloudHintTitle =>
      'مشاهدة 115 / Quark / Aliyun / Baidu Netdisk؟';

  @override
  String get libSrcCloudGuideBtn => 'دليل الربط';

  @override
  String get libSrcCloudHintSub =>
      'اربطها عبر OpenList / AList / CloudDrive2 كـ WebDAV ثم أدخل العنوان أعلاه (يدعم روابط 302).';

  @override
  String get libSrcOpenListName => 'سحابة OpenList';

  @override
  String get libSrcCloudDrive2Name => 'سحابة CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'المضيف / عنوان IP *';

  @override
  String get libSrcPortLabel => 'المنفذ';

  @override
  String get libSrcExportPathRequiredLabel => 'مسار التصدير *';

  @override
  String get libSrcNfsExportHelper =>
      'يلزم تفعيل insecure في NAS، وصلاحية rw للحذف أو سلة التنظيف';

  @override
  String get libSrcBrowseBtn => 'تصفح';

  @override
  String get libSrcSubdirOptionalLabel => 'مجلد فرعي (اختياري)';

  @override
  String get libSrcFeedUrlLabel => 'رابط الاشتراك URL';

  @override
  String get libSrcFeedFormatLabel => 'تنسيق الاشتراك';

  @override
  String get libSrcFeedFormatAuto => 'تعرّف تلقائي (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'قائمة M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON قياسي / AppleCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (اختياري)';

  @override
  String get libSrcAllLocalVideosChip => 'كل فيديوهات الجهاز';

  @override
  String get libSrcLocalLibraryShort => 'مكتبة الجهاز';

  @override
  String get libSrcDirPathLabel => 'مسار المجلد';

  @override
  String get libSrcPickBtn => 'اختيار';

  @override
  String get libSrcSmbUserLabel => 'اسم المستخدم (فارغ للمجهول)';

  @override
  String get libSrcShareRequiredLabel => 'مجلد المشاركة *';

  @override
  String get libSrcShareHint => 'movies أو اضغط تصفح للتحديد';

  @override
  String get libSrcShareHelper => 'اضغط «تصفح» لاختيار عدة مشاركات، دون /';

  @override
  String get libSrcMultiShareRootHelper =>
      'يفحص جذر كل مشاركة في وضع المشاركات المتعددة';

  @override
  String get libSrcDomainOptionalLabel => 'مجموعة العمل / النطاق (اختياري)';

  @override
  String get libSrcTestConnBtn => 'اختبار الاتصال';

  @override
  String get libSrcSaveAndScanBtn => 'حفظ وفحص';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'اختر مجلدات المشاركة ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return 'محدد $selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'تأكيد ($count)';
  }

  @override
  String get libWebDemoLibrary => 'مكتبة عرض Web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return '($count مصادر شبكة غير متصلة مؤقتًا)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return 'اكتمل تحليل/جلب $count فيديو';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'فشل التحليل/الجلب: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return 'تم تخزين $count فيديو شبكة مؤقتًا محليًا';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'فشل التخزين المؤقت: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return 'تم مسح $count نسخة مؤقتة محلية';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return 'تمت استعادة $count فيديو';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'تمت استعادة $count فيديو من سلة التنظيف';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return 'استُعيد $restored وفشل $failed، تحقق من المجلد الأصلي أو الأسماء المكررة';
  }

  @override
  String get libRestoreCancelled => 'تم إلغاء الاستعادة';

  @override
  String libRestoreFailed(String error) {
    return 'فشلت الاستعادة: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'تأكيد الحذف النهائي';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'هل أنت متأكد من حذف $count فيديو ($size) نهائيًا؟ لا يمكن التراجع.';
  }

  @override
  String get libPermDeleteBtn => 'حذف نهائي';

  @override
  String libBatchDeletedPermSnack(String count) {
    return 'تم حذف $count فيديو نهائيًا';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return 'تم نقل $count فيديو إلى سلة التنظيف';
  }

  @override
  String get libCleanupCancelled => 'تم إلغاء التنظيف';

  @override
  String get libDeleteSourceTitle => 'حذف مصدر البيانات';

  @override
  String libDeleteSourceBody(String name) {
    return 'إزالة المصدر «$name»؟\nسيُزال فهرسه من المكتبة دون حذف ملفات الفيديو الأصلية على الجهاز أو NAS.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'تمت إزالة المصدر «$name»';
  }

  @override
  String get libSourceEditConfig => 'تعديل الإعدادات';

  @override
  String get libSourceRescan => 'إعادة الفحص';

  @override
  String get libSourceSpeedTest => 'اختبار السرعة';

  @override
  String get libScanCancelledNote => '(توقف يدويًا مع حفظ ما فُحص)';

  @override
  String get libScanLimitNote =>
      '(بلغ حد الفحص الواحد، يُفضّل تحديد مجلد فرعي)';

  @override
  String libScanSkippedNote(String count) {
    return '، وتخطي $count مجلد به خطأ';
  }

  @override
  String libScanRemovedNote(String count) {
    return '، وتنظيف $count سجل تالف';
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
    return 'اكتمل الفحص: $count فيديو في «$name»$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'اكتمل الفحص: $count فيديو في «$name»، وتنظيف $removed سجل تالف';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'اكتمل الفحص: $count فيديو في «$name»';
  }

  @override
  String libScanFailed(String error) {
    return 'فشل الفحص: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'تفعيل «الوصول إلى كل الملفات»';

  @override
  String get libAllFilesAccessBody =>
      'يتطلب إخفاء المجلد أول مرة إذن «الوصول إلى كل الملفات» لمرة واحدة فقط، وبعدها يمكنك إخفاء/استعادة أي مجلد بضغطة.';

  @override
  String get libAllFilesAccessGrantBtn => 'تفعيل';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'لم يُمنح إذن الوصول لكل الملفات، أُلغي الإخفاء';

  @override
  String get libMigrateLegacyTitle => 'ترحيل الفيديوهات الخاصة القديمة؟';

  @override
  String get libMigrateLegacyBody =>
      'بعد الترحيل ستعمل مباشرة من المكتبة والمشاهدة ومحمية بقفل التطبيق فقط دون تحقق منفصل.';

  @override
  String libMigrateLegacyDone(String count) {
    return 'تم ترحيل $count فيديو إلى التنزيلات الخاصة';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'لم يكتمل الترحيل: $error';
  }

  @override
  String get libContinueBtn => 'متابعة';

  @override
  String get libLockHideShort => 'قفل وإخفاء';

  @override
  String get libIosMoveProDesc =>
      'نقل فيديوهات الألبوم إلى المجلد الخاص بالتطبيق.';

  @override
  String get libIosFilesAppName => 'تطبيق «الملفات»';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'استعادة $count فيديو إلى $dest؟';
  }

  @override
  String libIosLockTitle(String count) {
    return 'قفل وإخفاء $count فيديو؟';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'ستظهر الفيديوهات في $dest بعد الاستعادة.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'ستظهر الفيديوهات في $dest بعد الاستعادة وسيُنشأ عنصر فيديو جديد بالألبوم.';
  }

  @override
  String libIosLockBody(String size) {
    return 'سيتم استيراد نحو $size من الفيديو وطلب تأكيد النظام لحذف الأصل بعد التحقق. يؤثر ذلك أيضًا على iCloud والأجهزة المتزامنة. حذف AIxPlayer يحذف الفيديوهات الخاصة، لذا خذ نسخة احتياطية.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'تمت الاستعادة إلى $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'تم النقل للألبوم الخاص المرئي في AIxPlayer فقط';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'لم تكتمل العملية، حدّث المكتبة للتحقق: $error';
  }

  @override
  String get libIosLockFolderTitle => 'قفل وإخفاء المجلد كاملًا؟';

  @override
  String get libIosLockFolderBody =>
      'ستُنقل كل ملفات المجلد من تطبيق «الملفات» إلى AIxPlayer وتُحذف عند إزالة التطبيق. خذ نسخة احتياطية أولًا.';

  @override
  String get libToggleFolderVisFailed => 'فشل تبديل ظهور المجلد';

  @override
  String libFolderHiddenSnack(String name) {
    return 'تم قفل وإخفاء «$name» (مرئي في التطبيق فقط)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return 'تم إلغاء إخفاء «$name» (تم إشعار المعرض لإعادة الفحص)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'تم التحديث، عُثر على $count فيديو محلي جديد';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'المكتبة المحلية محدّثة ($count فيديو)';
  }

  @override
  String get libNetRefreshFailed =>
      'فشل تحديث مكتبة الشبكة، تحقق من الاتصال وأعد المحاولة';

  @override
  String libNetRefreshFailNote(String count) {
    return '، وفشل تحديث $count مصدر';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'تم تحديث مكتبة الشبكة ($count فيديو$removed$failed)';
  }

  @override
  String get libCleanupProName => 'كشف المكررات ومساعد تنظيف التخزين';

  @override
  String get libCleanupProDesc =>
      'تحليل الملفات الكبيرة المهملة وكشف المكررات بالبصمة متاح في Pro. الحذف العادي وسلة التنظيف مجانيان.';

  @override
  String libCleanupFailed(String error) {
    return 'فشل التنظيف: $error';
  }

  @override
  String get libIosUnknownLocalSource => 'تعذر تحديد مصدر الفيديو المحلي';

  @override
  String libIosDeletedCount(String count) {
    return 'تم حذف $count فيديو';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return 'حُذف $count وتعذر حذف $failed واحتُفظ بسجلاتهما';
  }

  @override
  String get libLocalTrashEmpty => 'سلة التنظيف المحلية فارغة';

  @override
  String get libEmptyLocalTrashTitle => 'تفريغ سلة التنظيف المحلية؟';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'سيُحذف كل محتوى سلة التنظيف ($count فيديو، $size) بما يشمل غير الظاهرة بالتصفية الحالية. لا يمكن استعادة المحذوف داخل التطبيق، وإلغاء تأكيد الصور يوقف العملية كلها.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'سيُحذف كل محتوى سلة التنظيف ($count فيديو، $size) بما يشمل غير الظاهرة بالتصفية الحالية ولا يمكن استعادتها.';
  }

  @override
  String get libConfirmEmptyBtn => 'تأكيد التفريغ';

  @override
  String get libEmptyTrashCancelled =>
      'أُلغي التفريغ وتم الاحتفاظ بجميع الفيديوهات';

  @override
  String libEmptyTrashFailed(String error) {
    return 'لم يكتمل التفريغ: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return 'تم تفريغ .swipe_trash وتحرير $count ملف';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'تمت استعادة: $title';
  }

  @override
  String get libAiSearchProName => 'بحث AI الدلالي الطبيعي';

  @override
  String get libAiSearchProDesc =>
      'بحث AI الدلالي وإعادة الترتيب عبر المكتبات متاح في Pro. البحث بالكلمات وتصفية الوسوم مجانيان.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'تم تغيير العرض: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'اختيار تخطيط عرض الفيديو';

  @override
  String get libSortNewestShort => 'الأحدث';

  @override
  String get libSortOldestShort => 'الأقدم';

  @override
  String get libSortNameAscShort => 'الاسم أ–ي';

  @override
  String get libSortNameDescShort => 'الاسم ي–أ';

  @override
  String get libSortSizeDescShort => 'الأكبر حجمًا';

  @override
  String get libSortSizeAscShort => 'الأصغر حجمًا';

  @override
  String get libSortDurationDescShort => 'الأطول مدة';

  @override
  String get libSortDurationAscShort => 'الأقصر مدة';

  @override
  String get libSortLastPlayed => 'المشاهد مؤخرًا';

  @override
  String get libSortPlayCountDescShort => 'الأكثر مشاهدة';

  @override
  String get libSortPlayCountAscShort => 'الأقل مشاهدة';

  @override
  String get libSortColdLargeShort => 'كبيرة مهملة';

  @override
  String get libEmptyTrashIos => 'سلة التنظيف فارغة';

  @override
  String get libEmptyTrashSwipe => 'سلة التنظيف (.swipe_trash) فارغة';

  @override
  String get libEmptyUnwatched => 'لا توجد فيديوهات غير مشاهدة';

  @override
  String get libEmptyDisliked => 'لا توجد فيديوهات «غير مهتم»';

  @override
  String get libEmptyCached => 'لا توجد فيديوهات شبكة مخزنة مؤقتًا';

  @override
  String libEmptySizeFilter(String range) {
    return 'لا توجد فيديوهات مطابقة لنطاق الحجم ($range)';
  }

  @override
  String get libEmptyTagFilter =>
      'لا توجد فيديوهات مطابقة لتصفية التصنيف/الوسم';

  @override
  String get libEmptyNetwork =>
      'لا توجد فيديوهات شبكة؛ يدعم SMB / NFS / WebDAV';

  @override
  String get libEmptyLocal =>
      'لا توجد فيديوهات محلية؛ اضغط الفحص أو أضف مجلدًا محليًا';

  @override
  String get libTagFilterSheetTitle => 'تصفية التصنيفات والوسوم';

  @override
  String get libManageCatsBtn => 'إدارة التصنيفات';

  @override
  String get libSearchCatOrTagHint => 'ابحث عن تصنيف أو وسم…';

  @override
  String get libCatGroupSelected => 'المجموعة محددة';

  @override
  String get libFilterWholeCat => 'تصفية بالمجموعة كاملة';

  @override
  String get libCatTagFilterChip => 'تصنيف/وسم';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'تصنيف/وسم ($count)';
  }

  @override
  String get libSortNewestOpt => 'الأحدث (التاريخ تنازليًا)';

  @override
  String get libSortOldestOpt => 'الأقدم (التاريخ تصاعديًا)';

  @override
  String get libSortSizeDescOpt => 'الحجم من الأكبر للأصغر';

  @override
  String get libSortSizeAscOpt => 'الحجم من الأصغر للأكبر';

  @override
  String get libSortNameAscOpt => 'الاسم تصاعديًا (A-Z)';

  @override
  String get libSortNameDescOpt => 'الاسم تنازليًا (Z-A)';

  @override
  String get libSortDurationDescOpt => 'المدة من الأطول للأقصر';

  @override
  String get libSortDurationAscOpt => 'المدة من الأقصر للأطول';

  @override
  String get libSortPlayCountDescOpt => 'الأكثر مشاهدة أولًا';

  @override
  String get libSortPlayCountAscOpt => 'الأقل مشاهدة أولًا';

  @override
  String get libSortColdLargeOpt => 'الملفات الكبيرة المهملة أولًا';

  @override
  String get libCloseSortMenu => 'إغلاق قائمة الفرز';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count مصادر شبكة غير متصلة)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nتُعرض السجلات المحلية المؤقتة ويمكن تشغيل الفيديوهات المخزنة.';
  }

  @override
  String get libCheckingSourcesBtn => 'جارٍ الفحص';

  @override
  String get libSortModeTooltip => 'طريقة الفرز';

  @override
  String get libClearFiltersBtn => 'مسح التصفية';

  @override
  String get libRestoreToPhotosBtn => 'استعادة للمعرض';

  @override
  String get libRestoreBtn => 'استعادة';

  @override
  String get libBatchClearCacheBtn => 'مسح المؤقت';

  @override
  String get libBatchCacheSelectedBtn => 'تخزين المحدد';

  @override
  String get libBatchAiEnrichBtn => 'تحليل AI';

  @override
  String get libIosMovingBanner =>
      'جارٍ نقل الفيديوهات والتحقق منها، أبقِ التطبيق في الواجهة';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (اضغط للتبديل · مطوّل للاختيار)';
  }

  @override
  String get libSearchVideosHint => 'ابحث عن فيديو…';

  @override
  String get libClearSearchTooltip => 'مسح البحث';

  @override
  String get libMoreActionsTooltip => 'المزيد من الإجراءات';

  @override
  String libScanAllLocalDone(String count) {
    return 'اكتمل فحص مكتبة الجهاز: $count فيديو';
  }

  @override
  String get libMigrateLegacyMenu => 'ترحيل الفيديوهات الخاصة القديمة';

  @override
  String get libScanAllLocalMenu => 'فحص كل فيديوهات الجهاز';

  @override
  String get libCacheTasksMenu => 'مهام التخزين والتقدم';

  @override
  String get libManageSourceTooltip => 'إدارة المصادر';

  @override
  String get libFilterUnwatched => 'غير مشاهد';

  @override
  String get libFilterCached => 'مخزّن';

  @override
  String get libEmptyLocalTrashTooltip => 'تفريغ سلة التنظيف المحلية';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'جارٍ فحص WebDAV: $dirs مجلد · $videos فيديو · تزامن $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return 'جارٍ فحص $protocol: $dirs مجلد · $videos فيديو$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · تخطي $count';
  }

  @override
  String get libStopBtn => 'إيقاف';

  @override
  String get libAddNetworkSourceBtn => 'إضافة مصدر شبكة';

  @override
  String get libCurrentFolderEmpty => 'لا توجد فيديوهات في المجلد الحالي';

  @override
  String get libBackToRootBtn => 'العودة للجذر';

  @override
  String get libFolderLockProName => 'قفل وإخفاء المجلدات';

  @override
  String get libFolderLockProDesc =>
      'بعد القفل تظهر فيديوهات المجلد داخل AIxPlayer فقط وتختفي من معرض النظام. فعّل Pro لفتحها.';

  @override
  String libSpeedTestTitle(String name) {
    return 'اختبار السرعة · $name';
  }

  @override
  String get libSpeedTestRunning =>
      'جارٍ اختبار التأخير وسرعة القراءة الفعلية…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'زمن الاستجابة: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'سرعة القراءة: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'العينة: $mb MB / $sec ثانية';
  }

  @override
  String get libSpeedTestNoVideos => 'لا توجد فيديوهات في المصدر لقياس السرعة';

  @override
  String get libSpeedTestNoSample => 'تعذر أخذ عينة صالحة للسرعة';

  @override
  String libSpeedTestQuality(String quality) {
    return 'تقييم السلاسة: $quality';
  }

  @override
  String get libSpeedTestFailed => 'فشل اختبار السرعة';

  @override
  String get libSpeedTestRetestBtn => 'إعادة الاختبار';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count مشاهدة';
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
