// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppStringsVi extends AppStrings {
  AppStringsVi([String locale = 'vi']) : super(locale);

  @override
  String get tabFeed => 'Lướt xem';

  @override
  String get tabLibrary => 'Thư viện';

  @override
  String get tabLocalLibrary => 'Cục bộ';

  @override
  String get tabNetworkLibrary => 'Mạng';

  @override
  String get tabBrowser => 'Trình duyệt';

  @override
  String get tabSettings => 'Cài đặt';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get sectionAppearanceLanguage => 'Giao diện & Ngôn ngữ';

  @override
  String get themeTitle => 'Giao diện';

  @override
  String get languageTitle => 'Ngôn ngữ';

  @override
  String get followSystem => 'Theo hệ thống (Khuyên dùng)';

  @override
  String get followSystemShort => 'Hệ thống';

  @override
  String get followSystemSubtitle =>
      'Khớp ngôn ngữ thiết bị, bản dịch tinh chỉnh cho 20 ngôn ngữ phổ biến';

  @override
  String get searchLanguageHint => 'Tìm ngôn ngữ hoặc vùng…';

  @override
  String get languagePickerTitle => 'Chọn ngôn ngữ (20 ngôn ngữ tinh chỉnh)';

  @override
  String get themeIosDark => 'iOS Tối';

  @override
  String get themeIosLight => 'iOS Sáng';

  @override
  String get themeObsidian => 'Vàng Obsidian';

  @override
  String get themeAurora => 'Xanh Cực Quang';

  @override
  String get themeSakura => 'Sương Sakura';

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
  String get sectionPlaybackStorage => 'Xóa & Bộ nhớ đệm';

  @override
  String get deleteMoveToTrashTitle => 'Chuyển vào .swipe_trash (Khuyên dùng)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Có thể khôi phục hoặc dọn sạch sau trong bộ lọc Thùng rác';

  @override
  String get deletePermanentTitle => 'Xóa vĩnh viễn sau khi xác nhận';

  @override
  String get deletePermanentSubtitle =>
      'Xóa ngay tệp khỏi bộ nhớ máy hoặc NAS (không thể hoàn tác)';

  @override
  String get thumbnailCacheTitle => 'Bộ nhớ đệm ảnh thu nhỏ';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return 'Ẩn bằng .nomedia · Giới hạn $cap · Đang dùng $size MB';
  }

  @override
  String get clearCacheButton => 'Xóa';

  @override
  String get cacheClearedSnack => 'Đã xóa bộ nhớ đệm ảnh thu nhỏ';

  @override
  String get sectionPrivacy => 'Quyền riêng tư & Bảo mật';

  @override
  String get privacyCurtainTitle => 'Làm mờ & Tạm dừng khi chạy nền';

  @override
  String get privacyCurtainSubtitle =>
      'Làm mờ màn hình ngay khi rời khỏi ứng dụng';

  @override
  String get secureScreenTitle => 'Chặn chụp màn hình & xem trước đa nhiệm';

  @override
  String get secureScreenSubtitle =>
      'Ẩn khung hình hiện tại trong trình chuyển đổi ứng dụng Android (FLAG_SECURE)';

  @override
  String get appLockTitle => 'Khóa ứng dụng (PIN)';

  @override
  String get appLockSubtitle => 'Yêu cầu mở khóa khi mở hoặc quay lại ứng dụng';

  @override
  String get biometricTitle => 'Cho phép mở khóa sinh trắc học';

  @override
  String get sectionAiEngine => 'Phân tích AI & Mô hình';

  @override
  String get aiSubtitle =>
      'Hỗ trợ mô hình đa phương thức có thị giác (cục bộ hoặc API đám mây) để tự động tóm tắt, gắn thẻ và tìm kiếm ngữ nghĩa.';

  @override
  String get saveAndTestConnection => 'Lưu & Kiểm tra';

  @override
  String get testingConnection => 'Đang kiểm tra…';

  @override
  String get favorite => 'Yêu thích';

  @override
  String get favorited => 'Đã thích';

  @override
  String get notInterested => 'Không quan tâm';

  @override
  String get undoNotInterested => 'Hoàn tác Không quan tâm';

  @override
  String get markedNotInterestedSnack => 'Đã đánh dấu không quan tâm';

  @override
  String get undoAction => 'Hoàn tác';

  @override
  String get manageTags => 'Quản lý thẻ';

  @override
  String get tagInputHint => 'Nhập thẻ (cách nhau bằng dấu phẩy)…';

  @override
  String get addTagButton => 'Thêm';

  @override
  String get saveButton => 'Lưu';

  @override
  String get existingTagsTitle => 'Thẻ hiện có';

  @override
  String get enterFullscreen => 'Toàn màn hình';

  @override
  String get exitFullscreen => 'Thoát toàn màn hình';

  @override
  String get exitClearScreen => 'Hiện điều khiển';

  @override
  String get audioOnlyHeader => 'Chế độ âm thanh · Đang phát nền';

  @override
  String get switchToVideo => 'Hiện video';

  @override
  String get emptyFeedTitle => 'Chưa có video';

  @override
  String get emptyFeedSubtitle =>
      'Vào Thư viện để thêm thư mục cục bộ hoặc nguồn NAS (SMB) qua LAN rồi bắt đầu lướt xem.';

  @override
  String get scanLocalNow => 'Tải video trên máy';

  @override
  String get goToLibrary => 'Mở Thư viện';

  @override
  String get viewsUnit => 'lượt xem';

  @override
  String get libraryTitle => 'Thư viện';

  @override
  String get localLibraryTitle => 'Cục bộ';

  @override
  String get networkLibraryTitle => 'Mạng';

  @override
  String get allSources => 'Tất cả nguồn';

  @override
  String get filterAll => 'Tất cả';

  @override
  String get filterFavorites => 'Yêu thích';

  @override
  String get filterDisliked => 'Không thích';

  @override
  String get filterTrash => 'Thùng rác';

  @override
  String get searchLibraryHint => 'Tìm tiêu đề hoặc thẻ…';

  @override
  String get tagMatchAny => 'Khớp bất kỳ';

  @override
  String get tagMatchAll => 'Khớp tất cả';

  @override
  String get clearTagFilter => 'Xóa bộ lọc thẻ';

  @override
  String get batchSelect => 'Chọn';

  @override
  String get exitBatchSelect => 'Xong';

  @override
  String get selectAll => 'Chọn tất cả';

  @override
  String get deselectAll => 'Bỏ chọn hết';

  @override
  String get restoreInterested => 'Khôi phục';

  @override
  String get deleteSelected => 'Xóa';

  @override
  String get autoPlayNext => 'Tự phát video tiếp';

  @override
  String get autoPlayNextHint => 'Tự động chuyển khi video kết thúc';

  @override
  String get cleanupToTrash => 'Chuyển vào Thùng rác';

  @override
  String get tagFilterLabel => 'Thẻ';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get commonConfirm => 'Xác nhận';

  @override
  String get commonSave => 'Lưu';

  @override
  String get commonCopy => 'Sao chép';

  @override
  String get commonClose => 'Đóng';

  @override
  String get commonDelete => 'Xóa';

  @override
  String get commonEdit => 'Sửa';

  @override
  String get commonAdd => 'Thêm';

  @override
  String get commonRetry => 'Thử lại';

  @override
  String get commonDone => 'Xong';

  @override
  String get commonReset => 'Đặt lại';

  @override
  String get commonClear => 'Xóa';

  @override
  String get commonBack => 'Quay lại';

  @override
  String get commonGotIt => 'Đã hiểu';

  @override
  String get commonUnknown => 'Không rõ';

  @override
  String get commonEnabled => 'Bật';

  @override
  String get commonDisabled => 'Tắt';

  @override
  String get commonLoading => 'Đang tải…';

  @override
  String get commonRefresh => 'Làm mới';

  @override
  String get commonSearch => 'Tìm kiếm';

  @override
  String get commonMore => 'Thêm';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Có';

  @override
  String get commonNo => 'Không';

  @override
  String get commonNever => 'Không bao giờ';

  @override
  String commonSeconds(String count) {
    return '$count giây';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro Trọn đời';

  @override
  String get proHeroSubtitle =>
      'Mua một lần · Dùng ngoại tuyến mọi thiết bị · Bao gồm mọi bản cập nhật';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Đã kích hoạt: $tier (ID $id)';
  }

  @override
  String get proPromoBanner =>
      'Ưu đãi có hạn: ¥4.9 (gốc ¥24.9). Kết thúc sau 3 tháng. Bản quyền trọn đời.';

  @override
  String get proBenefitsTitle => 'Quyền lợi Pro';

  @override
  String get proBenefitVaultTitle => 'Thư mục riêng tư ẩn';

  @override
  String get proBenefitVaultSub =>
      'Ghi .nomedia để thư mục chỉ hiện trong AIxPlayer, ẩn khỏi bộ sưu tập hệ thống';

  @override
  String get proBenefitAiTitle => 'Bộ gắn thẻ & tìm kiếm AI';

  @override
  String get proBenefitAiSub =>
      'Tự gắn thẻ bằng khung hình, tìm kiếm ngôn ngữ tự nhiên, gợi ý thông minh và mẫu phân loại AI';

  @override
  String get proBenefitThemesTitle => '10 chủ đề tinh chọn & biểu tượng riêng';

  @override
  String get proBenefitThemesSub =>
      'Mở khóa Catppuccin, Tokyo Night, Nord, Rosé Pine và biểu tượng yêu thích tùy chỉnh';

  @override
  String get proBenefitDownloadsTitle => 'Tải xuống nhanh không giới hạn';

  @override
  String get proBenefitDownloadsSub =>
      'Bỏ giới hạn 3 lượt/ngày, hỗ trợ tải đa luồng và tiếp tục tải khi gián đoạn';

  @override
  String get proBenefitStatsTitle => 'Thống kê sâu & dọn dung lượng';

  @override
  String get proBenefitStatsSub =>
      'Tìm video trùng bằng dấu vân tay, dọn tệp lớn ít xem và báo cáo ngày/tuần/tháng/năm';

  @override
  String get proBenefitPriorityTitle => 'Hỗ trợ ưu tiên & trải nghiệm sớm';

  @override
  String get proBenefitPrioritySub =>
      'Ưu tiên các tính năng được yêu cầu nhiều và dùng sớm bản cập nhật mới';

  @override
  String get proPromoSectionTitle => 'Giá ưu đãi ra mắt';

  @override
  String get proPromoSectionSub =>
      'Ưu đãi có hạn 3 tháng. Bản quyền đã mua có hiệu lực vĩnh viễn, không phí phát sinh.';

  @override
  String get proPromoTag => 'ƯU ĐÃI';

  @override
  String get proPromoPermanentNote =>
      'Bản quyền trọn đời · Về giá ¥24.9 sau 3 tháng';

  @override
  String get proPromoOriginalPrice => 'Gốc ¥24.9';

  @override
  String get proHowToBuyTitle => 'Cách nhận mã kích hoạt';

  @override
  String get proHowToBuyStepsZh =>
      '1. Sao chép số nhóm QQ chính thức bên dưới và tham gia\n2. Liên hệ quản trị viên để nhận mã kích hoạt (AIX-...)\n3. Dán lại vào ứng dụng để mở khóa mọi tính năng Pro ngoại tuyến';

  @override
  String proOfficialQqGroup(String group) {
    return 'Nhóm QQ chính thức: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'Đã sao chép nhóm QQ: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'Đã sao chép nhóm QQ $group. Tìm trong QQ để tham gia và liên hệ quản trị viên.';
  }

  @override
  String get proCopyQqBuyBtn => 'Sao chép nhóm QQ để mua';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Sao chép hoặc truy cập kho GitHub chính thức bên dưới\n2. Mở Issue để liên hệ tác giả và yêu cầu mã Pro (AIX-...)\n3. Dán mã vào ứng dụng để mở khóa toàn bộ tính năng Pro ngoại tuyến';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'Đã sao chép liên kết GitHub: $url';
  }

  @override
  String get proCopyGithubBtn => 'Sao chép GitHub để liên hệ tác giả';

  @override
  String get proEnterExistingKeyBtn => 'Tôi đã có mã · Kích hoạt ngay';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '\"$feature\" là tính năng Pro. Phát video cơ bản, gắn thẻ thủ công, đọc .nfo cục bộ, chủ đề cơ bản và 3 lượt tải/ngày vẫn miễn phí.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Ưu đãi trọn đời có hạn:\n· Giá ưu đãi ¥4.9 (gốc ¥24.9)\n· Kết thúc sau 3 tháng rồi về giá gốc';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Nhận mã kích hoạt:\nNhóm QQ: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Liên hệ trên GitHub để nhận mã kích hoạt:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Nhập mã';

  @override
  String get proBuyCodeBtn => 'Mua Pro';

  @override
  String get proActivateDialogTitle => 'Kích hoạt AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'Dán mã kích hoạt ngoại tuyến bắt đầu bằng AIX- để mở khóa mọi tính năng Pro mà không cần mạng.';

  @override
  String get proActivateEmptyErr =>
      'Vui lòng nhập mã kích hoạt bắt đầu bằng AIX-';

  @override
  String get proActivateInvalidErr =>
      'Mã không hợp lệ, đã hết hạn hoặc sai định dạng. Vui lòng kiểm tra và thử lại.';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'Đã kích hoạt $tier (ID $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Chưa có mã? Ưu đãi trọn đời ¥4.9 (gốc ¥24.9, hết hạn sau 3 tháng). Vào nhóm QQ chính thức $group để nhận mã.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Chưa có mã? Liên hệ tác giả qua GitHub ($url) để yêu cầu mã kích hoạt Pro trọn đời.';
  }

  @override
  String get proActivateBuyRowBtn => 'Nhận mã · Xem quyền lợi & giá Pro';

  @override
  String get proClearLicenseBtn => 'Xóa bản quyền';

  @override
  String get proActivateNowBtn => 'Kích hoạt';

  @override
  String get proTierFounder50 => 'Thành viên Sáng lập';

  @override
  String get proTierEarly100 => 'Sáng lập Đặt sớm';

  @override
  String get proTierEarly300 => 'Trọn đời Đặt sớm';

  @override
  String get proTierEarly500 => 'Trọn đời Trải nghiệm sớm';

  @override
  String get proTierDefault => 'Pro Trọn đời';

  @override
  String get speedQualityLatencyOnly => 'Chỉ kiểm tra độ trễ';

  @override
  String get speedQualityUltra => 'Siêu nhanh (mượt 4K remux)';

  @override
  String get speedQualitySmooth => 'Mượt (tốt cho 1080p / 4K)';

  @override
  String get speedQualityGood => 'Tốt (mượt 1080p)';

  @override
  String get speedQualitySlow => 'Chậm (bitrate cao dễ giật)';

  @override
  String get cacheStrategyInstant => 'Lưu đệm ngay';

  @override
  String get cacheStrategyBalanced => 'Cân bằng thông minh';

  @override
  String get cacheStrategyDeepWatch => 'Xem sâu (Mặc định)';

  @override
  String get cacheStrategyDisabled => 'Chỉ phát trực tiếp (Không lưu đệm)';

  @override
  String get cacheStrategyInstantDesc =>
      'Lưu đệm toàn bộ video ở nền ngay khi bắt đầu phát; hợp khi dùng Wi-Fi nhanh';

  @override
  String get cacheStrategyBalancedDesc =>
      'Lưu đệm sau khi xem ≥ 5 giây hoặc ≥ 30% để tránh tốn bộ nhớ khi lướt nhanh';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Lưu đệm sau khi xem ≥ 15 giây hoặc ≥ 60% để tiết kiệm dung lượng';

  @override
  String get cacheStrategyDisabledDesc =>
      'Phát trực tiếp không lưu tệp đệm cục bộ';

  @override
  String get cacheRetention1Day => '1 ngày';

  @override
  String get cacheRetention3Days => '3 ngày';

  @override
  String get cacheRetention7Days => '7 ngày (Mặc định)';

  @override
  String get cacheRetention30Days => '30 ngày';

  @override
  String get cacheRetentionForever => 'Mãi mãi';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (Mặc định)';

  @override
  String get cacheTriggerAuto => 'Tự lưu đệm';

  @override
  String get cacheTriggerManual => 'Lưu đệm thủ công';

  @override
  String get cachePausedDownload => 'Đã tạm dừng';

  @override
  String get cacheCanceledDownload => 'Đã hủy';

  @override
  String get aiModeStrict => 'Nghiêm ngặt (Chỉ thẻ sẵn có)';

  @override
  String get aiModePreferExisting => 'Ưu tiên thẻ sẵn + Ít thẻ mới';

  @override
  String get aiModeFree => 'Tạo tự do';

  @override
  String get aiModeStrictDesc =>
      'Chỉ gán thẻ có sẵn từ các danh mục đã chọn; không tự bịa thẻ mới.';

  @override
  String get aiModePreferExistingDesc =>
      'Khớp thẻ sẵn có trước, chỉ thêm 1–2 thẻ mới khi thực sự cần.';

  @override
  String get aiModeFreeDesc =>
      'Cho phép AI tự do tạo thẻ từ khung hình và tiêu đề.';

  @override
  String get portraitAutoClear1s => '1 giây';

  @override
  String get portraitAutoClear3s => '3 giây (Mặc định)';

  @override
  String get portraitAutoClear5s => '5 giây';

  @override
  String get portraitAutoClear10s => '10 giây';

  @override
  String get portraitAutoClearNever => 'Không bao giờ';

  @override
  String get favIconHeart => 'Trái tim mềm';

  @override
  String get favIconStar => 'Ngôi sao bo tròn';

  @override
  String get favIconBookmark => 'Dải đánh dấu';

  @override
  String get favIconDiamond => 'Kim cương sáng';

  @override
  String get favIconSparkle => 'Lấp lánh';

  @override
  String get favIconCustom => 'Biểu tượng tùy chỉnh';

  @override
  String get favIconHidden => 'Ẩn';

  @override
  String get edgeSpeedTiered => 'Thanh phân nấc (Khuyên dùng)';

  @override
  String get edgeSpeedCapsule => 'Thanh con nhộng Apple';

  @override
  String get edgeSpeedTieredDesc =>
      'Hiển thị rõ các mức 2x / 1.5x / 1.25x / 1x / 0.75x dễ chỉnh không cần nhìn';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Thanh mảnh bán trong suốt ít che màn hình; tự mờ sau 1 giây';

  @override
  String get edgeActionVariableSpeed => 'Thanh nhiều tốc độ';

  @override
  String get edgeActionFixed2xLock => 'Cố định 2x (Trượt xuống để khóa)';

  @override
  String get edgeActionMenu => 'Mở menu phát lại';

  @override
  String get edgeActionDeleteSlide => 'Xóa video (Trượt để xác nhận)';

  @override
  String get edgeActionFixed2xLockShort => 'Cố định 2x';

  @override
  String get edgeActionMenuShort => 'Menu';

  @override
  String get edgeActionDeleteSlideShort => 'Trượt xóa';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Nhấn giữ để mở thanh tốc độ 5 mức; trượt lên/xuống và thả để áp dụng';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Nhấn giữ để tua 2x, trượt xuống biểu tượng khóa để giữ nguyên; thả tại chỗ để về 1x';

  @override
  String get edgeActionMenuDesc =>
      'Mở menu tùy chọn phát lại từ hai cạnh màn hình';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Hiện bong bóng xóa cạnh ngón cái; trượt vào và thả để xóa';

  @override
  String get videoFitContain => 'Vừa khung';

  @override
  String get videoFitCover => 'Lấp đầy màn hình';

  @override
  String get videoFitFill => 'Kéo giãn';

  @override
  String get libBrowseFolder => 'Thư mục';

  @override
  String get libBrowseGrid2 => 'Lưới 2 cột';

  @override
  String get libBrowseGrid3 => 'Lưới 3 cột';

  @override
  String get libBrowseList => 'Danh sách';

  @override
  String get feedSourceAll => 'Tất cả video';

  @override
  String get feedSourceLocalOnly => 'Chỉ cục bộ';

  @override
  String get feedSourceNetworkOnly => 'Chỉ mạng';

  @override
  String get feedSourceCustom => 'Nguồn tùy chọn';

  @override
  String get feedSourceAllDesc => 'Trộn video từ cả thư viện cục bộ và mạng';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Chỉ video trên thiết bị và thư mục cục bộ';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'Chỉ video từ SMB / WebDAV / NFS / nguồn từ xa';

  @override
  String get feedSourceCustomDesc =>
      'Chỉ video từ các nguồn và thư mục đã chọn';

  @override
  String get netThumbAlways => 'Luôn trích xuất';

  @override
  String get netThumbCachedOnly => 'Theo nhu cầu (Khuyên dùng)';

  @override
  String get netThumbDisabled => 'Tắt';

  @override
  String get netThumbAlwaysDesc =>
      'Tự động trích xuất ảnh bìa hiển thị khi duyệt và khi phát';

  @override
  String get netThumbCachedOnlyDesc =>
      'Không tải nền khi duyệt; chỉ lưu ảnh bìa khi lưu đệm, tải về hoặc phát 3 giây';

  @override
  String get netThumbDisabledDesc =>
      'Không trích xuất hay lưu ảnh bìa video mạng; chỉ hiện ảnh giữ chỗ';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (Mặc định)';

  @override
  String get iosDestAsk => 'Hỏi mỗi lần';

  @override
  String get iosDestAskDesc => 'Chọn nơi lưu trước mỗi lần tải';

  @override
  String get iosDestPhotos => 'Ảnh';

  @override
  String get iosDestPhotosDesc =>
      'Video đã lưu xuất hiện trực tiếp trong ứng dụng Ảnh của iPhone';

  @override
  String get iosDestFiles => 'Tệp · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Lưu trong thư mục Tệp của ứng dụng mà không thêm vào Ảnh';

  @override
  String get iosDestPrivate => 'Chỉ AIxPlayer';

  @override
  String get iosDestPrivateDesc =>
      'Lưu riêng tư trong ứng dụng; sẽ mất nếu gỡ cài đặt';

  @override
  String get iosDestDialogTitle => 'Chọn nơi lưu tải xuống';

  @override
  String get iosDestRemember => 'Ghi nhớ lựa chọn';

  @override
  String get dupReasonFingerprint => 'Cùng kích thước và dấu vân tay đầu/cuối';

  @override
  String get dupReasonNameSize => 'Cùng tên tệp và kích thước';

  @override
  String get dupReasonSimilarTitle =>
      'Tiêu đề chuẩn hóa trùng khớp (có thể khác chất lượng)';

  @override
  String get updateErrRateLimited =>
      'Đã đạt giới hạn GitHub. Vui lòng thử lại sau.';

  @override
  String updateErrHttp(String code) {
    return 'Kiểm tra thất bại (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Không đọc được phiên bản từ xa';

  @override
  String get updateErrTimeout =>
      'Hết thời gian kết nối. Có thể không truy cập được GitHub.';

  @override
  String get updateErrParse => 'Không phân tích được thông tin phiên bản';

  @override
  String get updateErrNetwork => 'Lỗi mạng. Có thể không truy cập được GitHub.';

  @override
  String get updateUnknownVersion => 'Phiên bản không rõ';

  @override
  String get updateDlUnsupported =>
      'Nền tảng này không hỗ trợ cập nhật APK trong ứng dụng';

  @override
  String get updateDlUnsupportedWeb =>
      'Bản Web không hỗ trợ cập nhật APK trong ứng dụng';

  @override
  String updateDlFailedHttp(String code) {
    return 'Tải thất bại (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'Tệp tải về bị trống';

  @override
  String get updateDlCanceled => 'Đã hủy tải xuống';

  @override
  String get privacyBiometricReason => 'Xác thực để mở khóa AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer đang khóa';

  @override
  String get privacyLockSubtitle =>
      'Nhập mã PIN hoặc dùng sinh trắc học để mở khóa';

  @override
  String get privacyPinHint => 'Nhập PIN';

  @override
  String get privacyPinWrong => 'Sai mã PIN. Vui lòng thử lại.';

  @override
  String get privacyUnlockBtn => 'Mở khóa';

  @override
  String get privacyBiometricBtn => 'Dùng sinh trắc học';

  @override
  String get privacyVaultUnavailableWeb =>
      'Bản xem trước Web không hỗ trợ thư mục ẩn';

  @override
  String get defaultLocalSourceName => 'Thư viện thiết bị (Mặc định)';

  @override
  String get defaultBrowserDownloadTag => 'Tải từ trình duyệt';

  @override
  String get folderHideInvalidPath => 'Đường dẫn thư mục không hợp lệ';

  @override
  String get folderHideWebUnsupported =>
      'Không thể đổi hiển thị bộ sưu tập trên bản Web';

  @override
  String get folderHideSimulated =>
      'Đã đánh dấu ẩn (mô phỏng trên nền tảng không phải di động)';

  @override
  String get folderUnhideDone => 'Đã bỏ ẩn';

  @override
  String get folderHideCleared => 'Đã xóa trạng thái ẩn';

  @override
  String get folderHideNoNativeResult => 'Cầu nối gốc không trả về kết quả';

  @override
  String get folderHideIosHint =>
      'iOS không hỗ trợ ẩn Ảnh bằng .nomedia. Hãy bật Khóa ứng dụng (Face ID) trong Cài đặt.';

  @override
  String get folderHideRecorded => 'Đã ghi nhận thư mục ẩn';

  @override
  String get folderUnhideRecorded => 'Đã xóa bản ghi thư mục ẩn';

  @override
  String get folderHideFailed =>
      'Không thể cập nhật trạng thái hiển thị thư mục';

  @override
  String llmTestConnected(String code) {
    return 'Đã kết nối (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Trạng thái bất thường: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Kết nối thất bại: $error';
  }

  @override
  String get errNetworkOpenStream => 'Không thể mở luồng video mạng';

  @override
  String get errNetworkEmptyStream => 'Luồng video trống';

  @override
  String errSmbConnectFailed(String detail) {
    return 'Kết nối SMB thất bại: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'Xác thực SMB thất bại. Kiểm tra tên người dùng và mật khẩu.';

  @override
  String get errSmbShareNotFound => 'Không tìm thấy thư mục chia sẻ SMB';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'Kết nối WebDAV thất bại: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'Xác thực WebDAV thất bại. Kiểm tra thông tin đăng nhập hoặc token.';

  @override
  String get errWebdavNotFound => 'Không tìm thấy đường dẫn WebDAV (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'Kết nối NFS thất bại: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'Gắn kết NFS thất bại. Kiểm tra đường dẫn xuất và quyền truy cập.';

  @override
  String get errSourceTimeout =>
      'Hết thời gian kết nối. Kiểm tra mạng hoặc địa chỉ máy chủ.';

  @override
  String errGenericFailed(String detail) {
    return 'Thao tác thất bại: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing Tìm kiếm';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Đã xóa dấu trang';

  @override
  String get brwBookmarkAdded => 'Đã thêm dấu trang';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Đã thêm vào \"$folder\"';
  }

  @override
  String get brwSniffedTag => 'Đã bắt';

  @override
  String get brwSniffedSourceName => 'Video web đã bắt';

  @override
  String get brwSavedToNetworkLib => 'Đã lưu vào Thư viện → Mạng';

  @override
  String get brwDailyLimitTitle => 'Đã đạt giới hạn tải hằng ngày';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'Bản miễn phí cho phép tải $limit lần/ngày (hôm nay đã dùng $usedToday/$limit), đặt lại lúc 00:00. Xem trực tuyến và lưu vào Thư viện Mạng không giới hạn. Nâng cấp Pro để tải không giới hạn.';
  }

  @override
  String get brwViewProBenefits => 'Xem quyền lợi Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Đang tải về $target…';
  }

  @override
  String get brwViewProgress => 'Xem tiến độ';

  @override
  String brwDownloadedTo(String target) {
    return 'Đã tải về $target';
  }

  @override
  String get brwPlayNow => 'Phát';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Tải bị gián đoạn (tiếp tục trong Tác vụ): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Xuất dấu trang Chrome';

  @override
  String get brwBookmarksExported =>
      'Đã xuất dấu trang (tương thích Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml =>
      'Đã sao chép HTML dấu trang Chrome vào bộ nhớ tạm';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Nhập HTML dấu trang Chrome / Edge';

  @override
  String get brwImportNoValidBookmarks =>
      'Không tìm thấy dấu trang hợp lệ trong tệp';

  @override
  String brwBookmarksImportedCount(String count) {
    return 'Đã nhập $count dấu trang mới';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Dấu trang ($count)';
  }

  @override
  String get brwImportBtn => 'Nhập';

  @override
  String get brwExportChromeBtn => 'Xuất';

  @override
  String brwAllCount(String count) {
    return 'Tất cả ($count)';
  }

  @override
  String get brwUngrouped => 'Chưa phân nhóm';

  @override
  String get brwBookmarksEmpty =>
      'Chưa có dấu trang. Nhấn biểu tượng ngôi sao trên thanh địa chỉ để lưu trang.';

  @override
  String get brwBookmarkFolderEmpty =>
      'Không có dấu trang nào trong thư mục này';

  @override
  String get brwMoveFolderTooltip => 'Chuyển vào thư mục';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Lịch sử ($count)';
  }

  @override
  String get brwClearAll => 'Xóa hết';

  @override
  String get brwHistoryEmpty => 'Chưa có lịch sử duyệt web';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Lỗi Eruda: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Hãy mở một trang web trước khi chạy kịch bản';

  @override
  String brwScriptRanOnPage(String name) {
    return 'Đã chạy \"$name\" trên trang hiện tại';
  }

  @override
  String get brwHome => 'Trang chủ';

  @override
  String get brwHomeSearchHint => 'Tìm kiếm hoặc nhập URL';

  @override
  String get brwGoTooltip => 'Đi';

  @override
  String get brwFrequentSites => 'Truy cập nhanh';

  @override
  String get brwMyBookmarks => 'Dấu trang của tôi';

  @override
  String get brwManageExport => 'Quản lý / Xuất';

  @override
  String get brwNavBack => 'Lùi';

  @override
  String get brwNavForward => 'Tiến';

  @override
  String get brwStopLoading => 'Dừng';

  @override
  String get brwMenuTooltip => 'Menu trình duyệt';

  @override
  String get brwMenuBookmarks => 'Dấu trang';

  @override
  String get brwMenuHistory => 'Lịch sử';

  @override
  String get brwMenuDownloads => 'Tải xuống';

  @override
  String get brwMenuUserscripts => 'Kịch bản người dùng';

  @override
  String get brwAdblockOn => 'Chặn quảng cáo: Bật';

  @override
  String get brwAdblockOff => 'Chặn quảng cáo: Tắt';

  @override
  String get brwAddBookmark => 'Thêm dấu trang';

  @override
  String get brwReloadPage => 'Tải lại';

  @override
  String get brwBackToHome => 'Trang chủ';

  @override
  String get brwAddressBarHint => 'Nhập URL hoặc từ khóa tìm kiếm';

  @override
  String get brwUnbookmarkTooltip => 'Xóa dấu trang';

  @override
  String get brwBookmarkTooltip => 'Lưu dấu trang';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Đang tải ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Đang tải ($count): $title · $size';
  }

  @override
  String get brwView => 'Xem';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Tải thất bại: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Về trang chủ';

  @override
  String brwFoundVideosCount(String count) {
    return 'Tìm thấy $count video';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return 'Phát hiện $count video';
  }

  @override
  String get brwProbingDurationSize => 'Đang dò thời lượng & kích thước…';

  @override
  String get brwNoSniffedVideos => 'Chưa phát hiện video có thể tải về';

  @override
  String get brwRenameFileTooltip => 'Đổi tên tệp';

  @override
  String get brwProbing => 'Đang dò…';

  @override
  String brwVariantHighest(String label) {
    return '$label (Cao nhất)';
  }

  @override
  String get brwPlay => 'Phát';

  @override
  String get brwDownload => 'Tải về';

  @override
  String get brwCustomFileNameTitle => 'Tên tệp tùy chỉnh';

  @override
  String get brwDownloadFileNameLabel => 'Tên tệp (không kèm phần mở rộng)';

  @override
  String get brwSelectedFileEmpty => 'Tệp đã chọn bị trống';

  @override
  String brwScriptImported(String name) {
    return 'Đã nhập kịch bản: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Nhập thất bại: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Kịch bản ($count)';
  }

  @override
  String get brwErudaTitle => 'Trình gỡ lỗi web (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Tải từ CDN khi cần (không tăng dung lượng ứng dụng)';

  @override
  String get brwRun => 'Chạy';

  @override
  String get brwPasteUserscriptLabel =>
      'Dán kịch bản JS (hỗ trợ // ==UserScript==)';

  @override
  String get brwImportFile => 'Nhập tệp';

  @override
  String get brwAddScript => 'Thêm kịch bản';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Nhật ký Console ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Chưa có nhật ký (kết quả console và lỗi kịch bản sẽ hiện ở đây)';

  @override
  String get brwEditScriptTitle => 'Sửa kịch bản';

  @override
  String get brwScriptNameLabel => 'Tên kịch bản';

  @override
  String get brwScriptMatchesLabel =>
      'Mẫu khớp (cách nhau dấu phẩy, vd: *://*/*)';

  @override
  String get brwScriptCodeLabel => 'Mã JS';

  @override
  String get brwNameLabel => 'Tên';

  @override
  String get brwFolderInputLabel => 'Thư mục (để trống nếu chưa phân nhóm)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Chuyển thư mục dấu trang';

  @override
  String get brwFolderNameInputLabel =>
      'Tên thư mục (để trống nếu chưa phân nhóm)';

  @override
  String get brwOpenWindowTitle => 'Mở cửa sổ';

  @override
  String get brwCloseWindowTooltip => 'Đóng cửa sổ';

  @override
  String get feedModeSequential => 'Tuần tự';

  @override
  String get feedModeListLoop => 'Lặp danh sách';

  @override
  String get feedModeSingleLoop => 'Lặp một video';

  @override
  String get feedModeShuffleNoRepeat => 'Ngẫu nhiên';

  @override
  String get feedModeSmartRecommend => 'Đề xuất AI';

  @override
  String get feedModeUnwatchedRecommend => 'Ưu tiên chưa xem';

  @override
  String get feedDefaultLocalSourceName => 'Thư viện thiết bị (Mặc định)';

  @override
  String get feedAiNotConfiguredTitle => 'Chưa cấu hình AI';

  @override
  String get feedAiNotConfiguredContent =>
      'AI chưa được cấu hình. Vui lòng thiết lập trong Cài đặt trước.';

  @override
  String get feedAiGoToSettingsBtn => 'Mở Cài đặt';

  @override
  String get feedIntroTitle => 'Mẹo nhanh';

  @override
  String get feedIntroContent =>
      '· Nhấn giữ bất kỳ đâu để chọn Nguồn phát (đến tận thư mục cục bộ hoặc NAS), tốc độ, chi tiết video, độ sáng và tăng âm 200%.\n· Nhấn giữ để tua nhanh và trượt đến biểu tượng khóa phía dưới để khóa/mở khóa tốc độ.';

  @override
  String get feedIntroDontShowAgain => 'Không hiện lại';

  @override
  String get feedIntroConfirm => 'OK';

  @override
  String get feedLocalCacheDeleted => 'Đã xóa bộ nhớ đệm cục bộ';

  @override
  String get feedLocalCacheStarted => 'Đang lưu đệm cục bộ ở nền';

  @override
  String get feedAlreadyDownloadedPermanent => 'Đã lưu vĩnh viễn trên thiết bị';

  @override
  String get feedPromotingCacheToDownload =>
      'Đang chuyển bộ đệm thành tải vĩnh viễn…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Đã lưu vào $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Lưu thất bại. Vui lòng thử lại.';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Đang tải vĩnh viễn về $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Tiếp tục tại $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'Đề xuất thông minh AI';

  @override
  String get feedProSmartRecommendDesc =>
      'Đề xuất thông minh AI là tính năng Pro. Tuần tự, Lặp danh sách, Lặp một và Ngẫu nhiên vẫn miễn phí.';

  @override
  String get feedProAiEnrichTitle => 'Gắn thẻ hình ảnh AI';

  @override
  String get feedProAiEnrichDesc =>
      'Gắn thẻ khung hình đa phương thức bằng AI là tính năng Pro. Gắn thẻ thủ công và đọc .nfo vẫn miễn phí.';

  @override
  String get feedCastSystemHint =>
      'Mở Màn hình không dây / Phản chiếu màn hình trong cài đặt hệ thống để truyền';

  @override
  String get feedAiEnriching => 'Đang phân tích & tạo thẻ…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source hoàn tất: đã tạo $count thẻ';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Phân tích thất bại: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Xóa vĩnh viễn?';

  @override
  String feedDeletePermanentContent(String title) {
    return 'Xóa vĩnh viễn \"$title\"? Xóa trên SMB từ xa sẽ bỏ qua Thùng rác và không thể hoàn tác.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Xóa vĩnh viễn';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'Tệp không tồn tại; đã dọn bản ghi: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Xóa thất bại: tệp thiếu hoặc không đủ quyền';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Đã xóa vĩnh viễn: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Xóa thất bại: $error';
  }

  @override
  String get feedTrashCanceled => 'Đã hủy. Video chưa bị di chuyển.';

  @override
  String feedTrashFailed(String error) {
    return 'Chuyển vào Thùng rác thất bại: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Đã chuyển vào Thùng rác: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Hoàn tác thất bại: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Đã bỏ yêu thích';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Mạng chậm (~$speed). Nhấn giữ để lưu đệm.';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Mạng chậm. Hãy thử mạng nhanh hơn hoặc nhấn giữ để lưu đệm.';

  @override
  String get feedVideoLoadFailed => 'Không tải được video';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Không tải được video: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Không thể phát video mạng. Kiểm tra kết nối hoặc trạng thái máy chủ.';

  @override
  String get feedReloadVideo => 'Tải lại';

  @override
  String get feedUnlockScreenTooltip => 'Mở khóa màn hình';

  @override
  String get feedLockScreenTooltip => 'Khóa màn hình';

  @override
  String get feedSpeedLabel => 'Tốc độ';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'Đề xuất AI · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Không có video phát được';

  @override
  String get feedSourceSummaryAll => 'Tất cả video (Cục bộ + Mạng)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Tùy chọn (chưa chọn gì)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Tùy chọn ($sources nguồn · $folders thư mục)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Tùy chọn ($count nguồn)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Tùy chọn: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Tùy chọn: $names +$count nữa';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Gốc)';

  @override
  String get feedSourceSheetTitle => 'Nguồn phát';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Nguồn & Thư mục ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Bỏ chọn hết';

  @override
  String get feedSourceNoConfigured =>
      'Chưa có nguồn nào. Vào Thư viện để quét video trên máy hoặc thêm nguồn mạng.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · Tất cả thư mục';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · Đã chọn $count thư mục';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Thu gọn thư mục';

  @override
  String get feedSourceExpandFoldersTooltip => 'Chọn thư mục từ cây';

  @override
  String get feedSourceCollapseAll => 'Thu gọn hết';

  @override
  String get feedSourceExpandAll => 'Mở rộng hết';

  @override
  String get feedSourceRestoreAllFolders => 'Khôi phục tất cả thư mục';

  @override
  String get feedOptFavoriteTapToCancel => 'Nhấn để bỏ';

  @override
  String get feedOptNotFavorited => 'Chưa lưu';

  @override
  String get feedOptAiEnrichTitle => 'Phân tích AI / Lấy thẻ';

  @override
  String get feedOptCachedDeleteTitle => 'Đã lưu đệm · Xóa bộ đệm';

  @override
  String get feedOptCacheToLocalTitle => 'Lưu đệm cục bộ';

  @override
  String get feedOptCachedBadge => 'Đã lưu đệm';

  @override
  String get feedOptTempCleanableBadge => 'Tạm thời';

  @override
  String get feedOptDownloadedTitle => 'Đã lưu vào Thư viện ảnh';

  @override
  String get feedOptDownloadingTitle => 'Đang lưu vào Thư viện ảnh…';

  @override
  String get feedOptPromoteCacheTitle => 'Giữ bộ đệm vĩnh viễn';

  @override
  String get feedOptDownloadPermanentTitle =>
      'Tải vào Thư viện ảnh (Vĩnh viễn)';

  @override
  String get feedOptDownloadedBadge => 'Đã lưu';

  @override
  String get feedOptDownloadingBadge => 'Đang tải';

  @override
  String get feedOptQuickPromoteBadge => 'Tức thì';

  @override
  String get feedOptExemptCleanBadge => 'Bảo vệ';

  @override
  String get feedOptVideoDetailsTitle => 'Chi tiết video';

  @override
  String get feedOptVideoDetailsTrailing => 'Codec / Độ phân giải / Bitrate';

  @override
  String get feedOptBrightnessTitle => 'Độ sáng';

  @override
  String get feedOptResetDefault => 'Đặt lại';

  @override
  String get feedOptVolumeTitle => 'Âm lượng';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (Tăng)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'tăng $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'Tỉ lệ khung hình';

  @override
  String get feedOptVideoZoomTitle => 'Thu phóng màn hình';

  @override
  String get feedOptPlaybackOrderTitle => 'Thứ tự phát';

  @override
  String get feedOptCastTitle => 'Truyền hình';

  @override
  String get feedOptCastTrailing => 'Màn hình không dây';

  @override
  String get feedOptAudioOnlyTitle => 'Chế độ âm thanh';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Bật (nhấn để tắt)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Âm thanh nền';

  @override
  String get feedOptClearScreenTitle => 'Giao diện sạch';

  @override
  String get feedOptRotateScreenTitle => 'Xoay màn hình';

  @override
  String get feedOptClearScreenOffTrailing => 'Ẩn nút & chữ';

  @override
  String get feedDetailsSourceLocal => 'Thư viện cục bộ';

  @override
  String get feedDetailsSourceSmb => 'Chia sẻ SMB';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'Chia sẻ NFS';

  @override
  String get feedDetailsSourceRemoteFeed => 'Nguồn từ xa / Luồng';

  @override
  String get feedDetailsSourceScript => 'Nguồn tiện ích';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Video $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Âm thanh $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Tiêu đề';

  @override
  String get feedDetailsFieldContainer => 'Định dạng';

  @override
  String get feedDetailsFieldVideoCodec => 'Codec video';

  @override
  String get feedDetailsFieldAudioCodec => 'Codec âm thanh';

  @override
  String get feedDetailsFieldResolution => 'Độ phân giải';

  @override
  String get feedDetailsFieldFps => 'Tốc độ khung hình';

  @override
  String get feedDetailsFieldBitrate => 'Bitrate';

  @override
  String get feedDetailsFieldDuration => 'Thời lượng';

  @override
  String get feedDetailsFieldSize => 'Dung lượng';

  @override
  String get feedDetailsFieldSource => 'Nguồn';

  @override
  String get feedDetailsFieldPath => 'Đường dẫn / URL';

  @override
  String get feedSpeedPickerTitle => 'Tốc độ phát';

  @override
  String get feedSpeedNormal1x => '1.0x Bình thường';

  @override
  String get feedZoomRestoredToast => 'Đã đặt lại thu phóng';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Thu phóng $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Đã về tốc độ 1x';

  @override
  String get feedSpeedLocked2xToast => 'Đã khóa 2x';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Đã chỉnh tốc độ $speed';
  }

  @override
  String get feedZoomResetButton => 'Đặt lại';

  @override
  String get feedDeleteReleaseConfirm => 'Thả để xóa';

  @override
  String get feedDeleteSlideInHint => 'Trượt để xóa';

  @override
  String get feedSpeedReleaseRestore1x => 'Thả để về 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Thả để khóa 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'Trượt xuống để khóa 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Trượt để chọn · Thả dùng $speed';
  }

  @override
  String get setFavIconTitle => 'Biểu tượng yêu thích';

  @override
  String get setFavIconBuiltinSection => 'Biểu tượng có sẵn';

  @override
  String get setFavIconCustomSection => 'Biểu tượng tùy chỉnh';

  @override
  String get setFavIconCustomFeatureName => 'Biểu tượng yêu thích tùy chỉnh';

  @override
  String get setFavIconCustomProDesc =>
      'Nhập ảnh riêng làm biểu tượng yêu thích là tính năng Pro. Các biểu tượng có sẵn vẫn miễn phí.';

  @override
  String get setFavIconWebUnsupported =>
      'Bản xem trước Web không hỗ trợ nhập ảnh';

  @override
  String get setFavIconPickerTitle => 'Chọn biểu tượng yêu thích riêng';

  @override
  String get setFavIconImportedSnack => 'Đã áp dụng biểu tượng yêu thích riêng';

  @override
  String get setFavIconImportRowTitle => 'Nhập từ Ảnh (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Đang dùng biểu tượng riêng · Nhấn để thay';

  @override
  String get setFavIconImportEmptySub => 'Khuyên dùng PNG nền trong suốt';

  @override
  String get setFavIconClearRestore => 'Xóa biểu tượng riêng';

  @override
  String get setFavIconDisplayModeSection => 'Chế độ hiển thị';

  @override
  String get setFavIconHiddenSub =>
      'Ẩn nút trên trình phát; trạng thái vẫn hiện trong menu nhấn giữ và thông báo chạm đúp';

  @override
  String get setGestureTitle => 'Cử chỉ';

  @override
  String get setGesturePortraitSection => 'Lướt dọc';

  @override
  String get setGestureLandscapeSection => 'Toàn màn hình ngang';

  @override
  String get setGestureVerticalSection => 'Vuốt dọc (1/4 Trái / Phải)';

  @override
  String get setGestureLeftBrightnessTitle => 'Vuốt trái chỉnh độ sáng';

  @override
  String get setGestureLeftBrightnessSub =>
      'Vuốt lên/xuống ở góc trái 1/4 (5%–100%)';

  @override
  String get setGestureRightVolumeTitle => 'Vuốt phải chỉnh âm lượng';

  @override
  String get setGestureRightVolumeSub =>
      'Vuốt lên/xuống ở góc phải 1/4 (0%–200%)';

  @override
  String get setGestureEdgeSection =>
      'Nhấn giữ cạnh (Cổ điển · 1/4 Trái / Phải)';

  @override
  String get setGestureLeftEdgeTitle => 'Nhấn giữ cạnh trái';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Hành động nhấn giữ cạnh trái';

  @override
  String get setGestureRightEdgeTitle => 'Nhấn giữ cạnh phải';

  @override
  String get setGestureRightEdgeSheetTitle => 'Hành động nhấn giữ cạnh phải';

  @override
  String get setGestureQuickBothVariable => 'Cả hai nhiều tốc độ';

  @override
  String get setGestureQuickBothFixed2x => 'Cả hai cố định 2x';

  @override
  String get setGestureSpeedBarSection => 'Kiểu thanh tốc độ cạnh';

  @override
  String get setGestureClassicTitle => 'Lướt cổ điển';

  @override
  String get setGestureClassicSub =>
      'Chạm để tạm dừng/phát · Chạm đúp để thích · Nhấn giữ mở menu';

  @override
  String get setGestureDouyinTitle => 'Chế độ video ngắn';

  @override
  String get setGestureDouyinSub =>
      'Chạm ẩn/hiện giao diện · Chạm đúp tạm dừng/phát · Nhấn giữ tăng tốc';

  @override
  String get setVideoFitTitle => 'Tỉ lệ & Thu phóng hình';

  @override
  String get setVideoFitLandscapeSection =>
      'Toàn màn hình ngang (Khuyên dùng: Lấp đầy)';

  @override
  String get setVideoFitPortraitSection => 'Lướt dọc (Khuyên dùng: Vừa khung)';

  @override
  String get setVideoFitContainTitle => 'Vừa khung (Tỉ lệ gốc)';

  @override
  String get setVideoFitContainSub =>
      'Hiển thị toàn bộ khung hình; có thể có viền đen';

  @override
  String get setVideoFitCoverTitle => 'Lấp đầy màn hình (Cắt)';

  @override
  String get setVideoFitCoverSub =>
      'Phóng tỉ lệ để bỏ viền đen, cắt nhẹ phần rìa';

  @override
  String get setVideoFitFillTitle => 'Kéo giãn (Khớp màn hình)';

  @override
  String get setVideoFitFillSub => 'Lấp đầy không cắt; có thể hơi méo tỉ lệ';

  @override
  String get setNetFeedTitle => 'Cài đặt Nguồn & WebDAV';

  @override
  String get setNetFeedSavedSnack => 'Đã lưu cài đặt Nguồn & WebDAV';

  @override
  String get setNetFeedIntro =>
      'Đặt tiêu đề mặc định và chu kỳ làm mới chung cho nguồn M3U/JSON. Từng nguồn riêng lẻ có thể ghi đè.';

  @override
  String get setNetFeedUaLabel => 'User-Agent mặc định (tùy chọn)';

  @override
  String get setNetFeedRefererLabel => 'Referer mặc định (tùy chọn)';

  @override
  String get setNetFeedRefreshTitle => 'Chu kỳ tự làm mới';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Kiểm tra cập nhật mỗi $hours giờ';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours giờ';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days ngày';
  }

  @override
  String get setNetCacheTitle => 'Bộ nhớ đệm mạng';

  @override
  String get setNetCacheThumbClearedSnack => 'Đã xóa bộ nhớ đệm ảnh thu nhỏ';

  @override
  String get setNetCacheClearedSnack => 'Đã xóa bộ nhớ đệm video mạng';

  @override
  String get setNetCacheStrategySheetTitle => 'Chính sách lưu đệm';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'Trích xuất ảnh bìa mạng';

  @override
  String get setNetCacheRetentionSheetTitle => 'Thời gian lưu đệm';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Giới hạn ảnh thu nhỏ';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Đã cập nhật thư mục con xem trước. Quét lại thư viện mạng để áp dụng.';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Giới hạn dung lượng đệm';

  @override
  String get setNetCacheIosLocTitle => 'Vị trí tải xuống iOS';

  @override
  String get setNetCacheStorageSection => 'Lưu trữ & Dọn dẹp';

  @override
  String get setNetCacheUsageTitle => 'Bộ nhớ đệm video mạng';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return 'Đang dùng $size ($count video) · Giới hạn $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Tác vụ lưu đệm & Tiến độ';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count đang chạy';
  }

  @override
  String get setNetCacheTasksViewList => 'Xem danh sách';

  @override
  String get setNetCachePolicySection => 'Tự lưu đệm & Giữ lại';

  @override
  String get setNetCacheStrategyTitle => 'Kích hoạt lưu đệm';

  @override
  String get setNetCacheRetentionTitle => 'Thời gian giữ';

  @override
  String get setNetCacheMaxSizeTitle => 'Giới hạn đệm';

  @override
  String get setNetCacheThumbPolicyTitle => 'Trích xuất ảnh bìa mạng';

  @override
  String get setNetCacheSidecarTitle => 'Ưu tiên ảnh xem trước NAS';

  @override
  String get setNetCacheSidecarSub =>
      'Khớp ảnh cùng tên trong cùng thư mục hoặc thư mục con trước khi tự trích xuất';

  @override
  String get setNetCacheRemoteFolderTitle => 'Tên thư mục con xem trước';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'Đang dùng $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Các tên thư mục cách nhau bằng dấu phẩy. Ảnh JPG/PNG/WebP trùng khớp sẽ được ưu tiên dùng trước.';

  @override
  String get setNetCacheRestoreDefault => 'Đặt lại mặc định';

  @override
  String get setPlaybackTitle => 'Phát lại & Hiển thị';

  @override
  String get setPlaybackImmersiveSection => 'Toàn màn hình đắm chìm';

  @override
  String get setPlaybackImmersiveTitle => 'Ẩn thanh trạng thái khi xem';

  @override
  String get setPlaybackImmersiveSub =>
      'Ẩn giờ và pin khi xem; vuốt từ cạnh trên để xem nhanh';

  @override
  String get setPlaybackAutoClearSection => 'Tự ẩn giao diện (Chế độ cổ điển)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Tự ẩn nút và thanh tab dưới khi không thao tác ở chế độ cổ điển. Chạm để hiện lại.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Độ trễ tùy chỉnh';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Độ trễ tự ẩn';

  @override
  String get setPlaybackAutoClearDelayHint => 'vd. 3';

  @override
  String get setPlaybackSecondsSuffix => 'giây';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'Phạm vi: 1–600 giây (mặc định 3 giây)';

  @override
  String get setPlaybackHideBottomBarTitle => 'Ẩn thanh tab dưới khi lướt';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Ẩn 4 tab dưới trong mục Lướt xem để chuyển video ổn định hơn';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Hiện thanh tab dưới khi';

  @override
  String get setPlaybackWakeBackOnly => 'Chỉ phím Quay lại';

  @override
  String get setPlaybackWakeTapOrBack => 'Chạm hoặc phím Quay lại';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Chạm tạm dừng/phát vẫn giữ ẩn tab; nhấn Quay lại để hiện 4 tab.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Chạm hiện điều khiển hoặc nhấn Quay lại đều hiện 4 tab.';

  @override
  String get setPlaybackAutoResumeSection => 'Tự phát tiếp';

  @override
  String get setPlaybackAutoResumeTitle => 'Tiếp tục vị trí cũ';

  @override
  String get setPlaybackAutoResumeSub => 'Tự động tua đến vị trí xem gần nhất';

  @override
  String get setPlaybackResumeMinLabel => 'Độ dài video tối thiểu';

  @override
  String get setPlaybackMinutesSuffix => 'phút';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = không giới hạn (mặc định ≥ 3 phút để bỏ qua clip ngắn)';

  @override
  String get setPlaybackResumeToastTitle => 'Hiện thông báo tiếp tục';

  @override
  String get setPlaybackResumeToastSub =>
      'Hiện dòng nhỏ \"Tiếp tục tại XX:XX\" ở góc dưới bên phải';

  @override
  String get setPlaybackResumeSafeRule =>
      'Quy tắc an toàn: chỉ phát tiếp khi đã xem ≥ 10 giây và còn ≥ 15 giây (< 95%).';

  @override
  String get setPlaybackInfoSection => 'Thông tin trên màn hình';

  @override
  String get setPlaybackResBadgeTitle => 'Nhãn độ phân giải';

  @override
  String get setPlaybackResBadgeSub =>
      'Hiện nhanh độ phân giải (vd. 1920 x 1080) ở trên cùng trong 3 giây khi bắt đầu video';

  @override
  String get setPlaybackZoomResetTitle => 'Nút đặt lại thu phóng';

  @override
  String get setPlaybackZoomResetSub =>
      'Hiện nút Đặt lại khi đang phóng to; chạm hai ngón cũng đặt lại';

  @override
  String get setPlaybackVisualSection => 'Hiển thị & Biểu tượng';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Dọc $portrait · Ngang $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'Đã sao chép liên kết tải. Hãy mở bằng trình duyệt.';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Phiên bản mới $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Hiện tại: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Đã có bản phát hành mới. Cài đè lên bản hiện tại để giữ thư viện, thẻ và dấu trang.';

  @override
  String get setUpdateIgnoreBtn => 'Bỏ qua';

  @override
  String get setUpdateLaterBtn => 'Để sau';

  @override
  String get setUpdateNowBtn => 'Cập nhật';

  @override
  String get setUpdateCheckFailedTitle => 'Kiểm tra cập nhật thất bại';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nThử lại sau, hoặc tải từ GitHub Releases / trang gương, hoặc tệp trong nhóm QQ.';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'Bản gương';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'Không mở được trình cài đặt hệ thống. Vui lòng tải và cài qua trình duyệt.';

  @override
  String get setUpdateDownloadingPct => 'Đang tải…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Đang tải $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Cần quyền cài đặt';

  @override
  String get setUpdateDlFailedTitle => 'Tải bản cập nhật thất bại';

  @override
  String get setUpdateNeedsPermBody =>
      'Đã tải xong tệp APK.\n\nCho phép AIxPlayer cài ứng dụng không rõ nguồn trong cài đặt hệ thống, rồi nhấn Thử cài lại.';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nBạn cũng có thể mở trang tải bằng trình duyệt.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Lỗi mạng';

  @override
  String get setUpdateRetryInstallBtn => 'Thử cài lại';

  @override
  String get setStatsTitle => 'Thống kê & Thói quen xem';

  @override
  String get setStatsPeriodDay => 'Ngày';

  @override
  String get setStatsPeriodWeek => 'Tuần';

  @override
  String get setStatsPeriodMonth => 'Tháng';

  @override
  String get setStatsPeriodYear => 'Năm';

  @override
  String get setStatsPeriodCustom => 'Tùy chọn';

  @override
  String get setStatsWindowAll => 'Tất cả';

  @override
  String setStatsWindowYear(String year) {
    return '$year';
  }

  @override
  String get setStatsWindowCustom => 'Khoảng tùy chọn';

  @override
  String get setStatsAdvFilterTitle => 'Bộ lọc ngày nâng cao';

  @override
  String get setStatsQuickRanges => 'Khoảng nhanh';

  @override
  String get setStatsYesterday => 'Hôm qua';

  @override
  String get setStatsLast7Days => '7 ngày qua';

  @override
  String get setStatsLast30Days => '30 ngày qua';

  @override
  String get setStatsLastMonth => 'Tháng trước';

  @override
  String get setStatsLastYear => 'Năm trước';

  @override
  String get setStatsDatePickerHelp => 'Chọn khoảng ngày bất kỳ';

  @override
  String get setStatsCustomRangeBtn => 'Chọn khoảng ngày';

  @override
  String get setStatsDurZeroMin => '0 phút';

  @override
  String setStatsDurMin(String mins) {
    return '$mins phút';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours giờ';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours giờ $mins phút';
  }

  @override
  String get setStatsAdvFilterTooltip =>
      'Bộ lọc nâng cao (khoảng ngày tùy chọn)';

  @override
  String get setStatsPeriodHint =>
      'Nhóm theo ngày xem gần nhất · Nhấn vào ngày để lọc tùy chọn';

  @override
  String get setStatsHeroAllLabel => 'Ước tính tổng thời gian xem';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Thời gian xem ($period)';
  }

  @override
  String get setStatsMetricPlays => 'Lượt xem';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Hoàn thành TB';

  @override
  String get setStatsMetricFavRatio => 'Yêu thích';

  @override
  String get setStatsRankTitle => 'Video nổi bật (Nhấn để phát)';

  @override
  String get setStatsRankRewatched => 'Xem lại nhiều';

  @override
  String get setStatsRankLongest => 'Xem lâu nhất';

  @override
  String get setStatsRankRecent => 'Xem gần đây';

  @override
  String get setStatsRankEmptyAll =>
      'Chưa có lịch sử xem. Hãy xem vài video để thấy thống kê.';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'Không có lịch sử xem trong $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'Video nổi bật';

  @override
  String get setStatsLibraryTitle => 'Phân bổ thư viện';

  @override
  String get setStatsNetworkLibLabel => 'Mạng (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count video · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Danh mục hàng đầu';

  @override
  String get setStatsCatRankSub =>
      'Tính theo lượt xem, tỉ lệ hoàn thành và lượt thích';

  @override
  String get setStatsCatRankEmpty => 'Chưa đủ dữ liệu xem và danh mục';

  @override
  String setStatsCatMatchPct(String pct) {
    return 'khớp $pct%';
  }

  @override
  String get setStatsTagRankTitle => 'Top 8 thẻ';

  @override
  String get setStatsTagRankEmpty => 'Chưa có lịch sử xem có gắn thẻ';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Chưa phân nhóm';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '$plays lượt · $watch · xong $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'Lưu PIN thất bại. Kiểm tra quyền bộ nhớ bảo mật.';

  @override
  String get setPinSavedSnack => 'Đã mã hóa PIN và bật Khóa ứng dụng';

  @override
  String get setLlmTestingStatus => 'Đang kiểm tra kết nối…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'Bạn đang dùng bản mới nhất ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback => 'Lỗi mạng. Vui lòng thử lại sau.';

  @override
  String get setLangSectionTop20 => 'Ngôn ngữ phổ biến (Top 20 · Tinh chỉnh)';

  @override
  String get setLangSectionExtended => 'Ngôn ngữ khác (Mở rộng)';

  @override
  String get setGestureShortClassic => 'Cổ điển';

  @override
  String get setGestureShortDouyin => 'Video ngắn';

  @override
  String get setStartupTabTitle => 'Tab khởi động';

  @override
  String setStartupTabSub(String tab) {
    return 'Tab mặc định khi mở: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Tất cả video (Cục bộ + Mạng)';

  @override
  String get setFeedSourceCustomEmpty => 'Tùy chọn (chưa chọn gì)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Tùy chọn ($sources nguồn · $folders thư mục)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Tùy chọn ($sources nguồn)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Tùy chọn: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Tùy chọn: $names +$count nữa';
  }

  @override
  String get setAiHelpTitle => 'Giao thức & Mô hình hỗ trợ';

  @override
  String get setAiHelpS1Title => '1. Giao thức API';

  @override
  String get setAiHelpS1Body =>
      'Sử dụng Chat Completions tương thích OpenAI:\n• Kiểm tra: GET <Base URL>/models\n• Phân tích / Tìm / Đề xuất: POST <Base URL>/chat/completions\n• Xác thực: Authorization: Bearer <API Key> (tùy chọn với máy chủ nội bộ)';

  @override
  String get setAiHelpS2Title => '2. Yêu cầu mô hình (Quan trọng)';

  @override
  String get setAiHelpS2Body =>
      'Phân tích khung hình gửi image_url (data:image/jpeg;base64,...), nên cần mô hình thị giác/đa phương thức. Mô hình chỉ văn bản chỉ dùng được cho tìm kiếm ngữ nghĩa và đề xuất.';

  @override
  String get setAiHelpS3Title => '3. Ví dụ Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (cục bộ/LAN): http://192.168.1.100:11434/v1\n  Mô hình thị giác: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (tương thích Gemini):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• API tương thích khác (vLLM, OpenAI, OpenRouter…): nhập Base URL kết thúc bằng /v1, API key và ID mô hình thị giác.';

  @override
  String get setAiHelpS4Title => '4. Quyền riêng tư';

  @override
  String get setAiHelpS4Body =>
      'Khung hình và siêu dữ liệu chỉ được gửi khi bạn chủ động dùng phân tích, tìm kiếm hoặc đề xuất AI. Địa chỉ LAN không bao giờ gửi dữ liệu ra internet.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'Chủ đề $name';
  }

  @override
  String get setThemeLockedProDesc =>
      'Bản miễn phí gồm 3 chủ đề (iOS Tối, iOS Sáng, Xanh Cực Quang). 7 chủ đề tinh chọn còn lại mở khóa với Pro.';

  @override
  String get setSectionAdvanced => 'Nâng cao';

  @override
  String get setAutoPlayEnterFeedTitle => 'Tự phát khi vào Lướt xem';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Khi tắt, mục Lướt xem sẽ tạm dừng lúc mở để tránh phát tiếng bất ngờ';

  @override
  String get setFeedSourceTitle => 'Nguồn phát';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Dọc $portrait · Ngang $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Đắm chìm · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Ẩn $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Tiếp tục ≥$min phút';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Luôn tiếp tục';

  @override
  String get setPlaybackResumeOffShort => 'Tắt tiếp tục';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'Đang dùng $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Nguồn mạng & Kịch bản';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'Tiêu đề mặc định M3U/JSON · làm mới mỗi $hours giờ';
  }

  @override
  String get setSectionStats => 'Thống kê & Tùy chọn';

  @override
  String get setStatsEntryTitle => 'Báo cáo thống kê xem';

  @override
  String get setStatsEntrySub =>
      'Thời gian xem, tỉ lệ hoàn thành, danh mục & thẻ hàng đầu';

  @override
  String get setStatsProFeatureName => 'Báo cáo thống kê xem';

  @override
  String get setStatsProDesc =>
      'Tổng thời gian xem, bảng xếp hạng sở thích và phân tích thư viện được mở khóa với Pro.';

  @override
  String get setAiHelpEntrySub =>
      'Giao thức OpenAI, yêu cầu thị giác & ví dụ URL';

  @override
  String get setAiModelLabel => 'Tên mô hình';

  @override
  String get setAiApiKeyLabel => 'API Key (tùy chọn)';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key (tùy chọn · áp phích & thẻ)';

  @override
  String get setAiTmdbKeyHint =>
      'Để trống để ưu tiên .nfo cục bộ, sau đó chuyển sang phân tích AI';

  @override
  String get setAiStrategyTitle => 'Chính sách gắn thẻ AI';

  @override
  String get setAiCategoryMgrTitle => 'Danh mục & Thẻ';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats danh mục · $tags thẻ AI (hỗ trợ tạo hàng loạt)';
  }

  @override
  String get setSectionCommunityPro => 'Cộng đồng & Bản quyền Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · Đã kích hoạt';

  @override
  String get setProActivateTileTitle => 'Kích hoạt AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (ID $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Nhập mã ngoại tuyến (AIX-...) để mở khóa mọi tính năng Pro';

  @override
  String get setQqGroupTitle => 'Nhóm QQ AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'Nhóm: $group (góp ý, hỗ trợ & mã Pro)';
  }

  @override
  String get setVersionLoading => 'Đang đọc phiên bản…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (Debug)';

  @override
  String get setLicenseFree => 'Miễn phí';

  @override
  String get setAppVersionTitle => 'Phiên bản ứng dụng';

  @override
  String get setVersionCopiedSnack =>
      'Đã sao chép thông tin phiên bản và môi trường';

  @override
  String get setCheckUpdateTitle => 'Kiểm tra cập nhật';

  @override
  String get setCheckUpdateChecking => 'Đang kiểm tra bản mới nhất…';

  @override
  String get setCheckUpdateIdle =>
      'Kiểm tra nền sẽ im lặng; kiểm tra thủ công sẽ thông báo';

  @override
  String get setPinDialogTitle => 'Đặt mã PIN riêng tư';

  @override
  String get setPinDialogLabel => 'Nhập 4–6 chữ số';

  @override
  String get setPinDialogMinErr => 'Nhập ít nhất 4 chữ số';

  @override
  String get libSizeFilterLabel => 'Dung lượng';

  @override
  String get libSizeUnlimited => 'Bất kỳ';

  @override
  String get libSizeFilterTitle => 'Lọc theo dung lượng tệp';

  @override
  String get libSizeRangeInvalid => 'Phạm vi không hợp lệ';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return 'Khớp $matched / $total';
  }

  @override
  String get libSizeQuickRanges => 'Mức sẵn';

  @override
  String get libSizeDragToAdjust => 'Kéo để chỉnh';

  @override
  String get libSizeNoLimit => 'Không giới hạn';

  @override
  String get libSizeExactInputHint =>
      'Giá trị chính xác (trống = không giới hạn)';

  @override
  String get libSizeMin => 'Tối thiểu';

  @override
  String get libSizeMax => 'Tối đa';

  @override
  String get libSizeMinGreaterThanMax => 'Tối thiểu không thể lớn hơn Tối đa';

  @override
  String get libSizeIncludeUnknown => 'Gồm tệp không rõ dung lượng';

  @override
  String get libSizeIncludeUnknownSub =>
      'Giữ lại các mục có dung lượng báo bằng 0 khi lọc';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Áp dụng ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Áp dụng (Tất cả)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | $count lượt xem';
  }

  @override
  String libColdExportCopied(String count) {
    return 'Đã sao chép $count đường dẫn để chuyển mã H.265';
  }

  @override
  String get libColdConfirmMoveTitle => 'Chuyển vào Thùng rác?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return 'Đã chọn $count video ($size).\nBạn vẫn có thể khôi phục từ Thùng rác. Tiếp tục?';
  }

  @override
  String get libColdConfirmMoveBtn => 'Chuyển';

  @override
  String get libColdConfirmEmptyTitle => 'Dọn sạch Thùng rác?';

  @override
  String get libColdConfirmEmptyBody =>
      'Tất cả video trong Thùng rác sẽ bị xóa vĩnh viễn. Không thể hoàn tác.';

  @override
  String get libColdEmptyConfirmBtn => 'Xóa vĩnh viễn';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return 'Đã chọn $selected / $total ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Không có video lớn ít xem. Bộ nhớ đang rất gọn!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · $count lượt · $path';
  }

  @override
  String get libDupNoneFound => 'Không tìm thấy video trùng';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '$exact nhóm trùng khớp (tiết kiệm $reclaim) · $suspected tương tự';
  }

  @override
  String get libDupSelectExtras => 'Chọn bản dư';

  @override
  String get libDupEmptyState => 'Tuyệt! Không phát hiện video trùng lặp.';

  @override
  String get libDupExactBadge => 'Trùng khớp';

  @override
  String get libDupSuspectedBadge => 'Tương tự';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count bản';
  }

  @override
  String get libDupRecommendedKeep => 'Giữ lại';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · $count lượt · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Dọn dẹp bộ nhớ';

  @override
  String get libColdEmptyTrashBtn => 'Dọn Thùng rác';

  @override
  String libCleanupTabCold(String count) {
    return 'Tệp lớn ít xem ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Trùng lặp ($count)';
  }

  @override
  String get libColdExportBtn => 'Xuất danh sách';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'Thùng rác ($count)';
  }

  @override
  String get libFolderGoUp => 'Lên một cấp';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos video · $subs thư mục · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos video · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Chỉ ứng dụng';

  @override
  String get libFolderActions => 'Thao tác thư mục';

  @override
  String get libFolderOpen => 'Mở thư mục';

  @override
  String get libFolderPlayAll => 'Phát tất cả trong thư mục';

  @override
  String get libFolderUnhideMenu => 'Bỏ ẩn (Hiện trong Bộ sưu tập)';

  @override
  String get libFolderHideMenu => 'Khóa & Ẩn (Chỉ ứng dụng)';

  @override
  String get libAiSearchEx1 => 'Video yêu thích xem gần đây';

  @override
  String get libAiSearchEx2 =>
      'Khoa học viễn tưởng hoặc hành động trên 10 phút';

  @override
  String get libAiSearchEx3 => 'Clip NAS vui nhộn xem giờ trưa';

  @override
  String get libAiSearchEx4 => 'Video biển hoặc du lịch HD';

  @override
  String libAiSearchFailed(String error) {
    return 'Tìm kiếm AI thất bại: $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'Mọi video trong phạm vi đã được lập chỉ mục';

  @override
  String libAiSearchBackfillDone(String count) {
    return 'Đã lập chỉ mục $count video';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Lập chỉ mục bị gián đoạn: $error';
  }

  @override
  String get libAiSearchTitle => 'Tìm kiếm ngữ nghĩa AI';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Phát ($count)';
  }

  @override
  String get libAiSearchHint => 'Mô tả nội dung bạn muốn xem…';

  @override
  String get libAiSearchSubmit => 'Tìm';

  @override
  String get libAiSearchScopeAll => 'Tất cả';

  @override
  String get libAiSearchScopeLocal => 'Cục bộ';

  @override
  String get libAiSearchScopeNetwork => 'Mạng (NAS)';

  @override
  String get libAiSearchTryLabel => 'Gợi ý thử:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'Ý định AI · $count kết quả';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Ý định ngoại tuyến · $count kết quả';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Đang lập chỉ mục ngầm ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count video chưa có tóm tắt/chỉ mục thẻ';
  }

  @override
  String get libAiSearchBackfillBtn => 'Lập chỉ mục 10 tiếp';

  @override
  String get libAiSearchEmpty =>
      'Không tìm thấy kết quả. Thử diễn đạt khác hoặc lập chỉ mục thêm.';

  @override
  String get libBadgeLocal => 'Cục bộ';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Đã lưu vĩnh viễn vào $dest';
  }

  @override
  String get libCachePromoteFailed =>
      'Lưu thất bại. Có thể tệp bộ đệm đã bị thiếu.';

  @override
  String get libCacheTasksTitle => 'Tải xuống & Bộ nhớ đệm';

  @override
  String get libCacheClearFinished => 'Xóa mục đã xong';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Tải xuống ($total) · $active đang chạy';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Tải xuống ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Bộ đệm ($total) · $active đang chạy';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Bộ đệm ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Tất cả ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Đang chạy ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Đã xong ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Chưa có tải xuống vĩnh viễn\nLưu tại Movies/AIxPlayer và không bị tự xóa bộ đệm';

  @override
  String get libCacheEmptyDownloadsActive => 'Không có tải xuống đang chạy';

  @override
  String get libCacheEmptyDownloadsCompleted => 'Không có tải xuống hoàn tất';

  @override
  String get libCacheEmptyCachesAll =>
      'Chưa có bộ đệm tạm\nPhát video mạng hoặc nhấn Lưu đệm cục bộ để xem tiến độ';

  @override
  String get libCacheEmptyCachesActive => 'Không có tác vụ lưu đệm đang chạy';

  @override
  String get libCacheEmptyCachesCompleted => 'Không có tác vụ lưu đệm hoàn tất';

  @override
  String get libCacheStatusQueued => 'Đang chờ…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'Đã tải $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Tạm dừng · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Tạm dừng · $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Xong · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Đã hủy';

  @override
  String libCacheStatusFailed(String error) {
    return 'Thất bại: $error';
  }

  @override
  String get libCacheUnknownError => 'Lỗi không rõ';

  @override
  String get libCacheTooltipPause => 'Tạm dừng';

  @override
  String get libCacheTooltipResume => 'Tiếp tục';

  @override
  String get libCacheTooltipCancel => 'Hủy';

  @override
  String get libCacheTooltipDeleteTask => 'Xóa tác vụ';

  @override
  String get libCacheTooltipPromote => 'Lưu vĩnh viễn';

  @override
  String get libCacheTooltipPlayDownload => 'Phát bản tải';

  @override
  String get libCacheTooltipPlayCache => 'Phát bản đệm';

  @override
  String get libTagBatchCreateCatsTitle => 'Tạo nhiều danh mục';

  @override
  String get libTagBatchCreateCatsSub =>
      'Phân tách bằng xuống dòng hoặc dấu phẩy để tạo nhiều danh mục cùng lúc:';

  @override
  String get libTagBatchCreateCatsHint =>
      'vd. Thể loại, Phong cách, Diễn viên\nhoặc mỗi dòng một mục';

  @override
  String get libTagCreateAction => 'Tạo';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return 'Đã tạo $count danh mục';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Thêm thẻ vào \"$category\"';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Phân tách bằng dấu phẩy, # hoặc xuống dòng (thẻ ở danh mục khác sẽ chuyển về đây):';

  @override
  String get libTagBatchAddToCatHint =>
      'vd. Hành động, Viễn tưởng, Bí ẩn\nhoặc #ChínhKịch #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return 'Đã thêm $count thẻ vào \"$category\"';
  }

  @override
  String get libTagRenameCatTitle => 'Đổi tên danh mục';

  @override
  String get libTagCatNameLabel => 'Tên danh mục';

  @override
  String libTagPickColorTitle(String category) {
    return 'Chọn màu cho \"$category\"';
  }

  @override
  String get libTagApplyTplTitle => 'Áp dụng mẫu';

  @override
  String get libTagAiGenTplBtn => 'Tạo bằng AI';

  @override
  String get libTagTplMergeTitle => 'Gộp với hiện có (Khuyên dùng)';

  @override
  String get libTagTplMergeOnSub =>
      'Giữ danh mục & thẻ hiện tại; chỉ thêm phần còn thiếu';

  @override
  String get libTagTplMergeOffSub =>
      'Thay thế danh mục tùy chỉnh hiện tại bằng mẫu đã chọn';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Đã áp dụng mẫu \"$title\"';
  }

  @override
  String get libTagTplApplyBtn => 'Áp dụng';

  @override
  String get libTagAiGenTplProName => 'Trình tạo mẫu danh mục AI';

  @override
  String get libTagAiGenTplProDesc =>
      'Tạo mẫu danh mục từ thư viện bằng AI là tính năng Pro. Các mẫu sẵn có vẫn miễn phí.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return 'Đã tạo và gộp $count danh mục';
  }

  @override
  String get libTagNeedAtLeastOneCat => 'Hãy tạo ít nhất một danh mục trước';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Chuyển $count thẻ đã chọn đến';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count thẻ';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return 'Đã chuyển $count thẻ';
  }

  @override
  String get libTagNeedTwoToMerge => 'Chọn ít nhất 2 thẻ để gộp';

  @override
  String libTagMergedSnack(String count, String target) {
    return 'Đã gộp $count thẻ thành #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Xóa các thẻ đã chọn?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Gỡ $count thẻ khỏi danh mục và mọi video (không xóa tệp video).';
  }

  @override
  String get libTagRemoveBtn => 'Gỡ';

  @override
  String libTagBatchDeletedSnack(String count) {
    return 'Đã gỡ $count thẻ';
  }

  @override
  String get libTagUngrouped => 'Chưa phân nhóm';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Danh mục: $category · $count video';
  }

  @override
  String get libTagMoveToOtherCat => 'Chuyển sang danh mục';

  @override
  String get libTagRenameSyncAll => 'Đổi tên (mọi video)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Gỡ khỏi danh mục (giữ chưa phân nhóm)';

  @override
  String get libTagDeleteFromAllVideos => 'Xóa khỏi mọi video';

  @override
  String get libTagRenameTitle => 'Đổi tên thẻ';

  @override
  String get libTagNewNameLabel => 'Tên thẻ mới';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return 'Đã đổi #$oldTag thành #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return 'Đã gỡ #$tag khỏi danh mục';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return 'Đã xóa #$tag khỏi mọi video';
  }

  @override
  String get libTagAiPolicyTitle => 'Chính sách gắn thẻ AI';

  @override
  String get libTagAiBuildTplShort => 'Mẫu AI';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Danh mục ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Mẫu';

  @override
  String get libTagBatchCreateShort => 'Tạo loạt';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count thẻ · Nhấn để thu gọn';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count thẻ · Nhấn để mở rộng';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Đã xóa danh mục \"$category\"';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Thêm thẻ hàng loạt';

  @override
  String get libTagDeleteCatMenu => 'Xóa danh mục';

  @override
  String get libTagCatEmptyHint =>
      'Chưa có thẻ. Nhấn bên dưới để thêm hàng loạt.';

  @override
  String get libTagBatchAddShort => 'Thêm thẻ';

  @override
  String get libTagSearchHint => 'Tìm thẻ…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Chưa nhóm ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Chưa dùng ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Chọn đang hiện';

  @override
  String get libTagEmptyFilter => 'Không có thẻ khớp';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count video';
  }

  @override
  String libTagSelectedCount(String count) {
    return 'Đã chọn $count';
  }

  @override
  String get libTagManagerTitle => 'Danh mục & Thẻ';

  @override
  String get libTagMultiSelectTooltip => 'Chọn nhiều';

  @override
  String libTagPoolTab(String count) {
    return 'Tất cả thẻ ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Chuyển';

  @override
  String get libTagMergeBtn => 'Gộp';

  @override
  String get libTagCleanupBtn => 'Gỡ';

  @override
  String libTagParsedCount(String count) {
    return 'Phát hiện $count:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'Gộp $count thẻ';
  }

  @override
  String get libTagMergeDialogSub =>
      'Các thẻ này sẽ gộp thành một thẻ trên mọi video:';

  @override
  String get libTagMergeTargetLabel => 'Tên thẻ đích';

  @override
  String get libTagMergeConfirmBtn => 'Gộp';

  @override
  String get libTagAiTplEmptyErr =>
      'AI không trả về danh mục hợp lệ. Hãy thêm mô tả và thử lại.';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Tạo thất bại: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'Trình tạo danh mục AI';

  @override
  String get libTagAiTplDialogSub =>
      'Mô tả loại thư viện hoặc sở thích của bạn (tùy chọn; AI cũng xem tiêu đề & thẻ sẵn có):';

  @override
  String get libTagAiTplDialogHint =>
      'vd. Anime & MMD, Vlog cắm trại, Phim viễn tưởng…';

  @override
  String get libTagAiTplGenerating => 'Đang tạo…';

  @override
  String get libTagAiTplGenAndMerge => 'Tạo & Gộp';

  @override
  String get libSrcPasswordSavedKeep => 'Mật khẩu (đã lưu · để trống để giữ)';

  @override
  String get libSrcPasswordKeepOrig => 'Mật khẩu (để trống để giữ hiện tại)';

  @override
  String get libSrcPasswordKeep => 'Mật khẩu (để trống để giữ)';

  @override
  String get libSrcPasswordOptional => 'Mật khẩu (tùy chọn)';

  @override
  String get libSrcNeedHost => 'Hãy nhập máy chủ hoặc địa chỉ IP trước';

  @override
  String get libSrcFetchingShares => 'Đang lấy danh sách chia sẻ SMB…';

  @override
  String get libSrcNoSharesFound =>
      'Đã kết nối nhưng không thấy chia sẻ nào. Hãy nhập thủ công hoặc kiểm tra quyền.';

  @override
  String libSrcSharesFound(String count) {
    return 'Tìm thấy $count chia sẻ. Chọn để thêm.';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count chia sẻ)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Đã chọn chia sẻ: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return 'Đã chọn $count chia sẻ: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Không lấy được chia sẻ: $error';
  }

  @override
  String get libSrcFetchingExports => 'Đang lấy đường dẫn xuất NFS…';

  @override
  String get libSrcNoExportsFound =>
      'Đã kết nối nhưng không thấy đường dẫn xuất. Nhập thủ công (vd. /volume1/video).';

  @override
  String libSrcExportsFound(String count) {
    return 'Tìm thấy $count đường dẫn xuất. Chọn một mục.';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Chọn đường dẫn xuất NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Đã chọn đường dẫn xuất: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Không lấy được đường dẫn xuất: $error';
  }

  @override
  String get libSrcNeedHostAndExport =>
      'Hãy nhập máy chủ và đường dẫn xuất trước';

  @override
  String get libSrcNeedExportPath => 'Hãy nhập hoặc duyệt đường dẫn xuất trước';

  @override
  String get libSrcTestingNfs => 'Đang kiểm tra kết nối NFS…';

  @override
  String get libSrcTestNfsOk =>
      'Đã kết nối. Có thể truy cập đường dẫn xuất NFS.';

  @override
  String libSrcTestFailed(String error) {
    return 'Kết nối thất bại: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Hãy nhập URL WebDAV trước';

  @override
  String get libSrcTestingWebDav => 'Đang kiểm tra kết nối WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'Ổ WebDAV';

  @override
  String get libSrcTestWebDavOk =>
      'Đã kết nối. Có thể truy cập thư mục WebDAV.';

  @override
  String get libSrcCloudGuideTitle => 'Gắn ổ đám mây qua WebDAV';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Chạy OpenList (AList) hoặc CloudDrive2 trên PC, NAS hoặc router rồi đăng nhập tài khoản đám mây.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Bật WebDAV (khuyên dùng chuyển hướng 302 trên OpenList để phát trực tiếp CDN).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Nhập http://<LAN-IP>:<port>/dav và thông tin đăng nhập tại đây, nhấn Kiểm tra rồi lưu.';

  @override
  String get libSrcCloudGuideNote =>
      'Lưu ý: Gắn qua WebDAV là cách ổn định và an toàn nhất cho tài khoản khi API đám mây chính thức bị hạn chế.';

  @override
  String get libSrcNeedHostAndShare =>
      'Hãy nhập máy chủ và chọn một chia sẻ trước';

  @override
  String get libSrcTestingConn => 'Đang kiểm tra kết nối…';

  @override
  String get libSrcTestSmbOk => 'Đã kết nối. Có thể truy cập chia sẻ.';

  @override
  String get libSrcWebDemoDir => 'Thư mục Demo Web';

  @override
  String get libSrcPickLocalDirTitle => 'Chọn thư mục video cục bộ';

  @override
  String get libSrcDefaultLocalFolder => 'Thư mục cục bộ';

  @override
  String get libSrcDefaultLocalDirName => 'Thư mục cục bộ';

  @override
  String get libSrcDefaultFeedName => 'Nguồn từ xa';

  @override
  String get libSrcNeedNfsExport =>
      'Hãy nhập hoặc chọn đường dẫn xuất NFS trước';

  @override
  String get libSrcNeedSmbShare => 'Hãy nhập hoặc chọn chia sẻ SMB trước';

  @override
  String get libSrcEditLocalTitle => 'Sửa thư mục cục bộ';

  @override
  String get libSrcEditNetworkTitle => 'Sửa nguồn mạng';

  @override
  String get libAddLocalDir => 'Thêm thư mục cục bộ';

  @override
  String get libAddNetworkResource => 'Thêm nguồn mạng';

  @override
  String get libSrcAddTitle => 'Thêm nguồn';

  @override
  String get libSrcLocalFolderSeg => 'Thư mục cục bộ';

  @override
  String get libSrcProtocolLabel => 'Giao thức';

  @override
  String get libSrcProtoWebDav => 'WebDAV (gồm ổ đám mây)';

  @override
  String get libSrcProtoFeed => 'Nguồn M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'Tên hiển thị (tùy chọn)';

  @override
  String get libSrcWebDavUrlLabel => 'URL WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'Tên người dùng (tùy chọn)';

  @override
  String get libSrcCloudHintTitle => 'Phát từ ổ đám mây?';

  @override
  String get libSrcCloudGuideBtn => 'Hướng dẫn';

  @override
  String get libSrcCloudHintSub =>
      'Gắn qua OpenList / AList / CloudDrive2 dưới dạng WebDAV rồi nhập URL ở trên (hỗ trợ 302).';

  @override
  String get libSrcOpenListName => 'Ổ OpenList';

  @override
  String get libSrcCloudDrive2Name => 'Ổ CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'Máy chủ / IP *';

  @override
  String get libSrcPortLabel => 'Cổng';

  @override
  String get libSrcExportPathRequiredLabel => 'Đường dẫn xuất *';

  @override
  String get libSrcNfsExportHelper =>
      'Bật cổng không bảo mật trên NAS; cần quyền rw để xóa/thùng rác';

  @override
  String get libSrcBrowseBtn => 'Duyệt';

  @override
  String get libSrcSubdirOptionalLabel => 'Thư mục con (tùy chọn)';

  @override
  String get libSrcFeedUrlLabel => 'URL nguồn';

  @override
  String get libSrcFeedFormatLabel => 'Định dạng';

  @override
  String get libSrcFeedFormatAuto => 'Tự động (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'Danh sách M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON / MacCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (tùy chọn)';

  @override
  String get libSrcAllLocalVideosChip => 'Tất cả video trên máy';

  @override
  String get libSrcLocalLibraryShort => 'Thư viện thiết bị';

  @override
  String get libSrcDirPathLabel => 'Đường dẫn thư mục';

  @override
  String get libSrcPickBtn => 'Duyệt';

  @override
  String get libSrcSmbUserLabel => 'Tên người dùng (trống = khách)';

  @override
  String get libSrcShareRequiredLabel => 'Chia sẻ *';

  @override
  String get libSrcShareHint => 'movies hoặc duyệt';

  @override
  String get libSrcShareHelper => 'Nhấn Duyệt để chọn nhiều chia sẻ; bỏ dấu /';

  @override
  String get libSrcMultiShareRootHelper =>
      'Quét thư mục gốc của từng chia sẻ đã chọn';

  @override
  String get libSrcDomainOptionalLabel => 'Nhóm làm việc / Miền (tùy chọn)';

  @override
  String get libSrcTestConnBtn => 'Kiểm tra';

  @override
  String get libSrcSaveAndScanBtn => 'Lưu & Quét';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Chọn chia sẻ ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return 'Đã chọn $selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'OK ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Thư viện Demo Web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return ' ($count ngoại tuyến)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return 'Đã phân tích $count video';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Phân tích thất bại: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return 'Đã lưu đệm $count video cục bộ';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Lưu đệm thất bại: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return 'Đã xóa $count bộ đệm cục bộ';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return 'Đã khôi phục $count video';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'Đã khôi phục $count video từ Thùng rác';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return 'Đã khôi phục $restored, thất bại $failed. Kiểm tra thư mục gốc hoặc trùng tên tệp.';
  }

  @override
  String get libRestoreCancelled => 'Đã hủy khôi phục';

  @override
  String libRestoreFailed(String error) {
    return 'Khôi phục thất bại: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Xóa vĩnh viễn?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'Xóa vĩnh viễn $count video đã chọn ($size)? Không thể hoàn tác.';
  }

  @override
  String get libPermDeleteBtn => 'Xóa vĩnh viễn';

  @override
  String libBatchDeletedPermSnack(String count) {
    return 'Đã xóa vĩnh viễn $count video';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return 'Đã chuyển $count video vào Thùng rác';
  }

  @override
  String get libCleanupCancelled => 'Đã hủy';

  @override
  String get libDeleteSourceTitle => 'Xóa nguồn';

  @override
  String libDeleteSourceBody(String name) {
    return 'Xóa \"$name\"?\nThao tác này chỉ xóa mục trong thư viện, không xóa tệp gốc trên thiết bị hay NAS.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'Đã xóa \"$name\"';
  }

  @override
  String get libSourceEditConfig => 'Sửa';

  @override
  String get libSourceRescan => 'Quét lại';

  @override
  String get libSourceSpeedTest => 'Đo tốc độ';

  @override
  String get libScanCancelledNote => ' (đã dừng sớm; giữ lại mục đã quét)';

  @override
  String get libScanLimitNote => ' (đạt giới hạn quét; hãy thử thư mục con)';

  @override
  String libScanSkippedNote(String count) {
    return ', bỏ qua $count thư mục lỗi';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', dọn $count mục cũ';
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
    return 'Quét xong: $count video trong \"$name\"$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Quét xong: $count video trong \"$name\", dọn $removed mục cũ';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Quét xong: $count video trong \"$name\"';
  }

  @override
  String libScanFailed(String error) {
    return 'Quét thất bại: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Cấp quyền truy cập mọi tệp';

  @override
  String get libAllFilesAccessBody =>
      'Ẩn thư mục cần quyền truy cập mọi tệp một lần. Sau đó ẩn/hiện chỉ cần một chạm.';

  @override
  String get libAllFilesAccessGrantBtn => 'Cấp quyền';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'Bị từ chối quyền mọi tệp. Đã hủy ẩn thư mục.';

  @override
  String get libMigrateLegacyTitle => 'Di chuyển video riêng tư cũ?';

  @override
  String get libMigrateLegacyBody =>
      'Video đã di chuyển phát trực tiếp trong Thư viện và Lướt xem dưới Khóa ứng dụng, không cần hỏi lại.';

  @override
  String libMigrateLegacyDone(String count) {
    return 'Đã di chuyển $count video vào tải xuống riêng tư';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Di chuyển chưa hoàn tất: $error';
  }

  @override
  String get libContinueBtn => 'Tiếp tục';

  @override
  String get libLockHideShort => 'Khóa & Ẩn';

  @override
  String get libIosMoveProDesc =>
      'Chuyển video từ Ảnh vào bộ nhớ riêng tư của ứng dụng.';

  @override
  String get libIosFilesAppName => 'Tệp';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'Khôi phục $count video về $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return 'Khóa & ẩn $count video?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Video đã khôi phục sẽ hiện trong $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Video đã khôi phục sẽ hiện trong $dest như mục mới.';
  }

  @override
  String libIosLockBody(String size) {
    return 'Sẽ nhập khoảng $size; iOS sẽ hỏi xóa bản gốc sau khi xác minh. Ảnh hưởng iCloud & thiết bị đồng bộ. Gỡ AIxPlayer sẽ mất video riêng tư—hãy sao lưu trước.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Đã khôi phục về $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Đã chuyển vào bộ nhớ riêng (chỉ AIxPlayer)';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Chưa hoàn tất. Làm mới Thư viện để kiểm tra: $error';
  }

  @override
  String get libIosLockFolderTitle => 'Khóa & Ẩn toàn bộ thư mục?';

  @override
  String get libIosLockFolderBody =>
      'Toàn bộ tệp được chuyển từ Tệp vào AIxPlayer và sẽ mất nếu gỡ ứng dụng. Hãy sao lưu trước.';

  @override
  String get libToggleFolderVisFailed => 'Không đổi được hiển thị thư mục';

  @override
  String libFolderHiddenSnack(String name) {
    return 'Đã ẩn \"$name\" (chỉ ứng dụng)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return 'Đã hiện \"$name\" (đang quét lại bộ sưu tập)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Đã làm mới: $count video cục bộ mới';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Thư viện cục bộ đã mới nhất ($count video)';
  }

  @override
  String get libNetRefreshFailed => 'Làm mới mạng thất bại. Kiểm tra kết nối.';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count nguồn lỗi';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Đã làm mới mạng ($count video$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Trùng lặp & Dọn bộ nhớ';

  @override
  String get libCleanupProDesc =>
      'Phân tích tệp lớn ít xem và dọn trùng bằng dấu vân tay là tính năng Pro. Xóa thường và Thùng rác vẫn miễn phí.';

  @override
  String libCleanupFailed(String error) {
    return 'Dọn dẹp thất bại: $error';
  }

  @override
  String get libIosUnknownLocalSource =>
      'Không xác minh được nguồn video cục bộ';

  @override
  String libIosDeletedCount(String count) {
    return 'Đã xóa $count video';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return 'Đã xóa $count, lỗi $failed (giữ lại bản ghi)';
  }

  @override
  String get libLocalTrashEmpty => 'Thùng rác cục bộ trống';

  @override
  String get libEmptyLocalTrashTitle => 'Dọn sạch Thùng rác cục bộ?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Xóa tất cả video trong Thùng rác cục bộ ($count, $size), kể cả mục đang bị lọc. Tệp trong app không thể khôi phục. Hủy lời nhắc Ảnh sẽ dừng toàn bộ thao tác.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Xóa tất cả video trong Thùng rác cục bộ ($count, $size), kể cả mục đang bị lọc. Tệp trong app không thể khôi phục.';
  }

  @override
  String get libConfirmEmptyBtn => 'Dọn sạch';

  @override
  String get libEmptyTrashCancelled => 'Đã hủy. Mọi video được giữ lại.';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Chưa hoàn tất: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return 'Đã dọn .swipe_trash (giải phóng $count tệp)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Đã khôi phục: $title';
  }

  @override
  String get libAiSearchProName => 'Tìm kiếm ngữ nghĩa AI';

  @override
  String get libAiSearchProDesc =>
      'Tìm kiếm ngữ nghĩa AI xuyên thư viện và xếp hạng lại là tính năng Pro. Tìm từ khóa và lọc thẻ vẫn miễn phí.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Bố cục: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Chọn bố cục xem';

  @override
  String get libSortNewestShort => 'Mới nhất';

  @override
  String get libSortOldestShort => 'Cũ nhất';

  @override
  String get libSortNameAscShort => 'Tên A–Z';

  @override
  String get libSortNameDescShort => 'Tên Z–A';

  @override
  String get libSortSizeDescShort => 'Lớn nhất';

  @override
  String get libSortSizeAscShort => 'Nhỏ nhất';

  @override
  String get libSortDurationDescShort => 'Dài nhất';

  @override
  String get libSortDurationAscShort => 'Ngắn nhất';

  @override
  String get libSortLastPlayed => 'Xem gần đây';

  @override
  String get libSortPlayCountDescShort => 'Xem nhiều';

  @override
  String get libSortPlayCountAscShort => 'Xem ít';

  @override
  String get libSortColdLargeShort => 'Lớn ít xem';

  @override
  String get libEmptyTrashIos => 'Thùng rác trống';

  @override
  String get libEmptyTrashSwipe => 'Thùng rác (.swipe_trash) trống';

  @override
  String get libEmptyUnwatched => 'Không có video chưa xem';

  @override
  String get libEmptyDisliked => 'Không có video không thích';

  @override
  String get libEmptyCached => 'Không có video mạng đã lưu đệm';

  @override
  String libEmptySizeFilter(String range) {
    return 'Không có video khớp dung lượng ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Không có video khớp danh mục/thẻ đã chọn';

  @override
  String get libEmptyNetwork =>
      'Chưa có video mạng. Hỗ trợ SMB / NFS / WebDAV.';

  @override
  String get libEmptyLocal =>
      'Chưa có video cục bộ. Quét máy hoặc thêm thư mục.';

  @override
  String get libTagFilterSheetTitle => 'Lọc theo Danh mục & Thẻ';

  @override
  String get libManageCatsBtn => 'Quản lý';

  @override
  String get libSearchCatOrTagHint => 'Tìm danh mục hoặc thẻ…';

  @override
  String get libCatGroupSelected => 'Đã chọn nhóm';

  @override
  String get libFilterWholeCat => 'Lọc cả nhóm';

  @override
  String get libCatTagFilterChip => 'Thẻ';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Thẻ ($count)';
  }

  @override
  String get libSortNewestOpt => 'Mới nhất trước';

  @override
  String get libSortOldestOpt => 'Cũ nhất trước';

  @override
  String get libSortSizeDescOpt => 'Dung lượng: Lớn → Nhỏ';

  @override
  String get libSortSizeAscOpt => 'Dung lượng: Nhỏ → Lớn';

  @override
  String get libSortNameAscOpt => 'Tên: A–Z';

  @override
  String get libSortNameDescOpt => 'Tên: Z–A';

  @override
  String get libSortDurationDescOpt => 'Thời lượng: Dài → Ngắn';

  @override
  String get libSortDurationAscOpt => 'Thời lượng: Ngắn → Dài';

  @override
  String get libSortPlayCountDescOpt => 'Xem nhiều nhất trước';

  @override
  String get libSortPlayCountAscOpt => 'Xem ít nhất trước';

  @override
  String get libSortColdLargeOpt => 'Tệp lớn ít xem trước';

  @override
  String get libCloseSortMenu => 'Đóng menu sắp xếp';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count ngoại tuyến)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nĐang hiển thị bản đã lưu; video đã lưu đệm vẫn phát được.';
  }

  @override
  String get libCheckingSourcesBtn => 'Đang kiểm tra';

  @override
  String get libSortModeTooltip => 'Sắp xếp';

  @override
  String get libClearFiltersBtn => 'Xóa bộ lọc';

  @override
  String get libRestoreToPhotosBtn => 'Khôi phục về Ảnh';

  @override
  String get libRestoreBtn => 'Khôi phục';

  @override
  String get libBatchClearCacheBtn => 'Xóa đệm';

  @override
  String get libBatchCacheSelectedBtn => 'Lưu đệm';

  @override
  String get libBatchAiEnrichBtn => 'Thẻ AI';

  @override
  String get libIosMovingBanner =>
      'Đang chuyển & xác minh video. Giữ ứng dụng mở.';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (nhấn để đổi · giữ để chọn)';
  }

  @override
  String get libSearchVideosHint => 'Tìm video…';

  @override
  String get libClearSearchTooltip => 'Xóa tìm kiếm';

  @override
  String get libMoreActionsTooltip => 'Thêm';

  @override
  String libScanAllLocalDone(String count) {
    return 'Quét máy xong: tìm thấy $count video';
  }

  @override
  String get libMigrateLegacyMenu => 'Di chuyển video riêng tư cũ';

  @override
  String get libScanAllLocalMenu => 'Quét mọi video trên máy';

  @override
  String get libCacheTasksMenu => 'Tải xuống & Bộ nhớ đệm';

  @override
  String get libManageSourceTooltip => 'Tùy chọn nguồn';

  @override
  String get libFilterUnwatched => 'Chưa xem';

  @override
  String get libFilterCached => 'Đã đệm';

  @override
  String get libEmptyLocalTrashTooltip => 'Dọn Thùng rác cục bộ';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'Đang quét WebDAV: $dirs thư mục · $videos video · $concurrency×';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return 'Đang quét $protocol: $dirs thư mục · $videos video$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · bỏ qua $count';
  }

  @override
  String get libStopBtn => 'Dừng';

  @override
  String get libAddNetworkSourceBtn => 'Thêm nguồn mạng';

  @override
  String get libCurrentFolderEmpty => 'Không có video trong thư mục này';

  @override
  String get libBackToRootBtn => 'Về thư mục gốc';

  @override
  String get libFolderLockProName => 'Thư mục riêng tư ẩn';

  @override
  String get libFolderLockProDesc =>
      'Thư mục bị khóa chỉ hiện trong AIxPlayer và ẩn khỏi bộ sưu tập hệ thống. Nâng cấp Pro để mở khóa.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Đo tốc độ · $name';
  }

  @override
  String get libSpeedTestRunning => 'Đang đo độ trễ và tốc độ đọc…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Độ trễ: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Tốc độ đọc: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Mẫu: $mb MB / $sec giây';
  }

  @override
  String get libSpeedTestNoVideos =>
      'Không có video trong nguồn này để đo tốc độ';

  @override
  String get libSpeedTestNoSample => 'Không đo được tốc độ đọc';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Đánh giá phát: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Đo tốc độ thất bại';

  @override
  String get libSpeedTestRetestBtn => 'Đo lại';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count lượt xem';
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
