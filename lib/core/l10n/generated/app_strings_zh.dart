// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppStringsZh extends AppStrings {
  AppStringsZh([String locale = 'zh']) : super(locale);

  @override
  String get tabFeed => '刷片';

  @override
  String get tabLibrary => '资源库';

  @override
  String get tabLocalLibrary => '本地库';

  @override
  String get tabNetworkLibrary => '网络库';

  @override
  String get tabBrowser => '浏览器';

  @override
  String get tabSettings => '设置';

  @override
  String get settingsTitle => '设置';

  @override
  String get sectionAppearanceLanguage => '外观与语言';

  @override
  String get themeTitle => '界面主题';

  @override
  String get languageTitle => '应用语言';

  @override
  String get followSystem => '跟随系统（优先）';

  @override
  String get followSystemShort => '跟随系统';

  @override
  String get followSystemSubtitle => '自动匹配设备系统语言，优先精校前 20 大全球常用语言';

  @override
  String get searchLanguageHint => '搜索国家或语言名称…';

  @override
  String get languagePickerTitle => '选择语言（前 20 大语言精校）';

  @override
  String get themeIosDark => 'iOS 深色';

  @override
  String get themeIosLight => 'iOS 浅色';

  @override
  String get themeObsidian => '星云紫曜';

  @override
  String get themeAurora => '极光青曜';

  @override
  String get themeSakura => '柔雾绯樱';

  @override
  String get themeCatppuccin => 'Catppuccin 摩卡';

  @override
  String get themeTokyoNight => '东京夜色';

  @override
  String get themeNordFrost => '北欧冰霜';

  @override
  String get themeRosePineDawn => '玫瑰松晨曦';

  @override
  String get themeEverforest => '常青森林';

  @override
  String get sectionPlaybackStorage => '删除策略与缓存';

  @override
  String get deleteMoveToTrashTitle => '移入 .swipe_trash（推荐防误删）';

  @override
  String get deleteMoveToTrashSubtitle => '清理后可前往回收站恢复或统一清空';

  @override
  String get deletePermanentTitle => '二次确认后彻底删除';

  @override
  String get deletePermanentSubtitle => '直接从本地存储或 NAS 物理删除，不可恢复';

  @override
  String get thumbnailCacheTitle => '封面缩略图缓存';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return '.nomedia 隔离 · 上限 $cap · 已占用 $size MB';
  }

  @override
  String get clearCacheButton => '清理';

  @override
  String get cacheClearedSnack => '已清空封面缩略图缓存';

  @override
  String get sectionPrivacy => '隐私与安全保护';

  @override
  String get privacyCurtainTitle => '切后台模糊遮罩并暂停';

  @override
  String get privacyCurtainSubtitle => '离开应用瞬间模糊屏幕，防止旁人窥屏';

  @override
  String get secureScreenTitle => '防截屏与隐藏后台预览';

  @override
  String get secureScreenSubtitle => 'Android 多任务卡片不显示当前画面';

  @override
  String get appLockTitle => '应用隐私锁（PIN 码）';

  @override
  String get appLockSubtitle => '冷启动或返回前台时要求解锁';

  @override
  String get biometricTitle => '允许指纹 / 面容生物识别';

  @override
  String get sectionAiEngine => 'AI 识片与模型配置';

  @override
  String get aiSubtitle => '支持具备图片识别能力的多模态视觉模型（本地部署或在线 API），用于自动生成简介、标签与语义搜片。';

  @override
  String get saveAndTestConnection => '保存并测试连接';

  @override
  String get testingConnection => '测试中…';

  @override
  String get favorite => '收藏';

  @override
  String get favorited => '已收藏';

  @override
  String get notInterested => '不感兴趣';

  @override
  String get undoNotInterested => '取消不感兴趣';

  @override
  String get markedNotInterestedSnack => '已标记不感兴趣';

  @override
  String get undoAction => '撤销';

  @override
  String get manageTags => '管理标签';

  @override
  String get tagInputHint => '输入标签（可用逗号分隔）…';

  @override
  String get addTagButton => '添加';

  @override
  String get saveButton => '保存';

  @override
  String get existingTagsTitle => '已有标签';

  @override
  String get enterFullscreen => '全屏观看';

  @override
  String get exitFullscreen => '退出全屏';

  @override
  String get exitClearScreen => '退出清屏';

  @override
  String get audioOnlyHeader => '听视频模式 · 后台持续播放';

  @override
  String get switchToVideo => '切回画面';

  @override
  String get emptyFeedTitle => '还没有可刷的视频';

  @override
  String get emptyFeedSubtitle => '前往「资源库」添加本地文件夹或局域网 NAS (SMB) 共享，即可流畅刷片。';

  @override
  String get scanLocalNow => '一键加载本机视频';

  @override
  String get goToLibrary => '前往资源库';

  @override
  String get viewsUnit => '次';

  @override
  String get libraryTitle => '资源库';

  @override
  String get localLibraryTitle => '本地库';

  @override
  String get networkLibraryTitle => '网络库';

  @override
  String get allSources => '全部源';

  @override
  String get filterAll => '全部';

  @override
  String get filterFavorites => '收藏';

  @override
  String get filterDisliked => '不感兴趣';

  @override
  String get filterTrash => '回收站';

  @override
  String get searchLibraryHint => '搜索片名或标签…';

  @override
  String get tagMatchAny => '满足任一';

  @override
  String get tagMatchAll => '同时满足';

  @override
  String get clearTagFilter => '清除标签筛选';

  @override
  String get batchSelect => '批量选择';

  @override
  String get exitBatchSelect => '退出多选';

  @override
  String get selectAll => '全选';

  @override
  String get deselectAll => '取消全选';

  @override
  String get restoreInterested => '恢复推荐';

  @override
  String get deleteSelected => '删除所选';

  @override
  String get autoPlayNext => '自动播放';

  @override
  String get autoPlayNextHint => '播完自动切换到下一个视频';

  @override
  String get cleanupToTrash => '清理 / 移至回收站';

  @override
  String get tagFilterLabel => '标签';

  @override
  String get commonCancel => '取消';

  @override
  String get commonConfirm => '确定';

  @override
  String get commonSave => '保存';

  @override
  String get commonCopy => '复制';

  @override
  String get commonClose => '关闭';

  @override
  String get commonDelete => '删除';

  @override
  String get commonEdit => '编辑';

  @override
  String get commonAdd => '添加';

  @override
  String get commonRetry => '重试';

  @override
  String get commonDone => '完成';

  @override
  String get commonReset => '重置';

  @override
  String get commonClear => '清空';

  @override
  String get commonBack => '返回';

  @override
  String get commonGotIt => '知道了';

  @override
  String get commonUnknown => '未知';

  @override
  String get commonEnabled => '已开启';

  @override
  String get commonDisabled => '已关闭';

  @override
  String get commonLoading => '加载中…';

  @override
  String get commonRefresh => '刷新';

  @override
  String get commonSearch => '搜索';

  @override
  String get commonMore => '更多';

  @override
  String get commonOk => '好';

  @override
  String get commonYes => '是';

  @override
  String get commonNo => '否';

  @override
  String get commonNever => '永不';

  @override
  String commonSeconds(String count) {
    return '$count 秒';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro 会员';

  @override
  String get proHeroSubtitle => '离线激活 · 免登录账号 · 免费版基础功能永久可用';

  @override
  String proActivatedStatus(String tier, String id) {
    return '当前已激活：$tier（编号 $id）';
  }

  @override
  String get proPromoBanner => '得益于 AI 时代把研发成本打低，两档亲民定价：1 年 ¥4.9 · 永久 ¥9.9';

  @override
  String get proBenefitsTitle => 'Pro 专属权益';

  @override
  String get proBenefitVaultTitle => '隐私文件夹锁定隐藏';

  @override
  String get proBenefitVaultSub => '写入 .nomedia 仅在 AIxPlayer 内可见，不出现在手机系统相册';

  @override
  String get proBenefitAiTitle => 'AI 智能整理与搜片套件';

  @override
  String get proBenefitAiSub => '关键帧识片自动打标、自然语言语义搜片、智能推荐流与 AI 分类模板';

  @override
  String get proBenefitThemesTitle => '10 套精选主题与个性外观';

  @override
  String get proBenefitThemesSub =>
      '基础开放 4 套（iOS 深色 / 浅色 / 极光青曜 / 星云紫曜），Pro 再解锁 6 套精选主题与自定义收藏图标';

  @override
  String get proBenefitDownloadsTitle => '流媒体无限高速下载';

  @override
  String get proBenefitDownloadsSub => '解除免费版每日 3 次下载限制，畅享多线程并发与断点续传';

  @override
  String get proBenefitStatsTitle => '深度报告与硬盘瘦身';

  @override
  String get proBenefitStatsSub => '重复视频指纹查重、冷门大文件清理及日/周/月/年观影统计报告';

  @override
  String get proBenefitPriorityTitle => '优先需求通道与抢先内测';

  @override
  String get proBenefitPrioritySub => '合理共性需求优先排期评估，新版本功能第一时间体验';

  @override
  String get proPromoSectionTitle => '两档亲民定价';

  @override
  String get proPromoSectionSub => '按需选择，付款后自动发放离线激活码（AIX-...），无需注册登录';

  @override
  String get proPromoTag => '推荐';

  @override
  String get proPromoPermanentNote => '真·永久买断 · 无到期日 · 后续功能持续更新';

  @override
  String get proPromoOriginalPrice => '原价 ¥24.9';

  @override
  String get proHowToBuyTitle => '如何获取激活码';

  @override
  String get proHowToBuyStepsZh =>
      '1. 点击下方按钮前往官方授权商城\n2. 选择档位付款，自动获取专属离线激活码（AIX-...）\n3. 返回 App 粘贴激活码，秒解锁全部 Pro';

  @override
  String proOfficialQqGroup(String group) {
    return '官方 QQ 群：$group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return '已复制 QQ 群号：$group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return '已复制 QQ 群号 $group，去 QQ 搜索加群联系群主吧';
  }

  @override
  String get proCopyQqBuyBtn => '复制 QQ 群号联系群主购买';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Tap below to open the official GitHub repository in your browser\n2. Open an Issue to contact the author and request a Pro license key (AIX-...)\n3. Paste your key back in the app to unlock all Pro features offline';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub：$url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return '已复制 GitHub 地址：$url';
  }

  @override
  String get proCopyGithubBtn => '复制 GitHub 地址联系作者获取';

  @override
  String get proEnterExistingKeyBtn => '我已有激活码，立即激活';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature（Pro 功能）';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '「$feature」为 Pro 专属功能。基础播放、手动标签、本地 .nfo 解析、4 套免费主题与每日 3 次嗅探下载均保持免费使用。';
  }

  @override
  String get proFeatureDialogPromo =>
      '亲民两档可选（离线激活，到期后基础功能仍永久免费）：\n· 1 年会员 ¥4.9\n· 永久会员 ¥9.9（主推）';

  @override
  String proFeatureDialogContactZh(String group) {
    return '官方 QQ 群（售后 · 交流 · 反馈问题 · 定制需求）：\n$group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Contact on GitHub to obtain a license key:\n$url';
  }

  @override
  String get proEnterCodeBtn => '输入激活码';

  @override
  String get proBuyCodeBtn => '购买激活码';

  @override
  String get proActivateDialogTitle => '激活 AIxPlayer Pro';

  @override
  String get proActivateDesc => '粘贴以 AIX- 开头的离线激活码，无需联网即可验证解锁全部 Pro 功能。';

  @override
  String get proActivateEmptyErr => '请输入激活码（以 AIX- 开头）';

  @override
  String get proActivateInvalidErr => '激活码无效、已过期或格式不正确，请核对后重试';

  @override
  String proActivatedSnack(String tier, String id) {
    return '已激活 $tier（编号 $id）';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return '还没有激活码？1 年 ¥4.9 / 永久 ¥9.9，点下方前往官方授权商城自动发卡；售后与需求定制可加 QQ 群 $group。';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'No license key yet? Contact the author via GitHub ($url) to request a lifetime Pro activation key.';
  }

  @override
  String get proActivateBuyRowBtn => '购买激活码 · 查看 Pro 权益与价格';

  @override
  String get proClearLicenseBtn => '清除授权';

  @override
  String get proActivateNowBtn => '立即激活';

  @override
  String get proTierFounder50 => '首发创世会员';

  @override
  String get proTierEarly100 => '创世早鸟会员';

  @override
  String get proTierEarly300 => '早鸟永久会员';

  @override
  String get proTierEarly500 => '抢先永久会员';

  @override
  String get proTierDefault => 'Pro 永久会员';

  @override
  String get speedQualityLatencyOnly => '仅完成延迟测试';

  @override
  String get speedQualityUltra => '极速（畅播 4K 原盘）';

  @override
  String get speedQualitySmooth => '流畅（轻松 1080p / 4K）';

  @override
  String get speedQualityGood => '良好（流畅 1080p）';

  @override
  String get speedQualitySlow => '偏慢（高码率可能卡顿）';

  @override
  String get cacheStrategyInstant => '立即缓存';

  @override
  String get cacheStrategyBalanced => '智能均衡';

  @override
  String get cacheStrategyDeepWatch => '深度观看后缓存（默认）';

  @override
  String get cacheStrategyDisabled => '仅流式不缓存';

  @override
  String get cacheStrategyInstantDesc => '起播即后台缓存整片，适合高速 Wi-Fi 下反复刷片';

  @override
  String get cacheStrategyBalancedDesc => '观看 ≥ 5 秒或进度 ≥ 30% 时缓存，避免误划浪费空间';

  @override
  String get cacheStrategyDeepWatchDesc => '观看 ≥ 15 秒或进度 ≥ 60% 时缓存，更省存储空间';

  @override
  String get cacheStrategyDisabledDesc => '仅实时流式播放，不占用本地视频缓存空间';

  @override
  String get cacheRetention1Day => '1 天';

  @override
  String get cacheRetention3Days => '3 天';

  @override
  String get cacheRetention7Days => '7 天（默认）';

  @override
  String get cacheRetention30Days => '30 天';

  @override
  String get cacheRetentionForever => '永久保留';

  @override
  String get cacheMaxSize2GbDefault => '2 GB（默认）';

  @override
  String get cacheTriggerAuto => '自动缓存';

  @override
  String get cacheTriggerManual => '手动缓存';

  @override
  String get cachePausedDownload => '已暂停下载';

  @override
  String get cacheCanceledDownload => '已取消下载';

  @override
  String get aiModeStrict => '严格限定已有';

  @override
  String get aiModePreferExisting => '优先已有 + 少量补充';

  @override
  String get aiModeFree => '自由生成';

  @override
  String get aiModeStrictDesc => '仅从已勾选分类的预设标签中归类，绝不自造新标签；无匹配时不强行打标。';

  @override
  String get aiModePreferExistingDesc => '优先匹配已有分类与标签，仅在明显缺失时补充 1~2 个新标签。';

  @override
  String get aiModeFreeDesc => '完全由 AI 根据画面和标题自由总结生成标签。';

  @override
  String get portraitAutoClear1s => '1 秒';

  @override
  String get portraitAutoClear3s => '3 秒（默认）';

  @override
  String get portraitAutoClear5s => '5 秒';

  @override
  String get portraitAutoClear10s => '10 秒';

  @override
  String get portraitAutoClearNever => '永不隐藏';

  @override
  String get favIconHeart => '柔和爱心';

  @override
  String get favIconStar => '圆润星标';

  @override
  String get favIconBookmark => '书签丝带';

  @override
  String get favIconDiamond => '璀璨菱钻';

  @override
  String get favIconSparkle => '星芒闪烁';

  @override
  String get favIconCustom => '自定义图标';

  @override
  String get favIconHidden => '隐藏图标';

  @override
  String get edgeSpeedTiered => '分档竖条（推荐）';

  @override
  String get edgeSpeedCapsule => '苹果粗胶囊条';

  @override
  String get edgeSpeedTieredDesc =>
      '清晰显示 2x / 1.5x / 1.25x / 1x / 0.75x 五档，盲操最直观';

  @override
  String get edgeSpeedCapsuleDesc => '半透明窄胶囊填充条，更少遮挡画面，调完 1 秒自动消失';

  @override
  String get edgeActionVariableSpeed => '多档倍速条';

  @override
  String get edgeActionFixed2xLock => '固定 2 倍速（下滑锁定）';

  @override
  String get edgeActionMenu => '打开播放菜单';

  @override
  String get edgeActionDeleteSlide => '删除当前视频（下滑确认）';

  @override
  String get edgeActionFixed2xLockShort => '固定 2 倍速';

  @override
  String get edgeActionMenuShort => '播放菜单';

  @override
  String get edgeActionDeleteSlideShort => '下滑删除';

  @override
  String get edgeActionVariableSpeedDesc => '长按弹出 5 档竖向倍速条，上下滑选档，松手即生效';

  @override
  String get edgeActionFixed2xLockDesc => '长按临时 2x，滑到底部小锁松手锁定；原地松手恢复原速';

  @override
  String get edgeActionMenuDesc => '不区分边缘，统一打开播放选项菜单';

  @override
  String get edgeActionDeleteSlideDesc => '长按在拇指旁浮现删除气泡，轻滑进入松手删除；滑开或原地松手取消';

  @override
  String get videoFitContain => '适应画面';

  @override
  String get videoFitCover => '铺满全屏';

  @override
  String get videoFitFill => '拉伸铺满';

  @override
  String get libBrowseFolder => '文件夹层级';

  @override
  String get libBrowseGrid2 => '双列海报网格';

  @override
  String get libBrowseGrid3 => '三列紧凑网格';

  @override
  String get libBrowseList => '详细列表';

  @override
  String get feedSourceAll => '全部视频';

  @override
  String get feedSourceLocalOnly => '仅本地库';

  @override
  String get feedSourceNetworkOnly => '仅网络库';

  @override
  String get feedSourceCustom => '自定义数据源';

  @override
  String get feedSourceAllDesc => '混合刷取本地库与网络库的全部视频';

  @override
  String get feedSourceLocalOnlyDesc => '仅刷取本机与本地目录中的视频';

  @override
  String get feedSourceNetworkOnlyDesc => '仅刷取 SMB / WebDAV / 网络订阅源中的视频';

  @override
  String get feedSourceCustomDesc => '仅刷取已勾选的具体数据源';

  @override
  String get netThumbAlways => '始终自动抽取';

  @override
  String get netThumbCachedOnly => '按需抽取（推荐）';

  @override
  String get netThumbDisabled => '关闭网络封面';

  @override
  String get netThumbAlwaysDesc => '浏览网络库时自动抽取可见视频封面，播放时也会自动补抽';

  @override
  String get netThumbCachedOnlyDesc =>
      '浏览时不后台拉流，已缓存/已下载或播放满 3 秒自动保存封面，省流量且不卡播放';

  @override
  String get netThumbDisabledDesc => '不自动抽取或保存网络视频封面，仅显示海报占位图';

  @override
  String get thumbCacheCap1GbDefault => '1 GB（默认）';

  @override
  String get iosDestAsk => '每次下载时询问';

  @override
  String get iosDestAskDesc => '每次下载前选择保存位置';

  @override
  String get iosDestPhotos => '系统相册';

  @override
  String get iosDestPhotosDesc => '保存后可在 iPhone「照片」App 中直接查看';

  @override
  String get iosDestFiles => '文件 App · AIxPlayer';

  @override
  String get iosDestFilesDesc => '仅保存在应用沙盒目录，不自动添加到系统相册';

  @override
  String get iosDestPrivate => '仅 AIxPlayer 可见';

  @override
  String get iosDestPrivateDesc => '保存在应用私有目录，卸载应用将删除视频';

  @override
  String get iosDestDialogTitle => '选择下载保存位置';

  @override
  String get iosDestRemember => '记住我的选择';

  @override
  String get dupReasonFingerprint => '大小与头尾指纹完全一致';

  @override
  String get dupReasonNameSize => '文件大小与名称完全一致';

  @override
  String get dupReasonSimilarTitle => '标准化片名相同（可能为不同清晰度或副本）';

  @override
  String get updateErrRateLimited => '访问 GitHub 过于频繁，请稍后重试';

  @override
  String updateErrHttp(String code) {
    return '检查失败（HTTP $code）';
  }

  @override
  String get updateErrNoVersion => '未读取到远端版本号';

  @override
  String get updateErrTimeout => '连接超时，当前网络可能无法访问 GitHub';

  @override
  String get updateErrParse => '版本信息解析失败';

  @override
  String get updateErrNetwork => '网络异常，当前可能无法访问 GitHub';

  @override
  String get updateUnknownVersion => '未知版本';

  @override
  String get updateDlUnsupported => '当前平台不支持应用内下载安装 APK';

  @override
  String get updateDlUnsupportedWeb => 'Web 平台不支持应用内下载安装 APK';

  @override
  String updateDlFailedHttp(String code) {
    return '下载失败（HTTP $code）';
  }

  @override
  String get updateDlEmptyFile => '下载文件为空';

  @override
  String get updateDlCanceled => '已取消下载';

  @override
  String get privacyBiometricReason => '请验证指纹或面容以解锁 AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer 已锁定';

  @override
  String get privacyLockSubtitle => '请输入 PIN 码或使用生物识别解锁';

  @override
  String get privacyPinHint => '输入 PIN 码';

  @override
  String get privacyPinWrong => 'PIN 码错误，请重试';

  @override
  String get privacyUnlockBtn => '解锁';

  @override
  String get privacyBiometricBtn => '生物识别解锁';

  @override
  String get privacyVaultUnavailableWeb => 'Web 预览模式不支持隐藏文件夹';

  @override
  String get defaultLocalSourceName => '本机媒体库（默认）';

  @override
  String get defaultBrowserDownloadTag => '浏览器下载';

  @override
  String get folderHideInvalidPath => '无效的文件夹路径';

  @override
  String get folderHideWebUnsupported => 'Web 预览模式不支持操作本机系统相册可见性';

  @override
  String get folderHideSimulated => '已标记为隐藏（非移动平台模拟成功）';

  @override
  String get folderUnhideDone => '已取消隐藏';

  @override
  String get folderHideCleared => '已清理隐藏状态';

  @override
  String get folderHideNoNativeResult => '原生通道未返回结果';

  @override
  String get folderHideIosHint =>
      'iOS 暂不支持通过 .nomedia 隐藏系统相册，请在「设置」开启应用隐私锁 (Face ID)';

  @override
  String get folderHideRecorded => '已记录隐藏目录';

  @override
  String get folderUnhideRecorded => '已取消隐藏目录';

  @override
  String get folderHideFailed => '无法修改文件夹隐藏状态';

  @override
  String llmTestConnected(String code) {
    return '连接成功 (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return '服务返回异常状态码: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return '连接失败: $error';
  }

  @override
  String get errNetworkOpenStream => '无法打开网络视频流';

  @override
  String get errNetworkEmptyStream => '空视频流';

  @override
  String errSmbConnectFailed(String detail) {
    return 'SMB 连接失败：$detail';
  }

  @override
  String get errSmbAuthFailed => 'SMB 认证失败，请检查用户名和密码';

  @override
  String get errSmbShareNotFound => '未找到指定的 SMB 共享目录';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'WebDAV 连接失败：$detail';
  }

  @override
  String get errWebdavAuthFailed => 'WebDAV 认证失败，请检查账号密码或令牌';

  @override
  String get errWebdavNotFound => 'WebDAV 路径不存在（HTTP 404）';

  @override
  String errNfsConnectFailed(String detail) {
    return 'NFS 连接失败：$detail';
  }

  @override
  String get errNfsMountFailed => 'NFS 挂载失败，请检查导出路径与权限';

  @override
  String get errSourceTimeout => '连接超时，请检查网络或服务器地址';

  @override
  String errGenericFailed(String detail) {
    return '操作失败：$detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing 搜索';

  @override
  String get brwSiteBilibili => '哔哩哔哩';

  @override
  String get brwBookmarkRemoved => '已取消书签收藏';

  @override
  String get brwBookmarkAdded => '已添加到书签';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return '已添加到「$folder」分组';
  }

  @override
  String get brwSniffedTag => '浏览器嗅探';

  @override
  String get brwSniffedSourceName => '浏览器嗅探资源';

  @override
  String get brwSavedToNetworkLib => '已保存到「资源库 → 网络库」';

  @override
  String get brwDailyLimitTitle => '今日下载次数已用完';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return '免费版每日可下载 $limit 次（今日已用 $usedToday/$limit 次），明日 0:00 自动重置。嗅探在线播放与收藏到网络库不受次数限制，升级 Pro 即可解锁无限次下载。';
  }

  @override
  String get brwViewProBenefits => '查看 Pro 权益';

  @override
  String brwDownloadStartedTo(String target) {
    return '开始下载到 $target…';
  }

  @override
  String get brwViewProgress => '查看进度';

  @override
  String brwDownloadedTo(String target) {
    return '已下载到 $target';
  }

  @override
  String get brwPlayNow => '立即播放';

  @override
  String brwDownloadInterrupted(String error) {
    return '下载中断（可前往任务页断点续传）：$error';
  }

  @override
  String get brwExportBookmarksDialogTitle => '导出 Chrome 通用书签文件';

  @override
  String get brwBookmarksExported => '书签已导出（可直接导入 Chrome/Edge）';

  @override
  String get brwBookmarksCopiedHtml => '已复制 Chrome 书签 HTML 到剪贴板';

  @override
  String get brwImportBookmarksDialogTitle => '导入 Chrome / Edge 书签 HTML 文件';

  @override
  String get brwImportNoValidBookmarks => '未在文件中解析到有效书签';

  @override
  String brwBookmarksImportedCount(String count) {
    return '成功导入 $count 条新书签';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return '书签收藏 ($count)';
  }

  @override
  String get brwImportBtn => '导入';

  @override
  String get brwExportChromeBtn => '导出 Chrome';

  @override
  String brwAllCount(String count) {
    return '全部 ($count)';
  }

  @override
  String get brwUngrouped => '未分组';

  @override
  String get brwBookmarksEmpty => '暂无书签，浏览网页时点击地址栏星标即可收藏';

  @override
  String get brwBookmarkFolderEmpty => '当前分组暂无书签';

  @override
  String get brwMoveFolderTooltip => '移动分组';

  @override
  String brwHistorySheetTitle(String count) {
    return '浏览历史 ($count)';
  }

  @override
  String get brwClearAll => '一键清空';

  @override
  String get brwHistoryEmpty => '暂无浏览历史';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Eruda 执行失败: $error';
  }

  @override
  String get brwOpenPageFirstForScript => '请先打开一个网页再运行脚本';

  @override
  String brwScriptRanOnPage(String name) {
    return '已在当前页运行「$name」';
  }

  @override
  String get brwHome => '主页';

  @override
  String get brwHomeSearchHint => '搜索或输入网址';

  @override
  String get brwGoTooltip => '前往';

  @override
  String get brwFrequentSites => '常用站点';

  @override
  String get brwMyBookmarks => '我的书签';

  @override
  String get brwManageExport => '管理 / 导出';

  @override
  String get brwNavBack => '后退';

  @override
  String get brwNavForward => '前进';

  @override
  String get brwStopLoading => '停止加载';

  @override
  String get brwMenuTooltip => '浏览器菜单';

  @override
  String get brwMenuBookmarks => '书签';

  @override
  String get brwMenuHistory => '历史记录';

  @override
  String get brwMenuDownloads => '下载任务';

  @override
  String get brwMenuUserscripts => 'Via 脚本';

  @override
  String get brwAdblockOn => '去广告: 开';

  @override
  String get brwAdblockOff => '去广告: 关';

  @override
  String get brwAddBookmark => '添加书签';

  @override
  String get brwReloadPage => '刷新页面';

  @override
  String get brwBackToHome => '回到主页';

  @override
  String get brwAddressBarHint => '输入网址或搜索关键词';

  @override
  String get brwUnbookmarkTooltip => '取消收藏';

  @override
  String get brwBookmarkTooltip => '收藏书签';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return '正在下载 ($count)：$title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return '正在下载 ($count)：$title · $size';
  }

  @override
  String get brwView => '查看';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return '页面加载失败：$desc ($type)';
  }

  @override
  String get brwReturnHome => '返回主页';

  @override
  String brwFoundVideosCount(String count) {
    return '发现 $count 个视频';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '嗅探到 $count 个视频';
  }

  @override
  String get brwProbingDurationSize => '探测时长与大小…';

  @override
  String get brwNoSniffedVideos => '暂未嗅探到可下载的视频资源';

  @override
  String get brwRenameFileTooltip => '修改文件名';

  @override
  String get brwProbing => '探测中…';

  @override
  String brwVariantHighest(String label) {
    return '$label (最高清)';
  }

  @override
  String get brwPlay => '播放';

  @override
  String get brwDownload => '下载';

  @override
  String get brwCustomFileNameTitle => '自定义文件名';

  @override
  String get brwDownloadFileNameLabel => '下载文件名（不含扩展名）';

  @override
  String get brwSelectedFileEmpty => '所选文件内容为空';

  @override
  String brwScriptImported(String name) {
    return '已导入脚本：$name';
  }

  @override
  String brwImportFailed(String error) {
    return '导入失败：$error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Via / 用户脚本管理 ($count)';
  }

  @override
  String get brwErudaTitle => '页面调试器（Eruda）';

  @override
  String get brwErudaSubtitle => 'CDN 按需加载（0 体积增量），开启后显示悬浮调试球';

  @override
  String get brwRun => '运行';

  @override
  String get brwPasteUserscriptLabel => '粘贴 JS 用户脚本（支持 // ==UserScript==）';

  @override
  String get brwImportFile => '导入文件';

  @override
  String get brwAddScript => '添加脚本';

  @override
  String brwConsoleLogsTitle(String count) {
    return '控制台日志 ($count)';
  }

  @override
  String get brwConsoleLogsEmpty => '暂无日志（网页 console 输出和脚本报错会显示在这里）';

  @override
  String get brwEditScriptTitle => '编辑脚本';

  @override
  String get brwScriptNameLabel => '脚本名称';

  @override
  String get brwScriptMatchesLabel => '匹配规则（逗号分隔，如 *://*/*）';

  @override
  String get brwScriptCodeLabel => 'JS 代码';

  @override
  String get brwNameLabel => '名称';

  @override
  String get brwFolderInputLabel => '分组（留空为未分组，或输入新分组名）';

  @override
  String get brwMoveBookmarkFolderTitle => '移动书签分组';

  @override
  String get brwFolderNameInputLabel => '分组名称（留空为未分组）';

  @override
  String get brwOpenWindowTitle => '打开窗口';

  @override
  String get brwCloseWindowTooltip => '关闭窗口';

  @override
  String get feedModeSequential => '顺序播放';

  @override
  String get feedModeListLoop => '列表循环';

  @override
  String get feedModeSingleLoop => '单片循环';

  @override
  String get feedModeShuffleNoRepeat => '无重复随机';

  @override
  String get feedModeSmartRecommend => '智能推荐';

  @override
  String get feedModeUnwatchedRecommend => '未看推荐';

  @override
  String get feedDefaultLocalSourceName => '本机媒体库 (默认)';

  @override
  String get feedAiNotConfiguredTitle => '尚未配置 AI';

  @override
  String get feedAiNotConfiguredContent => '尚未配置 AI，请先前往设置配置';

  @override
  String get feedAiGoToSettingsBtn => '去配置';

  @override
  String get feedIntroTitle => '刷片小提示';

  @override
  String get feedIntroContent =>
      '· 长按屏幕可随时设置「刷片内容来源」（支持精确到本地或 NAS 文件夹）、倍速、视频详情、亮度与 200% 音量增益。\n· 按住加速并下滑至底部锁区可锁定/解锁倍速。';

  @override
  String get feedIntroDontShowAgain => '不再提示';

  @override
  String get feedIntroConfirm => '确认';

  @override
  String get feedLocalCacheDeleted => '已删除本地缓存';

  @override
  String get feedLocalCacheStarted => '已开始后台缓存到本地';

  @override
  String get feedAlreadyDownloadedPermanent => '该视频已永久下载到本地';

  @override
  String get feedPromotingCacheToDownload => '正在将本地缓存转存为永久下载…';

  @override
  String feedPromotedToDestination(String dest) {
    return '已转存到 $dest';
  }

  @override
  String get feedPromoteFailedRetry => '转存失败，请重试';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return '已开始永久下载到 $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return '已为您定位至 $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'AI 智能推荐流';

  @override
  String get feedProSmartRecommendDesc =>
      'AI 智能推荐流将在 Pro 版本中开放。当前顺序、列表循环、单片循环与无重复随机播放均免费可用。';

  @override
  String get feedProAiEnrichTitle => 'AI 识片与自动打标';

  @override
  String get feedProAiEnrichDesc =>
      '多模态 AI 关键帧识片与自动打标将在 Pro 版本中开放。手动标签与本地 .nfo 解析均保持免费使用。';

  @override
  String get feedCastSystemHint => '请在系统设置中打开“无线投屏 / 屏幕镜像”进行投屏';

  @override
  String get feedAiEnriching => '正在识别并生成标签…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source完成：已生成 $count 个标签';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return '识片/刮削失败：$error';
  }

  @override
  String get feedDeletePermanentTitle => '确认彻底物理删除？';

  @override
  String feedDeletePermanentContent(String title) {
    return '将永久删除“$title”，SMB 远程删除不会进入回收站，操作不可恢复。';
  }

  @override
  String get feedDeletePermanentConfirmBtn => '彻底删除';

  @override
  String feedDeleteMissingCleaned(String title) {
    return '文件已不存在，已清理残留记录：$title';
  }

  @override
  String get feedDeleteMissingOrNoPerm => '删除失败：文件不存在或没有权限';

  @override
  String feedDeletePermanentDone(String title) {
    return '已彻底删除：$title';
  }

  @override
  String feedDeleteFailed(String error) {
    return '删除失败：$error';
  }

  @override
  String get feedTrashCanceled => '已取消清理，视频未被移动';

  @override
  String feedTrashFailed(String error) {
    return '清理失败：$error';
  }

  @override
  String feedMovedToTrash(String title) {
    return '已移入回收站：$title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return '撤销失败：$error';
  }

  @override
  String get feedUnfavoritedToast => '已取消收藏';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return '网络较慢 · 建议约 $speed，可长按缓存';
  }

  @override
  String get feedNetworkSlowGeneric => '网络较慢 · 建议切换稳定网络或长按缓存';

  @override
  String get feedVideoLoadFailed => '视频加载失败';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return '视频加载失败：$error';
  }

  @override
  String get feedNetworkPlayFailed => '当前无法播放网络视频，请检查网络或确认服务器在线后再试';

  @override
  String get feedReloadVideo => '重新加载';

  @override
  String get feedUnlockScreenTooltip => '解锁屏幕';

  @override
  String get feedLockScreenTooltip => '锁定屏幕';

  @override
  String get feedSpeedLabel => '倍速';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'AI 推荐 · $reason';
  }

  @override
  String get feedNoPlayableVideo => '暂无可播放视频';

  @override
  String get feedSourceSummaryAll => '全部视频（本地 + 网络）';

  @override
  String get feedSourceSummaryCustomEmpty => '自定义（未勾选）';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return '自定义（$sources 源 · $folders 文件夹）';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return '自定义（已选 $count 源）';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return '自定义：$names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return '自定义：$names 等 $count 源';
  }

  @override
  String get feedSourceListSeparator => '、';

  @override
  String get feedFolderRootName => '（根目录）';

  @override
  String get feedSourceSheetTitle => '刷片内容来源';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return '选择数据源与文件夹（$selected/$total）';
  }

  @override
  String get feedSourceDeselectAll => '全不选';

  @override
  String get feedSourceNoConfigured => '暂无已配置的数据源，请先前往「资源库」扫描本机或添加网络源。';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · 全部文件夹';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · 已限定 $count 个文件夹';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => '收起文件夹';

  @override
  String get feedSourceExpandFoldersTooltip => '按树状目录多选文件夹';

  @override
  String get feedSourceCollapseAll => '全部收起';

  @override
  String get feedSourceExpandAll => '全部展开';

  @override
  String get feedSourceRestoreAllFolders => '恢复全部文件夹';

  @override
  String get feedOptFavoriteTapToCancel => '点击取消';

  @override
  String get feedOptNotFavorited => '未收藏';

  @override
  String get feedOptAiEnrichTitle => 'AI 识片 / 刮削打标';

  @override
  String get feedOptCachedDeleteTitle => '已缓存到本地 · 删除缓存';

  @override
  String get feedOptCacheToLocalTitle => '缓存到本地';

  @override
  String get feedOptCachedBadge => '已缓存';

  @override
  String get feedOptTempCleanableBadge => '临时可清理';

  @override
  String get feedOptDownloadedTitle => '已永久下载到相册';

  @override
  String get feedOptDownloadingTitle => '正在永久下载到相册…';

  @override
  String get feedOptPromoteCacheTitle => '将缓存转存为永久下载';

  @override
  String get feedOptDownloadPermanentTitle => '下载到相册（永久保存）';

  @override
  String get feedOptDownloadedBadge => '已下载';

  @override
  String get feedOptDownloadingBadge => '下载中';

  @override
  String get feedOptQuickPromoteBadge => '秒转存';

  @override
  String get feedOptExemptCleanBadge => '不受清理';

  @override
  String get feedOptVideoDetailsTitle => '视频详情';

  @override
  String get feedOptVideoDetailsTrailing => '编码 / 分辨率 / 码率';

  @override
  String get feedOptBrightnessTitle => '提高亮度';

  @override
  String get feedOptResetDefault => '恢复默认';

  @override
  String get feedOptVolumeTitle => '提高音量';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent%（增益）';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return '$percent% 增益';
  }

  @override
  String get feedOptVideoFitTitle => '画面比例';

  @override
  String get feedOptVideoZoomTitle => '画面缩放';

  @override
  String get feedOptPlaybackOrderTitle => '播放顺序';

  @override
  String get feedOptCastTitle => '投屏';

  @override
  String get feedOptCastTrailing => '无线投屏设置';

  @override
  String get feedOptAudioOnlyTitle => '听视频';

  @override
  String get feedOptAudioOnlyOnTrailing => '已开启 (点击关闭)';

  @override
  String get feedOptAudioOnlyOffTrailing => '省电熄屏/后台听音';

  @override
  String get feedOptClearScreenTitle => '清屏播放';

  @override
  String get feedOptRotateScreenTitle => '旋转屏幕';

  @override
  String get feedOptClearScreenOffTrailing => '隐藏按钮与文字';

  @override
  String get feedDetailsSourceLocal => '本地媒体库';

  @override
  String get feedDetailsSourceSmb => 'SMB 局域网共享';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV 远程库';

  @override
  String get feedDetailsSourceNfs => 'NFS 局域网共享';

  @override
  String get feedDetailsSourceRemoteFeed => '网络订阅 / 嗅探流';

  @override
  String get feedDetailsSourceScript => '扩展源';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return '视频 $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return '音频 $rate';
  }

  @override
  String get feedDetailsFieldTitle => '标题';

  @override
  String get feedDetailsFieldContainer => '封装格式';

  @override
  String get feedDetailsFieldVideoCodec => '视频编码';

  @override
  String get feedDetailsFieldAudioCodec => '音频编码';

  @override
  String get feedDetailsFieldResolution => '分辨率';

  @override
  String get feedDetailsFieldFps => '帧率';

  @override
  String get feedDetailsFieldBitrate => '码率';

  @override
  String get feedDetailsFieldDuration => '时长';

  @override
  String get feedDetailsFieldSize => '文件大小';

  @override
  String get feedDetailsFieldSource => '来源';

  @override
  String get feedDetailsFieldPath => '路径 / 地址';

  @override
  String get feedSpeedPickerTitle => '播放倍速';

  @override
  String get feedSpeedNormal1x => '1.0x 正常';

  @override
  String get feedZoomRestoredToast => '恢复画面';

  @override
  String feedZoomPercentToast(String pct) {
    return '画面 $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => '已恢复 1 倍速';

  @override
  String get feedSpeedLocked2xToast => '已锁定 2 倍速';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return '已切换为 $speed';
  }

  @override
  String get feedZoomResetButton => '还原';

  @override
  String get feedDeleteReleaseConfirm => '松手删除';

  @override
  String get feedDeleteSlideInHint => '滑入删除';

  @override
  String get feedSpeedReleaseRestore1x => '松手恢复 1 倍速';

  @override
  String get feedSpeedReleaseLock2x => '松手锁定 2 倍速';

  @override
  String get feedSpeedSlideDownLock2x => '下滑至此处锁定 2 倍速';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return '上下滑选档 · 松手生效 $speed';
  }

  @override
  String get setFavIconTitle => '收藏图标样式';

  @override
  String get setFavIconBuiltinSection => '内置柔和图标';

  @override
  String get setFavIconCustomSection => '自定义导入图标';

  @override
  String get setFavIconCustomFeatureName => '自定义收藏图标';

  @override
  String get setFavIconCustomProDesc =>
      '导入本地图片作为收藏图标将在 Pro 版本中开放。内置多种精致图标样式均可免费使用。';

  @override
  String get setFavIconWebUnsupported => 'Web 预览暂不支持本地图片导入';

  @override
  String get setFavIconPickerTitle => '选择自定义收藏图标';

  @override
  String get setFavIconImportedSnack => '已导入并应用自定义收藏图标';

  @override
  String get setFavIconImportRowTitle => '从相册导入图标（PNG / JPG）';

  @override
  String get setFavIconImportSelectedSub => '已导入自定义图标，点击可重新选择';

  @override
  String get setFavIconImportEmptySub => '推荐使用透明背景 PNG 图标';

  @override
  String get setFavIconClearRestore => '清除自定义图标并恢复默认';

  @override
  String get setFavIconDisplayModeSection => '显示模式';

  @override
  String get setFavIconHiddenSub => '不在播放界面显示收藏图标，长按菜单显示收藏状态，竖屏双击切换并弹出文字提示';

  @override
  String get setGestureTitle => '手势设置';

  @override
  String get setGesturePortraitSection => '竖屏刷片模式';

  @override
  String get setGestureLandscapeSection => '全屏横屏模式';

  @override
  String get setGestureVerticalSection => '垂直滑动调节（左 1/4 · 右 1/4）';

  @override
  String get setGestureLeftBrightnessTitle => '左边垂直滑动调节亮度';

  @override
  String get setGestureLeftBrightnessSub => '屏幕左侧 1/4 上下滑调节亮度（5%~100%）';

  @override
  String get setGestureRightVolumeTitle => '右边垂直滑动调节音量';

  @override
  String get setGestureRightVolumeSub => '屏幕右侧 1/4 上下滑调节音量（0%~200%）';

  @override
  String get setGestureEdgeSection => '长按侧边功能（经典模式 · 左 1/4 / 右 1/4）';

  @override
  String get setGestureLeftEdgeTitle => '左侧边缘长按';

  @override
  String get setGestureLeftEdgeSheetTitle => '左侧边缘长按功能';

  @override
  String get setGestureRightEdgeTitle => '右侧边缘长按';

  @override
  String get setGestureRightEdgeSheetTitle => '右侧边缘长按功能';

  @override
  String get setGestureQuickBothVariable => '两侧多档倍速';

  @override
  String get setGestureQuickBothFixed2x => '两侧固定 2x';

  @override
  String get setGestureSpeedBarSection => '长按侧边倍速条样式';

  @override
  String get setGestureClassicTitle => '经典刷片手势';

  @override
  String get setGestureClassicSub => '单击暂停/播放 · 双击收藏 · 长按打开播放菜单';

  @override
  String get setGestureDouyinTitle => '抖音精选模式';

  @override
  String get setGestureDouyinSub => '单击显隐进度条与标题 · 双击暂停/播放 · 长按倍速播放';

  @override
  String get setVideoFitTitle => '画面比例与铺满';

  @override
  String get setVideoFitLandscapeSection => '全屏横屏模式（默认推荐：铺满全屏）';

  @override
  String get setVideoFitPortraitSection => '竖屏刷片模式（默认推荐：适应画面）';

  @override
  String get setVideoFitContainTitle => '适应画面（原始比例）';

  @override
  String get setVideoFitContainSub => '完整保留画面内容，比例不匹配时可能留黑边';

  @override
  String get setVideoFitCoverTitle => '铺满全屏（等比裁剪）';

  @override
  String get setVideoFitCoverSub => '等比放大填满屏幕消除黑边，边缘会轻微裁剪';

  @override
  String get setVideoFitFillTitle => '拉伸铺满（强制填满）';

  @override
  String get setVideoFitFillSub => '画面无裁剪铺满屏幕，比例不同时可能轻微变形';

  @override
  String get setNetFeedTitle => '网络订阅与 WebDAV 设置';

  @override
  String get setNetFeedSavedSnack => '网络订阅与 WebDAV 设置已保存';

  @override
  String get setNetFeedIntro =>
      '为 M3U/JSON 订阅源与远程流媒体配置全局默认请求头与刷新策略。单个源可独立覆盖这些参数。';

  @override
  String get setNetFeedUaLabel => '默认 User-Agent（可选）';

  @override
  String get setNetFeedRefererLabel => '默认 Referer（防盗链，可选）';

  @override
  String get setNetFeedRefreshTitle => '订阅自动刷新周期';

  @override
  String setNetFeedRefreshSub(String hours) {
    return '每 $hours 小时检查更新';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours 小时';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days 天';
  }

  @override
  String get setNetCacheTitle => '网络缓存设置';

  @override
  String get setNetCacheThumbClearedSnack => '已清空视频封面缓存';

  @override
  String get setNetCacheClearedSnack => '已清空网络视频缓存';

  @override
  String get setNetCacheStrategySheetTitle => '网络视频缓存策略';

  @override
  String get setNetCacheThumbPolicySheetTitle => '网络视频封面抽取策略';

  @override
  String get setNetCacheRetentionSheetTitle => '网络缓存保留时间';

  @override
  String get setNetCacheThumbCapSheetTitle => '封面缓存上限';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack => '已更新预览图子目录，重新扫描网络库后生效';

  @override
  String get setNetCacheMaxSizeSheetTitle => '网络缓存容量上限';

  @override
  String get setNetCacheIosLocTitle => 'iOS 下载保存位置';

  @override
  String get setNetCacheStorageSection => '存储占用与清理';

  @override
  String get setNetCacheUsageTitle => '网络视频缓存占用';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return '已占用 $size（$count 个视频）· 上限 $cap';
  }

  @override
  String get setNetCacheTasksTitle => '缓存任务与进度';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count 个进行中';
  }

  @override
  String get setNetCacheTasksViewList => '查看列表';

  @override
  String get setNetCachePolicySection => '自动缓存策略与保留规则';

  @override
  String get setNetCacheStrategyTitle => '缓存触发策略';

  @override
  String get setNetCacheRetentionTitle => '缓存保留时间';

  @override
  String get setNetCacheMaxSizeTitle => '缓存容量上限';

  @override
  String get setNetCacheThumbPolicyTitle => '网络视频封面抽取';

  @override
  String get setNetCacheSidecarTitle => '优先读取 NAS 现成预览图';

  @override
  String get setNetCacheSidecarSub => '扫描时自动匹配同目录及预览子目录的同名图片，未命中时按上方策略处理';

  @override
  String get setNetCacheRemoteFolderTitle => '预览图子目录名';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return '当前已占 $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      '多个目录名用逗号分隔。扫描视频目录时，会优先匹配同目录及这些子目录中的同名 JPG/PNG/WebP 预览图。';

  @override
  String get setNetCacheRestoreDefault => '恢复默认';

  @override
  String get setPlaybackTitle => '播放与显示设置';

  @override
  String get setPlaybackImmersiveSection => '沉浸式全屏观看';

  @override
  String get setPlaybackImmersiveTitle => '沉浸式全屏观看（隐藏状态栏）';

  @override
  String get setPlaybackImmersiveSub =>
      '刷片、资源库与浏览器播放视频时自动隐藏顶部状态栏（时间、电量等），从顶部边缘下滑可临时查看';

  @override
  String get setPlaybackAutoClearSection => '竖屏自动清屏（经典刷片模式）';

  @override
  String get setPlaybackAutoClearDesc =>
      '经典模式下播放视频无操作达到设定时长后自动隐藏浮层与底部栏，轻点屏幕可唤醒。';

  @override
  String get setPlaybackAutoClearCustomChip => '定时自动隐藏';

  @override
  String get setPlaybackAutoClearDelayLabel => '自动清屏延时';

  @override
  String get setPlaybackAutoClearDelayHint => '例如：3';

  @override
  String get setPlaybackSecondsSuffix => '秒';

  @override
  String get setPlaybackAutoClearDelayHelper => '范围 1 ~ 600 秒（默认 3 秒）';

  @override
  String get setPlaybackHideBottomBarTitle => '刷片时隐藏底部导航栏';

  @override
  String get setPlaybackHideBottomBarSub => '进入刷片页即隐藏底部 4 个 Tab，切视频不闪动';

  @override
  String get setPlaybackBottomBarWakeLabel => '底栏唤起方式';

  @override
  String get setPlaybackWakeBackOnly => '仅返回键唤起';

  @override
  String get setPlaybackWakeTapOrBack => '轻点屏幕 / 返回键';

  @override
  String get setPlaybackWakeBackOnlyDesc => '轻点暂停/播放不弹出底栏，仅按返回键时显示底部 4 个 Tab。';

  @override
  String get setPlaybackWakeTapOrBackDesc => '轻点暂停/唤出控件或按返回键时显示底部 4 个 Tab。';

  @override
  String get setPlaybackAutoResumeSection => '自动续播（记住上次进度）';

  @override
  String get setPlaybackAutoResumeTitle => '开启自动续播';

  @override
  String get setPlaybackAutoResumeSub => '再次打开视频时自动跳到上次播放进度';

  @override
  String get setPlaybackResumeMinLabel => '触发续播的最小时长';

  @override
  String get setPlaybackMinutesSuffix => '分钟';

  @override
  String get setPlaybackResumeMinHelper => '填 0 表示不限时长（默认 ≥ 3 分钟，避免短视频误跳）';

  @override
  String get setPlaybackResumeToastTitle => '续播时右侧轻提示';

  @override
  String get setPlaybackResumeToastSub => '跳转后在右下角显示简短的「已为您定位至 XX:XX」提示';

  @override
  String get setPlaybackResumeSafeRule =>
      '安全规则：仅在上次已播 ≥ 10 秒，且剩余 ≥ 15 秒（进度 < 95%）时触发续播。';

  @override
  String get setPlaybackInfoSection => '画面信息提示';

  @override
  String get setPlaybackResBadgeTitle => '开播分辨率提示';

  @override
  String get setPlaybackResBadgeSub =>
      '视频开播或切换时，在顶部显示分辨率（如 1920 x 1080），3 秒后自动消失';

  @override
  String get setPlaybackZoomResetTitle => '显示缩放还原按钮';

  @override
  String get setPlaybackZoomResetSub => '双指放大画面后显示「还原」按钮；关闭后仍可通过双指轻点还原';

  @override
  String get setPlaybackVisualSection => '画面与图标';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return '竖屏 $portrait · 全屏 $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack => '已复制下载链接，请在浏览器中打开';

  @override
  String setUpdateAvailableTitle(String tag) {
    return '发现新版本 $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return '当前版本：$version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes => '新版本已发布，直接覆盖安装即可保留现有媒体库、标签与书签数据。';

  @override
  String get setUpdateIgnoreBtn => '忽略此版本';

  @override
  String get setUpdateLaterBtn => '稍后';

  @override
  String get setUpdateNowBtn => '立即更新';

  @override
  String get setUpdateCheckFailedTitle => '检查更新失败';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\n你可以稍后重试，或直接打开国内下载页（蒲公英）/ GitHub Releases 下载安装包，也可以在 QQ 群文件获取。';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub 下载';

  @override
  String get setUpdateMirrorDlBtn => '国内下载页';

  @override
  String get setUpdateInAppBrowserDlBtn => '应用内浏览器更新';

  @override
  String get setUpdateExtBrowserDlBtn => '应用外浏览器更新';

  @override
  String get setUpdateMirrorLinkLabel => '国内快速下载：';

  @override
  String get setUpdateInstallLaunchFailed => '未能自动拉起系统安装器，请改用浏览器下载安装。';

  @override
  String get setUpdateDownloadingPct => '下载中…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return '正在下载 $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => '需要安装权限';

  @override
  String get setUpdateDlFailedTitle => '更新下载失败';

  @override
  String get setUpdateNeedsPermBody =>
      '安装包已下载完成。\n\n请在系统设置中开启「允许 AIxPlayer 安装未知应用」，返回后点击「重试安装」即可直接覆盖升级。';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\n你也可以改用浏览器打开下载页。';
  }

  @override
  String get setUpdateNetworkErrorFallback => '网络异常';

  @override
  String get setUpdateRetryInstallBtn => '重试安装';

  @override
  String get setStatsTitle => '观影偏好与统计报告';

  @override
  String get setStatsPeriodDay => '日';

  @override
  String get setStatsPeriodWeek => '周';

  @override
  String get setStatsPeriodMonth => '月';

  @override
  String get setStatsPeriodYear => '年';

  @override
  String get setStatsPeriodCustom => '自定义';

  @override
  String get setStatsWindowAll => '全部历史累计';

  @override
  String setStatsWindowYear(String year) {
    return '$year 年';
  }

  @override
  String get setStatsWindowCustom => '自定义时间段';

  @override
  String get setStatsAdvFilterTitle => '高级时间筛选';

  @override
  String get setStatsQuickRanges => '快捷时间段';

  @override
  String get setStatsYesterday => '昨天';

  @override
  String get setStatsLast7Days => '近 7 天';

  @override
  String get setStatsLast30Days => '近 30 天';

  @override
  String get setStatsLastMonth => '上个月';

  @override
  String get setStatsLastYear => '去年';

  @override
  String get setStatsDatePickerHelp => '选择任意几天 / 几周 / 几个月';

  @override
  String get setStatsCustomRangeBtn => '自定义日期范围（可跨日 / 周 / 月）';

  @override
  String get setStatsDurZeroMin => '0 分钟';

  @override
  String setStatsDurMin(String mins) {
    return '$mins 分钟';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours 小时';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours 小时 $mins 分';
  }

  @override
  String get setStatsAdvFilterTooltip => '高级筛选（自定义日期范围）';

  @override
  String get setStatsPeriodHint => '按影片最近观看时间归入对应周期 · 点击日期可高级筛选';

  @override
  String get setStatsHeroAllLabel => '估算累计观影时长';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return '$period内估算观影时长';
  }

  @override
  String get setStatsMetricPlays => '累计播放';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count 次';
  }

  @override
  String get setStatsMetricCompletion => '平均完播';

  @override
  String get setStatsMetricFavRatio => '收藏占比';

  @override
  String get setStatsRankTitle => '影片播放排行（点击直接播放）';

  @override
  String get setStatsRankRewatched => '最常重温';

  @override
  String get setStatsRankLongest => '耗时最长';

  @override
  String get setStatsRankRecent => '近期观看';

  @override
  String get setStatsRankEmptyAll => '暂无观影记录，去刷几条视频后再来看看吧';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return '$period内暂无观影记录';
  }

  @override
  String get setStatsRankPlayerTitle => '观影排行';

  @override
  String get setStatsLibraryTitle => '片库构成与容量';

  @override
  String get setStatsNetworkLibLabel => '网络库 (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count 部 · $size';
  }

  @override
  String get setStatsCatRankTitle => '偏好分类排行';

  @override
  String get setStatsCatRankSub => '综合播放次数、完播率与收藏权重计算';

  @override
  String get setStatsCatRankEmpty => '暂无足够观影与分类数据';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% 匹配';
  }

  @override
  String get setStatsTagRankTitle => '高频偏好标签 Top 8';

  @override
  String get setStatsTagRankEmpty => '暂无标签观影记录';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count 部)';
  }

  @override
  String get setStatsUngrouped => '未分组';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '播放 $plays 次 · 耗时 $watch · 完播 $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack => 'PIN 码保存失败，请检查系统安全存储权限';

  @override
  String get setPinSavedSnack => '已加密保存 PIN 码并开启应用锁';

  @override
  String get setLlmTestingStatus => '正在测试接口连通性...';

  @override
  String setUpdateUpToDateSnack(String version) {
    return '已是最新版本（$version）';
  }

  @override
  String get setUpdateNetworkRetryFallback => '网络异常，请稍后重试';

  @override
  String get setLangSectionTop20 => '常用语言（前 20 · 精校）';

  @override
  String get setLangSectionExtended => '更多语言（扩展支持）';

  @override
  String get setGestureShortClassic => '经典刷片';

  @override
  String get setGestureShortDouyin => '抖音精选';

  @override
  String get setStartupTabTitle => '默认启动页面';

  @override
  String setStartupTabSub(String tab) {
    return '下次启动 App 时默认打开：$tab';
  }

  @override
  String get setFeedSourceAllSummary => '全部视频（本地 + 网络）';

  @override
  String get setFeedSourceCustomEmpty => '自定义（未勾选）';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return '自定义（$sources 源 · $folders 文件夹）';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return '自定义（已选 $sources 源）';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return '自定义：$names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return '自定义：$names 等 $count 源';
  }

  @override
  String get setAiHelpTitle => '支持的协议与模型说明';

  @override
  String get setAiHelpS1Title => '1. 接口协议';

  @override
  String get setAiHelpS1Body =>
      '使用标准 OpenAI 兼容 Chat Completions 协议：\n• 测试连通性：GET <Base URL>/models\n• 识片/搜片/推荐：POST <Base URL>/chat/completions\n• 认证方式：Authorization: Bearer <API Key>（本地服务可留空）';

  @override
  String get setAiHelpS2Title => '2. 模型要求（重要）';

  @override
  String get setAiHelpS2Body =>
      'AI 识片通过 image_url（data:image/jpeg;base64,...）提交关键帧，因此必须填写支持图片识别（Vision / 多模态）的模型；纯文本模型仅可用于语义搜片与推荐，无法识别视频画面。';

  @override
  String get setAiHelpS3Title => '3. 常见 Base URL 示例';

  @override
  String get setAiHelpS3Body =>
      '• Ollama（本地/局域网）：http://192.168.1.100:11434/v1\n  常用视觉模型：qwen2.5-vl:7b、gemma3\n• LM Studio：http://192.168.1.100:1234/v1\n• Google AI Studio（Gemini 兼容端点）：\n  https://generativelanguage.googleapis.com/v1beta/openai\n• 其他兼容服务（vLLM、OpenAI、OpenRouter、硅基流动、通义千问兼容模式等）：填写以 /v1 结尾的 Base URL、对应 API Key 及视觉模型名称。';

  @override
  String get setAiHelpS4Title => '4. 隐私说明';

  @override
  String get setAiHelpS4Body =>
      '仅在你主动触发 AI 识片、搜片或推荐时，才会向你填写的接口发送抽帧画面或元数据；使用局域网地址时数据不会上传公网。';

  @override
  String setThemeLockedFeatureName(String name) {
    return '$name 主题';
  }

  @override
  String get setThemeLockedProDesc =>
      '免费版内置「iOS 深色 / iOS 浅色 / 极光青」3 套基础主题；其余 7 套精选高颜值主题将在 Pro 版本中开放。';

  @override
  String get setSectionAdvanced => '高级功能';

  @override
  String get setAutoPlayEnterFeedTitle => '进入刷片自动播放';

  @override
  String get setAutoPlayEnterFeedSub => '关闭后进入或切回刷片页时保持暂停，防止公共场合突然出声';

  @override
  String get setFeedSourceTitle => '刷片内容来源';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return '竖屏 $portrait · 全屏 $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => '沉浸全屏 · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return '清屏 $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return '续播 ≥$min 分钟';
  }

  @override
  String get setPlaybackResumeAnyShort => '续播 不限时长';

  @override
  String get setPlaybackResumeOffShort => '已关闭续播';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return '已占用 $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => '网络源与扩展脚本';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'M3U/JSON 默认请求头与每 $hours 小时刷新';
  }

  @override
  String get setSectionStats => '观影统计与偏好';

  @override
  String get setStatsEntryTitle => '观影偏好与时长报告';

  @override
  String get setStatsEntrySub => '查看累计观影时长、完播率、最爱分类与高频标签排行';

  @override
  String get setStatsProFeatureName => '观影偏好与时长统计报告';

  @override
  String get setStatsProDesc => '累计观影时长、偏好排行与片库数据分析报告将在 Pro 版本中开放。';

  @override
  String get setAiHelpEntrySub => '查看 OpenAI 兼容协议、视觉模型要求与常用 Base URL 示例';

  @override
  String get setAiModelLabel => '模型名称';

  @override
  String get setAiApiKeyLabel => 'API Key（可选）';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key（可选 · 优先刮削影视海报与标签）';

  @override
  String get setAiTmdbKeyHint => '留空则优先读取本地 .nfo，未命中时走 AI 识片';

  @override
  String get setAiStrategyTitle => 'AI 分类与打标策略';

  @override
  String get setAiCategoryMgrTitle => '分类与标签管理';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats 个分类 · $tags 个 AI 可用标签（支持批量创建）';
  }

  @override
  String get setSectionCommunityPro => '交流群与 Pro 授权';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · 已激活';

  @override
  String get setProActivateTileTitle => '激活 AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier（编号 $id）';
  }

  @override
  String get setProActivateTileSub => '输入离线激活码（AIX-...），解锁全部高级功能';

  @override
  String get setQqGroupTitle => 'AIxPlayer 官方 QQ 群';

  @override
  String setQqGroupSub(String group) {
    return '群号：$group（售后 · 交流 · 反馈问题 · 定制需求）';
  }

  @override
  String get setVersionLoading => '正在读取版本信息…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro（$tier）';
  }

  @override
  String get setLicenseProDebug => 'Pro（开发调试）';

  @override
  String get setLicenseFree => '免费版';

  @override
  String get setAppVersionTitle => '软件版本';

  @override
  String get setVersionCopiedSnack => '已复制版本与环境信息';

  @override
  String get setCheckUpdateTitle => '检查更新';

  @override
  String get setCheckUpdateChecking => '正在检查最新版本…';

  @override
  String get setCheckUpdateIdle => '自动后台检查失败静默，仅手动检查提示';

  @override
  String get setPinDialogTitle => '设置应用隐私 PIN 码';

  @override
  String get setPinDialogLabel => '输入 4～6 位数字 PIN';

  @override
  String get setPinDialogMinErr => '请输入至少 4 位数字 PIN';

  @override
  String get libSizeFilterLabel => '大小';

  @override
  String get libSizeUnlimited => '不限';

  @override
  String get libSizeFilterTitle => '筛选文件大小';

  @override
  String get libSizeRangeInvalid => '范围无效';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '命中 $matched / $total';
  }

  @override
  String get libSizeQuickRanges => '快捷范围';

  @override
  String get libSizeDragToAdjust => '拖动调整范围';

  @override
  String get libSizeNoLimit => '不限大小';

  @override
  String get libSizeExactInputHint => '精确输入（留空表示不限）';

  @override
  String get libSizeMin => '最小';

  @override
  String get libSizeMax => '最大';

  @override
  String get libSizeMinGreaterThanMax => '最小值不能大于最大值';

  @override
  String get libSizeIncludeUnknown => '包含大小未知的视频';

  @override
  String get libSizeIncludeUnknownSub => '启用大小范围时，是否保留体积信息为 0 的条目';

  @override
  String libSizeApplyMatched(String matched) {
    return '应用（命中 $matched）';
  }

  @override
  String get libSizeApplyUnlimited => '应用（不限）';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | 播放$count次';
  }

  @override
  String libColdExportCopied(String count) {
    return '已复制 $count 条待 H.265 压缩文件路径到剪贴板';
  }

  @override
  String get libColdConfirmMoveTitle => '确认移入回收站';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '你已勾选 $count 个视频（共 $size）。\n移入回收站后仍可从待清理筛选中恢复，确定执行？';
  }

  @override
  String get libColdConfirmMoveBtn => '确认移入';

  @override
  String get libColdConfirmEmptyTitle => '确认清空回收站';

  @override
  String get libColdConfirmEmptyBody => '清空回收站将永久删除其中所有视频文件，操作不可恢复！确定继续？';

  @override
  String get libColdEmptyConfirmBtn => '永久清空';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '已勾选 $selected / $total 个（$size）';
  }

  @override
  String get libColdEmptyState => '暂无长期吃灰的大体积视频，硬盘很健康！';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · 播放 $count 次 · $path';
  }

  @override
  String get libDupNoneFound => '未发现重复视频';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '精确重复 $exact 组（可省 $reclaim）· 疑似 $suspected 组';
  }

  @override
  String get libDupSelectExtras => '一键勾选多余副本';

  @override
  String get libDupEmptyState => '太棒了，暂未扫描到重复视频！';

  @override
  String get libDupExactBadge => '精确重复';

  @override
  String get libDupSuspectedBadge => '疑似同片';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count 份';
  }

  @override
  String get libDupRecommendedKeep => '建议保留';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · 播放$count次 · $path';
  }

  @override
  String get libCleanupAssistantTitle => '硬盘瘦身助手';

  @override
  String get libColdEmptyTrashBtn => '清空回收站';

  @override
  String libCleanupTabCold(String count) {
    return '冷门大文件 ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return '重复视频 ($count)';
  }

  @override
  String get libColdExportBtn => '导出转码清单';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return '移入回收站 ($count)';
  }

  @override
  String get libFolderGoUp => '返回上一级';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos 个视频 · $subs 个子文件夹 · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos 个视频 · $size';
  }

  @override
  String get libFolderAppOnlyBadge => '仅本App可见';

  @override
  String get libFolderActions => '文件夹操作';

  @override
  String get libFolderOpen => '打开文件夹';

  @override
  String get libFolderPlayAll => '播放此文件夹全部视频';

  @override
  String get libFolderUnhideMenu => '取消隐藏（恢复相册可见）';

  @override
  String get libFolderHideMenu => '锁定隐藏（仅本 App 可见）';

  @override
  String get libAiSearchEx1 => '最近看过的收藏视频';

  @override
  String get libAiSearchEx2 => '超过10分钟的科幻或动作片';

  @override
  String get libAiSearchEx3 => 'NAS里适合下饭的搞笑视频';

  @override
  String get libAiSearchEx4 => '画质高且带海边或旅行标签的视频';

  @override
  String libAiSearchFailed(String error) {
    return 'AI 搜片失败：$error';
  }

  @override
  String get libAiSearchAllIndexed => '当前范围视频均已建立索引';

  @override
  String libAiSearchBackfillDone(String count) {
    return '已完成 $count 部视频索引补全';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return '补全中断：$error';
  }

  @override
  String get libAiSearchTitle => 'AI 语义搜片';

  @override
  String libAiSearchPlayAll(String count) {
    return '连播 ($count)';
  }

  @override
  String get libAiSearchHint => '用自然语言描述你想找的视频…';

  @override
  String get libAiSearchSubmit => '搜片';

  @override
  String get libAiSearchScopeAll => '全部片库';

  @override
  String get libAiSearchScopeLocal => '仅本地库';

  @override
  String get libAiSearchScopeNetwork => '仅网络库 (NAS)';

  @override
  String get libAiSearchTryLabel => '试试这样搜：';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'AI 语义解析 · 命中 $count 部';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return '本地离线意图解析 · 命中 $count 部';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return '正在静默补全索引 ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '还有 $count 部视频无简介/标签索引';
  }

  @override
  String get libAiSearchBackfillBtn => '补全前10部';

  @override
  String get libAiSearchEmpty => '未找到匹配视频，可以换个描述或先补全索引';

  @override
  String get libBadgeLocal => '本地';

  @override
  String libCachePromoteSuccess(String dest) {
    return '已转存到 $dest（永久保存）';
  }

  @override
  String get libCachePromoteFailed => '转存失败，缓存文件可能已失效';

  @override
  String get libCacheTasksTitle => '下载与缓存任务';

  @override
  String get libCacheClearFinished => '清除已完成';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return '下载 ($total) · $active 进行中';
  }

  @override
  String libCacheTabDownloads(String total) {
    return '下载 ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return '缓存 ($total) · $active 进行中';
  }

  @override
  String libCacheTabCaches(String total) {
    return '缓存 ($total)';
  }

  @override
  String libCountAll(String count) {
    return '全部 ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return '进行中 ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return '已完成 ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      '暂无永久下载任务\n视频保存在 Movies/AIxPlayer，不受缓存自动清理影响';

  @override
  String get libCacheEmptyDownloadsActive => '当前没有进行中的下载任务';

  @override
  String get libCacheEmptyDownloadsCompleted => '暂无已完成的下载任务';

  @override
  String get libCacheEmptyCachesAll => '暂无临时缓存任务\n播放网络视频或长按「缓存到本地」后将在此显示实时进度';

  @override
  String get libCacheEmptyCachesActive => '当前没有进行中的缓存任务';

  @override
  String get libCacheEmptyCachesCompleted => '暂无已完成的缓存任务';

  @override
  String get libCacheStatusQueued => '排队等待中…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return '已下载 $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return '已暂停 · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return '已暂停 · 已下载 $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return '已完成 · $received';
  }

  @override
  String get libCacheStatusCancelled => '已取消';

  @override
  String libCacheStatusFailed(String error) {
    return '失败：$error';
  }

  @override
  String get libCacheUnknownError => '未知错误';

  @override
  String get libCacheTooltipPause => '暂停下载';

  @override
  String get libCacheTooltipResume => '继续下载';

  @override
  String get libCacheTooltipCancel => '取消下载';

  @override
  String get libCacheTooltipDeleteTask => '删除任务';

  @override
  String get libCacheTooltipPromote => '转为永久下载';

  @override
  String get libCacheTooltipPlayDownload => '播放下载视频';

  @override
  String get libCacheTooltipPlayCache => '播放缓存视频';

  @override
  String get libTagBatchCreateCatsTitle => '批量创建分类组';

  @override
  String get libTagBatchCreateCatsSub => '支持换行、逗号或顿号分隔，一次创建多个分类组：';

  @override
  String get libTagBatchCreateCatsHint => '例如：题材, 风格, 人物\n或每行一个分类名称';

  @override
  String get libTagCreateAction => '创建';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '已批量添加 $count 个分类组';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return '批量添加标签到「$category」';
  }

  @override
  String get libTagBatchAddToCatSub =>
      '支持逗号、顿号、#号或换行分隔，一次导入多个标签（原在其他分类的标签将自动移动到本分类）：';

  @override
  String get libTagBatchAddToCatHint => '例如：动作, 科幻, 悬疑\n或 #剧情 #高画质';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '已添加 $count 个标签到「$category」';
  }

  @override
  String get libTagRenameCatTitle => '重命名分类';

  @override
  String get libTagCatNameLabel => '分类名称';

  @override
  String libTagPickColorTitle(String category) {
    return '选择「$category」色标';
  }

  @override
  String get libTagApplyTplTitle => '套用分类模板';

  @override
  String get libTagAiGenTplBtn => 'AI 生成模板';

  @override
  String get libTagTplMergeTitle => '追加合并到现有分类（推荐）';

  @override
  String get libTagTplMergeOnSub => '保留已有分类和标签，仅补充模板中的新项';

  @override
  String get libTagTplMergeOffSub => '将清空当前自定义分类并替换为所选模板';

  @override
  String libTagTplAppliedSnack(String title) {
    return '已套用「$title」模板';
  }

  @override
  String get libTagTplApplyBtn => '套用';

  @override
  String get libTagAiGenTplProName => 'AI 一键生成分类模板';

  @override
  String get libTagAiGenTplProDesc =>
      'AI 根据片库内容智能生成分类模板将在 Pro 版本中开放。内置模板与手动分类/标签管理保持免费使用。';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return '已通过 AI 生成并合并 $count 个分类组';
  }

  @override
  String get libTagNeedAtLeastOneCat => '请先创建至少一个分类组';

  @override
  String libTagMoveSelectedTitle(String count) {
    return '将选中的 $count 个标签移动到';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '已有 $count 个标签';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '已移动 $count 个标签';
  }

  @override
  String get libTagNeedTwoToMerge => '请至少选择 2 个标签再合并';

  @override
  String libTagMergedSnack(String count, String target) {
    return '已将 $count 个标签合并为 #$target';
  }

  @override
  String get libTagBatchDeleteTitle => '确认批量删除标签';

  @override
  String libTagBatchDeleteBody(String count) {
    return '将从分类和所有视频中移除选中的 $count 个标签（不会删除视频文件本身）。确定继续？';
  }

  @override
  String get libTagRemoveBtn => '移除';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '已清理 $count 个标签';
  }

  @override
  String get libTagUngrouped => '未分组';

  @override
  String libTagSingleActionSub(String category, String count) {
    return '当前分类：$category · 关联 $count 个视频';
  }

  @override
  String get libTagMoveToOtherCat => '移动到其他分类';

  @override
  String get libTagRenameSyncAll => '重命名（同步所有视频）';

  @override
  String get libTagRemoveFromCatKeepUngrouped => '移出当前分类（保留在未分组）';

  @override
  String get libTagDeleteFromAllVideos => '从所有视频彻底移除';

  @override
  String get libTagRenameTitle => '重命名标签';

  @override
  String get libTagNewNameLabel => '新标签名';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '已将 #$oldTag 重命名为 #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '已将 #$tag 移出分类';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '已从所有视频移除 #$tag';
  }

  @override
  String get libTagAiPolicyTitle => 'AI 识片分类策略';

  @override
  String get libTagAiBuildTplShort => 'AI 建模板';

  @override
  String libTagCatGroupHeader(String count) {
    return '分类组 ($count)';
  }

  @override
  String get libTagTemplatesBtn => '模板';

  @override
  String get libTagBatchCreateShort => '批量新建';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count 个标签 · 点击收起';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count 个标签 · 点击展开';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return '已删除分类「$category」';
  }

  @override
  String get libTagBatchAddTagsMenu => '批量添加标签';

  @override
  String get libTagDeleteCatMenu => '删除分类';

  @override
  String get libTagCatEmptyHint => '暂无标签，点击下方按钮批量添加';

  @override
  String get libTagBatchAddShort => '批量加标签';

  @override
  String get libTagSearchHint => '搜索标签名…';

  @override
  String libTagFilterUngrouped(String count) {
    return '未分组 ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return '0视频空标签 ($count)';
  }

  @override
  String get libTagSelectAllVisible => '全选当前';

  @override
  String get libTagEmptyFilter => '当前筛选下没有标签';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count 个视频';
  }

  @override
  String libTagSelectedCount(String count) {
    return '已选 $count 个';
  }

  @override
  String get libTagManagerTitle => '分类与标签';

  @override
  String get libTagMultiSelectTooltip => '多选整理';

  @override
  String libTagPoolTab(String count) {
    return '标签库 ($count)';
  }

  @override
  String get libTagMoveCatBtn => '移动分类';

  @override
  String get libTagMergeBtn => '合并';

  @override
  String get libTagCleanupBtn => '清理';

  @override
  String libTagParsedCount(String count) {
    return '识别到 $count 项：';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return '合并 $count 个标签';
  }

  @override
  String get libTagMergeDialogSub => '以下标签将合并为一个统一标签，并同步更新所有视频记录：';

  @override
  String get libTagMergeTargetLabel => '合并后的目标标签名';

  @override
  String get libTagMergeConfirmBtn => '确认合并';

  @override
  String get libTagAiTplEmptyErr => 'AI 未返回有效分类结构，请补充描述后重试';

  @override
  String libTagAiTplGenFailed(String error) {
    return '生成失败：$error';
  }

  @override
  String get libTagAiTplDialogTitle => 'AI 智能生成分类方案';

  @override
  String get libTagAiTplDialogSub =>
      '输入你的片库类型或偏好（可留空，AI 会结合现有视频标题和标签自动设计分类组与标签）：';

  @override
  String get libTagAiTplDialogHint => '例如：二次元番剧与MMD、户外露营Vlog、欧美科幻电影…';

  @override
  String get libTagAiTplGenerating => '生成中…';

  @override
  String get libTagAiTplGenAndMerge => '生成并合并';

  @override
  String get libSrcPasswordSavedKeep => '密码（已保存，留空保留）';

  @override
  String get libSrcPasswordKeepOrig => '密码（留空保留原密码）';

  @override
  String get libSrcPasswordKeep => '密码（留空保留）';

  @override
  String get libSrcPasswordOptional => '密码（可选）';

  @override
  String get libSrcNeedHost => '请先填写主机 / IP 地址';

  @override
  String get libSrcFetchingShares => '正在获取共享文件夹列表…';

  @override
  String get libSrcNoSharesFound => '连接成功，但未发现可见共享文件夹，请手动输入或检查账号权限';

  @override
  String libSrcSharesFound(String count) {
    return '发现 $count 个共享文件夹，请勾选';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count个共享)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return '已选择共享：$share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '已选择 $count 个共享：$shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return '获取共享列表失败：$error';
  }

  @override
  String get libSrcFetchingExports => '正在获取 NFS 导出列表…';

  @override
  String get libSrcNoExportsFound => '连接成功，但未发现可见导出路径，请手动输入（如 /volume1/video）';

  @override
  String libSrcExportsFound(String count) {
    return '发现 $count 个导出路径，请选择';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return '选择 NFS 导出路径 ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return '已选择导出：$exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return '获取导出列表失败：$error';
  }

  @override
  String get libSrcNeedHostAndExport => '请先填写主机地址和导出路径';

  @override
  String get libSrcNeedExportPath => '请先填写或浏览选择导出路径';

  @override
  String get libSrcTestingNfs => '正在测试 NFS 连接…';

  @override
  String get libSrcTestNfsOk => '连接成功，NFS 导出目录可访问';

  @override
  String libSrcTestFailed(String error) {
    return '连接失败：$error';
  }

  @override
  String get libSrcNeedWebDavUrl => '请先填写 WebDAV 地址';

  @override
  String get libSrcTestingWebDav => '正在测试 WebDAV 连接…';

  @override
  String get libSrcDefaultWebDavName => 'WebDAV 网盘';

  @override
  String get libSrcTestWebDavOk => '连接成功，WebDAV 目录可访问';

  @override
  String get libSrcCloudGuideTitle => '115 / 夸克 / 阿里云盘挂载步骤';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. 在电脑、NAS 或软路由上部署 OpenList（AList）或 CloudDrive2，并登录你的 115 / 夸克 / 阿里云盘 / 百度网盘账号。';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. 开启 WebDAV 服务（OpenList 建议开启「302 重定向」播放，直连网盘 CDN 不占服务器带宽）。';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. 回到本弹窗填入 http://局域网IP:端口/dav 及 WebDAV 账号密码，点击「测试连接」验证后保存即可刷片。';

  @override
  String get libSrcCloudGuideNote =>
      '注：115 官方开放平台 API 目前暂停服务，通过 WebDAV 挂载是最稳定、无封号风险的方式。';

  @override
  String get libSrcNeedHostAndShare => '请先填写主机地址并选择共享文件夹';

  @override
  String get libSrcTestingConn => '正在测试连接…';

  @override
  String get libSrcTestSmbOk => '连接成功，共享目录可访问';

  @override
  String get libSrcWebDemoDir => 'Web 演示目录';

  @override
  String get libSrcPickLocalDirTitle => '选择本地视频文件夹';

  @override
  String get libSrcDefaultLocalFolder => '本地文件夹';

  @override
  String get libSrcDefaultLocalDirName => '本地目录';

  @override
  String get libSrcDefaultFeedName => '网络订阅源';

  @override
  String get libSrcNeedNfsExport => '请先填写或浏览选择 NFS 导出路径';

  @override
  String get libSrcNeedSmbShare => '请先填写或勾选共享文件夹';

  @override
  String get libSrcEditLocalTitle => '编辑本地目录';

  @override
  String get libSrcEditNetworkTitle => '编辑网络资源';

  @override
  String get libAddLocalDir => '添加本地目录';

  @override
  String get libAddNetworkResource => '添加网络资源';

  @override
  String get libSrcAddTitle => '添加数据源';

  @override
  String get libSrcLocalFolderSeg => '本地文件夹';

  @override
  String get libSrcProtocolLabel => '协议类型';

  @override
  String get libSrcProtoWebDav => 'WebDAV（含网盘挂载）';

  @override
  String get libSrcProtoFeed => 'M3U / JSON 订阅';

  @override
  String get libSrcDisplayNameLabel => '显示名称（可选）';

  @override
  String get libSrcWebDavUrlLabel => 'WebDAV 地址';

  @override
  String get libSrcUserOptionalLabel => '用户名（可选）';

  @override
  String get libSrcCloudHintTitle => '看 115 / 夸克 / 阿里云盘 / 百度网盘？';

  @override
  String get libSrcCloudGuideBtn => '挂载说明';

  @override
  String get libSrcCloudHintSub =>
      '通过 OpenList / AList / CloudDrive2 挂载为 WebDAV 后填入上方地址（支持 302 直链播放）。';

  @override
  String get libSrcOpenListName => 'OpenList 网盘';

  @override
  String get libSrcCloudDrive2Name => 'CloudDrive2 网盘';

  @override
  String get libSrcHostRequiredLabel => '主机 / IP 地址 *';

  @override
  String get libSrcPortLabel => '端口';

  @override
  String get libSrcExportPathRequiredLabel => '导出路径 *';

  @override
  String get libSrcNfsExportHelper => 'NAS 需开启「非特权端口」(insecure)；删除/回收站需 rw 权限';

  @override
  String get libSrcBrowseBtn => '浏览';

  @override
  String get libSrcSubdirOptionalLabel => '子目录（可选）';

  @override
  String get libSrcFeedUrlLabel => '订阅 URL';

  @override
  String get libSrcFeedFormatLabel => '订阅格式';

  @override
  String get libSrcFeedFormatAuto => '自动识别 (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'M3U / M3U8 列表';

  @override
  String get libSrcFeedFormatJson => '标准 JSON / 苹果 CMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer（可选）';

  @override
  String get libSrcAllLocalVideosChip => '本机全部视频';

  @override
  String get libSrcLocalLibraryShort => '本机媒体库';

  @override
  String get libSrcDirPathLabel => '目录路径';

  @override
  String get libSrcPickBtn => '选择';

  @override
  String get libSrcSmbUserLabel => '用户名（匿名留空）';

  @override
  String get libSrcShareRequiredLabel => '共享文件夹 *';

  @override
  String get libSrcShareHint => 'movies 或点右侧多选';

  @override
  String get libSrcShareHelper => '点「浏览」可勾选多个共享，勿含 /';

  @override
  String get libSrcMultiShareRootHelper => '多共享模式下默认扫描各共享根目录';

  @override
  String get libSrcDomainOptionalLabel => '工作组 / 域（可选）';

  @override
  String get libSrcTestConnBtn => '测试连接';

  @override
  String get libSrcSaveAndScanBtn => '保存并扫描';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return '选择共享文件夹 ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '已选 $selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return '确定 ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Web 演示媒体库';

  @override
  String libOfflineSourcesSuffix(String count) {
    return '（共 $count 个网络源暂时离线）';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '已完成 $count 个视频的 AI 识片/刮削';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return '识片/刮削失败：$error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '已缓存 $count 个网络视频到本地';
  }

  @override
  String libBatchCacheFailed(String error) {
    return '缓存失败：$error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '已清除 $count 个本地缓存';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '已恢复 $count 个视频';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return '已从回收站恢复 $count 个视频';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '已恢复 $restored 个，$failed 个未恢复，请检查原目录或同名文件';
  }

  @override
  String get libRestoreCancelled => '已取消恢复';

  @override
  String libRestoreFailed(String error) {
    return '恢复失败：$error';
  }

  @override
  String get libBatchDeletePermTitle => '确认永久删除';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return '确定要永久删除选中的 $count 个视频（共 $size）吗？此操作无法撤销。';
  }

  @override
  String get libPermDeleteBtn => '永久删除';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '已永久删除 $count 个视频';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '已移入回收站：$count 个视频';
  }

  @override
  String get libCleanupCancelled => '已取消清理';

  @override
  String get libDeleteSourceTitle => '删除数据源';

  @override
  String libDeleteSourceBody(String name) {
    return '确定要移除数据源「$name」吗？\n这将清除该源在媒体库中的索引记录，不会删除设备或 NAS 上的原始视频文件。';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return '已移除数据源「$name」';
  }

  @override
  String get libSourceEditConfig => '修改配置';

  @override
  String get libSourceRescan => '重新扫描';

  @override
  String get libSourceSpeedTest => '网络测速';

  @override
  String get libScanCancelledNote => '（已手动停止，保留已扫描内容）';

  @override
  String get libScanLimitNote => '（已达单次扫描上限，建议指定子目录精准扫描）';

  @override
  String libScanSkippedNote(String count) {
    return '，跳过 $count 个异常目录';
  }

  @override
  String libScanRemovedNote(String count) {
    return '，已清理 $count 个失效记录';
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
    return '扫描完成：在「$name」发现 $count 个视频$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return '扫描完成：在「$name」发现 $count 个视频，已清理 $removed 个失效记录';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return '扫描完成：在「$name」发现 $count 个视频';
  }

  @override
  String libScanFailed(String error) {
    return '扫描失败：$error';
  }

  @override
  String get libAllFilesAccessTitle => '开启「所有文件访问权限」';

  @override
  String get libAllFilesAccessBody =>
      '首次隐藏文件夹需要开启「所有文件访问权限」，仅需开启一次，之后即可一键自动隐藏/恢复任意文件夹。';

  @override
  String get libAllFilesAccessGrantBtn => '去开启';

  @override
  String get libAllFilesAccessDeniedSnack => '未开启「所有文件访问权限」，已取消隐藏';

  @override
  String get libMigrateLegacyTitle => '迁移旧版私密视频？';

  @override
  String get libMigrateLegacyBody => '迁移后可从资源库和刷片中直接播放，仅受现有应用锁保护，不再单独验证身份。';

  @override
  String libMigrateLegacyDone(String count) {
    return '已迁移 $count 个视频到私密下载';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return '迁移未完成：$error';
  }

  @override
  String get libContinueBtn => '继续';

  @override
  String get libLockHideShort => '锁定隐藏';

  @override
  String get libIosMoveProDesc => '将相册视频移入应用私有目录。';

  @override
  String get libIosFilesAppName => '「文件」App';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return '恢复 $count 个视频到$dest？';
  }

  @override
  String libIosLockTitle(String count) {
    return '锁定隐藏 $count 个视频？';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return '恢复后视频会在$dest 中可见。';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return '恢复后视频会在$dest 中可见。相册将创建新的视频项目。';
  }

  @override
  String libIosLockBody(String size) {
    return '将导入约 $size 的视频，校验成功后由系统确认删除原片。这也会影响 iCloud 和其他同步设备。卸载 AIxPlayer 会删除私密视频，请先备份。可取消后多选部分视频。';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return '已恢复到$dest';
  }

  @override
  String get libIosMovedPrivateSnack => '已移入私密相册，仅 AIxPlayer 可见';

  @override
  String libIosMoveFailedSnack(String error) {
    return '操作未完成，请刷新资源库核对：$error';
  }

  @override
  String get libIosLockFolderTitle => '锁定隐藏整个文件夹？';

  @override
  String get libIosLockFolderBody =>
      '文件夹中的所有文件都会从「文件」App 移入 AIxPlayer，卸载应用会删除这些文件。请先备份。';

  @override
  String get libToggleFolderVisFailed => '切换文件夹可见性失败';

  @override
  String libFolderHiddenSnack(String name) {
    return '已锁定隐藏「$name」（仅本 App 可见）';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '已取消隐藏「$name」（已通知系统相册重新扫描）';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return '已刷新，新发现 $count 个本地视频';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return '本地媒体库已是最新（共 $count 个视频）';
  }

  @override
  String get libNetRefreshFailed => '网络库刷新失败，请检查网络连接后重试';

  @override
  String libNetRefreshFailNote(String count) {
    return '，$count 个源刷新失败';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return '网络库已刷新（共 $count 个视频$removed$failed）';
  }

  @override
  String get libCleanupProName => '重复视频检测与硬盘瘦身助手';

  @override
  String get libCleanupProDesc =>
      '冷门大文件分析与重复视频指纹查重清理将在 Pro 版本中开放。日常删除与回收站保持免费使用。';

  @override
  String libCleanupFailed(String error) {
    return '清理失败：$error';
  }

  @override
  String get libIosUnknownLocalSource => '无法确认本地视频来源';

  @override
  String libIosDeletedCount(String count) {
    return '已删除 $count 个视频';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '已删除 $count 个，$failed 个未删除，已保留记录';
  }

  @override
  String get libLocalTrashEmpty => '本地回收站为空';

  @override
  String get libEmptyLocalTrashTitle => '清空本地回收站？';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return '将删除全部本地待清理视频（共 $count 个，$size），包括当前筛选未显示的项目。App 内文件删除后无法恢复。系统会先确认相册删除，取消将停止本次全部清空。';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return '将删除全部本地待清理视频（共 $count 个，$size），包括当前筛选未显示的项目。App 内文件删除后无法恢复。';
  }

  @override
  String get libConfirmEmptyBtn => '确认清空';

  @override
  String get libEmptyTrashCancelled => '已取消本次清空，所有视频均已保留';

  @override
  String libEmptyTrashFailed(String error) {
    return '清空未完成：$error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '已清空 .swipe_trash，共释放 $count 个文件';
  }

  @override
  String libRestoredItemSnack(String title) {
    return '已恢复：$title';
  }

  @override
  String get libAiSearchProName => 'AI 自然语言语义搜片';

  @override
  String get libAiSearchProDesc =>
      '跨库 AI 语义搜片与重排将在 Pro 版本中开放。标题关键词搜索与分类/标签筛选均保持免费使用。';

  @override
  String libViewSwitchedSnack(String mode) {
    return '视图已切换：$mode';
  }

  @override
  String get libPickBrowseModeTitle => '选择视频视图布局';

  @override
  String get libSortNewestShort => '最近更新';

  @override
  String get libSortOldestShort => '最早更新';

  @override
  String get libSortNameAscShort => '名称 A-Z';

  @override
  String get libSortNameDescShort => '名称 Z-A';

  @override
  String get libSortSizeDescShort => '体积最大';

  @override
  String get libSortSizeAscShort => '体积最小';

  @override
  String get libSortDurationDescShort => '时长最长';

  @override
  String get libSortDurationAscShort => '时长最短';

  @override
  String get libSortLastPlayed => '最近观看';

  @override
  String get libSortPlayCountDescShort => '浏览最多';

  @override
  String get libSortPlayCountAscShort => '浏览最少';

  @override
  String get libSortColdLargeShort => '冷门大文件';

  @override
  String get libEmptyTrashIos => '回收站为空';

  @override
  String get libEmptyTrashSwipe => '回收站（.swipe_trash）为空';

  @override
  String get libEmptyUnwatched => '暂无未看过的视频';

  @override
  String get libEmptyDisliked => '暂无「不感兴趣」的视频';

  @override
  String get libEmptyCached => '暂无已缓存的网络视频';

  @override
  String libEmptySizeFilter(String range) {
    return '没有匹配当前文件大小范围（$range）的视频';
  }

  @override
  String get libEmptyTagFilter => '没有匹配当前分类/标签筛选的视频';

  @override
  String get libEmptyNetwork => '暂无网络视频，支持 SMB / NFS / WebDAV（含网盘挂载）';

  @override
  String get libEmptyLocal => '暂无本地视频，点击右上角扫描或添加本地文件夹';

  @override
  String get libTagFilterSheetTitle => '分类与标签筛选';

  @override
  String get libManageCatsBtn => '管理分类';

  @override
  String get libSearchCatOrTagHint => '搜索分类或标签…';

  @override
  String get libCatGroupSelected => '已选整组';

  @override
  String get libFilterWholeCat => '按整组筛选';

  @override
  String get libCatTagFilterChip => '分类/标签';

  @override
  String libCatTagFilterChipCount(String count) {
    return '分类/标签($count)';
  }

  @override
  String get libSortNewestOpt => '最近更新（日期倒序）';

  @override
  String get libSortOldestOpt => '最早更新（日期顺序）';

  @override
  String get libSortSizeDescOpt => '体积从大到小';

  @override
  String get libSortSizeAscOpt => '体积从小到大';

  @override
  String get libSortNameAscOpt => '按名称 A-Z';

  @override
  String get libSortNameDescOpt => '按名称 Z-A';

  @override
  String get libSortDurationDescOpt => '时长从长到短';

  @override
  String get libSortDurationAscOpt => '时长从短到长';

  @override
  String get libSortPlayCountDescOpt => '最常看优先';

  @override
  String get libSortPlayCountAscOpt => '播放次数从少到多';

  @override
  String get libSortColdLargeOpt => '冷门大文件优先';

  @override
  String get libCloseSortMenu => '关闭排序菜单';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first（共 $count 个网络源离线）';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\n当前显示本地缓存记录，已缓存视频仍可播放。';
  }

  @override
  String get libCheckingSourcesBtn => '检测中';

  @override
  String get libSortModeTooltip => '排序方式';

  @override
  String get libClearFiltersBtn => '清除筛选';

  @override
  String get libRestoreToPhotosBtn => '恢复到相册';

  @override
  String get libRestoreBtn => '恢复';

  @override
  String get libBatchClearCacheBtn => '清除缓存';

  @override
  String get libBatchCacheSelectedBtn => '缓存选中';

  @override
  String get libBatchAiEnrichBtn => 'AI 刮削';

  @override
  String get libIosMovingBanner => '正在迁移并校验视频，请保持应用在前台';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode（点击切换 · 长按选布局）';
  }

  @override
  String get libSearchVideosHint => '搜索视频…';

  @override
  String get libClearSearchTooltip => '清空搜索';

  @override
  String get libMoreActionsTooltip => '更多操作';

  @override
  String libScanAllLocalDone(String count) {
    return '本机媒体库扫描完成：发现 $count 个视频';
  }

  @override
  String get libMigrateLegacyMenu => '迁移旧版私密视频';

  @override
  String get libScanAllLocalMenu => '扫描本机全部视频';

  @override
  String get libCacheTasksMenu => '缓存任务与进度';

  @override
  String get libManageSourceTooltip => '管理数据源';

  @override
  String get libFilterUnwatched => '未看过';

  @override
  String get libFilterCached => '已缓存';

  @override
  String get libEmptyLocalTrashTooltip => '清空本地回收站';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return '正在扫描 WebDAV：已扫 $dirs 个目录 · 发现 $videos 个视频 · 并发 $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return '正在扫描 $protocol：已扫 $dirs 个目录 · 发现 $videos 个视频$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · 跳过 $count';
  }

  @override
  String get libStopBtn => '停止';

  @override
  String get libAddNetworkSourceBtn => '添加网络源';

  @override
  String get libCurrentFolderEmpty => '当前文件夹暂无视频';

  @override
  String get libBackToRootBtn => '返回根目录';

  @override
  String get libFolderLockProName => '锁定隐藏文件夹';

  @override
  String get libFolderLockProDesc =>
      '锁定后该文件夹内的视频仅在 AIxPlayer 内可见，不会出现在手机系统相册中。激活 Pro 即可解锁使用。';

  @override
  String libSpeedTestTitle(String name) {
    return '网络测速 · $name';
  }

  @override
  String get libSpeedTestRunning => '正在测试连接延迟与实际读取速度…';

  @override
  String libSpeedTestLatency(String ms) {
    return '连接延迟：$ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return '读取速度：$mbps MB/s （$bits Mbps）';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return '采样：$mb MB / $sec 秒';
  }

  @override
  String get libSpeedTestNoVideos => '当前源暂无视频，未进行吞吐测速';

  @override
  String get libSpeedTestNoSample => '未能采样到有效吞吐数据';

  @override
  String libSpeedTestQuality(String quality) {
    return '流畅度评估：$quality';
  }

  @override
  String get libSpeedTestFailed => '测速失败';

  @override
  String get libSpeedTestRetestBtn => '重新测速';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count 次';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count 次播放';
  }

  @override
  String get proBenefitNasUploadTitle => '手机视频上传至 NAS';

  @override
  String get proBenefitNasUploadSub =>
      '支持 SMB / WebDAV / NFS 全协议批量与整目录上传，可选自动释放手机空间。';

  @override
  String get nasUploadFeatureName => '上传视频到 NAS';

  @override
  String get nasUploadProDesc =>
      '支持将手机本地视频（单条、批量或整个文件夹）高速上传至 SMB / WebDAV / NFS 数据源，支持目录浏览与新建、冲突策略及上传后自动清理手机空间。';

  @override
  String get nasUploadActionLabel => '上传到 NAS';

  @override
  String get nasUploadFolderActionLabel => '上传文件夹到 NAS';

  @override
  String get nasUploadPickLocalBtn => '上传本地视频';

  @override
  String get nasUploadSheetTitle => '上传到 NAS';

  @override
  String nasUploadSummaryCount(String count, String size) {
    return '待上传 $count 个视频（$size）';
  }

  @override
  String get nasUploadNoSourcesTitle => '尚未配置可写入的 NAS 数据源';

  @override
  String get nasUploadNoSourcesSub =>
      '请先在「资源库 → 网络库」添加 SMB、WebDAV 或 NFS 数据源，再上传本地视频。';

  @override
  String get nasUploadSelectTargetLabel => '目标 NAS 数据源';

  @override
  String get nasUploadTargetDirLabel => '目标目录';

  @override
  String get nasUploadRootDirLabel => '根目录';

  @override
  String get nasUploadNewFolderBtn => '新建文件夹';

  @override
  String get nasUploadNewFolderTitle => '新建远端文件夹';

  @override
  String get nasUploadNewFolderHint => '输入文件夹名称（如 手机备份）';

  @override
  String get nasUploadDirEmpty => '当前目录下暂无子文件夹';

  @override
  String get nasUploadConflictLabel => '同名文件处理';

  @override
  String get nasUploadConflictRename => '自动重命名';

  @override
  String get nasUploadConflictSkip => '跳过';

  @override
  String get nasUploadConflictOverwrite => '覆盖';

  @override
  String get nasUploadDeleteLocalTitle => '上传成功后清理本地源文件';

  @override
  String get nasUploadDeleteLocalSub => '仅清理成功上传的视频，按删除设置移入回收站或删除以释放手机空间';

  @override
  String get nasUploadStartBtn => '开始上传';

  @override
  String nasUploadEnqueuedToast(String count) {
    return '已添加 $count 个视频到上传队列';
  }

  @override
  String get nasUploadViewProgressBtn => '查看进度';

  @override
  String libCacheTabUploads(String count) {
    return '上传 ($count)';
  }

  @override
  String libCacheTabUploadsActive(String count, String active) {
    return '上传 ($count·$active进行中)';
  }

  @override
  String get proTierYear1 => '1 年会员';

  @override
  String get proTierYear3 => '3 年会员';

  @override
  String get proTierYear5 => '5 年会员';

  @override
  String proActivatedStatusWithExpiry(
    String tier,
    String id,
    String date,
    int days,
  ) {
    return '当前已激活：$tier（编号 $id）· 有效至 $date（剩余 $days 天）';
  }

  @override
  String proValidUntilShort(String date) {
    return '有效至 $date';
  }

  @override
  String get proClockRollbackWarning =>
      '检测到设备系统时间被回调，期限会员已暂时挂起。请恢复系统自动日期和时间后重试（永久会员不受影响）。';

  @override
  String get proPlanYear1Title => '1 年会员';

  @override
  String get proPlanYear1Sub => '适合轻量体验 · 一年全功能畅享';

  @override
  String get proPlanYear3Title => '3 年会员';

  @override
  String get proPlanYear3Sub => '历史档位（已停售）';

  @override
  String get proPlanLifetimeTitle => '永久会员';

  @override
  String get proPlanLifetimeSub => '仅比 1 年多 ¥5 · 真·永久买断 · 后续功能持续更新';

  @override
  String get proPlanRecommendedBadge => '主推';

  @override
  String get proFreeAlwaysAvailableNote =>
      '免费版已涵盖本地/NAS 播放、手动标签、4 套主题与每日 3 次嗅探下载；期限 Pro 到期后，基础免费功能永远可用。';

  @override
  String proCopiedMallUrl(String url) {
    return '已复制商城链接：$url';
  }

  @override
  String get proCopiedMallUrlGuide => '已复制官方授权商城链接，粘贴到浏览器即可下单自动发卡';

  @override
  String get proCopyMallBuyBtn => '复制官方授权商城链接';

  @override
  String get proOpenMallBuyBtn => '前往官方授权商城购买';

  @override
  String get proOpenGithubBtn => '前往 GitHub 联系作者';

  @override
  String proSupportQqFooter(String group) {
    return '售后 · 交流 · 反馈问题 · 定制需求：官方 QQ 群 $group（点此复制）';
  }

  @override
  String get welcomeDialogTitle => '欢迎使用 AIxPlayer';

  @override
  String get welcomeTagline => '一款比抖音还好的本地刷片播放器';

  @override
  String get welcomePoint1Title => '隐私与安全承诺';

  @override
  String get welcomePoint1Body =>
      '本 App 绝不会上传你的任何本地文件，无广告、无遥测、没有任何后台病毒或恶意行为，项目开源可查。';

  @override
  String get welcomePoint2Title => '免费版日常已经够用';

  @override
  String get welcomePoint2Body =>
      '本地 / NAS 流畅播放、手动标签、4 套免费主题与每日 3 次嗅探下载均保持免费，纯粹用爱发电。';

  @override
  String get welcomePoint3Title => '来自开发者的一句话';

  @override
  String get welcomePoint3Body =>
      '作者拥有数年移动端开发经验，用顶尖御三家付费档大模型消耗百亿级 Token、数周熬夜打磨完成。体验完如果觉得顺手，欢迎开个会员支持一下——得益于 AI 时代把软件价格打了下来，也希望让好作品能活下去、持续更新迭代。';

  @override
  String get welcomeViewDetailsBtn => '查看详情';

  @override
  String get welcomeConfirmBtn => '我知道了，开始使用';

  @override
  String get aboutAppTitle => '关于软件和作者';

  @override
  String get aboutAppEntrySub => '版本、检查更新与开发者说明';

  @override
  String get aboutTrustBadges => '无广告 · 无遥测 · 数据仅留本地';

  @override
  String get aboutPrivacyTitle => '隐私与安全承诺';

  @override
  String get aboutPrivacyPoint1 => '绝不会上传你的本地视频、相册或任何私人文件。';

  @override
  String get aboutPrivacyPoint2 => '没有任何后台病毒、木马、静默偷跑或隐藏收集行为。';

  @override
  String get aboutPrivacyPoint3 => '没有开屏广告、没有商业追踪，观影记录只留在你自己的设备里。';

  @override
  String get aboutPrivacyPoint4 =>
      '项目保持开源接受监督；Pro 授权码采用纯本地 Ed25519 离线验签，无需注册账号。';

  @override
  String get aboutAuthorTitle => '关于作者与这件作品';

  @override
  String get aboutAuthorParagraph1 =>
      '我是一名有数年移动端开发经验的独立开发者。为了做一款真正顺手、私密、不耍流氓的本地与 NAS 短视频播放器，在 AI 时代借助顶尖御三家付费档大模型、消耗百亿级 Token，连续好几个星期熬夜通宵把 AIxPlayer 一点点打磨了出来。';

  @override
  String get aboutAuthorParagraph2 =>
      '免费版本对绝大多数普通玩家来说已经完全够用——纯粹用爱发电，你可以放心一直使用。';

  @override
  String get aboutAuthorParagraph3 =>
      '如果你体验完觉得它确实好用、帮到了你，不妨开个会员支持一下。价格定得很克制（1 年 ¥4.9 / 永久 ¥9.9），得益于 AI 时代把软件研发成本打了下来，我也希望能把好工具卖得足够亲民，让真正用心的作品能够活下去，持续更新迭代、越做越好。';

  @override
  String get aboutLinksTitle => '支持与交流';

  @override
  String get aboutViewProBtn => '查看 Pro 权益与亲民两档定价';

  @override
  String aboutCopyQqBtn(String group) {
    return '复制官方 QQ 群 $group';
  }

  @override
  String get aboutCopyQqSub => '售后 · 交流 · 反馈问题 · 定制需求';

  @override
  String get aboutCopyGithubBtn => '复制 GitHub 开源仓库地址';

  @override
  String get proPasteKeyTooltip => '从剪贴板粘贴';

  @override
  String get proActivateBuyCardTitle => '还没有激活码？查看权益与购买';

  @override
  String get proActivateBuyCardSubZh => '1 年 ¥4.9 · 永久 ¥9.9';

  @override
  String get proActivateBuyCardSubIntl =>
      'View Pro benefits & get a license key';

  @override
  String proActivateSupportQqLine(String group) {
    return 'QQ 群 $group（售后/定制 · 点复制）';
  }

  @override
  String proActivateSupportQqBuyLine(String group) {
    return 'QQ 群 $group（购买/售后/定制 · 点复制）';
  }

  @override
  String get proHowToBuyStepsQqZh =>
      '1. 复制下方官方 QQ 群号并申请入群\n2. 联系群主获取专属离线激活码（AIX-...）\n3. 返回 App 粘贴激活码，秒解锁全部 Pro';

  @override
  String proCopyQqGroupBuyBtn(String group) {
    return '复制 QQ 群号 $group 联系购买';
  }

  @override
  String proPlanSelectedDialogTitle(String plan, String price) {
    return '$plan（$price）';
  }

  @override
  String proPlanSelectedDialogBodyQq(String group, String plan) {
    return '当前采用离线激活码方式发放，请加入官方 QQ 群 $group 联系群主，备注「$plan」即可购买。获取激活码（AIX-...）后返回本页粘贴即可秒解锁。';
  }

  @override
  String proPlanSelectedDialogBodyMall(String plan) {
    return '点击下方前往官方授权商城，选择「$plan」付款后即可自动获取专属离线激活码（AIX-...）。';
  }

  @override
  String proPlanSelectedDialogBodyIntl(String plan) {
    return '请点击下方访问官方 GitHub 仓库提交 Issue，备注「$plan」即可联系作者申请离线激活码（AIX-...）。';
  }

  @override
  String get setNetCachePlaybackSection => '播放缓冲与预加载';

  @override
  String get setNetCacheBufferCapTitle => '播放器缓冲上限';

  @override
  String get setNetCacheBufferCapSheetTitle => '选择播放器缓冲上限';

  @override
  String get setNetCachePreloadModeTitle => '相邻视频预加载';

  @override
  String get setNetCachePreloadModeSheetTitle => '选择相邻视频预加载策略';

  @override
  String get playerBufferAdaptiveAuto => '智能自适应（推荐）';

  @override
  String get playerBufferAdaptiveAutoDesc =>
      '根据实时网速、延迟与视频码率动态调节缓冲上限、拉流窗口与预加载预算';

  @override
  String get playerBufferLight8Mb => '8 MB（极速省流）';

  @override
  String get playerBufferLight8MbDesc => '最低内存占用、起播零负担，适合低内存设备或远程低速网络';

  @override
  String get playerBufferBalanced32Mb => '32 MB（均衡推荐）';

  @override
  String get playerBufferBalanced32MbDesc => '兼顾秒开速度与拖拽回看体验（相邻预加载自动保持轻量 4 MB）';

  @override
  String get playerBufferLarge64Mb => '64 MB（大缓存）';

  @override
  String get playerBufferLarge64MbDesc => '更大的前后向预读内存，适合高码率 4K NAS 视频频繁拖拽回看';

  @override
  String get playerBufferUltra128Mb => '128 MB（超大缓存）';

  @override
  String get playerBufferUltra128MbDesc => '最大缓冲上限，适合高速局域网与大内存旗舰机型';

  @override
  String get feedPreloadOff => '关闭';

  @override
  String get feedPreloadOffDesc => '仅加载当前正在播放的视频，零额外 NAS 并发与后台带宽占用';

  @override
  String get feedPreloadLight => '轻量预加载（推荐）';

  @override
  String get feedPreloadLightDesc => '等当前视频稳定出帧后再预读下一条 4 MB / 2 秒，兼顾切集秒开与带宽';

  @override
  String get feedPreloadAggressive => '积极预加载';

  @override
  String get feedPreloadAggressiveDesc => '当前视频起播后双向预读相邻视频，适合高速局域网快速来回切换';

  @override
  String get libBatchMoveBtn => '移动';

  @override
  String get moveToFolderSheetTitle => '移动到文件夹';

  @override
  String moveToFolderSummaryCount(String count) {
    return '将物理移动 $count 个视频';
  }

  @override
  String get moveToFolderHintBanner =>
      '文件将物理移动到目标文件夹（其他设备在 NAS 上也可直接看到）；收藏、标签、观看进度和封面会自动保留。';

  @override
  String get moveToFolderConfirmBtn => '移动到此处';

  @override
  String get moveToFolderLocalRootLabel => '存储根目录';

  @override
  String get moveToFolderNewFolderTitle => '新建文件夹';

  @override
  String get moveToFolderNewFolderHint => '输入文件夹名称（如 收藏）';

  @override
  String get moveToFolderMultiSourceError => '所选视频来自多个不同数据源，请先筛选单个数据源后再批量移动。';

  @override
  String get moveToFolderUnsupportedSource => '当前数据源暂不支持移动文件。';

  @override
  String get moveToFolderCrossShareUnsupported => '暂不支持跨 SMB 共享根目录移动文件。';

  @override
  String get moveToFolderWebDavUnsupported => '当前 WebDAV 服务器不支持服务端移动（MOVE）。';

  @override
  String get moveToFolderNeedPermissionTitle => '需要文件管理权限';

  @override
  String get moveToFolderNeedPermissionBody =>
      'Android 11+ 将本地视频移动到其他文件夹需要「所有文件访问权限」，是否前往开启？';

  @override
  String moveToFolderProgress(String current, String total) {
    return '正在移动 $current/$total…';
  }

  @override
  String moveToFolderDoneSummary(String moved, String skipped, String failed) {
    return '移动完成：成功 $moved 个，跳过 $skipped 个，失败 $failed 个';
  }

  @override
  String get debugLogTitle => '调试日志';

  @override
  String get debugLogEntrySubOff => '已禁用 · 仅在排查问题时开启';

  @override
  String debugLogEntrySubOn(String count) {
    return '已启用 · $count 条记录';
  }

  @override
  String get debugLogSearchHint => '搜索日志内容…';

  @override
  String get debugLogPrevMatch => '上一条匹配';

  @override
  String get debugLogNextMatch => '下一条匹配';

  @override
  String get debugLogFilterAll => '全部';

  @override
  String get debugLogFilterError => '错误';

  @override
  String get debugLogFilterWarn => '警告';

  @override
  String get debugLogFilterPerf => '性能';

  @override
  String get debugLogFilterInfo => '信息';

  @override
  String get debugLogEmptyDisabled => '调试日志已关闭。\n在下方开启开关后复现卡顿或异常，即可自动采集诊断日志。';

  @override
  String get debugLogEmptyNoMatches => '当前筛选或搜索条件下没有匹配的日志。';

  @override
  String get debugLogEmptyWaiting => '已开启记录，等待新的日志输出…\n（切换到视频播放页面操作即可看到耗时与状态）';

  @override
  String get debugLogCopyBtn => '复制日志';

  @override
  String get debugLogExportBtn => '下载 / 导出';

  @override
  String get debugLogFeedbackBtn => '复制群反馈模板';

  @override
  String debugLogCopiedSnack(String count) {
    return '已复制调试日志（共 $count 条，已自动脱敏）';
  }

  @override
  String get debugLogLineCopiedSnack => '已复制该条日志';

  @override
  String get debugLogFeedbackCopiedSnack => '已复制反馈模板，粘贴到群里补上现象即可';

  @override
  String get debugLogExportedSnack => '日志已导出为文件';

  @override
  String get debugLogExportFallbackSnack => '未选择保存位置，已改为复制日志到剪贴板';

  @override
  String get debugLogExportDialogTitle => '导出调试日志';

  @override
  String get debugLogSwitchTitle => '启用调试日志';

  @override
  String debugLogSwitchSubOn(String count) {
    return '仅存本机 · 已记录 $count 条';
  }

  @override
  String get debugLogSwitchSubOff => '默认关闭零开销 · 关闭时仅保留最近异常';

  @override
  String get debugLogMaxLinesTitle => '最大日志行数';

  @override
  String debugLogMaxLinesSub(String current) {
    return '当前 $current 行（默认 5000）';
  }

  @override
  String get debugLogMaskPathsTitle => '导出时隐藏文件名与路径';

  @override
  String get debugLogMaskPathsSub => '密码、Token 与激活码始终自动脱敏';

  @override
  String get debugLogClearTitle => '清空全部日志';

  @override
  String get debugLogClearSub => '同时清除内存与本地日志文件';

  @override
  String get debugLogClearConfirmTitle => '清空调试日志？';

  @override
  String get debugLogClearConfirmBody => '将删除当前保存的全部日志记录，此操作不可撤销。';

  @override
  String get debugLogClearedSnack => '已清空全部调试日志';

  @override
  String get debugLogPrivacyNotice => '纯本地存储 · 绝不自动上传 · 仅在你点击复制或导出时才会输出';

  @override
  String get debugLogJumpBottomTooltip => '滚到最新日志';

  @override
  String get debugLogClearTooltip => '清空日志';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppStringsZhTw extends AppStringsZh {
  AppStringsZhTw() : super('zh_TW');

  @override
  String get tabFeed => '刷片';

  @override
  String get tabLibrary => '資源庫';

  @override
  String get tabLocalLibrary => '本機庫';

  @override
  String get tabNetworkLibrary => '網路庫';

  @override
  String get tabBrowser => '瀏覽器';

  @override
  String get tabSettings => '設定';

  @override
  String get settingsTitle => '設定';

  @override
  String get sectionAppearanceLanguage => '外觀與語言';

  @override
  String get themeTitle => '介面主題';

  @override
  String get languageTitle => '應用程式語言';

  @override
  String get followSystem => '跟隨系統（優先）';

  @override
  String get followSystemShort => '跟隨系統';

  @override
  String get followSystemSubtitle => '自動符合裝置系統語言，優先精校前 20 大全球常用語言';

  @override
  String get searchLanguageHint => '搜尋國家或語言名稱…';

  @override
  String get languagePickerTitle => '選擇語言（前 20 大語言精校）';

  @override
  String get themeIosDark => 'iOS 深色';

  @override
  String get themeIosLight => 'iOS 淺色';

  @override
  String get themeObsidian => '影院黑金';

  @override
  String get themeAurora => '極光青曜';

  @override
  String get themeSakura => '柔霧緋櫻';

  @override
  String get themeCatppuccin => 'Catppuccin 摩卡';

  @override
  String get themeTokyoNight => '東京夜色';

  @override
  String get themeNordFrost => '北歐冰霜';

  @override
  String get themeRosePineDawn => '玫瑰松晨曦';

  @override
  String get themeEverforest => '常青森林';

  @override
  String get sectionPlaybackStorage => '刪除原則與快取';

  @override
  String get deleteMoveToTrashTitle => '移至 .swipe_trash（推薦防誤刪）';

  @override
  String get deleteMoveToTrashSubtitle => '清理後可前往回收桶復原或統一清空';

  @override
  String get deletePermanentTitle => '二次確認後徹底刪除';

  @override
  String get deletePermanentSubtitle => '直接從本機儲存空間或 NAS 永久刪除，無法復原';

  @override
  String get thumbnailCacheTitle => '封面縮圖快取';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return '.nomedia 隔離 · 上限 $cap · 已佔用 $size MB';
  }

  @override
  String get clearCacheButton => '清理';

  @override
  String get cacheClearedSnack => '已清空封面縮圖快取';

  @override
  String get sectionPrivacy => '隱私與安全保護';

  @override
  String get privacyCurtainTitle => '切至背景模糊遮罩並暫停';

  @override
  String get privacyCurtainSubtitle => '離開應用程式瞬間模糊螢幕，防止旁人偷窺';

  @override
  String get secureScreenTitle => '防截圖與隱藏背景預覽';

  @override
  String get secureScreenSubtitle => 'Android 多工卡片不顯示目前畫面';

  @override
  String get appLockTitle => '應用程式隱私鎖（PIN 碼）';

  @override
  String get appLockSubtitle => '冷啟動或返回前景時要求解鎖';

  @override
  String get biometricTitle => '允許指紋 / 臉部生物辨識';

  @override
  String get sectionAiEngine => 'AI 識片與模型設定';

  @override
  String get aiSubtitle => '支援具備影像辨識能力的多模態視覺模型（本機部署或線上 API），用於自動產生簡介、標籤與語意搜片。';

  @override
  String get saveAndTestConnection => '儲存並測試連線';

  @override
  String get testingConnection => '測試中…';

  @override
  String get favorite => '收藏';

  @override
  String get favorited => '已收藏';

  @override
  String get notInterested => '不感興趣';

  @override
  String get undoNotInterested => '取消不感興趣';

  @override
  String get markedNotInterestedSnack => '已標記不感興趣';

  @override
  String get undoAction => '復原';

  @override
  String get manageTags => '管理標籤';

  @override
  String get tagInputHint => '輸入標籤（可用逗號分隔）…';

  @override
  String get addTagButton => '新增';

  @override
  String get saveButton => '儲存';

  @override
  String get existingTagsTitle => '現有標籤';

  @override
  String get enterFullscreen => '全螢幕觀看';

  @override
  String get exitFullscreen => '退出全螢幕';

  @override
  String get exitClearScreen => '退出清屏';

  @override
  String get audioOnlyHeader => '聽影片模式 · 背景持續播放';

  @override
  String get switchToVideo => '切回畫面';

  @override
  String get emptyFeedTitle => '還沒有可刷的影片';

  @override
  String get emptyFeedSubtitle => '前往「資源庫」新增本機資料夾或區域網路 NAS (SMB) 共用，即可流暢刷片。';

  @override
  String get scanLocalNow => '一鍵載入本機影片';

  @override
  String get goToLibrary => '前往資源庫';

  @override
  String get viewsUnit => '次';

  @override
  String get libraryTitle => '資源庫';

  @override
  String get localLibraryTitle => '本機庫';

  @override
  String get networkLibraryTitle => '網路庫';

  @override
  String get allSources => '全部來源';

  @override
  String get filterAll => '全部';

  @override
  String get filterFavorites => '收藏';

  @override
  String get filterDisliked => '不感興趣';

  @override
  String get filterTrash => '回收桶';

  @override
  String get searchLibraryHint => '搜尋片名或標籤…';

  @override
  String get tagMatchAny => '符合任一';

  @override
  String get tagMatchAll => '同時符合';

  @override
  String get clearTagFilter => '清除標籤篩選';

  @override
  String get batchSelect => '批次選取';

  @override
  String get exitBatchSelect => '退出多選';

  @override
  String get selectAll => '全選';

  @override
  String get deselectAll => '取消全選';

  @override
  String get restoreInterested => '恢復推薦';

  @override
  String get deleteSelected => '刪除所選';

  @override
  String get autoPlayNext => '自動播放';

  @override
  String get autoPlayNextHint => '播完自動切換到下一部影片';

  @override
  String get cleanupToTrash => '清理 / 移至回收桶';

  @override
  String get tagFilterLabel => '標籤';

  @override
  String get commonCancel => '取消';

  @override
  String get commonConfirm => '確定';

  @override
  String get commonSave => '儲存';

  @override
  String get commonCopy => '複製';

  @override
  String get commonClose => '關閉';

  @override
  String get commonDelete => '刪除';

  @override
  String get commonEdit => '編輯';

  @override
  String get commonAdd => '新增';

  @override
  String get commonRetry => '重試';

  @override
  String get commonDone => '完成';

  @override
  String get commonReset => '重設';

  @override
  String get commonClear => '清空';

  @override
  String get commonBack => '返回';

  @override
  String get commonGotIt => '知道了';

  @override
  String get commonUnknown => '未知';

  @override
  String get commonEnabled => '已開啟';

  @override
  String get commonDisabled => '已關閉';

  @override
  String get commonLoading => '載入中…';

  @override
  String get commonRefresh => '重新整理';

  @override
  String get commonSearch => '搜尋';

  @override
  String get commonMore => '更多';

  @override
  String get commonOk => '好';

  @override
  String get commonYes => '是';

  @override
  String get commonNo => '否';

  @override
  String get commonNever => '永不';

  @override
  String commonSeconds(String count) {
    return '$count 秒';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro 永久會員';

  @override
  String get proHeroSubtitle => '一次買斷 · 多端離線通用 · 後續新功能免補差價';

  @override
  String proActivatedStatus(String tier, String id) {
    return '目前已啟用：$tier（編號 $id）';
  }

  @override
  String get proPromoBanner => '得益於 AI 時代把研發成本打低，兩檔親民定價：1 年 ¥4.9 · 永久 ¥9.9';

  @override
  String get proBenefitsTitle => 'Pro 專屬權益';

  @override
  String get proBenefitVaultTitle => '隱私資料夾鎖定隱藏';

  @override
  String get proBenefitVaultSub => '寫入 .nomedia 僅在 AIxPlayer 內可見，不出現在手機系統相簿';

  @override
  String get proBenefitAiTitle => 'AI 智慧整理與搜片套件';

  @override
  String get proBenefitAiSub => '關鍵影格識片自動標籤、自然語言語意搜片、智慧推薦串流與 AI 分類範本';

  @override
  String get proBenefitThemesTitle => '10 套精選主題與個性外觀';

  @override
  String get proBenefitThemesSub =>
      '解鎖 Catppuccin、Tokyo Night、Nord、Rosé Pine 等主題與自訂收藏圖示';

  @override
  String get proBenefitDownloadsTitle => '串流媒體無限高速下載';

  @override
  String get proBenefitDownloadsSub => '解除免費版每日 3 次下載限制，暢享多執行緒並行與斷點續傳';

  @override
  String get proBenefitStatsTitle => '深度報告與硬碟瘦身';

  @override
  String get proBenefitStatsSub => '重複影片指紋查重、冷門大檔案清理及日/週/月/年觀影統計報告';

  @override
  String get proBenefitPriorityTitle => '優先需求通道與搶先內測';

  @override
  String get proBenefitPrioritySub => '合理共性需求優先排期評估，新版本功能第一時間體驗';

  @override
  String get proPromoSectionTitle => '推廣期買斷優惠';

  @override
  String get proPromoSectionSub => '現處於推廣階段，活動 3 個月後結束，已購使用者永久有效、免補差價';

  @override
  String get proPromoTag => '推廣優惠';

  @override
  String get proPromoPermanentNote => '真·永久買斷 · 無到期日 · 後續功能持續更新';

  @override
  String get proPromoOriginalPrice => '原價 ¥24.9';

  @override
  String get proHowToBuyTitle => '如何取得啟用碼';

  @override
  String get proHowToBuyStepsZh =>
      '1. 複製下方官方 QQ 群號並申請入群\n2. 聯繫群主取得專屬啟用碼（AIX-...）\n3. 返回 App 貼上啟用碼，離線秒解鎖全部 Pro 功能';

  @override
  String proOfficialQqGroup(String group) {
    return '官方 QQ 群：$group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return '已複製 QQ 群號：$group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return '已複製 QQ 群號 $group，去 QQ 搜尋加群聯繫群主吧';
  }

  @override
  String get proCopyQqBuyBtn => '複製 QQ 群號聯繫群主購買';

  @override
  String get proHowToBuyStepsIntl =>
      '1. 複製或造訪下方官方 GitHub 專案頁面\n2. 建立 Issue 聯繫作者並申請 Pro 啟用碼（AIX-...）\n3. 返回 App 貼上啟用碼，離線秒解鎖全部 Pro 功能';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub：$url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return '已複製 GitHub 網址：$url';
  }

  @override
  String get proCopyGithubBtn => '複製 GitHub 網址聯繫作者取得';

  @override
  String get proEnterExistingKeyBtn => '我已有啟用碼，立即啟用';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature（Pro 功能）';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '「$feature」為 Pro 專屬功能。基礎播放、手動標籤、本機 .nfo 解析、基礎主題與每日 3 次嗅探下載皆維持免費使用。';
  }

  @override
  String get proFeatureDialogPromo =>
      '親民兩檔可選（離線啟用，到期後基礎功能仍永久免費）：\n· 1 年會員 ¥4.9\n· 永久會員 ¥9.9（主推）';

  @override
  String proFeatureDialogContactZh(String group) {
    return '聯繫取得啟用碼：\nQQ 交流群：$group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return '透過 GitHub 聯繫作者取得啟用碼：\n$url';
  }

  @override
  String get proEnterCodeBtn => '輸入啟用碼';

  @override
  String get proBuyCodeBtn => '購買啟用碼';

  @override
  String get proActivateDialogTitle => '啟用 AIxPlayer Pro';

  @override
  String get proActivateDesc => '貼上以 AIX- 開頭的離線啟用碼，無需連網即可驗證解鎖全部 Pro 功能。';

  @override
  String get proActivateEmptyErr => '請輸入啟用碼（以 AIX- 開頭）';

  @override
  String get proActivateInvalidErr => '啟用碼無效、已過期或格式不正確，請核對後重試';

  @override
  String proActivatedSnack(String tier, String id) {
    return '已啟用 $tier（編號 $id）';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return '還沒有啟用碼？1 年 ¥4.9 / 永久 ¥9.9，點下方前往官方授權商城自動發卡；售後與需求客製可加 QQ 群 $group。';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return '還沒有啟用碼？歡迎透過 GitHub（$url）聯繫作者申請永久 Pro 啟用碼。';
  }

  @override
  String get proActivateBuyRowBtn => '購買啟用碼 · 查看 Pro 權益與價格';

  @override
  String get proClearLicenseBtn => '清除授權';

  @override
  String get proActivateNowBtn => '立即啟用';

  @override
  String get proTierFounder50 => '首發創世會員';

  @override
  String get proTierEarly100 => '創世早鳥會員';

  @override
  String get proTierEarly300 => '早鳥永久會員';

  @override
  String get proTierEarly500 => '搶先永久會員';

  @override
  String get proTierDefault => 'Pro 永久會員';

  @override
  String get speedQualityLatencyOnly => '僅完成延遲測試';

  @override
  String get speedQualityUltra => '極速（暢播 4K 原盤）';

  @override
  String get speedQualitySmooth => '流暢（輕鬆 1080p / 4K）';

  @override
  String get speedQualityGood => '良好（流暢 1080p）';

  @override
  String get speedQualitySlow => '偏慢（高碼率可能卡頓）';

  @override
  String get cacheStrategyInstant => '立即快取';

  @override
  String get cacheStrategyBalanced => '智慧均衡';

  @override
  String get cacheStrategyDeepWatch => '深度觀看後快取（預設）';

  @override
  String get cacheStrategyDisabled => '僅串流不快取';

  @override
  String get cacheStrategyInstantDesc => '起播即背景快取整部影片，適合高速 Wi-Fi 下反覆刷片';

  @override
  String get cacheStrategyBalancedDesc => '觀看 ≥ 5 秒或進度 ≥ 30% 時快取，避免誤滑浪費空間';

  @override
  String get cacheStrategyDeepWatchDesc => '觀看 ≥ 15 秒或進度 ≥ 60% 時快取，更節省儲存空間';

  @override
  String get cacheStrategyDisabledDesc => '僅即時串流播放，不佔用本機影片快取空間';

  @override
  String get cacheRetention1Day => '1 天';

  @override
  String get cacheRetention3Days => '3 天';

  @override
  String get cacheRetention7Days => '7 天（預設）';

  @override
  String get cacheRetention30Days => '30 天';

  @override
  String get cacheRetentionForever => '永久保留';

  @override
  String get cacheMaxSize2GbDefault => '2 GB（預設）';

  @override
  String get cacheTriggerAuto => '自動快取';

  @override
  String get cacheTriggerManual => '手動快取';

  @override
  String get cachePausedDownload => '已暫停下載';

  @override
  String get cacheCanceledDownload => '已取消下載';

  @override
  String get aiModeStrict => '嚴格限定現有';

  @override
  String get aiModePreferExisting => '優先現有 + 少量補充';

  @override
  String get aiModeFree => '自由產生';

  @override
  String get aiModeStrictDesc => '僅從已勾選分類的預設標籤中歸類，絕不自創標籤；無符合時不強行加標籤。';

  @override
  String get aiModePreferExistingDesc => '優先符合現有分類與標籤，僅在明顯缺少時補充 1~2 個新標籤。';

  @override
  String get aiModeFreeDesc => '完全由 AI 根據畫面和標題自由總結產生標籤。';

  @override
  String get portraitAutoClear1s => '1 秒';

  @override
  String get portraitAutoClear3s => '3 秒（預設）';

  @override
  String get portraitAutoClear5s => '5 秒';

  @override
  String get portraitAutoClear10s => '10 秒';

  @override
  String get portraitAutoClearNever => '永不隱藏';

  @override
  String get favIconHeart => '柔和愛心';

  @override
  String get favIconStar => '圓潤星標';

  @override
  String get favIconBookmark => '書籤絲帶';

  @override
  String get favIconDiamond => '璀璨菱鑽';

  @override
  String get favIconSparkle => '星芒閃爍';

  @override
  String get favIconCustom => '自訂圖示';

  @override
  String get favIconHidden => '隱藏圖示';

  @override
  String get edgeSpeedTiered => '分檔直條（推薦）';

  @override
  String get edgeSpeedCapsule => '蘋果粗膠囊條';

  @override
  String get edgeSpeedTieredDesc =>
      '清晰顯示 2x / 1.5x / 1.25x / 1x / 0.75x 五檔，盲操最直覺';

  @override
  String get edgeSpeedCapsuleDesc => '半透明窄膠囊填充條，較少遮擋畫面，調完 1 秒自動消失';

  @override
  String get edgeActionVariableSpeed => '多檔倍速條';

  @override
  String get edgeActionFixed2xLock => '固定 2 倍速（下滑鎖定）';

  @override
  String get edgeActionMenu => '開啟播放選單';

  @override
  String get edgeActionDeleteSlide => '刪除目前影片（下滑確認）';

  @override
  String get edgeActionFixed2xLockShort => '固定 2 倍速';

  @override
  String get edgeActionMenuShort => '播放選單';

  @override
  String get edgeActionDeleteSlideShort => '下滑刪除';

  @override
  String get edgeActionVariableSpeedDesc => '長按彈出 5 檔直向倍速條，上下滑選檔，放開即生效';

  @override
  String get edgeActionFixed2xLockDesc => '長按臨時 2x，滑到底部小鎖放開鎖定；原地放開恢復原速';

  @override
  String get edgeActionMenuDesc => '不區分邊緣，統一開啟播放選項選單';

  @override
  String get edgeActionDeleteSlideDesc => '長按在拇指旁浮現刪除氣泡，輕滑進入放開刪除；滑開或原地放開取消';

  @override
  String get videoFitContain => '適應畫面';

  @override
  String get videoFitCover => '鋪滿全螢幕';

  @override
  String get videoFitFill => '拉伸鋪滿';

  @override
  String get libBrowseFolder => '資料夾層級';

  @override
  String get libBrowseGrid2 => '雙欄海報網格';

  @override
  String get libBrowseGrid3 => '三欄緊湊網格';

  @override
  String get libBrowseList => '詳細清單';

  @override
  String get feedSourceAll => '全部影片';

  @override
  String get feedSourceLocalOnly => '僅本機庫';

  @override
  String get feedSourceNetworkOnly => '僅網路庫';

  @override
  String get feedSourceCustom => '自訂資料來源';

  @override
  String get feedSourceAllDesc => '混合刷取本機庫與網路庫的全部影片';

  @override
  String get feedSourceLocalOnlyDesc => '僅刷取本機與本機資料夾中的影片';

  @override
  String get feedSourceNetworkOnlyDesc => '僅刷取 SMB / WebDAV / 網路訂閱源中的影片';

  @override
  String get feedSourceCustomDesc => '僅刷取已勾選的具體資料來源';

  @override
  String get netThumbAlways => '始終自動擷取';

  @override
  String get netThumbCachedOnly => '隨選擷取（推薦）';

  @override
  String get netThumbDisabled => '關閉網路封面';

  @override
  String get netThumbAlwaysDesc => '瀏覽網路庫時自動擷取可見影片封面，播放時也會自動補擷';

  @override
  String get netThumbCachedOnlyDesc =>
      '瀏覽時不背景拉流，已快取/已下載或播放滿 3 秒自動儲存封面，省流量且不卡播放';

  @override
  String get netThumbDisabledDesc => '不自動擷取或儲存網路影片封面，僅顯示海報預留位置圖';

  @override
  String get thumbCacheCap1GbDefault => '1 GB（預設）';

  @override
  String get iosDestAsk => '每次下載時詢問';

  @override
  String get iosDestAskDesc => '每次下載前選擇儲存位置';

  @override
  String get iosDestPhotos => '系統相簿';

  @override
  String get iosDestPhotosDesc => '儲存後可在 iPhone「照片」App 中直接查看';

  @override
  String get iosDestFiles => '檔案 App · AIxPlayer';

  @override
  String get iosDestFilesDesc => '僅儲存在應用程式沙盒目錄，不自動加入系統相簿';

  @override
  String get iosDestPrivate => '僅 AIxPlayer 可見';

  @override
  String get iosDestPrivateDesc => '儲存在應用程式私有目錄，解除安裝應用程式將刪除影片';

  @override
  String get iosDestDialogTitle => '選擇下載儲存位置';

  @override
  String get iosDestRemember => '記住我的選擇';

  @override
  String get dupReasonFingerprint => '大小與頭尾指紋完全一致';

  @override
  String get dupReasonNameSize => '檔案大小與名稱完全一致';

  @override
  String get dupReasonSimilarTitle => '標準化片名相同（可能為不同畫質或副本）';

  @override
  String get updateErrRateLimited => '存取 GitHub 過於頻繁，請稍後重試';

  @override
  String updateErrHttp(String code) {
    return '檢查失敗（HTTP $code）';
  }

  @override
  String get updateErrNoVersion => '未讀取到遠端版本號';

  @override
  String get updateErrTimeout => '連線逾時，目前網路可能無法存取 GitHub';

  @override
  String get updateErrParse => '版本資訊解析失敗';

  @override
  String get updateErrNetwork => '網路異常，目前可能無法存取 GitHub';

  @override
  String get updateUnknownVersion => '未知版本';

  @override
  String get updateDlUnsupported => '目前平台不支援應用程式內下載安裝 APK';

  @override
  String get updateDlUnsupportedWeb => 'Web 平台不支援應用程式內下載安裝 APK';

  @override
  String updateDlFailedHttp(String code) {
    return '下載失敗（HTTP $code）';
  }

  @override
  String get updateDlEmptyFile => '下載檔案為空';

  @override
  String get updateDlCanceled => '已取消下載';

  @override
  String get privacyBiometricReason => '請驗證指紋或臉部以解鎖 AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer 已鎖定';

  @override
  String get privacyLockSubtitle => '請輸入 PIN 碼或使用生物辨識解鎖';

  @override
  String get privacyPinHint => '輸入 PIN 碼';

  @override
  String get privacyPinWrong => 'PIN 碼錯誤，請重試';

  @override
  String get privacyUnlockBtn => '解鎖';

  @override
  String get privacyBiometricBtn => '生物辨識解鎖';

  @override
  String get privacyVaultUnavailableWeb => 'Web 預覽模式不支援隱藏資料夾';

  @override
  String get defaultLocalSourceName => '本機媒體庫（預設）';

  @override
  String get defaultBrowserDownloadTag => '瀏覽器下載';

  @override
  String get folderHideInvalidPath => '無效的資料夾路徑';

  @override
  String get folderHideWebUnsupported => 'Web 預覽模式不支援操作本機系統相簿可見性';

  @override
  String get folderHideSimulated => '已標記為隱藏（非行動平台模擬成功）';

  @override
  String get folderUnhideDone => '已取消隱藏';

  @override
  String get folderHideCleared => '已清理隱藏狀態';

  @override
  String get folderHideNoNativeResult => '原生通道未回傳結果';

  @override
  String get folderHideIosHint =>
      'iOS 暫不支援透過 .nomedia 隱藏系統相簿，請在「設定」開啟應用程式隱私鎖 (Face ID)';

  @override
  String get folderHideRecorded => '已記錄隱藏目錄';

  @override
  String get folderUnhideRecorded => '已取消隱藏目錄';

  @override
  String get folderHideFailed => '無法修改資料夾隱藏狀態';

  @override
  String llmTestConnected(String code) {
    return '連線成功 (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return '服務回傳異常狀態碼：HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return '連線失敗：$error';
  }

  @override
  String get errNetworkOpenStream => '無法開啟網路影片串流';

  @override
  String get errNetworkEmptyStream => '空影片串流';

  @override
  String errSmbConnectFailed(String detail) {
    return 'SMB 連線失敗：$detail';
  }

  @override
  String get errSmbAuthFailed => 'SMB 驗證失敗，請檢查使用者名稱和密碼';

  @override
  String get errSmbShareNotFound => '找不到指定的 SMB 共用目錄';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'WebDAV 連線失敗：$detail';
  }

  @override
  String get errWebdavAuthFailed => 'WebDAV 驗證失敗，請檢查帳號密碼或權杖';

  @override
  String get errWebdavNotFound => 'WebDAV 路徑不存在（HTTP 404）';

  @override
  String errNfsConnectFailed(String detail) {
    return 'NFS 連線失敗：$detail';
  }

  @override
  String get errNfsMountFailed => 'NFS 掛載失敗，請檢查匯出路徑與權限';

  @override
  String get errSourceTimeout => '連線逾時，請檢查網路或伺服器位址';

  @override
  String errGenericFailed(String detail) {
    return '操作失敗：$detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing 搜尋';

  @override
  String get brwSiteBilibili => '嗶哩嗶哩';

  @override
  String get brwBookmarkRemoved => '已取消書籤收藏';

  @override
  String get brwBookmarkAdded => '已新增至書籤';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return '已新增至「$folder」分組';
  }

  @override
  String get brwSniffedTag => '瀏覽器嗅探';

  @override
  String get brwSniffedSourceName => '瀏覽器嗅探資源';

  @override
  String get brwSavedToNetworkLib => '已儲存至「資源庫 → 網路庫」';

  @override
  String get brwDailyLimitTitle => '今日下載次數已用完';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return '免費版每日可下載 $limit 次（今日已用 $usedToday/$limit 次），明日 0:00 自動重設。嗅探線上播放與收藏至網路庫不受次數限制，升級 Pro 即可解鎖無限次下載。';
  }

  @override
  String get brwViewProBenefits => '查看 Pro 權益';

  @override
  String brwDownloadStartedTo(String target) {
    return '開始下載至 $target…';
  }

  @override
  String get brwViewProgress => '查看進度';

  @override
  String brwDownloadedTo(String target) {
    return '已下載至 $target';
  }

  @override
  String get brwPlayNow => '立即播放';

  @override
  String brwDownloadInterrupted(String error) {
    return '下載中斷（可前往任務頁斷點續傳）：$error';
  }

  @override
  String get brwExportBookmarksDialogTitle => '匯出 Chrome 通用書籤檔案';

  @override
  String get brwBookmarksExported => '書籤已匯出（可直接匯入 Chrome/Edge）';

  @override
  String get brwBookmarksCopiedHtml => '已複製 Chrome 書籤 HTML 至剪貼簿';

  @override
  String get brwImportBookmarksDialogTitle => '匯入 Chrome / Edge 書籤 HTML 檔案';

  @override
  String get brwImportNoValidBookmarks => '未在檔案中解析到有效書籤';

  @override
  String brwBookmarksImportedCount(String count) {
    return '成功匯入 $count 筆新書籤';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return '書籤收藏（$count）';
  }

  @override
  String get brwImportBtn => '匯入';

  @override
  String get brwExportChromeBtn => '匯出 Chrome';

  @override
  String brwAllCount(String count) {
    return '全部 ($count)';
  }

  @override
  String get brwUngrouped => '未分組';

  @override
  String get brwBookmarksEmpty => '尚無書籤，瀏覽網頁時點選網址列星號即可收藏';

  @override
  String get brwBookmarkFolderEmpty => '目前分組尚無書籤';

  @override
  String get brwMoveFolderTooltip => '移動分組';

  @override
  String brwHistorySheetTitle(String count) {
    return '瀏覽記錄（$count）';
  }

  @override
  String get brwClearAll => '一鍵清空';

  @override
  String get brwHistoryEmpty => '尚無瀏覽記錄';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Eruda 執行失敗：$error';
  }

  @override
  String get brwOpenPageFirstForScript => '請先開啟一個網頁再執行指令碼';

  @override
  String brwScriptRanOnPage(String name) {
    return '已在目前頁面執行「$name」';
  }

  @override
  String get brwHome => '首頁';

  @override
  String get brwHomeSearchHint => '搜尋或輸入網址';

  @override
  String get brwGoTooltip => '前往';

  @override
  String get brwFrequentSites => '常用網站';

  @override
  String get brwMyBookmarks => '我的書籤';

  @override
  String get brwManageExport => '管理 / 匯出';

  @override
  String get brwNavBack => '上一頁';

  @override
  String get brwNavForward => '下一頁';

  @override
  String get brwStopLoading => '停止載入';

  @override
  String get brwMenuTooltip => '瀏覽器選單';

  @override
  String get brwMenuBookmarks => '書籤';

  @override
  String get brwMenuHistory => '瀏覽記錄';

  @override
  String get brwMenuDownloads => '下載任務';

  @override
  String get brwMenuUserscripts => 'Via 指令碼';

  @override
  String get brwAdblockOn => '去廣告：開';

  @override
  String get brwAdblockOff => '去廣告：關';

  @override
  String get brwAddBookmark => '新增書籤';

  @override
  String get brwReloadPage => '重新整理頁面';

  @override
  String get brwBackToHome => '回到首頁';

  @override
  String get brwAddressBarHint => '輸入網址或搜尋關鍵字';

  @override
  String get brwUnbookmarkTooltip => '取消收藏';

  @override
  String get brwBookmarkTooltip => '收藏書籤';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return '正在下載 ($count)：$title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return '正在下載 ($count)：$title · $size';
  }

  @override
  String get brwView => '查看';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return '頁面載入失敗：$desc ($type)';
  }

  @override
  String get brwReturnHome => '返回首頁';

  @override
  String brwFoundVideosCount(String count) {
    return '發現 $count 部影片';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '嗅探到 $count 部影片';
  }

  @override
  String get brwProbingDurationSize => '偵測時長與大小…';

  @override
  String get brwNoSniffedVideos => '暫未嗅探到可下載的影片資源';

  @override
  String get brwRenameFileTooltip => '修改檔案名稱';

  @override
  String get brwProbing => '偵測中…';

  @override
  String brwVariantHighest(String label) {
    return '$label (最高畫質)';
  }

  @override
  String get brwPlay => '播放';

  @override
  String get brwDownload => '下載';

  @override
  String get brwCustomFileNameTitle => '自訂檔案名稱';

  @override
  String get brwDownloadFileNameLabel => '下載檔案名稱（不含副檔名）';

  @override
  String get brwSelectedFileEmpty => '所選檔案內容為空';

  @override
  String brwScriptImported(String name) {
    return '已匯入指令碼：$name';
  }

  @override
  String brwImportFailed(String error) {
    return '匯入失敗：$error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Via / 使用者指令碼管理 ($count)';
  }

  @override
  String get brwErudaTitle => '頁面偵錯器（Eruda）';

  @override
  String get brwErudaSubtitle => 'CDN 按需載入（0 體積增量），開啟後顯示懸浮偵錯球';

  @override
  String get brwRun => '執行';

  @override
  String get brwPasteUserscriptLabel => '貼上 JS 使用者指令碼（支援 // ==UserScript==）';

  @override
  String get brwImportFile => '匯入檔案';

  @override
  String get brwAddScript => '新增指令碼';

  @override
  String brwConsoleLogsTitle(String count) {
    return '主控台日誌 ($count)';
  }

  @override
  String get brwConsoleLogsEmpty => '尚無日誌（網頁 console 輸出和指令碼錯誤會顯示在這裡）';

  @override
  String get brwEditScriptTitle => '編輯指令碼';

  @override
  String get brwScriptNameLabel => '指令碼名稱';

  @override
  String get brwScriptMatchesLabel => '符合規則（逗號分隔，如 *://*/*）';

  @override
  String get brwScriptCodeLabel => 'JS 程式碼';

  @override
  String get brwNameLabel => '名稱';

  @override
  String get brwFolderInputLabel => '分組（留空為未分組，或輸入新分組名）';

  @override
  String get brwMoveBookmarkFolderTitle => '移動書籤分組';

  @override
  String get brwFolderNameInputLabel => '分組名稱（留空為未分組）';

  @override
  String get brwOpenWindowTitle => '開啟視窗';

  @override
  String get brwCloseWindowTooltip => '關閉視窗';

  @override
  String get feedModeSequential => '順序播放';

  @override
  String get feedModeListLoop => '清單循環';

  @override
  String get feedModeSingleLoop => '單片循環';

  @override
  String get feedModeShuffleNoRepeat => '無重複隨機';

  @override
  String get feedModeSmartRecommend => '智慧推薦';

  @override
  String get feedModeUnwatchedRecommend => '未看推薦';

  @override
  String get feedDefaultLocalSourceName => '本機媒體庫 (預設)';

  @override
  String get feedAiNotConfiguredTitle => '尚未設定 AI';

  @override
  String get feedAiNotConfiguredContent => '尚未設定 AI，請先前往設定進行配置';

  @override
  String get feedAiGoToSettingsBtn => '去設定';

  @override
  String get feedIntroTitle => '刷片小提示';

  @override
  String get feedIntroContent =>
      '· 長按螢幕可隨時設定「刷片內容來源」（支援精確至本機或 NAS 資料夾）、倍速、影片詳情、亮度與 200% 音量增益。\n· 按住加速並下滑至底部鎖區可鎖定/解鎖倍速。';

  @override
  String get feedIntroDontShowAgain => '不再提示';

  @override
  String get feedIntroConfirm => '確認';

  @override
  String get feedLocalCacheDeleted => '已刪除本機快取';

  @override
  String get feedLocalCacheStarted => '已開始背景快取至本機';

  @override
  String get feedAlreadyDownloadedPermanent => '該影片已永久下載至本機';

  @override
  String get feedPromotingCacheToDownload => '正在將本機快取轉存為永久下載…';

  @override
  String feedPromotedToDestination(String dest) {
    return '已轉存至 $dest';
  }

  @override
  String get feedPromoteFailedRetry => '轉存失敗，請重試';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return '已開始永久下載至 $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return '已為您定位至 $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'AI 智慧推薦串流';

  @override
  String get feedProSmartRecommendDesc =>
      'AI 智慧推薦串流將在 Pro 版本中開放。目前順序、清單循環、單片循環與無重複隨機播放皆免費可用。';

  @override
  String get feedProAiEnrichTitle => 'AI 識片與自動標籤';

  @override
  String get feedProAiEnrichDesc =>
      '多模態 AI 關鍵影格識片與自動標籤將在 Pro 版本中開放。手動標籤與本機 .nfo 解析皆維持免費使用。';

  @override
  String get feedCastSystemHint => '請在系統設定中開啟「無線投影 / 螢幕鏡像輸出」進行投放';

  @override
  String get feedAiEnriching => '正在辨識並產生標籤…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source完成：已產生 $count 個標籤';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return '識片/刮削失敗：$error';
  }

  @override
  String get feedDeletePermanentTitle => '確認徹底實體刪除？';

  @override
  String feedDeletePermanentContent(String title) {
    return '將永久刪除「$title」，SMB 遠端刪除不會進入資源回收筒，操作無法復原。';
  }

  @override
  String get feedDeletePermanentConfirmBtn => '徹底刪除';

  @override
  String feedDeleteMissingCleaned(String title) {
    return '檔案已不存在，已清理殘留記錄：$title';
  }

  @override
  String get feedDeleteMissingOrNoPerm => '刪除失敗：檔案不存在或沒有權限';

  @override
  String feedDeletePermanentDone(String title) {
    return '已徹底刪除：$title';
  }

  @override
  String feedDeleteFailed(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get feedTrashCanceled => '已取消清理，影片未被移動';

  @override
  String feedTrashFailed(String error) {
    return '清理失敗：$error';
  }

  @override
  String feedMovedToTrash(String title) {
    return '已移至回收桶：$title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return '復原失敗：$error';
  }

  @override
  String get feedUnfavoritedToast => '已取消收藏';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return '網路較慢 · 建議約 $speed，可長按快取';
  }

  @override
  String get feedNetworkSlowGeneric => '網路較慢 · 建議切換穩定網路或長按快取';

  @override
  String get feedVideoLoadFailed => '影片載入失敗';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return '影片載入失敗：$error';
  }

  @override
  String get feedNetworkPlayFailed => '目前無法播放網路影片，請檢查網路或確認伺服器在線後再試';

  @override
  String get feedReloadVideo => '重新載入';

  @override
  String get feedUnlockScreenTooltip => '解鎖螢幕';

  @override
  String get feedLockScreenTooltip => '鎖定螢幕';

  @override
  String get feedSpeedLabel => '倍速';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'AI 推薦 · $reason';
  }

  @override
  String get feedNoPlayableVideo => '暫無可播放影片';

  @override
  String get feedSourceSummaryAll => '全部影片（本機 + 網路）';

  @override
  String get feedSourceSummaryCustomEmpty => '自訂（未勾選）';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return '自訂（$sources 來源 · $folders 資料夾）';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return '自訂（已選 $count 來源）';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return '自訂：$names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return '自訂：$names 等 $count 來源';
  }

  @override
  String get feedSourceListSeparator => '、';

  @override
  String get feedFolderRootName => '（根目錄）';

  @override
  String get feedSourceSheetTitle => '刷片內容來源';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return '選擇資料來源與資料夾（$selected/$total）';
  }

  @override
  String get feedSourceDeselectAll => '全不選';

  @override
  String get feedSourceNoConfigured => '尚無已設定的資料來源，請先前往「資源庫」掃描本機或新增網路來源。';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · 全部資料夾';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · 已限定 $count 個資料夾';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => '收合資料夾';

  @override
  String get feedSourceExpandFoldersTooltip => '依樹狀目錄多選資料夾';

  @override
  String get feedSourceCollapseAll => '全部收合';

  @override
  String get feedSourceExpandAll => '全部展開';

  @override
  String get feedSourceRestoreAllFolders => '恢復全部資料夾';

  @override
  String get feedOptFavoriteTapToCancel => '點選取消';

  @override
  String get feedOptNotFavorited => '未收藏';

  @override
  String get feedOptAiEnrichTitle => 'AI 識片 / 刮削標籤';

  @override
  String get feedOptCachedDeleteTitle => '已快取至本機 · 刪除快取';

  @override
  String get feedOptCacheToLocalTitle => '快取至本機';

  @override
  String get feedOptCachedBadge => '已快取';

  @override
  String get feedOptTempCleanableBadge => '暫存可清理';

  @override
  String get feedOptDownloadedTitle => '已永久下載至相簿';

  @override
  String get feedOptDownloadingTitle => '正在永久下載至相簿…';

  @override
  String get feedOptPromoteCacheTitle => '將快取轉存為永久下載';

  @override
  String get feedOptDownloadPermanentTitle => '下載至相簿（永久保存）';

  @override
  String get feedOptDownloadedBadge => '已下載';

  @override
  String get feedOptDownloadingBadge => '下載中';

  @override
  String get feedOptQuickPromoteBadge => '秒轉存';

  @override
  String get feedOptExemptCleanBadge => '不受清理';

  @override
  String get feedOptVideoDetailsTitle => '影片詳情';

  @override
  String get feedOptVideoDetailsTrailing => '編碼 / 解析度 / 位元率';

  @override
  String get feedOptBrightnessTitle => '提高亮度';

  @override
  String get feedOptResetDefault => '恢復預設';

  @override
  String get feedOptVolumeTitle => '提高音量';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent%（增益）';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return '$percent% 增益';
  }

  @override
  String get feedOptVideoFitTitle => '畫面比例';

  @override
  String get feedOptVideoZoomTitle => '畫面縮放';

  @override
  String get feedOptPlaybackOrderTitle => '播放順序';

  @override
  String get feedOptCastTitle => '投影';

  @override
  String get feedOptCastTrailing => '無線投影設定';

  @override
  String get feedOptAudioOnlyTitle => '聽影片';

  @override
  String get feedOptAudioOnlyOnTrailing => '已開啟（點選關閉）';

  @override
  String get feedOptAudioOnlyOffTrailing => '省電熄屏/背景聽音';

  @override
  String get feedOptClearScreenTitle => '清屏播放';

  @override
  String get feedOptRotateScreenTitle => '旋轉螢幕';

  @override
  String get feedOptClearScreenOffTrailing => '隱藏按鈕與文字';

  @override
  String get feedDetailsSourceLocal => '本機媒體庫';

  @override
  String get feedDetailsSourceSmb => 'SMB 區域網路共用';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV 遠端庫';

  @override
  String get feedDetailsSourceNfs => 'NFS 區域網路共用';

  @override
  String get feedDetailsSourceRemoteFeed => '網路訂閱 / 嗅探串流';

  @override
  String get feedDetailsSourceScript => '擴充來源';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return '影片 $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return '音訊 $rate';
  }

  @override
  String get feedDetailsFieldTitle => '標題';

  @override
  String get feedDetailsFieldContainer => '封裝格式';

  @override
  String get feedDetailsFieldVideoCodec => '影片編碼';

  @override
  String get feedDetailsFieldAudioCodec => '音訊編碼';

  @override
  String get feedDetailsFieldResolution => '解析度';

  @override
  String get feedDetailsFieldFps => '影格率';

  @override
  String get feedDetailsFieldBitrate => '位元率';

  @override
  String get feedDetailsFieldDuration => '時長';

  @override
  String get feedDetailsFieldSize => '檔案大小';

  @override
  String get feedDetailsFieldSource => '來源';

  @override
  String get feedDetailsFieldPath => '路徑 / 位址';

  @override
  String get feedSpeedPickerTitle => '播放倍速';

  @override
  String get feedSpeedNormal1x => '1.0x 正常';

  @override
  String get feedZoomRestoredToast => '恢復畫面';

  @override
  String feedZoomPercentToast(String pct) {
    return '畫面 $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => '已恢復 1 倍速';

  @override
  String get feedSpeedLocked2xToast => '已鎖定 2 倍速';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return '已切換為 $speed';
  }

  @override
  String get feedZoomResetButton => '還原';

  @override
  String get feedDeleteReleaseConfirm => '放開刪除';

  @override
  String get feedDeleteSlideInHint => '滑入刪除';

  @override
  String get feedSpeedReleaseRestore1x => '放開恢復 1 倍速';

  @override
  String get feedSpeedReleaseLock2x => '放開鎖定 2 倍速';

  @override
  String get feedSpeedSlideDownLock2x => '下滑至此處鎖定 2 倍速';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return '上下滑選檔 · 放開生效 $speed';
  }

  @override
  String get setFavIconTitle => '收藏圖示樣式';

  @override
  String get setFavIconBuiltinSection => '內建柔和圖示';

  @override
  String get setFavIconCustomSection => '自訂匯入圖示';

  @override
  String get setFavIconCustomFeatureName => '自訂收藏圖示';

  @override
  String get setFavIconCustomProDesc =>
      '匯入本機圖片作為收藏圖示將在 Pro 版本中開放。內建多種精緻圖示樣式皆可免費使用。';

  @override
  String get setFavIconWebUnsupported => 'Web 預覽暫不支援本機圖片匯入';

  @override
  String get setFavIconPickerTitle => '選擇自訂收藏圖示';

  @override
  String get setFavIconImportedSnack => '已匯入並套用自訂收藏圖示';

  @override
  String get setFavIconImportRowTitle => '從相簿匯入圖示（PNG / JPG）';

  @override
  String get setFavIconImportSelectedSub => '已匯入自訂圖示，點選可重新選擇';

  @override
  String get setFavIconImportEmptySub => '推薦使用透明背景 PNG 圖示';

  @override
  String get setFavIconClearRestore => '清除自訂圖示並恢復預設';

  @override
  String get setFavIconDisplayModeSection => '顯示模式';

  @override
  String get setFavIconHiddenSub => '不在播放介面顯示收藏圖示，長按選單顯示收藏狀態，直向雙擊切換並彈出文字提示';

  @override
  String get setGestureTitle => '手勢設定';

  @override
  String get setGesturePortraitSection => '直向刷片模式';

  @override
  String get setGestureLandscapeSection => '全螢幕橫向模式';

  @override
  String get setGestureVerticalSection => '垂直滑動調整（左 1/4 · 右 1/4）';

  @override
  String get setGestureLeftBrightnessTitle => '左邊垂直滑動調整亮度';

  @override
  String get setGestureLeftBrightnessSub => '螢幕左側 1/4 上下滑調整亮度（5%~100%）';

  @override
  String get setGestureRightVolumeTitle => '右邊垂直滑動調整音量';

  @override
  String get setGestureRightVolumeSub => '螢幕右側 1/4 上下滑調整音量（0%~200%）';

  @override
  String get setGestureEdgeSection => '長按側邊功能（經典模式 · 左 1/4 / 右 1/4）';

  @override
  String get setGestureLeftEdgeTitle => '左側邊緣長按';

  @override
  String get setGestureLeftEdgeSheetTitle => '左側邊緣長按功能';

  @override
  String get setGestureRightEdgeTitle => '右側邊緣長按';

  @override
  String get setGestureRightEdgeSheetTitle => '右側邊緣長按功能';

  @override
  String get setGestureQuickBothVariable => '兩側多檔倍速';

  @override
  String get setGestureQuickBothFixed2x => '兩側固定 2x';

  @override
  String get setGestureSpeedBarSection => '長按側邊倍速條樣式';

  @override
  String get setGestureClassicTitle => '經典刷片手勢';

  @override
  String get setGestureClassicSub => '單擊暫停/播放 · 雙擊收藏 · 長按開啟播放選單';

  @override
  String get setGestureDouyinTitle => '抖音精選模式';

  @override
  String get setGestureDouyinSub => '單擊顯隱進度條與標題 · 雙擊暫停/播放 · 長按倍速播放';

  @override
  String get setVideoFitTitle => '畫面比例與鋪滿';

  @override
  String get setVideoFitLandscapeSection => '全螢幕橫向模式（預設推薦：鋪滿全螢幕）';

  @override
  String get setVideoFitPortraitSection => '直向刷片模式（預設推薦：適應畫面）';

  @override
  String get setVideoFitContainTitle => '適應畫面（原始比例）';

  @override
  String get setVideoFitContainSub => '完整保留畫面內容，比例不符時可能留黑邊';

  @override
  String get setVideoFitCoverTitle => '鋪滿全螢幕（等比裁切）';

  @override
  String get setVideoFitCoverSub => '等比放大填滿螢幕消除黑邊，邊緣會輕微裁切';

  @override
  String get setVideoFitFillTitle => '拉伸鋪滿（強制填滿）';

  @override
  String get setVideoFitFillSub => '畫面無裁切鋪滿螢幕，比例不同時可能輕微變形';

  @override
  String get setNetFeedTitle => '網路訂閱與 WebDAV 設定';

  @override
  String get setNetFeedSavedSnack => '網路訂閱與 WebDAV 設定已儲存';

  @override
  String get setNetFeedIntro =>
      '為 M3U/JSON 訂閱源與遠端串流媒體設定全域預設請求標頭與重新整理原則。單一來源可獨立覆寫這些參數。';

  @override
  String get setNetFeedUaLabel => '預設 User-Agent（可選）';

  @override
  String get setNetFeedRefererLabel => '預設 Referer（防盜連，可選）';

  @override
  String get setNetFeedRefreshTitle => '訂閱自動重新整理週期';

  @override
  String setNetFeedRefreshSub(String hours) {
    return '每 $hours 小時檢查更新';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours 小時';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days 天';
  }

  @override
  String get setNetCacheTitle => '網路快取設定';

  @override
  String get setNetCacheThumbClearedSnack => '已清空影片封面快取';

  @override
  String get setNetCacheClearedSnack => '已清空網路影片快取';

  @override
  String get setNetCacheStrategySheetTitle => '網路影片快取原則';

  @override
  String get setNetCacheThumbPolicySheetTitle => '網路影片封面擷取原則';

  @override
  String get setNetCacheRetentionSheetTitle => '網路快取保留時間';

  @override
  String get setNetCacheThumbCapSheetTitle => '封面快取上限';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack => '已更新預覽圖子目錄，重新掃描網路庫後生效';

  @override
  String get setNetCacheMaxSizeSheetTitle => '網路快取容量上限';

  @override
  String get setNetCacheIosLocTitle => 'iOS 下載儲存位置';

  @override
  String get setNetCacheStorageSection => '儲存佔用與清理';

  @override
  String get setNetCacheUsageTitle => '網路影片快取佔用';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return '已佔用 $size（$count 部影片）· 上限 $cap';
  }

  @override
  String get setNetCacheTasksTitle => '快取任務與進度';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count 個進行中';
  }

  @override
  String get setNetCacheTasksViewList => '查看清單';

  @override
  String get setNetCachePolicySection => '自動快取原則與保留規則';

  @override
  String get setNetCacheStrategyTitle => '快取觸發原則';

  @override
  String get setNetCacheRetentionTitle => '快取保留時間';

  @override
  String get setNetCacheMaxSizeTitle => '快取容量上限';

  @override
  String get setNetCacheThumbPolicyTitle => '網路影片封面擷取';

  @override
  String get setNetCacheSidecarTitle => '優先讀取 NAS 現成預覽圖';

  @override
  String get setNetCacheSidecarSub => '掃描時自動符合同目錄及預覽子目錄的同名圖片，未命中時依上方原則處理';

  @override
  String get setNetCacheRemoteFolderTitle => '預覽圖子目錄名';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return '目前已佔 $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      '多個目錄名用逗號分隔。掃描影片目錄時，會優先符合同目錄及這些子目錄中的同名 JPG/PNG/WebP 預覽圖。';

  @override
  String get setNetCacheRestoreDefault => '恢復預設';

  @override
  String get setPlaybackTitle => '播放與顯示設定';

  @override
  String get setPlaybackImmersiveSection => '沉浸式全螢幕觀看';

  @override
  String get setPlaybackImmersiveTitle => '沉浸式全螢幕觀看（隱藏狀態列）';

  @override
  String get setPlaybackImmersiveSub =>
      '刷片、資源庫與瀏覽器播放影片時自動隱藏頂部狀態列（時間、電量等），從頂部邊緣下滑可暫時查看';

  @override
  String get setPlaybackAutoClearSection => '直向自動清屏（經典刷片模式）';

  @override
  String get setPlaybackAutoClearDesc =>
      '經典模式下播放影片無操作達到設定時長後自動隱藏浮層與底部列，輕點螢幕可喚醒。';

  @override
  String get setPlaybackAutoClearCustomChip => '定時自動隱藏';

  @override
  String get setPlaybackAutoClearDelayLabel => '自動清屏延遲';

  @override
  String get setPlaybackAutoClearDelayHint => '例如：3';

  @override
  String get setPlaybackSecondsSuffix => '秒';

  @override
  String get setPlaybackAutoClearDelayHelper => '範圍 1 ~ 600 秒（預設 3 秒）';

  @override
  String get setPlaybackHideBottomBarTitle => '刷片時隱藏底部導覽列';

  @override
  String get setPlaybackHideBottomBarSub => '進入刷片頁即隱藏底部 4 個分頁，切影片不閃動';

  @override
  String get setPlaybackBottomBarWakeLabel => '底列喚起方式';

  @override
  String get setPlaybackWakeBackOnly => '僅返回鍵喚起';

  @override
  String get setPlaybackWakeTapOrBack => '輕點螢幕 / 返回鍵';

  @override
  String get setPlaybackWakeBackOnlyDesc => '輕點暫停/播放不彈出底列，僅按返回鍵時顯示底部 4 個分頁。';

  @override
  String get setPlaybackWakeTapOrBackDesc => '輕點暫停/喚出控制項或按返回鍵時顯示底部 4 個分頁。';

  @override
  String get setPlaybackAutoResumeSection => '自動續播（記住上次進度）';

  @override
  String get setPlaybackAutoResumeTitle => '開啟自動續播';

  @override
  String get setPlaybackAutoResumeSub => '再次開啟影片時自動跳至上次播放進度';

  @override
  String get setPlaybackResumeMinLabel => '觸發續播的最小時長';

  @override
  String get setPlaybackMinutesSuffix => '分鐘';

  @override
  String get setPlaybackResumeMinHelper => '填 0 表示不限時長（預設 ≥ 3 分鐘，避免短影片誤跳）';

  @override
  String get setPlaybackResumeToastTitle => '續播時右側輕提示';

  @override
  String get setPlaybackResumeToastSub => '跳轉後在右下角顯示簡短的「已為您定位至 XX:XX」提示';

  @override
  String get setPlaybackResumeSafeRule =>
      '安全規則：僅在上次已播 ≥ 10 秒，且剩餘 ≥ 15 秒（進度 < 95%）時觸發續播。';

  @override
  String get setPlaybackInfoSection => '畫面資訊提示';

  @override
  String get setPlaybackResBadgeTitle => '開播解析度提示';

  @override
  String get setPlaybackResBadgeSub =>
      '影片開播或切換時，在頂部顯示解析度（如 1920 x 1080），3 秒後自動消失';

  @override
  String get setPlaybackZoomResetTitle => '顯示縮放還原按鈕';

  @override
  String get setPlaybackZoomResetSub => '雙指放大畫面後顯示「還原」按鈕；關閉後仍可透過雙指輕點還原';

  @override
  String get setPlaybackVisualSection => '畫面與圖示';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return '直向 $portrait · 全螢幕 $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack => '已複製下載連結，請在瀏覽器中開啟';

  @override
  String setUpdateAvailableTitle(String tag) {
    return '發現新版本 $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return '目前版本：$version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes => '新版本已發布，直接覆蓋安裝即可保留現有媒體庫、標籤與書籤資料。';

  @override
  String get setUpdateIgnoreBtn => '忽略此版本';

  @override
  String get setUpdateLaterBtn => '稍後';

  @override
  String get setUpdateNowBtn => '立即更新';

  @override
  String get setUpdateCheckFailedTitle => '檢查更新失敗';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\n你可以稍後重試，或直接開啟國內下載頁（蒲公英）/ GitHub Releases 下載安裝包，也可以在 QQ 群檔案取得。';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub 下載';

  @override
  String get setUpdateMirrorDlBtn => '鏡像下載頁';

  @override
  String get setUpdateInstallLaunchFailed => '未能自動喚起系統安裝器，請改用瀏覽器下載安裝。';

  @override
  String get setUpdateDownloadingPct => '下載中…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return '正在下載 $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => '需要安裝權限';

  @override
  String get setUpdateDlFailedTitle => '更新下載失敗';

  @override
  String get setUpdateNeedsPermBody =>
      '安裝包已下載完成。\n\n請在系統設定中開啟「允許 AIxPlayer 安裝未知應用程式」，返回後點選「重試安裝」即可直接覆蓋升級。';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\n你也可以改用瀏覽器開啟下載頁。';
  }

  @override
  String get setUpdateNetworkErrorFallback => '網路異常';

  @override
  String get setUpdateRetryInstallBtn => '重試安裝';

  @override
  String get setStatsTitle => '觀影偏好與統計報告';

  @override
  String get setStatsPeriodDay => '日';

  @override
  String get setStatsPeriodWeek => '週';

  @override
  String get setStatsPeriodMonth => '月';

  @override
  String get setStatsPeriodYear => '年';

  @override
  String get setStatsPeriodCustom => '自訂';

  @override
  String get setStatsWindowAll => '全部歷史累計';

  @override
  String setStatsWindowYear(String year) {
    return '$year 年';
  }

  @override
  String get setStatsWindowCustom => '自訂時間段';

  @override
  String get setStatsAdvFilterTitle => '進階時間篩選';

  @override
  String get setStatsQuickRanges => '快捷時間段';

  @override
  String get setStatsYesterday => '昨天';

  @override
  String get setStatsLast7Days => '近 7 天';

  @override
  String get setStatsLast30Days => '近 30 天';

  @override
  String get setStatsLastMonth => '上個月';

  @override
  String get setStatsLastYear => '去年';

  @override
  String get setStatsDatePickerHelp => '選擇任意幾天 / 幾週 / 幾個月';

  @override
  String get setStatsCustomRangeBtn => '自訂日期範圍（可跨日 / 週 / 月）';

  @override
  String get setStatsDurZeroMin => '0 分鐘';

  @override
  String setStatsDurMin(String mins) {
    return '$mins 分鐘';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours 小時';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours 小時 $mins 分';
  }

  @override
  String get setStatsAdvFilterTooltip => '進階篩選（自訂日期範圍）';

  @override
  String get setStatsPeriodHint => '依影片最近觀看時間歸入對應週期 · 點選日期可進階篩選';

  @override
  String get setStatsHeroAllLabel => '估算累計觀影時長';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return '$period內估算觀影時長';
  }

  @override
  String get setStatsMetricPlays => '累計播放';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count 次';
  }

  @override
  String get setStatsMetricCompletion => '平均完播';

  @override
  String get setStatsMetricFavRatio => '收藏佔比';

  @override
  String get setStatsRankTitle => '影片播放排行（點選直接播放）';

  @override
  String get setStatsRankRewatched => '最常重溫';

  @override
  String get setStatsRankLongest => '耗時最長';

  @override
  String get setStatsRankRecent => '近期觀看';

  @override
  String get setStatsRankEmptyAll => '尚無觀影記錄，去刷幾部影片後再來看看吧';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return '$period內尚無觀影記錄';
  }

  @override
  String get setStatsRankPlayerTitle => '觀影排行';

  @override
  String get setStatsLibraryTitle => '片庫組成與容量';

  @override
  String get setStatsNetworkLibLabel => '網路庫 (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count 部 · $size';
  }

  @override
  String get setStatsCatRankTitle => '偏好分類排行';

  @override
  String get setStatsCatRankSub => '綜合播放次數、完播率與收藏權重計算';

  @override
  String get setStatsCatRankEmpty => '尚無足夠觀影與分類資料';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% 符合';
  }

  @override
  String get setStatsTagRankTitle => '高頻偏好標籤 Top 8';

  @override
  String get setStatsTagRankEmpty => '尚無標籤觀影記錄';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count 部)';
  }

  @override
  String get setStatsUngrouped => '未分組';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '播放 $plays 次 · 耗時 $watch · 完播 $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack => 'PIN 碼儲存失敗，請檢查系統安全儲存權限';

  @override
  String get setPinSavedSnack => '已加密儲存 PIN 碼並開啟應用程式鎖';

  @override
  String get setLlmTestingStatus => '正在測試介面連通性…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return '已是最新版本（$version）';
  }

  @override
  String get setUpdateNetworkRetryFallback => '網路異常，請稍後重試';

  @override
  String get setLangSectionTop20 => '常用語言（前 20 · 精校）';

  @override
  String get setLangSectionExtended => '更多語言（擴充支援）';

  @override
  String get setGestureShortClassic => '經典刷片';

  @override
  String get setGestureShortDouyin => '抖音精選';

  @override
  String get setStartupTabTitle => '預設啟動頁面';

  @override
  String setStartupTabSub(String tab) {
    return '下次啟動 App 時預設開啟：$tab';
  }

  @override
  String get setFeedSourceAllSummary => '全部影片（本機 + 網路）';

  @override
  String get setFeedSourceCustomEmpty => '自訂（未勾選）';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return '自訂（$sources 來源 · $folders 資料夾）';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return '自訂（已選 $sources 來源）';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return '自訂：$names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return '自訂：$names 等 $count 來源';
  }

  @override
  String get setAiHelpTitle => '支援的協定與模型說明';

  @override
  String get setAiHelpS1Title => '1. 介面協定';

  @override
  String get setAiHelpS1Body =>
      '使用標準 OpenAI 相容 Chat Completions 協定：\n• 測試連通性：GET <Base URL>/models\n• 識片/搜片/推薦：POST <Base URL>/chat/completions\n• 驗證方式：Authorization: Bearer <API Key>（本機服務可留空）';

  @override
  String get setAiHelpS2Title => '2. 模型要求（重要）';

  @override
  String get setAiHelpS2Body =>
      'AI 識片透過 image_url（data:image/jpeg;base64,...）提交關鍵影格，因此必須填寫支援圖片辨識（Vision / 多模態）的模型；純文字模型僅可用於語意搜片與推薦，無法辨識影片畫面。';

  @override
  String get setAiHelpS3Title => '3. 常見 Base URL 範例';

  @override
  String get setAiHelpS3Body =>
      '• Ollama（本機/區域網路）：http://192.168.1.100:11434/v1\n  常用視覺模型：qwen2.5-vl:7b、gemma3\n• LM Studio：http://192.168.1.100:1234/v1\n• Google AI Studio（Gemini 相容端點）：\n  https://generativelanguage.googleapis.com/v1beta/openai\n• 其他相容服務（vLLM、OpenAI、OpenRouter、矽基流動、通義千問相容模式等）：填寫以 /v1 結尾的 Base URL、對應 API Key 及視覺模型名稱。';

  @override
  String get setAiHelpS4Title => '4. 隱私說明';

  @override
  String get setAiHelpS4Body =>
      '僅在你主動觸發 AI 識片、搜片或推薦時，才會向你填寫的介面傳送擷取畫面或中繼資料；使用區域網路位址時資料不會上傳公網。';

  @override
  String setThemeLockedFeatureName(String name) {
    return '$name 主題';
  }

  @override
  String get setThemeLockedProDesc =>
      '免費版內建「iOS 深色 / iOS 淺色 / 極光青」3 套基礎主題；其餘 7 套精選高顏值主題將在 Pro 版本中開放。';

  @override
  String get setSectionAdvanced => '進階功能';

  @override
  String get setAutoPlayEnterFeedTitle => '進入刷片自動播放';

  @override
  String get setAutoPlayEnterFeedSub => '關閉後進入或切回刷片頁時保持暫停，防止公共場合突然出聲';

  @override
  String get setFeedSourceTitle => '刷片內容來源';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return '直向 $portrait · 全螢幕 $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => '沉浸全螢幕 · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return '清屏 $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return '續播 ≥$min 分鐘';
  }

  @override
  String get setPlaybackResumeAnyShort => '續播 不限時長';

  @override
  String get setPlaybackResumeOffShort => '已關閉續播';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return '已佔用 $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => '網路來源與擴充指令碼';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'M3U/JSON 預設請求標頭與每 $hours 小時重新整理';
  }

  @override
  String get setSectionStats => '觀影統計與偏好';

  @override
  String get setStatsEntryTitle => '觀影偏好與時長報告';

  @override
  String get setStatsEntrySub => '查看累計觀影時長、完播率、最愛分類與高頻標籤排行';

  @override
  String get setStatsProFeatureName => '觀影偏好與時長統計報告';

  @override
  String get setStatsProDesc => '累計觀影時長、偏好排行與片庫資料分析報告將在 Pro 版本中開放。';

  @override
  String get setAiHelpEntrySub => '查看 OpenAI 相容協定、視覺模型要求與常見 Base URL 範例';

  @override
  String get setAiModelLabel => '模型名稱';

  @override
  String get setAiApiKeyLabel => 'API Key（可選）';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key（可選 · 優先刮削影視海報與標籤）';

  @override
  String get setAiTmdbKeyHint => '留空則優先讀取本機 .nfo，未命中時走 AI 識片';

  @override
  String get setAiStrategyTitle => 'AI 分類與標籤策略';

  @override
  String get setAiCategoryMgrTitle => '分類與標籤管理';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats 個分類 · $tags 個 AI 可用標籤（支援批次建立）';
  }

  @override
  String get setSectionCommunityPro => '交流群與 Pro 授權';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · 已啟用';

  @override
  String get setProActivateTileTitle => '啟用 AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier（編號 $id）';
  }

  @override
  String get setProActivateTileSub => '輸入離線啟用碼（AIX-...），解鎖全部進階功能';

  @override
  String get setQqGroupTitle => 'AIxPlayer 官方 QQ 群';

  @override
  String setQqGroupSub(String group) {
    return '群號：$group（回報、交流、取得 Pro 啟用碼）';
  }

  @override
  String get setVersionLoading => '正在讀取版本資訊…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro（$tier）';
  }

  @override
  String get setLicenseProDebug => 'Pro（開發偵錯）';

  @override
  String get setLicenseFree => '免費版';

  @override
  String get setAppVersionTitle => '軟體版本';

  @override
  String get setVersionCopiedSnack => '已複製版本與環境資訊';

  @override
  String get setCheckUpdateTitle => '檢查更新';

  @override
  String get setCheckUpdateChecking => '正在檢查最新版本…';

  @override
  String get setCheckUpdateIdle => '自動背景檢查失敗靜默，僅手動檢查提示';

  @override
  String get setPinDialogTitle => '設定應用程式隱私 PIN 碼';

  @override
  String get setPinDialogLabel => '輸入 4～6 位數字 PIN';

  @override
  String get setPinDialogMinErr => '請輸入至少 4 位數字 PIN';

  @override
  String get libSizeFilterLabel => '大小';

  @override
  String get libSizeUnlimited => '不限';

  @override
  String get libSizeFilterTitle => '篩選檔案大小';

  @override
  String get libSizeRangeInvalid => '範圍無效';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '命中 $matched / $total';
  }

  @override
  String get libSizeQuickRanges => '快捷範圍';

  @override
  String get libSizeDragToAdjust => '拖曳調整範圍';

  @override
  String get libSizeNoLimit => '不限大小';

  @override
  String get libSizeExactInputHint => '精確輸入（留空表示不限）';

  @override
  String get libSizeMin => '最小';

  @override
  String get libSizeMax => '最大';

  @override
  String get libSizeMinGreaterThanMax => '最小值不能大於最大值';

  @override
  String get libSizeIncludeUnknown => '包含大小未知的影片';

  @override
  String get libSizeIncludeUnknownSub => '啟用大小範圍時，是否保留體積資訊為 0 的項目';

  @override
  String libSizeApplyMatched(String matched) {
    return '套用（命中 $matched）';
  }

  @override
  String get libSizeApplyUnlimited => '套用（不限）';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | 播放$count次';
  }

  @override
  String libColdExportCopied(String count) {
    return '已複製 $count 筆待 H.265 壓縮檔案路徑至剪貼簿';
  }

  @override
  String get libColdConfirmMoveTitle => '確認移至回收桶';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '你已勾選 $count 部影片（共 $size）。\n移至回收桶後仍可從待清理篩選中復原，確定執行？';
  }

  @override
  String get libColdConfirmMoveBtn => '確認移入';

  @override
  String get libColdConfirmEmptyTitle => '確認清空回收桶';

  @override
  String get libColdConfirmEmptyBody => '清空回收桶將永久刪除其中所有影片檔案，操作無法復原！確定繼續？';

  @override
  String get libColdEmptyConfirmBtn => '永久清空';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '已勾選 $selected / $total 部（$size）';
  }

  @override
  String get libColdEmptyState => '暫無長期吃灰的大體積影片，硬碟很健康！';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · 播放 $count 次 · $path';
  }

  @override
  String get libDupNoneFound => '未發現重複影片';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '精確重複 $exact 組（可省 $reclaim）· 疑似 $suspected 組';
  }

  @override
  String get libDupSelectExtras => '一鍵勾選多餘副本';

  @override
  String get libDupEmptyState => '太棒了，暫未掃描到重複影片！';

  @override
  String get libDupExactBadge => '精確重複';

  @override
  String get libDupSuspectedBadge => '疑似同片';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count 份';
  }

  @override
  String get libDupRecommendedKeep => '建議保留';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · 播放$count次 · $path';
  }

  @override
  String get libCleanupAssistantTitle => '硬碟瘦身助手';

  @override
  String get libColdEmptyTrashBtn => '清空回收桶';

  @override
  String libCleanupTabCold(String count) {
    return '冷門大檔案（$count）';
  }

  @override
  String libCleanupTabDup(String count) {
    return '重複影片（$count）';
  }

  @override
  String get libColdExportBtn => '匯出轉碼清單';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return '移至回收桶 ($count)';
  }

  @override
  String get libFolderGoUp => '返回上一層';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos 部影片 · $subs 個子資料夾 · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos 部影片 · $size';
  }

  @override
  String get libFolderAppOnlyBadge => '僅本App可見';

  @override
  String get libFolderActions => '資料夾操作';

  @override
  String get libFolderOpen => '開啟資料夾';

  @override
  String get libFolderPlayAll => '播放此資料夾全部影片';

  @override
  String get libFolderUnhideMenu => '取消隱藏（恢復相簿可見）';

  @override
  String get libFolderHideMenu => '鎖定隱藏（僅本 App 可見）';

  @override
  String get libAiSearchEx1 => '最近看過的收藏影片';

  @override
  String get libAiSearchEx2 => '超過10分鐘的科幻或動作片';

  @override
  String get libAiSearchEx3 => 'NAS裡適合下飯的搞笑影片';

  @override
  String get libAiSearchEx4 => '畫質高且帶海邊或旅行標籤的影片';

  @override
  String libAiSearchFailed(String error) {
    return 'AI 搜片失敗：$error';
  }

  @override
  String get libAiSearchAllIndexed => '目前範圍影片皆已建立索引';

  @override
  String libAiSearchBackfillDone(String count) {
    return '已完成 $count 部影片索引補全';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return '補全中斷：$error';
  }

  @override
  String get libAiSearchTitle => 'AI 語意搜片';

  @override
  String libAiSearchPlayAll(String count) {
    return '連播 ($count)';
  }

  @override
  String get libAiSearchHint => '用自然語言描述你想找的影片…';

  @override
  String get libAiSearchSubmit => '搜片';

  @override
  String get libAiSearchScopeAll => '全部片庫';

  @override
  String get libAiSearchScopeLocal => '僅本機庫';

  @override
  String get libAiSearchScopeNetwork => '僅網路庫 (NAS)';

  @override
  String get libAiSearchTryLabel => '試試這樣搜：';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'AI 語意解析 · 命中 $count 部';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return '本機離線意圖解析 · 命中 $count 部';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return '正在靜默補全索引 ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '還有 $count 部影片無簡介/標籤索引';
  }

  @override
  String get libAiSearchBackfillBtn => '補全前10部';

  @override
  String get libAiSearchEmpty => '找不到符合的影片，可以換個描述或先補全索引';

  @override
  String get libBadgeLocal => '本機';

  @override
  String libCachePromoteSuccess(String dest) {
    return '已轉存至 $dest（永久保存）';
  }

  @override
  String get libCachePromoteFailed => '轉存失敗，快取檔案可能已失效';

  @override
  String get libCacheTasksTitle => '下載與快取任務';

  @override
  String get libCacheClearFinished => '清除已完成';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return '下載 ($total) · $active 進行中';
  }

  @override
  String libCacheTabDownloads(String total) {
    return '下載 ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return '快取 ($total) · $active 進行中';
  }

  @override
  String libCacheTabCaches(String total) {
    return '快取 ($total)';
  }

  @override
  String libCountAll(String count) {
    return '全部 ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return '進行中 ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return '已完成 ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      '尚無永久下載任務\n影片儲存在 Movies/AIxPlayer，不受快取自動清理影響';

  @override
  String get libCacheEmptyDownloadsActive => '目前沒有進行中的下載任務';

  @override
  String get libCacheEmptyDownloadsCompleted => '尚無已完成的下載任務';

  @override
  String get libCacheEmptyCachesAll => '尚無暫存快取任務\n播放網路影片或長按「快取至本機」後將在此顯示即時進度';

  @override
  String get libCacheEmptyCachesActive => '目前沒有進行中的快取任務';

  @override
  String get libCacheEmptyCachesCompleted => '尚無已完成的快取任務';

  @override
  String get libCacheStatusQueued => '排隊等待中…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return '已下載 $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return '已暫停 · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return '已暫停 · 已下載 $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return '已完成 · $received';
  }

  @override
  String get libCacheStatusCancelled => '已取消';

  @override
  String libCacheStatusFailed(String error) {
    return '失敗：$error';
  }

  @override
  String get libCacheUnknownError => '未知錯誤';

  @override
  String get libCacheTooltipPause => '暫停下載';

  @override
  String get libCacheTooltipResume => '繼續下載';

  @override
  String get libCacheTooltipCancel => '取消下載';

  @override
  String get libCacheTooltipDeleteTask => '刪除任務';

  @override
  String get libCacheTooltipPromote => '轉為永久下載';

  @override
  String get libCacheTooltipPlayDownload => '播放下載影片';

  @override
  String get libCacheTooltipPlayCache => '播放快取影片';

  @override
  String get libTagBatchCreateCatsTitle => '批次建立分類組';

  @override
  String get libTagBatchCreateCatsSub => '支援換行、逗號或頓號分隔，一次建立多個分類組：';

  @override
  String get libTagBatchCreateCatsHint => '例如：題材, 風格, 人物\n或每行一個分類名稱';

  @override
  String get libTagCreateAction => '建立';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '已批次新增 $count 個分類組';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return '批次新增標籤至「$category」';
  }

  @override
  String get libTagBatchAddToCatSub =>
      '支援逗號、頓號、#號或換行分隔，一次匯入多個標籤（原在其他分類的標籤將自動移動至本分類）：';

  @override
  String get libTagBatchAddToCatHint => '例如：動作, 科幻, 懸疑\n或 #劇情 #高畫質';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '已新增 $count 個標籤至「$category」';
  }

  @override
  String get libTagRenameCatTitle => '重新命名分類';

  @override
  String get libTagCatNameLabel => '分類名稱';

  @override
  String libTagPickColorTitle(String category) {
    return '選擇「$category」色標';
  }

  @override
  String get libTagApplyTplTitle => '套用分類範本';

  @override
  String get libTagAiGenTplBtn => 'AI 產生範本';

  @override
  String get libTagTplMergeTitle => '追加合併至現有分類（推薦）';

  @override
  String get libTagTplMergeOnSub => '保留現有分類和標籤，僅補充範本中的新項目';

  @override
  String get libTagTplMergeOffSub => '將清空目前自訂分類並替換為所選範本';

  @override
  String libTagTplAppliedSnack(String title) {
    return '已套用「$title」範本';
  }

  @override
  String get libTagTplApplyBtn => '套用';

  @override
  String get libTagAiGenTplProName => 'AI 一鍵產生分類範本';

  @override
  String get libTagAiGenTplProDesc =>
      'AI 根據片庫內容智慧產生分類範本將在 Pro 版本中開放。內建範本與手動分類/標籤管理維持免費使用。';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return '已透過 AI 產生並合併 $count 個分類組';
  }

  @override
  String get libTagNeedAtLeastOneCat => '請先建立至少一個分類組';

  @override
  String libTagMoveSelectedTitle(String count) {
    return '將選取的 $count 個標籤移動至';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '已有 $count 個標籤';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '已移動 $count 個標籤';
  }

  @override
  String get libTagNeedTwoToMerge => '請至少選取 2 個標籤再合併';

  @override
  String libTagMergedSnack(String count, String target) {
    return '已將 $count 個標籤合併為 #$target';
  }

  @override
  String get libTagBatchDeleteTitle => '確認批次刪除標籤';

  @override
  String libTagBatchDeleteBody(String count) {
    return '將從分類和所有影片中移除選取的 $count 個標籤（不會刪除影片檔案本身）。確定繼續？';
  }

  @override
  String get libTagRemoveBtn => '移除';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '已清理 $count 個標籤';
  }

  @override
  String get libTagUngrouped => '未分組';

  @override
  String libTagSingleActionSub(String category, String count) {
    return '目前分類：$category · 關聯 $count 部影片';
  }

  @override
  String get libTagMoveToOtherCat => '移動至其他分類';

  @override
  String get libTagRenameSyncAll => '重新命名（同步所有影片）';

  @override
  String get libTagRemoveFromCatKeepUngrouped => '移出目前分類（保留在未分組）';

  @override
  String get libTagDeleteFromAllVideos => '從所有影片徹底移除';

  @override
  String get libTagRenameTitle => '重新命名標籤';

  @override
  String get libTagNewNameLabel => '新標籤名';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '已將 #$oldTag 重新命名為 #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '已將 #$tag 移出分類';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '已從所有影片移除 #$tag';
  }

  @override
  String get libTagAiPolicyTitle => 'AI 識片分類策略';

  @override
  String get libTagAiBuildTplShort => 'AI 建範本';

  @override
  String libTagCatGroupHeader(String count) {
    return '分類組 ($count)';
  }

  @override
  String get libTagTemplatesBtn => '範本';

  @override
  String get libTagBatchCreateShort => '批次新建';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count 個標籤 · 點選收合';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count 個標籤 · 點選展開';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return '已刪除分類「$category」';
  }

  @override
  String get libTagBatchAddTagsMenu => '批次新增標籤';

  @override
  String get libTagDeleteCatMenu => '刪除分類';

  @override
  String get libTagCatEmptyHint => '尚無標籤，點選下方按鈕批次新增';

  @override
  String get libTagBatchAddShort => '批次加標籤';

  @override
  String get libTagSearchHint => '搜尋標籤名…';

  @override
  String libTagFilterUngrouped(String count) {
    return '未分組 ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return '0影片空標籤 ($count)';
  }

  @override
  String get libTagSelectAllVisible => '全選目前';

  @override
  String get libTagEmptyFilter => '目前篩選下沒有標籤';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count 部影片';
  }

  @override
  String libTagSelectedCount(String count) {
    return '已選 $count 個';
  }

  @override
  String get libTagManagerTitle => '分類與標籤';

  @override
  String get libTagMultiSelectTooltip => '多選整理';

  @override
  String libTagPoolTab(String count) {
    return '標籤庫（$count）';
  }

  @override
  String get libTagMoveCatBtn => '移動分類';

  @override
  String get libTagMergeBtn => '合併';

  @override
  String get libTagCleanupBtn => '清理';

  @override
  String libTagParsedCount(String count) {
    return '辨識到 $count 項：';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return '合併 $count 個標籤';
  }

  @override
  String get libTagMergeDialogSub => '以下標籤將合併為一個統一標籤，並同步更新所有影片記錄：';

  @override
  String get libTagMergeTargetLabel => '合併後的目標標籤名';

  @override
  String get libTagMergeConfirmBtn => '確認合併';

  @override
  String get libTagAiTplEmptyErr => 'AI 未回傳有效分類結構，請補充描述後重試';

  @override
  String libTagAiTplGenFailed(String error) {
    return '產生失敗：$error';
  }

  @override
  String get libTagAiTplDialogTitle => 'AI 智慧產生分類方案';

  @override
  String get libTagAiTplDialogSub =>
      '輸入你的片庫類型或偏好（可留空，AI 會結合現有影片標題和標籤自動設計分類組與標籤）：';

  @override
  String get libTagAiTplDialogHint => '例如：二次元動畫與MMD、戶外露營Vlog、歐美科幻電影…';

  @override
  String get libTagAiTplGenerating => '產生中…';

  @override
  String get libTagAiTplGenAndMerge => '產生並合併';

  @override
  String get libSrcPasswordSavedKeep => '密碼（已儲存，留空保留）';

  @override
  String get libSrcPasswordKeepOrig => '密碼（留空保留原密碼）';

  @override
  String get libSrcPasswordKeep => '密碼（留空保留）';

  @override
  String get libSrcPasswordOptional => '密碼（可選）';

  @override
  String get libSrcNeedHost => '請先填寫主機 / IP 位址';

  @override
  String get libSrcFetchingShares => '正在取得共用資料夾清單…';

  @override
  String get libSrcNoSharesFound => '連線成功，但未發現可見共用資料夾，請手動輸入或檢查帳號權限';

  @override
  String libSrcSharesFound(String count) {
    return '發現 $count 個共用資料夾，請勾選';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count個共用)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return '已選擇共用：$share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '已選擇 $count 個共用：$shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return '取得共用清單失敗：$error';
  }

  @override
  String get libSrcFetchingExports => '正在取得 NFS 匯出清單…';

  @override
  String get libSrcNoExportsFound => '連線成功，但未發現可見匯出路徑，請手動輸入（如 /volume1/video）';

  @override
  String libSrcExportsFound(String count) {
    return '發現 $count 個匯出路徑，請選擇';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return '選擇 NFS 匯出路徑（$host）';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return '已選擇匯出：$exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return '取得匯出清單失敗：$error';
  }

  @override
  String get libSrcNeedHostAndExport => '請先填寫主機位址和匯出路徑';

  @override
  String get libSrcNeedExportPath => '請先填寫或瀏覽選擇匯出路徑';

  @override
  String get libSrcTestingNfs => '正在測試 NFS 連線…';

  @override
  String get libSrcTestNfsOk => '連線成功，NFS 匯出目錄可存取';

  @override
  String libSrcTestFailed(String error) {
    return '連線失敗：$error';
  }

  @override
  String get libSrcNeedWebDavUrl => '請先填寫 WebDAV 位址';

  @override
  String get libSrcTestingWebDav => '正在測試 WebDAV 連線…';

  @override
  String get libSrcDefaultWebDavName => 'WebDAV 雲端硬碟';

  @override
  String get libSrcTestWebDavOk => '連線成功，WebDAV 目錄可存取';

  @override
  String get libSrcCloudGuideTitle => '115 / 夸克 / 阿里雲端硬碟掛載步驟';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. 在電腦、NAS 或軟路由上部署 OpenList（AList）或 CloudDrive2，並登入你的 115 / 夸克 / 阿里雲端硬碟 / 百度網盤帳號。';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. 開啟 WebDAV 服務（OpenList 建議開啟「302 重定向」播放，直連雲端 CDN 不佔伺服器頻寬）。';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. 回到本視窗填入 http://區域網路IP:連接埠/dav 及 WebDAV 帳號密碼，點選「測試連線」驗證後儲存即可刷片。';

  @override
  String get libSrcCloudGuideNote =>
      '註：115 官方開放平台 API 目前暫停服務，透過 WebDAV 掛載是最穩定、無封號風險的方式。';

  @override
  String get libSrcNeedHostAndShare => '請先填寫主機位址並選擇共用資料夾';

  @override
  String get libSrcTestingConn => '正在測試連線…';

  @override
  String get libSrcTestSmbOk => '連線成功，共用目錄可存取';

  @override
  String get libSrcWebDemoDir => 'Web 示範目錄';

  @override
  String get libSrcPickLocalDirTitle => '選擇本機影片資料夾';

  @override
  String get libSrcDefaultLocalFolder => '本機資料夾';

  @override
  String get libSrcDefaultLocalDirName => '本機目錄';

  @override
  String get libSrcDefaultFeedName => '網路訂閱源';

  @override
  String get libSrcNeedNfsExport => '請先填寫或瀏覽選擇 NFS 匯出路徑';

  @override
  String get libSrcNeedSmbShare => '請先填寫或勾選共用資料夾';

  @override
  String get libSrcEditLocalTitle => '編輯本機目錄';

  @override
  String get libSrcEditNetworkTitle => '編輯網路資源';

  @override
  String get libAddLocalDir => '新增本機目錄';

  @override
  String get libAddNetworkResource => '新增網路資源';

  @override
  String get libSrcAddTitle => '新增資料來源';

  @override
  String get libSrcLocalFolderSeg => '本機資料夾';

  @override
  String get libSrcProtocolLabel => '協定類型';

  @override
  String get libSrcProtoWebDav => 'WebDAV（含雲端硬碟掛載）';

  @override
  String get libSrcProtoFeed => 'M3U / JSON 訂閱';

  @override
  String get libSrcDisplayNameLabel => '顯示名稱（可選）';

  @override
  String get libSrcWebDavUrlLabel => 'WebDAV 位址';

  @override
  String get libSrcUserOptionalLabel => '使用者名稱（可選）';

  @override
  String get libSrcCloudHintTitle => '看 115 / 夸克 / 阿里雲端硬碟 / 百度網盤？';

  @override
  String get libSrcCloudGuideBtn => '掛載說明';

  @override
  String get libSrcCloudHintSub =>
      '透過 OpenList / AList / CloudDrive2 掛載為 WebDAV 後填入上方網址（支援 302 直連播放）。';

  @override
  String get libSrcOpenListName => 'OpenList 雲端硬碟';

  @override
  String get libSrcCloudDrive2Name => 'CloudDrive2 雲端硬碟';

  @override
  String get libSrcHostRequiredLabel => '主機 / IP 位址 *';

  @override
  String get libSrcPortLabel => '連接埠';

  @override
  String get libSrcExportPathRequiredLabel => '匯出路徑 *';

  @override
  String get libSrcNfsExportHelper => 'NAS 需開啟「非特權連接埠」(insecure)；刪除/回收桶需 rw 權限';

  @override
  String get libSrcBrowseBtn => '瀏覽';

  @override
  String get libSrcSubdirOptionalLabel => '子目錄（可選）';

  @override
  String get libSrcFeedUrlLabel => '訂閱 URL';

  @override
  String get libSrcFeedFormatLabel => '訂閱格式';

  @override
  String get libSrcFeedFormatAuto => '自動辨識 (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'M3U / M3U8 清單';

  @override
  String get libSrcFeedFormatJson => '標準 JSON / 蘋果 CMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer（可選）';

  @override
  String get libSrcAllLocalVideosChip => '本機全部影片';

  @override
  String get libSrcLocalLibraryShort => '本機媒體庫';

  @override
  String get libSrcDirPathLabel => '目錄路徑';

  @override
  String get libSrcPickBtn => '選擇';

  @override
  String get libSrcSmbUserLabel => '使用者名稱（匿名留空）';

  @override
  String get libSrcShareRequiredLabel => '共用資料夾 *';

  @override
  String get libSrcShareHint => 'movies 或點右側多選';

  @override
  String get libSrcShareHelper => '點「瀏覽」可勾選多個共用，勿含 /';

  @override
  String get libSrcMultiShareRootHelper => '多共用模式下預設掃描各共用根目錄';

  @override
  String get libSrcDomainOptionalLabel => '工作群組 / 網域（可選）';

  @override
  String get libSrcTestConnBtn => '測試連線';

  @override
  String get libSrcSaveAndScanBtn => '儲存並掃描';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return '選擇共用資料夾（$host）';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '已選 $selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return '確定 ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Web 示範媒體庫';

  @override
  String libOfflineSourcesSuffix(String count) {
    return '（共 $count 個網路來源暫時離線）';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '已完成 $count 部影片的 AI 識片/刮削';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return '識片/刮削失敗：$error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '已快取 $count 部網路影片至本機';
  }

  @override
  String libBatchCacheFailed(String error) {
    return '快取失敗：$error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '已清除 $count 個本機快取';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '已恢復 $count 部影片';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return '已從回收桶復原 $count 部影片';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '已復原 $restored 部，$failed 部未復原，請檢查原目錄或同名檔案';
  }

  @override
  String get libRestoreCancelled => '已取消復原';

  @override
  String libRestoreFailed(String error) {
    return '復原失敗：$error';
  }

  @override
  String get libBatchDeletePermTitle => '確認永久刪除';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return '確定要永久刪除選取的 $count 部影片（共 $size）嗎？此操作無法復原。';
  }

  @override
  String get libPermDeleteBtn => '永久刪除';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '已永久刪除 $count 部影片';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '已移至回收桶：$count 部影片';
  }

  @override
  String get libCleanupCancelled => '已取消清理';

  @override
  String get libDeleteSourceTitle => '刪除資料來源';

  @override
  String libDeleteSourceBody(String name) {
    return '確定要移除資料來源「$name」嗎？\n這將清除該來源在媒體庫中的索引記錄，不會刪除裝置或 NAS 上的原始影片檔案。';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return '已移除資料來源「$name」';
  }

  @override
  String get libSourceEditConfig => '修改設定';

  @override
  String get libSourceRescan => '重新掃描';

  @override
  String get libSourceSpeedTest => '網路測速';

  @override
  String get libScanCancelledNote => '（已手動停止，保留已掃描內容）';

  @override
  String get libScanLimitNote => '（已達單次掃描上限，建議指定子目錄精準掃描）';

  @override
  String libScanSkippedNote(String count) {
    return '，略過 $count 個異常目錄';
  }

  @override
  String libScanRemovedNote(String count) {
    return '，已清理 $count 個失效記錄';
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
    return '掃描完成：在「$name」發現 $count 部影片$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return '掃描完成：在「$name」發現 $count 部影片，已清理 $removed 個失效記錄';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return '掃描完成：在「$name」發現 $count 部影片';
  }

  @override
  String libScanFailed(String error) {
    return '掃描失敗：$error';
  }

  @override
  String get libAllFilesAccessTitle => '開啟「所有檔案存取權限」';

  @override
  String get libAllFilesAccessBody =>
      '首次隱藏資料夾需要開啟「所有檔案存取權限」，僅需開啟一次，之後即可一鍵自動隱藏/復原任意資料夾。';

  @override
  String get libAllFilesAccessGrantBtn => '去開啟';

  @override
  String get libAllFilesAccessDeniedSnack => '未開啟「所有檔案存取權限」，已取消隱藏';

  @override
  String get libMigrateLegacyTitle => '遷移舊版私密影片？';

  @override
  String get libMigrateLegacyBody => '遷移後可從資源庫和刷片中直接播放，僅受現有應用程式鎖保護，不再單獨驗證身分。';

  @override
  String libMigrateLegacyDone(String count) {
    return '已遷移 $count 部影片至私密下載';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return '遷移未完成：$error';
  }

  @override
  String get libContinueBtn => '繼續';

  @override
  String get libLockHideShort => '鎖定隱藏';

  @override
  String get libIosMoveProDesc => '將相簿影片移至應用程式私有目錄。';

  @override
  String get libIosFilesAppName => '「檔案」App';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return '復原 $count 部影片至$dest？';
  }

  @override
  String libIosLockTitle(String count) {
    return '鎖定隱藏 $count 部影片？';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return '復原後影片會在$dest 中可見。';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return '復原後影片會在$dest 中可見。相簿將建立新的影片項目。';
  }

  @override
  String libIosLockBody(String size) {
    return '將匯入約 $size 的影片，校驗成功後由系統確認刪除原片。這也會影響 iCloud 和其他同步裝置。解除安裝 AIxPlayer 會刪除私密影片，請先備份。可取消後多選部分影片。';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return '已復原至$dest';
  }

  @override
  String get libIosMovedPrivateSnack => '已移至私密相簿，僅 AIxPlayer 可見';

  @override
  String libIosMoveFailedSnack(String error) {
    return '操作未完成，請重新整理資源庫核對：$error';
  }

  @override
  String get libIosLockFolderTitle => '鎖定隱藏整個資料夾？';

  @override
  String get libIosLockFolderBody =>
      '資料夾中的所有檔案都會從「檔案」App 移至 AIxPlayer，解除安裝應用程式會刪除這些檔案。請先備份。';

  @override
  String get libToggleFolderVisFailed => '切換資料夾可見性失敗';

  @override
  String libFolderHiddenSnack(String name) {
    return '已鎖定隱藏「$name」（僅本 App 可見）';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '已取消隱藏「$name」（已通知系統相簿重新掃描）';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return '已重新整理，新發現 $count 部本機影片';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return '本機媒體庫已是最新（共 $count 部影片）';
  }

  @override
  String get libNetRefreshFailed => '網路庫重新整理失敗，請檢查網路連線後重試';

  @override
  String libNetRefreshFailNote(String count) {
    return '，$count 個來源重新整理失敗';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return '網路庫已重新整理（共 $count 部影片$removed$failed）';
  }

  @override
  String get libCleanupProName => '重複影片偵測與硬碟瘦身助手';

  @override
  String get libCleanupProDesc =>
      '冷門大檔案分析與重複影片指紋查重清理將在 Pro 版本中開放。日常刪除與回收桶維持免費使用。';

  @override
  String libCleanupFailed(String error) {
    return '清理失敗：$error';
  }

  @override
  String get libIosUnknownLocalSource => '無法確認本機影片來源';

  @override
  String libIosDeletedCount(String count) {
    return '已刪除 $count 部影片';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '已刪除 $count 部，$failed 部未刪除，已保留記錄';
  }

  @override
  String get libLocalTrashEmpty => '本機回收桶為空';

  @override
  String get libEmptyLocalTrashTitle => '清空本機回收桶？';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return '將刪除全部本機待清理影片（共 $count 部，$size），包括目前篩選未顯示的項目。App 內檔案刪除後無法復原。系統會先確認相簿刪除，取消將停止本次全部清空。';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return '將刪除全部本機待清理影片（共 $count 部，$size），包括目前篩選未顯示的項目。App 內檔案刪除後無法復原。';
  }

  @override
  String get libConfirmEmptyBtn => '確認清空';

  @override
  String get libEmptyTrashCancelled => '已取消本次清空，所有影片皆已保留';

  @override
  String libEmptyTrashFailed(String error) {
    return '清空未完成：$error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '已清空 .swipe_trash，共釋放 $count 個檔案';
  }

  @override
  String libRestoredItemSnack(String title) {
    return '已復原：$title';
  }

  @override
  String get libAiSearchProName => 'AI 自然語言語意搜片';

  @override
  String get libAiSearchProDesc =>
      '跨庫 AI 語意搜片與重排將在 Pro 版本中開放。標題關鍵字搜尋與分類/標籤篩選皆維持免費使用。';

  @override
  String libViewSwitchedSnack(String mode) {
    return '檢視已切換：$mode';
  }

  @override
  String get libPickBrowseModeTitle => '選擇影片檢視配置';

  @override
  String get libSortNewestShort => '最近更新';

  @override
  String get libSortOldestShort => '最早更新';

  @override
  String get libSortNameAscShort => '名稱 A-Z';

  @override
  String get libSortNameDescShort => '名稱 Z-A';

  @override
  String get libSortSizeDescShort => '體積最大';

  @override
  String get libSortSizeAscShort => '體積最小';

  @override
  String get libSortDurationDescShort => '時長最長';

  @override
  String get libSortDurationAscShort => '時長最短';

  @override
  String get libSortLastPlayed => '最近觀看';

  @override
  String get libSortPlayCountDescShort => '瀏覽最多';

  @override
  String get libSortPlayCountAscShort => '瀏覽最少';

  @override
  String get libSortColdLargeShort => '冷門大檔案';

  @override
  String get libEmptyTrashIos => '回收桶為空';

  @override
  String get libEmptyTrashSwipe => '回收桶（.swipe_trash）為空';

  @override
  String get libEmptyUnwatched => '暫無未看過的影片';

  @override
  String get libEmptyDisliked => '暫無「不感興趣」的影片';

  @override
  String get libEmptyCached => '暫無已快取的網路影片';

  @override
  String libEmptySizeFilter(String range) {
    return '沒有符合目前檔案大小範圍（$range）的影片';
  }

  @override
  String get libEmptyTagFilter => '沒有符合目前分類/標籤篩選的影片';

  @override
  String get libEmptyNetwork => '暫無網路影片，支援 SMB / NFS / WebDAV（含雲端硬碟掛載）';

  @override
  String get libEmptyLocal => '暫無本機影片，點選右上角掃描或新增本機資料夾';

  @override
  String get libTagFilterSheetTitle => '分類與標籤篩選';

  @override
  String get libManageCatsBtn => '管理分類';

  @override
  String get libSearchCatOrTagHint => '搜尋分類或標籤…';

  @override
  String get libCatGroupSelected => '已選整組';

  @override
  String get libFilterWholeCat => '依整組篩選';

  @override
  String get libCatTagFilterChip => '分類/標籤';

  @override
  String libCatTagFilterChipCount(String count) {
    return '分類/標籤($count)';
  }

  @override
  String get libSortNewestOpt => '最近更新（日期倒序）';

  @override
  String get libSortOldestOpt => '最早更新（日期順序）';

  @override
  String get libSortSizeDescOpt => '體積由大至小';

  @override
  String get libSortSizeAscOpt => '體積由小至大';

  @override
  String get libSortNameAscOpt => '依名稱 A-Z';

  @override
  String get libSortNameDescOpt => '依名稱 Z-A';

  @override
  String get libSortDurationDescOpt => '時長由長至短';

  @override
  String get libSortDurationAscOpt => '時長由短至長';

  @override
  String get libSortPlayCountDescOpt => '最常看優先';

  @override
  String get libSortPlayCountAscOpt => '播放次數由少至多';

  @override
  String get libSortColdLargeOpt => '冷門大檔案優先';

  @override
  String get libCloseSortMenu => '關閉排序選單';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first（共 $count 個網路來源離線）';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\n目前顯示本機快取記錄，已快取影片仍可播放。';
  }

  @override
  String get libCheckingSourcesBtn => '檢測中';

  @override
  String get libSortModeTooltip => '排序方式';

  @override
  String get libClearFiltersBtn => '清除篩選';

  @override
  String get libRestoreToPhotosBtn => '復原至相簿';

  @override
  String get libRestoreBtn => '復原';

  @override
  String get libBatchClearCacheBtn => '清除快取';

  @override
  String get libBatchCacheSelectedBtn => '快取選取';

  @override
  String get libBatchAiEnrichBtn => 'AI 刮削';

  @override
  String get libIosMovingBanner => '正在遷移並校驗影片，請保持應用程式在前景';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode（點選切換 · 長按選配置）';
  }

  @override
  String get libSearchVideosHint => '搜尋影片…';

  @override
  String get libClearSearchTooltip => '清空搜尋';

  @override
  String get libMoreActionsTooltip => '更多操作';

  @override
  String libScanAllLocalDone(String count) {
    return '本機媒體庫掃描完成：發現 $count 部影片';
  }

  @override
  String get libMigrateLegacyMenu => '遷移舊版私密影片';

  @override
  String get libScanAllLocalMenu => '掃描本機全部影片';

  @override
  String get libCacheTasksMenu => '快取任務與進度';

  @override
  String get libManageSourceTooltip => '管理資料來源';

  @override
  String get libFilterUnwatched => '未看過';

  @override
  String get libFilterCached => '已快取';

  @override
  String get libEmptyLocalTrashTooltip => '清空本機回收桶';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return '正在掃描 WebDAV：已掃 $dirs 個目錄 · 發現 $videos 部影片 · 並行 $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return '正在掃描 $protocol：已掃 $dirs 個目錄 · 發現 $videos 部影片$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · 略過 $count';
  }

  @override
  String get libStopBtn => '停止';

  @override
  String get libAddNetworkSourceBtn => '新增網路來源';

  @override
  String get libCurrentFolderEmpty => '目前資料夾暫無影片';

  @override
  String get libBackToRootBtn => '返回根目錄';

  @override
  String get libFolderLockProName => '鎖定隱藏資料夾';

  @override
  String get libFolderLockProDesc =>
      '鎖定後該資料夾內的影片僅在 AIxPlayer 內可見，不會出現在手機系統相簿中。啟用 Pro 即可解鎖使用。';

  @override
  String libSpeedTestTitle(String name) {
    return '網路測速 · $name';
  }

  @override
  String get libSpeedTestRunning => '正在測試連線延遲與實際讀取速度…';

  @override
  String libSpeedTestLatency(String ms) {
    return '連線延遲：$ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return '讀取速度：$mbps MB/s（$bits Mbps）';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return '採樣：$mb MB / $sec 秒';
  }

  @override
  String get libSpeedTestNoVideos => '目前來源暫無影片，未進行吞吐測速';

  @override
  String get libSpeedTestNoSample => '未能採樣到有效吞吐資料';

  @override
  String libSpeedTestQuality(String quality) {
    return '流暢度評估：$quality';
  }

  @override
  String get libSpeedTestFailed => '測速失敗';

  @override
  String get libSpeedTestRetestBtn => '重新測速';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count 次';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count 次播放';
  }

  @override
  String get setNetCachePlaybackSection => '播放緩衝與預載入';

  @override
  String get setNetCacheBufferCapTitle => '播放器緩衝上限';

  @override
  String get setNetCacheBufferCapSheetTitle => '選擇播放器緩衝上限';

  @override
  String get setNetCachePreloadModeTitle => '相鄰影片預載入';

  @override
  String get setNetCachePreloadModeSheetTitle => '選擇相鄰影片預載入策略';

  @override
  String get playerBufferAdaptiveAuto => '智慧自適應（推薦）';

  @override
  String get playerBufferAdaptiveAutoDesc =>
      '依據即時網速、延遲與影片碼率動態調整緩衝上限、拉流視窗與預載入預算';

  @override
  String get playerBufferLight8Mb => '8 MB（極速省流）';

  @override
  String get playerBufferLight8MbDesc => '最低記憶體佔用、起播零負擔，適合低記憶體裝置或遠端低速網路';

  @override
  String get playerBufferBalanced32Mb => '32 MB（均衡推薦）';

  @override
  String get playerBufferBalanced32MbDesc => '兼顧秒開速度與拖曳回看體驗（相鄰預載入自動保持輕量 4 MB）';

  @override
  String get playerBufferLarge64Mb => '64 MB（大快取）';

  @override
  String get playerBufferLarge64MbDesc => '更大的前後向預讀記憶體，適合高碼率 4K NAS 影片頻繁拖曳回看';

  @override
  String get playerBufferUltra128Mb => '128 MB（超大快取）';

  @override
  String get playerBufferUltra128MbDesc => '最大緩衝上限，適合高速區域網路與大記憶體旗艦機型';

  @override
  String get feedPreloadOff => '關閉';

  @override
  String get feedPreloadOffDesc => '僅載入目前正在播放的影片，零額外 NAS 並行與背景頻寬佔用';

  @override
  String get feedPreloadLight => '輕量預載入（推薦）';

  @override
  String get feedPreloadLightDesc => '等目前影片穩定出幀後再預讀下一部 4 MB / 2 秒，兼顧切集秒開與頻寬';

  @override
  String get feedPreloadAggressive => '積極預載入';

  @override
  String get feedPreloadAggressiveDesc => '目前影片起播後雙向預讀相鄰影片，適合高速區域網路快速來回切換';

  @override
  String get libBatchMoveBtn => '移動';

  @override
  String get moveToFolderSheetTitle => '移動到資料夾';

  @override
  String moveToFolderSummaryCount(String count) {
    return '將實體移動 $count 部影片';
  }

  @override
  String get moveToFolderHintBanner =>
      '檔案將實體移動到目標資料夾（其他裝置在 NAS 上也可直接看到）；收藏、標籤、觀看進度與封面會自動保留。';

  @override
  String get moveToFolderConfirmBtn => '移動到此處';

  @override
  String get moveToFolderLocalRootLabel => '儲存根目錄';

  @override
  String get moveToFolderNewFolderTitle => '新增資料夾';

  @override
  String get moveToFolderNewFolderHint => '輸入資料夾名稱（如 收藏）';

  @override
  String get moveToFolderMultiSourceError => '所選影片來自多個不同資料來源，請先篩選單一資料來源後再批次移動。';

  @override
  String get moveToFolderUnsupportedSource => '目前資料來源暫不支援移動檔案。';

  @override
  String get moveToFolderCrossShareUnsupported => '暫不支援跨 SMB 共用根目錄移動檔案。';

  @override
  String get moveToFolderWebDavUnsupported => '目前 WebDAV 伺服器不支援伺服器端移動（MOVE）。';

  @override
  String get moveToFolderNeedPermissionTitle => '需要檔案管理權限';

  @override
  String get moveToFolderNeedPermissionBody =>
      'Android 11+ 將本機影片移動到其他資料夾需要「所有檔案存取權限」，是否前往開啟？';

  @override
  String moveToFolderProgress(String current, String total) {
    return '正在移動 $current/$total…';
  }

  @override
  String moveToFolderDoneSummary(String moved, String skipped, String failed) {
    return '移動完成：成功 $moved 部，略過 $skipped 部，失敗 $failed 部';
  }

  @override
  String get debugLogTitle => '除錯日誌';

  @override
  String get debugLogEntrySubOff => '已停用 · 僅在排查問題時開啟';

  @override
  String debugLogEntrySubOn(String count) {
    return '已啟用 · $count 筆記錄';
  }

  @override
  String get debugLogSearchHint => '搜尋日誌內容…';

  @override
  String get debugLogPrevMatch => '上一筆符合';

  @override
  String get debugLogNextMatch => '下一筆符合';

  @override
  String get debugLogFilterAll => '全部';

  @override
  String get debugLogFilterError => '錯誤';

  @override
  String get debugLogFilterWarn => '警告';

  @override
  String get debugLogFilterPerf => '效能';

  @override
  String get debugLogFilterInfo => '資訊';

  @override
  String get debugLogEmptyDisabled => '除錯日誌已關閉。\n在下方開啟開關後重現卡頓或異常，即可自動採集診斷日誌。';

  @override
  String get debugLogEmptyNoMatches => '目前篩選或搜尋條件下沒有符合的日誌。';

  @override
  String get debugLogEmptyWaiting => '已開啟記錄，等待新的日誌輸出…\n（切換到影片播放頁面操作即可看到耗時與狀態）';

  @override
  String get debugLogCopyBtn => '複製日誌';

  @override
  String get debugLogExportBtn => '下載 / 匯出';

  @override
  String get debugLogFeedbackBtn => '複製群組回報範本';

  @override
  String debugLogCopiedSnack(String count) {
    return '已複製除錯日誌（共 $count 筆，已自動去識別化）';
  }

  @override
  String get debugLogLineCopiedSnack => '已複製該筆日誌';

  @override
  String get debugLogFeedbackCopiedSnack => '已複製回報範本，貼到群組補上現象即可';

  @override
  String get debugLogExportedSnack => '日誌已匯出為檔案';

  @override
  String get debugLogExportFallbackSnack => '未選擇儲存位置，已改為複製日誌到剪貼簿';

  @override
  String get debugLogExportDialogTitle => '匯出除錯日誌';

  @override
  String get debugLogSwitchTitle => '啟用除錯日誌';

  @override
  String debugLogSwitchSubOn(String count) {
    return '僅存本機 · 已記錄 $count 筆';
  }

  @override
  String get debugLogSwitchSubOff => '預設關閉零開銷 · 關閉時僅保留最近異常';

  @override
  String get debugLogMaxLinesTitle => '最大日誌行數';

  @override
  String debugLogMaxLinesSub(String current) {
    return '目前 $current 行（預設 5000）';
  }

  @override
  String get debugLogMaskPathsTitle => '匯出時隱藏檔名與路徑';

  @override
  String get debugLogMaskPathsSub => '密碼、Token 與啟用碼始終自動遮罩';

  @override
  String get debugLogClearTitle => '清空全部日誌';

  @override
  String get debugLogClearSub => '同時清除記憶體與本機日誌檔';

  @override
  String get debugLogClearConfirmTitle => '清空除錯日誌？';

  @override
  String get debugLogClearConfirmBody => '將刪除目前儲存的全部日誌記錄，此操作無法復原。';

  @override
  String get debugLogClearedSnack => '已清空全部除錯日誌';

  @override
  String get debugLogPrivacyNotice => '純本機儲存 · 絕不自動上傳 · 僅在你點擊複製或匯出時才會輸出';

  @override
  String get debugLogJumpBottomTooltip => '捲動到最新日誌';

  @override
  String get debugLogClearTooltip => '清空日誌';
}
