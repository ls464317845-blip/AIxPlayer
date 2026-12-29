// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppStringsTh extends AppStrings {
  AppStringsTh([String locale = 'th']) : super(locale);

  @override
  String get tabFeed => 'ฟีด';

  @override
  String get tabLibrary => 'คลังสื่อ';

  @override
  String get tabLocalLibrary => 'ในเครื่อง';

  @override
  String get tabNetworkLibrary => 'เครือข่าย';

  @override
  String get tabBrowser => 'เบราว์เซอร์';

  @override
  String get tabSettings => 'ตั้งค่า';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get sectionAppearanceLanguage => 'ธีมและภาษา';

  @override
  String get themeTitle => 'ธีมหน้าจอ';

  @override
  String get languageTitle => 'ภาษาแอป';

  @override
  String get followSystem => 'ตามระบบ (แนะนำ)';

  @override
  String get followSystemShort => 'ตามระบบ';

  @override
  String get followSystemSubtitle =>
      'ปรับตามภาษาเครื่องอัตโนมัติ คัดกรอง 20 ภาษาหลักอย่างประณีต';

  @override
  String get searchLanguageHint => 'ค้นหาประเทศหรือภาษา…';

  @override
  String get languagePickerTitle => 'เลือกภาษา (20 ภาษาหลักคัดกรองแล้ว)';

  @override
  String get themeIosDark => 'iOS มืด';

  @override
  String get themeIosLight => 'iOS สว่าง';

  @override
  String get themeObsidian => 'โรงหนังออบซิเดียน';

  @override
  String get themeAurora => 'ออโรราไซแอน';

  @override
  String get themeSakura => 'ซากุระหมอก';

  @override
  String get themeCatppuccin => 'Catppuccin มอคค่า';

  @override
  String get themeTokyoNight => 'โตเกียวไนท์';

  @override
  String get themeNordFrost => 'นอร์ดฟรอสต์';

  @override
  String get themeRosePineDawn => 'โรสไพน์ดอว์น';

  @override
  String get themeEverforest => 'เอเวอร์ฟอเรสต์';

  @override
  String get sectionPlaybackStorage => 'นโยบายการลบและแคช';

  @override
  String get deleteMoveToTrashTitle => 'ย้ายไปที่ .swipe_trash (แนะนำ)';

  @override
  String get deleteMoveToTrashSubtitle => 'กู้คืนภายหลังหรือล้างจากถังขยะได้';

  @override
  String get deletePermanentTitle => 'ลบถาวรหลังยืนยัน';

  @override
  String get deletePermanentSubtitle =>
      'ลบออกจากเครื่องหรือ NAS โดยตรง ไม่สามารถกู้คืนได้';

  @override
  String get thumbnailCacheTitle => 'แคชภาพปก';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return 'แยกด้วย .nomedia · สูงสุด $cap · ใช้แล้ว $size MB';
  }

  @override
  String get clearCacheButton => 'ล้าง';

  @override
  String get cacheClearedSnack => 'ล้างแคชภาพปกแล้ว';

  @override
  String get sectionPrivacy => 'ความเป็นส่วนตัวและความปลอดภัย';

  @override
  String get privacyCurtainTitle => 'เบลอหน้าจอและหยุดชั่วคราวเมื่อสลับแอป';

  @override
  String get privacyCurtainSubtitle =>
      'เบลอหน้าจอทันทีเมื่อออกจากแอปเพื่อกันคนแอบดู';

  @override
  String get secureScreenTitle => 'กันแคปหน้าจอและซ่อนภาพตัวอย่าง';

  @override
  String get secureScreenSubtitle => 'ซ่อนภาพในหน้าสลับแอปของ Android';

  @override
  String get appLockTitle => 'ล็อกแอป (รหัส PIN)';

  @override
  String get appLockSubtitle => 'ขอปลดล็อกเมื่อเปิดแอปหรือกลับเข้าหน้าจอ';

  @override
  String get biometricTitle => 'อนุญาตลายนิ้วมือ / ใบหน้า';

  @override
  String get sectionAiEngine => 'AI วิเคราะห์วิดีโอและโมเดล';

  @override
  String get aiSubtitle =>
      'รองรับโมเดลมัลติโมดอล (ในเครื่องหรือ API ออนไลน์) เพื่อสร้างคำบรรยาย แท็ก และการค้นหาเชิงความหมาย';

  @override
  String get saveAndTestConnection => 'บันทึกและทดสอบการเชื่อมต่อ';

  @override
  String get testingConnection => 'กำลังทดสอบ…';

  @override
  String get favorite => 'ถูกใจ';

  @override
  String get favorited => 'ถูกใจแล้ว';

  @override
  String get notInterested => 'ไม่สนใจ';

  @override
  String get undoNotInterested => 'เลิกไม่สนใจ';

  @override
  String get markedNotInterestedSnack => 'ทำเครื่องหมายว่าไม่สนใจแล้ว';

  @override
  String get undoAction => 'เลิกทำ';

  @override
  String get manageTags => 'จัดการแท็ก';

  @override
  String get tagInputHint => 'ป้อนแท็ก (คั่นด้วยจุลภาค)…';

  @override
  String get addTagButton => 'เพิ่ม';

  @override
  String get saveButton => 'บันทึก';

  @override
  String get existingTagsTitle => 'แท็กที่มีอยู่';

  @override
  String get enterFullscreen => 'เต็มหน้าจอ';

  @override
  String get exitFullscreen => 'ออกเต็มหน้าจอ';

  @override
  String get exitClearScreen => 'แสดงปุ่มควบคุม';

  @override
  String get audioOnlyHeader => 'โหมดฟังเสียง · เล่นในพื้นหลัง';

  @override
  String get switchToVideo => 'กลับไปดูวิดีโอ';

  @override
  String get emptyFeedTitle => 'ยังไม่มีวิดีโอให้เล่น';

  @override
  String get emptyFeedSubtitle =>
      'ไปที่ «คลังสื่อ» เพื่อเพิ่มโฟลเดอร์ในเครื่องหรือแชร์ NAS (SMB) แล้วเริ่มรับชม';

  @override
  String get scanLocalNow => 'โหลดวิดีโอในเครื่องทันที';

  @override
  String get goToLibrary => 'ไปที่คลังสื่อ';

  @override
  String get viewsUnit => 'ครั้ง';

  @override
  String get libraryTitle => 'คลังสื่อ';

  @override
  String get localLibraryTitle => 'ในเครื่อง';

  @override
  String get networkLibraryTitle => 'เครือข่าย';

  @override
  String get allSources => 'ทุกแหล่ง';

  @override
  String get filterAll => 'ทั้งหมด';

  @override
  String get filterFavorites => 'ถูกใจ';

  @override
  String get filterDisliked => 'ไม่สนใจ';

  @override
  String get filterTrash => 'ถังรอเคลียร์';

  @override
  String get searchLibraryHint => 'ค้นหาชื่อเรื่องหรือแท็ก…';

  @override
  String get tagMatchAny => 'ตรงอย่างใดอย่างหนึ่ง';

  @override
  String get tagMatchAll => 'ตรงทั้งหมด';

  @override
  String get clearTagFilter => 'ล้างตัวกรองแท็ก';

  @override
  String get batchSelect => 'เลือกหลายรายการ';

  @override
  String get exitBatchSelect => 'ออกจากโหมดเลือก';

  @override
  String get selectAll => 'เลือกทั้งหมด';

  @override
  String get deselectAll => 'ยกเลิกทั้งหมด';

  @override
  String get restoreInterested => 'กู้คืนไปฟีดแนะนำ';

  @override
  String get deleteSelected => 'ลบที่เลือก';

  @override
  String get autoPlayNext => 'เล่นอัตโนมัติ';

  @override
  String get autoPlayNextHint => 'เลื่อนไปวิดีโอถัดไปอัตโนมัติเมื่อจบ';

  @override
  String get cleanupToTrash => 'เคลียร์ / ย้ายลงถังรอเคลียร์';

  @override
  String get tagFilterLabel => 'แท็ก';

  @override
  String get commonCancel => 'ยกเลิก';

  @override
  String get commonConfirm => 'ตกลง';

  @override
  String get commonSave => 'บันทึก';

  @override
  String get commonCopy => 'คัดลอก';

  @override
  String get commonClose => 'ปิด';

  @override
  String get commonDelete => 'ลบ';

  @override
  String get commonEdit => 'แก้ไข';

  @override
  String get commonAdd => 'เพิ่ม';

  @override
  String get commonRetry => 'ลองอีกครั้ง';

  @override
  String get commonDone => 'เสร็จสิ้น';

  @override
  String get commonReset => 'รีเซ็ต';

  @override
  String get commonClear => 'ล้าง';

  @override
  String get commonBack => 'กลับ';

  @override
  String get commonGotIt => 'เข้าใจแล้ว';

  @override
  String get commonUnknown => 'ไม่ทราบ';

  @override
  String get commonEnabled => 'เปิดอยู่';

  @override
  String get commonDisabled => 'ปิดอยู่';

  @override
  String get commonLoading => 'กำลังโหลด…';

  @override
  String get commonRefresh => 'รีเฟรช';

  @override
  String get commonSearch => 'ค้นหา';

  @override
  String get commonMore => 'เพิ่มเติม';

  @override
  String get commonOk => 'ตกลง';

  @override
  String get commonYes => 'ใช่';

  @override
  String get commonNo => 'ไม่';

  @override
  String get commonNever => 'ไม่มีวัน';

  @override
  String commonSeconds(String count) {
    return '$count วินาที';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'สมาชิก AIxPlayer Pro ตลอดชีพ';

  @override
  String get proHeroSubtitle =>
      'ซื้อครั้งเดียว · ใช้งานออฟไลน์ · ฟีเจอร์ใหม่ในอนาคตฟรี';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'เปิดใช้งานแล้ว: $tier (รหัส $id)';
  }

  @override
  String get proPromoBanner =>
      'โปรโมชันพิเศษ ¥4.9 (ปกติ ¥24.9) สิ้นสุดใน 3 เดือน ใช้งานตลอดชีพ';

  @override
  String get proBenefitsTitle => 'สิทธิพิเศษ Pro';

  @override
  String get proBenefitVaultTitle => 'ล็อกและซ่อนโฟลเดอร์ส่วนตัว';

  @override
  String get proBenefitVaultSub =>
      'เขียนไฟล์ .nomedia ให้เห็นเฉพาะใน AIxPlayer ไม่ขึ้นในอัลบั้มเครื่อง';

  @override
  String get proBenefitAiTitle => 'ชุดเครื่องมือ AI จัดระเบียบและค้นหา';

  @override
  String get proBenefitAiSub =>
      'ติดแท็กจากภาพอัตโนมัติ ค้นหาด้วยภาษาธรรมชาติ แนะนำอัจฉริยะ และเทมเพลต AI';

  @override
  String get proBenefitThemesTitle => '10 ธีมคัดสรรและปรับแต่งไอคอน';

  @override
  String get proBenefitThemesSub =>
      'ปลดล็อกธีม Catppuccin, Tokyo Night, Nord, Rosé Pine และไอคอนถูกใจแบบกำหนดเอง';

  @override
  String get proBenefitDownloadsTitle => 'ดาวน์โหลดสตรีมไม่จำกัดความเร็วสูง';

  @override
  String get proBenefitDownloadsSub =>
      'ปลดล็อกขีดจำกัดวันละ 3 ครั้ง รองรับโหลดหลายเธรดและโหลดต่อได้';

  @override
  String get proBenefitStatsTitle => 'รายงานเชิงลึกและล้างพื้นที่';

  @override
  String get proBenefitStatsSub =>
      'ตรวจหาวิดีโอซ้ำด้วยลายนิ้วมือ ล้างไฟล์ใหญ่ไม่ค่อยดู และรายงานรายวัน/เดือน/ปี';

  @override
  String get proBenefitPriorityTitle => 'ลำดับความสำคัญและสิทธิ์ทดลองเบต้า';

  @override
  String get proBenefitPrioritySub =>
      'พิจารณาข้อเสนอแนะสำคัญก่อนและทดลองฟีเจอร์ใหม่ก่อนใคร';

  @override
  String get proPromoSectionTitle => 'โปรโมชันซื้อขาดช่วงเปิดตัว';

  @override
  String get proPromoSectionSub =>
      'สิ้นสุดใน 3 เดือน ผู้ที่ซื้อแล้วใช้ได้ตลอดชีพไม่เก็บเพิ่ม';

  @override
  String get proPromoTag => 'โปรโมชัน';

  @override
  String get proPromoPermanentNote =>
      'ซื้อขาดตลอดชีพ · หลัง 3 เดือนกลับราคาปกติ ¥24.9';

  @override
  String get proPromoOriginalPrice => 'ราคาปกติ ¥24.9';

  @override
  String get proHowToBuyTitle => 'วิธีรับรหัสเปิดใช้งาน';

  @override
  String get proHowToBuyStepsZh =>
      '1. คัดลอกหมายเลขกลุ่ม QQ ทางการด้านล่างแล้วเข้าร่วม\n2. ติดต่อผู้ดูแลเพื่อรับรหัสเปิดใช้งาน (AIX-...)\n3. วางรหัสในแอปเพื่อปลดล็อกฟีเจอร์ Pro ทั้งหมดแบบออฟไลน์';

  @override
  String proOfficialQqGroup(String group) {
    return 'กลุ่ม QQ ทางการ: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'คัดลอกหมายเลขกลุ่ม QQ แล้ว: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'คัดลอกกลุ่ม QQ $group แล้ว ค้นหาใน QQ เพื่อเข้าร่วมและติดต่อผู้ดูแล';
  }

  @override
  String get proCopyQqBuyBtn => 'คัดลอกหมายเลขกลุ่ม QQ เพื่อซื้อ';

  @override
  String get proHowToBuyStepsIntl =>
      '1. คัดลอกหรือเข้าสู่คลัง GitHub ทางการด้านล่าง\n2. เปิด Issue เพื่อติดต่อผู้พัฒนาและขอรหัส Pro (AIX-...)\n3. นำรหัสมาวางในแอปเพื่อปลดล็อกฟีเจอร์ Pro แบบออฟไลน์';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'คัดลอกลิงก์ GitHub แล้ว: $url';
  }

  @override
  String get proCopyGithubBtn => 'คัดลอกลิงก์ GitHub เพื่อติดต่อผู้พัฒนา';

  @override
  String get proEnterExistingKeyBtn => 'มีรหัสแล้ว เปิดใช้งานทันที';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (ฟีเจอร์ Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '«$feature» เป็นฟีเจอร์เฉพาะ Pro การเล่นพื้นฐาน แท็กด้วยมือ อ่าน .nfo ธีมพื้นฐาน และดาวน์โหลดวันละ 3 ครั้งยังใช้ฟรี';
  }

  @override
  String get proFeatureDialogPromo =>
      'โปรโมชันซื้อขาดตลอดชีพ:\n· ราคาพิเศษ ¥4.9 (ปกติ ¥24.9)\n· สิ้นสุดใน 3 เดือนและกลับสู่ราคาปกติ';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'ติดต่อรับรหัสเปิดใช้งาน:\nกลุ่ม QQ: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'ติดต่อทาง GitHub เพื่อขอรหัสเปิดใช้งาน:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'ใส่รหัส';

  @override
  String get proBuyCodeBtn => 'ซื้อรหัส';

  @override
  String get proActivateDialogTitle => 'เปิดใช้งาน AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'วางรหัสออฟไลน์ที่ขึ้นต้นด้วย AIX- เพื่อปลดล็อกฟีเจอร์ Pro ทั้งหมด';

  @override
  String get proActivateEmptyErr =>
      'กรุณาป้อนรหัสเปิดใช้งาน (ขึ้นต้นด้วย AIX-)';

  @override
  String get proActivateInvalidErr =>
      'รหัสไม่ถูกต้อง หมดอายุ หรือรูปแบบผิด กรุณาตรวจสอบแล้วลองใหม่';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'เปิดใช้งาน $tier แล้ว (รหัส $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'ยังไม่มีรหัส? โปรโมชันตลอดชีพ ¥4.9 (ปกติ ¥24.9 สิ้นสุดใน 3 เดือน) เข้าร่วมกลุ่ม QQ $group เพื่อติดต่อผู้ดูแล';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'ยังไม่มีรหัสเปิดใช้งาน? ติดต่อผู้พัฒนาทาง GitHub ($url) เพื่อขอรหัส Pro ตลอดชีพ';
  }

  @override
  String get proActivateBuyRowBtn => 'ซื้อรหัส · ดูสิทธิประโยชน์และราคา Pro';

  @override
  String get proClearLicenseBtn => 'ล้างสิทธิ์การใช้งาน';

  @override
  String get proActivateNowBtn => 'เปิดใช้งานทันที';

  @override
  String get proTierFounder50 => 'สมาชิกผู้ก่อตั้งชุดแรก';

  @override
  String get proTierEarly100 => 'สมาชิกผู้ก่อตั้ง Early Bird';

  @override
  String get proTierEarly300 => 'สมาชิก Early Bird ตลอดชีพ';

  @override
  String get proTierEarly500 => 'สมาชิกสิทธิ์พิเศษตลอดชีพ';

  @override
  String get proTierDefault => 'สมาชิก Pro ตลอดชีพ';

  @override
  String get speedQualityLatencyOnly => 'ทดสอบเฉพาะความหน่วงแล้ว';

  @override
  String get speedQualityUltra => 'เร็วมาก (เล่น 4K ลื่นไหล)';

  @override
  String get speedQualitySmooth => 'ลื่นไหล (เล่น 1080p / 4K สบาย)';

  @override
  String get speedQualityGood => 'ดี (เล่น 1080p ลื่น)';

  @override
  String get speedQualitySlow => 'ช้า (บิตเรตสูงอาจกระตุก)';

  @override
  String get cacheStrategyInstant => 'แคชทันที';

  @override
  String get cacheStrategyBalanced => 'สมดุลอัจฉริยะ';

  @override
  String get cacheStrategyDeepWatch => 'แคชเมื่อดูลึก (ค่าเริ่มต้น)';

  @override
  String get cacheStrategyDisabled => 'สตรีมอย่างเดียวไม่แคช';

  @override
  String get cacheStrategyInstantDesc =>
      'เริ่มแคชทันทีที่เล่น เหมาะกับ Wi-Fi ความเร็วสูง';

  @override
  String get cacheStrategyBalancedDesc =>
      'แคชเมื่อดู ≥ 5 วินาที หรือ ≥ 30% ลดการเปลืองพื้นที่';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'แคชเมื่อดู ≥ 15 วินาที หรือ ≥ 60% ประหยัดพื้นที่มากขึ้น';

  @override
  String get cacheStrategyDisabledDesc =>
      'สตรีมสดเท่านั้น ไม่ใช้พื้นที่แคชในเครื่อง';

  @override
  String get cacheRetention1Day => '1 วัน';

  @override
  String get cacheRetention3Days => '3 วัน';

  @override
  String get cacheRetention7Days => '7 วัน (ค่าเริ่มต้น)';

  @override
  String get cacheRetention30Days => '30 วัน';

  @override
  String get cacheRetentionForever => 'เก็บถาวร';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (ค่าเริ่มต้น)';

  @override
  String get cacheTriggerAuto => 'แคชอัตโนมัติ';

  @override
  String get cacheTriggerManual => 'แคชด้วยตนเอง';

  @override
  String get cachePausedDownload => 'พักการดาวน์โหลดแล้ว';

  @override
  String get cacheCanceledDownload => 'ยกเลิกการดาวน์โหลดแล้ว';

  @override
  String get aiModeStrict => 'จำกัดเฉพาะที่มีอยู่';

  @override
  String get aiModePreferExisting => 'เน้นที่มีอยู่ + เสริมเล็กน้อย';

  @override
  String get aiModeFree => 'สร้างอิสระ';

  @override
  String get aiModeStrictDesc =>
      'ใช้เฉพาะแท็กที่กำหนดไว้ในหมวดที่เลือก ไม่สร้างแท็กใหม่เอง';

  @override
  String get aiModePreferExistingDesc =>
      'เน้นแท็กที่มีอยู่ก่อน และเพิ่มใหม่ 1–2 แท็กเฉพาะที่ขาดจริง ๆ';

  @override
  String get aiModeFreeDesc =>
      'ให้ AI สร้างแท็กได้อย่างอิสระจากภาพและชื่อวิดีโอ';

  @override
  String get portraitAutoClear1s => '1 วินาที';

  @override
  String get portraitAutoClear3s => '3 วินาที (ค่าเริ่มต้น)';

  @override
  String get portraitAutoClear5s => '5 วินาที';

  @override
  String get portraitAutoClear10s => '10 วินาที';

  @override
  String get portraitAutoClearNever => 'ไม่ซ่อนเลย';

  @override
  String get favIconHeart => 'หัวใจนุ่ม';

  @override
  String get favIconStar => 'ดาวมน';

  @override
  String get favIconBookmark => 'ริบบิ้นบุ๊กมาร์ก';

  @override
  String get favIconDiamond => 'เพชรระยิบ';

  @override
  String get favIconSparkle => 'ประกายดาว';

  @override
  String get favIconCustom => 'ไอคอนกำหนดเอง';

  @override
  String get favIconHidden => 'ซ่อนไอคอน';

  @override
  String get edgeSpeedTiered => 'แถบแนวตั้งแบ่งระดับ (แนะนำ)';

  @override
  String get edgeSpeedCapsule => 'แถบแคปซูลหนา';

  @override
  String get edgeSpeedTieredDesc =>
      'แสดง 2x / 1.5x / 1.25x / 1x / 0.75x ชัดเจน กดโดยไม่ต้องมองง่าย';

  @override
  String get edgeSpeedCapsuleDesc =>
      'แถบแคปซูลโปร่งใสบังภาพน้อย ซ่อนเองใน 1 วินาที';

  @override
  String get edgeActionVariableSpeed => 'แถบปรับหลายความเร็ว';

  @override
  String get edgeActionFixed2xLock => 'เร่ง 2x คงที่ (เลื่อนลงเพื่อล็อก)';

  @override
  String get edgeActionMenu => 'เปิดเมนูการเล่น';

  @override
  String get edgeActionDeleteSlide => 'ลบวิดีโอปัจจุบัน (เลื่อนเพื่อยืนยัน)';

  @override
  String get edgeActionFixed2xLockShort => 'เร่ง 2x คงที่';

  @override
  String get edgeActionMenuShort => 'เมนูการเล่น';

  @override
  String get edgeActionDeleteSlideShort => 'เลื่อนลบ';

  @override
  String get edgeActionVariableSpeedDesc =>
      'กดค้างเพื่อเปิดแถบ 5 ความเร็ว เลื่อนขึ้น/ลงแล้วปล่อย';

  @override
  String get edgeActionFixed2xLockDesc =>
      'กดค้างเพื่อเร่ง 2x เลื่อนลงไปที่แม่กุญแจเพื่อล็อก ปล่อยทันทีเพื่อกลับปกติ';

  @override
  String get edgeActionMenuDesc => 'เปิดเมนูตัวเลือกการเล่นจากขอบใดก็ได้';

  @override
  String get edgeActionDeleteSlideDesc =>
      'กดค้างจะมีฟองลบข้างนิ้วโป้ง เลื่อนเข้าไปแล้วปล่อยเพื่อลบ';

  @override
  String get videoFitContain => 'พอดีจอ';

  @override
  String get videoFitCover => 'เต็มหน้าจอ';

  @override
  String get videoFitFill => 'ยืดเต็มจอ';

  @override
  String get libBrowseFolder => 'โฟลเดอร์';

  @override
  String get libBrowseGrid2 => 'กริด 2 คอลัมน์';

  @override
  String get libBrowseGrid3 => 'กริด 3 คอลัมน์';

  @override
  String get libBrowseList => 'รายการละเอียด';

  @override
  String get feedSourceAll => 'วิดีโอทั้งหมด';

  @override
  String get feedSourceLocalOnly => 'เฉพาะในเครื่อง';

  @override
  String get feedSourceNetworkOnly => 'เฉพาะเครือข่าย';

  @override
  String get feedSourceCustom => 'แหล่งที่กำหนดเอง';

  @override
  String get feedSourceAllDesc => 'รวมวิดีโอทั้งจากในเครื่องและเครือข่าย';

  @override
  String get feedSourceLocalOnlyDesc =>
      'แสดงเฉพาะวิดีโอในเครื่องและโฟลเดอร์ที่เลือก';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'แสดงเฉพาะวิดีโอจาก SMB / WebDAV / ฟีดเครือข่าย';

  @override
  String get feedSourceCustomDesc => 'แสดงเฉพาะแหล่งข้อมูลที่ติ๊กเลือก';

  @override
  String get netThumbAlways => 'ดึงปกอัตโนมัติเสมอ';

  @override
  String get netThumbCachedOnly => 'ดึงตามการใช้งาน (แนะนำ)';

  @override
  String get netThumbDisabled => 'ปิดปกเครือข่าย';

  @override
  String get netThumbAlwaysDesc =>
      'ดึงภาพปกของวิดีโอที่มองเห็นอัตโนมัติขณะเรียกดูและเล่น';

  @override
  String get netThumbCachedOnlyDesc =>
      'ไม่ดึงในพื้นหลัง บันทึกปกเมื่อแคชแล้วหรือเล่นครบ 3 วินาที';

  @override
  String get netThumbDisabledDesc =>
      'ไม่ดึงปกวิดีโอเครือข่าย แสดงเฉพาะภาพตัวอย่างเริ่มต้น';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (ค่าเริ่มต้น)';

  @override
  String get iosDestAsk => 'ถามทุกครั้งที่ดาวน์โหลด';

  @override
  String get iosDestAskDesc => 'เลือกที่บันทึกก่อนดาวน์โหลดทุกครั้ง';

  @override
  String get iosDestPhotos => 'อัลบั้มรูปภาพ';

  @override
  String get iosDestPhotosDesc => 'ดูได้ทันทีในแอป «รูปภาพ» ของ iPhone';

  @override
  String get iosDestFiles => 'แอปไฟล์ · AIxPlayer';

  @override
  String get iosDestFilesDesc => 'บันทึกในโฟลเดอร์แอป ไม่เพิ่มเข้าอัลบั้มรูป';

  @override
  String get iosDestPrivate => 'เห็นเฉพาะใน AIxPlayer';

  @override
  String get iosDestPrivateDesc => 'บันทึกในโฟลเดอร์ส่วนตัว ลบแอปแล้วไฟล์จะหาย';

  @override
  String get iosDestDialogTitle => 'เลือกตำแหน่งบันทึก';

  @override
  String get iosDestRemember => 'จำตัวเลือกของฉัน';

  @override
  String get dupReasonFingerprint => 'ขนาดและลายนิ้วมือต้น-ท้ายตรงกันทั้งหมด';

  @override
  String get dupReasonNameSize => 'ชื่อไฟล์และขนาดตรงกันทั้งหมด';

  @override
  String get dupReasonSimilarTitle =>
      'ชื่อมาตรฐานเหมือนกัน (อาจคนละความชัดหรือสำเนา)';

  @override
  String get updateErrRateLimited =>
      'เรียก GitHub ถี่เกินไป กรุณาลองใหม่ภายหลัง';

  @override
  String updateErrHttp(String code) {
    return 'ตรวจสอบล้มเหลว (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'ไม่สามารถอ่านหมายเลขเวอร์ชันได้';

  @override
  String get updateErrTimeout => 'หมดเวลาเชื่อมต่อ อาจเข้าถึง GitHub ไม่ได้';

  @override
  String get updateErrParse => 'วิเคราะห์ข้อมูลเวอร์ชันล้มเหลว';

  @override
  String get updateErrNetwork => 'เครือข่ายผิดพลาด อาจเข้าถึง GitHub ไม่ได้';

  @override
  String get updateUnknownVersion => 'ไม่ทราบเวอร์ชัน';

  @override
  String get updateDlUnsupported => 'แพลตฟอร์มนี้ไม่รองรับการติดตั้ง APK ในแอป';

  @override
  String get updateDlUnsupportedWeb => 'Web ไม่รองรับการดาวน์โหลด/ติดตั้ง APK';

  @override
  String updateDlFailedHttp(String code) {
    return 'ดาวน์โหลดล้มเหลว (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'ไฟล์ที่ดาวน์โหลดว่างเปล่า';

  @override
  String get updateDlCanceled => 'ยกเลิกการดาวน์โหลดแล้ว';

  @override
  String get privacyBiometricReason =>
      'ยืนยันลายนิ้วมือหรือใบหน้าเพื่อปลดล็อก AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer ถูกล็อก';

  @override
  String get privacyLockSubtitle => 'ป้อนรหัส PIN หรือใช้ชีวมิติเพื่อปลดล็อก';

  @override
  String get privacyPinHint => 'ป้อนรหัส PIN';

  @override
  String get privacyPinWrong => 'รหัส PIN ไม่ถูกต้อง ลองใหม่อีกครั้ง';

  @override
  String get privacyUnlockBtn => 'ปลดล็อก';

  @override
  String get privacyBiometricBtn => 'ปลดล็อกด้วยลายนิ้วมือ / ใบหน้า';

  @override
  String get privacyVaultUnavailableWeb => 'โหมด Web ไม่รองรับการซ่อนโฟลเดอร์';

  @override
  String get defaultLocalSourceName => 'คลังสื่อในเครื่อง (ค่าเริ่มต้น)';

  @override
  String get defaultBrowserDownloadTag => 'ดาวน์โหลดจากเบราว์เซอร์';

  @override
  String get folderHideInvalidPath => 'เส้นทางโฟลเดอร์ไม่ถูกต้อง';

  @override
  String get folderHideWebUnsupported =>
      'โหมด Web ไม่รองรับการซ่อนจากอัลบั้มเครื่อง';

  @override
  String get folderHideSimulated =>
      'ทำเครื่องหมายซ่อนแล้ว (จำลองบนแพลตฟอร์มที่ไม่ใช่มือถือ)';

  @override
  String get folderUnhideDone => 'ยกเลิกการซ่อนแล้ว';

  @override
  String get folderHideCleared => 'ล้างสถานะการซ่อนแล้ว';

  @override
  String get folderHideNoNativeResult => 'ช่องทางเนทีฟไม่ส่งผลลัพธ์กลับ';

  @override
  String get folderHideIosHint =>
      'iOS ไม่รองรับการซ่อนด้วย .nomedia กรุณาเปิดล็อกแอป (Face ID) ในการตั้งค่า';

  @override
  String get folderHideRecorded => 'บันทึกโฟลเดอร์ที่ซ่อนแล้ว';

  @override
  String get folderUnhideRecorded => 'ยกเลิกโฟลเดอร์ที่ซ่อนแล้ว';

  @override
  String get folderHideFailed => 'เปลี่ยนสถานะการซ่อนโฟลเดอร์ไม่ได้';

  @override
  String llmTestConnected(String code) {
    return 'เชื่อมต่อสำเร็จ (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'เซิร์ฟเวอร์ตอบรหัสผิดปกติ: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'เชื่อมต่อล้มเหลว: $error';
  }

  @override
  String get errNetworkOpenStream => 'ไม่สามารถเปิดสตรีมวิดีโอเครือข่ายได้';

  @override
  String get errNetworkEmptyStream => 'สตรีมวิดีโอว่างเปล่า';

  @override
  String errSmbConnectFailed(String detail) {
    return 'เชื่อมต่อ SMB ล้มเหลว: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'ยืนยันตัวตน SMB ล้มเหลว ตรวจสอบชื่อผู้ใช้และรหัสผ่าน';

  @override
  String get errSmbShareNotFound => 'ไม่พบโฟลเดอร์แชร์ SMB ที่ระบุ';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'เชื่อมต่อ WebDAV ล้มเหลว: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'ยืนยันตัวตน WebDAV ล้มเหลว ตรวจสอบบัญชีหรือโทเค็น';

  @override
  String get errWebdavNotFound => 'ไม่พบเส้นทาง WebDAV (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'เชื่อมต่อ NFS ล้มเหลว: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'เมานต์ NFS ล้มเหลว ตรวจสอบพาธส่งออกและสิทธิ์';

  @override
  String get errSourceTimeout =>
      'หมดเวลาเชื่อมต่อ ตรวจสอบเครือข่ายหรือที่อยู่เซิร์ฟเวอร์';

  @override
  String errGenericFailed(String detail) {
    return 'ดำเนินการล้มเหลว: $detail';
  }

  @override
  String get brwSiteBingSearch => 'ค้นหา Bing';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'ลบบุ๊กมาร์กแล้ว';

  @override
  String get brwBookmarkAdded => 'เพิ่มในบุ๊กมาร์กแล้ว';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'เพิ่มในกลุ่ม «$folder» แล้ว';
  }

  @override
  String get brwSniffedTag => 'ดักจับจากเบราว์เซอร์';

  @override
  String get brwSniffedSourceName => 'สื่อที่ดักจับจากเบราว์เซอร์';

  @override
  String get brwSavedToNetworkLib => 'บันทึกไปที่ «คลังสื่อ → เครือข่าย» แล้ว';

  @override
  String get brwDailyLimitTitle => 'ดาวน์โหลดครบโควตาวันนี้แล้ว';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'เวอร์ชันฟรีดาวน์โหลดได้วันละ $limit ครั้ง (ใช้ไป $usedToday/$limit) รีเซ็ตเวลา 0:00 น. การเล่นออนไลน์และบันทึกเข้าคลังเครือข่ายไม่จำกัด อัปเกรดเป็น Pro เพื่อดาวน์โหลดไม่จำกัด';
  }

  @override
  String get brwViewProBenefits => 'ดูสิทธิพิเศษ Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'เริ่มดาวน์โหลดไปยัง $target…';
  }

  @override
  String get brwViewProgress => 'ดูความคืบหน้า';

  @override
  String brwDownloadedTo(String target) {
    return 'ดาวน์โหลดไปยัง $target แล้ว';
  }

  @override
  String get brwPlayNow => 'เล่นทันที';

  @override
  String brwDownloadInterrupted(String error) {
    return 'ดาวน์โหลดสะดุด (โหลดต่อได้ในหน้างาน): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'ส่งออกไฟล์บุ๊กมาร์ก Chrome';

  @override
  String get brwBookmarksExported =>
      'ส่งออกบุ๊กมาร์กแล้ว (นำเข้า Chrome/Edge ได้)';

  @override
  String get brwBookmarksCopiedHtml => 'คัดลอก HTML บุ๊กมาร์ก Chrome แล้ว';

  @override
  String get brwImportBookmarksDialogTitle =>
      'นำเข้าไฟล์ HTML บุ๊กมาร์ก Chrome / Edge';

  @override
  String get brwImportNoValidBookmarks => 'ไม่พบบุ๊กมาร์กที่ถูกต้องในไฟล์';

  @override
  String brwBookmarksImportedCount(String count) {
    return 'นำเข้าบุ๊กมาร์กใหม่ $count รายการแล้ว';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'บุ๊กมาร์ก ($count)';
  }

  @override
  String get brwImportBtn => 'นำเข้า';

  @override
  String get brwExportChromeBtn => 'ส่งออก Chrome';

  @override
  String brwAllCount(String count) {
    return 'ทั้งหมด ($count)';
  }

  @override
  String get brwUngrouped => 'ไม่จัดกลุ่ม';

  @override
  String get brwBookmarksEmpty =>
      'ยังไม่มีบุ๊กมาร์ก แตะดาวในแถบที่อยู่เพื่อบันทึก';

  @override
  String get brwBookmarkFolderEmpty => 'กลุ่มนี้ยังไม่มีบุ๊กมาร์ก';

  @override
  String get brwMoveFolderTooltip => 'ย้ายกลุ่ม';

  @override
  String brwHistorySheetTitle(String count) {
    return 'ประวัติการเข้าชม ($count)';
  }

  @override
  String get brwClearAll => 'ล้างทั้งหมด';

  @override
  String get brwHistoryEmpty => 'ยังไม่มีประวัติการเข้าชม';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] เรียกใช้ Eruda ล้มเหลว: $error';
  }

  @override
  String get brwOpenPageFirstForScript => 'กรุณาเปิดหน้าเว็บก่อนรันสคริปต์';

  @override
  String brwScriptRanOnPage(String name) {
    return 'รัน «$name» บนหน้านี้แล้ว';
  }

  @override
  String get brwHome => 'หน้าแรก';

  @override
  String get brwHomeSearchHint => 'ค้นหาหรือป้อน URL';

  @override
  String get brwGoTooltip => 'ไป';

  @override
  String get brwFrequentSites => 'เว็บที่ใช้บ่อย';

  @override
  String get brwMyBookmarks => 'บุ๊กมาร์กของฉัน';

  @override
  String get brwManageExport => 'จัดการ / ส่งออก';

  @override
  String get brwNavBack => 'ย้อนกลับ';

  @override
  String get brwNavForward => 'ไปข้างหน้า';

  @override
  String get brwStopLoading => 'หยุดโหลด';

  @override
  String get brwMenuTooltip => 'เมนูเบราว์เซอร์';

  @override
  String get brwMenuBookmarks => 'บุ๊กมาร์ก';

  @override
  String get brwMenuHistory => 'ประวัติ';

  @override
  String get brwMenuDownloads => 'งานดาวน์โหลด';

  @override
  String get brwMenuUserscripts => 'สคริปต์ Via';

  @override
  String get brwAdblockOn => 'กันโฆษณา: เปิด';

  @override
  String get brwAdblockOff => 'กันโฆษณา: ปิด';

  @override
  String get brwAddBookmark => 'เพิ่มบุ๊กมาร์ก';

  @override
  String get brwReloadPage => 'โหลดซ้ำ';

  @override
  String get brwBackToHome => 'กลับหน้าแรก';

  @override
  String get brwAddressBarHint => 'ป้อน URL หรือคำค้นหา';

  @override
  String get brwUnbookmarkTooltip => 'ลบบุ๊กมาร์ก';

  @override
  String get brwBookmarkTooltip => 'เพิ่มบุ๊กมาร์ก';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'กำลังโหลด ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'กำลังโหลด ($count): $title · $size';
  }

  @override
  String get brwView => 'ดู';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'โหลดหน้าเว็บไม่สำเร็จ: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'กลับหน้าแรก';

  @override
  String brwFoundVideosCount(String count) {
    return 'พบวิดีโอ $count รายการ';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return 'ดักจับวิดีโอได้ $count รายการ';
  }

  @override
  String get brwProbingDurationSize => 'กำลังตรวจความยาวและขนาด…';

  @override
  String get brwNoSniffedVideos => 'ยังไม่พบวิดีโอที่ดาวน์โหลดได้';

  @override
  String get brwRenameFileTooltip => 'เปลี่ยนชื่อไฟล์';

  @override
  String get brwProbing => 'กำลังตรวจ…';

  @override
  String brwVariantHighest(String label) {
    return '$label (ชัดสุด)';
  }

  @override
  String get brwPlay => 'เล่น';

  @override
  String get brwDownload => 'ดาวน์โหลด';

  @override
  String get brwCustomFileNameTitle => 'กำหนดชื่อไฟล์';

  @override
  String get brwDownloadFileNameLabel => 'ชื่อไฟล์ (ไม่รวมนามสกุล)';

  @override
  String get brwSelectedFileEmpty => 'ไฟล์ที่เลือกว่างเปล่า';

  @override
  String brwScriptImported(String name) {
    return 'นำเข้าสคริปต์แล้ว: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'นำเข้าล้มเหลว: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'จัดการสคริปต์ Via / ผู้ใช้ ($count)';
  }

  @override
  String get brwErudaTitle => 'ดีบั๊กหน้าเว็บ (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'โหลดผ่าน CDN ตามต้องการ แสดงปุ่มลอยสำหรับดีบั๊ก';

  @override
  String get brwRun => 'รัน';

  @override
  String get brwPasteUserscriptLabel =>
      'วางสคริปต์ JS (รองรับ // ==UserScript==)';

  @override
  String get brwImportFile => 'นำเข้าไฟล์';

  @override
  String get brwAddScript => 'เพิ่มสคริปต์';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'บันทึกคอนโซล ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'ยังไม่มีบันทึก (ผลลัพธ์ console และข้อผิดพลาดจะแสดงที่นี่)';

  @override
  String get brwEditScriptTitle => 'แก้ไขสคริปต์';

  @override
  String get brwScriptNameLabel => 'ชื่อสคริปต์';

  @override
  String get brwScriptMatchesLabel => 'กฎจับคู่ (คั่นด้วยจุลภาค เช่น *://*/*)';

  @override
  String get brwScriptCodeLabel => 'โค้ด JS';

  @override
  String get brwNameLabel => 'ชื่อ';

  @override
  String get brwFolderInputLabel =>
      'กลุ่ม (เว้นว่างเพื่อไม่จัดกลุ่ม หรือใส่ชื่อใหม่)';

  @override
  String get brwMoveBookmarkFolderTitle => 'ย้ายกลุ่มบุ๊กมาร์ก';

  @override
  String get brwFolderNameInputLabel => 'ชื่อกลุ่ม (เว้นว่าง = ไม่จัดกลุ่ม)';

  @override
  String get brwOpenWindowTitle => 'เปิดหน้าต่าง';

  @override
  String get brwCloseWindowTooltip => 'ปิดหน้าต่าง';

  @override
  String get feedModeSequential => 'เล่นตามลำดับ';

  @override
  String get feedModeListLoop => 'วนซ้ำรายการ';

  @override
  String get feedModeSingleLoop => 'วนซ้ำวิดีโอเดียว';

  @override
  String get feedModeShuffleNoRepeat => 'สุ่มไม่ซ้ำ';

  @override
  String get feedModeSmartRecommend => 'แนะนำอัจฉริยะ';

  @override
  String get feedModeUnwatchedRecommend => 'แนะนำที่ยังไม่ดู';

  @override
  String get feedDefaultLocalSourceName => 'คลังสื่อในเครื่อง (ค่าเริ่มต้น)';

  @override
  String get feedAiNotConfiguredTitle => 'ยังไม่ได้ตั้งค่า AI';

  @override
  String get feedAiNotConfiguredContent =>
      'ยังไม่ได้ตั้งค่า AI กรุณาไปตั้งค่าก่อนใช้งาน';

  @override
  String get feedAiGoToSettingsBtn => 'ไปตั้งค่า';

  @override
  String get feedIntroTitle => 'เคล็ดลับการรับชม';

  @override
  String get feedIntroContent =>
      '· กดค้างที่หน้าจอเพื่อเปลี่ยน «แหล่งเนื้อหาฟีด» (เจาะจงโฟลเดอร์เครื่องหรือ NAS ได้) ความเร็ว รายละเอียด ความสว่าง และเพิ่มเสียง 200%\n· กดค้างเพื่อเร่งความเร็วและเลื่อนลงโซนล็อกด้านล่างเพื่อล็อก/ปลดล็อก';

  @override
  String get feedIntroDontShowAgain => 'ไม่ต้องแสดงอีก';

  @override
  String get feedIntroConfirm => 'ตกลง';

  @override
  String get feedLocalCacheDeleted => 'ลบแคชในเครื่องแล้ว';

  @override
  String get feedLocalCacheStarted => 'เริ่มแคชในเครื่องในพื้นหลังแล้ว';

  @override
  String get feedAlreadyDownloadedPermanent => 'วิดีโอนี้ดาวน์โหลดถาวรไว้แล้ว';

  @override
  String get feedPromotingCacheToDownload =>
      'กำลังย้ายแคชเป็นไฟล์ดาวน์โหลดถาวร…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'บันทึกถาวรที่ $dest แล้ว';
  }

  @override
  String get feedPromoteFailedRetry => 'ย้ายไม่สำเร็จ กรุณาลองใหม่';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'เริ่มดาวน์โหลดถาวรไปยัง $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'เล่นต่อจาก $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'ฟีดแนะนำอัจฉริยะด้วย AI';

  @override
  String get feedProSmartRecommendDesc =>
      'ฟีดแนะนำ AI มีให้ใช้ใน Pro การเล่นตามลำดับ วนซ้ำ และสุ่มไม่ซ้ำใช้ฟรี';

  @override
  String get feedProAiEnrichTitle => 'AI วิเคราะห์และติดแท็กอัตโนมัติ';

  @override
  String get feedProAiEnrichDesc =>
      'การวิเคราะห์ภาพด้วย AI และติดแท็กอัตโนมัติมีใน Pro แท็กด้วยมือและ .nfo ใช้ฟรี';

  @override
  String get feedCastSystemHint =>
      'เปิด «ส่งหน้าจอไร้สาย / สะท้อนหน้าจอ» ในการตั้งค่าระบบ';

  @override
  String get feedAiEnriching => 'กำลังวิเคราะห์และสร้างแท็ก…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source เสร็จสิ้น: สร้าง $count แท็ก';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'วิเคราะห์/ดึงข้อมูลล้มเหลว: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'ยืนยันลบถาวร?';

  @override
  String feedDeletePermanentContent(String title) {
    return 'จะลบ «$title» ถาวร การลบบน SMB ไม่ลงถังขยะและกู้คืนไม่ได้';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'ลบถาวร';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'ไม่พบไฟล์แล้ว ล้างรายการตกค้าง: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm => 'ลบล้มเหลว: ไม่มีไฟล์หรือไม่มีสิทธิ์';

  @override
  String feedDeletePermanentDone(String title) {
    return 'ลบถาวรแล้ว: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'ลบล้มเหลว: $error';
  }

  @override
  String get feedTrashCanceled => 'ยกเลิกการเคลียร์ ไม่ได้ย้ายวิดีโอ';

  @override
  String feedTrashFailed(String error) {
    return 'เคลียร์ล้มเหลว: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'ย้ายลงถังรอเคลียร์แล้ว: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'เลิกทำล้มเหลว: $error';
  }

  @override
  String get feedUnfavoritedToast => 'ยกเลิกถูกใจแล้ว';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'เครือข่ายช้า · แนะนำราว $speed กดค้างเพื่อแคชได้';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'เครือข่ายช้า · เปลี่ยนเครือข่ายหรือกดค้างเพื่อแคช';

  @override
  String get feedVideoLoadFailed => 'โหลดวิดีโอล้มเหลว';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'โหลดวิดีโอล้มเหลว: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'ไม่สามารถเล่นวิดีโอเครือข่ายได้ ตรวจสอบอินเทอร์เน็ตหรือเซิร์ฟเวอร์';

  @override
  String get feedReloadVideo => 'โหลดใหม่';

  @override
  String get feedUnlockScreenTooltip => 'ปลดล็อกหน้าจอ';

  @override
  String get feedLockScreenTooltip => 'ล็อกหน้าจอ';

  @override
  String get feedSpeedLabel => 'ความเร็ว';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'AI แนะนำ · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'ไม่มีวิดีโอที่เล่นได้';

  @override
  String get feedSourceSummaryAll => 'วิดีโอทั้งหมด (เครื่อง + เครือข่าย)';

  @override
  String get feedSourceSummaryCustomEmpty => 'กำหนดเอง (ยังไม่เลือก)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'กำหนดเอง ($sources แหล่ง · $folders โฟลเดอร์)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'กำหนดเอง (เลือก $count แหล่ง)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'กำหนดเอง: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'กำหนดเอง: $names และรวม $count แหล่ง';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(โฟลเดอร์หลัก)';

  @override
  String get feedSourceSheetTitle => 'แหล่งเนื้อหาฟีด';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'เลือกแหล่งและโฟลเดอร์ ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'ไม่เลือกทั้งหมด';

  @override
  String get feedSourceNoConfigured =>
      'ยังไม่มีแหล่งข้อมูล กรุณาไปที่ «คลังสื่อ» เพื่อสแกนเครื่องหรือเพิ่มเครือข่าย';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · ทุกโฟลเดอร์';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · จำกัด $count โฟลเดอร์';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'ย่อโฟลเดอร์';

  @override
  String get feedSourceExpandFoldersTooltip => 'เลือกโฟลเดอร์แบบต้นไม้';

  @override
  String get feedSourceCollapseAll => 'ย่อทั้งหมด';

  @override
  String get feedSourceExpandAll => 'ขยายทั้งหมด';

  @override
  String get feedSourceRestoreAllFolders => 'คืนค่าทุกโฟลเดอร์';

  @override
  String get feedOptFavoriteTapToCancel => 'แตะเพื่อยกเลิก';

  @override
  String get feedOptNotFavorited => 'ยังไม่ถูกใจ';

  @override
  String get feedOptAiEnrichTitle => 'AI วิเคราะห์ / ติดแท็ก';

  @override
  String get feedOptCachedDeleteTitle => 'แคชในเครื่องแล้ว · ลบแคช';

  @override
  String get feedOptCacheToLocalTitle => 'แคชลงเครื่อง';

  @override
  String get feedOptCachedBadge => 'แคชแล้ว';

  @override
  String get feedOptTempCleanableBadge => 'ชั่วคราว';

  @override
  String get feedOptDownloadedTitle => 'ดาวน์โหลดถาวรในอัลบั้มแล้ว';

  @override
  String get feedOptDownloadingTitle => 'กำลังดาวน์โหลดถาวรลงอัลบั้ม…';

  @override
  String get feedOptPromoteCacheTitle => 'ย้ายแคชเป็นดาวน์โหลดถาวร';

  @override
  String get feedOptDownloadPermanentTitle => 'ดาวน์โหลดลงอัลบั้ม (ถาวร)';

  @override
  String get feedOptDownloadedBadge => 'โหลดแล้ว';

  @override
  String get feedOptDownloadingBadge => 'กำลังโหลด';

  @override
  String get feedOptQuickPromoteBadge => 'ย้ายไว';

  @override
  String get feedOptExemptCleanBadge => 'ไม่ถูกล้าง';

  @override
  String get feedOptVideoDetailsTitle => 'รายละเอียดวิดีโอ';

  @override
  String get feedOptVideoDetailsTrailing => 'โคเดก / ความละเอียด / บิตเรต';

  @override
  String get feedOptBrightnessTitle => 'ความสว่าง';

  @override
  String get feedOptResetDefault => 'ค่าเริ่มต้น';

  @override
  String get feedOptVolumeTitle => 'ระดับเสียง';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (บูสต์)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'บูสต์ $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'สัดส่วนภาพ';

  @override
  String get feedOptVideoZoomTitle => 'ซูมหน้าจอ';

  @override
  String get feedOptPlaybackOrderTitle => 'ลำดับการเล่น';

  @override
  String get feedOptCastTitle => 'ส่งหน้าจอ';

  @override
  String get feedOptCastTrailing => 'ตั้งค่าส่งหน้าจอไร้สาย';

  @override
  String get feedOptAudioOnlyTitle => 'โหมดฟังเสียง';

  @override
  String get feedOptAudioOnlyOnTrailing => 'เปิดอยู่ (แตะเพื่อปิด)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'ฟังพื้นหลัง / ประหยัดแบต';

  @override
  String get feedOptClearScreenTitle => 'หน้าจอโล่ง';

  @override
  String get feedOptRotateScreenTitle => 'หมุนหน้าจอ';

  @override
  String get feedOptClearScreenOffTrailing => 'ซ่อนปุ่มและข้อความ';

  @override
  String get feedDetailsSourceLocal => 'คลังในเครื่อง';

  @override
  String get feedDetailsSourceSmb => 'แชร์ SMB ในวง LAN';

  @override
  String get feedDetailsSourceWebdav => 'คลัง WebDAV ระยะไกล';

  @override
  String get feedDetailsSourceNfs => 'แชร์ NFS ในวง LAN';

  @override
  String get feedDetailsSourceRemoteFeed => 'ฟีดเครือข่าย / สตรีมดักจับ';

  @override
  String get feedDetailsSourceScript => 'แหล่งส่วนขยาย';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'วิดีโอ $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'เสียง $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'ชื่อเรื่อง';

  @override
  String get feedDetailsFieldContainer => 'รูปแบบไฟล์';

  @override
  String get feedDetailsFieldVideoCodec => 'โคเดกวิดีโอ';

  @override
  String get feedDetailsFieldAudioCodec => 'โคเดกเสียง';

  @override
  String get feedDetailsFieldResolution => 'ความละเอียด';

  @override
  String get feedDetailsFieldFps => 'เฟรมเรต';

  @override
  String get feedDetailsFieldBitrate => 'บิตเรต';

  @override
  String get feedDetailsFieldDuration => 'ความยาว';

  @override
  String get feedDetailsFieldSize => 'ขนาดไฟล์';

  @override
  String get feedDetailsFieldSource => 'แหล่งที่มา';

  @override
  String get feedDetailsFieldPath => 'เส้นทาง / ที่อยู่';

  @override
  String get feedSpeedPickerTitle => 'ความเร็วการเล่น';

  @override
  String get feedSpeedNormal1x => '1.0x ปกติ';

  @override
  String get feedZoomRestoredToast => 'คืนค่ามุมมอง';

  @override
  String feedZoomPercentToast(String pct) {
    return 'ซูม $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'กลับความเร็ว 1x แล้ว';

  @override
  String get feedSpeedLocked2xToast => 'ล็อกความเร็ว 2x แล้ว';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'เปลี่ยนเป็น $speed แล้ว';
  }

  @override
  String get feedZoomResetButton => 'คืนค่า';

  @override
  String get feedDeleteReleaseConfirm => 'ปล่อยเพื่อลบ';

  @override
  String get feedDeleteSlideInHint => 'เลื่อนมาที่นี่เพื่อลบ';

  @override
  String get feedSpeedReleaseRestore1x => 'ปล่อยเพื่อกลับ 1x';

  @override
  String get feedSpeedReleaseLock2x => 'ปล่อยเพื่อล็อก 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'เลื่อนลงที่นี่เพื่อล็อก 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'เลื่อนขึ้น/ลงเลือก · ปล่อยใช้ $speed';
  }

  @override
  String get setFavIconTitle => 'รูปแบบไอคอนถูกใจ';

  @override
  String get setFavIconBuiltinSection => 'ไอคอนในตัว';

  @override
  String get setFavIconCustomSection => 'ไอคอนที่นำเข้าเอง';

  @override
  String get setFavIconCustomFeatureName => 'ไอคอนถูกใจกำหนดเอง';

  @override
  String get setFavIconCustomProDesc =>
      'นำเข้ารูปภาพในเครื่องเป็นไอคอนถูกใจได้ใน Pro ไอคอนในตัวใช้ฟรีทั้งหมด';

  @override
  String get setFavIconWebUnsupported => 'โหมด Web ไม่รองรับการนำเข้ารูปภาพ';

  @override
  String get setFavIconPickerTitle => 'เลือกไอคอนถูกใจกำหนดเอง';

  @override
  String get setFavIconImportedSnack => 'นำเข้าและใช้ไอคอนถูกใจแล้ว';

  @override
  String get setFavIconImportRowTitle => 'นำเข้าจากอัลบั้ม (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub => 'นำเข้าแล้ว แตะเพื่อเลือกใหม่';

  @override
  String get setFavIconImportEmptySub => 'แนะนำไอคอน PNG พื้นหลังโปร่งใส';

  @override
  String get setFavIconClearRestore => 'ล้างไอคอนกำหนดเองและคืนค่าเริ่มต้น';

  @override
  String get setFavIconDisplayModeSection => 'โหมดการแสดงผล';

  @override
  String get setFavIconHiddenSub =>
      'ซ่อนไอคอนบนหน้าเล่น แสดงสถานะในเมนูกดค้าง และแจ้งเตือนข้อความเมื่อดับเบิลแตะ';

  @override
  String get setGestureTitle => 'ตั้งค่าท่าทางสัมผัส';

  @override
  String get setGesturePortraitSection => 'โหมดแนวตั้ง';

  @override
  String get setGestureLandscapeSection => 'โหมดเต็มจอแนวนอน';

  @override
  String get setGestureVerticalSection => 'ปัดแนวตั้ง (ซ้าย 1/4 · ขวา 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'ปัดซ้ายปรับความสว่าง';

  @override
  String get setGestureLeftBrightnessSub =>
      'ปัดขึ้น/ลงด้านซ้ายปรับความสว่าง (5%~100%)';

  @override
  String get setGestureRightVolumeTitle => 'ปัดขวาปรับเสียง';

  @override
  String get setGestureRightVolumeSub => 'ปัดขึ้น/ลงด้านขวาปรับเสียง (0%~200%)';

  @override
  String get setGestureEdgeSection => 'กดค้างขอบข้าง (โหมดคลาสสิก)';

  @override
  String get setGestureLeftEdgeTitle => 'กดค้างขอบซ้าย';

  @override
  String get setGestureLeftEdgeSheetTitle => 'การทำงานขอบซ้าย';

  @override
  String get setGestureRightEdgeTitle => 'กดค้างขอบขวา';

  @override
  String get setGestureRightEdgeSheetTitle => 'การทำงานขอบขวา';

  @override
  String get setGestureQuickBothVariable => 'หลายความเร็วทั้งสองข้าง';

  @override
  String get setGestureQuickBothFixed2x => 'เร่ง 2x ทั้งสองข้าง';

  @override
  String get setGestureSpeedBarSection => 'รูปแบบแถบความเร็วด้านข้าง';

  @override
  String get setGestureClassicTitle => 'ท่าทางคลาสสิก';

  @override
  String get setGestureClassicSub =>
      'แตะพัก/เล่น · ดับเบิลแตะถูกใจ · กดค้างเปิดเมนู';

  @override
  String get setGestureDouyinTitle => 'โหมดฟีดสไตล์ Douyin';

  @override
  String get setGestureDouyinSub =>
      'แตะซ่อน/แสดงปุ่ม · ดับเบิลแตะพัก/เล่น · กดค้างเร่งความเร็ว';

  @override
  String get setVideoFitTitle => 'สัดส่วนภาพและการแสดงผล';

  @override
  String get setVideoFitLandscapeSection => 'แนวนอนเต็มจอ (แนะนำ: เต็มหน้าจอ)';

  @override
  String get setVideoFitPortraitSection => 'แนวตั้ง (แนะนำ: พอดีจอ)';

  @override
  String get setVideoFitContainTitle => 'พอดีจอ (สัดส่วนเดิม)';

  @override
  String get setVideoFitContainSub =>
      'แสดงภาพครบถ้วน อาจมีขอบดำถ้าสัดส่วนไม่ตรง';

  @override
  String get setVideoFitCoverTitle => 'เต็มหน้าจอ (ครอปตามสัดส่วน)';

  @override
  String get setVideoFitCoverSub => 'ขยายเต็มจอไร้ขอบดำ อาจครอปขอบเล็กน้อย';

  @override
  String get setVideoFitFillTitle => 'ยืดเต็มจอ';

  @override
  String get setVideoFitFillSub =>
      'เต็มจอไม่ครอป ภาพอาจบิดเล็กน้อยหากสัดส่วนต่าง';

  @override
  String get setNetFeedTitle => 'ตั้งค่าฟีดเครือข่ายและ WebDAV';

  @override
  String get setNetFeedSavedSnack =>
      'บันทึกการตั้งค่าฟีดเครือข่ายและ WebDAV แล้ว';

  @override
  String get setNetFeedIntro =>
      'ตั้งค่าเฮดเดอร์เริ่มต้นและรอบอัปเดตสำหรับฟีด M3U/JSON และสตรีม โดยแต่ละแหล่งปรับเองได้';

  @override
  String get setNetFeedUaLabel => 'User-Agent เริ่มต้น (ไม่บังคับ)';

  @override
  String get setNetFeedRefererLabel => 'Referer เริ่มต้น (ไม่บังคับ)';

  @override
  String get setNetFeedRefreshTitle => 'รอบอัปเดตฟีดอัตโนมัติ';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'ตรวจสอบทุก $hours ชั่วโมง';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours ชั่วโมง';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days วัน';
  }

  @override
  String get setNetCacheTitle => 'ตั้งค่าแคชเครือข่าย';

  @override
  String get setNetCacheThumbClearedSnack => 'ล้างแคชภาพปกแล้ว';

  @override
  String get setNetCacheClearedSnack => 'ล้างแคชวิดีโอเครือข่ายแล้ว';

  @override
  String get setNetCacheStrategySheetTitle => 'นโยบายแคชวิดีโอเครือข่าย';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'นโยบายดึงภาพปกเครือข่าย';

  @override
  String get setNetCacheRetentionSheetTitle => 'ระยะเวลาเก็บแคช';

  @override
  String get setNetCacheThumbCapSheetTitle => 'ขีดจำกัดแคชภาพปก';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'อัปเดตโฟลเดอร์ภาพตัวอย่างแล้ว สแกนใหม่เพื่อให้มีผล';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'ขีดจำกัดแคชวิดีโอเครือข่าย';

  @override
  String get setNetCacheIosLocTitle => 'ที่บันทึกดาวน์โหลด iOS';

  @override
  String get setNetCacheStorageSection => 'พื้นที่ใช้งานและการล้าง';

  @override
  String get setNetCacheUsageTitle => 'พื้นที่แคชวิดีโอเครือข่าย';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return 'ใช้แล้ว $size ($count วิดีโอ) · สูงสุด $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'งานแคชและความคืบหน้า';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count กำลังทำ';
  }

  @override
  String get setNetCacheTasksViewList => 'ดูรายการ';

  @override
  String get setNetCachePolicySection => 'นโยบายแคชอัตโนมัติและการเก็บข้อมูล';

  @override
  String get setNetCacheStrategyTitle => 'เงื่อนไขเริ่มแคช';

  @override
  String get setNetCacheRetentionTitle => 'ระยะเวลาเก็บ';

  @override
  String get setNetCacheMaxSizeTitle => 'ขนาดสูงสุด';

  @override
  String get setNetCacheThumbPolicyTitle => 'ดึงภาพปกเครือข่าย';

  @override
  String get setNetCacheSidecarTitle => 'ใช้ภาพตัวอย่างจาก NAS ก่อน';

  @override
  String get setNetCacheSidecarSub =>
      'จับคู่ภาพชื่อเดียวกันในโฟลเดอร์เดียวกันและโฟลเดอร์ตัวอย่างอัตโนมัติ';

  @override
  String get setNetCacheRemoteFolderTitle => 'ชื่อโฟลเดอร์ภาพตัวอย่าง';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'ใช้แล้ว $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'คั่นหลายชื่อด้วยจุลภาค ระบบจะค้นหาไฟล์ JPG/PNG/WebP ชื่อเดียวกันในโฟลเดอร์หลักและโฟลเดอร์ย่อยเหล่านี้';

  @override
  String get setNetCacheRestoreDefault => 'คืนค่าเริ่มต้น';

  @override
  String get setPlaybackTitle => 'ตั้งค่าการเล่นและการแสดงผล';

  @override
  String get setPlaybackImmersiveSection => 'เต็มหน้าจอแบบดื่มด่ำ';

  @override
  String get setPlaybackImmersiveTitle => 'เต็มจอแบบดื่มด่ำ (ซ่อนแถบสถานะ)';

  @override
  String get setPlaybackImmersiveSub =>
      'ซ่อนแถบสถานะขณะดูวิดีโอ ปัดลงจากขอบบนเพื่อดูชั่วคราว';

  @override
  String get setPlaybackAutoClearSection =>
      'ซ่อนปุ่มแนวตั้งอัตโนมัติ (คลาสสิก)';

  @override
  String get setPlaybackAutoClearDesc =>
      'ซ่อนปุ่มควบคุมและแถบล่างอัตโนมัติเมื่อไม่ได้แตะ แตะหน้าจอเพื่อเรียกคืน';

  @override
  String get setPlaybackAutoClearCustomChip => 'ซ่อนตามเวลา';

  @override
  String get setPlaybackAutoClearDelayLabel => 'เวลาหน่วงก่อนซ่อน';

  @override
  String get setPlaybackAutoClearDelayHint => 'เช่น: 3';

  @override
  String get setPlaybackSecondsSuffix => 'วินาที';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'ช่วง 1 ~ 600 วินาที (ค่าเริ่มต้น 3 วินาที)';

  @override
  String get setPlaybackHideBottomBarTitle => 'ซ่อนแถบนำทางล่างขณะดูฟีด';

  @override
  String get setPlaybackHideBottomBarSub =>
      'ซ่อนแท็บทั้ง 4 ทันทีเมื่อเข้าหน้าฟีด เลื่อนวิดีโอไม่กระพริบ';

  @override
  String get setPlaybackBottomBarWakeLabel => 'วิธีเรียกแถบล่าง';

  @override
  String get setPlaybackWakeBackOnly => 'กดปุ่มย้อนกลับเท่านั้น';

  @override
  String get setPlaybackWakeTapOrBack => 'แตะหน้าจอ / ย้อนกลับ';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'แตะพัก/เล่นไม่แสดงแถบล่าง จะแสดงเมื่อกดปุ่มย้อนกลับเท่านั้น';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'แสดงแถบล่างเมื่อแตะเรียกปุ่มควบคุมหรือกดปุ่มย้อนกลับ';

  @override
  String get setPlaybackAutoResumeSection => 'เล่นต่ออัตโนมัติ (จำจุดล่าสุด)';

  @override
  String get setPlaybackAutoResumeTitle => 'เปิดเล่นต่ออัตโนมัติ';

  @override
  String get setPlaybackAutoResumeSub =>
      'ข้ามไปยังตำแหน่งล่าสุดโดยอัตโนมัติเมื่อเปิดซ้ำ';

  @override
  String get setPlaybackResumeMinLabel => 'ความยาวขั้นต่ำที่เล่นต่อ';

  @override
  String get setPlaybackMinutesSuffix => 'นาที';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = ไม่จำกัด (ค่าเริ่มต้น ≥ 3 นาที)';

  @override
  String get setPlaybackResumeToastTitle => 'แจ้งเตือนมุมจอเมื่อเล่นต่อ';

  @override
  String get setPlaybackResumeToastSub =>
      'แสดงข้อความสั้น «เล่นต่อจาก XX:XX» ที่มุมขวาล่าง';

  @override
  String get setPlaybackResumeSafeRule =>
      'กฎปลอดภัย: ทำงานเฉพาะเมื่อเล่นไปแล้ว ≥ 10 วินาที และเหลือ ≥ 15 วินาที (< 95%)';

  @override
  String get setPlaybackInfoSection => 'ข้อความแจ้งบนหน้าจอ';

  @override
  String get setPlaybackResBadgeTitle => 'แสดงความละเอียดตอนเริ่มเล่น';

  @override
  String get setPlaybackResBadgeSub =>
      'แสดงความละเอียด (เช่น 1920 x 1080) ด้านบน 3 วินาทีเมื่อเริ่มหรือสลับวิดีโอ';

  @override
  String get setPlaybackZoomResetTitle => 'แสดงปุ่มคืนค่าการซูม';

  @override
  String get setPlaybackZoomResetSub =>
      'แสดงปุ่ม «คืนค่า» หลังใช้สองนิ้วซูม หรือดับเบิลแตะสองนิ้วเพื่อคืนค่าได้';

  @override
  String get setPlaybackVisualSection => 'ภาพและไอคอน';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'แนวตั้ง $portrait · แนวนอน $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'คัดลอกลิงก์ดาวน์โหลดแล้ว เปิดในเบราว์เซอร์ได้';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'พบเวอร์ชันใหม่ $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'เวอร์ชันปัจจุบัน: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'ออกเวอร์ชันใหม่แล้ว ติดตั้งทับได้ทันทีโดยข้อมูลคลัง แท็ก และบุ๊กมาร์กยังอยู่ครบ';

  @override
  String get setUpdateIgnoreBtn => 'ข้ามเวอร์ชันนี้';

  @override
  String get setUpdateLaterBtn => 'ไว้ทีหลัง';

  @override
  String get setUpdateNowBtn => 'อัปเดตทันที';

  @override
  String get setUpdateCheckFailedTitle => 'ตรวจสอบอัปเดตล้มเหลว';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nลองใหม่ภายหลัง หรือเปิดหน้าดาวน์โหลดสำรอง / GitHub Releases หรือรับไฟล์จากกลุ่ม QQ';
  }

  @override
  String get setUpdateGithubDlBtn => 'ดาวน์โหลด GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'หน้าดาวน์โหลดสำรอง';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'ไม่สามารถเปิดตัวติดตั้งอัตโนมัติได้ กรุณาดาวน์โหลดผ่านเบราว์เซอร์';

  @override
  String get setUpdateDownloadingPct => 'กำลังดาวน์โหลด…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'กำลังดาวน์โหลด $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'ต้องการสิทธิ์การติดตั้ง';

  @override
  String get setUpdateDlFailedTitle => 'ดาวน์โหลดอัปเดตล้มเหลว';

  @override
  String get setUpdateNeedsPermBody =>
      'ดาวน์โหลดแพ็กเกจเสร็จแล้ว\n\nเปิด «อนุญาตให้ AIxPlayer ติดตั้งแอปที่ไม่รู้จัก» ในการตั้งค่าแล้วกด «ลองติดตั้งใหม่»';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nคุณสามารถเปิดหน้าดาวน์โหลดในเบราว์เซอร์แทนได้';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'เครือข่ายผิดพลาด';

  @override
  String get setUpdateRetryInstallBtn => 'ลองติดตั้งใหม่';

  @override
  String get setStatsTitle => 'สถิติและความชอบในการรับชม';

  @override
  String get setStatsPeriodDay => 'วัน';

  @override
  String get setStatsPeriodWeek => 'สัปดาห์';

  @override
  String get setStatsPeriodMonth => 'เดือน';

  @override
  String get setStatsPeriodYear => 'ปี';

  @override
  String get setStatsPeriodCustom => 'กำหนดเอง';

  @override
  String get setStatsWindowAll => 'ประวัติทั้งหมด';

  @override
  String setStatsWindowYear(String year) {
    return 'ปี $year';
  }

  @override
  String get setStatsWindowCustom => 'ช่วงกำหนดเอง';

  @override
  String get setStatsAdvFilterTitle => 'ตัวกรองเวลาขั้นสูง';

  @override
  String get setStatsQuickRanges => 'ช่วงด่วน';

  @override
  String get setStatsYesterday => 'เมื่อวาน';

  @override
  String get setStatsLast7Days => '7 วันที่ผ่านมา';

  @override
  String get setStatsLast30Days => '30 วันที่ผ่านมา';

  @override
  String get setStatsLastMonth => 'เดือนที่แล้ว';

  @override
  String get setStatsLastYear => 'ปีที่แล้ว';

  @override
  String get setStatsDatePickerHelp => 'เลือกวัน / สัปดาห์ / เดือนใดก็ได้';

  @override
  String get setStatsCustomRangeBtn => 'กำหนดช่วงวันที่เอง';

  @override
  String get setStatsDurZeroMin => '0 นาที';

  @override
  String setStatsDurMin(String mins) {
    return '$mins นาที';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours ชั่วโมง';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours ชม. $mins น.';
  }

  @override
  String get setStatsAdvFilterTooltip => 'ตัวกรองขั้นสูง (กำหนดวันที่)';

  @override
  String get setStatsPeriodHint =>
      'จัดกลุ่มตามเวลาดูล่าสุด · แตะวันที่เพื่อกรองขั้นสูง';

  @override
  String get setStatsHeroAllLabel => 'เวลารับชมรวมโดยประมาณ';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'เวลารับชมโดยประมาณ ($period)';
  }

  @override
  String get setStatsMetricPlays => 'จำนวนการเล่น';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count ครั้ง';
  }

  @override
  String get setStatsMetricCompletion => 'ดูจบเฉลี่ย';

  @override
  String get setStatsMetricFavRatio => 'สัดส่วนถูกใจ';

  @override
  String get setStatsRankTitle => 'อันดับวิดีโอ (แตะเพื่อเล่น)';

  @override
  String get setStatsRankRewatched => 'ดูซ้ำบ่อยสุด';

  @override
  String get setStatsRankLongest => 'ใช้เวลานานสุด';

  @override
  String get setStatsRankRecent => 'ดูล่าสุด';

  @override
  String get setStatsRankEmptyAll =>
      'ยังไม่มีประวัติรับชม ลองดูวิดีโอสักครู่แล้วกลับมาใหม่';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'ไม่มีประวัติรับชมในช่วง $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'อันดับการรับชม';

  @override
  String get setStatsLibraryTitle => 'โครงสร้างและขนาดคลัง';

  @override
  String get setStatsNetworkLibLabel => 'คลังเครือข่าย (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count เรื่อง · $size';
  }

  @override
  String get setStatsCatRankTitle => 'หมวดที่ชื่นชอบ';

  @override
  String get setStatsCatRankSub => 'คำนวณจากจำนวนเล่น อัตราดูจบ และถูกใจ';

  @override
  String get setStatsCatRankEmpty => 'ข้อมูลยังไม่เพียงพอ';

  @override
  String setStatsCatMatchPct(String pct) {
    return 'ตรง $pct%';
  }

  @override
  String get setStatsTagRankTitle => '8 แท็กยอดนิยม';

  @override
  String get setStatsTagRankEmpty => 'ยังไม่มีข้อมูลแท็ก';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'ไม่จัดกลุ่ม';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return 'เล่น $plays · เวลา $watch · ดูจบ $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'บันทึก PIN ไม่สำเร็จ ตรวจสอบสิทธิ์ที่เก็บปลอดภัย';

  @override
  String get setPinSavedSnack => 'เข้ารหัส PIN และเปิดล็อกแอปแล้ว';

  @override
  String get setLlmTestingStatus => 'กำลังทดสอบการเชื่อมต่อ API...';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'เป็นเวอร์ชันล่าสุดแล้ว ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'เครือข่ายผิดพลาด ลองใหม่อีกครั้ง';

  @override
  String get setLangSectionTop20 => 'ภาษาหลัก (20 ภาษา · คัดกรองแล้ว)';

  @override
  String get setLangSectionExtended => 'ภาษาอื่น ๆ (รองรับเพิ่มเติม)';

  @override
  String get setGestureShortClassic => 'คลาสสิก';

  @override
  String get setGestureShortDouyin => 'Douyin';

  @override
  String get setStartupTabTitle => 'หน้าเริ่มต้นเมื่อเปิดแอป';

  @override
  String setStartupTabSub(String tab) {
    return 'เปิดเริ่มต้นที่: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'วิดีโอทั้งหมด (เครื่อง + เครือข่าย)';

  @override
  String get setFeedSourceCustomEmpty => 'กำหนดเอง (ยังไม่เลือก)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'กำหนดเอง ($sources แหล่ง · $folders โฟลเดอร์)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'กำหนดเอง (เลือก $sources แหล่ง)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'กำหนดเอง: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'กำหนดเอง: $names และรวม $count แหล่ง';
  }

  @override
  String get setAiHelpTitle => 'โปรโตคอลและโมเดลที่รองรับ';

  @override
  String get setAiHelpS1Title => '1. โปรโตคอล API';

  @override
  String get setAiHelpS1Body =>
      'ใช้มาตรฐาน Chat Completions ที่รองรับ OpenAI:\n• ทดสอบเชื่อมต่อ: GET <Base URL>/models\n• วิเคราะห์/ค้นหา/แนะนำ: POST <Base URL>/chat/completions\n• ยืนยันตัวตน: Authorization: Bearer <API Key> (เว้นว่างได้สำหรับเซิร์ฟเวอร์ในเครื่อง)';

  @override
  String get setAiHelpS2Title => '2. ข้อกำหนดโมเดล (สำคัญ)';

  @override
  String get setAiHelpS2Body =>
      'AI วิเคราะห์ภาพส่งเฟรมผ่าน image_url (data:image/jpeg;base64,...) จึงต้องใช้โมเดล Vision / มัลติโมดอล โมเดลข้อความล้วนใช้ได้เฉพาะค้นหาและแนะนำ';

  @override
  String get setAiHelpS3Title => '3. ตัวอย่าง Base URL ยอดนิยม';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (ในเครื่อง/LAN): http://192.168.1.100:11434/v1\n  โมเดลแนะนำ: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (รองรับ Gemini):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• บริการอื่น (vLLM, OpenAI, OpenRouter ฯลฯ): กรอก Base URL ที่ลงท้าย /v1 พร้อม API Key และชื่อโมเดล Vision';

  @override
  String get setAiHelpS4Title => '4. ความเป็นส่วนตัว';

  @override
  String get setAiHelpS4Body =>
      'ระบบจะส่งภาพหรือเมตาดาตาเฉพาะเมื่อคุณสั่งใช้งาน AI เท่านั้น หากใช้ที่อยู่ LAN ข้อมูลจะไม่ออกสู่อินเทอร์เน็ต';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'ธีม $name';
  }

  @override
  String get setThemeLockedProDesc =>
      'เวอร์ชันฟรีมีธีมพื้นฐาน 3 แบบ (iOS มืด / iOS สว่าง / ออโรราไซแอน) อีก 7 ธีมปลดล็อกได้ใน Pro';

  @override
  String get setSectionAdvanced => 'ฟีเจอร์ขั้นสูง';

  @override
  String get setAutoPlayEnterFeedTitle => 'เล่นอัตโนมัติเมื่อเข้าฟีด';

  @override
  String get setAutoPlayEnterFeedSub =>
      'ปิดไว้เพื่อหยุดชั่วคราวตอนเปิดฟีด กันเสียงดังกะทันหันในที่สาธารณะ';

  @override
  String get setFeedSourceTitle => 'แหล่งเนื้อหาฟีด';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'แนวตั้ง $portrait · แนวนอน $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'เต็มจอดื่มด่ำ · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'ซ่อน $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'เล่นต่อ ≥$min น.';
  }

  @override
  String get setPlaybackResumeAnyShort => 'เล่นต่อไม่จำกัด';

  @override
  String get setPlaybackResumeOffShort => 'ปิดเล่นต่อ';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'ใช้ $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'แหล่งเครือข่ายและสคริปต์';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'เฮดเดอร์ M3U/JSON และรีเฟรชทุก $hours ชม.';
  }

  @override
  String get setSectionStats => 'สถิติและความชอบ';

  @override
  String get setStatsEntryTitle => 'รายงานเวลารับชมและความชอบ';

  @override
  String get setStatsEntrySub => 'ดูเวลารวม อัตราดูจบ หมวดโปรด และแท็กยอดนิยม';

  @override
  String get setStatsProFeatureName => 'รายงานสถิติการรับชม';

  @override
  String get setStatsProDesc =>
      'เวลารวม อันดับ และการวิเคราะห์คลังมีให้ใช้ใน Pro';

  @override
  String get setAiHelpEntrySub =>
      'ดูโปรโตคอล OpenAI ข้อกำหนด Vision และตัวอย่าง Base URL';

  @override
  String get setAiModelLabel => 'ชื่อโมเดล';

  @override
  String get setAiApiKeyLabel => 'API Key (ไม่บังคับ)';

  @override
  String get setAiTmdbKeyLabel =>
      'TMDB API Key (ไม่บังคับ · ดึงโปสเตอร์และแท็ก)';

  @override
  String get setAiTmdbKeyHint =>
      'เว้นว่างเพื่ออ่าน .nfo ในเครื่องก่อน หากไม่พบจึงใช้ AI';

  @override
  String get setAiStrategyTitle => 'นโยบายการจัดหมวดและแท็ก AI';

  @override
  String get setAiCategoryMgrTitle => 'จัดการหมวดหมู่และแท็ก';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats หมวด · $tags แท็ก AI (รองรับสร้างเป็นชุด)';
  }

  @override
  String get setSectionCommunityPro => 'ชุมชนและสิทธิ์ Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · เปิดใช้งานแล้ว';

  @override
  String get setProActivateTileTitle => 'เปิดใช้งาน AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (รหัส $id)';
  }

  @override
  String get setProActivateTileSub =>
      'ใส่รหัสออฟไลน์ (AIX-...) เพื่อปลดล็อกฟีเจอร์ทั้งหมด';

  @override
  String get setQqGroupTitle => 'กลุ่ม QQ ทางการ AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'กลุ่ม: $group (แจ้งปัญหา พูดคุย ขอรับรหัส Pro)';
  }

  @override
  String get setVersionLoading => 'กำลังอ่านข้อมูลเวอร์ชัน…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (ดีบั๊ก)';

  @override
  String get setLicenseFree => 'ฟรี';

  @override
  String get setAppVersionTitle => 'เวอร์ชันแอป';

  @override
  String get setVersionCopiedSnack => 'คัดลอกข้อมูลเวอร์ชันและสภาพแวดล้อมแล้ว';

  @override
  String get setCheckUpdateTitle => 'ตรวจสอบอัปเดต';

  @override
  String get setCheckUpdateChecking => 'กำลังตรวจสอบเวอร์ชันล่าสุด…';

  @override
  String get setCheckUpdateIdle =>
      'ตรวจเบื้องหลังเงียบ ๆ แจ้งเฉพาะเมื่อตรวจเอง';

  @override
  String get setPinDialogTitle => 'ตั้งรหัส PIN ความเป็นส่วนตัว';

  @override
  String get setPinDialogLabel => 'ป้อนตัวเลข 4–6 หลัก';

  @override
  String get setPinDialogMinErr => 'กรุณาป้อนตัวเลขอย่างน้อย 4 หลัก';

  @override
  String get libSizeFilterLabel => 'ขนาด';

  @override
  String get libSizeUnlimited => 'ไม่จำกัด';

  @override
  String get libSizeFilterTitle => 'กรองตามขนาดไฟล์';

  @override
  String get libSizeRangeInvalid => 'ช่วงไม่ถูกต้อง';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return 'ตรง $matched / $total';
  }

  @override
  String get libSizeQuickRanges => 'ช่วงด่วน';

  @override
  String get libSizeDragToAdjust => 'ลากเพื่อปรับช่วง';

  @override
  String get libSizeNoLimit => 'ไม่จำกัดขนาด';

  @override
  String get libSizeExactInputHint => 'กรอกค่าเจาะจง (เว้นว่าง = ไม่จำกัด)';

  @override
  String get libSizeMin => 'ต่ำสุด';

  @override
  String get libSizeMax => 'สูงสุด';

  @override
  String get libSizeMinGreaterThanMax => 'ค่าต่ำสุดต้องไม่มากกว่าค่าสูงสุด';

  @override
  String get libSizeIncludeUnknown => 'รวมวิดีโอที่ไม่ทราบขนาด';

  @override
  String get libSizeIncludeUnknownSub => 'คงรายการที่ขนาดเป็น 0 เมื่อกรองช่วง';

  @override
  String libSizeApplyMatched(String matched) {
    return 'ใช้ ($matched รายการ)';
  }

  @override
  String get libSizeApplyUnlimited => 'ใช้ (ไม่จำกัด)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | เล่น $count';
  }

  @override
  String libColdExportCopied(String count) {
    return 'คัดลอก $count พาธสำหรับบีบอัด H.265 แล้ว';
  }

  @override
  String get libColdConfirmMoveTitle => 'ยืนยันย้ายลงถังรอเคลียร์';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return 'คุณเลือก $count วิดีโอ ($size)\nสามารถกู้คืนจากตัวกรองถังได้ภายหลัง ดำเนินการต่อ?';
  }

  @override
  String get libColdConfirmMoveBtn => 'ย้ายลงถัง';

  @override
  String get libColdConfirmEmptyTitle => 'ยืนยันล้างถังรอเคลียร์';

  @override
  String get libColdConfirmEmptyBody =>
      'การล้างจะลบวิดีโอทั้งหมดในถังอย่างถาวร กู้คืนไม่ได้! ดำเนินการต่อ?';

  @override
  String get libColdEmptyConfirmBtn => 'ล้างถาวร';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return 'เลือก $selected / $total ($size)';
  }

  @override
  String get libColdEmptyState =>
      'ไม่มีไฟล์ใหญ่ที่ไม่ได้ดูนาน พื้นที่ยังเยี่ยม!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · เล่น $count · $path';
  }

  @override
  String get libDupNoneFound => 'ไม่พบวิดีโอซ้ำ';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return 'ซ้ำตรงกัน $exact กลุ่ม (ประหยัด $reclaim) · คล้าย $suspected กลุ่ม';
  }

  @override
  String get libDupSelectExtras => 'เลือกสำเนาส่วนเกิน';

  @override
  String get libDupEmptyState => 'ยอดเยี่ยม ไม่พบวิดีโอซ้ำ!';

  @override
  String get libDupExactBadge => 'ซ้ำตรงกัน';

  @override
  String get libDupSuspectedBadge => 'คล้ายกัน';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count ไฟล์';
  }

  @override
  String get libDupRecommendedKeep => 'แนะนำเก็บไว้';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · เล่น $count · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'ผู้ช่วยลดพื้นที่จัดเก็บ';

  @override
  String get libColdEmptyTrashBtn => 'ล้างถัง';

  @override
  String libCleanupTabCold(String count) {
    return 'ไฟล์ใหญ่ไม่ค่อยดู ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'วิดีโอซ้ำ ($count)';
  }

  @override
  String get libColdExportBtn => 'ส่งออกรายการแปลงไฟล์';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'ย้ายลงถัง ($count)';
  }

  @override
  String get libFolderGoUp => 'ขึ้นหนึ่งระดับ';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos วิดีโอ · $subs โฟลเดอร์ย่อย · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos วิดีโอ · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'เห็นเฉพาะแอป';

  @override
  String get libFolderActions => 'การจัดการโฟลเดอร์';

  @override
  String get libFolderOpen => 'เปิดโฟลเดอร์';

  @override
  String get libFolderPlayAll => 'เล่นวิดีโอทั้งหมดในโฟลเดอร์นี้';

  @override
  String get libFolderUnhideMenu => 'ยกเลิกซ่อน (แสดงในอัลบั้ม)';

  @override
  String get libFolderHideMenu => 'ล็อกซ่อน (เห็นเฉพาะแอป)';

  @override
  String get libAiSearchEx1 => 'วิดีโอที่ถูกใจซึ่งเพิ่งดูล่าสุด';

  @override
  String get libAiSearchEx2 => 'ไซไฟหรือแอ็กชันที่ยาวกว่า 10 นาที';

  @override
  String get libAiSearchEx3 => 'วิดีโอตลก ๆ ใน NAS';

  @override
  String get libAiSearchEx4 => 'วิดีโอชัดสูงที่มีแท็กทะเลหรือท่องเที่ยว';

  @override
  String libAiSearchFailed(String error) {
    return 'ค้นหา AI ล้มเหลว: $error';
  }

  @override
  String get libAiSearchAllIndexed => 'วิดีโอในช่วงนี้ถูกจัดดัชนีครบแล้ว';

  @override
  String libAiSearchBackfillDone(String count) {
    return 'จัดดัชนีเสร็จ $count เรื่องแล้ว';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'หยุดกลางคัน: $error';
  }

  @override
  String get libAiSearchTitle => 'ค้นหาเชิงความหมาย AI';

  @override
  String libAiSearchPlayAll(String count) {
    return 'เล่นทั้งหมด ($count)';
  }

  @override
  String get libAiSearchHint => 'อธิบายวิดีโอที่อยากหาด้วยภาษาธรรมชาติ…';

  @override
  String get libAiSearchSubmit => 'ค้นหา';

  @override
  String get libAiSearchScopeAll => 'ทุกคลัง';

  @override
  String get libAiSearchScopeLocal => 'เฉพาะในเครื่อง';

  @override
  String get libAiSearchScopeNetwork => 'เฉพาะเครือข่าย (NAS)';

  @override
  String get libAiSearchTryLabel => 'ลองค้นหาแบบนี้:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'วิเคราะห์ AI · พบ $count เรื่อง';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'วิเคราะห์ออฟไลน์ · พบ $count เรื่อง';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'กำลังเติมดัชนีในพื้นหลัง ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return 'มีอีก $count เรื่องที่ยังไม่มีคำบรรยาย/แท็ก';
  }

  @override
  String get libAiSearchBackfillBtn => 'เติม 10 เรื่องแรก';

  @override
  String get libAiSearchEmpty => 'ไม่พบผลลัพธ์ ลองเปลี่ยนคำหรือเติมดัชนีก่อน';

  @override
  String get libBadgeLocal => 'ในเครื่อง';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'บันทึกถาวรไปที่ $dest แล้ว';
  }

  @override
  String get libCachePromoteFailed => 'ย้ายล้มเหลว ไฟล์แคชอาจใช้ไม่ได้แล้ว';

  @override
  String get libCacheTasksTitle => 'งานดาวน์โหลดและแคช';

  @override
  String get libCacheClearFinished => 'ล้างที่เสร็จแล้ว';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'ดาวน์โหลด ($total) · $active กำลังทำ';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'ดาวน์โหลด ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'แคช ($total) · $active กำลังทำ';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'แคช ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'ทั้งหมด ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'กำลังทำ ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'เสร็จสิ้น ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'ยังไม่มีงานดาวน์โหลดถาวร\nวิดีโอจะเก็บใน Movies/AIxPlayer และไม่ถูกล้างอัตโนมัติ';

  @override
  String get libCacheEmptyDownloadsActive => 'ไม่มีงานดาวน์โหลดที่กำลังทำ';

  @override
  String get libCacheEmptyDownloadsCompleted => 'ยังไม่มีงานดาวน์โหลดที่เสร็จ';

  @override
  String get libCacheEmptyCachesAll =>
      'ยังไม่มีงานแคชชั่วคราว\nจะแสดงเมื่อเล่นวิดีโอเครือข่ายหรือเลือก «แคชลงเครื่อง»';

  @override
  String get libCacheEmptyCachesActive => 'ไม่มีงานแคชที่กำลังทำ';

  @override
  String get libCacheEmptyCachesCompleted => 'ยังไม่มีงานแคชที่เสร็จ';

  @override
  String get libCacheStatusQueued => 'รอคิว…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'โหลดแล้ว $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'หยุดชั่วคราว · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'หยุดชั่วคราว · โหลดแล้ว $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'เสร็จสิ้น · $received';
  }

  @override
  String get libCacheStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String libCacheStatusFailed(String error) {
    return 'ล้มเหลว: $error';
  }

  @override
  String get libCacheUnknownError => 'ข้อผิดพลาดไม่ทราบสาเหตุ';

  @override
  String get libCacheTooltipPause => 'พัก';

  @override
  String get libCacheTooltipResume => 'ทำต่อ';

  @override
  String get libCacheTooltipCancel => 'ยกเลิก';

  @override
  String get libCacheTooltipDeleteTask => 'ลบงาน';

  @override
  String get libCacheTooltipPromote => 'เปลี่ยนเป็นดาวน์โหลดถาวร';

  @override
  String get libCacheTooltipPlayDownload => 'เล่นวิดีโอที่โหลด';

  @override
  String get libCacheTooltipPlayCache => 'เล่นวิดีโอแคช';

  @override
  String get libTagBatchCreateCatsTitle => 'สร้างกลุ่มหมวดหมู่เป็นชุด';

  @override
  String get libTagBatchCreateCatsSub =>
      'คั่นด้วยบรรทัดใหม่หรือจุลภาคเพื่อสร้างหลายกลุ่ม:';

  @override
  String get libTagBatchCreateCatsHint =>
      'เช่น: แนวหนัง, สไตล์, ตัวละคร\nหรือบรรทัดละหนึ่งชื่อ';

  @override
  String get libTagCreateAction => 'สร้าง';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return 'เพิ่ม $count กลุ่มหมวดหมู่แล้ว';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'เพิ่มแท็กหลายรายการใน «$category»';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'คั่นด้วยจุลภาค # หรือบรรทัดใหม่ (แท็กที่อยู่หมวดอื่นจะย้ายมาที่นี่อัตโนมัติ):';

  @override
  String get libTagBatchAddToCatHint =>
      'เช่น: แอ็กชัน, ไซไฟ, ระทึกขวัญ\nหรือ #ดราม่า #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return 'เพิ่ม $count แท็กใน «$category» แล้ว';
  }

  @override
  String get libTagRenameCatTitle => 'เปลี่ยนชื่อหมวดหมู่';

  @override
  String get libTagCatNameLabel => 'ชื่อหมวดหมู่';

  @override
  String libTagPickColorTitle(String category) {
    return 'เลือกสี «$category»';
  }

  @override
  String get libTagApplyTplTitle => 'ใช้เทมเพลตหมวดหมู่';

  @override
  String get libTagAiGenTplBtn => 'สร้างเทมเพลต AI';

  @override
  String get libTagTplMergeTitle => 'รวมเข้ากับหมวดหมู่เดิม (แนะนำ)';

  @override
  String get libTagTplMergeOnSub => 'เก็บของเดิมไว้และเติมเฉพาะรายการใหม่';

  @override
  String get libTagTplMergeOffSub =>
      'ล้างหมวดเดิมแล้วแทนที่ด้วยเทมเพลตที่เลือก';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'ใช้เทมเพลต «$title» แล้ว';
  }

  @override
  String get libTagTplApplyBtn => 'ใช้';

  @override
  String get libTagAiGenTplProName => 'สร้างเทมเพลตหมวดหมู่ด้วย AI';

  @override
  String get libTagAiGenTplProDesc =>
      'การสร้างเทมเพลตอัตโนมัติด้วย AI มีใน Pro เทมเพลตในตัวและการจัดการเองใช้ฟรี';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return 'สร้างและรวม $count หมวดหมู่ด้วย AI แล้ว';
  }

  @override
  String get libTagNeedAtLeastOneCat =>
      'กรุณาสร้างกลุ่มหมวดหมู่อย่างน้อย 1 กลุ่มก่อน';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'ย้าย $count แท็กที่เลือกไปที่';
  }

  @override
  String libTagCatExistingCount(String count) {
    return 'มี $count แท็ก';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return 'ย้าย $count แท็กแล้ว';
  }

  @override
  String get libTagNeedTwoToMerge => 'เลือกอย่างน้อย 2 แท็กเพื่อรวม';

  @override
  String libTagMergedSnack(String count, String target) {
    return 'รวม $count แท็กเป็น #$target แล้ว';
  }

  @override
  String get libTagBatchDeleteTitle => 'ยืนยันลบแท็กเป็นชุด';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'จะนำ $count แท็กที่เลือกออกจากหมวดและทุกวิดีโอ (ไฟล์วิดีโอไม่ถูกลบ) ดำเนินการต่อ?';
  }

  @override
  String get libTagRemoveBtn => 'นำออก';

  @override
  String libTagBatchDeletedSnack(String count) {
    return 'ลบ $count แท็กแล้ว';
  }

  @override
  String get libTagUngrouped => 'ไม่จัดกลุ่ม';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'หมวด: $category · เชื่อมกับ $count วิดีโอ';
  }

  @override
  String get libTagMoveToOtherCat => 'ย้ายไปหมวดอื่น';

  @override
  String get libTagRenameSyncAll => 'เปลี่ยนชื่อ (อัปเดตทุกวิดีโอ)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'เอาออกจากหมวด (คงไว้ไม่จัดกลุ่ม)';

  @override
  String get libTagDeleteFromAllVideos => 'ลบออกจากทุกวิดีโอถาวร';

  @override
  String get libTagRenameTitle => 'เปลี่ยนชื่อแท็ก';

  @override
  String get libTagNewNameLabel => 'ชื่อแท็กใหม่';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return 'เปลี่ยน #$oldTag เป็น #$newTag แล้ว';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return 'นำ #$tag ออกจากหมวดแล้ว';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return 'ลบ #$tag ออกจากทุกวิดีโอแล้ว';
  }

  @override
  String get libTagAiPolicyTitle => 'นโยบายหมวด AI';

  @override
  String get libTagAiBuildTplShort => 'เทมเพลต AI';

  @override
  String libTagCatGroupHeader(String count) {
    return 'กลุ่มหมวดหมู่ ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'เทมเพลต';

  @override
  String get libTagBatchCreateShort => 'สร้างเป็นชุด';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count แท็ก · แตะเพื่อย่อ';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count แท็ก · แตะเพื่อขยาย';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'ลบหมวด «$category» แล้ว';
  }

  @override
  String get libTagBatchAddTagsMenu => 'เพิ่มแท็กเป็นชุด';

  @override
  String get libTagDeleteCatMenu => 'ลบหมวดหมู่';

  @override
  String get libTagCatEmptyHint =>
      'ยังไม่มีแท็ก แตะปุ่มด้านล่างเพื่อเพิ่มเป็นชุด';

  @override
  String get libTagBatchAddShort => 'เพิ่มแท็ก';

  @override
  String get libTagSearchHint => 'ค้นหาแท็ก…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'ไม่จัดกลุ่ม ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'ไม่ได้ใช้ ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'เลือกที่แสดง';

  @override
  String get libTagEmptyFilter => 'ไม่มีแท็กในตัวกรองนี้';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count วิดีโอ';
  }

  @override
  String libTagSelectedCount(String count) {
    return 'เลือก $count';
  }

  @override
  String get libTagManagerTitle => 'หมวดหมู่และแท็ก';

  @override
  String get libTagMultiSelectTooltip => 'จัดการหลายรายการ';

  @override
  String libTagPoolTab(String count) {
    return 'แท็กทั้งหมด ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'ย้ายหมวด';

  @override
  String get libTagMergeBtn => 'รวม';

  @override
  String get libTagCleanupBtn => 'ล้าง';

  @override
  String libTagParsedCount(String count) {
    return 'พบ $count รายการ:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'รวม $count แท็ก';
  }

  @override
  String get libTagMergeDialogSub =>
      'แท็กเหล่านี้จะถูกรวมเป็นแท็กเดียวและอัปเดตทุกวิดีโอ:';

  @override
  String get libTagMergeTargetLabel => 'ชื่อแท็กปลายทาง';

  @override
  String get libTagMergeConfirmBtn => 'ยืนยันการรวม';

  @override
  String get libTagAiTplEmptyErr =>
      'AI ไม่ส่งโครงสร้างที่ใช้ได้ กรุณาเติมคำอธิบายแล้วลองใหม่';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'สร้างล้มเหลว: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'สร้างแผนหมวดหมู่ด้วย AI';

  @override
  String get libTagAiTplDialogSub =>
      'ป้อนประเภทคลังหรือความชอบ (เว้นว่างได้ AI จะดูจากชื่อเรื่องและแท็กเดิม):';

  @override
  String get libTagAiTplDialogHint =>
      'เช่น: อนิเมะและ MMD, แคมป์ปิ้ง Vlog, หนังไซไฟ…';

  @override
  String get libTagAiTplGenerating => 'กำลังสร้าง…';

  @override
  String get libTagAiTplGenAndMerge => 'สร้างและรวม';

  @override
  String get libSrcPasswordSavedKeep =>
      'รหัสผ่าน (บันทึกแล้ว เว้นว่างเพื่อคงเดิม)';

  @override
  String get libSrcPasswordKeepOrig => 'รหัสผ่าน (เว้นว่างเพื่อใช้รหัสเดิม)';

  @override
  String get libSrcPasswordKeep => 'รหัสผ่าน (เว้นว่างเพื่อคงเดิม)';

  @override
  String get libSrcPasswordOptional => 'รหัสผ่าน (ไม่บังคับ)';

  @override
  String get libSrcNeedHost => 'กรุณากรอกโฮสต์หรือที่อยู่ IP ก่อน';

  @override
  String get libSrcFetchingShares => 'กำลังดึงรายการโฟลเดอร์แชร์…';

  @override
  String get libSrcNoSharesFound =>
      'เชื่อมต่อได้แต่ไม่พบโฟลเดอร์แชร์ กรุณากรอกเองหรือตรวจสิทธิ์';

  @override
  String libSrcSharesFound(String count) {
    return 'พบ $count โฟลเดอร์แชร์ กรุณาเลือก';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count แชร์)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'เลือกแชร์: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return 'เลือก $count แชร์: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'ดึงรายการแชร์ล้มเหลว: $error';
  }

  @override
  String get libSrcFetchingExports => 'กำลังดึงรายการ NFS export…';

  @override
  String get libSrcNoExportsFound =>
      'เชื่อมต่อได้แต่ไม่พบพาธส่งออก กรอกเอง (เช่น /volume1/video)';

  @override
  String libSrcExportsFound(String count) {
    return 'พบ $count พาธส่งออก กรุณาเลือก';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'เลือกพาธ NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'พาธที่เลือก: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'ดึงรายการ export ล้มเหลว: $error';
  }

  @override
  String get libSrcNeedHostAndExport => 'กรอกโฮสต์และพาธส่งออกก่อน';

  @override
  String get libSrcNeedExportPath => 'กรอกหรือเลือกพาธส่งออกก่อน';

  @override
  String get libSrcTestingNfs => 'กำลังทดสอบเชื่อมต่อ NFS…';

  @override
  String get libSrcTestNfsOk => 'เชื่อมต่อสำเร็จ เข้าถึง NFS export ได้';

  @override
  String libSrcTestFailed(String error) {
    return 'เชื่อมต่อล้มเหลว: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'กรอกที่อยู่ WebDAV ก่อน';

  @override
  String get libSrcTestingWebDav => 'กำลังทดสอบเชื่อมต่อ WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'ไดรฟ์ WebDAV';

  @override
  String get libSrcTestWebDavOk => 'เชื่อมต่อสำเร็จ เข้าถึงโฟลเดอร์ WebDAV ได้';

  @override
  String get libSrcCloudGuideTitle => 'วิธีเมานต์ 115 / Quark / Aliyun Drive';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. ติดตั้ง OpenList (AList) หรือ CloudDrive2 บนคอมหรือ NAS แล้วลงชื่อเข้าใช้คลาวด์';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. เปิดบริการ WebDAV (ใน OpenList แนะนำเปิด «302 redirect»)';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. กลับมาใส่ http://IP:port/dav และบัญชีผู้ใช้ กด «ทดสอบการเชื่อมต่อ» แล้วบันทึก';

  @override
  String get libSrcCloudGuideNote =>
      'หมายเหตุ: API ทางการของ 115 หยุดให้บริการ การเมานต์ WebDAV เสถียรที่สุด';

  @override
  String get libSrcNeedHostAndShare => 'กรอกโฮสต์และเลือกโฟลเดอร์แชร์ก่อน';

  @override
  String get libSrcTestingConn => 'กำลังทดสอบการเชื่อมต่อ…';

  @override
  String get libSrcTestSmbOk => 'เชื่อมต่อสำเร็จ เข้าถึงโฟลเดอร์แชร์ได้';

  @override
  String get libSrcWebDemoDir => 'โฟลเดอร์ตัวอย่าง Web';

  @override
  String get libSrcPickLocalDirTitle => 'เลือกโฟลเดอร์วิดีโอในเครื่อง';

  @override
  String get libSrcDefaultLocalFolder => 'โฟลเดอร์ในเครื่อง';

  @override
  String get libSrcDefaultLocalDirName => 'ไดเรกทอรีในเครื่อง';

  @override
  String get libSrcDefaultFeedName => 'แหล่งฟีดเครือข่าย';

  @override
  String get libSrcNeedNfsExport => 'กรอกหรือเลือกพาธ NFS export ก่อน';

  @override
  String get libSrcNeedSmbShare => 'กรอกหรือเลือกโฟลเดอร์แชร์ก่อน';

  @override
  String get libSrcEditLocalTitle => 'แก้ไขโฟลเดอร์ในเครื่อง';

  @override
  String get libSrcEditNetworkTitle => 'แก้ไขแหล่งเครือข่าย';

  @override
  String get libAddLocalDir => 'เพิ่มโฟลเดอร์ในเครื่อง';

  @override
  String get libAddNetworkResource => 'เพิ่มแหล่งเครือข่าย';

  @override
  String get libSrcAddTitle => 'เพิ่มแหล่งข้อมูล';

  @override
  String get libSrcLocalFolderSeg => 'โฟลเดอร์ในเครื่อง';

  @override
  String get libSrcProtocolLabel => 'โปรโตคอล';

  @override
  String get libSrcProtoWebDav => 'WebDAV (รวมคลาวด์)';

  @override
  String get libSrcProtoFeed => 'ฟีด M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'ชื่อที่แสดง (ไม่บังคับ)';

  @override
  String get libSrcWebDavUrlLabel => 'ที่อยู่ WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'ชื่อผู้ใช้ (ไม่บังคับ)';

  @override
  String get libSrcCloudHintTitle => 'ดู 115 / Quark / Aliyun / Baidu Netdisk?';

  @override
  String get libSrcCloudGuideBtn => 'คู่มือเมานต์';

  @override
  String get libSrcCloudHintSub =>
      'เมานต์ผ่าน OpenList / AList / CloudDrive2 เป็น WebDAV แล้วใส่ด้านบน (รองรับลิงก์ตรง 302)';

  @override
  String get libSrcOpenListName => 'ไดรฟ์ OpenList';

  @override
  String get libSrcCloudDrive2Name => 'ไดรฟ์ CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'โฮสต์ / IP *';

  @override
  String get libSrcPortLabel => 'พอร์ต';

  @override
  String get libSrcExportPathRequiredLabel => 'พาธส่งออก *';

  @override
  String get libSrcNfsExportHelper =>
      'เปิด insecure บน NAS; ลบ/ถังต้องมีสิทธิ์ rw';

  @override
  String get libSrcBrowseBtn => 'เรียกดู';

  @override
  String get libSrcSubdirOptionalLabel => 'โฟลเดอร์ย่อย (ไม่บังคับ)';

  @override
  String get libSrcFeedUrlLabel => 'URL ฟีด';

  @override
  String get libSrcFeedFormatLabel => 'รูปแบบฟีด';

  @override
  String get libSrcFeedFormatAuto => 'ตรวจอัตโนมัติ (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'รายการ M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON มาตรฐาน / AppleCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (ไม่บังคับ)';

  @override
  String get libSrcAllLocalVideosChip => 'วิดีโอทั้งหมดในเครื่อง';

  @override
  String get libSrcLocalLibraryShort => 'คลังในเครื่อง';

  @override
  String get libSrcDirPathLabel => 'เส้นทางโฟลเดอร์';

  @override
  String get libSrcPickBtn => 'เลือก';

  @override
  String get libSrcSmbUserLabel => 'ชื่อผู้ใช้ (เว้นว่าง = ไม่ระบุชื่อ)';

  @override
  String get libSrcShareRequiredLabel => 'โฟลเดอร์แชร์ *';

  @override
  String get libSrcShareHint => 'movies หรือกดเรียกดู';

  @override
  String get libSrcShareHelper => 'กด «เรียกดู» เพื่อเลือกหลายแชร์ ห้ามใส่ /';

  @override
  String get libSrcMultiShareRootHelper => 'โหมดหลายแชร์จะสแกนรูทของทุกแชร์';

  @override
  String get libSrcDomainOptionalLabel => 'เวิร์กกรุ๊ป / โดเมน (ไม่บังคับ)';

  @override
  String get libSrcTestConnBtn => 'ทดสอบการเชื่อมต่อ';

  @override
  String get libSrcSaveAndScanBtn => 'บันทึกและสแกน';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'เลือกโฟลเดอร์แชร์ ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return 'เลือก $selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'ตกลง ($count)';
  }

  @override
  String get libWebDemoLibrary => 'คลังตัวอย่าง Web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return '($count แหล่งเครือข่ายออฟไลน์)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return 'วิเคราะห์/ติดแท็ก AI เสร็จ $count วิดีโอ';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'วิเคราะห์/ดึงข้อมูลล้มเหลว: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return 'แคชวิดีโอเครือข่าย $count เรื่องแล้ว';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'แคชล้มเหลว: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return 'ล้างแคชในเครื่อง $count รายการแล้ว';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return 'กู้คืน $count วิดีโอแล้ว';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'กู้คืน $count วิดีโอจากถังแล้ว';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return 'กู้คืน $restored ล้มเหลว $failed ตรวจโฟลเดอร์เดิมหรือชื่อซ้ำ';
  }

  @override
  String get libRestoreCancelled => 'ยกเลิกการกู้คืนแล้ว';

  @override
  String libRestoreFailed(String error) {
    return 'กู้คืนล้มเหลว: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'ยืนยันลบถาวร';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'ต้องการลบ $count วิดีโอที่เลือก ($size) อย่างถาวรหรือไม่? กู้คืนไม่ได้';
  }

  @override
  String get libPermDeleteBtn => 'ลบถาวร';

  @override
  String libBatchDeletedPermSnack(String count) {
    return 'ลบถาวร $count วิดีโอแล้ว';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return 'ย้าย $count วิดีโอลงถังรอเคลียร์แล้ว';
  }

  @override
  String get libCleanupCancelled => 'ยกเลิกการเคลียร์แล้ว';

  @override
  String get libDeleteSourceTitle => 'ลบแหล่งข้อมูล';

  @override
  String libDeleteSourceBody(String name) {
    return 'ลบแหล่ง «$name» หรือไม่?\nจะล้างเฉพาะดัชนีในคลัง ไม่ลบไฟล์ต้นฉบับบนเครื่องหรือ NAS';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'ลบแหล่ง «$name» แล้ว';
  }

  @override
  String get libSourceEditConfig => 'แก้ไขการตั้งค่า';

  @override
  String get libSourceRescan => 'สแกนใหม่';

  @override
  String get libSourceSpeedTest => 'ทดสอบความเร็ว';

  @override
  String get libScanCancelledNote => '(หยุดด้วยตนเอง เก็บผลที่สแกนไว้)';

  @override
  String get libScanLimitNote => '(ครบขีดจำกัดต่อรอบ แนะนำระบุโฟลเดอร์ย่อย)';

  @override
  String libScanSkippedNote(String count) {
    return ' ข้าม $count โฟลเดอร์ที่มีปัญหา';
  }

  @override
  String libScanRemovedNote(String count) {
    return ' ล้าง $count รายการที่หายไป';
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
    return 'สแกนเสร็จ: พบ $count วิดีโอใน «$name»$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'สแกนเสร็จ: พบ $count วิดีโอใน «$name» ล้าง $removed รายการที่หายไป';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'สแกนเสร็จ: พบ $count วิดีโอใน «$name»';
  }

  @override
  String libScanFailed(String error) {
    return 'สแกนล้มเหลว: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'เปิดสิทธิ์ «เข้าถึงไฟล์ทั้งหมด»';

  @override
  String get libAllFilesAccessBody =>
      'การซ่อนโฟลเดอร์ครั้งแรกต้องเปิดสิทธิ์นี้ครั้งเดียว จากนั้นซ่อน/กู้คืนได้ในแตะเดียว';

  @override
  String get libAllFilesAccessGrantBtn => 'ไปเปิดสิทธิ์';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'ไม่ได้เปิดสิทธิ์เข้าถึงไฟล์ทั้งหมด ยกเลิกการซ่อนแล้ว';

  @override
  String get libMigrateLegacyTitle => 'ย้ายวิดีโอส่วนตัวรุ่นเก่าหรือไม่?';

  @override
  String get libMigrateLegacyBody =>
      'หลังย้ายจะเล่นได้ตรงจากคลังและฟีด ป้องกันด้วยล็อกแอปอย่างเดียว';

  @override
  String libMigrateLegacyDone(String count) {
    return 'ย้าย $count วิดีโอไปยังดาวน์โหลดส่วนตัวแล้ว';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'ย้ายไม่เสร็จ: $error';
  }

  @override
  String get libContinueBtn => 'ทำต่อ';

  @override
  String get libLockHideShort => 'ล็อกซ่อน';

  @override
  String get libIosMoveProDesc =>
      'ย้ายวิดีโอจากอัลบั้มเข้าสู่โฟลเดอร์ส่วนตัวของแอป';

  @override
  String get libIosFilesAppName => 'แอป «ไฟล์»';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'กู้คืน $count วิดีโอไปที่ $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return 'ล็อกและซ่อน $count วิดีโอ?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'วิดีโอจะปรากฏใน $dest หลังกู้คืน';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'วิดีโอจะปรากฏใน $dest และสร้างรายการใหม่ในอัลบั้ม';
  }

  @override
  String libIosLockBody(String size) {
    return 'จะนำเข้าราว $size และให้ระบบยืนยันลบต้นฉบับหลังตรวจสอบ มีผลกับ iCloud ด้วย การลบ AIxPlayer จะลบวิดีโอส่วนตัว ควรสำรองข้อมูลไว้';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'กู้คืนไปที่ $dest แล้ว';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'ย้ายเข้าอัลบั้มส่วนตัวแล้ว เห็นเฉพาะใน AIxPlayer';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'ดำเนินการไม่เสร็จ รีเฟรชคลังเพื่อตรวจสอบ: $error';
  }

  @override
  String get libIosLockFolderTitle => 'ล็อกและซ่อนทั้งโฟลเดอร์?';

  @override
  String get libIosLockFolderBody =>
      'ไฟล์ทั้งหมดจะย้ายจากแอป «ไฟล์» เข้า AIxPlayer และจะหายเมื่อลบแอป กรุณาสำรองข้อมูลก่อน';

  @override
  String get libToggleFolderVisFailed => 'สลับการมองเห็นโฟลเดอร์ล้มเหลว';

  @override
  String libFolderHiddenSnack(String name) {
    return 'ล็อกซ่อน «$name» แล้ว (เห็นเฉพาะในแอป)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return 'ยกเลิกซ่อน «$name» แล้ว (แจ้งอัลบั้มสแกนใหม่แล้ว)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'รีเฟรชแล้ว พบวิดีโอในเครื่องใหม่ $count เรื่อง';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'คลังในเครื่องเป็นปัจจุบันแล้ว ($count เรื่อง)';
  }

  @override
  String get libNetRefreshFailed =>
      'รีเฟรชคลังเครือข่ายล้มเหลว ตรวจสอบการเชื่อมต่อแล้วลองใหม่';

  @override
  String libNetRefreshFailNote(String count) {
    return ' ล้มเหลว $count แหล่ง';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'รีเฟรชคลังเครือข่ายแล้ว ($count วิดีโอ$removed$failed)';
  }

  @override
  String get libCleanupProName => 'ตรวจจับวิดีโอซ้ำและผู้ช่วยลดพื้นที่';

  @override
  String get libCleanupProDesc =>
      'วิเคราะห์ไฟล์ใหญ่ไม่ค่อยดูและตรวจซ้ำด้วยลายนิ้วมือมีใน Pro การลบปกติและถังใช้ฟรี';

  @override
  String libCleanupFailed(String error) {
    return 'เคลียร์ล้มเหลว: $error';
  }

  @override
  String get libIosUnknownLocalSource => 'ยืนยันแหล่งวิดีโอในเครื่องไม่ได้';

  @override
  String libIosDeletedCount(String count) {
    return 'ลบ $count วิดีโอแล้ว';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return 'ลบ $count ไม่สำเร็จ $failed (คงรายการไว้)';
  }

  @override
  String get libLocalTrashEmpty => 'ถังรอเคลียร์ในเครื่องว่างอยู่';

  @override
  String get libEmptyLocalTrashTitle => 'ล้างถังรอเคลียร์ในเครื่อง?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'จะลบทั้งหมด $count เรื่อง ($size) รวมรายการที่ถูกซ่อนด้วยตัวกรอง ไฟล์ในแอปไม่สามารถกู้คืนได้ และหากยกเลิกยืนยันอัลบั้มจะหยุดทั้งหมด';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'จะลบทั้งหมด $count เรื่อง ($size) รวมรายการที่ถูกซ่อนด้วยตัวกรอง ไม่สามารถกู้คืนได้';
  }

  @override
  String get libConfirmEmptyBtn => 'ยืนยันล้าง';

  @override
  String get libEmptyTrashCancelled => 'ยกเลิกการล้างแล้ว เก็บวิดีโอทั้งหมดไว้';

  @override
  String libEmptyTrashFailed(String error) {
    return 'ล้างไม่เสร็จ: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return 'ล้าง .swipe_trash แล้ว คืนพื้นที่ $count ไฟล์';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'กู้คืนแล้ว: $title';
  }

  @override
  String get libAiSearchProName => 'ค้นหาเชิงความหมายภาษาธรรมชาติ AI';

  @override
  String get libAiSearchProDesc =>
      'ค้นหา AI ข้ามคลังมีใน Pro ค้นหาด้วยคำและกรองแท็กใช้ฟรี';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'เปลี่ยนมุมมองเป็น: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'เลือกเค้าโครงมุมมองวิดีโอ';

  @override
  String get libSortNewestShort => 'ล่าสุด';

  @override
  String get libSortOldestShort => 'เก่าสุด';

  @override
  String get libSortNameAscShort => 'ชื่อ A-Z';

  @override
  String get libSortNameDescShort => 'ชื่อ Z-A';

  @override
  String get libSortSizeDescShort => 'ใหญ่สุด';

  @override
  String get libSortSizeAscShort => 'เล็กสุด';

  @override
  String get libSortDurationDescShort => 'ยาวสุด';

  @override
  String get libSortDurationAscShort => 'สั้นสุด';

  @override
  String get libSortLastPlayed => 'ดูล่าสุด';

  @override
  String get libSortPlayCountDescShort => 'ดูมากสุด';

  @override
  String get libSortPlayCountAscShort => 'ดูน้อยสุด';

  @override
  String get libSortColdLargeShort => 'ใหญ่ไม่ค่อยดู';

  @override
  String get libEmptyTrashIos => 'ถังรอเคลียร์ว่างอยู่';

  @override
  String get libEmptyTrashSwipe => 'ถังรอเคลียร์ (.swipe_trash) ว่างอยู่';

  @override
  String get libEmptyUnwatched => 'ไม่มีวิดีโอที่ยังไม่ได้ดู';

  @override
  String get libEmptyDisliked => 'ไม่มีวิดีโอ «ไม่สนใจ»';

  @override
  String get libEmptyCached => 'ไม่มีวิดีโอเครือข่ายที่แคชไว้';

  @override
  String libEmptySizeFilter(String range) {
    return 'ไม่มีวิดีโอตรงช่วงขนาด ($range)';
  }

  @override
  String get libEmptyTagFilter => 'ไม่มีวิดีโอตรงตัวกรองหมวด/แท็ก';

  @override
  String get libEmptyNetwork =>
      'ไม่มีวิดีโอเครือข่าย รองรับ SMB / NFS / WebDAV';

  @override
  String get libEmptyLocal => 'ไม่มีวิดีโอในเครื่อง กดสแกนหรือเพิ่มโฟลเดอร์';

  @override
  String get libTagFilterSheetTitle => 'กรองหมวดหมู่และแท็ก';

  @override
  String get libManageCatsBtn => 'จัดการหมวดหมู่';

  @override
  String get libSearchCatOrTagHint => 'ค้นหาหมวดหมู่หรือแท็ก…';

  @override
  String get libCatGroupSelected => 'เลือกทั้งกลุ่มแล้ว';

  @override
  String get libFilterWholeCat => 'กรองทั้งกลุ่ม';

  @override
  String get libCatTagFilterChip => 'หมวด/แท็ก';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'หมวด/แท็ก ($count)';
  }

  @override
  String get libSortNewestOpt => 'ล่าสุด (วันที่ใหม่ไปเก่า)';

  @override
  String get libSortOldestOpt => 'เก่าสุด (วันที่เก่าไปใหม่)';

  @override
  String get libSortSizeDescOpt => 'ขนาดใหญ่ไปเล็ก';

  @override
  String get libSortSizeAscOpt => 'ขนาดเล็กไปใหญ่';

  @override
  String get libSortNameAscOpt => 'ชื่อ A-Z';

  @override
  String get libSortNameDescOpt => 'ชื่อ Z-A';

  @override
  String get libSortDurationDescOpt => 'ความยาวมากไปน้อย';

  @override
  String get libSortDurationAscOpt => 'ความยาวน้อยไปมาก';

  @override
  String get libSortPlayCountDescOpt => 'ดูบ่อยสุดก่อน';

  @override
  String get libSortPlayCountAscOpt => 'ดูน้อยสุดก่อน';

  @override
  String get libSortColdLargeOpt => 'ไฟล์ใหญ่ไม่ค่อยดูก่อน';

  @override
  String get libCloseSortMenu => 'ปิดเมนูเรียงลำดับ';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first (ออฟไลน์ $count แหล่ง)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nกำลังแสดงข้อมูลแคชในเครื่อง วิดีโอที่แคชยังเล่นได้';
  }

  @override
  String get libCheckingSourcesBtn => 'กำลังตรวจ';

  @override
  String get libSortModeTooltip => 'เรียงลำดับ';

  @override
  String get libClearFiltersBtn => 'ล้างตัวกรอง';

  @override
  String get libRestoreToPhotosBtn => 'กู้คืนไปอัลบั้ม';

  @override
  String get libRestoreBtn => 'กู้คืน';

  @override
  String get libBatchClearCacheBtn => 'ล้างแคช';

  @override
  String get libBatchCacheSelectedBtn => 'แคชที่เลือก';

  @override
  String get libBatchAiEnrichBtn => 'AI วิเคราะห์';

  @override
  String get libIosMovingBanner =>
      'กำลังย้ายและตรวจสอบวิดีโอ โปรดเปิดแอปค้างไว้';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (แตะสลับ · กดค้างเลือก)';
  }

  @override
  String get libSearchVideosHint => 'ค้นหาวิดีโอ…';

  @override
  String get libClearSearchTooltip => 'ล้างคำค้น';

  @override
  String get libMoreActionsTooltip => 'การทำงานเพิ่มเติม';

  @override
  String libScanAllLocalDone(String count) {
    return 'สแกนคลังเครื่องเสร็จ: พบ $count วิดีโอ';
  }

  @override
  String get libMigrateLegacyMenu => 'ย้ายวิดีโอส่วนตัวรุ่นเก่า';

  @override
  String get libScanAllLocalMenu => 'สแกนวิดีโอทั้งหมดในเครื่อง';

  @override
  String get libCacheTasksMenu => 'งานแคชและความคืบหน้า';

  @override
  String get libManageSourceTooltip => 'จัดการแหล่งข้อมูล';

  @override
  String get libFilterUnwatched => 'ยังไม่ดู';

  @override
  String get libFilterCached => 'แคชแล้ว';

  @override
  String get libEmptyLocalTrashTooltip => 'ล้างถังรอเคลียร์ในเครื่อง';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'กำลังสแกน WebDAV: $dirs โฟลเดอร์ · $videos วิดีโอ · พร้อมกัน $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return 'กำลังสแกน $protocol: $dirs โฟลเดอร์ · $videos วิดีโอ$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · ข้าม $count';
  }

  @override
  String get libStopBtn => 'หยุด';

  @override
  String get libAddNetworkSourceBtn => 'เพิ่มแหล่งเครือข่าย';

  @override
  String get libCurrentFolderEmpty => 'โฟลเดอร์นี้ไม่มีวิดีโอ';

  @override
  String get libBackToRootBtn => 'กลับไปโฟลเดอร์หลัก';

  @override
  String get libFolderLockProName => 'ล็อกและซ่อนโฟลเดอร์';

  @override
  String get libFolderLockProDesc =>
      'เมื่อล็อก วิดีโอจะเห็นเฉพาะใน AIxPlayer ไม่แสดงในอัลบั้มเครื่อง เปิดใช้ Pro เพื่อใช้งาน';

  @override
  String libSpeedTestTitle(String name) {
    return 'ทดสอบความเร็ว · $name';
  }

  @override
  String get libSpeedTestRunning => 'กำลังทดสอบความหน่วงและความเร็วอ่านจริง…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'ความหน่วง: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'ความเร็วอ่าน: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'ตัวอย่าง: $mb MB / $sec วินาที';
  }

  @override
  String get libSpeedTestNoVideos => 'ไม่มีวิดีโอในแหล่งนี้สำหรับวัดความเร็ว';

  @override
  String get libSpeedTestNoSample => 'ไม่สามารถเก็บตัวอย่างความเร็วได้';

  @override
  String libSpeedTestQuality(String quality) {
    return 'การประเมินความลื่น: $quality';
  }

  @override
  String get libSpeedTestFailed => 'ทดสอบความเร็วล้มเหลว';

  @override
  String get libSpeedTestRetestBtn => 'ทดสอบอีกครั้ง';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return 'เล่น $count ครั้ง';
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
