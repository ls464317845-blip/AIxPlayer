// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppStringsKo extends AppStrings {
  AppStringsKo([String locale = 'ko']) : super(locale);

  @override
  String get tabFeed => '피드';

  @override
  String get tabLibrary => '라이브러리';

  @override
  String get tabLocalLibrary => '로컬';

  @override
  String get tabNetworkLibrary => '네트워크';

  @override
  String get tabBrowser => '브라우저';

  @override
  String get tabSettings => '설정';

  @override
  String get settingsTitle => '설정';

  @override
  String get sectionAppearanceLanguage => '화면 및 언어';

  @override
  String get themeTitle => '테마';

  @override
  String get languageTitle => '앱 언어';

  @override
  String get followSystem => '시스템 언어 따르기 (권장)';

  @override
  String get followSystemShort => '시스템 기본';

  @override
  String get followSystemSubtitle => '기기 언어에 자동 맞춤 (주요 20개 언어 정밀 검수)';

  @override
  String get searchLanguageHint => '국가 또는 언어 검색…';

  @override
  String get languagePickerTitle => '언어 선택 (주요 20개 언어 검수)';

  @override
  String get themeIosDark => 'iOS 다크';

  @override
  String get themeIosLight => 'iOS 라이트';

  @override
  String get themeObsidian => '시네마 골드';

  @override
  String get themeAurora => '오로라 시안';

  @override
  String get themeSakura => '소프트 사쿠라';

  @override
  String get themeCatppuccin => 'Catppuccin 모카';

  @override
  String get themeTokyoNight => '도쿄 나이트';

  @override
  String get themeNordFrost => '노드 프로스트';

  @override
  String get themeRosePineDawn => '로즈 파인 던';

  @override
  String get themeEverforest => '에버포레스트';

  @override
  String get sectionPlaybackStorage => '삭제 정책 및 캐시';

  @override
  String get deleteMoveToTrashTitle => '.swipe_trash로 이동 (실수 방지)';

  @override
  String get deleteMoveToTrashSubtitle => '삭제 후 정리함에서 복원하거나 일괄 삭제 가능';

  @override
  String get deletePermanentTitle => '확인 후 영구 삭제';

  @override
  String get deletePermanentSubtitle => '로컬 저장소 또는 NAS에서 복구 불가능하게 삭제';

  @override
  String get thumbnailCacheTitle => '썸네일 캐시';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return '.nomedia 격리 · 한도 $cap · 사용 중 $size MB';
  }

  @override
  String get clearCacheButton => '비우기';

  @override
  String get cacheClearedSnack => '썸네일 캐시를 비웠습니다';

  @override
  String get sectionPrivacy => '개인정보 및 보안';

  @override
  String get privacyCurtainTitle => '백그라운드 전환 시 흐림 및 일시정지';

  @override
  String get privacyCurtainSubtitle => '앱을 벗어나면 즉시 화면을 가려 엿보기 방지';

  @override
  String get secureScreenTitle => '스크린샷 및 최근 앱 미리보기 차단';

  @override
  String get secureScreenSubtitle => 'Android 멀티태스킹 화면에 현재 영상 숨김';

  @override
  String get appLockTitle => '앱 잠금 (PIN)';

  @override
  String get appLockSubtitle => '앱 시작 및 복귀 시 잠금 해제 필요';

  @override
  String get biometricTitle => '지문 / 얼굴 생체 인식 허용';

  @override
  String get sectionAiEngine => 'AI 영상 인식 및 모델 설정';

  @override
  String get aiSubtitle =>
      '이미지 인식이 가능한 멀티모달 비전 모델(로컬 또는 온라인 API)로 줄거리, 태그, 시맨틱 검색을 지원합니다.';

  @override
  String get saveAndTestConnection => '저장 및 연결 테스트';

  @override
  String get testingConnection => '테스트 중…';

  @override
  String get favorite => '즐겨찾기';

  @override
  String get favorited => '즐겨찾기됨';

  @override
  String get notInterested => '관심 없음';

  @override
  String get undoNotInterested => '관심 없음 취소';

  @override
  String get markedNotInterestedSnack => '관심 없음으로 표시했습니다';

  @override
  String get undoAction => '실행 취소';

  @override
  String get manageTags => '태그 관리';

  @override
  String get tagInputHint => '태그 입력 (쉼표로 구분)…';

  @override
  String get addTagButton => '추가';

  @override
  String get saveButton => '저장';

  @override
  String get existingTagsTitle => '기존 태그';

  @override
  String get enterFullscreen => '전체 화면';

  @override
  String get exitFullscreen => '전체 화면 종료';

  @override
  String get exitClearScreen => '클린 모드 종료';

  @override
  String get audioOnlyHeader => '오디오 모드 · 백그라운드 재생 중';

  @override
  String get switchToVideo => '영상으로 전환';

  @override
  String get emptyFeedTitle => '재생할 영상이 없습니다';

  @override
  String get emptyFeedSubtitle =>
      '「라이브러리」에서 로컬 폴더나 NAS(SMB) 공유를 추가하면 바로 감상할 수 있습니다.';

  @override
  String get scanLocalNow => '기기 영상 불러오기';

  @override
  String get goToLibrary => '라이브러리로 이동';

  @override
  String get viewsUnit => '회';

  @override
  String get libraryTitle => '라이브러리';

  @override
  String get localLibraryTitle => '로컬';

  @override
  String get networkLibraryTitle => '네트워크';

  @override
  String get allSources => '전체 소스';

  @override
  String get filterAll => '전체';

  @override
  String get filterFavorites => '즐겨찾기';

  @override
  String get filterDisliked => '관심 없음';

  @override
  String get filterTrash => '정리함';

  @override
  String get searchLibraryHint => '제목 또는 태그 검색…';

  @override
  String get tagMatchAny => '하나라도 일치';

  @override
  String get tagMatchAll => '모두 일치';

  @override
  String get clearTagFilter => '태그 필터 해제';

  @override
  String get batchSelect => '일괄 선택';

  @override
  String get exitBatchSelect => '선택 종료';

  @override
  String get selectAll => '전체 선택';

  @override
  String get deselectAll => '전체 해제';

  @override
  String get restoreInterested => '추천 복원';

  @override
  String get deleteSelected => '선택 삭제';

  @override
  String get autoPlayNext => '자동 재생';

  @override
  String get autoPlayNextHint => '재생 종료 후 다음 영상으로 자동 전환';

  @override
  String get cleanupToTrash => '정리 / 정리함으로 이동';

  @override
  String get tagFilterLabel => '태그';

  @override
  String get commonCancel => '취소';

  @override
  String get commonConfirm => '확인';

  @override
  String get commonSave => '저장';

  @override
  String get commonCopy => '복사';

  @override
  String get commonClose => '닫기';

  @override
  String get commonDelete => '삭제';

  @override
  String get commonEdit => '편집';

  @override
  String get commonAdd => '추가';

  @override
  String get commonRetry => '다시 시도';

  @override
  String get commonDone => '완료';

  @override
  String get commonReset => '초기화';

  @override
  String get commonClear => '비우기';

  @override
  String get commonBack => '뒤로';

  @override
  String get commonGotIt => '확인';

  @override
  String get commonUnknown => '알 수 없음';

  @override
  String get commonEnabled => '켜짐';

  @override
  String get commonDisabled => '꺼짐';

  @override
  String get commonLoading => '불러오는 중…';

  @override
  String get commonRefresh => '새로고침';

  @override
  String get commonSearch => '검색';

  @override
  String get commonMore => '더보기';

  @override
  String get commonOk => '확인';

  @override
  String get commonYes => '예';

  @override
  String get commonNo => '아니요';

  @override
  String get commonNever => '안 함';

  @override
  String commonSeconds(String count) {
    return '$count초';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro 평생 멤버';

  @override
  String get proHeroSubtitle => '1회 구매 · 멀티 기기 오프라인 · 향후 기능 추가 비용 없음';

  @override
  String proActivatedStatus(String tier, String id) {
    return '활성화됨: $tier (ID $id)';
  }

  @override
  String get proPromoBanner => '프로모션 특가 ¥4.9 (정가 ¥24.9), 3개월 후 종료, 평생 사용 가능.';

  @override
  String get proBenefitsTitle => 'Pro 전용 혜택';

  @override
  String get proBenefitVaultTitle => '개인 폴더 잠금 숨김';

  @override
  String get proBenefitVaultSub =>
      '.nomedia 적용으로 AIxPlayer에서만 표시되며 시스템 갤러리에서 숨김';

  @override
  String get proBenefitAiTitle => 'AI 스마트 정리 및 검색';

  @override
  String get proBenefitAiSub => '키프레임 자동 태그, 자연어 시맨틱 검색, 스마트 추천 및 AI 분류 템플릿';

  @override
  String get proBenefitThemesTitle => '10가지 테마 및 커스텀 아이콘';

  @override
  String get proBenefitThemesSub =>
      'Catppuccin, Tokyo Night, Nord, Rosé Pine 등 테마와 즐겨찾기 아이콘';

  @override
  String get proBenefitDownloadsTitle => '스트리밍 무제한 고속 다운로드';

  @override
  String get proBenefitDownloadsSub => '일일 3회 제한 해제, 멀티스레드 병렬 다운로드 및 이어받기 지원';

  @override
  String get proBenefitStatsTitle => '상세 통계 및 용량 정리';

  @override
  String get proBenefitStatsSub => '중복 영상 지문 탐지, 오래된 대용량 정리 및 일/주/월/연 시청 보고서';

  @override
  String get proBenefitPriorityTitle => '우선 피드백 및 베타 테스트';

  @override
  String get proBenefitPrioritySub => '주요 기능 요청 우선 반영 및 신규 버전 사전 체험';

  @override
  String get proPromoSectionTitle => '프로모션 영구 소장 특가';

  @override
  String get proPromoSectionSub =>
      '프로모션 기간 중 특가 제공 (3개월 후 종료), 기존 구매자는 추가 비용 없음';

  @override
  String get proPromoTag => '프로모션';

  @override
  String get proPromoPermanentNote => '영구 소장 · 3개월 후 정가 ¥24.9 복귀';

  @override
  String get proPromoOriginalPrice => '정가 ¥24.9';

  @override
  String get proHowToBuyTitle => '라이선스 키 발급 방법';

  @override
  String get proHowToBuyStepsZh =>
      '1. 아래 공식 QQ 그룹 번호를 복사해 가입 신청\n2. 관리자에게 전용 라이선스 키(AIX-...) 요청\n3. 앱에 키를 붙여넣어 오프라인으로 Pro 기능 즉시 활성화';

  @override
  String proOfficialQqGroup(String group) {
    return '공식 QQ 그룹: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'QQ 그룹 번호 복사됨: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'QQ 그룹 $group 복사됨. QQ에서 검색해 가입 후 관리자에게 문의하세요';
  }

  @override
  String get proCopyQqBuyBtn => 'QQ 그룹 복사하고 구매 문의';

  @override
  String get proHowToBuyStepsIntl =>
      '1. 아래 공식 GitHub 저장소 주소를 복사하거나 방문하세요\n2. Issue를 열어 개발자에게 Pro 라이선스 키(AIX-...)를 요청하세요\n3. 앱에 키를 붙여넣어 오프라인으로 모든 Pro 기능을 활성화하세요';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'GitHub 주소 복사됨: $url';
  }

  @override
  String get proCopyGithubBtn => 'GitHub 주소 복사하고 문의하기';

  @override
  String get proEnterExistingKeyBtn => '이미 키가 있습니다 · 바로 활성화';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro 기능)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '「$feature」는 Pro 전용 기능입니다. 기본 재생, 수동 태그, 로컬 .nfo 파싱, 기본 테마 및 일일 3회 스니퍼 다운로드는 계속 무료로 사용할 수 있습니다.';
  }

  @override
  String get proFeatureDialogPromo =>
      '프로모션 영구 소장 혜택:\n· 할인가 ¥4.9 (정가 ¥24.9)\n· 3개월 후 정가로 전환';

  @override
  String proFeatureDialogContactZh(String group) {
    return '라이선스 키 발급 문의:\nQQ 그룹: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'GitHub에서 라이선스 키 발급 문의:\n$url';
  }

  @override
  String get proEnterCodeBtn => '키 입력';

  @override
  String get proBuyCodeBtn => '구매하기';

  @override
  String get proActivateDialogTitle => 'AIxPlayer Pro 활성화';

  @override
  String get proActivateDesc =>
      'AIX-로 시작하는 오프라인 라이선스 키를 붙여넣으면 인터넷 없이 모든 Pro 기능이 열립니다.';

  @override
  String get proActivateEmptyErr => '라이선스 키를 입력하세요 (AIX-로 시작)';

  @override
  String get proActivateInvalidErr => '키가 유효하지 않거나 만료되었습니다. 확인 후 다시 시도하세요';

  @override
  String proActivatedSnack(String tier, String id) {
    return '$tier 활성화 완료 (ID $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return '키가 없으신가요? 프로모션 특가 ¥4.9 (정가 ¥24.9, 3개월 후 종료). 공식 QQ 그룹 $group에서 관리자에게 문의하세요.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return '키가 없으신가요? GitHub($url)에서 개발자에게 영구 Pro 라이선스 키를 요청하세요.';
  }

  @override
  String get proActivateBuyRowBtn => '키 구매 · Pro 혜택 및 가격 보기';

  @override
  String get proClearLicenseBtn => '라이선스 해제';

  @override
  String get proActivateNowBtn => '지금 활성화';

  @override
  String get proTierFounder50 => '파운더 멤버';

  @override
  String get proTierEarly100 => '얼리 파운더 멤버';

  @override
  String get proTierEarly300 => '얼리버드 영구 멤버';

  @override
  String get proTierEarly500 => '프리미어 영구 멤버';

  @override
  String get proTierDefault => 'Pro 영구 멤버';

  @override
  String get speedQualityLatencyOnly => '지연 시간 측정만 완료';

  @override
  String get speedQualityUltra => '초고속 (4K 원본 원활)';

  @override
  String get speedQualitySmooth => '쾌적 (1080p / 4K 재생 가능)';

  @override
  String get speedQualityGood => '양호 (1080p 원활)';

  @override
  String get speedQualitySlow => '느림 (고비트레이트 버퍼링 가능)';

  @override
  String get cacheStrategyInstant => '즉시 캐시';

  @override
  String get cacheStrategyBalanced => '스마트 균형';

  @override
  String get cacheStrategyDeepWatch => '충분 시청 후 캐시 (기본)';

  @override
  String get cacheStrategyDisabled => '스트리밍 전용 (캐시 안 함)';

  @override
  String get cacheStrategyInstantDesc => '재생 시작 즉시 백그라운드에서 전체 캐시 (고속 Wi-Fi 권장)';

  @override
  String get cacheStrategyBalancedDesc => '5초 이상 또는 30% 이상 시청 시 캐시하여 용량 낭비 방지';

  @override
  String get cacheStrategyDeepWatchDesc => '15초 이상 또는 60% 이상 시청 시 캐시하여 저장공간 절약';

  @override
  String get cacheStrategyDisabledDesc => '실시간 스트리밍만 사용하며 로컬 캐시를 저장하지 않음';

  @override
  String get cacheRetention1Day => '1일';

  @override
  String get cacheRetention3Days => '3일';

  @override
  String get cacheRetention7Days => '7일 (기본)';

  @override
  String get cacheRetention30Days => '30일';

  @override
  String get cacheRetentionForever => '영구 보관';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (기본)';

  @override
  String get cacheTriggerAuto => '자동 캐시';

  @override
  String get cacheTriggerManual => '수동 캐시';

  @override
  String get cachePausedDownload => '다운로드 일시정지됨';

  @override
  String get cacheCanceledDownload => '다운로드 취소됨';

  @override
  String get aiModeStrict => '기존 태그만 엄격 사용';

  @override
  String get aiModePreferExisting => '기존 우선 + 소수 추가';

  @override
  String get aiModeFree => '자유 생성';

  @override
  String get aiModeStrictDesc => '선택한 분류의 기존 태그만 사용하며 새 태그를 만들지 않습니다.';

  @override
  String get aiModePreferExistingDesc =>
      '기존 분류와 태그를 우선 적용하고 꼭 필요할 때만 1~2개 추가합니다.';

  @override
  String get aiModeFreeDesc => 'AI가 화면과 제목을 분석해 자유롭게 태그를 생성합니다.';

  @override
  String get portraitAutoClear1s => '1초';

  @override
  String get portraitAutoClear3s => '3초 (기본)';

  @override
  String get portraitAutoClear5s => '5초';

  @override
  String get portraitAutoClear10s => '10초';

  @override
  String get portraitAutoClearNever => '숨기지 않음';

  @override
  String get favIconHeart => '부드러운 하트';

  @override
  String get favIconStar => '둥근 별';

  @override
  String get favIconBookmark => '북마크 리본';

  @override
  String get favIconDiamond => '빛나는 다이아';

  @override
  String get favIconSparkle => '반짝임';

  @override
  String get favIconCustom => '커스텀 아이콘';

  @override
  String get favIconHidden => '아이콘 숨김';

  @override
  String get edgeSpeedTiered => '단계별 세로 바 (권장)';

  @override
  String get edgeSpeedCapsule => '캡슐 바';

  @override
  String get edgeSpeedTieredDesc =>
      '2x / 1.5x / 1.25x / 1x / 0.75x 5단계를 직관적으로 표시';

  @override
  String get edgeSpeedCapsuleDesc => '반투명 슬림 캡슐 바로 화면 가림 최소화 (1초 후 자동 숨김)';

  @override
  String get edgeActionVariableSpeed => '다단계 배속 바';

  @override
  String get edgeActionFixed2xLock => '고정 2배속 (아래로 잠금)';

  @override
  String get edgeActionMenu => '재생 메뉴 열기';

  @override
  String get edgeActionDeleteSlide => '현재 영상 삭제 (아래로 확인)';

  @override
  String get edgeActionFixed2xLockShort => '고정 2배속';

  @override
  String get edgeActionMenuShort => '재생 메뉴';

  @override
  String get edgeActionDeleteSlideShort => '밀어서 삭제';

  @override
  String get edgeActionVariableSpeedDesc =>
      '길게 누르면 5단계 배속 바 표시, 위아래로 밀어 선택 후 떼면 적용';

  @override
  String get edgeActionFixed2xLockDesc => '길게 누르면 임시 2x, 아래 자물쇠로 밀어 떼면 고정';

  @override
  String get edgeActionMenuDesc => '좌우 구분 없이 재생 옵션 메뉴 열기';

  @override
  String get edgeActionDeleteSlideDesc => '길게 누르면 삭제 버블 표시, 안으로 밀어 떼면 삭제';

  @override
  String get videoFitContain => '화면에 맞춤';

  @override
  String get videoFitCover => '화면 가득 채우기';

  @override
  String get videoFitFill => '늘여서 채우기';

  @override
  String get libBrowseFolder => '폴더 계층';

  @override
  String get libBrowseGrid2 => '2열 포스터 그리드';

  @override
  String get libBrowseGrid3 => '3열 컴팩트 그리드';

  @override
  String get libBrowseList => '상세 목록';

  @override
  String get feedSourceAll => '전체 영상';

  @override
  String get feedSourceLocalOnly => '로컬 전용';

  @override
  String get feedSourceNetworkOnly => '네트워크 전용';

  @override
  String get feedSourceCustom => '사용자 지정 소스';

  @override
  String get feedSourceAllDesc => '로컬과 네트워크 라이브러리의 모든 영상을 함께 재생';

  @override
  String get feedSourceLocalOnlyDesc => '기기 및 로컬 폴더의 영상만 재생';

  @override
  String get feedSourceNetworkOnlyDesc => 'SMB / WebDAV / 구독 소스의 영상만 재생';

  @override
  String get feedSourceCustomDesc => '선택한 특정 데이터 소스의 영상만 재생';

  @override
  String get netThumbAlways => '항상 자동 추출';

  @override
  String get netThumbCachedOnly => '필요 시 추출 (권장)';

  @override
  String get netThumbDisabled => '네트워크 썸네일 끄기';

  @override
  String get netThumbAlwaysDesc => '네트워크 라이브러리 탐색 시 보이는 영상의 썸네일을 자동 추출';

  @override
  String get netThumbCachedOnlyDesc => '탐색 시 백그라운드 로딩 없이 캐시/다운로드 또는 3초 시청 시 저장';

  @override
  String get netThumbDisabledDesc => '네트워크 썸네일을 자동 추출하지 않고 기본 포스터만 표시';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (기본)';

  @override
  String get iosDestAsk => '다운로드할 때마다 묻기';

  @override
  String get iosDestAskDesc => '매번 저장 위치를 선택합니다';

  @override
  String get iosDestPhotos => '사진 앱';

  @override
  String get iosDestPhotosDesc => 'iPhone 「사진」 앱에서 바로 확인할 수 있습니다';

  @override
  String get iosDestFiles => '파일 앱 · AIxPlayer';

  @override
  String get iosDestFilesDesc => '앱 문서 폴더에만 저장되며 사진 앱에 추가되지 않습니다';

  @override
  String get iosDestPrivate => 'AIxPlayer 전용';

  @override
  String get iosDestPrivateDesc => '앱 비공개 영역에 저장되며 앱 삭제 시 영상도 삭제됩니다';

  @override
  String get iosDestDialogTitle => '다운로드 저장 위치 선택';

  @override
  String get iosDestRemember => '내 선택 기억하기';

  @override
  String get dupReasonFingerprint => '크기 및 앞뒤 지문 완전 일치';

  @override
  String get dupReasonNameSize => '파일 크기 및 이름 완전 일치';

  @override
  String get dupReasonSimilarTitle => '정규화된 제목 동일 (다른 화질 또는 사본 가능)';

  @override
  String get updateErrRateLimited => 'GitHub 요청이 너무 많습니다. 잠시 후 다시 시도하세요';

  @override
  String updateErrHttp(String code) {
    return '확인 실패 (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => '원격 버전 정보를 읽지 못했습니다';

  @override
  String get updateErrTimeout => '연결 시간 초과. GitHub에 접근할 수 없습니다';

  @override
  String get updateErrParse => '버전 정보 파싱 실패';

  @override
  String get updateErrNetwork => '네트워크 오류. GitHub에 접근할 수 없습니다';

  @override
  String get updateUnknownVersion => '알 수 없는 버전';

  @override
  String get updateDlUnsupported => '이 플랫폼은 앱 내 APK 다운로드 및 설치를 지원하지 않습니다';

  @override
  String get updateDlUnsupportedWeb => 'Web 플랫폼은 앱 내 APK 설치를 지원하지 않습니다';

  @override
  String updateDlFailedHttp(String code) {
    return '다운로드 실패 (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => '다운로드된 파일이 비어 있습니다';

  @override
  String get updateDlCanceled => '다운로드 취소됨';

  @override
  String get privacyBiometricReason => 'AIxPlayer 잠금 해제를 위해 지문 또는 얼굴을 인증하세요';

  @override
  String get privacyLockTitle => 'AIxPlayer 잠김';

  @override
  String get privacyLockSubtitle => 'PIN을 입력하거나 생체 인식으로 잠금을 해제하세요';

  @override
  String get privacyPinHint => 'PIN 입력';

  @override
  String get privacyPinWrong => 'PIN이 올바르지 않습니다';

  @override
  String get privacyUnlockBtn => '잠금 해제';

  @override
  String get privacyBiometricBtn => '생체 인식';

  @override
  String get privacyVaultUnavailableWeb => 'Web 미리보기에서는 폴더 숨김을 지원하지 않습니다';

  @override
  String get defaultLocalSourceName => '기기 라이브러리 (기본)';

  @override
  String get defaultBrowserDownloadTag => '브라우저 다운로드';

  @override
  String get folderHideInvalidPath => '유효하지 않은 폴더 경로';

  @override
  String get folderHideWebUnsupported =>
      'Web 미리보기에서는 시스템 갤러리 표시 설정을 변경할 수 없습니다';

  @override
  String get folderHideSimulated => '숨김 처리됨 (비모바일 환경 시뮬레이션)';

  @override
  String get folderUnhideDone => '숨김 해제됨';

  @override
  String get folderHideCleared => '숨김 상태 초기화됨';

  @override
  String get folderHideNoNativeResult => '네이티브 채널 응답 없음';

  @override
  String get folderHideIosHint =>
      'iOS는 .nomedia 숨김을 지원하지 않습니다. 「설정」에서 앱 잠금(Face ID)을 켜주세요';

  @override
  String get folderHideRecorded => '숨김 폴더 기록됨';

  @override
  String get folderUnhideRecorded => '숨김 해제 폴더 기록됨';

  @override
  String get folderHideFailed => '폴더 숨김 상태를 변경할 수 없습니다';

  @override
  String llmTestConnected(String code) {
    return '연결 성공 (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return '비정상 상태 코드 반환: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return '연결 실패: $error';
  }

  @override
  String get errNetworkOpenStream => '네트워크 스트림을 열 수 없습니다';

  @override
  String get errNetworkEmptyStream => '빈 비디오 스트림';

  @override
  String errSmbConnectFailed(String detail) {
    return 'SMB 연결 실패: $detail';
  }

  @override
  String get errSmbAuthFailed => 'SMB 인증 실패. 아이디와 비밀번호를 확인하세요';

  @override
  String get errSmbShareNotFound => '지정한 SMB 공유 폴더를 찾을 수 없습니다';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'WebDAV 연결 실패: $detail';
  }

  @override
  String get errWebdavAuthFailed => 'WebDAV 인증 실패. 계정 또는 토큰을 확인하세요';

  @override
  String get errWebdavNotFound => 'WebDAV 경로가 없습니다 (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'NFS 연결 실패: $detail';
  }

  @override
  String get errNfsMountFailed => 'NFS 마운트 실패. 내보내기 경로와 권한을 확인하세요';

  @override
  String get errSourceTimeout => '연결 시간 초과. 네트워크나 서버 주소를 확인하세요';

  @override
  String errGenericFailed(String detail) {
    return '작업 실패: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing 검색';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => '북마크 삭제됨';

  @override
  String get brwBookmarkAdded => '북마크에 추가됨';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return '「$folder」 폴더에 추가됨';
  }

  @override
  String get brwSniffedTag => '브라우저 감지';

  @override
  String get brwSniffedSourceName => '브라우저 감지 리소스';

  @override
  String get brwSavedToNetworkLib => '「라이브러리 → 네트워크」에 저장됨';

  @override
  String get brwDailyLimitTitle => '오늘 다운로드 횟수 소진';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return '무료 버전은 하루 $limit회 다운로드 가능합니다 (오늘 $usedToday/$limit회 사용, 매일 0시 초기화). 온라인 재생과 네트워크 라이브러리 저장은 무제한입니다.';
  }

  @override
  String get brwViewProBenefits => 'Pro 혜택 보기';

  @override
  String brwDownloadStartedTo(String target) {
    return '$target(으)로 다운로드 시작…';
  }

  @override
  String get brwViewProgress => '진행 보기';

  @override
  String brwDownloadedTo(String target) {
    return '$target에 다운로드 완료';
  }

  @override
  String get brwPlayNow => '바로 재생';

  @override
  String brwDownloadInterrupted(String error) {
    return '다운로드 중단됨 (작업 페이지에서 이어받기 가능): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Chrome 호환 북마크 내보내기';

  @override
  String get brwBookmarksExported => '북마크 내보내기 완료 (Chrome/Edge 가져오기 가능)';

  @override
  String get brwBookmarksCopiedHtml => 'Chrome 북마크 HTML을 클립보드에 복사했습니다';

  @override
  String get brwImportBookmarksDialogTitle => 'Chrome / Edge 북마크 HTML 가져오기';

  @override
  String get brwImportNoValidBookmarks => '파일에서 유효한 북마크를 찾지 못했습니다';

  @override
  String brwBookmarksImportedCount(String count) {
    return '새 북마크 $count개 가져오기 완료';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return '북마크 ($count)';
  }

  @override
  String get brwImportBtn => '가져오기';

  @override
  String get brwExportChromeBtn => 'Chrome 내보내기';

  @override
  String brwAllCount(String count) {
    return '전체 ($count)';
  }

  @override
  String get brwUngrouped => '미분류';

  @override
  String get brwBookmarksEmpty => '북마크가 없습니다. 주소창 별 아이콘을 눌러 추가하세요';

  @override
  String get brwBookmarkFolderEmpty => '이 폴더에 북마크가 없습니다';

  @override
  String get brwMoveFolderTooltip => '폴더 이동';

  @override
  String brwHistorySheetTitle(String count) {
    return '방문 기록 ($count)';
  }

  @override
  String get brwClearAll => '전체 삭제';

  @override
  String get brwHistoryEmpty => '방문 기록이 없습니다';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Eruda 실행 실패: $error';
  }

  @override
  String get brwOpenPageFirstForScript => '먼저 웹페이지를 연 후 스크립트를 실행하세요';

  @override
  String brwScriptRanOnPage(String name) {
    return '현재 페이지에서 「$name」 실행됨';
  }

  @override
  String get brwHome => '홈';

  @override
  String get brwHomeSearchHint => '검색 또는 URL 입력';

  @override
  String get brwGoTooltip => '이동';

  @override
  String get brwFrequentSites => '자주 찾는 사이트';

  @override
  String get brwMyBookmarks => '내 북마크';

  @override
  String get brwManageExport => '관리 / 내보내기';

  @override
  String get brwNavBack => '뒤로';

  @override
  String get brwNavForward => '앞으로';

  @override
  String get brwStopLoading => '중지';

  @override
  String get brwMenuTooltip => '브라우저 메뉴';

  @override
  String get brwMenuBookmarks => '북마크';

  @override
  String get brwMenuHistory => '방문 기록';

  @override
  String get brwMenuDownloads => '다운로드';

  @override
  String get brwMenuUserscripts => 'Via 스크립트';

  @override
  String get brwAdblockOn => '광고 차단: 켜짐';

  @override
  String get brwAdblockOff => '광고 차단: 꺼짐';

  @override
  String get brwAddBookmark => '북마크 추가';

  @override
  String get brwReloadPage => '새로고침';

  @override
  String get brwBackToHome => '홈으로';

  @override
  String get brwAddressBarHint => 'URL 또는 검색어 입력';

  @override
  String get brwUnbookmarkTooltip => '북마크 해제';

  @override
  String get brwBookmarkTooltip => '북마크 추가';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return '다운로드 중 ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return '다운로드 중 ($count): $title · $size';
  }

  @override
  String get brwView => '보기';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return '페이지 로드 실패: $desc ($type)';
  }

  @override
  String get brwReturnHome => '홈으로 돌아가기';

  @override
  String brwFoundVideosCount(String count) {
    return '영상 $count개 발견';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '영상 $count개 감지됨';
  }

  @override
  String get brwProbingDurationSize => '길이 및 용량 분석 중…';

  @override
  String get brwNoSniffedVideos => '다운로드 가능한 영상이 감지되지 않았습니다';

  @override
  String get brwRenameFileTooltip => '파일 이름 변경';

  @override
  String get brwProbing => '분석 중…';

  @override
  String brwVariantHighest(String label) {
    return '$label (최고 화질)';
  }

  @override
  String get brwPlay => '재생';

  @override
  String get brwDownload => '다운로드';

  @override
  String get brwCustomFileNameTitle => '파일 이름 지정';

  @override
  String get brwDownloadFileNameLabel => '저장 파일명 (확장자 제외)';

  @override
  String get brwSelectedFileEmpty => '선택한 파일이 비어 있습니다';

  @override
  String brwScriptImported(String name) {
    return '스크립트 가져오기 완료: $name';
  }

  @override
  String brwImportFailed(String error) {
    return '가져오기 실패: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Via / 유저 스크립트 ($count)';
  }

  @override
  String get brwErudaTitle => '페이지 디버거 (Eruda)';

  @override
  String get brwErudaSubtitle => 'CDN 지연 로드 (앱 용량 증가 없음), 활성화 시 플로팅 버튼 표시';

  @override
  String get brwRun => '실행';

  @override
  String get brwPasteUserscriptLabel =>
      'JS 유저 스크립트 붙여넣기 (// ==UserScript== 지원)';

  @override
  String get brwImportFile => '파일 가져오기';

  @override
  String get brwAddScript => '스크립트 추가';

  @override
  String brwConsoleLogsTitle(String count) {
    return '콘솔 로그 ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      '로그 없음 (웹페이지 console 출력 및 스크립트 오류가 여기에 표시됨)';

  @override
  String get brwEditScriptTitle => '스크립트 편집';

  @override
  String get brwScriptNameLabel => '스크립트 이름';

  @override
  String get brwScriptMatchesLabel => '일치 규칙 (쉼표 구분, 예: *://*/*)';

  @override
  String get brwScriptCodeLabel => 'JS 코드';

  @override
  String get brwNameLabel => '이름';

  @override
  String get brwFolderInputLabel => '폴더 (비워두면 미분류, 새 이름 입력 가능)';

  @override
  String get brwMoveBookmarkFolderTitle => '북마크 폴더 이동';

  @override
  String get brwFolderNameInputLabel => '폴더 이름 (비워두면 미분류)';

  @override
  String get brwOpenWindowTitle => '창 열기';

  @override
  String get brwCloseWindowTooltip => '창 닫기';

  @override
  String get feedModeSequential => '순차 재생';

  @override
  String get feedModeListLoop => '목록 반복';

  @override
  String get feedModeSingleLoop => '한 곡 반복';

  @override
  String get feedModeShuffleNoRepeat => '중복 없는 랜덤';

  @override
  String get feedModeSmartRecommend => '스마트 추천';

  @override
  String get feedModeUnwatchedRecommend => '미시청 추천';

  @override
  String get feedDefaultLocalSourceName => '기기 라이브러리 (기본)';

  @override
  String get feedAiNotConfiguredTitle => 'AI 미설정';

  @override
  String get feedAiNotConfiguredContent => 'AI가 설정되지 않았습니다. 먼저 설정에서 구성해 주세요';

  @override
  String get feedAiGoToSettingsBtn => '설정하기';

  @override
  String get feedIntroTitle => '피드 팁';

  @override
  String get feedIntroContent =>
      '· 화면을 길게 누르면 「피드 소스」(로컬/NAS 폴더별 지정), 배속, 상세 정보, 밝기 및 200% 볼륨 부스트를 설정할 수 있습니다.\n· 길게 눌러 가속한 뒤 하단 잠금 영역으로 밀면 배속을 고정/해제할 수 있습니다.';

  @override
  String get feedIntroDontShowAgain => '다시 보지 않기';

  @override
  String get feedIntroConfirm => '확인';

  @override
  String get feedLocalCacheDeleted => '로컬 캐시를 삭제했습니다';

  @override
  String get feedLocalCacheStarted => '로컬 백그라운드 캐시를 시작했습니다';

  @override
  String get feedAlreadyDownloadedPermanent => '이미 영구 다운로드된 영상입니다';

  @override
  String get feedPromotingCacheToDownload => '캐시를 영구 다운로드로 전환 중…';

  @override
  String feedPromotedToDestination(String dest) {
    return '$dest(으)로 저장 완료';
  }

  @override
  String get feedPromoteFailedRetry => '전환 실패, 다시 시도하세요';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return '$dest(으)로 영구 다운로드 시작';
  }

  @override
  String feedResumedAtPosition(String time) {
    return '$time 위치로 이동했습니다';
  }

  @override
  String get feedProSmartRecommendTitle => 'AI 스마트 추천 피드';

  @override
  String get feedProSmartRecommendDesc =>
      'AI 스마트 추천은 Pro 기능입니다. 순차, 목록 반복, 한 곡 반복, 중복 없는 랜덤은 무료로 이용 가능합니다.';

  @override
  String get feedProAiEnrichTitle => 'AI 영상 인식 및 자동 태그';

  @override
  String get feedProAiEnrichDesc =>
      '멀티모달 AI 키프레임 인식 및 자동 태그는 Pro 기능입니다. 수동 태그와 로컬 .nfo 파싱은 무료입니다.';

  @override
  String get feedCastSystemHint => '시스템 설정에서 “무선 디스플레이 / 화면 미러링”을 열어 전송하세요';

  @override
  String get feedAiEnriching => '인식 및 태그 생성 중…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source 완료: 태그 $count개 생성됨';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return '인식/스크래핑 실패: $error';
  }

  @override
  String get feedDeletePermanentTitle => '영구 삭제할까요?';

  @override
  String feedDeletePermanentContent(String title) {
    return '“$title”을(를) 영구 삭제합니다. SMB 원격 삭제는 휴지통을 거치지 않으며 복구할 수 없습니다.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => '영구 삭제';

  @override
  String feedDeleteMissingCleaned(String title) {
    return '파일이 없어 남은 기록을 정리함: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm => '삭제 실패: 파일이 없거나 권한이 없습니다';

  @override
  String feedDeletePermanentDone(String title) {
    return '영구 삭제됨: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return '삭제 실패: $error';
  }

  @override
  String get feedTrashCanceled => '정리가 취소되어 영상이 이동되지 않았습니다';

  @override
  String feedTrashFailed(String error) {
    return '정리 실패: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return '정리함으로 이동됨: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return '실행 취소 실패: $error';
  }

  @override
  String get feedUnfavoritedToast => '즐겨찾기 해제됨';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return '네트워크 느림 · 약 $speed 권장, 길게 눌러 캐시 가능';
  }

  @override
  String get feedNetworkSlowGeneric => '네트워크 느림 · 안정적인 네트워크 전환 또는 길게 눌러 캐시 권장';

  @override
  String get feedVideoLoadFailed => '영상 로드 실패';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return '영상 로드 실패: $error';
  }

  @override
  String get feedNetworkPlayFailed => '네트워크 영상을 재생할 수 없습니다. 연결 상태와 서버를 확인하세요';

  @override
  String get feedReloadVideo => '다시 로드';

  @override
  String get feedUnlockScreenTooltip => '화면 잠금 해제';

  @override
  String get feedLockScreenTooltip => '화면 잠금';

  @override
  String get feedSpeedLabel => '배속';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'AI 추천 · $reason';
  }

  @override
  String get feedNoPlayableVideo => '재생 가능한 영상 없음';

  @override
  String get feedSourceSummaryAll => '전체 영상 (로컬 + 네트워크)';

  @override
  String get feedSourceSummaryCustomEmpty => '사용자 지정 (선택 안 됨)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return '사용자 지정 ($sources 소스 · $folders 폴더)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return '사용자 지정 ($count개 소스)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return '사용자 지정: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return '사용자 지정: $names 외 $count개';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(루트 폴더)';

  @override
  String get feedSourceSheetTitle => '피드 콘텐츠 소스';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return '데이터 소스 및 폴더 선택 ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => '전체 해제';

  @override
  String get feedSourceNoConfigured =>
      '설정된 소스가 없습니다. 「라이브러리」에서 기기를 스캔하거나 네트워크 소스를 추가하세요.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · 전체 폴더';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count개 폴더 지정';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => '폴더 접기';

  @override
  String get feedSourceExpandFoldersTooltip => '트리 구조로 폴더 다중 선택';

  @override
  String get feedSourceCollapseAll => '모두 접기';

  @override
  String get feedSourceExpandAll => '모두 펼치기';

  @override
  String get feedSourceRestoreAllFolders => '전체 폴더 복원';

  @override
  String get feedOptFavoriteTapToCancel => '눌러서 해제';

  @override
  String get feedOptNotFavorited => '즐겨찾기 안 됨';

  @override
  String get feedOptAiEnrichTitle => 'AI 인식 / 스크래핑 태그';

  @override
  String get feedOptCachedDeleteTitle => '로컬 캐시됨 · 캐시 삭제';

  @override
  String get feedOptCacheToLocalTitle => '로컬에 캐시';

  @override
  String get feedOptCachedBadge => '캐시됨';

  @override
  String get feedOptTempCleanableBadge => '임시 정리 가능';

  @override
  String get feedOptDownloadedTitle => '갤러리에 영구 저장됨';

  @override
  String get feedOptDownloadingTitle => '갤러리에 영구 다운로드 중…';

  @override
  String get feedOptPromoteCacheTitle => '캐시를 영구 다운로드로 전환';

  @override
  String get feedOptDownloadPermanentTitle => '갤러리에 다운로드 (영구 보관)';

  @override
  String get feedOptDownloadedBadge => '저장됨';

  @override
  String get feedOptDownloadingBadge => '다운로드 중';

  @override
  String get feedOptQuickPromoteBadge => '빠른 전환';

  @override
  String get feedOptExemptCleanBadge => '자동 정리 제외';

  @override
  String get feedOptVideoDetailsTitle => '영상 상세 정보';

  @override
  String get feedOptVideoDetailsTrailing => '코덱 / 해상도 / 비트레이트';

  @override
  String get feedOptBrightnessTitle => '밝기 높이기';

  @override
  String get feedOptResetDefault => '기본값 복원';

  @override
  String get feedOptVolumeTitle => '볼륨 높이기';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (부스트)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return '$percent% 부스트';
  }

  @override
  String get feedOptVideoFitTitle => '화면 비율';

  @override
  String get feedOptVideoZoomTitle => '화면 확대/축소';

  @override
  String get feedOptPlaybackOrderTitle => '재생 순서';

  @override
  String get feedOptCastTitle => '전송(캐스트)';

  @override
  String get feedOptCastTrailing => '무선 미러링 설정';

  @override
  String get feedOptAudioOnlyTitle => '오디오 모드';

  @override
  String get feedOptAudioOnlyOnTrailing => '켜짐 (눌러서 끄기)';

  @override
  String get feedOptAudioOnlyOffTrailing => '화면 끄기/백그라운드 청취';

  @override
  String get feedOptClearScreenTitle => '클린 화면';

  @override
  String get feedOptRotateScreenTitle => '화면 회전';

  @override
  String get feedOptClearScreenOffTrailing => '버튼과 텍스트 숨기기';

  @override
  String get feedDetailsSourceLocal => '로컬 라이브러리';

  @override
  String get feedDetailsSourceSmb => 'SMB 네트워크 공유';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV 원격 저장소';

  @override
  String get feedDetailsSourceNfs => 'NFS 네트워크 공유';

  @override
  String get feedDetailsSourceRemoteFeed => '네트워크 구독 / 스트림';

  @override
  String get feedDetailsSourceScript => '확장 소스';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return '비디오 $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return '오디오 $rate';
  }

  @override
  String get feedDetailsFieldTitle => '제목';

  @override
  String get feedDetailsFieldContainer => '컨테이너';

  @override
  String get feedDetailsFieldVideoCodec => '비디오 코덱';

  @override
  String get feedDetailsFieldAudioCodec => '오디오 코덱';

  @override
  String get feedDetailsFieldResolution => '해상도';

  @override
  String get feedDetailsFieldFps => '프레임레이트';

  @override
  String get feedDetailsFieldBitrate => '비트레이트';

  @override
  String get feedDetailsFieldDuration => '길이';

  @override
  String get feedDetailsFieldSize => '파일 크기';

  @override
  String get feedDetailsFieldSource => '소스';

  @override
  String get feedDetailsFieldPath => '경로 / URL';

  @override
  String get feedSpeedPickerTitle => '재생 배속';

  @override
  String get feedSpeedNormal1x => '1.0x 기본';

  @override
  String get feedZoomRestoredToast => '화면 복원됨';

  @override
  String feedZoomPercentToast(String pct) {
    return '확대 $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => '1배속으로 복원됨';

  @override
  String get feedSpeedLocked2xToast => '2배속 고정됨';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return '$speed(으)로 전환됨';
  }

  @override
  String get feedZoomResetButton => '초기화';

  @override
  String get feedDeleteReleaseConfirm => '떼어서 삭제';

  @override
  String get feedDeleteSlideInHint => '밀어서 삭제';

  @override
  String get feedSpeedReleaseRestore1x => '떼어서 1배속 복원';

  @override
  String get feedSpeedReleaseLock2x => '떼어서 2배속 고정';

  @override
  String get feedSpeedSlideDownLock2x => '아래로 밀어 2배속 고정';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return '위아래로 선택 · 떼면 $speed 적용';
  }

  @override
  String get setFavIconTitle => '즐겨찾기 아이콘 스타일';

  @override
  String get setFavIconBuiltinSection => '내장 아이콘';

  @override
  String get setFavIconCustomSection => '커스텀 아이콘';

  @override
  String get setFavIconCustomFeatureName => '커스텀 즐겨찾기 아이콘';

  @override
  String get setFavIconCustomProDesc =>
      '로컬 이미지를 즐겨찾기 아이콘으로 가져오는 기능은 Pro 전용입니다. 내장 아이콘은 무료로 사용할 수 있습니다.';

  @override
  String get setFavIconWebUnsupported => 'Web 미리보기에서는 이미지 가져오기를 지원하지 않습니다';

  @override
  String get setFavIconPickerTitle => '커스텀 즐겨찾기 아이콘 선택';

  @override
  String get setFavIconImportedSnack => '커스텀 아이콘이 적용되었습니다';

  @override
  String get setFavIconImportRowTitle => '갤러리에서 가져오기 (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub => '커스텀 아이콘 적용됨 · 눌러서 변경';

  @override
  String get setFavIconImportEmptySub => '투명 배경 PNG 아이콘을 권장합니다';

  @override
  String get setFavIconClearRestore => '커스텀 아이콘 제거 및 기본값 복원';

  @override
  String get setFavIconDisplayModeSection => '표시 모드';

  @override
  String get setFavIconHiddenSub =>
      '재생 화면에 아이콘을 숨깁니다. 길게 누른 메뉴에서 상태를 확인하고 두 번 탭해 전환할 수 있습니다';

  @override
  String get setGestureTitle => '제스처 설정';

  @override
  String get setGesturePortraitSection => '세로 피드 모드';

  @override
  String get setGestureLandscapeSection => '가로 전체 화면 모드';

  @override
  String get setGestureVerticalSection => '세로 슬라이드 조절 (좌 1/4 · 우 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => '왼쪽 세로 슬라이드로 밝기 조절';

  @override
  String get setGestureLeftBrightnessSub =>
      '왼쪽 1/4 영역을 위아래로 밀어 밝기 조절 (5%~100%)';

  @override
  String get setGestureRightVolumeTitle => '오른쪽 세로 슬라이드로 볼륨 조절';

  @override
  String get setGestureRightVolumeSub => '오른쪽 1/4 영역을 위아래로 밀어 볼륨 조절 (0%~200%)';

  @override
  String get setGestureEdgeSection => '측면 길게 누르기 (클래식 · 좌/우 1/4)';

  @override
  String get setGestureLeftEdgeTitle => '왼쪽 가장자리 길게 누르기';

  @override
  String get setGestureLeftEdgeSheetTitle => '왼쪽 가장자리 동작';

  @override
  String get setGestureRightEdgeTitle => '오른쪽 가장자리 길게 누르기';

  @override
  String get setGestureRightEdgeSheetTitle => '오른쪽 가장자리 동작';

  @override
  String get setGestureQuickBothVariable => '양쪽 다단계 배속';

  @override
  String get setGestureQuickBothFixed2x => '양쪽 고정 2x';

  @override
  String get setGestureSpeedBarSection => '측면 배속 바 스타일';

  @override
  String get setGestureClassicTitle => '클래식 피드 제스처';

  @override
  String get setGestureClassicSub => '탭: 일시정지/재생 · 두 번 탭: 즐겨찾기 · 길게: 메뉴';

  @override
  String get setGestureDouyinTitle => '숏폼 추천 모드';

  @override
  String get setGestureDouyinSub => '탭: 컨트롤 표시/숨김 · 두 번 탭: 일시정지/재생 · 길게: 배속';

  @override
  String get setVideoFitTitle => '화면 비율 및 채우기';

  @override
  String get setVideoFitLandscapeSection => '가로 전체 화면 (권장: 화면 가득 채우기)';

  @override
  String get setVideoFitPortraitSection => '세로 피드 모드 (권장: 화면에 맞춤)';

  @override
  String get setVideoFitContainTitle => '화면에 맞춤 (원본 비율)';

  @override
  String get setVideoFitContainSub => '원본 화면 전체 표시 (비율 차이 시 여백 발생 가능)';

  @override
  String get setVideoFitCoverTitle => '화면 가득 채우기 (비율 유지)';

  @override
  String get setVideoFitCoverSub => '비율 유지 확대로 여백 제거 (가장자리 일부 잘림)';

  @override
  String get setVideoFitFillTitle => '늘여서 채우기 (강제 맞춤)';

  @override
  String get setVideoFitFillSub => '잘림 없이 채움 (비율 차이 시 왜곡 가능)';

  @override
  String get setNetFeedTitle => '네트워크 구독 및 WebDAV 설정';

  @override
  String get setNetFeedSavedSnack => '네트워크 구독 및 WebDAV 설정이 저장되었습니다';

  @override
  String get setNetFeedIntro =>
      'M3U/JSON 구독과 스트리밍의 기본 요청 헤더 및 새로고침 주기를 설정합니다. 소스별로 덮어쓸 수 있습니다.';

  @override
  String get setNetFeedUaLabel => '기본 User-Agent (선택)';

  @override
  String get setNetFeedRefererLabel => '기본 Referer (선택)';

  @override
  String get setNetFeedRefreshTitle => '구독 자동 새로고침 주기';

  @override
  String setNetFeedRefreshSub(String hours) {
    return '$hours시간마다 업데이트 확인';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours시간';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days일';
  }

  @override
  String get setNetCacheTitle => '네트워크 캐시 설정';

  @override
  String get setNetCacheThumbClearedSnack => '영상 썸네일 캐시를 비웠습니다';

  @override
  String get setNetCacheClearedSnack => '네트워크 영상 캐시를 비웠습니다';

  @override
  String get setNetCacheStrategySheetTitle => '네트워크 캐시 전략';

  @override
  String get setNetCacheThumbPolicySheetTitle => '네트워크 썸네일 추출 전략';

  @override
  String get setNetCacheRetentionSheetTitle => '캐시 보관 기간';

  @override
  String get setNetCacheThumbCapSheetTitle => '썸네일 캐시 한도';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      '미리보기 하위 폴더 업데이트됨 (네트워크 재스캔 후 적용)';

  @override
  String get setNetCacheMaxSizeSheetTitle => '네트워크 캐시 용량 한도';

  @override
  String get setNetCacheIosLocTitle => 'iOS 다운로드 저장 위치';

  @override
  String get setNetCacheStorageSection => '저장 공간 및 정리';

  @override
  String get setNetCacheUsageTitle => '네트워크 영상 캐시 사용량';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return '사용 중 $size ($count개) · 한도 $cap';
  }

  @override
  String get setNetCacheTasksTitle => '캐시 작업 및 진행률';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count개 진행 중';
  }

  @override
  String get setNetCacheTasksViewList => '목록 보기';

  @override
  String get setNetCachePolicySection => '자동 캐시 및 보관 규칙';

  @override
  String get setNetCacheStrategyTitle => '캐시 실행 전략';

  @override
  String get setNetCacheRetentionTitle => '캐시 보관 기간';

  @override
  String get setNetCacheMaxSizeTitle => '캐시 용량 한도';

  @override
  String get setNetCacheThumbPolicyTitle => '네트워크 썸네일 추출';

  @override
  String get setNetCacheSidecarTitle => 'NAS 기존 미리보기 이미지 우선 사용';

  @override
  String get setNetCacheSidecarSub =>
      '스캔 시 같은 폴더 및 하위 미리보기 폴더의 동명 이미지를 우선 매칭합니다';

  @override
  String get setNetCacheRemoteFolderTitle => '미리보기 하위 폴더명';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return '현재 사용 중 $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      '쉼표로 구분해 여러 폴더명을 입력할 수 있습니다. 동일 파일명의 JPG/PNG/WebP 이미지를 우선 불러옵니다.';

  @override
  String get setNetCacheRestoreDefault => '기본값 복원';

  @override
  String get setPlaybackTitle => '재생 및 표시 설정';

  @override
  String get setPlaybackImmersiveSection => '몰입형 전체 화면';

  @override
  String get setPlaybackImmersiveTitle => '몰입형 전체 화면 (상태 표시줄 숨김)';

  @override
  String get setPlaybackImmersiveSub =>
      '재생 시 상단 상태 표시줄을 자동으로 숨깁니다. 상단에서 아래로 쓸어 확인 가능합니다';

  @override
  String get setPlaybackAutoClearSection => '세로 자동 클린 모드 (클래식)';

  @override
  String get setPlaybackAutoClearDesc =>
      '클래식 모드에서 일정 시간 조작이 없으면 UI와 하단 바를 자동으로 숨깁니다.';

  @override
  String get setPlaybackAutoClearCustomChip => '자동 숨김 예약';

  @override
  String get setPlaybackAutoClearDelayLabel => '자동 클린 지연 시간';

  @override
  String get setPlaybackAutoClearDelayHint => '예: 3';

  @override
  String get setPlaybackSecondsSuffix => '초';

  @override
  String get setPlaybackAutoClearDelayHelper => '범위 1~600초 (기본 3초)';

  @override
  String get setPlaybackHideBottomBarTitle => '피드에서 하단 탭 바 숨기기';

  @override
  String get setPlaybackHideBottomBarSub => '피드 진입 시 하단 4개 탭을 숨겨 화면 전환 깜빡임 방지';

  @override
  String get setPlaybackBottomBarWakeLabel => '하단 바 표시 방식';

  @override
  String get setPlaybackWakeBackOnly => '뒤로 가기 버튼만';

  @override
  String get setPlaybackWakeTapOrBack => '화면 탭 / 뒤로 가기';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      '탭으로 일시정지해도 하단 바가 열리지 않으며 뒤로 가기 시에만 표시됩니다.';

  @override
  String get setPlaybackWakeTapOrBackDesc => '화면 탭 또는 뒤로 가기 시 하단 4개 탭이 표시됩니다.';

  @override
  String get setPlaybackAutoResumeSection => '자동 이어보기 (진행 위치 기억)';

  @override
  String get setPlaybackAutoResumeTitle => '자동 이어보기 사용';

  @override
  String get setPlaybackAutoResumeSub => '영상을 다시 열 때 마지막 재생 위치로 자동 이동';

  @override
  String get setPlaybackResumeMinLabel => '이어보기 최소 영상 길이';

  @override
  String get setPlaybackMinutesSuffix => '분';

  @override
  String get setPlaybackResumeMinHelper => '0은 제한 없음 (기본 3분 이상, 짧은 영상 오작동 방지)';

  @override
  String get setPlaybackResumeToastTitle => '이어보기 알림 표시';

  @override
  String get setPlaybackResumeToastSub => '이동 후 우측 하단에 「XX:XX 위치로 이동」 짧은 알림 표시';

  @override
  String get setPlaybackResumeSafeRule =>
      '안전 규칙: 지난 재생 ≥ 10초, 남은 시간 ≥ 15초(95% 미만)일 때만 자동 이어보기가 작동합니다.';

  @override
  String get setPlaybackInfoSection => '화면 정보 표시';

  @override
  String get setPlaybackResBadgeTitle => '재생 시작 시 해상도 표시';

  @override
  String get setPlaybackResBadgeSub =>
      '재생 또는 전환 시 상단에 해상도(예: 1920 x 1080)를 3초간 표시';

  @override
  String get setPlaybackZoomResetTitle => '확대 초기화 버튼 표시';

  @override
  String get setPlaybackZoomResetSub =>
      '두 손가락 확대 시 「초기화」 버튼 표시 (꺼도 두 손가락 탭으로 복원 가능)';

  @override
  String get setPlaybackVisualSection => '화면 및 아이콘';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return '세로 $portrait · 가로 $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack => '다운로드 링크 복사됨. 브라우저에서 열어주세요';

  @override
  String setUpdateAvailableTitle(String tag) {
    return '새 버전 $tag 출시';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return '현재 버전: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      '새 버전이 출시되었습니다. 덮어쓰기 설치로 기존 데이터, 태그, 북마크를 유지할 수 있습니다.';

  @override
  String get setUpdateIgnoreBtn => '이 버전 무시';

  @override
  String get setUpdateLaterBtn => '나중에';

  @override
  String get setUpdateNowBtn => '지금 업데이트';

  @override
  String get setUpdateCheckFailedTitle => '업데이트 확인 실패';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\n잠시 후 다시 시도하거나 GitHub Releases/다운로드 페이지, QQ 그룹에서 설치 파일을 받을 수 있습니다.';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub 다운로드';

  @override
  String get setUpdateMirrorDlBtn => '대체 다운로드';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      '설치 프로그램을 열 수 없습니다. 브라우저에서 직접 다운로드하세요.';

  @override
  String get setUpdateDownloadingPct => '다운로드 중…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return '$tag 다운로드 중';
  }

  @override
  String get setUpdateNeedsPermTitle => '설치 권한 필요';

  @override
  String get setUpdateDlFailedTitle => '업데이트 다운로드 실패';

  @override
  String get setUpdateNeedsPermBody =>
      '다운로드가 완료되었습니다.\n\n설정에서 「AIxPlayer 알 수 없는 앱 설치 허용」을 켠 뒤 「설치 재시도」를 눌러주세요.';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\n브라우저에서 다운로드 페이지를 열 수도 있습니다.';
  }

  @override
  String get setUpdateNetworkErrorFallback => '네트워크 오류';

  @override
  String get setUpdateRetryInstallBtn => '설치 재시도';

  @override
  String get setStatsTitle => '시청 취향 및 통계 보고서';

  @override
  String get setStatsPeriodDay => '일';

  @override
  String get setStatsPeriodWeek => '주';

  @override
  String get setStatsPeriodMonth => '월';

  @override
  String get setStatsPeriodYear => '년';

  @override
  String get setStatsPeriodCustom => '직접 지정';

  @override
  String get setStatsWindowAll => '전체 누적 기록';

  @override
  String setStatsWindowYear(String year) {
    return '$year년';
  }

  @override
  String get setStatsWindowCustom => '사용자 지정 기간';

  @override
  String get setStatsAdvFilterTitle => '상세 기간 필터';

  @override
  String get setStatsQuickRanges => '빠른 기간 선택';

  @override
  String get setStatsYesterday => '어제';

  @override
  String get setStatsLast7Days => '최근 7일';

  @override
  String get setStatsLast30Days => '최근 30일';

  @override
  String get setStatsLastMonth => '지난달';

  @override
  String get setStatsLastYear => '작년';

  @override
  String get setStatsDatePickerHelp => '원하는 일 / 주 / 월 범위 선택';

  @override
  String get setStatsCustomRangeBtn => '날짜 범위 직접 선택';

  @override
  String get setStatsDurZeroMin => '0분';

  @override
  String setStatsDurMin(String mins) {
    return '$mins분';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours시간';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours시간 $mins분';
  }

  @override
  String get setStatsAdvFilterTooltip => '상세 필터 (날짜 범위 지정)';

  @override
  String get setStatsPeriodHint => '최근 시청일 기준으로 집계 · 날짜를 눌러 상세 필터 열기';

  @override
  String get setStatsHeroAllLabel => '예상 누적 시청 시간';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return '$period 예상 시청 시간';
  }

  @override
  String get setStatsMetricPlays => '누적 재생';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count회';
  }

  @override
  String get setStatsMetricCompletion => '평균 완주율';

  @override
  String get setStatsMetricFavRatio => '즐겨찾기 비율';

  @override
  String get setStatsRankTitle => '영상 재생 순위 (눌러서 바로 재생)';

  @override
  String get setStatsRankRewatched => '최다 시청';

  @override
  String get setStatsRankLongest => '최장 시청';

  @override
  String get setStatsRankRecent => '최근 시청';

  @override
  String get setStatsRankEmptyAll => '아직 시청 기록이 없습니다. 영상을 재생한 후 확인해 보세요';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return '$period 시청 기록이 없습니다';
  }

  @override
  String get setStatsRankPlayerTitle => '시청 순위';

  @override
  String get setStatsLibraryTitle => '라이브러리 구성 및 용량';

  @override
  String get setStatsNetworkLibLabel => '네트워크 (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count편 · $size';
  }

  @override
  String get setStatsCatRankTitle => '선호 분류 순위';

  @override
  String get setStatsCatRankSub => '재생 수, 완주율 및 즐겨찾기 가중치 합산';

  @override
  String get setStatsCatRankEmpty => '분석할 시청/분류 데이터가 부족합니다';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% 일치';
  }

  @override
  String get setStatsTagRankTitle => '선호 태그 Top 8';

  @override
  String get setStatsTagRankEmpty => '태그 시청 기록이 없습니다';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count편)';
  }

  @override
  String get setStatsUngrouped => '미분류';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '재생 $plays회 · 시청 $watch · 완주 $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack => 'PIN 저장 실패. 보안 저장소 권한을 확인하세요';

  @override
  String get setPinSavedSnack => 'PIN이 암호화 저장되었으며 앱 잠금이 활성화되었습니다';

  @override
  String get setLlmTestingStatus => 'API 연결 상태 테스트 중...';

  @override
  String setUpdateUpToDateSnack(String version) {
    return '최신 버전입니다 ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback => '네트워크 오류, 잠시 후 다시 시도하세요';

  @override
  String get setLangSectionTop20 => '주요 언어 (상위 20개 · 정밀 검수)';

  @override
  String get setLangSectionExtended => '추가 언어 (확장 지원)';

  @override
  String get setGestureShortClassic => '클래식';

  @override
  String get setGestureShortDouyin => '숏폼 모드';

  @override
  String get setStartupTabTitle => '기본 시작 화면';

  @override
  String setStartupTabSub(String tab) {
    return '앱 시작 시 열릴 화면: $tab';
  }

  @override
  String get setFeedSourceAllSummary => '전체 영상 (로컬 + 네트워크)';

  @override
  String get setFeedSourceCustomEmpty => '사용자 지정 (선택 안 됨)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return '사용자 지정 ($sources 소스 · $folders 폴더)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return '사용자 지정 ($sources개 소스)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return '사용자 지정: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return '사용자 지정: $names 외 $count개';
  }

  @override
  String get setAiHelpTitle => '지원 프로토콜 및 모델 안내';

  @override
  String get setAiHelpS1Title => '1. API 프로토콜';

  @override
  String get setAiHelpS1Body =>
      '표준 OpenAI 호환 Chat Completions 프로토콜을 사용합니다:\n• 연결 테스트: GET <Base URL>/models\n• 인식/검색/추천: POST <Base URL>/chat/completions\n• 인증: Authorization: Bearer <API Key> (로컬 서버는 비워두기 가능)';

  @override
  String get setAiHelpS2Title => '2. 모델 요구사항 (중요)';

  @override
  String get setAiHelpS2Body =>
      'AI 영상 인식은 image_url(data:image/jpeg;base64,...)로 키프레임을 전송하므로 비전(멀티모달) 지원 모델이 필수입니다. 텍스트 전용 모델은 시맨틱 검색과 추천에만 사용 가능합니다.';

  @override
  String get setAiHelpS3Title => '3. 주요 Base URL 예시';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (로컬/LAN): http://192.168.1.100:11434/v1\n  추천 비전 모델: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (Gemini 호환):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• 기타 호환 서비스(vLLM, OpenAI, OpenRouter 등): /v1로 끝나는 Base URL, API Key, 비전 모델명을 입력하세요.';

  @override
  String get setAiHelpS4Title => '4. 개인정보 안내';

  @override
  String get setAiHelpS4Body =>
      '직접 AI 인식/검색/추천을 실행할 때만 프레임 또는 메타데이터가 지정된 엔드포인트로 전송됩니다. LAN 주소 사용 시 외부로 업로드되지 않습니다.';

  @override
  String setThemeLockedFeatureName(String name) {
    return '$name 테마';
  }

  @override
  String get setThemeLockedProDesc =>
      '무료 버전은 「iOS 다크 / iOS 라이트 / 오로라 시안」 3가지 기본 테마를 제공합니다. 나머지 7가지 프리미엄 테마는 Pro 전용입니다.';

  @override
  String get setSectionAdvanced => '고급 기능';

  @override
  String get setAutoPlayEnterFeedTitle => '피드 진입 시 자동 재생';

  @override
  String get setAutoPlayEnterFeedSub =>
      '끄면 피드 진입/복귀 시 일시정지를 유지해 의도치 않은 소리 재생을 방지합니다';

  @override
  String get setFeedSourceTitle => '피드 콘텐츠 소스';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return '세로 $portrait · 가로 $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => '몰입형 전체 화면 · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return '클린 $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return '이어보기 ≥$min분';
  }

  @override
  String get setPlaybackResumeAnyShort => '이어보기 제한 없음';

  @override
  String get setPlaybackResumeOffShort => '이어보기 꺼짐';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return '사용 중 $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => '네트워크 소스 및 스크립트';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'M3U/JSON 기본 헤더 및 $hours시간마다 새로고침';
  }

  @override
  String get setSectionStats => '시청 통계 및 취향';

  @override
  String get setStatsEntryTitle => '시청 취향 및 시간 보고서';

  @override
  String get setStatsEntrySub => '누적 시청 시간, 완주율, 선호 분류 및 인기 태그 확인';

  @override
  String get setStatsProFeatureName => '시청 취향 및 통계 보고서';

  @override
  String get setStatsProDesc => '누적 시청 시간, 선호 순위 및 라이브러리 분석 보고서는 Pro 전용입니다.';

  @override
  String get setAiHelpEntrySub => 'OpenAI 호환 규격, 비전 모델 요구사항 및 Base URL 예시 보기';

  @override
  String get setAiModelLabel => '모델 이름';

  @override
  String get setAiApiKeyLabel => 'API Key (선택)';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key (선택 · 포스터 및 태그 우선 수집)';

  @override
  String get setAiTmdbKeyHint => '비워두면 로컬 .nfo 우선, 없을 경우 AI 인식 사용';

  @override
  String get setAiStrategyTitle => 'AI 분류 및 태그 전략';

  @override
  String get setAiCategoryMgrTitle => '분류 및 태그 관리';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats개 분류 · AI 태그 $tags개 (일괄 생성 지원)';
  }

  @override
  String get setSectionCommunityPro => '커뮤니티 및 Pro 라이선스';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · 활성화됨';

  @override
  String get setProActivateTileTitle => 'AIxPlayer Pro 활성화';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (ID $id)';
  }

  @override
  String get setProActivateTileSub => '오프라인 라이선스 키(AIX-...) 입력 후 전체 기능 잠금 해제';

  @override
  String get setQqGroupTitle => 'AIxPlayer 공식 QQ 그룹';

  @override
  String setQqGroupSub(String group) {
    return '그룹 번호: $group (피드백, 소통, Pro 키 발급)';
  }

  @override
  String get setVersionLoading => '버전 정보 불러오는 중…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (디버그)';

  @override
  String get setLicenseFree => '무료 버전';

  @override
  String get setAppVersionTitle => '앱 버전';

  @override
  String get setVersionCopiedSnack => '버전 및 환경 정보 복사됨';

  @override
  String get setCheckUpdateTitle => '업데이트 확인';

  @override
  String get setCheckUpdateChecking => '최신 버전 확인 중…';

  @override
  String get setCheckUpdateIdle => '자동 확인 실패 시 조용히 넘어가며 수동 확인 시에만 안내합니다';

  @override
  String get setPinDialogTitle => '앱 개인정보 PIN 설정';

  @override
  String get setPinDialogLabel => '4~6자리 숫자 PIN 입력';

  @override
  String get setPinDialogMinErr => '최소 4자리 숫자를 입력하세요';

  @override
  String get libSizeFilterLabel => '크기';

  @override
  String get libSizeUnlimited => '제한 없음';

  @override
  String get libSizeFilterTitle => '파일 크기 필터';

  @override
  String get libSizeRangeInvalid => '유효하지 않은 범위';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '일치 $matched / $total';
  }

  @override
  String get libSizeQuickRanges => '빠른 범위';

  @override
  String get libSizeDragToAdjust => '드래그하여 범위 조절';

  @override
  String get libSizeNoLimit => '크기 제한 없음';

  @override
  String get libSizeExactInputHint => '직접 입력 (비워두면 제한 없음)';

  @override
  String get libSizeMin => '최소';

  @override
  String get libSizeMax => '최대';

  @override
  String get libSizeMinGreaterThanMax => '최솟값은 최댓값보다 클 수 없습니다';

  @override
  String get libSizeIncludeUnknown => '크기 미상 영상 포함';

  @override
  String get libSizeIncludeUnknownSub => '크기 필터 적용 시 용량 정보가 0인 항목을 유지할지 선택';

  @override
  String libSizeApplyMatched(String matched) {
    return '적용 ($matched개 일치)';
  }

  @override
  String get libSizeApplyUnlimited => '적용 (제한 없음)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | 재생 $count회';
  }

  @override
  String libColdExportCopied(String count) {
    return 'H.265 압축 대상 경로 $count개를 클립보드에 복사했습니다';
  }

  @override
  String get libColdConfirmMoveTitle => '정리함으로 이동할까요?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '선택한 영상 $count개 (총 $size).\n정리함 이동 후에도 복원할 수 있습니다. 진행할까요?';
  }

  @override
  String get libColdConfirmMoveBtn => '이동 확인';

  @override
  String get libColdConfirmEmptyTitle => '정리함을 비울까요?';

  @override
  String get libColdConfirmEmptyBody =>
      '정리함의 모든 영상이 영구 삭제되며 복구할 수 없습니다! 계속할까요?';

  @override
  String get libColdEmptyConfirmBtn => '영구 비우기';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '선택됨 $selected / $total ($size)';
  }

  @override
  String get libColdEmptyState => '오래 방치된 대용량 영상이 없습니다. 저장소가 아주 깔끔합니다!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · 재생 $count회 · $path';
  }

  @override
  String get libDupNoneFound => '중복 영상이 발견되지 않았습니다';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '정확히 일치 $exact그룹 (절약 $reclaim) · 의심 $suspected그룹';
  }

  @override
  String get libDupSelectExtras => '중복 사본 자동 선택';

  @override
  String get libDupEmptyState => '좋습니다! 중복 영상이 없습니다.';

  @override
  String get libDupExactBadge => '정확 중복';

  @override
  String get libDupSuspectedBadge => '유사 영상';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count개';
  }

  @override
  String get libDupRecommendedKeep => '유지 권장';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · 재생 $count회 · $path';
  }

  @override
  String get libCleanupAssistantTitle => '용량 정리 도우미';

  @override
  String get libColdEmptyTrashBtn => '정리함 비우기';

  @override
  String libCleanupTabCold(String count) {
    return '미시청 대용량 ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return '중복 영상 ($count)';
  }

  @override
  String get libColdExportBtn => '인코딩 목록 복사';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return '정리함 이동 ($count)';
  }

  @override
  String get libFolderGoUp => '상위 폴더로';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '영상 $videos개 · 하위 폴더 $subs개 · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '영상 $videos개 · $size';
  }

  @override
  String get libFolderAppOnlyBadge => '앱 전용';

  @override
  String get libFolderActions => '폴더 작업';

  @override
  String get libFolderOpen => '폴더 열기';

  @override
  String get libFolderPlayAll => '이 폴더 전체 재생';

  @override
  String get libFolderUnhideMenu => '숨김 해제 (갤러리 표시 복원)';

  @override
  String get libFolderHideMenu => '잠금 숨김 (AIxPlayer 전용)';

  @override
  String get libAiSearchEx1 => '최근 본 즐겨찾기 영상';

  @override
  String get libAiSearchEx2 => '10분 넘는 SF나 액션 영상';

  @override
  String get libAiSearchEx3 => 'NAS에 있는 웃긴 영상';

  @override
  String get libAiSearchEx4 => '해변이나 여행 태그가 있는 고화질 영상';

  @override
  String libAiSearchFailed(String error) {
    return 'AI 검색 실패: $error';
  }

  @override
  String get libAiSearchAllIndexed => '현재 범위의 모든 영상이 색인되었습니다';

  @override
  String libAiSearchBackfillDone(String count) {
    return '영상 $count개 색인 보완 완료';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return '보완 중단됨: $error';
  }

  @override
  String get libAiSearchTitle => 'AI 시맨틱 검색';

  @override
  String libAiSearchPlayAll(String count) {
    return '연속 재생 ($count)';
  }

  @override
  String get libAiSearchHint => '찾고 싶은 영상을 자연어로 설명해 보세요…';

  @override
  String get libAiSearchSubmit => '검색';

  @override
  String get libAiSearchScopeAll => '전체 라이브러리';

  @override
  String get libAiSearchScopeLocal => '로컬 전용';

  @override
  String get libAiSearchScopeNetwork => '네트워크 전용 (NAS)';

  @override
  String get libAiSearchTryLabel => '이렇게 검색해 보세요:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'AI 시맨틱 분석 · $count편 일치';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return '오프라인 의도 분석 · $count편 일치';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return '색인 보완 중 ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '줄거리/태그 색인이 없는 영상 $count편';
  }

  @override
  String get libAiSearchBackfillBtn => '상위 10편 보완';

  @override
  String get libAiSearchEmpty => '일치하는 영상이 없습니다. 다른 설명을 입력하거나 색인을 보완해 보세요';

  @override
  String get libBadgeLocal => '로컬';

  @override
  String libCachePromoteSuccess(String dest) {
    return '$dest(으)로 전환 완료 (영구 보관)';
  }

  @override
  String get libCachePromoteFailed => '전환 실패. 캐시 파일이 만료되었을 수 있습니다';

  @override
  String get libCacheTasksTitle => '다운로드 및 캐시 작업';

  @override
  String get libCacheClearFinished => '완료 항목 지우기';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return '다운로드 ($total) · $active 진행';
  }

  @override
  String libCacheTabDownloads(String total) {
    return '다운로드 ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return '캐시 ($total) · $active 진행';
  }

  @override
  String libCacheTabCaches(String total) {
    return '캐시 ($total)';
  }

  @override
  String libCountAll(String count) {
    return '전체 ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return '진행 중 ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return '완료 ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      '영구 다운로드 작업이 없습니다\n영상은 Movies/AIxPlayer에 저장되며 자동 정리되지 않습니다';

  @override
  String get libCacheEmptyDownloadsActive => '진행 중인 다운로드 작업이 없습니다';

  @override
  String get libCacheEmptyDownloadsCompleted => '완료된 다운로드 작업이 없습니다';

  @override
  String get libCacheEmptyCachesAll =>
      '임시 캐시 작업이 없습니다\n네트워크 영상 재생 또는 길게 눌러 「로컬에 캐시」 실행 시 표시됩니다';

  @override
  String get libCacheEmptyCachesActive => '진행 중인 캐시 작업이 없습니다';

  @override
  String get libCacheEmptyCachesCompleted => '완료된 캐시 작업이 없습니다';

  @override
  String get libCacheStatusQueued => '대기 중…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return '$received 다운로드됨…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return '일시정지 · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return '일시정지 · $received 다운로드됨';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return '완료 · $received';
  }

  @override
  String get libCacheStatusCancelled => '취소됨';

  @override
  String libCacheStatusFailed(String error) {
    return '실패: $error';
  }

  @override
  String get libCacheUnknownError => '알 수 없는 오류';

  @override
  String get libCacheTooltipPause => '다운로드 일시정지';

  @override
  String get libCacheTooltipResume => '다운로드 재개';

  @override
  String get libCacheTooltipCancel => '다운로드 취소';

  @override
  String get libCacheTooltipDeleteTask => '작업 삭제';

  @override
  String get libCacheTooltipPromote => '영구 다운로드로 전환';

  @override
  String get libCacheTooltipPlayDownload => '다운로드 영상 재생';

  @override
  String get libCacheTooltipPlayCache => '캐시 영상 재생';

  @override
  String get libTagBatchCreateCatsTitle => '분류 그룹 일괄 생성';

  @override
  String get libTagBatchCreateCatsSub => '줄바꿈, 쉼표로 구분해 여러 분류를 한 번에 생성:';

  @override
  String get libTagBatchCreateCatsHint => '예: 장르, 스타일, 인물\n또는 한 줄에 하나씩 입력';

  @override
  String get libTagCreateAction => '생성';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '분류 그룹 $count개를 생성했습니다';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return '「$category」에 태그 일괄 추가';
  }

  @override
  String get libTagBatchAddToCatSub =>
      '쉼표, #, 줄바꿈으로 구분해 여러 태그 추가 (타 분류 태그는 자동 이동):';

  @override
  String get libTagBatchAddToCatHint => '예: 액션, SF, 스릴러\n또는 #드라마 #고화질';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '「$category」에 태그 $count개 추가됨';
  }

  @override
  String get libTagRenameCatTitle => '분류 이름 변경';

  @override
  String get libTagCatNameLabel => '분류 이름';

  @override
  String libTagPickColorTitle(String category) {
    return '「$category」 색상 선택';
  }

  @override
  String get libTagApplyTplTitle => '분류 템플릿 적용';

  @override
  String get libTagAiGenTplBtn => 'AI 템플릿 생성';

  @override
  String get libTagTplMergeTitle => '기존 분류에 병합 추가 (권장)';

  @override
  String get libTagTplMergeOnSub => '기존 분류와 태그를 유지하고 새 항목만 추가';

  @override
  String get libTagTplMergeOffSub => '기존 분류를 지우고 선택한 템플릿으로 교체';

  @override
  String libTagTplAppliedSnack(String title) {
    return '「$title」 템플릿 적용됨';
  }

  @override
  String get libTagTplApplyBtn => '적용';

  @override
  String get libTagAiGenTplProName => 'AI 원클릭 분류 템플릿';

  @override
  String get libTagAiGenTplProDesc =>
      'AI가 라이브러리 내용을 분석해 템플릿을 생성하는 기능은 Pro 전용입니다. 내장 템플릿과 수동 관리는 무료입니다.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return 'AI로 분류 그룹 $count개를 생성해 병합했습니다';
  }

  @override
  String get libTagNeedAtLeastOneCat => '먼저 분류 그룹을 하나 이상 만드세요';

  @override
  String libTagMoveSelectedTitle(String count) {
    return '선택한 태그 $count개를 이동할 분류';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '기존 태그 $count개';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '태그 $count개를 이동했습니다';
  }

  @override
  String get libTagNeedTwoToMerge => '병합하려면 최소 2개의 태그를 선택하세요';

  @override
  String libTagMergedSnack(String count, String target) {
    return '태그 $count개를 #$target(으)로 병합했습니다';
  }

  @override
  String get libTagBatchDeleteTitle => '태그 일괄 삭제 확인';

  @override
  String libTagBatchDeleteBody(String count) {
    return '선택한 태그 $count개를 분류와 모든 영상에서 제거합니다 (영상 파일은 삭제되지 않음). 계속할까요?';
  }

  @override
  String get libTagRemoveBtn => '제거';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '태그 $count개를 정리했습니다';
  }

  @override
  String get libTagUngrouped => '미분류';

  @override
  String libTagSingleActionSub(String category, String count) {
    return '현재 분류: $category · 연결된 영상 $count편';
  }

  @override
  String get libTagMoveToOtherCat => '다른 분류로 이동';

  @override
  String get libTagRenameSyncAll => '이름 변경 (전체 영상 동기화)';

  @override
  String get libTagRemoveFromCatKeepUngrouped => '분류에서 제외 (미분류로 유지)';

  @override
  String get libTagDeleteFromAllVideos => '모든 영상에서 완전 제거';

  @override
  String get libTagRenameTitle => '태그 이름 변경';

  @override
  String get libTagNewNameLabel => '새 태그 이름';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag을(를) #$newTag(으)로 변경했습니다';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag을(를) 분류에서 제외했습니다';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '모든 영상에서 #$tag을(를) 제거했습니다';
  }

  @override
  String get libTagAiPolicyTitle => 'AI 인식 분류 전략';

  @override
  String get libTagAiBuildTplShort => 'AI 템플릿';

  @override
  String libTagCatGroupHeader(String count) {
    return '분류 그룹 ($count)';
  }

  @override
  String get libTagTemplatesBtn => '템플릿';

  @override
  String get libTagBatchCreateShort => '일괄 생성';

  @override
  String libTagCatCardCollapse(String count) {
    return '태그 $count개 · 눌러서 접기';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '태그 $count개 · 눌러서 펼치기';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return '「$category」 분류를 삭제했습니다';
  }

  @override
  String get libTagBatchAddTagsMenu => '태그 일괄 추가';

  @override
  String get libTagDeleteCatMenu => '분류 삭제';

  @override
  String get libTagCatEmptyHint => '태그가 없습니다. 아래 버튼으로 일괄 추가하세요';

  @override
  String get libTagBatchAddShort => '태그 추가';

  @override
  String get libTagSearchHint => '태그 검색…';

  @override
  String libTagFilterUngrouped(String count) {
    return '미분류 ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return '빈 태그 ($count)';
  }

  @override
  String get libTagSelectAllVisible => '현재 전체 선택';

  @override
  String get libTagEmptyFilter => '조건에 맞는 태그가 없습니다';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · 영상 $count편';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count개 선택됨';
  }

  @override
  String get libTagManagerTitle => '분류 및 태그';

  @override
  String get libTagMultiSelectTooltip => '다중 정리';

  @override
  String libTagPoolTab(String count) {
    return '태그 목록 ($count)';
  }

  @override
  String get libTagMoveCatBtn => '분류 이동';

  @override
  String get libTagMergeBtn => '병합';

  @override
  String get libTagCleanupBtn => '정리';

  @override
  String libTagParsedCount(String count) {
    return '$count개 인식됨:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return '태그 $count개 병합';
  }

  @override
  String get libTagMergeDialogSub => '아래 태그를 하나로 병합하고 모든 영상 기록을 업데이트합니다:';

  @override
  String get libTagMergeTargetLabel => '병합 후 대상 태그 이름';

  @override
  String get libTagMergeConfirmBtn => '병합 확인';

  @override
  String get libTagAiTplEmptyErr =>
      'AI가 유효한 분류 구조를 반환하지 않았습니다. 설명을 보강해 다시 시도하세요';

  @override
  String libTagAiTplGenFailed(String error) {
    return '생성 실패: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'AI 스마트 분류 생성';

  @override
  String get libTagAiTplDialogSub =>
      '라이브러리 유형이나 취향을 입력하세요 (비워두면 기존 영상과 태그를 분석해 자동 구성):';

  @override
  String get libTagAiTplDialogHint => '예: 애니메이션, 캠핑 브이로그, SF 영화…';

  @override
  String get libTagAiTplGenerating => '생성 중…';

  @override
  String get libTagAiTplGenAndMerge => '생성 및 병합';

  @override
  String get libSrcPasswordSavedKeep => '비밀번호 (저장됨, 비워두면 유지)';

  @override
  String get libSrcPasswordKeepOrig => '비밀번호 (비워두면 기존 유지)';

  @override
  String get libSrcPasswordKeep => '비밀번호 (비워두면 유지)';

  @override
  String get libSrcPasswordOptional => '비밀번호 (선택)';

  @override
  String get libSrcNeedHost => '먼저 호스트 / IP 주소를 입력하세요';

  @override
  String get libSrcFetchingShares => '공유 폴더 목록을 가져오는 중…';

  @override
  String get libSrcNoSharesFound =>
      '연결되었으나 표시되는 공유 폴더가 없습니다. 직접 입력하거나 권한을 확인하세요';

  @override
  String libSrcSharesFound(String count) {
    return '공유 폴더 $count개 발견, 선택해 주세요';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count개 공유)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return '선택된 공유: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '공유 $count개 선택됨: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return '공유 목록 조회 실패: $error';
  }

  @override
  String get libSrcFetchingExports => 'NFS 내보내기 목록 조회 중…';

  @override
  String get libSrcNoExportsFound =>
      '연결되었으나 내보내기 경로가 없습니다. 직접 입력하세요 (예: /volume1/video)';

  @override
  String libSrcExportsFound(String count) {
    return '내보내기 경로 $count개 발견, 선택해 주세요';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'NFS 내보내기 경로 선택 ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return '선택된 경로: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return '내보내기 목록 조회 실패: $error';
  }

  @override
  String get libSrcNeedHostAndExport => '먼저 호스트 주소와 내보내기 경로를 입력하세요';

  @override
  String get libSrcNeedExportPath => '내보내기 경로를 입력하거나 선택하세요';

  @override
  String get libSrcTestingNfs => 'NFS 연결 테스트 중…';

  @override
  String get libSrcTestNfsOk => '연결 성공, NFS 경로 접근 가능';

  @override
  String libSrcTestFailed(String error) {
    return '연결 실패: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => '먼저 WebDAV 주소를 입력하세요';

  @override
  String get libSrcTestingWebDav => 'WebDAV 연결 테스트 중…';

  @override
  String get libSrcDefaultWebDavName => 'WebDAV 드라이브';

  @override
  String get libSrcTestWebDavOk => '연결 성공, WebDAV 폴더 접근 가능';

  @override
  String get libSrcCloudGuideTitle => '클라우드 드라이브 WebDAV 마운트 안내';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. PC, NAS 또는 라우터에 OpenList(AList) 또는 CloudDrive2를 설치하고 클라우드 계정에 로그인합니다.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. WebDAV 서비스를 켭니다 (OpenList는 서버 대역폭 절약을 위해 「302 리다이렉트」 권장).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. 이 창으로 돌아와 http://LAN_IP:포트/dav 와 WebDAV 계정을 입력하고 「연결 테스트」 후 저장하세요.';

  @override
  String get libSrcCloudGuideNote =>
      '참고: 공식 API가 제한된 클라우드의 경우 WebDAV 마운트가 가장 안정적입니다.';

  @override
  String get libSrcNeedHostAndShare => '먼저 호스트 주소와 공유 폴더를 입력하세요';

  @override
  String get libSrcTestingConn => '연결 테스트 중…';

  @override
  String get libSrcTestSmbOk => '연결 성공, 공유 폴더 접근 가능';

  @override
  String get libSrcWebDemoDir => 'Web 데모 폴더';

  @override
  String get libSrcPickLocalDirTitle => '로컬 영상 폴더 선택';

  @override
  String get libSrcDefaultLocalFolder => '로컬 폴더';

  @override
  String get libSrcDefaultLocalDirName => '로컬 디렉터리';

  @override
  String get libSrcDefaultFeedName => '네트워크 구독 소스';

  @override
  String get libSrcNeedNfsExport => 'NFS 내보내기 경로를 입력하거나 선택하세요';

  @override
  String get libSrcNeedSmbShare => '공유 폴더를 입력하거나 선택하세요';

  @override
  String get libSrcEditLocalTitle => '로컬 폴더 편집';

  @override
  String get libSrcEditNetworkTitle => '네트워크 리소스 편집';

  @override
  String get libAddLocalDir => '로컬 폴더 추가';

  @override
  String get libAddNetworkResource => '네트워크 리소스 추가';

  @override
  String get libSrcAddTitle => '데이터 소스 추가';

  @override
  String get libSrcLocalFolderSeg => '로컬 폴더';

  @override
  String get libSrcProtocolLabel => '프로토콜';

  @override
  String get libSrcProtoWebDav => 'WebDAV (클라우드 마운트 포함)';

  @override
  String get libSrcProtoFeed => 'M3U / JSON 구독';

  @override
  String get libSrcDisplayNameLabel => '표시 이름 (선택)';

  @override
  String get libSrcWebDavUrlLabel => 'WebDAV 주소';

  @override
  String get libSrcUserOptionalLabel => '사용자 이름 (선택)';

  @override
  String get libSrcCloudHintTitle => '클라우드 드라이브 영상을 보시나요?';

  @override
  String get libSrcCloudGuideBtn => '마운트 안내';

  @override
  String get libSrcCloudHintSub =>
      'OpenList / AList / CloudDrive2로 WebDAV 마운트 후 위 주소를 입력하세요 (302 직결 재생 지원).';

  @override
  String get libSrcOpenListName => 'OpenList 드라이브';

  @override
  String get libSrcCloudDrive2Name => 'CloudDrive2 드라이브';

  @override
  String get libSrcHostRequiredLabel => '호스트 / IP 주소 *';

  @override
  String get libSrcPortLabel => '포트';

  @override
  String get libSrcExportPathRequiredLabel => '내보내기 경로 *';

  @override
  String get libSrcNfsExportHelper =>
      'NAS에서 비특권 포트(insecure) 허용 필요. 삭제 시 rw 권한 필요';

  @override
  String get libSrcBrowseBtn => '찾아보기';

  @override
  String get libSrcSubdirOptionalLabel => '하위 폴더 (선택)';

  @override
  String get libSrcFeedUrlLabel => '구독 URL';

  @override
  String get libSrcFeedFormatLabel => '구독 형식';

  @override
  String get libSrcFeedFormatAuto => '자동 감지 (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'M3U / M3U8 목록';

  @override
  String get libSrcFeedFormatJson => '표준 JSON / CMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (선택)';

  @override
  String get libSrcAllLocalVideosChip => '기기 전체 영상';

  @override
  String get libSrcLocalLibraryShort => '기기 라이브러리';

  @override
  String get libSrcDirPathLabel => '폴더 경로';

  @override
  String get libSrcPickBtn => '선택';

  @override
  String get libSrcSmbUserLabel => '사용자 이름 (익명은 비움)';

  @override
  String get libSrcShareRequiredLabel => '공유 폴더 *';

  @override
  String get libSrcShareHint => 'movies 또는 우측에서 다중 선택';

  @override
  String get libSrcShareHelper => '「찾아보기」로 여러 공유 선택 가능 (/ 제외)';

  @override
  String get libSrcMultiShareRootHelper => '다중 공유 모드에서는 각 공유의 루트를 스캔합니다';

  @override
  String get libSrcDomainOptionalLabel => '작업 그룹 / 도메인 (선택)';

  @override
  String get libSrcTestConnBtn => '연결 테스트';

  @override
  String get libSrcSaveAndScanBtn => '저장 및 스캔';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return '공유 폴더 선택 ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '선택됨 $selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return '확인 ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Web 데모 라이브러리';

  @override
  String libOfflineSourcesSuffix(String count) {
    return '(네트워크 소스 $count개 오프라인)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '영상 $count개 AI 인식/스크래핑 완료';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return '인식/스크래핑 실패: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '네트워크 영상 $count개 로컬 캐시 완료';
  }

  @override
  String libBatchCacheFailed(String error) {
    return '캐시 실패: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '로컬 캐시 $count개 삭제됨';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '영상 $count개 복원됨';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return '정리함에서 영상 $count개 복원됨';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '$restored개 복원됨, $failed개 실패. 원래 경로와 파일명을 확인하세요';
  }

  @override
  String get libRestoreCancelled => '복원이 취소되었습니다';

  @override
  String libRestoreFailed(String error) {
    return '복원 실패: $error';
  }

  @override
  String get libBatchDeletePermTitle => '영구 삭제 확인';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return '선택한 영상 $count개(총 $size)를 영구 삭제할까요? 되돌릴 수 없습니다.';
  }

  @override
  String get libPermDeleteBtn => '영구 삭제';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '영상 $count개를 영구 삭제했습니다';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '정리함으로 이동: 영상 $count개';
  }

  @override
  String get libCleanupCancelled => '정리가 취소되었습니다';

  @override
  String get libDeleteSourceTitle => '데이터 소스 삭제';

  @override
  String libDeleteSourceBody(String name) {
    return '데이터 소스 「$name」을(를) 제거할까요?\n라이브러리 색인만 삭제되며 기기나 NAS의 원본 파일은 삭제되지 않습니다.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return '데이터 소스 「$name」 제거됨';
  }

  @override
  String get libSourceEditConfig => '설정 편집';

  @override
  String get libSourceRescan => '다시 스캔';

  @override
  String get libSourceSpeedTest => '속도 측정';

  @override
  String get libScanCancelledNote => '(중단됨, 스캔된 항목 유지)';

  @override
  String get libScanLimitNote => '(단일 스캔 한도 도달, 하위 폴더 지정 권장)';

  @override
  String libScanSkippedNote(String count) {
    return ', 오류 폴더 $count개 건너뜀';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', 만료 기록 $count개 정리';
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
    return '스캔 완료: 「$name」에서 $count편 발견$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return '스캔 완료: 「$name」에서 $count편 발견, 만료 기록 $removed개 정리';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return '스캔 완료: 「$name」에서 $count편 발견';
  }

  @override
  String libScanFailed(String error) {
    return '스캔 실패: $error';
  }

  @override
  String get libAllFilesAccessTitle => '「모든 파일 접근 권한」 허용';

  @override
  String get libAllFilesAccessBody =>
      '폴더를 숨기려면 최초 1회 「모든 파일 접근 권한」이 필요합니다. 이후 원클릭으로 숨김/복원이 가능합니다.';

  @override
  String get libAllFilesAccessGrantBtn => '허용하러 가기';

  @override
  String get libAllFilesAccessDeniedSnack => '권한이 거부되어 폴더 숨김을 취소했습니다';

  @override
  String get libMigrateLegacyTitle => '구버전 개인 영상을 이전할까요?';

  @override
  String get libMigrateLegacyBody =>
      '이전하면 라이브러리와 피드에서 바로 재생 가능하며, 별도 인증 없이 기존 앱 잠금만 적용됩니다.';

  @override
  String libMigrateLegacyDone(String count) {
    return '개인 영상 $count개를 비공개 다운로드로 이전했습니다';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return '이전 미완료: $error';
  }

  @override
  String get libContinueBtn => '계속';

  @override
  String get libLockHideShort => '잠금 숨김';

  @override
  String get libIosMoveProDesc => '사진 앱 영상을 앱 비공개 폴더로 이동합니다.';

  @override
  String get libIosFilesAppName => '「파일」 앱';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return '영상 $count개를 $dest(으)로 복원할까요?';
  }

  @override
  String libIosLockTitle(String count) {
    return '영상 $count개를 잠금 숨김할까요?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return '복원 후 영상이 $dest에 표시됩니다.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return '복원 후 영상이 $dest에 표시되며 사진 앱에 새 항목이 생성됩니다.';
  }

  @override
  String libIosLockBody(String size) {
    return '약 $size의 영상을 가져온 뒤 검증이 완료되면 원본 삭제 확인 창이 표시됩니다. iCloud와 동기화 기기에도 영향을 줍니다. 앱 삭제 시 개인 영상이 삭제되니 백업해 두세요.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return '$dest(으)로 복원됨';
  }

  @override
  String get libIosMovedPrivateSnack => '비공개 앨범으로 이동됨 (AIxPlayer 전용)';

  @override
  String libIosMoveFailedSnack(String error) {
    return '작업이 완료되지 않았습니다. 새로고침 후 확인하세요: $error';
  }

  @override
  String get libIosLockFolderTitle => '폴더 전체를 잠금 숨김할까요?';

  @override
  String get libIosLockFolderBody =>
      '폴더 안의 모든 파일이 「파일」 앱에서 AIxPlayer로 이동됩니다. 앱 삭제 시 함께 삭제되니 백업하세요.';

  @override
  String get libToggleFolderVisFailed => '폴더 표시 설정 전환 실패';

  @override
  String libFolderHiddenSnack(String name) {
    return '「$name」 잠금 숨김됨 (AIxPlayer 전용)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '「$name」 숨김 해제됨 (갤러리 재스캔 요청 완료)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return '새로고침 완료: 새 로컬 영상 $count편 발견';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return '로컬 라이브러리가 최신 상태입니다 (총 $count편)';
  }

  @override
  String get libNetRefreshFailed => '네트워크 새로고침 실패. 연결 상태를 확인하세요';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count개 소스 실패';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return '네트워크 새로고침 완료 (총 $count편$removed$failed)';
  }

  @override
  String get libCleanupProName => '중복 탐지 및 용량 정리 도우미';

  @override
  String get libCleanupProDesc =>
      '미시청 대용량 분석 및 중복 지문 정리는 Pro 전용입니다. 일반 삭제와 정리함은 무료입니다.';

  @override
  String libCleanupFailed(String error) {
    return '정리 실패: $error';
  }

  @override
  String get libIosUnknownLocalSource => '로컬 영상 소스를 확인할 수 없습니다';

  @override
  String libIosDeletedCount(String count) {
    return '영상 $count개를 삭제했습니다';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '$count개 삭제됨, $failed개 실패 (기록 유지됨)';
  }

  @override
  String get libLocalTrashEmpty => '로컬 정리함이 비어 있습니다';

  @override
  String get libEmptyLocalTrashTitle => '로컬 정리함을 비울까요?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return '필터에 보이지 않는 항목을 포함한 모든 로컬 정리함 영상($count개, $size)을 삭제합니다. 앱 내 파일은 복구할 수 없으며, 사진 앱 삭제를 취소하면 전체 비우기가 중단됩니다.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return '필터에 보이지 않는 항목을 포함한 모든 로컬 정리함 영상($count개, $size)을 삭제합니다. 앱 내 파일은 복구할 수 없습니다.';
  }

  @override
  String get libConfirmEmptyBtn => '비우기 확인';

  @override
  String get libEmptyTrashCancelled => '비우기가 취소되어 모든 영상이 유지되었습니다';

  @override
  String libEmptyTrashFailed(String error) {
    return '비우기 미완료: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash 비우기 완료 ($count개 파일 삭제)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return '복원됨: $title';
  }

  @override
  String get libAiSearchProName => 'AI 자연어 시맨틱 검색';

  @override
  String get libAiSearchProDesc =>
      '전체 라이브러리 AI 시맨틱 검색과 재정렬은 Pro 전용입니다. 제목 검색 및 분류/태그 필터는 무료입니다.';

  @override
  String libViewSwitchedSnack(String mode) {
    return '보기 전환: $mode';
  }

  @override
  String get libPickBrowseModeTitle => '영상 보기 레이아웃 선택';

  @override
  String get libSortNewestShort => '최신순';

  @override
  String get libSortOldestShort => '오래된순';

  @override
  String get libSortNameAscShort => '이름 A-Z';

  @override
  String get libSortNameDescShort => '이름 Z-A';

  @override
  String get libSortSizeDescShort => '큰 용량순';

  @override
  String get libSortSizeAscShort => '작은 용량순';

  @override
  String get libSortDurationDescShort => '긴 영상순';

  @override
  String get libSortDurationAscShort => '짧은 영상순';

  @override
  String get libSortLastPlayed => '최근 시청';

  @override
  String get libSortPlayCountDescShort => '조회 많은순';

  @override
  String get libSortPlayCountAscShort => '조회 적은순';

  @override
  String get libSortColdLargeShort => '미시청 대용량';

  @override
  String get libEmptyTrashIos => '정리함이 비어 있습니다';

  @override
  String get libEmptyTrashSwipe => '정리함(.swipe_trash)이 비어 있습니다';

  @override
  String get libEmptyUnwatched => '미시청 영상이 없습니다';

  @override
  String get libEmptyDisliked => '관심 없음으로 표시한 영상이 없습니다';

  @override
  String get libEmptyCached => '캐시된 네트워크 영상이 없습니다';

  @override
  String libEmptySizeFilter(String range) {
    return '선택한 크기 범위($range)에 맞는 영상이 없습니다';
  }

  @override
  String get libEmptyTagFilter => '선택한 분류/태그에 맞는 영상이 없습니다';

  @override
  String get libEmptyNetwork => '네트워크 영상이 없습니다 (SMB / NFS / WebDAV 지원)';

  @override
  String get libEmptyLocal => '로컬 영상이 없습니다. 우측 상단에서 스캔하거나 폴더를 추가하세요';

  @override
  String get libTagFilterSheetTitle => '분류 및 태그 필터';

  @override
  String get libManageCatsBtn => '분류 관리';

  @override
  String get libSearchCatOrTagHint => '분류 또는 태그 검색…';

  @override
  String get libCatGroupSelected => '그룹 선택됨';

  @override
  String get libFilterWholeCat => '그룹 전체 필터';

  @override
  String get libCatTagFilterChip => '분류/태그';

  @override
  String libCatTagFilterChipCount(String count) {
    return '분류/태그($count)';
  }

  @override
  String get libSortNewestOpt => '최신 업데이트 (내림차순)';

  @override
  String get libSortOldestOpt => '오래된 업데이트 (오름차순)';

  @override
  String get libSortSizeDescOpt => '크기 큰 순';

  @override
  String get libSortSizeAscOpt => '크기 작은 순';

  @override
  String get libSortNameAscOpt => '이름 A-Z';

  @override
  String get libSortNameDescOpt => '이름 Z-A';

  @override
  String get libSortDurationDescOpt => '길이 긴 순';

  @override
  String get libSortDurationAscOpt => '길이 짧은 순';

  @override
  String get libSortPlayCountDescOpt => '가장 많이 본 순';

  @override
  String get libSortPlayCountAscOpt => '적게 본 순';

  @override
  String get libSortColdLargeOpt => '미시청 대용량 우선';

  @override
  String get libCloseSortMenu => '정렬 메뉴 닫기';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first (네트워크 소스 $count개 오프라인)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\n로컬 캐시 기록을 표시하며, 캐시된 영상은 계속 재생됩니다.';
  }

  @override
  String get libCheckingSourcesBtn => '확인 중';

  @override
  String get libSortModeTooltip => '정렬 방식';

  @override
  String get libClearFiltersBtn => '필터 초기화';

  @override
  String get libRestoreToPhotosBtn => '사진 앱으로 복원';

  @override
  String get libRestoreBtn => '복원';

  @override
  String get libBatchClearCacheBtn => '캐시 삭제';

  @override
  String get libBatchCacheSelectedBtn => '선택 캐시';

  @override
  String get libBatchAiEnrichBtn => 'AI 태그';

  @override
  String get libIosMovingBanner => '영상 이전 및 검증 중입니다. 앱을 화면에 유지해 주세요';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (탭: 전환 · 길게: 레이아웃 선택)';
  }

  @override
  String get libSearchVideosHint => '영상 검색…';

  @override
  String get libClearSearchTooltip => '검색어 지우기';

  @override
  String get libMoreActionsTooltip => '더보기';

  @override
  String libScanAllLocalDone(String count) {
    return '기기 라이브러리 스캔 완료: 영상 $count편 발견';
  }

  @override
  String get libMigrateLegacyMenu => '구버전 개인 영상 이전';

  @override
  String get libScanAllLocalMenu => '기기 전체 영상 스캔';

  @override
  String get libCacheTasksMenu => '캐시 작업 및 진행률';

  @override
  String get libManageSourceTooltip => '데이터 소스 관리';

  @override
  String get libFilterUnwatched => '미시청';

  @override
  String get libFilterCached => '캐시됨';

  @override
  String get libEmptyLocalTrashTooltip => '로컬 정리함 비우기';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'WebDAV 스캔 중: 폴더 $dirs개 · 영상 $videos편 · 동시 $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return '$protocol 스캔 중: 폴더 $dirs개 · 영상 $videos편$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · 건너뜀 $count';
  }

  @override
  String get libStopBtn => '중지';

  @override
  String get libAddNetworkSourceBtn => '네트워크 소스 추가';

  @override
  String get libCurrentFolderEmpty => '현재 폴더에 영상이 없습니다';

  @override
  String get libBackToRootBtn => '루트 폴더로';

  @override
  String get libFolderLockProName => '폴더 잠금 숨김';

  @override
  String get libFolderLockProDesc =>
      '잠금 시 해당 폴더 영상은 AIxPlayer에서만 표시되며 갤러리에서 숨겨집니다. Pro 활성화 후 사용 가능합니다.';

  @override
  String libSpeedTestTitle(String name) {
    return '속도 측정 · $name';
  }

  @override
  String get libSpeedTestRunning => '연결 지연 시간 및 실제 읽기 속도 측정 중…';

  @override
  String libSpeedTestLatency(String ms) {
    return '연결 지연: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return '읽기 속도: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return '샘플: $mb MB / $sec초';
  }

  @override
  String get libSpeedTestNoVideos => '영상이 없어 처리량 측정을 건너뛰었습니다';

  @override
  String get libSpeedTestNoSample => '유효한 속도 데이터를 측정하지 못했습니다';

  @override
  String libSpeedTestQuality(String quality) {
    return '재생 평가: $quality';
  }

  @override
  String get libSpeedTestFailed => '속도 측정 실패';

  @override
  String get libSpeedTestRetestBtn => '다시 측정';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count회';
  }

  @override
  String libListPlaysCount(String count) {
    return '재생 $count회';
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
