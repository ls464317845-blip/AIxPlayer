// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppStringsTr extends AppStrings {
  AppStringsTr([String locale = 'tr']) : super(locale);

  @override
  String get tabFeed => 'Akış';

  @override
  String get tabLibrary => 'Kitaplık';

  @override
  String get tabLocalLibrary => 'Yerel';

  @override
  String get tabNetworkLibrary => 'Ağ';

  @override
  String get tabBrowser => 'Tarayıcı';

  @override
  String get tabSettings => 'Ayarlar';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get sectionAppearanceLanguage => 'Görünüm ve Dil';

  @override
  String get themeTitle => 'Tema';

  @override
  String get languageTitle => 'Dil';

  @override
  String get followSystem => 'Sistemi İzle (Önerilen)';

  @override
  String get followSystemShort => 'Sistem';

  @override
  String get followSystemSubtitle =>
      'Cihaz dilini kullanır; ilk 20 dil için özenle hazırlanmış çeviri';

  @override
  String get searchLanguageHint => 'Dil veya bölge ara…';

  @override
  String get languagePickerTitle => 'Dil Seçin (İlk 20 Özenli)';

  @override
  String get themeIosDark => 'iOS Koyu';

  @override
  String get themeIosLight => 'iOS Açık';

  @override
  String get themeObsidian => 'Obsidyen Altın';

  @override
  String get themeAurora => 'Aurora Camgöbeği';

  @override
  String get themeSakura => 'Sakura Sisi';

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
  String get sectionPlaybackStorage => 'Silme ve Önbellek';

  @override
  String get deleteMoveToTrashTitle => '.swipe_trash\'a Taşı (Önerilen)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Daha sonra Çöp Kutusu filtresinden geri yükleyin veya boşaltın';

  @override
  String get deletePermanentTitle => 'Onaydan Sonra Kalıcı Sil';

  @override
  String get deletePermanentSubtitle =>
      'Dosyaları yerel depolama veya NAS\'tan hemen siler (geri alınamaz)';

  @override
  String get thumbnailCacheTitle => 'Küçük Resim Önbelleği';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return '.nomedia ile gizli · Sınır $cap · Kullanılan $size MB';
  }

  @override
  String get clearCacheButton => 'Temizle';

  @override
  String get cacheClearedSnack => 'Küçük resim önbelleği temizlendi';

  @override
  String get sectionPrivacy => 'Gizlilik ve Güvenlik';

  @override
  String get privacyCurtainTitle => 'Arka Planda Bulanıklaştır ve Duraklat';

  @override
  String get privacyCurtainSubtitle =>
      'Uygulamadan çıkınca ekranı hemen bulanıklaştırır';

  @override
  String get secureScreenTitle => 'Ekran Görüntüsü ve Önizlemeyi Engelle';

  @override
  String get secureScreenSubtitle =>
      'Android son uygulamalar ekranında kareyi gizler (FLAG_SECURE)';

  @override
  String get appLockTitle => 'Uygulama Kilidi (PIN)';

  @override
  String get appLockSubtitle => 'Açılışta veya dönüşte kilit açma iste';

  @override
  String get biometricTitle => 'Biyometrik Kilit Açmaya İzin Ver';

  @override
  String get sectionAiEngine => 'Yapay Zeka Analizi ve Model';

  @override
  String get aiSubtitle =>
      'Otomatik özet, etiketleme ve anlamsal arama için görsel çok modlu modelleri (yerel veya bulut API) destekler.';

  @override
  String get saveAndTestConnection => 'Kaydet ve Test Et';

  @override
  String get testingConnection => 'Test ediliyor…';

  @override
  String get favorite => 'Favori';

  @override
  String get favorited => 'Favorilerde';

  @override
  String get notInterested => 'İlgilenmiyorum';

  @override
  String get undoNotInterested => 'İlgilenmiyorum\'u Geri Al';

  @override
  String get markedNotInterestedSnack => 'İlgilenilmiyor olarak işaretlendi';

  @override
  String get undoAction => 'Geri Al';

  @override
  String get manageTags => 'Etiketleri Yönet';

  @override
  String get tagInputHint => 'Etiket girin (virgülle ayırın)…';

  @override
  String get addTagButton => 'Ekle';

  @override
  String get saveButton => 'Kaydet';

  @override
  String get existingTagsTitle => 'Mevcut Etiketler';

  @override
  String get enterFullscreen => 'Tam Ekran';

  @override
  String get exitFullscreen => 'Tam Ekrandan Çık';

  @override
  String get exitClearScreen => 'Kontrolleri Göster';

  @override
  String get audioOnlyHeader => 'Ses Modu · Arka planda oynatılıyor';

  @override
  String get switchToVideo => 'Videoyu Göster';

  @override
  String get emptyFeedTitle => 'Henüz Video Yok';

  @override
  String get emptyFeedSubtitle =>
      'Yerel klasör veya yerel ağ NAS (SMB) paylaşımı eklemek için Kitaplık\'a gidin ve kaydırmaya başlayın.';

  @override
  String get scanLocalNow => 'Cihaz Videolarını Yükle';

  @override
  String get goToLibrary => 'Kitaplığı Aç';

  @override
  String get viewsUnit => 'izlenme';

  @override
  String get libraryTitle => 'Kitaplık';

  @override
  String get localLibraryTitle => 'Yerel';

  @override
  String get networkLibraryTitle => 'Ağ';

  @override
  String get allSources => 'Tüm Kaynaklar';

  @override
  String get filterAll => 'Tümü';

  @override
  String get filterFavorites => 'Favoriler';

  @override
  String get filterDisliked => 'Beğenilmeyen';

  @override
  String get filterTrash => 'Çöp Kutusu';

  @override
  String get searchLibraryHint => 'Başlık veya etiket ara…';

  @override
  String get tagMatchAny => 'Herhangi Biri';

  @override
  String get tagMatchAll => 'Tümü';

  @override
  String get clearTagFilter => 'Etiket Filtresini Temizle';

  @override
  String get batchSelect => 'Seç';

  @override
  String get exitBatchSelect => 'Bitti';

  @override
  String get selectAll => 'Tümünü Seç';

  @override
  String get deselectAll => 'Seçimi Kaldır';

  @override
  String get restoreInterested => 'Geri Yükle';

  @override
  String get deleteSelected => 'Sil';

  @override
  String get autoPlayNext => 'Sonrakini Otomatik Oynat';

  @override
  String get autoPlayNextHint => 'Video bitince otomatik olarak sonrakine geç';

  @override
  String get cleanupToTrash => 'Çöp Kutusuna Taşı';

  @override
  String get tagFilterLabel => 'Etiketler';

  @override
  String get commonCancel => 'İptal';

  @override
  String get commonConfirm => 'Onayla';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get commonCopy => 'Kopyala';

  @override
  String get commonClose => 'Kapat';

  @override
  String get commonDelete => 'Sil';

  @override
  String get commonEdit => 'Düzenle';

  @override
  String get commonAdd => 'Ekle';

  @override
  String get commonRetry => 'Yeniden Dene';

  @override
  String get commonDone => 'Bitti';

  @override
  String get commonReset => 'Sıfırla';

  @override
  String get commonClear => 'Temizle';

  @override
  String get commonBack => 'Geri';

  @override
  String get commonGotIt => 'Anladım';

  @override
  String get commonUnknown => 'Bilinmiyor';

  @override
  String get commonEnabled => 'Açık';

  @override
  String get commonDisabled => 'Kapalı';

  @override
  String get commonLoading => 'Yükleniyor…';

  @override
  String get commonRefresh => 'Yenile';

  @override
  String get commonSearch => 'Ara';

  @override
  String get commonMore => 'Daha Fazla';

  @override
  String get commonOk => 'Tamam';

  @override
  String get commonYes => 'Evet';

  @override
  String get commonNo => 'Hayır';

  @override
  String get commonNever => 'Asla';

  @override
  String commonSeconds(String count) {
    return '$count sn';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro Ömür Boyu';

  @override
  String get proHeroSubtitle =>
      'Tek seferlik ödeme · Cihazlar arası çevrimdışı · Tüm gelecek güncellemeler dahil';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Etkin: $tier (ID $id)';
  }

  @override
  String get proPromoBanner =>
      'Sınırlı süreli fırsat: ¥4.9 (normal ¥24.9). 3 ay sonra biter. Ömür boyu lisans.';

  @override
  String get proBenefitsTitle => 'Pro Avantajları';

  @override
  String get proBenefitVaultTitle => 'Gizli Özel Klasörler';

  @override
  String get proBenefitVaultSub =>
      '.nomedia yazar; klasörler yalnızca AIxPlayer içinde görünür, sistem galerisinde gizlenir';

  @override
  String get proBenefitAiTitle => 'Yapay Zeka Etiket ve Arama Paketi';

  @override
  String get proBenefitAiSub =>
      'Kare tabanlı otomatik etiketleme, doğal dil araması, akıllı öneriler ve AI kategori şablonları';

  @override
  String get proBenefitThemesTitle => '10 Seçkin Tema ve Özel Simgeler';

  @override
  String get proBenefitThemesSub =>
      'Catppuccin, Tokyo Night, Nord, Rosé Pine ve özel favori simgelerinin kilidini açar';

  @override
  String get proBenefitDownloadsTitle => 'Sınırsız Hızlı İndirme';

  @override
  String get proBenefitDownloadsSub =>
      'Günlük 3 indirme sınırını kaldırır; çoklu iş parçacığı ve kaldığı yerden devam desteği sunar';

  @override
  String get proBenefitStatsTitle => 'Derin İstatistik ve Disk Temizliği';

  @override
  String get proBenefitStatsSub =>
      'Yinelenen dosya parmak izi bulucu, soğuk büyük dosya temizliği ve günlük/haftalık/aylık/yıllık raporlar';

  @override
  String get proBenefitPriorityTitle => 'Öncelikli Destek ve Erken Erişim';

  @override
  String get proBenefitPrioritySub =>
      'Yaygın özellik istekleri önceliklendirilir, yeni sürümlere erken erişim sağlanır';

  @override
  String get proPromoSectionTitle => 'Lansman Fırsat Fiyatı';

  @override
  String get proPromoSectionSub =>
      '3 aylık sınırlı süreli kampanya. Alınan lisanslar ek ücret olmadan sonsuza kadar geçerlidir.';

  @override
  String get proPromoTag => 'FIRSAT';

  @override
  String get proPromoPermanentNote =>
      'Ömür boyu lisans · 3 ay sonra ¥24.9 olur';

  @override
  String get proPromoOriginalPrice => 'Normal ¥24.9';

  @override
  String get proHowToBuyTitle => 'Lisans Anahtarı Nasıl Alınır';

  @override
  String get proHowToBuyStepsZh =>
      '1. Aşağıdaki resmi QQ grup numarasını kopyalayın ve katılın\n2. Lisans anahtarınızı (AIX-...) almak için yöneticiyle iletişime geçin\n3. Tüm Pro özelliklerini çevrimdışı açmak için uygulamaya yapıştırın';

  @override
  String proOfficialQqGroup(String group) {
    return 'Resmi QQ Grubu: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'QQ grubu kopyalandı: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'QQ grubu $group kopyalandı. Katılmak için QQ\'da arayın ve yöneticiye ulaşın.';
  }

  @override
  String get proCopyQqBuyBtn => 'Satın Almak İçin QQ Grubunu Kopyala';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Aşağıdaki resmi GitHub deposunu kopyalayın veya ziyaret edin\n2. Geliştiriciye ulaşıp Pro lisans anahtarı (AIX-...) istemek için bir Issue açın\n3. Tüm Pro özelliklerini çevrimdışı açmak için anahtarı uygulamaya yapıştırın';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'GitHub bağlantısı kopyalandı: $url';
  }

  @override
  String get proCopyGithubBtn =>
      'Yazara Ulaşmak İçin GitHub Bağlantısını Kopyala';

  @override
  String get proEnterExistingKeyBtn => 'Anahtarım Var · Şimdi Etkinleştir';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '\"$feature\" bir Pro özelliğidir. Temel oynatma, manuel etiketler, yerel .nfo okuma, temel temalar ve günde 3 yakalanan indirme ücretsiz kalır.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Sınırlı süreli ömür boyu fırsat:\n· Fırsat fiyatı ¥4.9 (normal ¥24.9)\n· 3 ay sonra biter ve normal fiyata döner';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Lisans anahtarı alın:\nQQ Grubu: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Lisans anahtarı almak için GitHub üzerinden ulaşın:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Anahtar Gir';

  @override
  String get proBuyCodeBtn => 'Pro Al';

  @override
  String get proActivateDialogTitle => 'AIxPlayer Pro\'yu Etkinleştir';

  @override
  String get proActivateDesc =>
      'Tüm Pro özelliklerini internet olmadan açmak için AIX- ile başlayan çevrimdışı lisans anahtarınızı yapıştırın.';

  @override
  String get proActivateEmptyErr =>
      'Lütfen AIX- ile başlayan bir lisans anahtarı girin';

  @override
  String get proActivateInvalidErr =>
      'Geçersiz, süresi dolmuş veya hatalı lisans anahtarı. Lütfen kontrol edip tekrar deneyin.';

  @override
  String proActivatedSnack(String tier, String id) {
    return '$tier etkinleştirildi (ID $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Henüz lisans anahtarınız yok mu? Ömür boyu fırsat ¥4.9 (normal ¥24.9, 3 ay sonra biter). Almak için resmi QQ grubu $group\'a katılın.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Henüz lisans anahtarınız yok mu? Ömür boyu Pro anahtarı istemek için GitHub ($url) üzerinden geliştiriciyle iletişime geçin.';
  }

  @override
  String get proActivateBuyRowBtn =>
      'Anahtar Al · Pro Avantajlarını ve Fiyatı Gör';

  @override
  String get proClearLicenseBtn => 'Lisansı Kaldır';

  @override
  String get proActivateNowBtn => 'Etkinleştir';

  @override
  String get proTierFounder50 => 'Kurucu Üye';

  @override
  String get proTierEarly100 => 'Erken Kuş Kurucu';

  @override
  String get proTierEarly300 => 'Erken Kuş Ömür Boyu';

  @override
  String get proTierEarly500 => 'Erken Erişim Ömür Boyu';

  @override
  String get proTierDefault => 'Pro Ömür Boyu';

  @override
  String get speedQualityLatencyOnly => 'Yalnızca gecikme testi';

  @override
  String get speedQualityUltra => 'Ultra (akıcı 4K remux)';

  @override
  String get speedQualitySmooth => 'Akıcı (rahat 1080p / 4K)';

  @override
  String get speedQualityGood => 'İyi (akıcı 1080p)';

  @override
  String get speedQualitySlow => 'Yavaş (yüksek bit hızı takılabilir)';

  @override
  String get cacheStrategyInstant => 'Hemen Önbellekle';

  @override
  String get cacheStrategyBalanced => 'Akıllı Dengeli';

  @override
  String get cacheStrategyDeepWatch => 'Derin İzleme (Varsayılan)';

  @override
  String get cacheStrategyDisabled => 'Yalnızca Akış (Önbellek Yok)';

  @override
  String get cacheStrategyInstantDesc =>
      'Oynatma başlar başlamaz videoyu arka planda tamamen önbellekler; hızlı Wi-Fi için idealdir';

  @override
  String get cacheStrategyBalancedDesc =>
      'Hızlı geçilen videolarda yer harcamamak için ≥ 5 sn veya ≥ %30 izlenince önbellekler';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Depolamadan tasarruf etmek için ≥ 15 sn veya ≥ %60 izlenince önbellekler';

  @override
  String get cacheStrategyDisabledDesc =>
      'Yerel önbellek dosyası kaydetmeden gerçek zamanlı akış yapar';

  @override
  String get cacheRetention1Day => '1 gün';

  @override
  String get cacheRetention3Days => '3 gün';

  @override
  String get cacheRetention7Days => '7 gün (Varsayılan)';

  @override
  String get cacheRetention30Days => '30 gün';

  @override
  String get cacheRetentionForever => 'Sonsuza kadar';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (Varsayılan)';

  @override
  String get cacheTriggerAuto => 'Otomatik önbellek';

  @override
  String get cacheTriggerManual => 'Manuel önbellek';

  @override
  String get cachePausedDownload => 'Duraklatıldı';

  @override
  String get cacheCanceledDownload => 'İptal edildi';

  @override
  String get aiModeStrict => 'Katı (Yalnızca Mevcutlar)';

  @override
  String get aiModePreferExisting => 'Önce Mevcut + Az Yeni';

  @override
  String get aiModeFree => 'Serbest Üretim';

  @override
  String get aiModeStrictDesc =>
      'Yalnızca seçili kategorilerdeki hazır etiketleri atar; yeni etiket uydurmaz.';

  @override
  String get aiModePreferExistingDesc =>
      'Önce mevcut etiketleri eşleştirir, yalnızca gerektiğinde 1–2 yeni etiket ekler.';

  @override
  String get aiModeFreeDesc =>
      'Yapay zekanın kare ve başlıklardan serbestçe etiket üretmesine izin verir.';

  @override
  String get portraitAutoClear1s => '1 sn';

  @override
  String get portraitAutoClear3s => '3 sn (Varsayılan)';

  @override
  String get portraitAutoClear5s => '5 sn';

  @override
  String get portraitAutoClear10s => '10 sn';

  @override
  String get portraitAutoClearNever => 'Asla';

  @override
  String get favIconHeart => 'Yumuşak Kalp';

  @override
  String get favIconStar => 'Yuvarlak Yıldız';

  @override
  String get favIconBookmark => 'Yer İmi Kurdelesi';

  @override
  String get favIconDiamond => 'Parlak Elmas';

  @override
  String get favIconSparkle => 'Parıltı';

  @override
  String get favIconCustom => 'Özel Simge';

  @override
  String get favIconHidden => 'Gizli';

  @override
  String get edgeSpeedTiered => 'Kademeli Çubuk (Önerilen)';

  @override
  String get edgeSpeedCapsule => 'Apple Kapsül Çubuğu';

  @override
  String get edgeSpeedTieredDesc =>
      'Göz kapalı kontrol için 2x / 1.5x / 1.25x / 1x / 0.75x kademelerini net gösterir';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Daha az yer kaplayan ince yarı saydam dolum çubuğu; 1 sn sonra kaybolur';

  @override
  String get edgeActionVariableSpeed => 'Çok Hızlı Çubuk';

  @override
  String get edgeActionFixed2xLock => 'Sabit 2x (Kilitlemek İçin Aşağı Kaydır)';

  @override
  String get edgeActionMenu => 'Oynatma Menüsünü Aç';

  @override
  String get edgeActionDeleteSlide => 'Videoyu Sil (Onay İçin Kaydır)';

  @override
  String get edgeActionFixed2xLockShort => 'Sabit 2x';

  @override
  String get edgeActionMenuShort => 'Menü';

  @override
  String get edgeActionDeleteSlideShort => 'Kaydır Sil';

  @override
  String get edgeActionVariableSpeedDesc =>
      '5 kademeli hız çubuğunu açmak için basılı tutun; yukarı/aşağı kaydırıp bırakın';

  @override
  String get edgeActionFixed2xLockDesc =>
      '2x için basılı tutun, kilitlemek için kilit simgesine kaydırın; yerinde bırakırsanız normale döner';

  @override
  String get edgeActionMenuDesc =>
      'Her iki kenardan oynatma seçenekleri menüsünü açar';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Başparmağınızın yanında silme balonu gösterir; içeri kaydırıp bırakınca siler';

  @override
  String get videoFitContain => 'Sığdır';

  @override
  String get videoFitCover => 'Ekranı Doldur';

  @override
  String get videoFitFill => 'Esnet';

  @override
  String get libBrowseFolder => 'Klasörler';

  @override
  String get libBrowseGrid2 => '2 Sütun Izgara';

  @override
  String get libBrowseGrid3 => '3 Sütun Izgara';

  @override
  String get libBrowseList => 'Liste';

  @override
  String get feedSourceAll => 'Tüm Videolar';

  @override
  String get feedSourceLocalOnly => 'Yalnızca Yerel';

  @override
  String get feedSourceNetworkOnly => 'Yalnızca Ağ';

  @override
  String get feedSourceCustom => 'Özel Kaynaklar';

  @override
  String get feedSourceAllDesc =>
      'Yerel ve ağ kitaplıklarındaki videoları karıştır';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Yalnızca bu cihazdaki ve yerel klasörlerdeki videolar';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'Yalnızca SMB / WebDAV / NFS / uzak akış videoları';

  @override
  String get feedSourceCustomDesc =>
      'Yalnızca seçili kaynak ve klasörlerdeki videolar';

  @override
  String get netThumbAlways => 'Her Zaman Çıkar';

  @override
  String get netThumbCachedOnly => 'İsteğe Bağlı (Önerilen)';

  @override
  String get netThumbDisabled => 'Kapalı';

  @override
  String get netThumbAlwaysDesc =>
      'Gezinirken ve oynatırken görünür kapakları otomatik çıkarır';

  @override
  String get netThumbCachedOnlyDesc =>
      'Gezinirken arka plan akışı yapmaz; önbellek, indirme veya 3 sn oynatmada kapak kaydeder';

  @override
  String get netThumbDisabledDesc =>
      'Ağ video kapaklarını çıkarma veya kaydetme; yalnızca yer tutucu göster';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (Varsayılan)';

  @override
  String get iosDestAsk => 'Her Seferinde Sor';

  @override
  String get iosDestAskDesc => 'Her indirmeden önce nereye kaydedileceğini seç';

  @override
  String get iosDestPhotos => 'Fotoğraflar';

  @override
  String get iosDestPhotosDesc =>
      'İndirilen videolar doğrudan iPhone Fotoğraflar uygulamasında görünür';

  @override
  String get iosDestFiles => 'Dosyalar · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Fotoğraflar\'a eklemeden uygulamanın Dosyalar klasörüne kaydeder';

  @override
  String get iosDestPrivate => 'Yalnızca AIxPlayer';

  @override
  String get iosDestPrivateDesc =>
      'Uygulama içinde özel saklanır; silerseniz videolar da silinir';

  @override
  String get iosDestDialogTitle => 'İndirme Konumunu Seçin';

  @override
  String get iosDestRemember => 'Seçimimi hatırla';

  @override
  String get dupReasonFingerprint => 'Aynı boyut ve baş/son parmak izi';

  @override
  String get dupReasonNameSize => 'Aynı dosya adı ve boyut';

  @override
  String get dupReasonSimilarTitle =>
      'Benzer normalize başlık (kalite farklı olabilir)';

  @override
  String get updateErrRateLimited =>
      'GitHub hız sınırına ulaşıldı. Lütfen daha sonra tekrar deneyin.';

  @override
  String updateErrHttp(String code) {
    return 'Kontrol başarısız (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Uzak sürüm okunamadı';

  @override
  String get updateErrTimeout =>
      'Bağlantı zaman aşımına uğradı. GitHub\'a ulaşılamıyor olabilir.';

  @override
  String get updateErrParse => 'Sürüm bilgisi ayrıştırılamadı';

  @override
  String get updateErrNetwork => 'Ağ hatası. GitHub\'a ulaşılamıyor olabilir.';

  @override
  String get updateUnknownVersion => 'Bilinmeyen sürüm';

  @override
  String get updateDlUnsupported =>
      'Uygulama içi APK güncellemesi bu platformda desteklenmiyor';

  @override
  String get updateDlUnsupportedWeb =>
      'Uygulama içi APK güncellemesi Web\'de desteklenmiyor';

  @override
  String updateDlFailedHttp(String code) {
    return 'İndirme başarısız (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'İndirilen dosya boş';

  @override
  String get updateDlCanceled => 'İndirme iptal edildi';

  @override
  String get privacyBiometricReason =>
      'AIxPlayer kilidini açmak için doğrulayın';

  @override
  String get privacyLockTitle => 'AIxPlayer Kilitli';

  @override
  String get privacyLockSubtitle =>
      'Kilidi açmak için PIN girin veya biyometri kullanın';

  @override
  String get privacyPinHint => 'PIN Girin';

  @override
  String get privacyPinWrong => 'Yanlış PIN. Tekrar deneyin.';

  @override
  String get privacyUnlockBtn => 'Kilidi Aç';

  @override
  String get privacyBiometricBtn => 'Biyometri Kullan';

  @override
  String get privacyVaultUnavailableWeb =>
      'Gizli klasörler Web önizlemesinde desteklenmiyor';

  @override
  String get defaultLocalSourceName => 'Cihaz Kitaplığı (Varsayılan)';

  @override
  String get defaultBrowserDownloadTag => 'Tarayıcı İndirmesi';

  @override
  String get folderHideInvalidPath => 'Geçersiz klasör yolu';

  @override
  String get folderHideWebUnsupported =>
      'Web önizlemesinde galeri görünürlüğü değiştirilemez';

  @override
  String get folderHideSimulated =>
      'Gizli işaretlendi (mobil dışı platformda simüle edildi)';

  @override
  String get folderUnhideDone => 'Gizleme kaldırıldı';

  @override
  String get folderHideCleared => 'Gizli durum temizlendi';

  @override
  String get folderHideNoNativeResult => 'Yerel köprüden sonuç alınamadı';

  @override
  String get folderHideIosHint =>
      'iOS, .nomedia ile Fotoğraflar gizlemeyi desteklemez. Bunun yerine Ayarlar\'dan Uygulama Kilidi\'ni (Face ID) açın.';

  @override
  String get folderHideRecorded => 'Gizli klasör kaydedildi';

  @override
  String get folderUnhideRecorded => 'Gizli klasör kaydı kaldırıldı';

  @override
  String get folderHideFailed => 'Klasör görünürlüğü güncellenemedi';

  @override
  String llmTestConnected(String code) {
    return 'Bağlandı (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Beklenmeyen durum: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Bağlantı başarısız: $error';
  }

  @override
  String get errNetworkOpenStream => 'Ağ video akışı açılamıyor';

  @override
  String get errNetworkEmptyStream => 'Boş video akışı';

  @override
  String errSmbConnectFailed(String detail) {
    return 'SMB bağlantısı başarısız: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'SMB kimlik doğrulama başarısız. Kullanıcı adı ve şifreyi kontrol edin.';

  @override
  String get errSmbShareNotFound => 'SMB paylaşımı bulunamadı';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'WebDAV bağlantısı başarısız: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'WebDAV kimlik doğrulama başarısız. Bilgileri veya belirteci kontrol edin.';

  @override
  String get errWebdavNotFound => 'WebDAV yolu bulunamadı (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'NFS bağlantısı başarısız: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'NFS bağlama başarısız. Dışa aktarma yolunu ve izinleri kontrol edin.';

  @override
  String get errSourceTimeout =>
      'Bağlantı zaman aşımına uğradı. Ağ veya sunucu adresini kontrol edin.';

  @override
  String errGenericFailed(String detail) {
    return 'İşlem başarısız: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing Arama';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Yer imi kaldırıldı';

  @override
  String get brwBookmarkAdded => 'Yer imine eklendi';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return '\"$folder\" klasörüne eklendi';
  }

  @override
  String get brwSniffedTag => 'Yakalandı';

  @override
  String get brwSniffedSourceName => 'Yakalanan Web Videoları';

  @override
  String get brwSavedToNetworkLib => 'Kitaplık → Ağ bölümüne kaydedildi';

  @override
  String get brwDailyLimitTitle => 'Günlük İndirme Sınırına Ulaşıldı';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'Ücretsiz sürümde günde $limit indirme hakkınız var (bugün $usedToday/$limit kullanıldı), 00:00\'da sıfırlanır. Çevrimiçi oynatma ve Ağ Kitaplığı\'na kaydetme sınırsızdır. Sınırsız indirme için Pro\'ya geçin.';
  }

  @override
  String get brwViewProBenefits => 'Pro Avantajlarını Gör';

  @override
  String brwDownloadStartedTo(String target) {
    return '$target konumuna indiriliyor…';
  }

  @override
  String get brwViewProgress => 'İlerlemeyi Gör';

  @override
  String brwDownloadedTo(String target) {
    return '$target konumuna indirildi';
  }

  @override
  String get brwPlayNow => 'Oynat';

  @override
  String brwDownloadInterrupted(String error) {
    return 'İndirme kesildi (Görevler\'den devam edin): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Chrome Yer İmlerini Dışa Aktar';

  @override
  String get brwBookmarksExported =>
      'Yer imleri dışa aktarıldı (Chrome/Edge uyumlu)';

  @override
  String get brwBookmarksCopiedHtml =>
      'Chrome yer imi HTML\'si panoya kopyalandı';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Chrome / Edge Yer İmleri HTML İçe Aktar';

  @override
  String get brwImportNoValidBookmarks => 'Dosyada geçerli yer imi bulunamadı';

  @override
  String brwBookmarksImportedCount(String count) {
    return '$count yeni yer imi içe aktarıldı';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Yer İmleri ($count)';
  }

  @override
  String get brwImportBtn => 'İçe Aktar';

  @override
  String get brwExportChromeBtn => 'Dışa Aktar';

  @override
  String brwAllCount(String count) {
    return 'Tümü ($count)';
  }

  @override
  String get brwUngrouped => 'Gruplanmamış';

  @override
  String get brwBookmarksEmpty =>
      'Henüz yer imi yok. Bir sayfayı kaydetmek için adres çubuğundaki yıldıza dokunun.';

  @override
  String get brwBookmarkFolderEmpty => 'Bu klasörde yer imi yok';

  @override
  String get brwMoveFolderTooltip => 'Klasöre Taşı';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Geçmiş ($count)';
  }

  @override
  String get brwClearAll => 'Tümünü Temizle';

  @override
  String get brwHistoryEmpty => 'Henüz gezinme geçmişi yok';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Eruda hatası: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Betik çalıştırmadan önce bir web sayfası açın';

  @override
  String brwScriptRanOnPage(String name) {
    return '\"$name\" mevcut sayfada çalıştırıldı';
  }

  @override
  String get brwHome => 'Ana Sayfa';

  @override
  String get brwHomeSearchHint => 'Ara veya URL gir';

  @override
  String get brwGoTooltip => 'Git';

  @override
  String get brwFrequentSites => 'Hızlı Erişim';

  @override
  String get brwMyBookmarks => 'Yer İmlerim';

  @override
  String get brwManageExport => 'Yönet / Dışa Aktar';

  @override
  String get brwNavBack => 'Geri';

  @override
  String get brwNavForward => 'İleri';

  @override
  String get brwStopLoading => 'Durdur';

  @override
  String get brwMenuTooltip => 'Tarayıcı Menüsü';

  @override
  String get brwMenuBookmarks => 'Yer İmleri';

  @override
  String get brwMenuHistory => 'Geçmiş';

  @override
  String get brwMenuDownloads => 'İndirilenler';

  @override
  String get brwMenuUserscripts => 'Kullanıcı Betikleri';

  @override
  String get brwAdblockOn => 'Reklam Engelleyici: Açık';

  @override
  String get brwAdblockOff => 'Reklam Engelleyici: Kapalı';

  @override
  String get brwAddBookmark => 'Yer İmi Ekle';

  @override
  String get brwReloadPage => 'Yenile';

  @override
  String get brwBackToHome => 'Ana Sayfa';

  @override
  String get brwAddressBarHint => 'URL veya arama terimi girin';

  @override
  String get brwUnbookmarkTooltip => 'Yer İmini Kaldır';

  @override
  String get brwBookmarkTooltip => 'Sayfayı Yer İmine Ekle';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'İndiriliyor ($count): $title · %$pct';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'İndiriliyor ($count): $title · $size';
  }

  @override
  String get brwView => 'Gör';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Yüklenemedi: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Ana Sayfaya Dön';

  @override
  String brwFoundVideosCount(String count) {
    return '$count video bulundu';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '$count video algılandı';
  }

  @override
  String get brwProbingDurationSize => 'Süre ve boyut kontrol ediliyor…';

  @override
  String get brwNoSniffedVideos => 'Henüz indirilebilir video algılanmadı';

  @override
  String get brwRenameFileTooltip => 'Dosyayı Yeniden Adlandır';

  @override
  String get brwProbing => 'Kontrol ediliyor…';

  @override
  String brwVariantHighest(String label) {
    return '$label (En İyi)';
  }

  @override
  String get brwPlay => 'Oynat';

  @override
  String get brwDownload => 'İndir';

  @override
  String get brwCustomFileNameTitle => 'Özel Dosya Adı';

  @override
  String get brwDownloadFileNameLabel => 'Dosya adı (uzantısız)';

  @override
  String get brwSelectedFileEmpty => 'Seçilen dosya boş';

  @override
  String brwScriptImported(String name) {
    return 'Betik içe aktarıldı: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'İçe aktarma başarısız: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Kullanıcı Betikleri ($count)';
  }

  @override
  String get brwErudaTitle => 'Web Hata Ayıklayıcı (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Gerektiğinde CDN\'den yüklenir (uygulama boyutu artmaz)';

  @override
  String get brwRun => 'Çalıştır';

  @override
  String get brwPasteUserscriptLabel =>
      'JS kullanıcı betiği yapıştır (// ==UserScript== destekler)';

  @override
  String get brwImportFile => 'Dosya İçe Aktar';

  @override
  String get brwAddScript => 'Betik Ekle';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Konsol Günlükleri ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Henüz günlük yok (konsol çıktıları ve betik hataları burada görünür)';

  @override
  String get brwEditScriptTitle => 'Betiği Düzenle';

  @override
  String get brwScriptNameLabel => 'Betik adı';

  @override
  String get brwScriptMatchesLabel =>
      'Eşleşme kalıpları (virgülle ayırın, örn. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'JS kodu';

  @override
  String get brwNameLabel => 'Ad';

  @override
  String get brwFolderInputLabel => 'Klasör (gruplanmamış için boş bırakın)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Yer İmi Klasörünü Taşı';

  @override
  String get brwFolderNameInputLabel =>
      'Klasör adı (gruplanmamış için boş bırakın)';

  @override
  String get brwOpenWindowTitle => 'Pencere Aç';

  @override
  String get brwCloseWindowTooltip => 'Pencereyi Kapat';

  @override
  String get feedModeSequential => 'Sıralı';

  @override
  String get feedModeListLoop => 'Listeyi Döngüye Al';

  @override
  String get feedModeSingleLoop => 'Tek Video Döngüsü';

  @override
  String get feedModeShuffleNoRepeat => 'Karıştır';

  @override
  String get feedModeSmartRecommend => 'Akıllı Seçimler';

  @override
  String get feedModeUnwatchedRecommend => 'Önce İzlenmeyenler';

  @override
  String get feedDefaultLocalSourceName => 'Cihaz Kitaplığı (Varsayılan)';

  @override
  String get feedAiNotConfiguredTitle => 'AI Yapılandırılmadı';

  @override
  String get feedAiNotConfiguredContent =>
      'Yapay zeka henüz yapılandırılmadı. Lütfen önce Ayarlar\'dan kurulum yapın.';

  @override
  String get feedAiGoToSettingsBtn => 'Ayarları Aç';

  @override
  String get feedIntroTitle => 'Hızlı İpuçları';

  @override
  String get feedIntroContent =>
      '· Akış Kaynakları (yerel veya NAS klasörlerine kadar), hız, video ayrıntıları, parlaklık ve %200 ses artışı için herhangi bir yere uzun basın.\n· Hızlandırmak için basılı tutun ve hızı kilitlemek/açmak için alttaki kilit simgesine kaydırın.';

  @override
  String get feedIntroDontShowAgain => 'Bir Daha Gösterme';

  @override
  String get feedIntroConfirm => 'Tamam';

  @override
  String get feedLocalCacheDeleted => 'Yerel önbellek silindi';

  @override
  String get feedLocalCacheStarted =>
      'Arka planda yerel olarak önbellekleniyor';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'Cihazda zaten kalıcı olarak kayıtlı';

  @override
  String get feedPromotingCacheToDownload =>
      'Önbellek kalıcı indirme olarak kaydediliyor…';

  @override
  String feedPromotedToDestination(String dest) {
    return '$dest konumuna kaydedildi';
  }

  @override
  String get feedPromoteFailedRetry =>
      'Kaydetme başarısız. Lütfen tekrar deneyin.';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return '$dest konumuna kalıcı olarak indiriliyor';
  }

  @override
  String feedResumedAtPosition(String time) {
    return '$time noktasından devam edildi';
  }

  @override
  String get feedProSmartRecommendTitle => 'AI Akıllı Seçimler';

  @override
  String get feedProSmartRecommendDesc =>
      'AI Akıllı Seçimler bir Pro özelliğidir. Sıralı, Liste Döngüsü, Tek Video Döngüsü ve Karıştır ücretsiz kalır.';

  @override
  String get feedProAiEnrichTitle => 'AI Görsel Etiketleme';

  @override
  String get feedProAiEnrichDesc =>
      'Çok modlu AI kare etiketleme bir Pro özelliğidir. Manuel etiketler ve yerel .nfo okuma ücretsiz kalır.';

  @override
  String get feedCastSystemHint =>
      'Yansıtmak için sistem ayarlarından Kablosuz Ekran / Ekran Yansıtma\'yı açın';

  @override
  String get feedAiEnriching => 'Analiz ediliyor ve etiketler oluşturuluyor…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source tamamlandı: $count etiket oluşturuldu';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Analiz başarısız: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Kalıcı Olarak Silinsin mi?';

  @override
  String feedDeletePermanentContent(String title) {
    return '\"$title\" kalıcı olarak silinsin mi? Uzak SMB silmeleri Çöp Kutusu\'nu atlar ve geri alınamaz.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Sonsuza Dek Sil';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'Dosya eksik; kayıt temizlendi: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Silme başarısız: dosya eksik veya izin yok';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Kalıcı olarak silindi: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Silme başarısız: $error';
  }

  @override
  String get feedTrashCanceled => 'İptal edildi. Video taşınmadı.';

  @override
  String feedTrashFailed(String error) {
    return 'Çöp Kutusuna taşıma başarısız: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Çöp Kutusuna taşındı: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Geri alma başarısız: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Favorilerden kaldırıldı';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Yavaş ağ (~$speed). Önbelleklemek için uzun basın.';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Yavaş ağ. Daha hızlı bağlantı deneyin veya önbelleklemek için uzun basın.';

  @override
  String get feedVideoLoadFailed => 'Video yüklenemedi';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Video yüklenemedi: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Ağ videosu oynatılamıyor. Bağlantınızı veya sunucu durumunu kontrol edin.';

  @override
  String get feedReloadVideo => 'Yeniden Yükle';

  @override
  String get feedUnlockScreenTooltip => 'Ekran Kilidini Aç';

  @override
  String get feedLockScreenTooltip => 'Ekranı Kilitle';

  @override
  String get feedSpeedLabel => 'Hız';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'AI Seçimi · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Oynatılabilir video yok';

  @override
  String get feedSourceSummaryAll => 'Tüm videolar (Yerel + Ağ)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Özel (hiçbiri seçilmedi)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Özel ($sources kaynak · $folders klasör)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Özel ($count kaynak)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Özel: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Özel: $names +$count daha';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Kök)';

  @override
  String get feedSourceSheetTitle => 'Akış Kaynakları';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Kaynaklar ve Klasörler ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Tümünü Temizle';

  @override
  String get feedSourceNoConfigured =>
      'Henüz kaynak yapılandırılmadı. Cihaz videolarını taramak veya ağ kaynağı eklemek için Kitaplık\'a gidin.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · Tüm klasörler';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count klasör seçili';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Klasörleri daralt';

  @override
  String get feedSourceExpandFoldersTooltip => 'Ağaçtan klasör seç';

  @override
  String get feedSourceCollapseAll => 'Tümünü Daralt';

  @override
  String get feedSourceExpandAll => 'Tümünü Genişlet';

  @override
  String get feedSourceRestoreAllFolders => 'Tüm Klasörleri Geri Yükle';

  @override
  String get feedOptFavoriteTapToCancel => 'Kaldırmak için dokun';

  @override
  String get feedOptNotFavorited => 'Kaydedilmedi';

  @override
  String get feedOptAiEnrichTitle => 'AI Analiz / Etiket Kazıma';

  @override
  String get feedOptCachedDeleteTitle => 'Yerelde Önbellekli · Önbelleği Sil';

  @override
  String get feedOptCacheToLocalTitle => 'Yerelde Önbellekle';

  @override
  String get feedOptCachedBadge => 'Önbellekli';

  @override
  String get feedOptTempCleanableBadge => 'Geçici';

  @override
  String get feedOptDownloadedTitle => 'Galeriye Kaydedildi';

  @override
  String get feedOptDownloadingTitle => 'Galeriye Kaydediliyor…';

  @override
  String get feedOptPromoteCacheTitle => 'Önbelleği Kalıcı Yap';

  @override
  String get feedOptDownloadPermanentTitle => 'Galeriye İndir (Kalıcı)';

  @override
  String get feedOptDownloadedBadge => 'Kaydedildi';

  @override
  String get feedOptDownloadingBadge => 'İndiriliyor';

  @override
  String get feedOptQuickPromoteBadge => 'Anında';

  @override
  String get feedOptExemptCleanBadge => 'Korumalı';

  @override
  String get feedOptVideoDetailsTitle => 'Video Ayrıntıları';

  @override
  String get feedOptVideoDetailsTrailing => 'Kodek / Çözünürlük / Bit Hızı';

  @override
  String get feedOptBrightnessTitle => 'Parlaklık';

  @override
  String get feedOptResetDefault => 'Sıfırla';

  @override
  String get feedOptVolumeTitle => 'Ses';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '%$percent (Artış)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return '%$percent artış';
  }

  @override
  String get feedOptVideoFitTitle => 'En-Boy Oranı';

  @override
  String get feedOptVideoZoomTitle => 'Ekran Yakınlaştırma';

  @override
  String get feedOptPlaybackOrderTitle => 'Oynatma Sırası';

  @override
  String get feedOptCastTitle => 'Yansıt';

  @override
  String get feedOptCastTrailing => 'Kablosuz Ekran';

  @override
  String get feedOptAudioOnlyTitle => 'Ses Modu';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Açık (kapatmak için dokun)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Arka plan sesi';

  @override
  String get feedOptClearScreenTitle => 'Temiz Görünüm';

  @override
  String get feedOptRotateScreenTitle => 'Ekranı Döndür';

  @override
  String get feedOptClearScreenOffTrailing => 'Düğme ve metni gizle';

  @override
  String get feedDetailsSourceLocal => 'Yerel Kitaplık';

  @override
  String get feedDetailsSourceSmb => 'SMB Paylaşımı';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'NFS Paylaşımı';

  @override
  String get feedDetailsSourceRemoteFeed => 'Uzak Akış / Yayın';

  @override
  String get feedDetailsSourceScript => 'Uzantı Kaynağı';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Video $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Ses $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Başlık';

  @override
  String get feedDetailsFieldContainer => 'Kapsayıcı';

  @override
  String get feedDetailsFieldVideoCodec => 'Video Kodeği';

  @override
  String get feedDetailsFieldAudioCodec => 'Ses Kodeği';

  @override
  String get feedDetailsFieldResolution => 'Çözünürlük';

  @override
  String get feedDetailsFieldFps => 'Kare Hızı';

  @override
  String get feedDetailsFieldBitrate => 'Bit Hızı';

  @override
  String get feedDetailsFieldDuration => 'Süre';

  @override
  String get feedDetailsFieldSize => 'Dosya Boyutu';

  @override
  String get feedDetailsFieldSource => 'Kaynak';

  @override
  String get feedDetailsFieldPath => 'Yol / URL';

  @override
  String get feedSpeedPickerTitle => 'Oynatma Hızı';

  @override
  String get feedSpeedNormal1x => '1.0x Normal';

  @override
  String get feedZoomRestoredToast => 'Yakınlaştırma sıfırlandı';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Yakınlaştırma %$pct';
  }

  @override
  String get feedSpeedRestored1xToast => 'Hız 1x\'e sıfırlandı';

  @override
  String get feedSpeedLocked2xToast => '2x\'te kilitlendi';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Hız $speed yapıldı';
  }

  @override
  String get feedZoomResetButton => 'Sıfırla';

  @override
  String get feedDeleteReleaseConfirm => 'Silmek İçin Bırak';

  @override
  String get feedDeleteSlideInHint => 'Silmek İçin Kaydır';

  @override
  String get feedSpeedReleaseRestore1x => '1x için bırak';

  @override
  String get feedSpeedReleaseLock2x => '2x kilitlemek için bırak';

  @override
  String get feedSpeedSlideDownLock2x => '2x kilitlemek için aşağı kaydır';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Seçmek için kaydır · $speed için bırak';
  }

  @override
  String get setFavIconTitle => 'Favori Simgesi';

  @override
  String get setFavIconBuiltinSection => 'Yerleşik Simgeler';

  @override
  String get setFavIconCustomSection => 'Özel Simge';

  @override
  String get setFavIconCustomFeatureName => 'Özel Favori Simgesi';

  @override
  String get setFavIconCustomProDesc =>
      'Özel bir görseli favori simgesi yapmak Pro özelliğidir. Yerleşik simgeler ücretsiz kalır.';

  @override
  String get setFavIconWebUnsupported =>
      'Web önizlemesinde görsel içe aktarma desteklenmiyor';

  @override
  String get setFavIconPickerTitle => 'Özel Favori Simgesi Seç';

  @override
  String get setFavIconImportedSnack => 'Özel favori simgesi uygulandı';

  @override
  String get setFavIconImportRowTitle => 'Fotoğraflardan İçe Aktar (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Özel simge etkin · Değiştirmek için dokun';

  @override
  String get setFavIconImportEmptySub => 'Şeffaf PNG önerilir';

  @override
  String get setFavIconClearRestore => 'Özel Simgeyi Temizle';

  @override
  String get setFavIconDisplayModeSection => 'Görünüm Modu';

  @override
  String get setFavIconHiddenSub =>
      'Oynatıcıdaki düğmeyi gizler; durum uzun basma menüsünde ve çift dokunuş bildiriminde görünür';

  @override
  String get setGestureTitle => 'Hareketler';

  @override
  String get setGesturePortraitSection => 'Dikey Akış';

  @override
  String get setGestureLandscapeSection => 'Yatay Tam Ekran';

  @override
  String get setGestureVerticalSection => 'Dikey Kaydırma (Sol / Sağ 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'Parlaklık İçin Sol Kaydırma';

  @override
  String get setGestureLeftBrightnessSub =>
      'Sol çeyrekte yukarı/aşağı kaydır (%5–%100)';

  @override
  String get setGestureRightVolumeTitle => 'Ses İçin Sağ Kaydırma';

  @override
  String get setGestureRightVolumeSub =>
      'Sağ çeyrekte yukarı/aşağı kaydır (%0–%200)';

  @override
  String get setGestureEdgeSection =>
      'Kenar Uzun Basma (Klasik · Sol / Sağ 1/4)';

  @override
  String get setGestureLeftEdgeTitle => 'Sol Kenar Basılı Tutma';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Sol Kenar Basılı Tutma Eylemi';

  @override
  String get setGestureRightEdgeTitle => 'Sağ Kenar Basılı Tutma';

  @override
  String get setGestureRightEdgeSheetTitle => 'Sağ Kenar Basılı Tutma Eylemi';

  @override
  String get setGestureQuickBothVariable => 'İkisi de Çok Hızlı';

  @override
  String get setGestureQuickBothFixed2x => 'İkisi de Sabit 2x';

  @override
  String get setGestureSpeedBarSection => 'Kenar Hız Çubuğu Stili';

  @override
  String get setGestureClassicTitle => 'Klasik Kaydırma';

  @override
  String get setGestureClassicSub =>
      'Duraklat/oynat: dokun · Favori: çift dokun · Menü: basılı tut';

  @override
  String get setGestureDouyinTitle => 'Kısa Video Modu';

  @override
  String get setGestureDouyinSub =>
      'Arayüz: dokun · Duraklat/oynat: çift dokun · Hız: basılı tut';

  @override
  String get setVideoFitTitle => 'En-Boy Oranı ve Ölçekleme';

  @override
  String get setVideoFitLandscapeSection =>
      'Yatay Tam Ekran (Önerilen: Doldur)';

  @override
  String get setVideoFitPortraitSection => 'Dikey Akış (Önerilen: Sığdır)';

  @override
  String get setVideoFitContainTitle => 'Sığdır (Orijinal Oran)';

  @override
  String get setVideoFitContainSub =>
      'Tüm kareyi gösterir; siyah çubuklar oluşabilir';

  @override
  String get setVideoFitCoverTitle => 'Ekranı Doldur (Kırp)';

  @override
  String get setVideoFitCoverSub =>
      'Siyah çubukları kaldırmak için orantılı büyütür; kenarlardan hafif kırpabilir';

  @override
  String get setVideoFitFillTitle => 'Esnet (Tam Sığdır)';

  @override
  String get setVideoFitFillSub =>
      'Kırpmadan ekranı doldurur; oranı hafif bozabilir';

  @override
  String get setNetFeedTitle => 'Akış ve WebDAV Ayarları';

  @override
  String get setNetFeedSavedSnack => 'Akış ve WebDAV ayarları kaydedildi';

  @override
  String get setNetFeedIntro =>
      'M3U/JSON akışları ve yayınlar için genel varsayılan başlıkları ve yenileme aralıklarını ayarlayın. Kaynak bazında geçersiz kılınabilir.';

  @override
  String get setNetFeedUaLabel => 'Varsayılan User-Agent (isteğe bağlı)';

  @override
  String get setNetFeedRefererLabel => 'Varsayılan Referer (isteğe bağlı)';

  @override
  String get setNetFeedRefreshTitle => 'Otomatik Yenileme Aralığı';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Her $hours saatte bir güncelleme kontrol et';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours sa';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days g';
  }

  @override
  String get setNetCacheTitle => 'Ağ Önbelleği';

  @override
  String get setNetCacheThumbClearedSnack => 'Küçük resim önbelleği temizlendi';

  @override
  String get setNetCacheClearedSnack => 'Ağ video önbelleği temizlendi';

  @override
  String get setNetCacheStrategySheetTitle => 'Önbellek Tetikleme İlkesi';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'Ağ Kapağı Çıkarma';

  @override
  String get setNetCacheRetentionSheetTitle => 'Önbellek Saklama Süresi';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Küçük Resim Önbellek Sınırı';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Önizleme alt klasörleri güncellendi. Uygulamak için ağ kitaplığını yeniden tarayın.';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Önbellek Boyut Sınırı';

  @override
  String get setNetCacheIosLocTitle => 'iOS İndirme Konumu';

  @override
  String get setNetCacheStorageSection => 'Depolama ve Temizlik';

  @override
  String get setNetCacheUsageTitle => 'Ağ Video Önbelleği';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return 'Kullanılan $size ($count video) · Sınır $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Önbellek Görevleri ve İlerleme';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count etkin';
  }

  @override
  String get setNetCacheTasksViewList => 'Listeyi Gör';

  @override
  String get setNetCachePolicySection => 'Otomatik Önbellek ve Saklama';

  @override
  String get setNetCacheStrategyTitle => 'Önbellek Tetikleyici';

  @override
  String get setNetCacheRetentionTitle => 'Saklama Süresi';

  @override
  String get setNetCacheMaxSizeTitle => 'Önbellek Sınırı';

  @override
  String get setNetCacheThumbPolicyTitle => 'Ağ Kapağı Çıkarma';

  @override
  String get setNetCacheSidecarTitle => 'NAS Önizleme Görsellerini Tercih Et';

  @override
  String get setNetCacheSidecarSub =>
      'Yedeklemeden önce aynı klasör veya önizleme alt klasörlerindeki aynı adlı görselleri eşleştirir';

  @override
  String get setNetCacheRemoteFolderTitle => 'Önizleme Alt Klasör Adları';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'Kullanılan $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Virgülle ayrılmış klasör adları. Aynı klasör veya bu alt klasörlerdeki eşleşen JPG/PNG/WebP görselleri önce kullanılır.';

  @override
  String get setNetCacheRestoreDefault => 'Varsayılanlara Sıfırla';

  @override
  String get setPlaybackTitle => 'Oynatma ve Ekran';

  @override
  String get setPlaybackImmersiveSection => 'Sürükleyici Tam Ekran';

  @override
  String get setPlaybackImmersiveTitle => 'Videoda Durum Çubuğunu Gizle';

  @override
  String get setPlaybackImmersiveSub =>
      'İzlerken saat ve pili gizler; görmek için üst kenardan kaydırın';

  @override
  String get setPlaybackAutoClearSection =>
      'Arayüzü Otomatik Gizle (Klasik Mod)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Klasik modda hareketsizlik sonrası kontrolleri ve alt sekmeleri gizler. Geri getirmek için dokunun.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Özel Gecikme';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Otomatik gizleme gecikmesi';

  @override
  String get setPlaybackAutoClearDelayHint => 'örn. 3';

  @override
  String get setPlaybackSecondsSuffix => 'sn';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'Aralık: 1–600 saniye (varsayılan 3 sn)';

  @override
  String get setPlaybackHideBottomBarTitle => 'Akışta Alt Sekmeleri Gizle';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Video değiştirirken sabit kalması için Akış içinde 4 sekmeyi gizler';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Alt Sekmeleri Şöyle Göster';

  @override
  String get setPlaybackWakeBackOnly => 'Yalnızca Geri Tuşu';

  @override
  String get setPlaybackWakeTapOrBack => 'Dokunma veya Geri Tuşu';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Duraklat/oynat dokunuşunda sekmeler gizli kalır; 4 sekmeyi göstermek için Geri\'ye basın.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Kontrolleri göstermek için dokunmak veya Geri\'ye basmak 4 sekmeyi açar.';

  @override
  String get setPlaybackAutoResumeSection => 'Kaldığı Yerden Devam Et';

  @override
  String get setPlaybackAutoResumeTitle => 'Son Konumdan Devam Et';

  @override
  String get setPlaybackAutoResumeSub =>
      'Otomatik olarak kaldığınız yere atlar';

  @override
  String get setPlaybackResumeMinLabel => 'En kısa video süresi';

  @override
  String get setPlaybackMinutesSuffix => 'dk';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = sınır yok (kısa klipleri atlamak için varsayılan ≥ 3 dk)';

  @override
  String get setPlaybackResumeToastTitle => 'Devam Bildirimi Göster';

  @override
  String get setPlaybackResumeToastSub =>
      'Sağ alt köşede kısa bir \"XX:XX noktasından devam edildi\" ipucu gösterir';

  @override
  String get setPlaybackResumeSafeRule =>
      'Güvenlik kuralı: yalnızca ≥ 10 sn izlendiyse ve ≥ 15 sn kaldıysa (< %95 ilerleme) devam eder.';

  @override
  String get setPlaybackInfoSection => 'Ekran Üstü Bilgi';

  @override
  String get setPlaybackResBadgeTitle => 'Çözünürlük Rozeti';

  @override
  String get setPlaybackResBadgeSub =>
      'Video başladığında üstte 3 sn boyunca çözünürlüğü (örn. 1920 x 1080) gösterir';

  @override
  String get setPlaybackZoomResetTitle => 'Yakınlaştırma Sıfırlama Düğmesi';

  @override
  String get setPlaybackZoomResetSub =>
      'Yakınlaştırıldığında Sıfırla düğmesini gösterir; iki parmakla dokunma da sıfırlar';

  @override
  String get setPlaybackVisualSection => 'Görünüm ve Simgeler';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Dikey $portrait · Yatay $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'İndirme bağlantısı kopyalandı. Tarayıcınızda açın.';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Yeni Sürüm $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Mevcut: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Yeni bir sürüm mevcut. Kitaplık, etiketler ve yer imlerinizi korumak için üzerine kurun.';

  @override
  String get setUpdateIgnoreBtn => 'Yoksay';

  @override
  String get setUpdateLaterBtn => 'Sonra';

  @override
  String get setUpdateNowBtn => 'Güncelle';

  @override
  String get setUpdateCheckFailedTitle => 'Güncelleme Kontrolü Başarısız';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nDaha sonra tekrar deneyin veya GitHub Releases / ayna sayfasından ya da QQ grup dosyalarından indirin.';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'Ayna';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'Sistem yükleyicisi başlatılamadı. Lütfen tarayıcıdan indirip kurun.';

  @override
  String get setUpdateDownloadingPct => 'İndiriliyor…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return '$tag indiriliyor';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Kurulum İzni Gerekli';

  @override
  String get setUpdateDlFailedTitle => 'Güncelleme İndirilemedi';

  @override
  String get setUpdateNeedsPermBody =>
      'APK indirmesi tamamlandı.\n\nSistem ayarlarından AIxPlayer\'a bilinmeyen uygulama kurma izni verin ve Kurulumu Yeniden Dene\'ye dokunun.';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nİndirme sayfasını tarayıcınızda da açabilirsiniz.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Ağ hatası';

  @override
  String get setUpdateRetryInstallBtn => 'Kurulumu Yeniden Dene';

  @override
  String get setStatsTitle => 'İzleme İstatistikleri ve İçgörüler';

  @override
  String get setStatsPeriodDay => 'Gün';

  @override
  String get setStatsPeriodWeek => 'Hafta';

  @override
  String get setStatsPeriodMonth => 'Ay';

  @override
  String get setStatsPeriodYear => 'Yıl';

  @override
  String get setStatsPeriodCustom => 'Özel';

  @override
  String get setStatsWindowAll => 'Tüm Zamanlar';

  @override
  String setStatsWindowYear(String year) {
    return '$year';
  }

  @override
  String get setStatsWindowCustom => 'Özel Aralık';

  @override
  String get setStatsAdvFilterTitle => 'Gelişmiş Tarih Filtresi';

  @override
  String get setStatsQuickRanges => 'Hızlı Aralıklar';

  @override
  String get setStatsYesterday => 'Dün';

  @override
  String get setStatsLast7Days => 'Son 7 Gün';

  @override
  String get setStatsLast30Days => 'Son 30 Gün';

  @override
  String get setStatsLastMonth => 'Geçen Ay';

  @override
  String get setStatsLastYear => 'Geçen Yıl';

  @override
  String get setStatsDatePickerHelp => 'Herhangi bir tarih aralığı seçin';

  @override
  String get setStatsCustomRangeBtn => 'Özel Tarih Aralığı';

  @override
  String get setStatsDurZeroMin => '0 dk';

  @override
  String setStatsDurMin(String mins) {
    return '$mins dk';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours sa';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours sa $mins dk';
  }

  @override
  String get setStatsAdvFilterTooltip => 'Gelişmiş filtre (özel tarih aralığı)';

  @override
  String get setStatsPeriodHint =>
      'Son izleme tarihine göre gruplanır · Özel filtre için tarihe dokunun';

  @override
  String get setStatsHeroAllLabel => 'Tahmini Toplam İzleme Süresi';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'İzleme Süresi ($period)';
  }

  @override
  String get setStatsMetricPlays => 'İzlenme';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Ort. Tamamlama';

  @override
  String get setStatsMetricFavRatio => 'Favoriler';

  @override
  String get setStatsRankTitle => 'En İyi Videolar (Oynatmak için Dokun)';

  @override
  String get setStatsRankRewatched => 'En Çok Tekrarlanan';

  @override
  String get setStatsRankLongest => 'En Uzun İzlenen';

  @override
  String get setStatsRankRecent => 'Son İzlenenler';

  @override
  String get setStatsRankEmptyAll =>
      'Henüz izleme geçmişi yok. İstatistikleri görmek için birkaç video izleyin.';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return '$period içinde izleme geçmişi yok';
  }

  @override
  String get setStatsRankPlayerTitle => 'En İyi Videolar';

  @override
  String get setStatsLibraryTitle => 'Kitaplık Dağılımı';

  @override
  String get setStatsNetworkLibLabel => 'Ağ (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count video · $size';
  }

  @override
  String get setStatsCatRankTitle => 'En İyi Kategoriler';

  @override
  String get setStatsCatRankSub =>
      'Oynatma sayısı, tamamlama oranı ve favorilere göre ağırlıklı';

  @override
  String get setStatsCatRankEmpty =>
      'Henüz yeterli izleme ve kategori verisi yok';

  @override
  String setStatsCatMatchPct(String pct) {
    return '%$pct uyum';
  }

  @override
  String get setStatsTagRankTitle => 'İlk 8 Etiket';

  @override
  String get setStatsTagRankEmpty => 'Henüz etiketli izleme geçmişi yok';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Gruplanmamış';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '$plays oynatma · $watch · %$completion bitti · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'PIN kaydedilemedi. Güvenli depolama izinlerini kontrol edin.';

  @override
  String get setPinSavedSnack =>
      'PIN şifrelendi ve Uygulama Kilidi etkinleştirildi';

  @override
  String get setLlmTestingStatus => 'Bağlantı test ediliyor…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'Güncelsiniz ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'Ağ hatası. Lütfen daha sonra tekrar deneyin.';

  @override
  String get setLangSectionTop20 => 'Popüler Diller (İlk 20 · Özenli)';

  @override
  String get setLangSectionExtended => 'Diğer Diller (Genişletilmiş)';

  @override
  String get setGestureShortClassic => 'Klasik';

  @override
  String get setGestureShortDouyin => 'Kısa Video';

  @override
  String get setStartupTabTitle => 'Açılış Sekmesi';

  @override
  String setStartupTabSub(String tab) {
    return 'Açılışta varsayılan sekme: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Tüm videolar (Yerel + Ağ)';

  @override
  String get setFeedSourceCustomEmpty => 'Özel (hiçbiri seçilmedi)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Özel ($sources kaynak · $folders klasör)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Özel ($sources kaynak)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Özel: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Özel: $names +$count daha';
  }

  @override
  String get setAiHelpTitle => 'Desteklenen Protokoller ve Modeller';

  @override
  String get setAiHelpS1Title => '1. API Protokolü';

  @override
  String get setAiHelpS1Body =>
      'OpenAI uyumlu Chat Completions kullanır:\n• Test: GET <Base URL>/models\n• Analiz / Arama / Seçim: POST <Base URL>/chat/completions\n• Kimlik Doğrulama: Authorization: Bearer <API Key> (yerel sunucular için isteğe bağlı)';

  @override
  String get setAiHelpS2Title => '2. Model Gereksinimi (Önemli)';

  @override
  String get setAiHelpS2Body =>
      'Kare analizi image_url (data:image/jpeg;base64,...) gönderir; bu nedenle görsel/çok modlu bir model gerekir. Yalnızca metin modelleri sadece anlamsal arama ve öneriler için çalışır.';

  @override
  String get setAiHelpS3Title => '3. Örnek Base URL\'ler';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (yerel/LAN): http://192.168.1.100:11434/v1\n  Görsel modeller: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (Gemini uyumlu):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Diğer uyumlu API\'ler (vLLM, OpenAI, OpenRouter vb.): /v1 ile biten bir Base URL, API anahtarı ve görsel model kimliği girin.';

  @override
  String get setAiHelpS4Title => '4. Gizlilik';

  @override
  String get setAiHelpS4Body =>
      'Kareler ve meta veriler yalnızca siz AI analizini, aramayı veya önerileri başlattığınızda gönderilir. LAN uç noktaları verileri asla genel internete göndermez.';

  @override
  String setThemeLockedFeatureName(String name) {
    return '$name Teması';
  }

  @override
  String get setThemeLockedProDesc =>
      'Ücretsiz sürüm 3 tema içerir (iOS Koyu, iOS Açık, Aurora Camgöbeği). Diğer 7 seçkin tema Pro ile açılır.';

  @override
  String get setSectionAdvanced => 'Gelişmiş';

  @override
  String get setAutoPlayEnterFeedTitle => 'Akışa Girince Otomatik Oynat';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Kapalıysa Akış açıldığında duraklatılmış kalır; ses beklenmedik anda çalmaz';

  @override
  String get setFeedSourceTitle => 'Akış Kaynakları';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Dikey $portrait · Yatay $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Sürükleyici · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Gizle $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Devam ≥$min dk';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Her zaman devam';

  @override
  String get setPlaybackResumeOffShort => 'Devam kapalı';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'Kullanılan $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Ağ Kaynakları ve Betikler';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'M3U/JSON varsayılan başlıklar · her $hours sa yenile';
  }

  @override
  String get setSectionStats => 'İstatistikler ve Tercihler';

  @override
  String get setStatsEntryTitle => 'İzleme İstatistik Raporu';

  @override
  String get setStatsEntrySub =>
      'İzleme süresi, tamamlama oranı, en iyi kategoriler ve etiketler';

  @override
  String get setStatsProFeatureName => 'İzleme İstatistik Raporu';

  @override
  String get setStatsProDesc =>
      'Toplam izleme süresi, tercih sıralamaları ve kitaplık analizleri Pro ile açılır.';

  @override
  String get setAiHelpEntrySub =>
      'OpenAI uyumlu protokoller, görsel gereksinimler ve URL örnekleri';

  @override
  String get setAiModelLabel => 'Model Adı';

  @override
  String get setAiApiKeyLabel => 'API Anahtarı (isteğe bağlı)';

  @override
  String get setAiTmdbKeyLabel =>
      'TMDB API Anahtarı (isteğe bağlı · afiş ve etiket)';

  @override
  String get setAiTmdbKeyHint =>
      'Yerel .nfo\'yu tercih etmek için boş bırakın; gerekirse AI\'ya döner';

  @override
  String get setAiStrategyTitle => 'AI Etiketleme İlkesi';

  @override
  String get setAiCategoryMgrTitle => 'Kategoriler ve Etiketler';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats kategori · $tags AI etiketi (toplu oluşturma destekli)';
  }

  @override
  String get setSectionCommunityPro => 'Topluluk ve Pro Lisans';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · Etkin';

  @override
  String get setProActivateTileTitle => 'AIxPlayer Pro\'yu Etkinleştir';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (ID $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Tüm Pro özelliklerini açmak için çevrimdışı anahtar (AIX-...) girin';

  @override
  String get setQqGroupTitle => 'AIxPlayer QQ Grubu';

  @override
  String setQqGroupSub(String group) {
    return 'Grup: $group (geri bildirim, destek ve Pro anahtarları)';
  }

  @override
  String get setVersionLoading => 'Sürüm okunuyor…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (Hata Ayıklama)';

  @override
  String get setLicenseFree => 'Ücretsiz';

  @override
  String get setAppVersionTitle => 'Uygulama Sürümü';

  @override
  String get setVersionCopiedSnack => 'Sürüm ve ortam bilgisi kopyalandı';

  @override
  String get setCheckUpdateTitle => 'Güncellemeleri Kontrol Et';

  @override
  String get setCheckUpdateChecking => 'En son sürüm kontrol ediliyor…';

  @override
  String get setCheckUpdateIdle =>
      'Arka plan kontrolleri sessizdir; manuel kontrol bildirir';

  @override
  String get setPinDialogTitle => 'Gizlilik PIN\'i Belirle';

  @override
  String get setPinDialogLabel => '4–6 rakam girin';

  @override
  String get setPinDialogMinErr => 'En az 4 rakam girin';

  @override
  String get libSizeFilterLabel => 'Boyut';

  @override
  String get libSizeUnlimited => 'Tümü';

  @override
  String get libSizeFilterTitle => 'Dosya Boyutuna Göre Filtrele';

  @override
  String get libSizeRangeInvalid => 'Geçersiz aralık';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '$matched / $total eşleşti';
  }

  @override
  String get libSizeQuickRanges => 'Hazır Aralıklar';

  @override
  String get libSizeDragToAdjust => 'Ayarlamak için sürükleyin';

  @override
  String get libSizeNoLimit => 'Sınır yok';

  @override
  String get libSizeExactInputHint => 'Tam değer (boş = sınırsız)';

  @override
  String get libSizeMin => 'En Az';

  @override
  String get libSizeMax => 'En Çok';

  @override
  String get libSizeMinGreaterThanMax =>
      'En Az, En Çok değerinden büyük olamaz';

  @override
  String get libSizeIncludeUnknown => 'Bilinmeyen boyutları dahil et';

  @override
  String get libSizeIncludeUnknownSub =>
      'Filtrelerken boyutu 0 bildirilen öğeleri koru';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Uygula ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Uygula (Tümü)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | $count oynatma';
  }

  @override
  String libColdExportCopied(String count) {
    return 'H.265 dönüştürme için $count yol kopyalandı';
  }

  @override
  String get libColdConfirmMoveTitle => 'Çöp Kutusuna Taşınsın mı?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '$count video seçildi ($size).\nBunları Çöp Kutusu\'ndan geri yükleyebilirsiniz. Devam edilsin mi?';
  }

  @override
  String get libColdConfirmMoveBtn => 'Taşı';

  @override
  String get libColdConfirmEmptyTitle => 'Çöp Kutusu Boşaltılsın mı?';

  @override
  String get libColdConfirmEmptyBody =>
      'Çöp Kutusu\'ndaki tüm videolar kalıcı olarak silinecek. Bu işlem geri alınamaz.';

  @override
  String get libColdEmptyConfirmBtn => 'Sonsuza Dek Boşalt';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '$selected / $total seçili ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Büyük izlenmeyen video bulunamadı. Depolama harika durumda!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · $count oynatma · $path';
  }

  @override
  String get libDupNoneFound => 'Yinelenen video bulunamadı';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '$exact kesin grup ($reclaim kazanç) · $suspected benzer';
  }

  @override
  String get libDupSelectExtras => 'Fazlaları Seç';

  @override
  String get libDupEmptyState => 'Harika! Yinelenen video algılanmadı.';

  @override
  String get libDupExactBadge => 'Kesin';

  @override
  String get libDupSuspectedBadge => 'Benzer';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count kopya';
  }

  @override
  String get libDupRecommendedKeep => 'Sakla';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · $count oynatma · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Depolama Temizliği';

  @override
  String get libColdEmptyTrashBtn => 'Çöpü Boşalt';

  @override
  String libCleanupTabCold(String count) {
    return 'Büyük Soğuk ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Yinelenen ($count)';
  }

  @override
  String get libColdExportBtn => 'Listeyi Dışa Aktar';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'Çöp ($count)';
  }

  @override
  String get libFolderGoUp => 'Bir Üst Klasör';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos video · $subs klasör · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos video · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Yalnızca Uygulama';

  @override
  String get libFolderActions => 'Klasör İşlemleri';

  @override
  String get libFolderOpen => 'Klasörü Aç';

  @override
  String get libFolderPlayAll => 'Klasördekilerin Tümünü Oynat';

  @override
  String get libFolderUnhideMenu => 'Gizlemeyi Kaldır (Galeride Göster)';

  @override
  String get libFolderHideMenu => 'Kilitle ve Gizle (Yalnızca Uygulama)';

  @override
  String get libAiSearchEx1 => 'Yakın zamanda izlediğim favoriler';

  @override
  String get libAiSearchEx2 => '10 dk üzeri bilim kurgu veya aksiyon';

  @override
  String get libAiSearchEx3 => 'Öğle arası için komik NAS klipleri';

  @override
  String get libAiSearchEx4 => 'HD plaj veya seyahat videoları';

  @override
  String libAiSearchFailed(String error) {
    return 'AI araması başarısız: $error';
  }

  @override
  String get libAiSearchAllIndexed => 'Kapsamdaki tüm videolar dizinlendi';

  @override
  String libAiSearchBackfillDone(String count) {
    return '$count video dizinlendi';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Dizinleme kesildi: $error';
  }

  @override
  String get libAiSearchTitle => 'AI Anlamsal Arama';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Oynat ($count)';
  }

  @override
  String get libAiSearchHint => 'Ne izlemek istediğinizi tarif edin…';

  @override
  String get libAiSearchSubmit => 'Ara';

  @override
  String get libAiSearchScopeAll => 'Tümü';

  @override
  String get libAiSearchScopeLocal => 'Yerel';

  @override
  String get libAiSearchScopeNetwork => 'Ağ (NAS)';

  @override
  String get libAiSearchTryLabel => 'Şunu deneyin:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'AI niyeti · $count eşleşme';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Çevrimdışı niyet · $count eşleşme';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Sessizce dizinleniyor ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count videonun henüz özet/etiket dizini yok';
  }

  @override
  String get libAiSearchBackfillBtn => 'Sonraki 10\'u Dizinle';

  @override
  String get libAiSearchEmpty =>
      'Eşleşme bulunamadı. Farklı ifade deneyin veya daha fazla video dizinleyin.';

  @override
  String get libBadgeLocal => 'Yerel';

  @override
  String libCachePromoteSuccess(String dest) {
    return '$dest konumuna kalıcı olarak kaydedildi';
  }

  @override
  String get libCachePromoteFailed =>
      'Kaydetme başarısız. Önbellek dosyası eksik olabilir.';

  @override
  String get libCacheTasksTitle => 'İndirmeler ve Önbellek';

  @override
  String get libCacheClearFinished => 'Bitenleri Temizle';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'İndirmeler ($total) · $active etkin';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'İndirmeler ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Önbellek ($total) · $active etkin';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Önbellek ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Tümü ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Etkin ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Biten ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Henüz kalıcı indirme yok\nMovies/AIxPlayer klasörüne kaydedilir ve önbellek temizliğinden muaftır';

  @override
  String get libCacheEmptyDownloadsActive => 'Etkin indirme yok';

  @override
  String get libCacheEmptyDownloadsCompleted => 'Tamamlanan indirme yok';

  @override
  String get libCacheEmptyCachesAll =>
      'Henüz geçici önbellek yok\nİlerlemeyi görmek için bir ağ videosu oynatın veya Yerelde Önbellekle\'ye dokunun';

  @override
  String get libCacheEmptyCachesActive => 'Etkin önbellek görevi yok';

  @override
  String get libCacheEmptyCachesCompleted => 'Tamamlanan önbellek görevi yok';

  @override
  String get libCacheStatusQueued => 'Sırada…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return '$received indirildi…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Duraklatıldı · $received / $total · %$pct';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Duraklatıldı · $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Bitti · $received';
  }

  @override
  String get libCacheStatusCancelled => 'İptal edildi';

  @override
  String libCacheStatusFailed(String error) {
    return 'Başarısız: $error';
  }

  @override
  String get libCacheUnknownError => 'Bilinmeyen hata';

  @override
  String get libCacheTooltipPause => 'Duraklat';

  @override
  String get libCacheTooltipResume => 'Devam Et';

  @override
  String get libCacheTooltipCancel => 'İptal Et';

  @override
  String get libCacheTooltipDeleteTask => 'Görevi Kaldır';

  @override
  String get libCacheTooltipPromote => 'Kalıcı Kaydet';

  @override
  String get libCacheTooltipPlayDownload => 'İndirileni Oynat';

  @override
  String get libCacheTooltipPlayCache => 'Önbelleği Oynat';

  @override
  String get libTagBatchCreateCatsTitle => 'Toplu Kategori Oluştur';

  @override
  String get libTagBatchCreateCatsSub =>
      'Birden çok kategori oluşturmak için satır sonu veya virgülle ayırın:';

  @override
  String get libTagBatchCreateCatsHint =>
      'örn. Tür, Stil, Oyuncu\nveya her satıra bir tane';

  @override
  String get libTagCreateAction => 'Oluştur';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '$count kategori oluşturuldu';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return '\"$category\" Kategorisine Etiket Ekle';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Virgül, # veya satır sonuyla ayırın (diğer kategorilerdekiler buraya taşınır):';

  @override
  String get libTagBatchAddToCatHint =>
      'örn. Aksiyon, Bilim Kurgu, Gizem\nveya #Dram #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '\"$category\" kategorisine $count etiket eklendi';
  }

  @override
  String get libTagRenameCatTitle => 'Kategoriyi Yeniden Adlandır';

  @override
  String get libTagCatNameLabel => 'Kategori adı';

  @override
  String libTagPickColorTitle(String category) {
    return '\"$category\" İçin Renk Seç';
  }

  @override
  String get libTagApplyTplTitle => 'Şablon Uygula';

  @override
  String get libTagAiGenTplBtn => 'AI Oluştur';

  @override
  String get libTagTplMergeTitle => 'Mevcutlarla birleştir (Önerilen)';

  @override
  String get libTagTplMergeOnSub =>
      'Mevcut kategori ve etiketleri korur; yalnızca eksikleri ekler';

  @override
  String get libTagTplMergeOffSub =>
      'Mevcut özel kategorileri seçilen şablonla değiştirir';

  @override
  String libTagTplAppliedSnack(String title) {
    return '\"$title\" şablonu uygulandı';
  }

  @override
  String get libTagTplApplyBtn => 'Uygula';

  @override
  String get libTagAiGenTplProName => 'AI Kategori Şablonu Oluşturucu';

  @override
  String get libTagAiGenTplProDesc =>
      'Kitaplığınızdan AI ile kategori şablonu oluşturmak Pro özelliğidir. Yerleşik şablonlar ücretsiz kalır.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return '$count kategori oluşturuldu ve birleştirildi';
  }

  @override
  String get libTagNeedAtLeastOneCat => 'Önce en az bir kategori oluşturun';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Seçili $count Etiketi Taşı';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count etiket';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '$count etiket taşındı';
  }

  @override
  String get libTagNeedTwoToMerge => 'Birleştirmek için en az 2 etiket seçin';

  @override
  String libTagMergedSnack(String count, String target) {
    return '$count etiket #$target altında birleştirildi';
  }

  @override
  String get libTagBatchDeleteTitle => 'Seçili Etiketler Silinsin mi?';

  @override
  String libTagBatchDeleteBody(String count) {
    return '$count etiketi kategorilerden ve tüm videolardan kaldırır (video dosyaları silinmez).';
  }

  @override
  String get libTagRemoveBtn => 'Kaldır';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '$count etiket kaldırıldı';
  }

  @override
  String get libTagUngrouped => 'Gruplanmamış';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Kategori: $category · $count video';
  }

  @override
  String get libTagMoveToOtherCat => 'Kategoriye Taşı';

  @override
  String get libTagRenameSyncAll => 'Yeniden Adlandır (tüm videolar)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Kategoriden Çıkar (gruplanmamış bırak)';

  @override
  String get libTagDeleteFromAllVideos => 'Tüm Videolardan Sil';

  @override
  String get libTagRenameTitle => 'Etiketi Yeniden Adlandır';

  @override
  String get libTagNewNameLabel => 'Yeni etiket adı';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag, #$newTag olarak yeniden adlandırıldı';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag kategoriden çıkarıldı';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag tüm videolardan silindi';
  }

  @override
  String get libTagAiPolicyTitle => 'AI Etiketleme İlkesi';

  @override
  String get libTagAiBuildTplShort => 'AI Şablon';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Kategoriler ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Şablonlar';

  @override
  String get libTagBatchCreateShort => 'Toplu Ekle';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count etiket · Daraltmak için dokun';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count etiket · Genişletmek için dokun';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return '\"$category\" kategorisi silindi';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Toplu Etiket Ekle';

  @override
  String get libTagDeleteCatMenu => 'Kategoriyi Sil';

  @override
  String get libTagCatEmptyHint =>
      'Henüz etiket yok. Toplu eklemek için aşağı dokunun.';

  @override
  String get libTagBatchAddShort => 'Etiket Ekle';

  @override
  String get libTagSearchHint => 'Etiket ara…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Gruplanmamış ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Kullanılmayan ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Görünürleri Seç';

  @override
  String get libTagEmptyFilter => 'Eşleşen etiket yok';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count video';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count seçili';
  }

  @override
  String get libTagManagerTitle => 'Kategoriler ve Etiketler';

  @override
  String get libTagMultiSelectTooltip => 'Çoklu Seçim';

  @override
  String libTagPoolTab(String count) {
    return 'Tüm Etiketler ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Taşı';

  @override
  String get libTagMergeBtn => 'Birleştir';

  @override
  String get libTagCleanupBtn => 'Kaldır';

  @override
  String libTagParsedCount(String count) {
    return '$count algılandı:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return '$count Etiketi Birleştir';
  }

  @override
  String get libTagMergeDialogSub =>
      'Bu etiketler tüm videolarda tek bir etikette birleşecek:';

  @override
  String get libTagMergeTargetLabel => 'Hedef etiket adı';

  @override
  String get libTagMergeConfirmBtn => 'Birleştir';

  @override
  String get libTagAiTplEmptyErr =>
      'AI geçerli kategori döndürmedi. Açıklama ekleyip tekrar deneyin.';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Oluşturma başarısız: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'AI Kategori Oluşturucu';

  @override
  String get libTagAiTplDialogSub =>
      'Kitaplık türünüzü veya tercihlerinizi tarif edin (isteğe bağlı; AI mevcut başlık ve etiketleri de inceler):';

  @override
  String get libTagAiTplDialogHint =>
      'örn. Anime ve MMD, Kamp vlogları, Bilim kurgu filmleri…';

  @override
  String get libTagAiTplGenerating => 'Oluşturuluyor…';

  @override
  String get libTagAiTplGenAndMerge => 'Oluştur ve Birleştir';

  @override
  String get libSrcPasswordSavedKeep =>
      'Şifre (kayıtlı · korumak için boş bırakın)';

  @override
  String get libSrcPasswordKeepOrig =>
      'Şifre (mevcudu korumak için boş bırakın)';

  @override
  String get libSrcPasswordKeep => 'Şifre (korumak için boş bırakın)';

  @override
  String get libSrcPasswordOptional => 'Şifre (isteğe bağlı)';

  @override
  String get libSrcNeedHost => 'Önce bir ana makine veya IP adresi girin';

  @override
  String get libSrcFetchingShares => 'SMB paylaşımları alınıyor…';

  @override
  String get libSrcNoSharesFound =>
      'Bağlandı ancak görünür paylaşım bulunamadı. Manuel girin veya izinleri kontrol edin.';

  @override
  String libSrcSharesFound(String count) {
    return '$count paylaşım bulundu. Eklemek için seçin.';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count paylaşım)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Seçilen paylaşım: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '$count paylaşım seçildi: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Paylaşımlar alınamadı: $error';
  }

  @override
  String get libSrcFetchingExports => 'NFS dışa aktarmaları alınıyor…';

  @override
  String get libSrcNoExportsFound =>
      'Bağlandı ancak görünür dışa aktarma yok. Manuel girin (örn. /volume1/video).';

  @override
  String libSrcExportsFound(String count) {
    return '$count dışa aktarma bulundu. Birini seçin.';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'NFS Dışa Aktarması Seç ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Seçilen dışa aktarma: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Dışa aktarmalar alınamadı: $error';
  }

  @override
  String get libSrcNeedHostAndExport =>
      'Önce ana makine ve dışa aktarma yolunu girin';

  @override
  String get libSrcNeedExportPath =>
      'Önce bir dışa aktarma yolu girin veya göz atın';

  @override
  String get libSrcTestingNfs => 'NFS bağlantısı test ediliyor…';

  @override
  String get libSrcTestNfsOk => 'Bağlandı. NFS dışa aktarmasına erişilebilir.';

  @override
  String libSrcTestFailed(String error) {
    return 'Bağlantı başarısız: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Önce WebDAV URL\'sini girin';

  @override
  String get libSrcTestingWebDav => 'WebDAV bağlantısı test ediliyor…';

  @override
  String get libSrcDefaultWebDavName => 'WebDAV Sürücüsü';

  @override
  String get libSrcTestWebDavOk => 'Bağlandı. WebDAV dizinine erişilebilir.';

  @override
  String get libSrcCloudGuideTitle => 'WebDAV Üzerinden Bulut Sürücü Bağlama';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. PC, NAS veya yönlendiricinizde OpenList (AList) ya da CloudDrive2 çalıştırıp bulut hesabınıza giriş yapın.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. WebDAV\'ı etkinleştirin (doğrudan CDN akışı için OpenList\'te 302 yönlendirmesi önerilir).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Buraya http://<LAN-IP>:<port>/dav ve bilgilerinizi girin, Test\'e dokunun ve kaydedin.';

  @override
  String get libSrcCloudGuideNote =>
      'Not: Resmi bulut API\'leri kısıtlandığında WebDAV üzerinden bağlamak en kararlı ve hesap güvenli yöntemdir.';

  @override
  String get libSrcNeedHostAndShare =>
      'Önce ana makine girin ve bir paylaşım seçin';

  @override
  String get libSrcTestingConn => 'Bağlantı test ediliyor…';

  @override
  String get libSrcTestSmbOk => 'Bağlandı. Paylaşıma erişilebilir.';

  @override
  String get libSrcWebDemoDir => 'Web Demo Klasörü';

  @override
  String get libSrcPickLocalDirTitle => 'Yerel Video Klasörü Seç';

  @override
  String get libSrcDefaultLocalFolder => 'Yerel Klasör';

  @override
  String get libSrcDefaultLocalDirName => 'Yerel Dizin';

  @override
  String get libSrcDefaultFeedName => 'Uzak Akış';

  @override
  String get libSrcNeedNfsExport =>
      'Önce bir NFS dışa aktarma yolu girin veya seçin';

  @override
  String get libSrcNeedSmbShare => 'Önce bir SMB paylaşımı girin veya seçin';

  @override
  String get libSrcEditLocalTitle => 'Yerel Klasörü Düzenle';

  @override
  String get libSrcEditNetworkTitle => 'Ağ Kaynağını Düzenle';

  @override
  String get libAddLocalDir => 'Yerel Klasör Ekle';

  @override
  String get libAddNetworkResource => 'Ağ Kaynağı Ekle';

  @override
  String get libSrcAddTitle => 'Kaynak Ekle';

  @override
  String get libSrcLocalFolderSeg => 'Yerel Klasör';

  @override
  String get libSrcProtocolLabel => 'Protokol';

  @override
  String get libSrcProtoWebDav => 'WebDAV (Bulut Bağlantıları dahil)';

  @override
  String get libSrcProtoFeed => 'M3U / JSON Akışı';

  @override
  String get libSrcDisplayNameLabel => 'Görünen Ad (isteğe bağlı)';

  @override
  String get libSrcWebDavUrlLabel => 'WebDAV URL';

  @override
  String get libSrcUserOptionalLabel => 'Kullanıcı Adı (isteğe bağlı)';

  @override
  String get libSrcCloudHintTitle => 'Bulut Sürücüden mi İzliyorsunuz?';

  @override
  String get libSrcCloudGuideBtn => 'Rehber';

  @override
  String get libSrcCloudHintSub =>
      'OpenList / AList / CloudDrive2 ile WebDAV olarak bağlayıp URL\'yi yukarı girin (302 yönlendirme destekli).';

  @override
  String get libSrcOpenListName => 'OpenList Sürücüsü';

  @override
  String get libSrcCloudDrive2Name => 'CloudDrive2 Sürücüsü';

  @override
  String get libSrcHostRequiredLabel => 'Ana Makine / IP *';

  @override
  String get libSrcPortLabel => 'Port';

  @override
  String get libSrcExportPathRequiredLabel => 'Dışa Aktarma Yolu *';

  @override
  String get libSrcNfsExportHelper =>
      'NAS\'ta güvenli olmayan portları açın; silme/çöp için rw gerekir';

  @override
  String get libSrcBrowseBtn => 'Göz At';

  @override
  String get libSrcSubdirOptionalLabel => 'Alt Klasör (isteğe bağlı)';

  @override
  String get libSrcFeedUrlLabel => 'Akış URL';

  @override
  String get libSrcFeedFormatLabel => 'Biçim';

  @override
  String get libSrcFeedFormatAuto => 'Otomatik (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'M3U / M3U8 Oynatma Listesi';

  @override
  String get libSrcFeedFormatJson => 'JSON / MacCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (isteğe bağlı)';

  @override
  String get libSrcAllLocalVideosChip => 'Tüm Cihaz Videoları';

  @override
  String get libSrcLocalLibraryShort => 'Cihaz Kitaplığı';

  @override
  String get libSrcDirPathLabel => 'Klasör Yolu';

  @override
  String get libSrcPickBtn => 'Göz At';

  @override
  String get libSrcSmbUserLabel => 'Kullanıcı Adı (boş = misafir)';

  @override
  String get libSrcShareRequiredLabel => 'Paylaşım *';

  @override
  String get libSrcShareHint => 'movies veya göz at';

  @override
  String get libSrcShareHelper =>
      'Çoklu paylaşım için Göz At\'a dokunun; / yazmayın';

  @override
  String get libSrcMultiShareRootHelper =>
      'Seçilen her paylaşımın kökünü tarar';

  @override
  String get libSrcDomainOptionalLabel =>
      'Çalışma Grubu / Etki Alanı (isteğe bağlı)';

  @override
  String get libSrcTestConnBtn => 'Test Et';

  @override
  String get libSrcSaveAndScanBtn => 'Kaydet ve Tara';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Paylaşım Seç ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '$selected / $total seçili';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'Tamam ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Web Demo Kitaplığı';

  @override
  String libOfflineSourcesSuffix(String count) {
    return ' ($count çevrimdışı)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '$count video analiz edildi';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Analiz başarısız: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '$count video yerelde önbelleklendi';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Önbellekleme başarısız: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '$count yerel önbellek temizlendi';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '$count video geri yüklendi';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'Çöp Kutusundan $count video geri yüklendi';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '$restored geri yüklendi, $failed başarısız. Orijinal klasör veya dosya adı çakışmalarını kontrol edin.';
  }

  @override
  String get libRestoreCancelled => 'Geri yükleme iptal edildi';

  @override
  String libRestoreFailed(String error) {
    return 'Geri yükleme başarısız: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Kalıcı Olarak Silinsin mi?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'Seçili $count video ($size) kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String get libPermDeleteBtn => 'Sonsuza Dek Sil';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '$count video kalıcı olarak silindi';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '$count video Çöp Kutusuna taşındı';
  }

  @override
  String get libCleanupCancelled => 'İptal edildi';

  @override
  String get libDeleteSourceTitle => 'Kaynağı Kaldır';

  @override
  String libDeleteSourceBody(String name) {
    return '\"$name\" kaldırılsın mı?\nBu işlem cihaz veya NAS\'taki orijinal dosyaları silmeden kitaplık kayıtlarını temizler.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return '\"$name\" kaldırıldı';
  }

  @override
  String get libSourceEditConfig => 'Düzenle';

  @override
  String get libSourceRescan => 'Yeniden Tara';

  @override
  String get libSourceSpeedTest => 'Hız Testi';

  @override
  String get libScanCancelledNote => ' (erken durduruldu; tarananlar korundu)';

  @override
  String get libScanLimitNote =>
      ' (tarama sınırına ulaşıldı; alt klasör deneyin)';

  @override
  String libScanSkippedNote(String count) {
    return ', $count başarısız dizin atlandı';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', $count eski kayıt temizlendi';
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
    return 'Tarama bitti: \"$name\" içinde $count video$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Tarama bitti: \"$name\" içinde $count video, $removed eski kayıt temizlendi';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Tarama bitti: \"$name\" içinde $count video';
  }

  @override
  String libScanFailed(String error) {
    return 'Tarama başarısız: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Tüm Dosyalara Erişime İzin Ver';

  @override
  String get libAllFilesAccessBody =>
      'Klasör gizlemek için bir kez Tüm Dosyalara Erişim gerekir. Sonrasında gizleme ve geri yükleme tek dokunuşla çalışır.';

  @override
  String get libAllFilesAccessGrantBtn => 'İzin Ver';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'Tüm Dosyalara Erişim reddedildi. Klasör gizleme iptal edildi.';

  @override
  String get libMigrateLegacyTitle => 'Eski Özel Videolar Taşınsın mı?';

  @override
  String get libMigrateLegacyBody =>
      'Taşınan videolar, ayrı bir istem olmadan Uygulama Kilidiniz altında doğrudan Kitaplık ve Akışta oynatılır.';

  @override
  String libMigrateLegacyDone(String count) {
    return '$count video özel indirmelere taşındı';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Taşıma tamamlanamadı: $error';
  }

  @override
  String get libContinueBtn => 'Devam Et';

  @override
  String get libLockHideShort => 'Kilitle ve Gizle';

  @override
  String get libIosMoveProDesc =>
      'Fotoğraflar videolarını özel uygulama depolamasına taşır.';

  @override
  String get libIosFilesAppName => 'Dosyalar';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return '$count video $dest konumuna geri yüklensin mi?';
  }

  @override
  String libIosLockTitle(String count) {
    return '$count video kilitlenip gizlensin mi?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Geri yüklenen videolar $dest içinde görünecek.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Geri yüklenen videolar $dest içinde yeni öğeler olarak görünecek.';
  }

  @override
  String libIosLockBody(String size) {
    return 'Yaklaşık $size içe aktarılacak; doğrulamadan sonra iOS orijinalleri silmeyi soracak. iCloud ve eşitlenen cihazları etkiler. AIxPlayer silinirse özel videolar da silinir—önce yedekleyin.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return '$dest konumuna geri yüklendi';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Özel depolamaya taşındı (yalnızca AIxPlayer)';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Tamamlanamadı. Kontrol etmek için Kitaplığı yenileyin: $error';
  }

  @override
  String get libIosLockFolderTitle => 'Tüm Klasör Kilitlenip Gizlensin mi?';

  @override
  String get libIosLockFolderBody =>
      'Tüm dosyalar Dosyalar\'dan AIxPlayer\'a taşınır ve uygulama kaldırılırsa silinir. Önce yedekleyin.';

  @override
  String get libToggleFolderVisFailed => 'Klasör görünürlüğü değiştirilemedi';

  @override
  String libFolderHiddenSnack(String name) {
    return '\"$name\" gizlendi (yalnızca uygulama)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '\"$name\" görünür yapıldı (galeri yeniden taranıyor)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Yenilendi: $count yeni yerel video';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Yerel kitaplık güncel ($count video)';
  }

  @override
  String get libNetRefreshFailed =>
      'Ağ yenileme başarısız. Bağlantınızı kontrol edin.';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count kaynak başarısız';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Ağ yenilendi ($count video$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Yinelenenler ve Depolama Temizliği';

  @override
  String get libCleanupProDesc =>
      'Soğuk büyük dosya analizi ve yinelenen parmak izi temizliği Pro özellikleridir. Normal silme ve Çöp Kutusu ücretsiz kalır.';

  @override
  String libCleanupFailed(String error) {
    return 'Temizlik başarısız: $error';
  }

  @override
  String get libIosUnknownLocalSource => 'Yerel video kaynağı doğrulanamadı';

  @override
  String libIosDeletedCount(String count) {
    return '$count video silindi';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '$count silindi, $failed başarısız (kayıtlar korundu)';
  }

  @override
  String get libLocalTrashEmpty => 'Yerel Çöp Kutusu boş';

  @override
  String get libEmptyLocalTrashTitle => 'Yerel Çöp Kutusu Boşaltılsın mı?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Filtrelenmiş öğeler dahil tüm yerel Çöp videolarını ($count, $size) siler. Uygulama içi dosyalar kurtarılamaz. Fotoğraflar istemini iptal etmek tüm işlemi durdurur.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Filtrelenmiş öğeler dahil tüm yerel Çöp videolarını ($count, $size) siler. Uygulama içi dosyalar kurtarılamaz.';
  }

  @override
  String get libConfirmEmptyBtn => 'Boşalt';

  @override
  String get libEmptyTrashCancelled => 'İptal edildi. Tüm videolar korundu.';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Tamamlanamadı: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash boşaltıldı ($count dosya silindi)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Geri yüklendi: $title';
  }

  @override
  String get libAiSearchProName => 'AI Anlamsal Arama';

  @override
  String get libAiSearchProDesc =>
      'Kitaplıklar arası AI anlamsal arama ve yeniden sıralama Pro özellikleridir. Anahtar kelime araması ve etiket filtreleri ücretsiz kalır.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Düzen: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Görünüm Düzeni Seç';

  @override
  String get libSortNewestShort => 'En Yeni';

  @override
  String get libSortOldestShort => 'En Eski';

  @override
  String get libSortNameAscShort => 'Ad A–Z';

  @override
  String get libSortNameDescShort => 'Ad Z–A';

  @override
  String get libSortSizeDescShort => 'En Büyük';

  @override
  String get libSortSizeAscShort => 'En Küçük';

  @override
  String get libSortDurationDescShort => 'En Uzun';

  @override
  String get libSortDurationAscShort => 'En Kısa';

  @override
  String get libSortLastPlayed => 'Son Oynatılan';

  @override
  String get libSortPlayCountDescShort => 'En Çok Oynatılan';

  @override
  String get libSortPlayCountAscShort => 'En Az Oynatılan';

  @override
  String get libSortColdLargeShort => 'Soğuk ve Büyük';

  @override
  String get libEmptyTrashIos => 'Çöp Kutusu boş';

  @override
  String get libEmptyTrashSwipe => 'Çöp Kutusu (.swipe_trash) boş';

  @override
  String get libEmptyUnwatched => 'İzlenmeyen video yok';

  @override
  String get libEmptyDisliked => 'Beğenilmeyen video yok';

  @override
  String get libEmptyCached => 'Önbellekli ağ videosu yok';

  @override
  String libEmptySizeFilter(String range) {
    return 'Boyut aralığıyla ($range) eşleşen video yok';
  }

  @override
  String get libEmptyTagFilter => 'Seçili kategori/etiketle eşleşen video yok';

  @override
  String get libEmptyNetwork =>
      'Henüz ağ videosu yok. SMB / NFS / WebDAV desteklenir.';

  @override
  String get libEmptyLocal =>
      'Henüz yerel video yok. Cihazı tarayın veya klasör ekleyin.';

  @override
  String get libTagFilterSheetTitle => 'Kategori ve Etikete Göre Filtrele';

  @override
  String get libManageCatsBtn => 'Yönet';

  @override
  String get libSearchCatOrTagHint => 'Kategori veya etiket ara…';

  @override
  String get libCatGroupSelected => 'Grup seçildi';

  @override
  String get libFilterWholeCat => 'Grubu Filtrele';

  @override
  String get libCatTagFilterChip => 'Etiketler';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Etiketler ($count)';
  }

  @override
  String get libSortNewestOpt => 'Önce En Yeni';

  @override
  String get libSortOldestOpt => 'Önce En Eski';

  @override
  String get libSortSizeDescOpt => 'Boyut: Önce En Büyük';

  @override
  String get libSortSizeAscOpt => 'Boyut: Önce En Küçük';

  @override
  String get libSortNameAscOpt => 'Ad: A–Z';

  @override
  String get libSortNameDescOpt => 'Ad: Z–A';

  @override
  String get libSortDurationDescOpt => 'Süre: Önce En Uzun';

  @override
  String get libSortDurationAscOpt => 'Süre: Önce En Kısa';

  @override
  String get libSortPlayCountDescOpt => 'Önce En Çok Oynatılan';

  @override
  String get libSortPlayCountAscOpt => 'Önce En Az Oynatılan';

  @override
  String get libSortColdLargeOpt => 'Önce Soğuk Büyük Dosyalar';

  @override
  String get libCloseSortMenu => 'Sıralama Menüsünü Kapat';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count çevrimdışı)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nÖnbellekli kayıtlar gösteriliyor; önbellekli videolar oynatılabilir.';
  }

  @override
  String get libCheckingSourcesBtn => 'Kontrol Ediliyor';

  @override
  String get libSortModeTooltip => 'Sırala';

  @override
  String get libClearFiltersBtn => 'Filtreleri Temizle';

  @override
  String get libRestoreToPhotosBtn => 'Fotoğraflara Geri Yükle';

  @override
  String get libRestoreBtn => 'Geri Yükle';

  @override
  String get libBatchClearCacheBtn => 'Önbelleği Temizle';

  @override
  String get libBatchCacheSelectedBtn => 'Önbellekle';

  @override
  String get libBatchAiEnrichBtn => 'AI Etiket';

  @override
  String get libIosMovingBanner =>
      'Videolar taşınıyor ve doğrulanıyor. Uygulamayı açık tutun.';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (değiştirmek için dokun · seçmek için basılı tut)';
  }

  @override
  String get libSearchVideosHint => 'Video ara…';

  @override
  String get libClearSearchTooltip => 'Aramayı temizle';

  @override
  String get libMoreActionsTooltip => 'Daha Fazla';

  @override
  String libScanAllLocalDone(String count) {
    return 'Cihaz taraması bitti: $count video bulundu';
  }

  @override
  String get libMigrateLegacyMenu => 'Eski Özel Videoları Taşı';

  @override
  String get libScanAllLocalMenu => 'Tüm Cihaz Videolarını Tara';

  @override
  String get libCacheTasksMenu => 'İndirmeler ve Önbellek';

  @override
  String get libManageSourceTooltip => 'Kaynak Seçenekleri';

  @override
  String get libFilterUnwatched => 'İzlenmeyen';

  @override
  String get libFilterCached => 'Önbellekli';

  @override
  String get libEmptyLocalTrashTooltip => 'Yerel Çöpü Boşalt';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'WebDAV taranıyor: $dirs dizin · $videos video · $concurrency×';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return '$protocol taranıyor: $dirs dizin · $videos video$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · $count atlandı';
  }

  @override
  String get libStopBtn => 'Durdur';

  @override
  String get libAddNetworkSourceBtn => 'Ağ Kaynağı Ekle';

  @override
  String get libCurrentFolderEmpty => 'Bu klasörde video yok';

  @override
  String get libBackToRootBtn => 'Köke Dön';

  @override
  String get libFolderLockProName => 'Gizli Özel Klasörler';

  @override
  String get libFolderLockProDesc =>
      'Kilitli klasörler yalnızca AIxPlayer içinde görünür ve sistem galerisinden gizlenir. Açmak için Pro\'ya geçin.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Hız Testi · $name';
  }

  @override
  String get libSpeedTestRunning => 'Gecikme ve okuma hızı test ediliyor…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Gecikme: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Okuma hızı: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Örnek: $mb MB / $sec sn';
  }

  @override
  String get libSpeedTestNoVideos => 'Hız testi için bu kaynakta video yok';

  @override
  String get libSpeedTestNoSample => 'Okuma hızı ölçülemedi';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Oynatma puanı: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Hız testi başarısız';

  @override
  String get libSpeedTestRetestBtn => 'Yeniden Test Et';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count oynatma';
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
