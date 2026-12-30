// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppStringsJa extends AppStrings {
  AppStringsJa([String locale = 'ja']) : super(locale);

  @override
  String get tabFeed => 'フィード';

  @override
  String get tabLibrary => 'ライブラリ';

  @override
  String get tabLocalLibrary => 'ローカル';

  @override
  String get tabNetworkLibrary => 'ネットワーク';

  @override
  String get tabBrowser => 'ブラウザ';

  @override
  String get tabSettings => '設定';

  @override
  String get settingsTitle => '設定';

  @override
  String get sectionAppearanceLanguage => '外観と言語';

  @override
  String get themeTitle => 'テーマ';

  @override
  String get languageTitle => '言語';

  @override
  String get followSystem => 'システムに従う（推奨）';

  @override
  String get followSystemShort => 'システム';

  @override
  String get followSystemSubtitle => '端末の言語に自動対応（主要 20 言語を精査済み）';

  @override
  String get searchLanguageHint => '言語・地域を検索…';

  @override
  String get languagePickerTitle => '言語を選択（主要 20 言語対応）';

  @override
  String get themeIosDark => 'iOS ダーク';

  @override
  String get themeIosLight => 'iOS ライト';

  @override
  String get themeObsidian => 'シネマ黒金';

  @override
  String get themeAurora => 'オーロラシアン';

  @override
  String get themeSakura => 'さくらミスト';

  @override
  String get themeCatppuccin => 'Catppuccin モカ';

  @override
  String get themeTokyoNight => 'Tokyo Night';

  @override
  String get themeNordFrost => 'Nord フロスト';

  @override
  String get themeRosePineDawn => 'Rosé Pine 夜明け';

  @override
  String get themeEverforest => 'Everforest';

  @override
  String get sectionPlaybackStorage => '削除ポリシーとキャッシュ';

  @override
  String get deleteMoveToTrashTitle => '.swipe_trash へ移動（誤削除防止）';

  @override
  String get deleteMoveToTrashSubtitle => '後でゴミ箱から復元または一括削除できます';

  @override
  String get deletePermanentTitle => '確認後に完全削除';

  @override
  String get deletePermanentSubtitle => '端末や NAS から直接削除します（復元不可）';

  @override
  String get thumbnailCacheTitle => 'サムネイルキャッシュ';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return '.nomedia で隔離 · 上限 $cap · 使用中 $size MB';
  }

  @override
  String get clearCacheButton => '消去';

  @override
  String get cacheClearedSnack => 'サムネイルキャッシュを消去しました';

  @override
  String get sectionPrivacy => 'プライバシーとセキュリティ';

  @override
  String get privacyCurtainTitle => 'バックグラウンドでぼかして停止';

  @override
  String get privacyCurtainSubtitle => 'アプリを離れた瞬間に画面をぼかします';

  @override
  String get secureScreenTitle => 'スクショ防止と履歴プレビュー非表示';

  @override
  String get secureScreenSubtitle => 'Android のタスク一覧で画面を隠します';

  @override
  String get appLockTitle => 'アプリロック（PIN）';

  @override
  String get appLockSubtitle => '起動時や復帰時にロック解除を要求します';

  @override
  String get biometricTitle => '生体認証（指紋・顔）を許可';

  @override
  String get sectionAiEngine => 'AI 解析とモデル設定';

  @override
  String get aiSubtitle => '画像認識対応のマルチモーダルモデル（ローカル／API）で要約・タグ付け・意味検索を行います。';

  @override
  String get saveAndTestConnection => '保存して接続テスト';

  @override
  String get testingConnection => 'テスト中…';

  @override
  String get favorite => 'お気に入り';

  @override
  String get favorited => 'お気に入り済み';

  @override
  String get notInterested => '興味なし';

  @override
  String get undoNotInterested => '興味なしを解除';

  @override
  String get markedNotInterestedSnack => '興味なしに設定しました';

  @override
  String get undoAction => '元に戻す';

  @override
  String get manageTags => 'タグ管理';

  @override
  String get tagInputHint => 'タグを入力（カンマ区切り）…';

  @override
  String get addTagButton => '追加';

  @override
  String get saveButton => '保存';

  @override
  String get existingTagsTitle => '既存のタグ';

  @override
  String get enterFullscreen => '全画面';

  @override
  String get exitFullscreen => '全画面を終了';

  @override
  String get exitClearScreen => '操作を表示';

  @override
  String get audioOnlyHeader => '音声モード · バックグラウンド再生中';

  @override
  String get switchToVideo => '映像に戻す';

  @override
  String get emptyFeedTitle => '動画がありません';

  @override
  String get emptyFeedSubtitle => '「ライブラリ」からローカルフォルダや NAS（SMB）を追加してください。';

  @override
  String get scanLocalNow => '端末の動画を読み込む';

  @override
  String get goToLibrary => 'ライブラリを開く';

  @override
  String get viewsUnit => '回';

  @override
  String get libraryTitle => 'ライブラリ';

  @override
  String get localLibraryTitle => 'ローカル';

  @override
  String get networkLibraryTitle => 'ネットワーク';

  @override
  String get allSources => 'すべて';

  @override
  String get filterAll => 'すべて';

  @override
  String get filterFavorites => 'お気に入り';

  @override
  String get filterDisliked => '興味なし';

  @override
  String get filterTrash => 'ゴミ箱';

  @override
  String get searchLibraryHint => 'タイトル・タグを検索…';

  @override
  String get tagMatchAny => 'いずれか';

  @override
  String get tagMatchAll => 'すべて一致';

  @override
  String get clearTagFilter => 'タグ絞り込み解除';

  @override
  String get batchSelect => '複数選択';

  @override
  String get exitBatchSelect => '完了';

  @override
  String get selectAll => 'すべて選択';

  @override
  String get deselectAll => '選択解除';

  @override
  String get restoreInterested => '復元';

  @override
  String get deleteSelected => '選択を削除';

  @override
  String get autoPlayNext => '連続再生';

  @override
  String get autoPlayNextHint => '終了後に次の動画を自動再生';

  @override
  String get cleanupToTrash => 'ゴミ箱へ移動';

  @override
  String get tagFilterLabel => 'タグ';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonConfirm => '確認';

  @override
  String get commonSave => '保存';

  @override
  String get commonCopy => 'コピー';

  @override
  String get commonClose => '閉じる';

  @override
  String get commonDelete => '削除';

  @override
  String get commonEdit => '編集';

  @override
  String get commonAdd => '追加';

  @override
  String get commonRetry => '再試行';

  @override
  String get commonDone => '完了';

  @override
  String get commonReset => 'リセット';

  @override
  String get commonClear => '消去';

  @override
  String get commonBack => '戻る';

  @override
  String get commonGotIt => 'OK';

  @override
  String get commonUnknown => '不明';

  @override
  String get commonEnabled => 'オン';

  @override
  String get commonDisabled => 'オフ';

  @override
  String get commonLoading => '読み込み中…';

  @override
  String get commonRefresh => '更新';

  @override
  String get commonSearch => '検索';

  @override
  String get commonMore => 'その他';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'はい';

  @override
  String get commonNo => 'いいえ';

  @override
  String get commonNever => 'しない';

  @override
  String commonSeconds(String count) {
    return '$count 秒';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro 買い切り版';

  @override
  String get proHeroSubtitle => '買い切り · オフライン認証 · 今後の機能も追加費用なし';

  @override
  String proActivatedStatus(String tier, String id) {
    return '有効化済み：$tier（ID：$id）';
  }

  @override
  String get proPromoBanner => 'キャンペーン価格 ¥4.9（通常 ¥24.9）。3 か月後に終了します。永久利用可。';

  @override
  String get proBenefitsTitle => 'Pro 限定特典';

  @override
  String get proBenefitVaultTitle => 'フォルダの非表示ロック';

  @override
  String get proBenefitVaultSub => '.nomedia で端末の写真アプリから隠し、AIxPlayer 内のみで表示します';

  @override
  String get proBenefitAiTitle => 'AI タグ付け＆検索スイート';

  @override
  String get proBenefitAiSub => 'フレーム自動タグ付け、自然言語検索、AI おすすめ、分類テンプレート生成';

  @override
  String get proBenefitThemesTitle => '厳選 10 テーマ＆カスタムアイコン';

  @override
  String get proBenefitThemesSub =>
      'Catppuccin、Tokyo Night、Nord、Rosé Pine などと独自のお気に入りアイコン';

  @override
  String get proBenefitDownloadsTitle => '無制限・高速ダウンロード';

  @override
  String get proBenefitDownloadsSub => '1 日 3 回の制限を解除し、並列ダウンロードとレジュームに対応';

  @override
  String get proBenefitStatsTitle => '詳細レポート＆容量整理';

  @override
  String get proBenefitStatsSub => '重複動画の指紋検出、未視聴の大容量ファイル整理、日・週・月・年別レポート';

  @override
  String get proBenefitPriorityTitle => '優先リクエスト＆先行テスト';

  @override
  String get proBenefitPrioritySub => '要望の優先検討と新バージョンの先行体験';

  @override
  String get proPromoSectionTitle => '期間限定キャンペーン';

  @override
  String get proPromoSectionSub => '3 か月後に終了します。購入済みライセンスは永久に有効です。';

  @override
  String get proPromoTag => '特価';

  @override
  String get proPromoPermanentNote => '買い切り · 3 か月後は通常価格 ¥24.9';

  @override
  String get proPromoOriginalPrice => '通常 ¥24.9';

  @override
  String get proHowToBuyTitle => 'ライセンスキーの入手方法';

  @override
  String get proHowToBuyStepsZh =>
      '1. 下の公式 QQ グループ番号をコピーして参加\n2. 管理者に連絡してキー（AIX-...）を入手\n3. アプリに貼り付けてオフラインで有効化';

  @override
  String proOfficialQqGroup(String group) {
    return '公式 QQ グループ：$group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'QQ グループ番号をコピーしました：$group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'QQ グループ $group をコピーしました。QQ で検索して参加してください。';
  }

  @override
  String get proCopyQqBuyBtn => 'QQ グループ番号をコピー';

  @override
  String get proHowToBuyStepsIntl =>
      '1. 下の公式 GitHub リポジトリをコピーまたは開く\n2. Issue から作者に連絡し、Pro ライセンスキー（AIX-...）を依頼\n3. アプリに貼り付けてオフラインで全機能を有効化';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub：$url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'GitHub URL をコピーしました：$url';
  }

  @override
  String get proCopyGithubBtn => 'GitHub URL をコピーして連絡';

  @override
  String get proEnterExistingKeyBtn => 'キーをお持ちの方・今すぐ有効化';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature（Pro 機能）';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '「$feature」は Pro 限定機能です。基本再生、手動タグ、.nfo 解析、基本テーマ、1 日 3 回のダウンロードは引き続き無料で使えます。';
  }

  @override
  String get proFeatureDialogPromo =>
      '期間限定買い切り特価：\n· 特価 ¥4.9（通常 ¥24.9）\n· 3 か月後に通常価格へ戻ります';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'キーの取得先：\nQQ グループ：$group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'ライセンスキーの取得はこちら（GitHub）：\n$url';
  }

  @override
  String get proEnterCodeBtn => 'キーを入力';

  @override
  String get proBuyCodeBtn => 'Pro を入手';

  @override
  String get proActivateDialogTitle => 'AIxPlayer Pro を有効化';

  @override
  String get proActivateDesc => 'AIX- で始まるオフラインライセンスキーを貼り付けて、全機能を有効化します。';

  @override
  String get proActivateEmptyErr => 'AIX- で始まるライセンスキーを入力してください';

  @override
  String get proActivateInvalidErr => 'キーが無効、期限切れ、または形式が正しくありません';

  @override
  String proActivatedSnack(String tier, String id) {
    return '$tier を有効化しました（ID：$id）';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'キーをお持ちでないですか？キャンペーン特価 ¥4.9（通常 ¥24.9・3 か月後終了）。公式 QQ グループ $group へご参加ください。';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'キーをお持ちでないですか？GitHub（$url）から作者に連絡して永久 Pro キーを取得できます。';
  }

  @override
  String get proActivateBuyRowBtn => 'キーを購入 · Pro の特典と価格を見る';

  @override
  String get proClearLicenseBtn => '認証を解除';

  @override
  String get proActivateNowBtn => '有効化';

  @override
  String get proTierFounder50 => '創設メンバー';

  @override
  String get proTierEarly100 => 'アーリーバード創設';

  @override
  String get proTierEarly300 => 'アーリーバード永久';

  @override
  String get proTierEarly500 => '先行アクセス永久';

  @override
  String get proTierDefault => 'Pro 永久版';

  @override
  String get speedQualityLatencyOnly => '遅延測定のみ完了';

  @override
  String get speedQualityUltra => '超高速（4K も快適）';

  @override
  String get speedQualitySmooth => '快適（1080p／4K 対応）';

  @override
  String get speedQualityGood => '良好（1080p 快適）';

  @override
  String get speedQualitySlow => '低速（高ビットレートは遅延の可能性）';

  @override
  String get cacheStrategyInstant => 'すぐキャッシュ';

  @override
  String get cacheStrategyBalanced => 'バランス';

  @override
  String get cacheStrategyDeepWatch => 'しっかり視聴後（標準）';

  @override
  String get cacheStrategyDisabled => 'キャッシュしない';

  @override
  String get cacheStrategyInstantDesc => '再生開始と同時に全体を保存します（高速 Wi-Fi 向け）';

  @override
  String get cacheStrategyBalancedDesc => '5 秒以上または 30% 以上視聴で保存し、誤スワイプを防ぎます';

  @override
  String get cacheStrategyDeepWatchDesc => '15 秒以上または 60% 以上視聴で保存し、容量を節約します';

  @override
  String get cacheStrategyDisabledDesc => 'ストリーミング再生のみ行い、端末に保存しません';

  @override
  String get cacheRetention1Day => '1 日';

  @override
  String get cacheRetention3Days => '3 日';

  @override
  String get cacheRetention7Days => '7 日（標準）';

  @override
  String get cacheRetention30Days => '30 日';

  @override
  String get cacheRetentionForever => '永久保存';

  @override
  String get cacheMaxSize2GbDefault => '2 GB（標準）';

  @override
  String get cacheTriggerAuto => '自動キャッシュ';

  @override
  String get cacheTriggerManual => '手動キャッシュ';

  @override
  String get cachePausedDownload => '一時停止中';

  @override
  String get cacheCanceledDownload => 'キャンセル済み';

  @override
  String get aiModeStrict => '既存タグのみ（厳格）';

  @override
  String get aiModePreferExisting => '既存優先＋少量追加';

  @override
  String get aiModeFree => '自由生成';

  @override
  String get aiModeStrictDesc => '選択した分類の既存タグのみを使用します。該当なし時は付けません。';

  @override
  String get aiModePreferExistingDesc => '既存タグを優先し、不足時のみ 1〜2 個追加します。';

  @override
  String get aiModeFreeDesc => '映像とタイトルから AI が自由にタグを生成します。';

  @override
  String get portraitAutoClear1s => '1 秒';

  @override
  String get portraitAutoClear3s => '3 秒（標準）';

  @override
  String get portraitAutoClear5s => '5 秒';

  @override
  String get portraitAutoClear10s => '10 秒';

  @override
  String get portraitAutoClearNever => '常に表示';

  @override
  String get favIconHeart => 'ハート';

  @override
  String get favIconStar => 'スター';

  @override
  String get favIconBookmark => 'ブックマーク';

  @override
  String get favIconDiamond => 'ダイヤ';

  @override
  String get favIconSparkle => 'スパークル';

  @override
  String get favIconCustom => 'カスタム';

  @override
  String get favIconHidden => '非表示';

  @override
  String get edgeSpeedTiered => '段階バー（推奨）';

  @override
  String get edgeSpeedCapsule => 'カプセルバー';

  @override
  String get edgeSpeedTieredDesc => '2x／1.5x／1.25x／1x／0.75x を大きく表示し、直感的に選べます';

  @override
  String get edgeSpeedCapsuleDesc => '半透明の細いバーで画面を遮りにくく、1 秒後に自動で消えます';

  @override
  String get edgeActionVariableSpeed => '多段階倍速バー';

  @override
  String get edgeActionFixed2xLock => '固定 2 倍速（下スワイプでロック）';

  @override
  String get edgeActionMenu => '再生メニューを開く';

  @override
  String get edgeActionDeleteSlide => '動画を削除（スライド確認）';

  @override
  String get edgeActionFixed2xLockShort => '固定 2x';

  @override
  String get edgeActionMenuShort => 'メニュー';

  @override
  String get edgeActionDeleteSlideShort => 'スライド削除';

  @override
  String get edgeActionVariableSpeedDesc => '長押しで 5 段階バーを表示し、上下に滑らせて離すと反映します';

  @override
  String get edgeActionFixed2xLockDesc => '長押しで一時 2x、下の鍵アイコンまで滑らせてロックします';

  @override
  String get edgeActionMenuDesc => '左右どちらも再生オプションメニューを開きます';

  @override
  String get edgeActionDeleteSlideDesc => '親指の横に削除アイコンを表示し、滑らせて離すと削除します';

  @override
  String get videoFitContain => '全体表示';

  @override
  String get videoFitCover => '画面に合わせる';

  @override
  String get videoFitFill => '引き伸ばす';

  @override
  String get libBrowseFolder => 'フォルダ階層';

  @override
  String get libBrowseGrid2 => '2 列グリッド';

  @override
  String get libBrowseGrid3 => '3 列グリッド';

  @override
  String get libBrowseList => 'リスト';

  @override
  String get feedSourceAll => 'すべての動画';

  @override
  String get feedSourceLocalOnly => 'ローカルのみ';

  @override
  String get feedSourceNetworkOnly => 'ネットワークのみ';

  @override
  String get feedSourceCustom => 'カスタム';

  @override
  String get feedSourceAllDesc => 'ローカルとネットワークの全動画をまとめて表示';

  @override
  String get feedSourceLocalOnlyDesc => '端末とローカルフォルダの動画のみ表示';

  @override
  String get feedSourceNetworkOnlyDesc => 'SMB／WebDAV／NFS／購読ソースのみ表示';

  @override
  String get feedSourceCustomDesc => '選択したソースとフォルダのみ表示';

  @override
  String get netThumbAlways => '常に自動取得';

  @override
  String get netThumbCachedOnly => '必要時のみ（推奨）';

  @override
  String get netThumbDisabled => 'オフ';

  @override
  String get netThumbAlwaysDesc => '一覧表示中と再生中に自動でサムネイルを取得します';

  @override
  String get netThumbCachedOnlyDesc => '一覧では通信せず、保存済みまたは 3 秒再生後に取得します';

  @override
  String get netThumbDisabledDesc => 'ネットワーク動画のサムネイルを取得しません';

  @override
  String get thumbCacheCap1GbDefault => '1 GB（標準）';

  @override
  String get iosDestAsk => '毎回確認する';

  @override
  String get iosDestAskDesc => 'ダウンロードのたびに保存先を選びます';

  @override
  String get iosDestPhotos => '写真アプリ';

  @override
  String get iosDestPhotosDesc => 'iPhone の「写真」アプリに直接保存します';

  @override
  String get iosDestFiles => 'ファイル · AIxPlayer';

  @override
  String get iosDestFilesDesc => 'アプリのフォルダに保存します（写真には追加しません）';

  @override
  String get iosDestPrivate => 'AIxPlayer 内のみ';

  @override
  String get iosDestPrivateDesc => 'アプリ専用領域に保存します（アンインストールで削除）';

  @override
  String get iosDestDialogTitle => '保存先を選択';

  @override
  String get iosDestRemember => 'この選択を記憶';

  @override
  String get dupReasonFingerprint => 'サイズと先頭・末尾の指紋が完全一致';

  @override
  String get dupReasonNameSize => 'ファイル名とサイズが完全一致';

  @override
  String get dupReasonSimilarTitle => 'タイトルが類似（画質違いやコピーの可能性）';

  @override
  String get updateErrRateLimited => 'GitHub へのアクセス制限中です。しばらくして再試行してください';

  @override
  String updateErrHttp(String code) {
    return '確認失敗（HTTP $code）';
  }

  @override
  String get updateErrNoVersion => '最新バージョンを取得できませんでした';

  @override
  String get updateErrTimeout => '接続がタイムアウトしました（GitHub に接続できない可能性）';

  @override
  String get updateErrParse => 'バージョン情報の解析に失敗しました';

  @override
  String get updateErrNetwork => '通信エラー（GitHub に接続できない可能性）';

  @override
  String get updateUnknownVersion => '不明なバージョン';

  @override
  String get updateDlUnsupported => 'この環境ではアプリ内 APK 更新に対応していません';

  @override
  String get updateDlUnsupportedWeb => 'Web 版ではアプリ内 APK 更新に対応していません';

  @override
  String updateDlFailedHttp(String code) {
    return 'ダウンロード失敗（HTTP $code）';
  }

  @override
  String get updateDlEmptyFile => 'ダウンロードされたファイルが空です';

  @override
  String get updateDlCanceled => 'ダウンロードをキャンセルしました';

  @override
  String get privacyBiometricReason => '認証して AIxPlayer のロックを解除';

  @override
  String get privacyLockTitle => 'AIxPlayer はロック中';

  @override
  String get privacyLockSubtitle => 'PIN または生体認証でロックを解除してください';

  @override
  String get privacyPinHint => 'PIN を入力';

  @override
  String get privacyPinWrong => 'PIN が正しくありません';

  @override
  String get privacyUnlockBtn => '解除';

  @override
  String get privacyBiometricBtn => '生体認証で解除';

  @override
  String get privacyVaultUnavailableWeb => 'Web プレビューではフォルダ非表示に対応していません';

  @override
  String get defaultLocalSourceName => '端末ライブラリ（標準）';

  @override
  String get defaultBrowserDownloadTag => 'ブラウザ保存';

  @override
  String get folderHideInvalidPath => '無効なフォルダパスです';

  @override
  String get folderHideWebUnsupported => 'Web プレビューでは写真アプリの表示設定を変更できません';

  @override
  String get folderHideSimulated => '非表示として記録しました（非モバイル模擬）';

  @override
  String get folderUnhideDone => '非表示を解除しました';

  @override
  String get folderHideCleared => '非表示状態を解除しました';

  @override
  String get folderHideNoNativeResult => 'ネイティブ処理から結果が返りませんでした';

  @override
  String get folderHideIosHint =>
      'iOS では .nomedia 非表示に対応していません。設定でアプリロック（Face ID）を有効にしてください。';

  @override
  String get folderHideRecorded => '非表示フォルダを記録しました';

  @override
  String get folderUnhideRecorded => '非表示フォルダの記録を解除しました';

  @override
  String get folderHideFailed => 'フォルダの表示状態を変更できませんでした';

  @override
  String llmTestConnected(String code) {
    return '接続成功（HTTP $code）';
  }

  @override
  String llmTestBadStatus(String code) {
    return '異常なステータスコード：HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return '接続失敗：$error';
  }

  @override
  String get errNetworkOpenStream => 'ネットワーク動画ストリームを開けません';

  @override
  String get errNetworkEmptyStream => '空の動画ストリームです';

  @override
  String errSmbConnectFailed(String detail) {
    return 'SMB 接続失敗：$detail';
  }

  @override
  String get errSmbAuthFailed => 'SMB 認証に失敗しました。ユーザー名とパスワードを確認してください';

  @override
  String get errSmbShareNotFound => '指定された SMB 共有が見つかりません';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'WebDAV 接続失敗：$detail';
  }

  @override
  String get errWebdavAuthFailed => 'WebDAV 認証に失敗しました。認証情報を確認してください';

  @override
  String get errWebdavNotFound => 'WebDAV パスが見つかりません（HTTP 404）';

  @override
  String errNfsConnectFailed(String detail) {
    return 'NFS 接続失敗：$detail';
  }

  @override
  String get errNfsMountFailed => 'NFS マウント失敗。エクスポートパスと権限を確認してください';

  @override
  String get errSourceTimeout => '接続タイムアウト。通信環境とアドレスを確認してください';

  @override
  String errGenericFailed(String detail) {
    return '操作失敗：$detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing 検索';

  @override
  String get brwSiteBilibili => 'ビリビリ';

  @override
  String get brwBookmarkRemoved => 'ブックマークを削除しました';

  @override
  String get brwBookmarkAdded => 'ブックマークに追加しました';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return '「$folder」に追加しました';
  }

  @override
  String get brwSniffedTag => '検出動画';

  @override
  String get brwSniffedSourceName => 'ブラウザ検出動画';

  @override
  String get brwSavedToNetworkLib => '「ライブラリ → ネットワーク」に保存しました';

  @override
  String get brwDailyLimitTitle => '本日のダウンロード上限に達しました';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return '無料版は 1 日 $limit 回まで保存できます（本日 $usedToday/$limit 回使用・0:00 リセット）。オンライン再生やライブラリ追加は無制限です。Pro で無制限に解除できます。';
  }

  @override
  String get brwViewProBenefits => 'Pro の特典を見る';

  @override
  String brwDownloadStartedTo(String target) {
    return '$target へダウンロード開始…';
  }

  @override
  String get brwViewProgress => '進捗を見る';

  @override
  String brwDownloadedTo(String target) {
    return '$target に保存しました';
  }

  @override
  String get brwPlayNow => '再生';

  @override
  String brwDownloadInterrupted(String error) {
    return 'ダウンロード中断（タスク画面から再開可）：$error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Chrome 形式でブックマークを書き出し';

  @override
  String get brwBookmarksExported => '書き出しました（Chrome／Edge に読み込み可）';

  @override
  String get brwBookmarksCopiedHtml => 'Chrome ブックマーク HTML をコピーしました';

  @override
  String get brwImportBookmarksDialogTitle => 'Chrome／Edge ブックマーク HTML を読み込み';

  @override
  String get brwImportNoValidBookmarks => '有効なブックマークが見つかりませんでした';

  @override
  String brwBookmarksImportedCount(String count) {
    return '$count 件のブックマークを読み込みました';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'ブックマーク（$count）';
  }

  @override
  String get brwImportBtn => '読込';

  @override
  String get brwExportChromeBtn => '書出';

  @override
  String brwAllCount(String count) {
    return 'すべて（$count）';
  }

  @override
  String get brwUngrouped => '未分類';

  @override
  String get brwBookmarksEmpty => 'ブックマークはありません。アドレスバーの星アイコンから追加できます';

  @override
  String get brwBookmarkFolderEmpty => 'このフォルダにブックマークはありません';

  @override
  String get brwMoveFolderTooltip => 'フォルダ移動';

  @override
  String brwHistorySheetTitle(String count) {
    return '閲覧履歴（$count）';
  }

  @override
  String get brwClearAll => 'すべて消去';

  @override
  String get brwHistoryEmpty => '閲覧履歴はありません';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Eruda 実行エラー：$error';
  }

  @override
  String get brwOpenPageFirstForScript => '先に Web ページを開いてから実行してください';

  @override
  String brwScriptRanOnPage(String name) {
    return '「$name」を実行しました';
  }

  @override
  String get brwHome => 'ホーム';

  @override
  String get brwHomeSearchHint => '検索または URL を入力';

  @override
  String get brwGoTooltip => '移動';

  @override
  String get brwFrequentSites => 'よく使うサイト';

  @override
  String get brwMyBookmarks => 'ブックマーク';

  @override
  String get brwManageExport => '管理・書出';

  @override
  String get brwNavBack => '戻る';

  @override
  String get brwNavForward => '進む';

  @override
  String get brwStopLoading => '停止';

  @override
  String get brwMenuTooltip => 'メニュー';

  @override
  String get brwMenuBookmarks => 'ブックマーク';

  @override
  String get brwMenuHistory => '履歴';

  @override
  String get brwMenuDownloads => 'ダウンロード';

  @override
  String get brwMenuUserscripts => 'スクリプト';

  @override
  String get brwAdblockOn => '広告ブロック：オン';

  @override
  String get brwAdblockOff => '広告ブロック：オフ';

  @override
  String get brwAddBookmark => 'ブックマーク追加';

  @override
  String get brwReloadPage => '再読み込み';

  @override
  String get brwBackToHome => 'ホームへ';

  @override
  String get brwAddressBarHint => 'URL または検索語を入力';

  @override
  String get brwUnbookmarkTooltip => 'ブックマーク解除';

  @override
  String get brwBookmarkTooltip => 'ブックマーク追加';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'ダウンロード中（$count）：$title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'ダウンロード中（$count）：$title · $size';
  }

  @override
  String get brwView => '表示';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return '読み込み失敗：$desc（$type）';
  }

  @override
  String get brwReturnHome => 'ホームに戻る';

  @override
  String brwFoundVideosCount(String count) {
    return '$count 件の動画を発見';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '$count 件の動画を検出';
  }

  @override
  String get brwProbingDurationSize => '時間とサイズを取得中…';

  @override
  String get brwNoSniffedVideos => 'ダウンロード可能な動画は検出されていません';

  @override
  String get brwRenameFileTooltip => 'ファイル名変更';

  @override
  String get brwProbing => '取得中…';

  @override
  String brwVariantHighest(String label) {
    return '$label（最高画質）';
  }

  @override
  String get brwPlay => '再生';

  @override
  String get brwDownload => '保存';

  @override
  String get brwCustomFileNameTitle => 'ファイル名を変更';

  @override
  String get brwDownloadFileNameLabel => 'ファイル名（拡張子なし）';

  @override
  String get brwSelectedFileEmpty => '選択したファイルが空です';

  @override
  String brwScriptImported(String name) {
    return 'スクリプトを読み込みました：$name';
  }

  @override
  String brwImportFailed(String error) {
    return '読み込み失敗：$error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'ユーザースクリプト管理（$count）';
  }

  @override
  String get brwErudaTitle => 'Web デバッガ（Eruda）';

  @override
  String get brwErudaSubtitle => 'CDN から必要時のみ読込（アプリ容量増加なし）';

  @override
  String get brwRun => '実行';

  @override
  String get brwPasteUserscriptLabel => 'JS スクリプトを貼り付け（// ==UserScript== 対応）';

  @override
  String get brwImportFile => 'ファイル読込';

  @override
  String get brwAddScript => 'スクリプト追加';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'コンソールログ（$count）';
  }

  @override
  String get brwConsoleLogsEmpty => 'ログはまだありません（console 出力とエラーがここに表示されます）';

  @override
  String get brwEditScriptTitle => 'スクリプト編集';

  @override
  String get brwScriptNameLabel => 'スクリプト名';

  @override
  String get brwScriptMatchesLabel => '一致ルール（カンマ区切り、例：*://*/*）';

  @override
  String get brwScriptCodeLabel => 'JS コード';

  @override
  String get brwNameLabel => '名前';

  @override
  String get brwFolderInputLabel => 'フォルダ（空欄で未分類、または新規名を入力）';

  @override
  String get brwMoveBookmarkFolderTitle => 'ブックマークのフォルダ移動';

  @override
  String get brwFolderNameInputLabel => 'フォルダ名（空欄で未分類）';

  @override
  String get brwOpenWindowTitle => 'ウィンドウを開く';

  @override
  String get brwCloseWindowTooltip => '閉じる';

  @override
  String get feedModeSequential => '順番再生';

  @override
  String get feedModeListLoop => 'リストループ';

  @override
  String get feedModeSingleLoop => '1 曲リピート';

  @override
  String get feedModeShuffleNoRepeat => 'シャッフル';

  @override
  String get feedModeSmartRecommend => 'AI おすすめ';

  @override
  String get feedModeUnwatchedRecommend => '未視聴優先';

  @override
  String get feedDefaultLocalSourceName => '端末ライブラリ（標準）';

  @override
  String get feedAiNotConfiguredTitle => 'AI 未設定';

  @override
  String get feedAiNotConfiguredContent => 'AI が設定されていません。先に設定画面で構成してください。';

  @override
  String get feedAiGoToSettingsBtn => '設定へ';

  @override
  String get feedIntroTitle => '操作のヒント';

  @override
  String get feedIntroContent =>
      '· 画面を長押しすると「再生ソース」（ローカル／NAS フォルダ指定可）、倍速、詳細、明るさ、200% 音量ブーストを変更できます。\n· 長押し加速のまま下の鍵アイコンへ滑らせると倍速をロックできます。';

  @override
  String get feedIntroDontShowAgain => '今後表示しない';

  @override
  String get feedIntroConfirm => 'OK';

  @override
  String get feedLocalCacheDeleted => 'ローカルキャッシュを削除しました';

  @override
  String get feedLocalCacheStarted => 'バックグラウンドでキャッシュを開始しました';

  @override
  String get feedAlreadyDownloadedPermanent => 'この動画はすでに永久保存済みです';

  @override
  String get feedPromotingCacheToDownload => 'キャッシュを永久保存へ変換中…';

  @override
  String feedPromotedToDestination(String dest) {
    return '$dest に保存しました';
  }

  @override
  String get feedPromoteFailedRetry => '保存に失敗しました。再試行してください';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return '$dest へ永久保存を開始しました';
  }

  @override
  String feedResumedAtPosition(String time) {
    return '$time から再開しました';
  }

  @override
  String get feedProSmartRecommendTitle => 'AI おすすめフィード';

  @override
  String get feedProSmartRecommendDesc =>
      'AI おすすめは Pro 限定機能です。順番・ループ・シャッフル再生は引き続き無料です。';

  @override
  String get feedProAiEnrichTitle => 'AI 映像解析・自動タグ付け';

  @override
  String get feedProAiEnrichDesc =>
      'マルチモーダル AI タグ付けは Pro 限定機能です。手動タグと .nfo 解析は引き続き無料です。';

  @override
  String get feedCastSystemHint => '端末設定の「ワイヤレスディスプレイ／画面ミラーリング」からキャストしてください';

  @override
  String get feedAiEnriching => '解析してタグを生成中…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source完了：$count 件のタグを生成';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return '解析・取得失敗：$error';
  }

  @override
  String get feedDeletePermanentTitle => '完全に削除しますか？';

  @override
  String feedDeletePermanentContent(String title) {
    return '「$title」を完全削除します。SMB 上の削除はゴミ箱を経由せず復元できません。';
  }

  @override
  String get feedDeletePermanentConfirmBtn => '完全削除';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'ファイルが存在しないため記録を削除しました：$title';
  }

  @override
  String get feedDeleteMissingOrNoPerm => '削除失敗：ファイルがないか権限がありません';

  @override
  String feedDeletePermanentDone(String title) {
    return '完全削除しました：$title';
  }

  @override
  String feedDeleteFailed(String error) {
    return '削除失敗：$error';
  }

  @override
  String get feedTrashCanceled => 'キャンセルしました。動画は移動されていません';

  @override
  String feedTrashFailed(String error) {
    return 'ゴミ箱への移動に失敗：$error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'ゴミ箱に移動：$title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return '元に戻せませんでした：$error';
  }

  @override
  String get feedUnfavoritedToast => 'お気に入りを解除しました';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return '回線が低速です（約 $speed）。長押しでキャッシュ推奨';
  }

  @override
  String get feedNetworkSlowGeneric => '回線が低速です。通信環境を切り替えるか長押しでキャッシュしてください';

  @override
  String get feedVideoLoadFailed => '動画を読み込めません';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return '動画読込失敗：$error';
  }

  @override
  String get feedNetworkPlayFailed => 'ネットワーク動画を再生できません。回線やサーバー状態を確認してください';

  @override
  String get feedReloadVideo => '再読み込み';

  @override
  String get feedUnlockScreenTooltip => 'ロック解除';

  @override
  String get feedLockScreenTooltip => '画面ロック';

  @override
  String get feedSpeedLabel => '倍速';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'AI 推奨 · $reason';
  }

  @override
  String get feedNoPlayableVideo => '再生できる動画がありません';

  @override
  String get feedSourceSummaryAll => 'すべての動画（ローカル＋ネットワーク）';

  @override
  String get feedSourceSummaryCustomEmpty => 'カスタム（未選択）';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'カスタム（$sources ソース · $folders フォルダ）';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'カスタム（$count ソース選択）';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'カスタム：$names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'カスタム：$names ほか $count 件';
  }

  @override
  String get feedSourceListSeparator => '、';

  @override
  String get feedFolderRootName => '（ルート）';

  @override
  String get feedSourceSheetTitle => 'フィードのソース';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'ソースとフォルダを選択（$selected/$total）';
  }

  @override
  String get feedSourceDeselectAll => '全解除';

  @override
  String get feedSourceNoConfigured =>
      'ソースがありません。「ライブラリ」で端末スキャンやネットワーク追加を行ってください。';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · すべてのフォルダ';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count フォルダを指定';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'フォルダを折りたたむ';

  @override
  String get feedSourceExpandFoldersTooltip => 'フォルダをツリー選択';

  @override
  String get feedSourceCollapseAll => 'すべて閉じる';

  @override
  String get feedSourceExpandAll => 'すべて開く';

  @override
  String get feedSourceRestoreAllFolders => '全フォルダに戻す';

  @override
  String get feedOptFavoriteTapToCancel => 'タップで解除';

  @override
  String get feedOptNotFavorited => '未登録';

  @override
  String get feedOptAiEnrichTitle => 'AI 解析／タグ取得';

  @override
  String get feedOptCachedDeleteTitle => 'キャッシュ済み · 削除';

  @override
  String get feedOptCacheToLocalTitle => '端末にキャッシュ';

  @override
  String get feedOptCachedBadge => '保存済';

  @override
  String get feedOptTempCleanableBadge => '一時保存';

  @override
  String get feedOptDownloadedTitle => '写真アプリに保存済み';

  @override
  String get feedOptDownloadingTitle => '写真アプリに保存中…';

  @override
  String get feedOptPromoteCacheTitle => 'キャッシュを永久保存へ';

  @override
  String get feedOptDownloadPermanentTitle => '写真アプリへ保存（永久）';

  @override
  String get feedOptDownloadedBadge => '保存済';

  @override
  String get feedOptDownloadingBadge => '保存中';

  @override
  String get feedOptQuickPromoteBadge => '即保存';

  @override
  String get feedOptExemptCleanBadge => '保護対象';

  @override
  String get feedOptVideoDetailsTitle => '動画の詳細';

  @override
  String get feedOptVideoDetailsTrailing => 'コーデック／解像度／ビットレート';

  @override
  String get feedOptBrightnessTitle => '明るさ';

  @override
  String get feedOptResetDefault => '戻す';

  @override
  String get feedOptVolumeTitle => '音量';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent%（ブースト）';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return '$percent% ブースト';
  }

  @override
  String get feedOptVideoFitTitle => '画面比率';

  @override
  String get feedOptVideoZoomTitle => '画面ズーム';

  @override
  String get feedOptPlaybackOrderTitle => '再生順';

  @override
  String get feedOptCastTitle => 'キャスト';

  @override
  String get feedOptCastTrailing => 'ワイヤレス表示設定';

  @override
  String get feedOptAudioOnlyTitle => '音声モード';

  @override
  String get feedOptAudioOnlyOnTrailing => 'オン（タップで終了）';

  @override
  String get feedOptAudioOnlyOffTrailing => '画面オフ／バックグラウンド再生';

  @override
  String get feedOptClearScreenTitle => 'クリア表示';

  @override
  String get feedOptRotateScreenTitle => '画面を回転';

  @override
  String get feedOptClearScreenOffTrailing => 'ボタンと文字を隠す';

  @override
  String get feedDetailsSourceLocal => 'ローカルライブラリ';

  @override
  String get feedDetailsSourceSmb => 'SMB 共有';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'NFS 共有';

  @override
  String get feedDetailsSourceRemoteFeed => '購読／検出ストリーム';

  @override
  String get feedDetailsSourceScript => '拡張ソース';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return '映像 $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return '音声 $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'タイトル';

  @override
  String get feedDetailsFieldContainer => 'コンテナ';

  @override
  String get feedDetailsFieldVideoCodec => '映像コーデック';

  @override
  String get feedDetailsFieldAudioCodec => '音声コーデック';

  @override
  String get feedDetailsFieldResolution => '解像度';

  @override
  String get feedDetailsFieldFps => 'フレームレート';

  @override
  String get feedDetailsFieldBitrate => 'ビットレート';

  @override
  String get feedDetailsFieldDuration => '再生時間';

  @override
  String get feedDetailsFieldSize => 'ファイルサイズ';

  @override
  String get feedDetailsFieldSource => 'ソース';

  @override
  String get feedDetailsFieldPath => 'パス／URL';

  @override
  String get feedSpeedPickerTitle => '再生速度';

  @override
  String get feedSpeedNormal1x => '1.0x 標準';

  @override
  String get feedZoomRestoredToast => 'ズーム解除';

  @override
  String feedZoomPercentToast(String pct) {
    return 'ズーム $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => '1 倍速に戻しました';

  @override
  String get feedSpeedLocked2xToast => '2 倍速にロックしました';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return '$speed に切り替えました';
  }

  @override
  String get feedZoomResetButton => '戻す';

  @override
  String get feedDeleteReleaseConfirm => '離して削除';

  @override
  String get feedDeleteSlideInHint => '滑らせて削除';

  @override
  String get feedSpeedReleaseRestore1x => '離して 1 倍速へ';

  @override
  String get feedSpeedReleaseLock2x => '離して 2 倍速固定';

  @override
  String get feedSpeedSlideDownLock2x => '下へ滑らせて 2 倍速固定';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return '上下に滑らせて選択 · 離して $speed';
  }

  @override
  String get setFavIconTitle => 'お気に入りアイコン';

  @override
  String get setFavIconBuiltinSection => '内蔵アイコン';

  @override
  String get setFavIconCustomSection => 'カスタムアイコン';

  @override
  String get setFavIconCustomFeatureName => 'カスタムお気に入りアイコン';

  @override
  String get setFavIconCustomProDesc =>
      '画像を読み込んでアイコンにする機能は Pro 限定です。内蔵アイコンは無料で使えます。';

  @override
  String get setFavIconWebUnsupported => 'Web プレビューでは画像読込に対応していません';

  @override
  String get setFavIconPickerTitle => 'カスタムアイコンを選択';

  @override
  String get setFavIconImportedSnack => 'カスタムアイコンを適用しました';

  @override
  String get setFavIconImportRowTitle => '写真から読み込む（PNG／JPG）';

  @override
  String get setFavIconImportSelectedSub => '適用済み · タップで変更';

  @override
  String get setFavIconImportEmptySub => '背景透過 PNG がおすすめです';

  @override
  String get setFavIconClearRestore => 'カスタムアイコンを解除して戻す';

  @override
  String get setFavIconDisplayModeSection => '表示モード';

  @override
  String get setFavIconHiddenSub => '再生画面では非表示にします（長押しメニューとダブルタップ通知で確認可）';

  @override
  String get setGestureTitle => 'ジェスチャー設定';

  @override
  String get setGesturePortraitSection => '縦画面フィード';

  @override
  String get setGestureLandscapeSection => '横画面全画面';

  @override
  String get setGestureVerticalSection => '縦スワイプ調整（左／右 1/4）';

  @override
  String get setGestureLeftBrightnessTitle => '左側スワイプで明るさ調整';

  @override
  String get setGestureLeftBrightnessSub => '左 1/4 を上下に滑らせて明るさ調整（5%〜100%）';

  @override
  String get setGestureRightVolumeTitle => '右側スワイプで音量調整';

  @override
  String get setGestureRightVolumeSub => '右 1/4 を上下に滑らせて音量調整（0%〜200%）';

  @override
  String get setGestureEdgeSection => '端の長押し動作（クラシック · 左／右 1/4）';

  @override
  String get setGestureLeftEdgeTitle => '左端の長押し';

  @override
  String get setGestureLeftEdgeSheetTitle => '左端長押しの機能';

  @override
  String get setGestureRightEdgeTitle => '右端の長押し';

  @override
  String get setGestureRightEdgeSheetTitle => '右端長押しの機能';

  @override
  String get setGestureQuickBothVariable => '両端・多段階倍速';

  @override
  String get setGestureQuickBothFixed2x => '両端・固定 2x';

  @override
  String get setGestureSpeedBarSection => '端長押しの倍速バー表示';

  @override
  String get setGestureClassicTitle => 'クラシック';

  @override
  String get setGestureClassicSub => 'タップで再生/停止 · ダブルタップでお気に入り · 長押しでメニュー';

  @override
  String get setGestureDouyinTitle => 'ショート動画モード';

  @override
  String get setGestureDouyinSub => 'タップで UI 表示切替 · ダブルタップで再生/停止 · 長押しで倍速';

  @override
  String get setVideoFitTitle => '画面比率と表示サイズ';

  @override
  String get setVideoFitLandscapeSection => '横画面全画面（推奨：画面に合わせる）';

  @override
  String get setVideoFitPortraitSection => '縦画面フィード（推奨：全体表示）';

  @override
  String get setVideoFitContainTitle => '全体表示（元の比率）';

  @override
  String get setVideoFitContainSub => '映像をすべて表示します（黒帯が出る場合あり）';

  @override
  String get setVideoFitCoverTitle => '画面に合わせる（トリミング）';

  @override
  String get setVideoFitCoverSub => '比率を保って黒帯を消し、端をわずかに切り抜きます';

  @override
  String get setVideoFitFillTitle => '引き伸ばす（強制フィット）';

  @override
  String get setVideoFitFillSub => '切り抜かずに画面全体を埋めます（わずかに歪む場合あり）';

  @override
  String get setNetFeedTitle => '購読・WebDAV 設定';

  @override
  String get setNetFeedSavedSnack => '購読・WebDAV 設定を保存しました';

  @override
  String get setNetFeedIntro =>
      'M3U／JSON 購読とストリームの共通ヘッダーと更新間隔を設定します。各ソースで個別に上書きできます。';

  @override
  String get setNetFeedUaLabel => '標準 User-Agent（任意）';

  @override
  String get setNetFeedRefererLabel => '標準 Referer（任意）';

  @override
  String get setNetFeedRefreshTitle => '自動更新間隔';

  @override
  String setNetFeedRefreshSub(String hours) {
    return '$hours 時間ごとに更新を確認';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours 時間';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days 日';
  }

  @override
  String get setNetCacheTitle => 'ネットワークキャッシュ';

  @override
  String get setNetCacheThumbClearedSnack => 'サムネイルキャッシュを消去しました';

  @override
  String get setNetCacheClearedSnack => 'ネットワーク動画キャッシュを消去しました';

  @override
  String get setNetCacheStrategySheetTitle => 'キャッシュの実行条件';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'サムネイル取得ポリシー';

  @override
  String get setNetCacheRetentionSheetTitle => 'キャッシュ保持期間';

  @override
  String get setNetCacheThumbCapSheetTitle => 'サムネイル上限';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'プレビューフォルダを更新しました（再スキャン後に反映）';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'キャッシュ容量上限';

  @override
  String get setNetCacheIosLocTitle => 'iOS 保存先';

  @override
  String get setNetCacheStorageSection => '容量と消去';

  @override
  String get setNetCacheUsageTitle => '動画キャッシュ使用量';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return '使用中 $size（$count 件）· 上限 $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'キャッシュタスクと進捗';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count 件進行中';
  }

  @override
  String get setNetCacheTasksViewList => '一覧を見る';

  @override
  String get setNetCachePolicySection => '自動キャッシュと保持設定';

  @override
  String get setNetCacheStrategyTitle => '実行条件';

  @override
  String get setNetCacheRetentionTitle => '保持期間';

  @override
  String get setNetCacheMaxSizeTitle => '容量上限';

  @override
  String get setNetCacheThumbPolicyTitle => 'ネットワーク動画サムネイル';

  @override
  String get setNetCacheSidecarTitle => 'NAS の既存サムネイルを優先';

  @override
  String get setNetCacheSidecarSub => '同フォルダやプレビューフォルダの同名画像を優先して使います';

  @override
  String get setNetCacheRemoteFolderTitle => 'プレビューサブフォルダ名';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return '使用中 $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'カンマ区切りで複数指定できます。同名の JPG／PNG／WebP 画像を優先読込します。';

  @override
  String get setNetCacheRestoreDefault => '標準に戻す';

  @override
  String get setPlaybackTitle => '再生と表示';

  @override
  String get setPlaybackImmersiveSection => '没入型全画面';

  @override
  String get setPlaybackImmersiveTitle => 'ステータスバーを隠す';

  @override
  String get setPlaybackImmersiveSub => '再生中に時刻や電池アイコンを隠し、上端スワイプで一時表示します';

  @override
  String get setPlaybackAutoClearSection => '縦画面の自動非表示（クラシック）';

  @override
  String get setPlaybackAutoClearDesc =>
      '操作しない時間が続くとボタンや下部バーを自動で隠します。タップで再表示できます。';

  @override
  String get setPlaybackAutoClearCustomChip => '自動非表示時間';

  @override
  String get setPlaybackAutoClearDelayLabel => '非表示までの時間';

  @override
  String get setPlaybackAutoClearDelayHint => '例：3';

  @override
  String get setPlaybackSecondsSuffix => '秒';

  @override
  String get setPlaybackAutoClearDelayHelper => '1〜600 秒（標準 3 秒）';

  @override
  String get setPlaybackHideBottomBarTitle => 'フィードで下部バーを隠す';

  @override
  String get setPlaybackHideBottomBarSub => '4 つのタブを隠し、動画切り替え時のちらつきを防ぎます';

  @override
  String get setPlaybackBottomBarWakeLabel => '下部バーの再表示方法';

  @override
  String get setPlaybackWakeBackOnly => '戻る操作のみ';

  @override
  String get setPlaybackWakeTapOrBack => 'タップ／戻る操作';

  @override
  String get setPlaybackWakeBackOnlyDesc => 'タップ再生/停止では表示せず、戻る操作でのみ下部バーを表示します。';

  @override
  String get setPlaybackWakeTapOrBackDesc => 'タップで操作表示、または戻る操作で下部バーを表示します。';

  @override
  String get setPlaybackAutoResumeSection => '自動レジューム（前回位置から再開）';

  @override
  String get setPlaybackAutoResumeTitle => '自動レジュームを有効化';

  @override
  String get setPlaybackAutoResumeSub => '再度開いたときに前回の再生位置へ移動します';

  @override
  String get setPlaybackResumeMinLabel => '対象の最短動画時間';

  @override
  String get setPlaybackMinutesSuffix => '分';

  @override
  String get setPlaybackResumeMinHelper => '0 で無制限（標準 3 分以上・短編の誤移動を防止）';

  @override
  String get setPlaybackResumeToastTitle => '再開時に通知を表示';

  @override
  String get setPlaybackResumeToastSub => '移動後に右下で「XX:XX から再開しました」と通知します';

  @override
  String get setPlaybackResumeSafeRule =>
      '安全条件：10 秒以上視聴済みで残り 15 秒以上（進行度 95% 未満）の時のみ動作します。';

  @override
  String get setPlaybackInfoSection => '画面情報表示';

  @override
  String get setPlaybackResBadgeTitle => '開始時の解像度表示';

  @override
  String get setPlaybackResBadgeSub => '再生開始や切替時に解像度（例：1920 x 1080）を 3 秒間表示します';

  @override
  String get setPlaybackZoomResetTitle => 'ズームリセットボタン';

  @override
  String get setPlaybackZoomResetSub => 'ピンチ拡大後に「戻す」ボタンを表示します（2 本指タップでも復元可）';

  @override
  String get setPlaybackVisualSection => '画面とアイコン';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return '縦 $portrait · 全画面 $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack => 'ダウンロード URL をコピーしました。ブラウザで開いてください';

  @override
  String setUpdateAvailableTitle(String tag) {
    return '新バージョン $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return '現在：$version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      '新バージョンが公開されました。上書きインストールでデータはそのまま引き継がれます。';

  @override
  String get setUpdateIgnoreBtn => '無視';

  @override
  String get setUpdateLaterBtn => 'あとで';

  @override
  String get setUpdateNowBtn => '今すぐ更新';

  @override
  String get setUpdateCheckFailedTitle => '更新確認に失敗しました';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\n後ほど再試行するか、GitHub Releases・ミラーサイト・QQ グループから入手してください。';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'ミラー';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'インストーラを起動できませんでした。ブラウザからダウンロードしてください。';

  @override
  String get setUpdateDownloadingPct => 'ダウンロード中…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return '$tag をダウンロード中';
  }

  @override
  String get setUpdateNeedsPermTitle => 'インストール権限が必要です';

  @override
  String get setUpdateDlFailedTitle => '更新のダウンロードに失敗';

  @override
  String get setUpdateNeedsPermBody =>
      'APK のダウンロードが完了しました。\n\n設定で「AIxPlayer による不明なアプリのインストール」を許可し、「再インストール」をタップしてください。';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nブラウザからダウンロードページを開くこともできます。';
  }

  @override
  String get setUpdateNetworkErrorFallback => '通信エラー';

  @override
  String get setUpdateRetryInstallBtn => '再インストール';

  @override
  String get setStatsTitle => '視聴レポートと統計';

  @override
  String get setStatsPeriodDay => '日';

  @override
  String get setStatsPeriodWeek => '週';

  @override
  String get setStatsPeriodMonth => '月';

  @override
  String get setStatsPeriodYear => '年';

  @override
  String get setStatsPeriodCustom => '指定';

  @override
  String get setStatsWindowAll => '全期間';

  @override
  String setStatsWindowYear(String year) {
    return '$year 年';
  }

  @override
  String get setStatsWindowCustom => '指定期間';

  @override
  String get setStatsAdvFilterTitle => '期間の詳細指定';

  @override
  String get setStatsQuickRanges => 'クイック選択';

  @override
  String get setStatsYesterday => '昨日';

  @override
  String get setStatsLast7Days => '過去 7 日';

  @override
  String get setStatsLast30Days => '過去 30 日';

  @override
  String get setStatsLastMonth => '先月';

  @override
  String get setStatsLastYear => '昨年';

  @override
  String get setStatsDatePickerHelp => '任意の期間を選択';

  @override
  String get setStatsCustomRangeBtn => '日付範囲を指定';

  @override
  String get setStatsDurZeroMin => '0 分';

  @override
  String setStatsDurMin(String mins) {
    return '$mins 分';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours 時間';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours 時間 $mins 分';
  }

  @override
  String get setStatsAdvFilterTooltip => '期間を指定（詳細絞り込み）';

  @override
  String get setStatsPeriodHint => '最終視聴日に基づいて集計 · 日付タップで期間指定';

  @override
  String get setStatsHeroAllLabel => '累計視聴時間（推定）';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return '$periodの視聴時間（推定）';
  }

  @override
  String get setStatsMetricPlays => '再生回数';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count 回';
  }

  @override
  String get setStatsMetricCompletion => '平均視聴率';

  @override
  String get setStatsMetricFavRatio => 'お気に入り率';

  @override
  String get setStatsRankTitle => '再生ランキング（タップで再生）';

  @override
  String get setStatsRankRewatched => 'よく見る動画';

  @override
  String get setStatsRankLongest => '長時間視聴';

  @override
  String get setStatsRankRecent => '最近視聴';

  @override
  String get setStatsRankEmptyAll => 'まだ視聴履歴がありません';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return '$periodの視聴履歴はありません';
  }

  @override
  String get setStatsRankPlayerTitle => 'ランキング';

  @override
  String get setStatsLibraryTitle => 'ライブラリ構成と容量';

  @override
  String get setStatsNetworkLibLabel => 'ネットワーク（NAS）';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count 本 · $size';
  }

  @override
  String get setStatsCatRankTitle => 'よく見る分類';

  @override
  String get setStatsCatRankSub => '再生数・視聴率・お気に入りから算出';

  @override
  String get setStatsCatRankEmpty => '十分なデータがありません';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% 一致';
  }

  @override
  String get setStatsTagRankTitle => 'よく見るタグ Top 8';

  @override
  String get setStatsTagRankEmpty => 'タグ付きの視聴履歴はありません';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag（$count 本）';
  }

  @override
  String get setStatsUngrouped => '未分類';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '再生 $plays 回 · $watch · 視聴率 $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack => 'PIN の保存に失敗しました。安全な保存領域の権限を確認してください';

  @override
  String get setPinSavedSnack => 'PIN を暗号化してロックを有効化しました';

  @override
  String get setLlmTestingStatus => '接続をテスト中…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return '最新バージョンです（$version）';
  }

  @override
  String get setUpdateNetworkRetryFallback => '通信エラー。後で再試行してください';

  @override
  String get setLangSectionTop20 => '主要言語（上位 20 · 精査済み）';

  @override
  String get setLangSectionExtended => 'その他の言語（拡張対応）';

  @override
  String get setGestureShortClassic => 'クラシック';

  @override
  String get setGestureShortDouyin => 'ショート';

  @override
  String get setStartupTabTitle => '起動時のタブ';

  @override
  String setStartupTabSub(String tab) {
    return '次回起動時に開く画面：$tab';
  }

  @override
  String get setFeedSourceAllSummary => 'すべての動画（ローカル＋ネットワーク）';

  @override
  String get setFeedSourceCustomEmpty => 'カスタム（未選択）';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'カスタム（$sources ソース · $folders フォルダ）';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'カスタム（$sources ソース選択）';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'カスタム：$names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'カスタム：$names ほか $count 件';
  }

  @override
  String get setAiHelpTitle => '対応プロトコルとモデル';

  @override
  String get setAiHelpS1Title => '1. API プロトコル';

  @override
  String get setAiHelpS1Body =>
      'OpenAI 互換の Chat Completions に対応：\n• 接続テスト：GET <Base URL>/models\n• 解析・検索・推奨：POST <Base URL>/chat/completions\n• 認証：Authorization: Bearer <API Key>（ローカル時は空欄可）';

  @override
  String get setAiHelpS2Title => '2. モデル要件（重要）';

  @override
  String get setAiHelpS2Body =>
      '映像解析は image_url（data:image/jpeg;base64,...）でフレームを送信するため、画像認識（Vision／マルチモーダル）対応モデルが必要です。テキスト専用モデルは意味検索とおすすめのみ使えます。';

  @override
  String get setAiHelpS3Title => '3. Base URL の例';

  @override
  String get setAiHelpS3Body =>
      '• Ollama（ローカル／LAN）：http://192.168.1.100:11434/v1\n  例：qwen2.5-vl:7b、gemma3\n• LM Studio：http://192.168.1.100:1234/v1\n• Google AI Studio（Gemini 互換）：\n  https://generativelanguage.googleapis.com/v1beta/openai\n• その他互換 API（vLLM、OpenAI、OpenRouter など）：/v1 で終わる URL、API キー、Vision モデル名を入力してください。';

  @override
  String get setAiHelpS4Title => '4. プライバシー';

  @override
  String get setAiHelpS4Body =>
      'フレームや情報は、AI 解析・検索・おすすめを実行した時だけ指定先へ送信されます。LAN 内のサーバーなら外部へ送信されません。';

  @override
  String setThemeLockedFeatureName(String name) {
    return '$name テーマ';
  }

  @override
  String get setThemeLockedProDesc =>
      '無料版では 3 テーマ（iOS ダーク／iOS ライト／オーロラシアン）が使えます。残りの 7 テーマは Pro 限定です。';

  @override
  String get setSectionAdvanced => '高度な機能';

  @override
  String get setAutoPlayEnterFeedTitle => 'フィード表示時に自動再生';

  @override
  String get setAutoPlayEnterFeedSub => 'オフにすると切替時も一時停止を保ち、不意の音出しを防ぎます';

  @override
  String get setFeedSourceTitle => 'フィードのソース';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return '縦 $portrait · 横 $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => '没入表示 · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return '非表示 $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return '再開 ≥$min 分';
  }

  @override
  String get setPlaybackResumeAnyShort => '再開 制限なし';

  @override
  String get setPlaybackResumeOffShort => '再開 オフ';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return '使用中 $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'ネットワークとスクリプト';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'M3U／JSON 共通設定 · $hours 時間ごとに更新';
  }

  @override
  String get setSectionStats => '視聴統計';

  @override
  String get setStatsEntryTitle => '視聴レポート';

  @override
  String get setStatsEntrySub => '視聴時間・視聴率・よく見る分類とタグを確認';

  @override
  String get setStatsProFeatureName => '視聴統計レポート';

  @override
  String get setStatsProDesc => '視聴時間・ランキング・ライブラリ分析は Pro 限定機能です。';

  @override
  String get setAiHelpEntrySub => 'OpenAI 互換 API・Vision 要件・URL 例を確認';

  @override
  String get setAiModelLabel => 'モデル名';

  @override
  String get setAiApiKeyLabel => 'API キー（任意）';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API キー（任意 · ポスター取得）';

  @override
  String get setAiTmdbKeyHint => '空欄時は .nfo を優先し、なければ AI 解析を使用';

  @override
  String get setAiStrategyTitle => 'AI タグ付けポリシー';

  @override
  String get setAiCategoryMgrTitle => '分類とタグ管理';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats 分類 · $tags 個の AI タグ（一括作成可）';
  }

  @override
  String get setSectionCommunityPro => 'コミュニティと Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · 有効';

  @override
  String get setProActivateTileTitle => 'AIxPlayer Pro を有効化';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier（ID：$id）';
  }

  @override
  String get setProActivateTileSub => 'オフラインキー（AIX-...）で全機能を解除';

  @override
  String get setQqGroupTitle => 'AIxPlayer 公式 QQ グループ';

  @override
  String setQqGroupSub(String group) {
    return '番号：$group（ご要望・質問・Pro キー入手）';
  }

  @override
  String get setVersionLoading => 'バージョン情報を取得中…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro（$tier）';
  }

  @override
  String get setLicenseProDebug => 'Pro（デバッグ）';

  @override
  String get setLicenseFree => '無料版';

  @override
  String get setAppVersionTitle => 'バージョン';

  @override
  String get setVersionCopiedSnack => 'バージョンと環境情報をコピーしました';

  @override
  String get setCheckUpdateTitle => '更新を確認';

  @override
  String get setCheckUpdateChecking => '最新バージョンを確認中…';

  @override
  String get setCheckUpdateIdle => '自動確認は静かに行い、手動確認時のみ通知します';

  @override
  String get setPinDialogTitle => 'プライバシー PIN を設定';

  @override
  String get setPinDialogLabel => '4〜6 桁の数字を入力';

  @override
  String get setPinDialogMinErr => '4 桁以上の数字を入力してください';

  @override
  String get libSizeFilterLabel => 'サイズ';

  @override
  String get libSizeUnlimited => '指定なし';

  @override
  String get libSizeFilterTitle => 'ファイルサイズで絞り込み';

  @override
  String get libSizeRangeInvalid => '範囲が無効です';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '$matched／$total 件一致';
  }

  @override
  String get libSizeQuickRanges => 'クイック選択';

  @override
  String get libSizeDragToAdjust => 'ドラッグで範囲調整';

  @override
  String get libSizeNoLimit => '無制限';

  @override
  String get libSizeExactInputHint => '直接入力（空欄で無制限）';

  @override
  String get libSizeMin => '最小';

  @override
  String get libSizeMax => '最大';

  @override
  String get libSizeMinGreaterThanMax => '最小値は最大値以下にしてください';

  @override
  String get libSizeIncludeUnknown => 'サイズ不明の動画を含める';

  @override
  String get libSizeIncludeUnknownSub => '範囲指定時にサイズ 0 の動画を残すかどうか';

  @override
  String libSizeApplyMatched(String matched) {
    return '適用（$matched 件）';
  }

  @override
  String get libSizeApplyUnlimited => '適用（指定なし）';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | 再生 $count 回';
  }

  @override
  String libColdExportCopied(String count) {
    return 'H.265 変換用リスト $count 件をコピーしました';
  }

  @override
  String get libColdConfirmMoveTitle => 'ゴミ箱へ移動しますか？';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '$count 件（$size）を選択中です。\nゴミ箱から後から復元できます。実行しますか？';
  }

  @override
  String get libColdConfirmMoveBtn => '移動する';

  @override
  String get libColdConfirmEmptyTitle => 'ゴミ箱を空にしますか？';

  @override
  String get libColdConfirmEmptyBody => 'ゴミ箱内の全動画が完全削除されます。復元できません。よろしいですか？';

  @override
  String get libColdEmptyConfirmBtn => '完全削除';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '$selected／$total 件選択（$size）';
  }

  @override
  String get libColdEmptyState => '長期間未視聴の大容量動画はありません';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · 再生 $count 回 · $path';
  }

  @override
  String get libDupNoneFound => '重複動画は見つかりませんでした';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '完全一致 $exact 組（$reclaim 節約可）· 類似 $suspected 組';
  }

  @override
  String get libDupSelectExtras => '余分なコピーを選択';

  @override
  String get libDupEmptyState => '重複動画は検出されませんでした';

  @override
  String get libDupExactBadge => '完全一致';

  @override
  String get libDupSuspectedBadge => '類似動画';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count 件';
  }

  @override
  String get libDupRecommendedKeep => '保持推奨';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · 再生 $count 回 · $path';
  }

  @override
  String get libCleanupAssistantTitle => '容量整理アシスタント';

  @override
  String get libColdEmptyTrashBtn => 'ゴミ箱を空に';

  @override
  String libCleanupTabCold(String count) {
    return '未視聴の大容量（$count）';
  }

  @override
  String libCleanupTabDup(String count) {
    return '重複動画（$count）';
  }

  @override
  String get libColdExportBtn => '変換リスト書出';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'ゴミ箱へ（$count）';
  }

  @override
  String get libFolderGoUp => '上の階層へ';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos 本 · $subs フォルダ · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos 本 · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'アプリ内限定';

  @override
  String get libFolderActions => 'フォルダ操作';

  @override
  String get libFolderOpen => 'フォルダを開く';

  @override
  String get libFolderPlayAll => 'このフォルダを連続再生';

  @override
  String get libFolderUnhideMenu => '非表示解除（写真に表示）';

  @override
  String get libFolderHideMenu => 'ロック非表示（アプリ内のみ）';

  @override
  String get libAiSearchEx1 => '最近見たお気に入りの動画';

  @override
  String get libAiSearchEx2 => '10 分以上の SF やアクション';

  @override
  String get libAiSearchEx3 => 'NAS の気楽に見られる面白い動画';

  @override
  String get libAiSearchEx4 => '高画質で海や旅行のタグ付き動画';

  @override
  String libAiSearchFailed(String error) {
    return 'AI 検索失敗：$error';
  }

  @override
  String get libAiSearchAllIndexed => '対象動画はすべてインデックス済みです';

  @override
  String libAiSearchBackfillDone(String count) {
    return '$count 本のインデックスを作成しました';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return '作成中断：$error';
  }

  @override
  String get libAiSearchTitle => 'AI 意味検索';

  @override
  String libAiSearchPlayAll(String count) {
    return '連続再生（$count）';
  }

  @override
  String get libAiSearchHint => '見たい動画を自然な言葉で入力…';

  @override
  String get libAiSearchSubmit => '検索';

  @override
  String get libAiSearchScopeAll => 'すべて';

  @override
  String get libAiSearchScopeLocal => 'ローカル';

  @override
  String get libAiSearchScopeNetwork => 'ネットワーク';

  @override
  String get libAiSearchTryLabel => '検索例：';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'AI 解析 · $count 件ヒット';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'オフライン解析 · $count 件ヒット';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'インデックス作成中（$done/$total）…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '未解析の動画が $count 本あります';
  }

  @override
  String get libAiSearchBackfillBtn => '10 本作成';

  @override
  String get libAiSearchEmpty => '一致する動画がありません。表現を変えるかインデックスを作成してください';

  @override
  String get libBadgeLocal => 'ローカル';

  @override
  String libCachePromoteSuccess(String dest) {
    return '$dest に永久保存しました';
  }

  @override
  String get libCachePromoteFailed => '保存失敗。キャッシュが無効になっている可能性があります';

  @override
  String get libCacheTasksTitle => 'ダウンロードとキャッシュ';

  @override
  String get libCacheClearFinished => '完了済みを消去';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return '保存（$total）· $active 件進行中';
  }

  @override
  String libCacheTabDownloads(String total) {
    return '保存（$total）';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'キャッシュ（$total）· $active 件進行中';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'キャッシュ（$total）';
  }

  @override
  String libCountAll(String count) {
    return 'すべて（$count）';
  }

  @override
  String libCacheFilterActive(String count) {
    return '進行中（$count）';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return '完了（$count）';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      '永久ダウンロードはありません\nMovies/AIxPlayer に保存され、自動削除の対象外です';

  @override
  String get libCacheEmptyDownloadsActive => '進行中のダウンロードはありません';

  @override
  String get libCacheEmptyDownloadsCompleted => '完了したダウンロードはありません';

  @override
  String get libCacheEmptyCachesAll =>
      '一時キャッシュはありません\n動画再生や「端末にキャッシュ」で進捗が表示されます';

  @override
  String get libCacheEmptyCachesActive => '進行中のキャッシュはありません';

  @override
  String get libCacheEmptyCachesCompleted => '完了したキャッシュはありません';

  @override
  String get libCacheStatusQueued => '待機中…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return '$received 取得済み…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return '一時停止 · $received／$total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return '一時停止 · $received 取得済み';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return '完了 · $received';
  }

  @override
  String get libCacheStatusCancelled => 'キャンセル済み';

  @override
  String libCacheStatusFailed(String error) {
    return '失敗：$error';
  }

  @override
  String get libCacheUnknownError => '不明なエラー';

  @override
  String get libCacheTooltipPause => '一時停止';

  @override
  String get libCacheTooltipResume => '再開';

  @override
  String get libCacheTooltipCancel => 'キャンセル';

  @override
  String get libCacheTooltipDeleteTask => 'タスクを削除';

  @override
  String get libCacheTooltipPromote => '永久保存へ変換';

  @override
  String get libCacheTooltipPlayDownload => '保存動画を再生';

  @override
  String get libCacheTooltipPlayCache => 'キャッシュ再生';

  @override
  String get libTagBatchCreateCatsTitle => '分類を一括作成';

  @override
  String get libTagBatchCreateCatsSub => '改行・カンマ・読点で区切ってまとめて作成できます：';

  @override
  String get libTagBatchCreateCatsHint => '例：ジャンル、雰囲気、出演\nまたは 1 行に 1 つ';

  @override
  String get libTagCreateAction => '作成';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '$count 個の分類を作成しました';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return '「$category」にタグを一括追加';
  }

  @override
  String get libTagBatchAddToCatSub => 'カンマ・読点・#・改行区切りで追加（他分類のタグはここへ移動）：';

  @override
  String get libTagBatchAddToCatHint => '例：アクション、SF、ミステリー\nまたは #ドラマ #高画質';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '$count 個のタグを「$category」に追加しました';
  }

  @override
  String get libTagRenameCatTitle => '分類名を変更';

  @override
  String get libTagCatNameLabel => '分類名';

  @override
  String libTagPickColorTitle(String category) {
    return '「$category」のカラー';
  }

  @override
  String get libTagApplyTplTitle => 'テンプレートを適用';

  @override
  String get libTagAiGenTplBtn => 'AI 生成';

  @override
  String get libTagTplMergeTitle => '既存の分類に追加統合（推奨）';

  @override
  String get libTagTplMergeOnSub => '既存の分類とタグを残し、足りない項目のみ追加';

  @override
  String get libTagTplMergeOffSub => '現在の分類をクリアしてテンプレートで置き換え';

  @override
  String libTagTplAppliedSnack(String title) {
    return '「$title」を適用しました';
  }

  @override
  String get libTagTplApplyBtn => '適用';

  @override
  String get libTagAiGenTplProName => 'AI 分類テンプレート生成';

  @override
  String get libTagAiGenTplProDesc =>
      'ライブラリ内容から AI が分類を自動生成する機能は Pro 限定です。内蔵テンプレートは無料で使えます。';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return '$count 個の分類を生成して統合しました';
  }

  @override
  String get libTagNeedAtLeastOneCat => '先に分類を 1 つ以上作成してください';

  @override
  String libTagMoveSelectedTitle(String count) {
    return '選択した $count 個のタグの移動先';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count 個のタグ';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '$count 個のタグを移動しました';
  }

  @override
  String get libTagNeedTwoToMerge => '統合するには 2 個以上選択してください';

  @override
  String libTagMergedSnack(String count, String target) {
    return '$count 個のタグを #$target に統合しました';
  }

  @override
  String get libTagBatchDeleteTitle => 'タグを一括削除しますか？';

  @override
  String libTagBatchDeleteBody(String count) {
    return '選択した $count 個のタグを全動画から外します（動画ファイルは削除されません）。';
  }

  @override
  String get libTagRemoveBtn => '削除';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '$count 個のタグを削除しました';
  }

  @override
  String get libTagUngrouped => '未分類';

  @override
  String libTagSingleActionSub(String category, String count) {
    return '分類：$category · $count 本の動画';
  }

  @override
  String get libTagMoveToOtherCat => '別の分類へ移動';

  @override
  String get libTagRenameSyncAll => '名前変更（全動画に反映）';

  @override
  String get libTagRemoveFromCatKeepUngrouped => '分類から外す（未分類に残す）';

  @override
  String get libTagDeleteFromAllVideos => '全動画から完全削除';

  @override
  String get libTagRenameTitle => 'タグ名を変更';

  @override
  String get libTagNewNameLabel => '新しいタグ名';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag を #$newTag に変更しました';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag を分類から外しました';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag を全動画から削除しました';
  }

  @override
  String get libTagAiPolicyTitle => 'AI 分類ポリシー';

  @override
  String get libTagAiBuildTplShort => 'AI 作成';

  @override
  String libTagCatGroupHeader(String count) {
    return '分類（$count）';
  }

  @override
  String get libTagTemplatesBtn => 'テンプレ';

  @override
  String get libTagBatchCreateShort => '一括作成';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count タグ · タップで閉じる';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count タグ · タップで開く';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return '分類「$category」を削除しました';
  }

  @override
  String get libTagBatchAddTagsMenu => 'タグを一括追加';

  @override
  String get libTagDeleteCatMenu => '分類を削除';

  @override
  String get libTagCatEmptyHint => 'タグがありません。下から一括追加できます';

  @override
  String get libTagBatchAddShort => 'タグ追加';

  @override
  String get libTagSearchHint => 'タグ名を検索…';

  @override
  String libTagFilterUngrouped(String count) {
    return '未分類（$count）';
  }

  @override
  String libTagFilterUnused(String count) {
    return '未使用（$count）';
  }

  @override
  String get libTagSelectAllVisible => '表示中を全選択';

  @override
  String get libTagEmptyFilter => '一致するタグがありません';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count 本';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count 個選択中';
  }

  @override
  String get libTagManagerTitle => '分類とタグ';

  @override
  String get libTagMultiSelectTooltip => '複数選択';

  @override
  String libTagPoolTab(String count) {
    return '全タグ（$count）';
  }

  @override
  String get libTagMoveCatBtn => '移動';

  @override
  String get libTagMergeBtn => '統合';

  @override
  String get libTagCleanupBtn => '削除';

  @override
  String libTagParsedCount(String count) {
    return '$count 件を認識：';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return '$count 個のタグを統合';
  }

  @override
  String get libTagMergeDialogSub => '以下のタグを 1 つに統合し、全動画を更新します：';

  @override
  String get libTagMergeTargetLabel => '統合後のタグ名';

  @override
  String get libTagMergeConfirmBtn => '統合する';

  @override
  String get libTagAiTplEmptyErr => '有効な分類が返りませんでした。説明を補って再試行してください';

  @override
  String libTagAiTplGenFailed(String error) {
    return '生成失敗：$error';
  }

  @override
  String get libTagAiTplDialogTitle => 'AI 分類プラン生成';

  @override
  String get libTagAiTplDialogSub =>
      'ライブラリの傾向を入力してください（空欄可。既存タイトルとタグから自動設計します）：';

  @override
  String get libTagAiTplDialogHint => '例：アニメ・MMD、キャンプ Vlog、SF 映画…';

  @override
  String get libTagAiTplGenerating => '生成中…';

  @override
  String get libTagAiTplGenAndMerge => '生成して統合';

  @override
  String get libSrcPasswordSavedKeep => 'パスワード（保存済み・空欄で維持）';

  @override
  String get libSrcPasswordKeepOrig => 'パスワード（空欄で元のまま維持）';

  @override
  String get libSrcPasswordKeep => 'パスワード（空欄で維持）';

  @override
  String get libSrcPasswordOptional => 'パスワード（任意）';

  @override
  String get libSrcNeedHost => 'ホスト／IP アドレスを入力してください';

  @override
  String get libSrcFetchingShares => '共有フォルダ一覧を取得中…';

  @override
  String get libSrcNoSharesFound => '接続できましたが共有が見つかりません。手入力するか権限を確認してください';

  @override
  String libSrcSharesFound(String count) {
    return '$count 個の共有が見つかりました。選択してください';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host（$count 共有）';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return '選択済み共有：$share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '$count 個の共有を選択：$shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return '共有一覧の取得失敗：$error';
  }

  @override
  String get libSrcFetchingExports => 'NFS エクスポート一覧を取得中…';

  @override
  String get libSrcNoExportsFound =>
      '接続できましたがエクスポートが見つかりません。手入力してください（例：/volume1/video）';

  @override
  String libSrcExportsFound(String count) {
    return '$count 個のエクスポートが見つかりました';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'NFS エクスポートを選択（$host）';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return '選択済み：$exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'エクスポート取得失敗：$error';
  }

  @override
  String get libSrcNeedHostAndExport => 'ホストとエクスポートパスを入力してください';

  @override
  String get libSrcNeedExportPath => 'エクスポートパスを入力または選択してください';

  @override
  String get libSrcTestingNfs => 'NFS 接続テスト中…';

  @override
  String get libSrcTestNfsOk => '接続成功。NFS エクスポートにアクセスできます';

  @override
  String libSrcTestFailed(String error) {
    return '接続失敗：$error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'WebDAV URL を入力してください';

  @override
  String get libSrcTestingWebDav => 'WebDAV 接続テスト中…';

  @override
  String get libSrcDefaultWebDavName => 'WebDAV ストレージ';

  @override
  String get libSrcTestWebDavOk => '接続成功。WebDAV にアクセスできます';

  @override
  String get libSrcCloudGuideTitle => 'クラウドストレージの WebDAV 接続手順';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. PC・NAS・ルーターで OpenList（AList）や CloudDrive2 を動かし、各クラウドにログインします。';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. WebDAV を有効にします（OpenList では 302 リダイレクト推奨）。';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. http://LAN-IP:ポート/dav と認証情報を入力し、「接続テスト」後に保存します。';

  @override
  String get libSrcCloudGuideNote =>
      '注：公式 API が制限されている場合でも、WebDAV 経由は安定して安全です。';

  @override
  String get libSrcNeedHostAndShare => 'ホストを入力し、共有フォルダを選択してください';

  @override
  String get libSrcTestingConn => '接続テスト中…';

  @override
  String get libSrcTestSmbOk => '接続成功。共有にアクセスできます';

  @override
  String get libSrcWebDemoDir => 'Web デモフォルダ';

  @override
  String get libSrcPickLocalDirTitle => 'ローカル動画フォルダを選択';

  @override
  String get libSrcDefaultLocalFolder => 'ローカルフォルダ';

  @override
  String get libSrcDefaultLocalDirName => 'ローカル';

  @override
  String get libSrcDefaultFeedName => '購読ソース';

  @override
  String get libSrcNeedNfsExport => 'NFS エクスポートパスを入力または選択してください';

  @override
  String get libSrcNeedSmbShare => '共有フォルダを入力または選択してください';

  @override
  String get libSrcEditLocalTitle => 'ローカルフォルダを編集';

  @override
  String get libSrcEditNetworkTitle => 'ネットワークソースを編集';

  @override
  String get libAddLocalDir => 'ローカルフォルダ追加';

  @override
  String get libAddNetworkResource => 'ネットワークソース追加';

  @override
  String get libSrcAddTitle => 'ソースを追加';

  @override
  String get libSrcLocalFolderSeg => 'ローカル';

  @override
  String get libSrcProtocolLabel => 'プロトコル';

  @override
  String get libSrcProtoWebDav => 'WebDAV（クラウド連携含む）';

  @override
  String get libSrcProtoFeed => 'M3U／JSON 購読';

  @override
  String get libSrcDisplayNameLabel => '表示名（任意）';

  @override
  String get libSrcWebDavUrlLabel => 'WebDAV URL';

  @override
  String get libSrcUserOptionalLabel => 'ユーザー名（任意）';

  @override
  String get libSrcCloudHintTitle => 'クラウドストレージを視聴しますか？';

  @override
  String get libSrcCloudGuideBtn => '手順';

  @override
  String get libSrcCloudHintSub =>
      'OpenList／AList／CloudDrive2 で WebDAV 化して上の欄に入力してください（302 対応）。';

  @override
  String get libSrcOpenListName => 'OpenList';

  @override
  String get libSrcCloudDrive2Name => 'CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'ホスト／IP *';

  @override
  String get libSrcPortLabel => 'ポート';

  @override
  String get libSrcExportPathRequiredLabel => 'エクスポートパス *';

  @override
  String get libSrcNfsExportHelper => 'NAS 側で非特権ポートを許可。削除には rw 権限が必要';

  @override
  String get libSrcBrowseBtn => '参照';

  @override
  String get libSrcSubdirOptionalLabel => 'サブフォルダ（任意）';

  @override
  String get libSrcFeedUrlLabel => '購読 URL';

  @override
  String get libSrcFeedFormatLabel => '形式';

  @override
  String get libSrcFeedFormatAuto => '自動判定（M3U／JSON）';

  @override
  String get libSrcFeedFormatM3u => 'M3U／M3U8 リスト';

  @override
  String get libSrcFeedFormatJson => 'JSON／MacCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer（任意）';

  @override
  String get libSrcAllLocalVideosChip => '端末の全動画';

  @override
  String get libSrcLocalLibraryShort => '端末ライブラリ';

  @override
  String get libSrcDirPathLabel => 'フォルダパス';

  @override
  String get libSrcPickBtn => '選択';

  @override
  String get libSrcSmbUserLabel => 'ユーザー名（空欄でゲスト）';

  @override
  String get libSrcShareRequiredLabel => '共有フォルダ *';

  @override
  String get libSrcShareHint => 'movies または参照';

  @override
  String get libSrcShareHelper => '「参照」で複数選択可（/ は不要）';

  @override
  String get libSrcMultiShareRootHelper => '複数共有時は各ルートをスキャンします';

  @override
  String get libSrcDomainOptionalLabel => 'ワークグループ／ドメイン（任意）';

  @override
  String get libSrcTestConnBtn => '接続テスト';

  @override
  String get libSrcSaveAndScanBtn => '保存してスキャン';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return '共有フォルダを選択（$host）';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '$selected／$total 選択済み';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return '決定（$count）';
  }

  @override
  String get libWebDemoLibrary => 'Web デモライブラリ';

  @override
  String libOfflineSourcesSuffix(String count) {
    return '（$count ソースがオフライン）';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '$count 本の AI 解析／取得を完了';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return '解析・取得失敗：$error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '$count 本を端末にキャッシュしました';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'キャッシュ失敗：$error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '$count 件のキャッシュを削除しました';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '$count 本を復元しました';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'ゴミ箱から $count 本を復元しました';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '$restored 本復元、$failed 本失敗。元フォルダや同名ファイルを確認してください';
  }

  @override
  String get libRestoreCancelled => '復元をキャンセルしました';

  @override
  String libRestoreFailed(String error) {
    return '復元失敗：$error';
  }

  @override
  String get libBatchDeletePermTitle => '完全に削除しますか？';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return '選択した $count 本（$size）を完全削除しますか？元に戻せません。';
  }

  @override
  String get libPermDeleteBtn => '完全削除';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '$count 本を完全削除しました';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '$count 本をゴミ箱へ移動しました';
  }

  @override
  String get libCleanupCancelled => 'キャンセルしました';

  @override
  String get libDeleteSourceTitle => 'ソースを削除';

  @override
  String libDeleteSourceBody(String name) {
    return '「$name」を削除しますか？\nアプリ内の索引のみ消去され、端末や NAS の元ファイルは削除されません。';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return '「$name」を削除しました';
  }

  @override
  String get libSourceEditConfig => '設定変更';

  @override
  String get libSourceRescan => '再スキャン';

  @override
  String get libSourceSpeedTest => '速度測定';

  @override
  String get libScanCancelledNote => '（手動停止・取得分は保持）';

  @override
  String get libScanLimitNote => '（上限到達・サブフォルダ指定を推奨）';

  @override
  String libScanSkippedNote(String count) {
    return '、$count 個の異常フォルダをスキップ';
  }

  @override
  String libScanRemovedNote(String count) {
    return '、$count 件の無効記録を整理';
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
    return 'スキャン完了：「$name」で $count 本発見$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'スキャン完了：「$name」で $count 本発見、$removed 件の無効記録を整理';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'スキャン完了：「$name」で $count 本発見';
  }

  @override
  String libScanFailed(String error) {
    return 'スキャン失敗：$error';
  }

  @override
  String get libAllFilesAccessTitle => '「すべてのファイルへのアクセス」を許可';

  @override
  String get libAllFilesAccessBody =>
      'フォルダ非表示の初回設定として 1 度だけ許可が必要です。以降はワンタップで切替できます。';

  @override
  String get libAllFilesAccessGrantBtn => '設定を開く';

  @override
  String get libAllFilesAccessDeniedSnack => '権限が許可されていないためキャンセルしました';

  @override
  String get libMigrateLegacyTitle => '旧形式の非公開動画を移行しますか？';

  @override
  String get libMigrateLegacyBody => '移行後はライブラリとフィードから直接再生でき、アプリロックで保護されます。';

  @override
  String libMigrateLegacyDone(String count) {
    return '$count 本を非公開保存へ移行しました';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return '移行未完了：$error';
  }

  @override
  String get libContinueBtn => '続ける';

  @override
  String get libLockHideShort => '非表示';

  @override
  String get libIosMoveProDesc => '写真アプリの動画をアプリ専用領域へ移動します。';

  @override
  String get libIosFilesAppName => '「ファイル」アプリ';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return '$count 本を $dest に戻しますか？';
  }

  @override
  String libIosLockTitle(String count) {
    return '$count 本を非表示にしますか？';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return '復元後、$dest で表示されます。';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return '復元後、$dest に新しい項目として保存されます。';
  }

  @override
  String libIosLockBody(String size) {
    return '約 $size を取り込み、検証後に元動画の削除確認を行います。iCloud や同期端末にも影響します。アプリ削除時に消えるため事前バックアップを推奨します。';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return '$dest に復元しました';
  }

  @override
  String get libIosMovedPrivateSnack => '非公開領域へ移動しました（AIxPlayer 内のみ）';

  @override
  String libIosMoveFailedSnack(String error) {
    return '未完了です。更新して確認してください：$error';
  }

  @override
  String get libIosLockFolderTitle => 'フォルダ全体を非表示にしますか？';

  @override
  String get libIosLockFolderBody =>
      'フォルダ内の全ファイルが「ファイル」からアプリ内へ移動します。アプリ削除で消えるため先にバックアップしてください。';

  @override
  String get libToggleFolderVisFailed => '表示切替に失敗しました';

  @override
  String libFolderHiddenSnack(String name) {
    return '「$name」を非表示にしました（アプリ内のみ）';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '「$name」の非表示を解除しました';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return '更新完了：$count 本の新規動画を発見';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'ローカルは最新です（$count 本）';
  }

  @override
  String get libNetRefreshFailed => 'ネットワーク更新に失敗。接続を確認してください';

  @override
  String libNetRefreshFailNote(String count) {
    return '、$count ソースが失敗';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'ネットワーク更新完了（$count 本$removed$failed）';
  }

  @override
  String get libCleanupProName => '重複検出・容量整理アシスタント';

  @override
  String get libCleanupProDesc => '未視聴大容量の分析と重複指紋整理は Pro 限定機能です。通常削除とゴミ箱は無料です。';

  @override
  String libCleanupFailed(String error) {
    return '整理失敗：$error';
  }

  @override
  String get libIosUnknownLocalSource => 'ローカル動画の元情報を確認できません';

  @override
  String libIosDeletedCount(String count) {
    return '$count 本削除しました';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '$count 本削除、$failed 本失敗（記録保持）';
  }

  @override
  String get libLocalTrashEmpty => 'ローカルのゴミ箱は空です';

  @override
  String get libEmptyLocalTrashTitle => 'ローカルのゴミ箱を空にしますか？';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return '絞り込み外の項目を含む全ローカルゴミ箱動画（$count 本・$size）を削除します。アプリ内ファイルは復元不可。写真削除をキャンセルすると全体を中止します。';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return '絞り込み外の項目を含む全ローカルゴミ箱動画（$count 本・$size）を削除します。アプリ内ファイルは復元不可。';
  }

  @override
  String get libConfirmEmptyBtn => '空にする';

  @override
  String get libEmptyTrashCancelled => '中止しました。すべての動画を保持しています';

  @override
  String libEmptyTrashFailed(String error) {
    return '未完了：$error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash を空にしました（$count 件解放）';
  }

  @override
  String libRestoredItemSnack(String title) {
    return '復元しました：$title';
  }

  @override
  String get libAiSearchProName => 'AI 自然言語検索';

  @override
  String get libAiSearchProDesc =>
      'ライブラリ横断の AI 意味検索と再順位付けは Pro 限定です。キーワード検索とタグ絞り込みは無料です。';

  @override
  String libViewSwitchedSnack(String mode) {
    return '表示切替：$mode';
  }

  @override
  String get libPickBrowseModeTitle => '表示レイアウトを選択';

  @override
  String get libSortNewestShort => '新しい順';

  @override
  String get libSortOldestShort => '古い順';

  @override
  String get libSortNameAscShort => '名前 A-Z';

  @override
  String get libSortNameDescShort => '名前 Z-A';

  @override
  String get libSortSizeDescShort => '容量 大→小';

  @override
  String get libSortSizeAscShort => '容量 小→大';

  @override
  String get libSortDurationDescShort => '時間 長→短';

  @override
  String get libSortDurationAscShort => '時間 短→長';

  @override
  String get libSortLastPlayed => '最近視聴';

  @override
  String get libSortPlayCountDescShort => '再生 多→少';

  @override
  String get libSortPlayCountAscShort => '再生 少→多';

  @override
  String get libSortColdLargeShort => '未視聴大容量';

  @override
  String get libEmptyTrashIos => 'ゴミ箱は空です';

  @override
  String get libEmptyTrashSwipe => 'ゴミ箱（.swipe_trash）は空です';

  @override
  String get libEmptyUnwatched => '未視聴の動画はありません';

  @override
  String get libEmptyDisliked => '「興味なし」の動画はありません';

  @override
  String get libEmptyCached => 'キャッシュ済みのネットワーク動画はありません';

  @override
  String libEmptySizeFilter(String range) {
    return 'サイズ条件（$range）に合う動画はありません';
  }

  @override
  String get libEmptyTagFilter => '選択した分類／タグに合う動画はありません';

  @override
  String get libEmptyNetwork => 'ネットワーク動画がありません（SMB／NFS／WebDAV 対応）';

  @override
  String get libEmptyLocal => 'ローカル動画がありません。右上からスキャンまたは追加してください';

  @override
  String get libTagFilterSheetTitle => '分類とタグで絞り込み';

  @override
  String get libManageCatsBtn => '分類管理';

  @override
  String get libSearchCatOrTagHint => '分類・タグを検索…';

  @override
  String get libCatGroupSelected => 'グループ選択中';

  @override
  String get libFilterWholeCat => 'グループで絞る';

  @override
  String get libCatTagFilterChip => '分類・タグ';

  @override
  String libCatTagFilterChipCount(String count) {
    return '分類・タグ（$count）';
  }

  @override
  String get libSortNewestOpt => '新しい順（日付降順）';

  @override
  String get libSortOldestOpt => '古い順（日付昇順）';

  @override
  String get libSortSizeDescOpt => 'サイズが大きい順';

  @override
  String get libSortSizeAscOpt => 'サイズが小さい順';

  @override
  String get libSortNameAscOpt => '名前 A-Z';

  @override
  String get libSortNameDescOpt => '名前 Z-A';

  @override
  String get libSortDurationDescOpt => '再生時間が長い順';

  @override
  String get libSortDurationAscOpt => '再生時間が短い順';

  @override
  String get libSortPlayCountDescOpt => 'よく見る順';

  @override
  String get libSortPlayCountAscOpt => '再生回数が少ない順';

  @override
  String get libSortColdLargeOpt => '未視聴の大容量を優先';

  @override
  String get libCloseSortMenu => '並び替えを閉じる';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first（$count ソースがオフライン）';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nキャッシュ記録を表示中。保存済み動画は再生できます。';
  }

  @override
  String get libCheckingSourcesBtn => '確認中';

  @override
  String get libSortModeTooltip => '並び替え';

  @override
  String get libClearFiltersBtn => '絞り込み解除';

  @override
  String get libRestoreToPhotosBtn => '写真へ復元';

  @override
  String get libRestoreBtn => '復元';

  @override
  String get libBatchClearCacheBtn => 'キャッシュ削除';

  @override
  String get libBatchCacheSelectedBtn => 'キャッシュ';

  @override
  String get libBatchAiEnrichBtn => 'AI 解析';

  @override
  String get libIosMovingBanner => '移行・検証中です。アプリを閉じずにお待ちください';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode（タップで切替・長押しで選択）';
  }

  @override
  String get libSearchVideosHint => '動画を検索…';

  @override
  String get libClearSearchTooltip => '検索を消去';

  @override
  String get libMoreActionsTooltip => 'その他';

  @override
  String libScanAllLocalDone(String count) {
    return '端末スキャン完了：$count 本発見';
  }

  @override
  String get libMigrateLegacyMenu => '旧非公開動画を移行';

  @override
  String get libScanAllLocalMenu => '端末の全動画をスキャン';

  @override
  String get libCacheTasksMenu => 'キャッシュタスクと進捗';

  @override
  String get libManageSourceTooltip => 'ソース管理';

  @override
  String get libFilterUnwatched => '未視聴';

  @override
  String get libFilterCached => '保存済';

  @override
  String get libEmptyLocalTrashTooltip => 'ローカルゴミ箱を空にする';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'WebDAV スキャン中：$dirs フォルダ · $videos 本発見 · 並列 $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return '$protocol スキャン中：$dirs フォルダ · $videos 本発見$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · $count 件スキップ';
  }

  @override
  String get libStopBtn => '停止';

  @override
  String get libAddNetworkSourceBtn => 'ネットワーク追加';

  @override
  String get libCurrentFolderEmpty => 'このフォルダに動画はありません';

  @override
  String get libBackToRootBtn => 'ルートに戻る';

  @override
  String get libFolderLockProName => 'フォルダ非表示ロック';

  @override
  String get libFolderLockProDesc =>
      'ロックしたフォルダは AIxPlayer 内のみに表示され、写真アプリから隠れます。Pro で解除できます。';

  @override
  String libSpeedTestTitle(String name) {
    return '速度測定 · $name';
  }

  @override
  String get libSpeedTestRunning => '遅延と読み込み速度を測定中…';

  @override
  String libSpeedTestLatency(String ms) {
    return '遅延：$ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return '読込速度：$mbps MB/s（$bits Mbps）';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return '計測：$mb MB／$sec 秒';
  }

  @override
  String get libSpeedTestNoVideos => '動画がないため速度計測をスキップしました';

  @override
  String get libSpeedTestNoSample => '有効な速度データを取得できませんでした';

  @override
  String libSpeedTestQuality(String quality) {
    return '快適度：$quality';
  }

  @override
  String get libSpeedTestFailed => '測定失敗';

  @override
  String get libSpeedTestRetestBtn => '再測定';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count 回';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count 回再生';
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
