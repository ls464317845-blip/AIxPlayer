// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppStringsId extends AppStrings {
  AppStringsId([String locale = 'id']) : super(locale);

  @override
  String get tabFeed => 'Beranda';

  @override
  String get tabLibrary => 'Pustaka';

  @override
  String get tabLocalLibrary => 'Lokal';

  @override
  String get tabNetworkLibrary => 'Jaringan';

  @override
  String get tabBrowser => 'Peramban';

  @override
  String get tabSettings => 'Setelan';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get sectionAppearanceLanguage => 'Tampilan & Bahasa';

  @override
  String get themeTitle => 'Tema';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get followSystem => 'Ikuti Sistem (Disarankan)';

  @override
  String get followSystemShort => 'Sistem';

  @override
  String get followSystemSubtitle =>
      'Sesuai bahasa perangkat, dengan terjemahan pilihan untuk 20 bahasa utama';

  @override
  String get searchLanguageHint => 'Cari bahasa atau wilayah…';

  @override
  String get languagePickerTitle => 'Pilih Bahasa (20 Bahasa Pilihan)';

  @override
  String get themeIosDark => 'iOS Gelap';

  @override
  String get themeIosLight => 'iOS Terang';

  @override
  String get themeObsidian => 'Emas Obsidian';

  @override
  String get themeAurora => 'Cyan Aurora';

  @override
  String get themeSakura => 'Kabut Sakura';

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
  String get sectionPlaybackStorage => 'Penghapusan & Cache';

  @override
  String get deleteMoveToTrashTitle => 'Pindah ke .swipe_trash (Disarankan)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Pulihkan atau kosongkan nanti dari filter Sampah';

  @override
  String get deletePermanentTitle => 'Hapus Permanen Setelah Konfirmasi';

  @override
  String get deletePermanentSubtitle =>
      'Langsung menghapus file dari penyimpanan lokal atau NAS (tidak bisa dibatalkan)';

  @override
  String get thumbnailCacheTitle => 'Cache Gambar Mini';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return 'Tersembunyi dengan .nomedia · Batas $cap · Dipakai $size MB';
  }

  @override
  String get clearCacheButton => 'Bersihkan';

  @override
  String get cacheClearedSnack => 'Cache gambar mini dibersihkan';

  @override
  String get sectionPrivacy => 'Privasi & Keamanan';

  @override
  String get privacyCurtainTitle => 'Buramkan & Jeda di Latar';

  @override
  String get privacyCurtainSubtitle =>
      'Memburamkan layar segera saat keluar dari aplikasi';

  @override
  String get secureScreenTitle => 'Blokir Tangkapan Layar & Pratinjau';

  @override
  String get secureScreenSubtitle =>
      'Sembunyikan frame di daftar aplikasi terbaru Android (FLAG_SECURE)';

  @override
  String get appLockTitle => 'Kunci Aplikasi (PIN)';

  @override
  String get appLockSubtitle => 'Minta buka kunci saat dibuka atau kembali';

  @override
  String get biometricTitle => 'Izinkan Buka Kunci Biometrik';

  @override
  String get sectionAiEngine => 'Analisis AI & Model';

  @override
  String get aiSubtitle =>
      'Mendukung model multimodal berkemampuan visi (lokal atau API cloud) untuk ringkasan otomatis, tag, dan pencarian semantik.';

  @override
  String get saveAndTestConnection => 'Simpan & Uji';

  @override
  String get testingConnection => 'Menguji…';

  @override
  String get favorite => 'Favorit';

  @override
  String get favorited => 'Difavoritkan';

  @override
  String get notInterested => 'Tidak Tertarik';

  @override
  String get undoNotInterested => 'Batal Tidak Tertarik';

  @override
  String get markedNotInterestedSnack => 'Ditandai tidak tertarik';

  @override
  String get undoAction => 'Urungkan';

  @override
  String get manageTags => 'Kelola Tag';

  @override
  String get tagInputHint => 'Masukkan tag (pisah dengan koma)…';

  @override
  String get addTagButton => 'Tambah';

  @override
  String get saveButton => 'Simpan';

  @override
  String get existingTagsTitle => 'Tag yang Ada';

  @override
  String get enterFullscreen => 'Layar Penuh';

  @override
  String get exitFullscreen => 'Keluar Layar Penuh';

  @override
  String get exitClearScreen => 'Tampilkan Kontrol';

  @override
  String get audioOnlyHeader => 'Mode Audio · Diputar di latar';

  @override
  String get switchToVideo => 'Tampilkan Video';

  @override
  String get emptyFeedTitle => 'Belum Ada Video';

  @override
  String get emptyFeedSubtitle =>
      'Buka Pustaka untuk menambah folder lokal atau share NAS (SMB) di LAN lalu mulai geser.';

  @override
  String get scanLocalNow => 'Muat Video Perangkat';

  @override
  String get goToLibrary => 'Buka Pustaka';

  @override
  String get viewsUnit => 'tontonan';

  @override
  String get libraryTitle => 'Pustaka';

  @override
  String get localLibraryTitle => 'Lokal';

  @override
  String get networkLibraryTitle => 'Jaringan';

  @override
  String get allSources => 'Semua Sumber';

  @override
  String get filterAll => 'Semua';

  @override
  String get filterFavorites => 'Favorit';

  @override
  String get filterDisliked => 'Tidak Disukai';

  @override
  String get filterTrash => 'Sampah';

  @override
  String get searchLibraryHint => 'Cari judul atau tag…';

  @override
  String get tagMatchAny => 'Cocok Salah Satu';

  @override
  String get tagMatchAll => 'Cocok Semua';

  @override
  String get clearTagFilter => 'Hapus Filter Tag';

  @override
  String get batchSelect => 'Pilih';

  @override
  String get exitBatchSelect => 'Selesai';

  @override
  String get selectAll => 'Pilih Semua';

  @override
  String get deselectAll => 'Batal Pilih';

  @override
  String get restoreInterested => 'Pulihkan';

  @override
  String get deleteSelected => 'Hapus';

  @override
  String get autoPlayNext => 'Putar Berikutnya Otomatis';

  @override
  String get autoPlayNextHint => 'Otomatis lanjut saat video berakhir';

  @override
  String get cleanupToTrash => 'Pindah ke Sampah';

  @override
  String get tagFilterLabel => 'Tag';

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonConfirm => 'Konfirmasi';

  @override
  String get commonSave => 'Simpan';

  @override
  String get commonCopy => 'Salin';

  @override
  String get commonClose => 'Tutup';

  @override
  String get commonDelete => 'Hapus';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonAdd => 'Tambah';

  @override
  String get commonRetry => 'Coba Lagi';

  @override
  String get commonDone => 'Selesai';

  @override
  String get commonReset => 'Reset';

  @override
  String get commonClear => 'Bersihkan';

  @override
  String get commonBack => 'Kembali';

  @override
  String get commonGotIt => 'Mengerti';

  @override
  String get commonUnknown => 'Tidak Diketahui';

  @override
  String get commonEnabled => 'Aktif';

  @override
  String get commonDisabled => 'Mati';

  @override
  String get commonLoading => 'Memuat…';

  @override
  String get commonRefresh => 'Segarkan';

  @override
  String get commonSearch => 'Cari';

  @override
  String get commonMore => 'Lainnya';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Ya';

  @override
  String get commonNo => 'Tidak';

  @override
  String get commonNever => 'Tidak Pernah';

  @override
  String commonSeconds(String count) {
    return '$count dtk';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro Seumur Hidup';

  @override
  String get proHeroSubtitle =>
      'Sekali bayar · Offline lintas perangkat · Semua pembaruan termasuk';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Aktif: $tier (ID $id)';
  }

  @override
  String get proPromoBanner =>
      'Promo terbatas: ¥4.9 (normal ¥24.9). Berakhir 3 bulan lagi. Lisensi seumur hidup.';

  @override
  String get proBenefitsTitle => 'Manfaat Pro';

  @override
  String get proBenefitVaultTitle => 'Folder Pribadi Tersembunyi';

  @override
  String get proBenefitVaultSub =>
      'Menulis .nomedia agar folder hanya terlihat di AIxPlayer dan tersembunyi dari galeri sistem';

  @override
  String get proBenefitAiTitle => 'Paket Tag & Pencarian AI';

  @override
  String get proBenefitAiSub =>
      'Tag otomatis dari frame, pencarian bahasa alami, rekomendasi pintar, dan templat taksonomi AI';

  @override
  String get proBenefitThemesTitle => '10 Tema Pilihan & Ikon Kustom';

  @override
  String get proBenefitThemesSub =>
      'Membuka Catppuccin, Tokyo Night, Nord, Rosé Pine, dan ikon favorit kustom';

  @override
  String get proBenefitDownloadsTitle => 'Unduhan Cepat Tanpa Batas';

  @override
  String get proBenefitDownloadsSub =>
      'Menghapus batas 3/hari gratis dengan unduhan multi-thread dan lanjut otomatis';

  @override
  String get proBenefitStatsTitle => 'Statistik Mendalam & Pembersihan Disk';

  @override
  String get proBenefitStatsSub =>
      'Pencari duplikat sidik jari, pembersihan file besar jarang ditonton, dan laporan harian/mingguan/bulanan/tahunan';

  @override
  String get proBenefitPriorityTitle => 'Dukungan Prioritas & Akses Awal';

  @override
  String get proBenefitPrioritySub =>
      'Permintaan fitur populer diprioritaskan, plus akses awal ke versi baru';

  @override
  String get proPromoSectionTitle => 'Harga Promo Peluncuran';

  @override
  String get proPromoSectionSub =>
      'Promo terbatas 3 bulan. Lisensi yang dibeli berlaku selamanya tanpa biaya tambahan.';

  @override
  String get proPromoTag => 'PROMO';

  @override
  String get proPromoPermanentNote =>
      'Lisensi seumur hidup · Kembali ke ¥24.9 setelah 3 bulan';

  @override
  String get proPromoOriginalPrice => 'Normal ¥24.9';

  @override
  String get proHowToBuyTitle => 'Cara Mendapatkan Kunci Lisensi';

  @override
  String get proHowToBuyStepsZh =>
      '1. Salin nomor grup QQ resmi di bawah dan bergabung\n2. Hubungi admin untuk mendapatkan kunci lisensi (AIX-...)\n3. Tempel kembali di aplikasi untuk membuka semua fitur Pro secara offline';

  @override
  String proOfficialQqGroup(String group) {
    return 'Grup QQ Resmi: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'Grup QQ disalin: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'Grup QQ $group disalin. Cari di QQ untuk bergabung dan hubungi admin.';
  }

  @override
  String get proCopyQqBuyBtn => 'Salin Grup QQ untuk Membeli';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Salin atau kunjungi repositori GitHub resmi di bawah\n2. Buka Issue untuk menghubungi pembuat dan meminta kunci lisensi Pro (AIX-...)\n3. Tempel kunci kembali di aplikasi untuk membuka semua fitur Pro secara offline';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'URL GitHub disalin: $url';
  }

  @override
  String get proCopyGithubBtn => 'Salin URL GitHub untuk Hubungi Pembuat';

  @override
  String get proEnterExistingKeyBtn => 'Saya Punya Kunci · Aktifkan Sekarang';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '\"$feature\" adalah fitur Pro. Pemutaran inti, tag manual, pembacaan .nfo lokal, tema dasar, dan 3 unduhan/hari tetap gratis.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Promo seumur hidup terbatas:\n· Harga promo ¥4.9 (normal ¥24.9)\n· Berakhir dalam 3 bulan, lalu kembali ke harga normal';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Dapatkan kunci lisensi:\nGrup QQ: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Hubungi di GitHub untuk mendapatkan kunci lisensi:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Masukkan Kunci';

  @override
  String get proBuyCodeBtn => 'Dapatkan Pro';

  @override
  String get proActivateDialogTitle => 'Aktifkan AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'Tempel kunci lisensi offline yang diawali AIX- untuk membuka semua fitur Pro tanpa internet.';

  @override
  String get proActivateEmptyErr => 'Masukkan kunci lisensi yang diawali AIX-';

  @override
  String get proActivateInvalidErr =>
      'Kunci lisensi tidak valid, kedaluwarsa, atau salah format. Periksa kembali lalu coba lagi.';

  @override
  String proActivatedSnack(String tier, String id) {
    return '$tier diaktifkan (ID $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Belum punya kunci? Promo seumur hidup ¥4.9 (normal ¥24.9, berakhir 3 bulan lagi). Gabung grup QQ resmi $group untuk mendapatkannya.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Belum punya kunci? Hubungi pembuat via GitHub ($url) untuk meminta kunci aktivasi Pro seumur hidup.';
  }

  @override
  String get proActivateBuyRowBtn =>
      'Dapatkan Kunci · Lihat Manfaat & Harga Pro';

  @override
  String get proClearLicenseBtn => 'Hapus Lisensi';

  @override
  String get proActivateNowBtn => 'Aktifkan';

  @override
  String get proTierFounder50 => 'Anggota Pendiri';

  @override
  String get proTierEarly100 => 'Pendiri Early Bird';

  @override
  String get proTierEarly300 => 'Seumur Hidup Early Bird';

  @override
  String get proTierEarly500 => 'Seumur Hidup Akses Awal';

  @override
  String get proTierDefault => 'Pro Seumur Hidup';

  @override
  String get speedQualityLatencyOnly => 'Uji latensi saja';

  @override
  String get speedQualityUltra => 'Ultra (lancar 4K remux)';

  @override
  String get speedQualitySmooth => 'Lancar (nyaman 1080p / 4K)';

  @override
  String get speedQualityGood => 'Baik (lancar 1080p)';

  @override
  String get speedQualitySlow => 'Lambat (bitrate tinggi mungkin tersendat)';

  @override
  String get cacheStrategyInstant => 'Cache Langsung';

  @override
  String get cacheStrategyBalanced => 'Seimbang Pintar';

  @override
  String get cacheStrategyDeepWatch => 'Tonton Dalam (Default)';

  @override
  String get cacheStrategyDisabled => 'Streaming Saja (Tanpa Cache)';

  @override
  String get cacheStrategyInstantDesc =>
      'Menyimpan seluruh video di latar begitu pemutaran dimulai; cocok untuk Wi-Fi cepat';

  @override
  String get cacheStrategyBalancedDesc =>
      'Menyimpan cache setelah ≥ 5 dtk atau ≥ 30% diputar agar tidak boros ruang saat dilewati cepat';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Menyimpan cache setelah ≥ 15 dtk atau ≥ 60% diputar untuk menghemat penyimpanan';

  @override
  String get cacheStrategyDisabledDesc =>
      'Streaming langsung tanpa menyimpan file cache lokal';

  @override
  String get cacheRetention1Day => '1 hari';

  @override
  String get cacheRetention3Days => '3 hari';

  @override
  String get cacheRetention7Days => '7 hari (Default)';

  @override
  String get cacheRetention30Days => '30 hari';

  @override
  String get cacheRetentionForever => 'Selamanya';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (Default)';

  @override
  String get cacheTriggerAuto => 'Cache otomatis';

  @override
  String get cacheTriggerManual => 'Cache manual';

  @override
  String get cachePausedDownload => 'Dijeda';

  @override
  String get cacheCanceledDownload => 'Dibatalkan';

  @override
  String get aiModeStrict => 'Ketat (Hanya yang Ada)';

  @override
  String get aiModePreferExisting => 'Utamakan yang Ada + Sedikit Baru';

  @override
  String get aiModeFree => 'Generasi Bebas';

  @override
  String get aiModeStrictDesc =>
      'Hanya menetapkan tag bawaan dari kategori terpilih; tidak pernah membuat tag baru.';

  @override
  String get aiModePreferExistingDesc =>
      'Mencocokkan tag yang ada terlebih dahulu dan menambah 1–2 tag baru hanya bila perlu.';

  @override
  String get aiModeFreeDesc =>
      'Biarkan AI membuat tag secara bebas dari frame dan judul.';

  @override
  String get portraitAutoClear1s => '1 dtk';

  @override
  String get portraitAutoClear3s => '3 dtk (Default)';

  @override
  String get portraitAutoClear5s => '5 dtk';

  @override
  String get portraitAutoClear10s => '10 dtk';

  @override
  String get portraitAutoClearNever => 'Tidak Pernah';

  @override
  String get favIconHeart => 'Hati Lembut';

  @override
  String get favIconStar => 'Bintang Bulat';

  @override
  String get favIconBookmark => 'Pita Markah';

  @override
  String get favIconDiamond => 'Berlian Cerah';

  @override
  String get favIconSparkle => 'Kilau';

  @override
  String get favIconCustom => 'Ikon Kustom';

  @override
  String get favIconHidden => 'Tersembunyi';

  @override
  String get edgeSpeedTiered => 'Bilah Bertingkat (Disarankan)';

  @override
  String get edgeSpeedCapsule => 'Bilah Kapsul Apple';

  @override
  String get edgeSpeedTieredDesc =>
      'Menampilkan tingkat 2x / 1.5x / 1.25x / 1x / 0.75x dengan jelas agar mudah dikontrol tanpa melihat';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Bilah isi tipis transparan yang minim menghalangi layar; memudar setelah 1 dtk';

  @override
  String get edgeActionVariableSpeed => 'Bilah Multi-Kecepatan';

  @override
  String get edgeActionFixed2xLock => '2x Tetap (Geser Bawah untuk Kunci)';

  @override
  String get edgeActionMenu => 'Buka Menu Putar';

  @override
  String get edgeActionDeleteSlide => 'Hapus Video (Geser untuk Konfirmasi)';

  @override
  String get edgeActionFixed2xLockShort => '2x Tetap';

  @override
  String get edgeActionMenuShort => 'Menu';

  @override
  String get edgeActionDeleteSlideShort => 'Geser Hapus';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Tahan untuk membuka bilah kecepatan 5 tingkat; geser atas/bawah lalu lepas untuk menerapkan';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Tahan untuk 2x, geser ke bawah ke ikon kunci untuk menahan; lepas di tempat untuk kembali';

  @override
  String get edgeActionMenuDesc =>
      'Membuka menu opsi pemutaran dari kedua tepi layar';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Menampilkan gelembung hapus di samping ibu jari; geser masuk lalu lepas untuk menghapus';

  @override
  String get videoFitContain => 'Pas';

  @override
  String get videoFitCover => 'Isi Layar';

  @override
  String get videoFitFill => 'Regangkan';

  @override
  String get libBrowseFolder => 'Folder';

  @override
  String get libBrowseGrid2 => 'Kisi 2 Kolom';

  @override
  String get libBrowseGrid3 => 'Kisi 3 Kolom';

  @override
  String get libBrowseList => 'Daftar';

  @override
  String get feedSourceAll => 'Semua Video';

  @override
  String get feedSourceLocalOnly => 'Lokal Saja';

  @override
  String get feedSourceNetworkOnly => 'Jaringan Saja';

  @override
  String get feedSourceCustom => 'Sumber Kustom';

  @override
  String get feedSourceAllDesc =>
      'Campurkan video dari pustaka lokal dan jaringan';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Hanya video dari perangkat ini dan folder lokal';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'Hanya video dari SMB / WebDAV / NFS / feed jarak jauh';

  @override
  String get feedSourceCustomDesc =>
      'Hanya video dari sumber dan folder terpilih';

  @override
  String get netThumbAlways => 'Selalu Ekstrak';

  @override
  String get netThumbCachedOnly => 'Sesuai Kebutuhan (Disarankan)';

  @override
  String get netThumbDisabled => 'Mati';

  @override
  String get netThumbAlwaysDesc =>
      'Otomatis mengekstrak sampul yang terlihat saat menjelajah dan memutar';

  @override
  String get netThumbCachedOnlyDesc =>
      'Tanpa streaming latar saat menjelajah; menyimpan sampul saat dicache, diunduh, atau diputar 3 dtk';

  @override
  String get netThumbDisabledDesc =>
      'Jangan ekstrak atau simpan sampul video jaringan; tampilkan placeholder saja';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (Default)';

  @override
  String get iosDestAsk => 'Tanya Setiap Kali';

  @override
  String get iosDestAskDesc => 'Pilih lokasi simpan sebelum setiap unduhan';

  @override
  String get iosDestPhotos => 'Foto';

  @override
  String get iosDestPhotosDesc =>
      'Video tersimpan langsung muncul di aplikasi Foto iPhone';

  @override
  String get iosDestFiles => 'File · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Disimpan di folder File aplikasi tanpa menambah ke Foto';

  @override
  String get iosDestPrivate => 'AIxPlayer Saja';

  @override
  String get iosDestPrivateDesc =>
      'Disimpan privat di dalam aplikasi; terhapus jika dicopot';

  @override
  String get iosDestDialogTitle => 'Pilih Tujuan Unduhan';

  @override
  String get iosDestRemember => 'Ingat pilihan saya';

  @override
  String get dupReasonFingerprint => 'Ukuran dan sidik jari awal/akhir identik';

  @override
  String get dupReasonNameSize => 'Nama file dan ukuran identik';

  @override
  String get dupReasonSimilarTitle =>
      'Judul ternormalisasi cocok (mungkin beda kualitas)';

  @override
  String get updateErrRateLimited =>
      'Batas permintaan GitHub tercapai. Silakan coba lagi nanti.';

  @override
  String updateErrHttp(String code) {
    return 'Pemeriksaan gagal (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Tidak dapat membaca versi jarak jauh';

  @override
  String get updateErrTimeout =>
      'Koneksi habis waktu. GitHub mungkin tidak dapat dijangkau.';

  @override
  String get updateErrParse => 'Gagal mengurai info versi';

  @override
  String get updateErrNetwork =>
      'Kesalahan jaringan. GitHub mungkin tidak dapat dijangkau.';

  @override
  String get updateUnknownVersion => 'Versi tidak diketahui';

  @override
  String get updateDlUnsupported =>
      'Pembaruan APK dalam aplikasi tidak didukung di platform ini';

  @override
  String get updateDlUnsupportedWeb =>
      'Pembaruan APK dalam aplikasi tidak didukung di Web';

  @override
  String updateDlFailedHttp(String code) {
    return 'Unduhan gagal (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'File yang diunduh kosong';

  @override
  String get updateDlCanceled => 'Unduhan dibatalkan';

  @override
  String get privacyBiometricReason => 'Autentikasi untuk membuka AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer Terkunci';

  @override
  String get privacyLockSubtitle =>
      'Masukkan PIN atau gunakan biometrik untuk membuka';

  @override
  String get privacyPinHint => 'Masukkan PIN';

  @override
  String get privacyPinWrong => 'PIN salah. Coba lagi.';

  @override
  String get privacyUnlockBtn => 'Buka Kunci';

  @override
  String get privacyBiometricBtn => 'Gunakan Biometrik';

  @override
  String get privacyVaultUnavailableWeb =>
      'Folder tersembunyi tidak didukung di pratinjau Web';

  @override
  String get defaultLocalSourceName => 'Pustaka Perangkat (Default)';

  @override
  String get defaultBrowserDownloadTag => 'Unduhan Peramban';

  @override
  String get folderHideInvalidPath => 'Jalur folder tidak valid';

  @override
  String get folderHideWebUnsupported =>
      'Tidak dapat mengubah visibilitas galeri di pratinjau Web';

  @override
  String get folderHideSimulated =>
      'Ditandai tersembunyi (simulasi di platform non-seluler)';

  @override
  String get folderUnhideDone => 'Ditampilkan kembali';

  @override
  String get folderHideCleared => 'Status tersembunyi dibersihkan';

  @override
  String get folderHideNoNativeResult => 'Tidak ada hasil dari bridge native';

  @override
  String get folderHideIosHint =>
      'iOS tidak mendukung menyembunyikan Foto dengan .nomedia. Aktifkan Kunci Aplikasi (Face ID) di Setelan sebagai gantinya.';

  @override
  String get folderHideRecorded => 'Folder tersembunyi dicatat';

  @override
  String get folderUnhideRecorded => 'Catatan folder tersembunyi dihapus';

  @override
  String get folderHideFailed => 'Tidak dapat memperbarui visibilitas folder';

  @override
  String llmTestConnected(String code) {
    return 'Terhubung (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Status tak terduga: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Koneksi gagal: $error';
  }

  @override
  String get errNetworkOpenStream =>
      'Tidak dapat membuka aliran video jaringan';

  @override
  String get errNetworkEmptyStream => 'Aliran video kosong';

  @override
  String errSmbConnectFailed(String detail) {
    return 'Koneksi SMB gagal: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'Autentikasi SMB gagal. Periksa nama pengguna dan kata sandi.';

  @override
  String get errSmbShareNotFound => 'Share SMB tidak ditemukan';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'Koneksi WebDAV gagal: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'Autentikasi WebDAV gagal. Periksa kredensial atau token.';

  @override
  String get errWebdavNotFound => 'Jalur WebDAV tidak ditemukan (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'Koneksi NFS gagal: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'Mount NFS gagal. Periksa jalur ekspor dan izin.';

  @override
  String get errSourceTimeout =>
      'Koneksi habis waktu. Periksa jaringan atau alamat server.';

  @override
  String errGenericFailed(String detail) {
    return 'Operasi gagal: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing Search';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Markah dihapus';

  @override
  String get brwBookmarkAdded => 'Ditambahkan ke markah';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Ditambahkan ke \"$folder\"';
  }

  @override
  String get brwSniffedTag => 'Terdeteksi';

  @override
  String get brwSniffedSourceName => 'Video Web Terdeteksi';

  @override
  String get brwSavedToNetworkLib => 'Disimpan ke Pustaka → Jaringan';

  @override
  String get brwDailyLimitTitle => 'Batas Unduhan Harian Tercapai';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'Paket gratis mengizinkan $limit unduhan/hari (terpakai $usedToday/$limit hari ini), direset pukul 00:00. Putar online dan simpan ke Pustaka Jaringan tanpa batas. Upgrade ke Pro untuk unduhan tanpa batas.';
  }

  @override
  String get brwViewProBenefits => 'Lihat Manfaat Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Mengunduh ke $target…';
  }

  @override
  String get brwViewProgress => 'Lihat Progres';

  @override
  String brwDownloadedTo(String target) {
    return 'Diunduh ke $target';
  }

  @override
  String get brwPlayNow => 'Putar';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Unduhan terganggu (lanjutkan di Tugas): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Ekspor Markah Chrome';

  @override
  String get brwBookmarksExported => 'Markah diekspor (kompatibel Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml =>
      'HTML markah Chrome disalin ke papan klip';

  @override
  String get brwImportBookmarksDialogTitle => 'Impor HTML Markah Chrome / Edge';

  @override
  String get brwImportNoValidBookmarks =>
      'Tidak ada markah valid di dalam file';

  @override
  String brwBookmarksImportedCount(String count) {
    return 'Mengimpor $count markah baru';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Markah ($count)';
  }

  @override
  String get brwImportBtn => 'Impor';

  @override
  String get brwExportChromeBtn => 'Ekspor';

  @override
  String brwAllCount(String count) {
    return 'Semua ($count)';
  }

  @override
  String get brwUngrouped => 'Tanpa Grup';

  @override
  String get brwBookmarksEmpty =>
      'Belum ada markah. Ketuk bintang di bilah alamat untuk menyimpan halaman.';

  @override
  String get brwBookmarkFolderEmpty => 'Tidak ada markah di folder ini';

  @override
  String get brwMoveFolderTooltip => 'Pindah ke Folder';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Riwayat ($count)';
  }

  @override
  String get brwClearAll => 'Hapus Semua';

  @override
  String get brwHistoryEmpty => 'Belum ada riwayat penjelajahan';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Kesalahan Eruda: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Buka halaman web sebelum menjalankan skrip';

  @override
  String brwScriptRanOnPage(String name) {
    return 'Menjalankan \"$name\" di halaman saat ini';
  }

  @override
  String get brwHome => 'Beranda';

  @override
  String get brwHomeSearchHint => 'Cari atau masukkan URL';

  @override
  String get brwGoTooltip => 'Buka';

  @override
  String get brwFrequentSites => 'Akses Cepat';

  @override
  String get brwMyBookmarks => 'Markah Saya';

  @override
  String get brwManageExport => 'Kelola / Ekspor';

  @override
  String get brwNavBack => 'Kembali';

  @override
  String get brwNavForward => 'Maju';

  @override
  String get brwStopLoading => 'Hentikan';

  @override
  String get brwMenuTooltip => 'Menu Peramban';

  @override
  String get brwMenuBookmarks => 'Markah';

  @override
  String get brwMenuHistory => 'Riwayat';

  @override
  String get brwMenuDownloads => 'Unduhan';

  @override
  String get brwMenuUserscripts => 'Skrip Pengguna';

  @override
  String get brwAdblockOn => 'Blokir Iklan: Aktif';

  @override
  String get brwAdblockOff => 'Blokir Iklan: Mati';

  @override
  String get brwAddBookmark => 'Tambah Markah';

  @override
  String get brwReloadPage => 'Muat Ulang';

  @override
  String get brwBackToHome => 'Beranda';

  @override
  String get brwAddressBarHint => 'Masukkan URL atau kata kunci pencarian';

  @override
  String get brwUnbookmarkTooltip => 'Hapus Markah';

  @override
  String get brwBookmarkTooltip => 'Simpan Markah';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Mengunduh ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Mengunduh ($count): $title · $size';
  }

  @override
  String get brwView => 'Lihat';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Gagal memuat: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Ke Beranda';

  @override
  String brwFoundVideosCount(String count) {
    return '$count video ditemukan';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return 'Terdeteksi $count video';
  }

  @override
  String get brwProbingDurationSize => 'Mendeteksi durasi & ukuran…';

  @override
  String get brwNoSniffedVideos => 'Belum ada video yang dapat diunduh';

  @override
  String get brwRenameFileTooltip => 'Ganti Nama File';

  @override
  String get brwProbing => 'Mendeteksi…';

  @override
  String brwVariantHighest(String label) {
    return '$label (Terbaik)';
  }

  @override
  String get brwPlay => 'Putar';

  @override
  String get brwDownload => 'Unduh';

  @override
  String get brwCustomFileNameTitle => 'Nama File Kustom';

  @override
  String get brwDownloadFileNameLabel => 'Nama file (tanpa ekstensi)';

  @override
  String get brwSelectedFileEmpty => 'File yang dipilih kosong';

  @override
  String brwScriptImported(String name) {
    return 'Skrip diimpor: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Impor gagal: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Skrip Pengguna ($count)';
  }

  @override
  String get brwErudaTitle => 'Debugger Web (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Dimuat dari CDN saat perlu (tanpa menambah ukuran aplikasi)';

  @override
  String get brwRun => 'Jalankan';

  @override
  String get brwPasteUserscriptLabel =>
      'Tempel skrip JS (mendukung // ==UserScript==)';

  @override
  String get brwImportFile => 'Impor File';

  @override
  String get brwAddScript => 'Tambah Skrip';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Log Konsol ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Belum ada log (keluaran konsol dan error skrip muncul di sini)';

  @override
  String get brwEditScriptTitle => 'Edit Skrip';

  @override
  String get brwScriptNameLabel => 'Nama skrip';

  @override
  String get brwScriptMatchesLabel =>
      'Pola kecocokan (pisah koma, mis. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'Kode JS';

  @override
  String get brwNameLabel => 'Nama';

  @override
  String get brwFolderInputLabel => 'Folder (kosongkan untuk tanpa grup)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Pindahkan Folder Markah';

  @override
  String get brwFolderNameInputLabel =>
      'Nama folder (kosongkan untuk tanpa grup)';

  @override
  String get brwOpenWindowTitle => 'Buka Jendela';

  @override
  String get brwCloseWindowTooltip => 'Tutup Jendela';

  @override
  String get feedModeSequential => 'Berurutan';

  @override
  String get feedModeListLoop => 'Ulangi Daftar';

  @override
  String get feedModeSingleLoop => 'Ulangi Satu';

  @override
  String get feedModeShuffleNoRepeat => 'Acak';

  @override
  String get feedModeSmartRecommend => 'Pilihan Pintar';

  @override
  String get feedModeUnwatchedRecommend => 'Belum Ditonton Dulu';

  @override
  String get feedDefaultLocalSourceName => 'Pustaka Perangkat (Default)';

  @override
  String get feedAiNotConfiguredTitle => 'AI Belum Dikonfigurasi';

  @override
  String get feedAiNotConfiguredContent =>
      'AI belum dikonfigurasi. Silakan atur di Setelan terlebih dahulu.';

  @override
  String get feedAiGoToSettingsBtn => 'Buka Setelan';

  @override
  String get feedIntroTitle => 'Tips Cepat';

  @override
  String get feedIntroContent =>
      '· Tekan lama di mana saja untuk memilih Sumber Beranda (hingga folder lokal atau NAS), kecepatan, detail video, kecerahan, dan penguat volume 200%.\n· Tahan untuk mempercepat dan geser ke ikon kunci di bawah untuk mengunci/membuka kecepatan.';

  @override
  String get feedIntroDontShowAgain => 'Jangan Tampilkan Lagi';

  @override
  String get feedIntroConfirm => 'OK';

  @override
  String get feedLocalCacheDeleted => 'Cache lokal dihapus';

  @override
  String get feedLocalCacheStarted => 'Menyimpan cache lokal di latar';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'Sudah tersimpan permanen di perangkat';

  @override
  String get feedPromotingCacheToDownload =>
      'Menyimpan cache sebagai unduhan permanen…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Disimpan ke $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Gagal menyimpan. Silakan coba lagi.';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Mengunduh permanen ke $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Dilanjutkan dari $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'Pilihan Pintar AI';

  @override
  String get feedProSmartRecommendDesc =>
      'Pilihan Pintar AI adalah fitur Pro. Berurutan, Ulangi Daftar, Ulangi Satu, dan Acak tetap gratis.';

  @override
  String get feedProAiEnrichTitle => 'Penandaan Visual AI';

  @override
  String get feedProAiEnrichDesc =>
      'Penandaan frame AI multimodal adalah fitur Pro. Tag manual dan pembacaan .nfo lokal tetap gratis.';

  @override
  String get feedCastSystemHint =>
      'Buka Layar Nirkabel / Pencerminan Layar di setelan sistem untuk mentransmisikan';

  @override
  String get feedAiEnriching => 'Menganalisis & membuat tag…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source selesai: $count tag dibuat';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Analisis gagal: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Hapus Permanen?';

  @override
  String feedDeletePermanentContent(String title) {
    return 'Hapus permanen \"$title\"? Penghapusan SMB jarak jauh melewati Sampah dan tidak bisa dibatalkan.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Hapus Selamanya';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'File hilang; catatan dibersihkan: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Gagal menghapus: file hilang atau izin ditolak';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Dihapus permanen: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Gagal menghapus: $error';
  }

  @override
  String get feedTrashCanceled => 'Dibatalkan. Video tidak dipindahkan.';

  @override
  String feedTrashFailed(String error) {
    return 'Gagal memindahkan ke Sampah: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Dipindahkan ke Sampah: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Gagal mengurungkan: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Dihapus dari Favorit';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Jaringan lambat (~$speed). Tekan lama untuk cache.';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Jaringan lambat. Coba koneksi lebih cepat atau tekan lama untuk cache.';

  @override
  String get feedVideoLoadFailed => 'Gagal memuat video';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Gagal memuat video: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Tidak dapat memutar video jaringan. Periksa koneksi atau status server.';

  @override
  String get feedReloadVideo => 'Muat Ulang';

  @override
  String get feedUnlockScreenTooltip => 'Buka Kunci Layar';

  @override
  String get feedLockScreenTooltip => 'Kunci Layar';

  @override
  String get feedSpeedLabel => 'Kecepatan';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'Pilihan AI · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Tidak ada video yang dapat diputar';

  @override
  String get feedSourceSummaryAll => 'Semua video (Lokal + Jaringan)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Kustom (belum dipilih)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Kustom ($sources sumber · $folders folder)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Kustom ($count sumber)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Kustom: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Kustom: $names +$count lagi';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Root)';

  @override
  String get feedSourceSheetTitle => 'Sumber Beranda';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Sumber & Folder ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Bersihkan';

  @override
  String get feedSourceNoConfigured =>
      'Belum ada sumber. Buka Pustaka untuk memindai video perangkat atau menambah sumber jaringan.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · Semua folder';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count folder dipilih';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Ciutkan folder';

  @override
  String get feedSourceExpandFoldersTooltip => 'Pilih folder dari daftar';

  @override
  String get feedSourceCollapseAll => 'Ciutkan Semua';

  @override
  String get feedSourceExpandAll => 'Bentangkan Semua';

  @override
  String get feedSourceRestoreAllFolders => 'Pulihkan Semua Folder';

  @override
  String get feedOptFavoriteTapToCancel => 'Ketuk untuk menghapus';

  @override
  String get feedOptNotFavorited => 'Belum disimpan';

  @override
  String get feedOptAiEnrichTitle => 'Analisis AI / Ambil Tag';

  @override
  String get feedOptCachedDeleteTitle => 'Tercache Lokal · Hapus Cache';

  @override
  String get feedOptCacheToLocalTitle => 'Cache Lokal';

  @override
  String get feedOptCachedBadge => 'Tercache';

  @override
  String get feedOptTempCleanableBadge => 'Sementara';

  @override
  String get feedOptDownloadedTitle => 'Tersimpan di Galeri';

  @override
  String get feedOptDownloadingTitle => 'Menyimpan ke Galeri…';

  @override
  String get feedOptPromoteCacheTitle => 'Simpan Cache Permanen';

  @override
  String get feedOptDownloadPermanentTitle => 'Unduh ke Galeri (Permanen)';

  @override
  String get feedOptDownloadedBadge => 'Tersimpan';

  @override
  String get feedOptDownloadingBadge => 'Mengunduh';

  @override
  String get feedOptQuickPromoteBadge => 'Instan';

  @override
  String get feedOptExemptCleanBadge => 'Dilindungi';

  @override
  String get feedOptVideoDetailsTitle => 'Detail Video';

  @override
  String get feedOptVideoDetailsTrailing => 'Codec / Resolusi / Bitrate';

  @override
  String get feedOptBrightnessTitle => 'Kecerahan';

  @override
  String get feedOptResetDefault => 'Reset';

  @override
  String get feedOptVolumeTitle => 'Volume';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (Penguat)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'penguat $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'Rasio Aspek';

  @override
  String get feedOptVideoZoomTitle => 'Zoom Layar';

  @override
  String get feedOptPlaybackOrderTitle => 'Urutan Putar';

  @override
  String get feedOptCastTitle => 'Transmisi';

  @override
  String get feedOptCastTrailing => 'Layar Nirkabel';

  @override
  String get feedOptAudioOnlyTitle => 'Mode Audio';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Aktif (ketuk untuk matikan)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Audio latar belakang';

  @override
  String get feedOptClearScreenTitle => 'Tampilan Bersih';

  @override
  String get feedOptRotateScreenTitle => 'Putar Layar';

  @override
  String get feedOptClearScreenOffTrailing => 'Sembunyikan tombol & teks';

  @override
  String get feedDetailsSourceLocal => 'Pustaka Lokal';

  @override
  String get feedDetailsSourceSmb => 'Share SMB';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'Share NFS';

  @override
  String get feedDetailsSourceRemoteFeed => 'Feed / Stream Jarak Jauh';

  @override
  String get feedDetailsSourceScript => 'Sumber Ekstensi';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Video $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Audio $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Judul';

  @override
  String get feedDetailsFieldContainer => 'Kontainer';

  @override
  String get feedDetailsFieldVideoCodec => 'Codec Video';

  @override
  String get feedDetailsFieldAudioCodec => 'Codec Audio';

  @override
  String get feedDetailsFieldResolution => 'Resolusi';

  @override
  String get feedDetailsFieldFps => 'Frame Rate';

  @override
  String get feedDetailsFieldBitrate => 'Bitrate';

  @override
  String get feedDetailsFieldDuration => 'Durasi';

  @override
  String get feedDetailsFieldSize => 'Ukuran File';

  @override
  String get feedDetailsFieldSource => 'Sumber';

  @override
  String get feedDetailsFieldPath => 'Jalur / URL';

  @override
  String get feedSpeedPickerTitle => 'Kecepatan Putar';

  @override
  String get feedSpeedNormal1x => '1.0x Normal';

  @override
  String get feedZoomRestoredToast => 'Zoom direset';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Zoom $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Kecepatan direset ke 1x';

  @override
  String get feedSpeedLocked2xToast => 'Dikunci di 2x';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Kecepatan diatur ke $speed';
  }

  @override
  String get feedZoomResetButton => 'Reset';

  @override
  String get feedDeleteReleaseConfirm => 'Lepas untuk Hapus';

  @override
  String get feedDeleteSlideInHint => 'Geser untuk Hapus';

  @override
  String get feedSpeedReleaseRestore1x => 'Lepas untuk 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Lepas untuk kunci 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'Geser bawah untuk kunci 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Geser untuk pilih · Lepas untuk $speed';
  }

  @override
  String get setFavIconTitle => 'Ikon Favorit';

  @override
  String get setFavIconBuiltinSection => 'Ikon Bawaan';

  @override
  String get setFavIconCustomSection => 'Ikon Kustom';

  @override
  String get setFavIconCustomFeatureName => 'Ikon Favorit Kustom';

  @override
  String get setFavIconCustomProDesc =>
      'Mengimpor gambar kustom sebagai ikon favorit adalah fitur Pro. Ikon bawaan tetap gratis.';

  @override
  String get setFavIconWebUnsupported =>
      'Impor gambar tidak didukung di pratinjau Web';

  @override
  String get setFavIconPickerTitle => 'Pilih Ikon Favorit Kustom';

  @override
  String get setFavIconImportedSnack => 'Ikon favorit kustom diterapkan';

  @override
  String get setFavIconImportRowTitle => 'Impor dari Foto (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Ikon kustom aktif · Ketuk untuk mengganti';

  @override
  String get setFavIconImportEmptySub => 'Disarankan PNG transparan';

  @override
  String get setFavIconClearRestore => 'Hapus Ikon Kustom';

  @override
  String get setFavIconDisplayModeSection => 'Mode Tampilan';

  @override
  String get setFavIconHiddenSub =>
      'Menyembunyikan tombol di pemutar; status tetap ada di menu tekan lama dan notifikasi ketuk ganda';

  @override
  String get setGestureTitle => 'Gestur';

  @override
  String get setGesturePortraitSection => 'Beranda Potret';

  @override
  String get setGestureLandscapeSection => 'Layar Penuh Lanskap';

  @override
  String get setGestureVerticalSection => 'Geser Vertikal (1/4 Kiri / Kanan)';

  @override
  String get setGestureLeftBrightnessTitle => 'Geser Kiri untuk Kecerahan';

  @override
  String get setGestureLeftBrightnessSub =>
      'Geser atas/bawah di seperempat kiri (5%–100%)';

  @override
  String get setGestureRightVolumeTitle => 'Geser Kanan untuk Volume';

  @override
  String get setGestureRightVolumeSub =>
      'Geser atas/bawah di seperempat kanan (0%–200%)';

  @override
  String get setGestureEdgeSection =>
      'Tekan Lama Tepi (Klasik · 1/4 Kiri / Kanan)';

  @override
  String get setGestureLeftEdgeTitle => 'Tahan Tepi Kiri';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Aksi Tahan Tepi Kiri';

  @override
  String get setGestureRightEdgeTitle => 'Tahan Tepi Kanan';

  @override
  String get setGestureRightEdgeSheetTitle => 'Aksi Tahan Tepi Kanan';

  @override
  String get setGestureQuickBothVariable => 'Keduanya Multi-Kecepatan';

  @override
  String get setGestureQuickBothFixed2x => 'Keduanya 2x Tetap';

  @override
  String get setGestureSpeedBarSection => 'Gaya Bilah Kecepatan Tepi';

  @override
  String get setGestureClassicTitle => 'Geser Klasik';

  @override
  String get setGestureClassicSub =>
      'Ketuk: jeda/putar · Ketuk ganda: favorit · Tahan: menu';

  @override
  String get setGestureDouyinTitle => 'Mode Video Pendek';

  @override
  String get setGestureDouyinSub =>
      'Ketuk: tombol UI · Ketuk ganda: jeda/putar · Tahan: kecepatan';

  @override
  String get setVideoFitTitle => 'Rasio Aspek & Skala';

  @override
  String get setVideoFitLandscapeSection =>
      'Layar Penuh Lanskap (Disarankan: Isi)';

  @override
  String get setVideoFitPortraitSection => 'Beranda Potret (Disarankan: Pas)';

  @override
  String get setVideoFitContainTitle => 'Pas (Rasio Asli)';

  @override
  String get setVideoFitContainSub =>
      'Menampilkan seluruh frame; mungkin ada bilah hitam';

  @override
  String get setVideoFitCoverTitle => 'Isi Layar (Potong)';

  @override
  String get setVideoFitCoverSub =>
      'Skala proporsional menghilangkan bilah hitam dengan sedikit potongan tepi';

  @override
  String get setVideoFitFillTitle => 'Regangkan (Pas Layar)';

  @override
  String get setVideoFitFillSub =>
      'Mengisi layar tanpa memotong; rasio mungkin sedikit berubah';

  @override
  String get setNetFeedTitle => 'Setelan Feed & WebDAV';

  @override
  String get setNetFeedSavedSnack => 'Setelan Feed & WebDAV disimpan';

  @override
  String get setNetFeedIntro =>
      'Atur header default global dan interval penyegaran untuk feed M3U/JSON. Setiap sumber dapat menimpanya.';

  @override
  String get setNetFeedUaLabel => 'User-Agent Default (opsional)';

  @override
  String get setNetFeedRefererLabel => 'Referer Default (opsional)';

  @override
  String get setNetFeedRefreshTitle => 'Interval Segar Otomatis';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Periksa pembaruan setiap $hours jam';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours j';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days hr';
  }

  @override
  String get setNetCacheTitle => 'Cache Jaringan';

  @override
  String get setNetCacheThumbClearedSnack => 'Cache gambar mini dibersihkan';

  @override
  String get setNetCacheClearedSnack => 'Cache video jaringan dibersihkan';

  @override
  String get setNetCacheStrategySheetTitle => 'Kebijakan Pemicu Cache';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'Ekstraksi Sampul Jaringan';

  @override
  String get setNetCacheRetentionSheetTitle => 'Masa Simpan Cache';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Batas Cache Gambar Mini';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Subfolder pratinjau diperbarui. Pindai ulang pustaka jaringan untuk menerapkan.';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Batas Ukuran Cache';

  @override
  String get setNetCacheIosLocTitle => 'Lokasi Unduhan iOS';

  @override
  String get setNetCacheStorageSection => 'Penyimpanan & Pembersihan';

  @override
  String get setNetCacheUsageTitle => 'Cache Video Jaringan';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return 'Dipakai $size ($count video) · Batas $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Tugas Cache & Progres';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count aktif';
  }

  @override
  String get setNetCacheTasksViewList => 'Lihat Daftar';

  @override
  String get setNetCachePolicySection => 'Cache Otomatis & Retensi';

  @override
  String get setNetCacheStrategyTitle => 'Pemicu Cache';

  @override
  String get setNetCacheRetentionTitle => 'Masa Simpan';

  @override
  String get setNetCacheMaxSizeTitle => 'Batas Cache';

  @override
  String get setNetCacheThumbPolicyTitle => 'Ekstraksi Sampul Jaringan';

  @override
  String get setNetCacheSidecarTitle => 'Utamakan Gambar Pratinjau NAS';

  @override
  String get setNetCacheSidecarSub =>
      'Mencocokkan gambar bernama sama di folder yang sama atau subfolder pratinjau sebelum mengekstrak';

  @override
  String get setNetCacheRemoteFolderTitle => 'Nama Subfolder Pratinjau';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'Dipakai $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Nama folder dipisah koma. Gambar JPG/PNG/WebP yang cocok diutamakan.';

  @override
  String get setNetCacheRestoreDefault => 'Reset Default';

  @override
  String get setPlaybackTitle => 'Pemutaran & Tampilan';

  @override
  String get setPlaybackImmersiveSection => 'Layar Penuh Imersif';

  @override
  String get setPlaybackImmersiveTitle => 'Sembunyikan Bilah Status di Video';

  @override
  String get setPlaybackImmersiveSub =>
      'Menyembunyikan jam dan baterai saat menonton; geser dari tepi atas untuk melihat';

  @override
  String get setPlaybackAutoClearSection =>
      'Sembunyikan UI Otomatis (Mode Klasik)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Menyembunyikan kontrol dan tab bawah saat tidak aktif di mode Klasik. Ketuk untuk menampilkan lagi.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Tunda Kustom';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Tunda sembunyi otomatis';

  @override
  String get setPlaybackAutoClearDelayHint => 'mis. 3';

  @override
  String get setPlaybackSecondsSuffix => 'dtk';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'Rentang: 1–600 detik (default 3 dtk)';

  @override
  String get setPlaybackHideBottomBarTitle =>
      'Sembunyikan Tab Bawah di Beranda';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Menyembunyikan 4 tab di Beranda agar pergantian video tetap stabil';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Tampilkan Tab Bawah Saat';

  @override
  String get setPlaybackWakeBackOnly => 'Tombol Kembali Saja';

  @override
  String get setPlaybackWakeTapOrBack => 'Ketuk atau Tombol Kembali';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Ketuk jeda/putar tetap menyembunyikan tab; tekan Kembali untuk menampilkan 4 tab.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Mengetuk untuk kontrol atau menekan Kembali akan menampilkan 4 tab.';

  @override
  String get setPlaybackAutoResumeSection => 'Lanjutkan Putar Otomatis';

  @override
  String get setPlaybackAutoResumeTitle => 'Lanjutkan Posisi Terakhir';

  @override
  String get setPlaybackAutoResumeSub =>
      'Otomatis melompat ke bagian terakhir ditonton';

  @override
  String get setPlaybackResumeMinLabel => 'Durasi video minimum';

  @override
  String get setPlaybackMinutesSuffix => 'mnt';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = tanpa batas (default ≥ 3 mnt untuk melewati klip pendek)';

  @override
  String get setPlaybackResumeToastTitle => 'Tampilkan Notifikasi Lanjut';

  @override
  String get setPlaybackResumeToastSub =>
      'Menampilkan petunjuk singkat \"Dilanjutkan dari XX:XX\" di kanan bawah';

  @override
  String get setPlaybackResumeSafeRule =>
      'Aturan aman: hanya dilanjutkan jika ≥ 10 dtk diputar dan sisa ≥ 15 dtk (< 95%).';

  @override
  String get setPlaybackInfoSection => 'Info di Layar';

  @override
  String get setPlaybackResBadgeTitle => 'Lencana Resolusi';

  @override
  String get setPlaybackResBadgeSub =>
      'Menampilkan resolusi (mis. 1920 x 1080) di atas selama 3 dtk saat video dimulai';

  @override
  String get setPlaybackZoomResetTitle => 'Tombol Reset Zoom';

  @override
  String get setPlaybackZoomResetSub =>
      'Menampilkan tombol Reset saat diperbesar; ketuk dua jari juga mereset';

  @override
  String get setPlaybackVisualSection => 'Tampilan & Ikon';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Potret $portrait · Lanskap $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'Tautan unduhan disalin. Buka di peramban Anda.';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Versi Baru $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Saat ini: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Rilis baru tersedia. Pasang menimpa aplikasi saat ini untuk mempertahankan pustaka, tag, dan markah.';

  @override
  String get setUpdateIgnoreBtn => 'Abaikan';

  @override
  String get setUpdateLaterBtn => 'Nanti';

  @override
  String get setUpdateNowBtn => 'Perbarui';

  @override
  String get setUpdateCheckFailedTitle => 'Gagal Memeriksa Pembaruan';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nCoba lagi nanti, atau unduh dari GitHub Releases / halaman cermin, atau file grup QQ.';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'Cermin';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'Tidak dapat membuka pemasang sistem. Silakan unduh dan pasang melalui peramban.';

  @override
  String get setUpdateDownloadingPct => 'Mengunduh…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Mengunduh $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Perlu Izin Pemasangan';

  @override
  String get setUpdateDlFailedTitle => 'Gagal Mengunduh Pembaruan';

  @override
  String get setUpdateNeedsPermBody =>
      'APK selesai diunduh.\n\nIzinkan AIxPlayer memasang aplikasi tidak dikenal di setelan sistem, lalu ketuk Coba Pasang Lagi.';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nAnda juga dapat membuka halaman unduhan di peramban.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Kesalahan jaringan';

  @override
  String get setUpdateRetryInstallBtn => 'Coba Pasang Lagi';

  @override
  String get setStatsTitle => 'Statistik & Wawasan Tontonan';

  @override
  String get setStatsPeriodDay => 'Hari';

  @override
  String get setStatsPeriodWeek => 'Minggu';

  @override
  String get setStatsPeriodMonth => 'Bulan';

  @override
  String get setStatsPeriodYear => 'Tahun';

  @override
  String get setStatsPeriodCustom => 'Kustom';

  @override
  String get setStatsWindowAll => 'Sepanjang Waktu';

  @override
  String setStatsWindowYear(String year) {
    return '$year';
  }

  @override
  String get setStatsWindowCustom => 'Rentang Kustom';

  @override
  String get setStatsAdvFilterTitle => 'Filter Tanggal Lanjutan';

  @override
  String get setStatsQuickRanges => 'Rentang Cepat';

  @override
  String get setStatsYesterday => 'Kemarin';

  @override
  String get setStatsLast7Days => '7 Hari Terakhir';

  @override
  String get setStatsLast30Days => '30 Hari Terakhir';

  @override
  String get setStatsLastMonth => 'Bulan Lalu';

  @override
  String get setStatsLastYear => 'Tahun Lalu';

  @override
  String get setStatsDatePickerHelp => 'Pilih rentang tanggal mana saja';

  @override
  String get setStatsCustomRangeBtn => 'Rentang Tanggal Kustom';

  @override
  String get setStatsDurZeroMin => '0 mnt';

  @override
  String setStatsDurMin(String mins) {
    return '$mins mnt';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours jam';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours jam $mins mnt';
  }

  @override
  String get setStatsAdvFilterTooltip =>
      'Filter lanjutan (rentang tanggal kustom)';

  @override
  String get setStatsPeriodHint =>
      'Dikelompokkan berdasarkan tanggal tonton terakhir · Ketuk tanggal untuk filter kustom';

  @override
  String get setStatsHeroAllLabel => 'Perkiraan Total Waktu Tonton';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Waktu Tonton ($period)';
  }

  @override
  String get setStatsMetricPlays => 'Putaran';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Rata-rata Selesai';

  @override
  String get setStatsMetricFavRatio => 'Favorit';

  @override
  String get setStatsRankTitle => 'Video Teratas (Ketuk untuk Putar)';

  @override
  String get setStatsRankRewatched => 'Paling Diulang';

  @override
  String get setStatsRankLongest => 'Tonton Terlama';

  @override
  String get setStatsRankRecent => 'Baru Ditonton';

  @override
  String get setStatsRankEmptyAll =>
      'Belum ada riwayat tonton. Tonton beberapa video untuk melihat statistik.';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'Tidak ada riwayat tonton dalam $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'Video Teratas';

  @override
  String get setStatsLibraryTitle => 'Rincian Pustaka';

  @override
  String get setStatsNetworkLibLabel => 'Jaringan (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count video · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Kategori Teratas';

  @override
  String get setStatsCatRankSub =>
      'Dibobot berdasarkan jumlah putar, penyelesaian, dan favorit';

  @override
  String get setStatsCatRankEmpty => 'Data tonton dan kategori belum cukup';

  @override
  String setStatsCatMatchPct(String pct) {
    return 'cocok $pct%';
  }

  @override
  String get setStatsTagRankTitle => '8 Tag Teratas';

  @override
  String get setStatsTagRankEmpty => 'Belum ada riwayat tonton bertag';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Tanpa Grup';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '$plays putar · $watch · $completion% selesai · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'Gagal menyimpan PIN. Periksa izin penyimpanan aman.';

  @override
  String get setPinSavedSnack => 'PIN dienkripsi dan Kunci Aplikasi diaktifkan';

  @override
  String get setLlmTestingStatus => 'Menguji koneksi…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'Sudah versi terbaru ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'Kesalahan jaringan. Silakan coba lagi nanti.';

  @override
  String get setLangSectionTop20 => 'Bahasa Populer (20 Utama · Pilihan)';

  @override
  String get setLangSectionExtended => 'Bahasa Lainnya (Tambahan)';

  @override
  String get setGestureShortClassic => 'Klasik';

  @override
  String get setGestureShortDouyin => 'Video Pendek';

  @override
  String get setStartupTabTitle => 'Tab Awal';

  @override
  String setStartupTabSub(String tab) {
    return 'Tab default saat dibuka: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Semua video (Lokal + Jaringan)';

  @override
  String get setFeedSourceCustomEmpty => 'Kustom (belum dipilih)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Kustom ($sources sumber · $folders folder)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Kustom ($sources sumber)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Kustom: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Kustom: $names +$count lagi';
  }

  @override
  String get setAiHelpTitle => 'Protokol & Model yang Didukung';

  @override
  String get setAiHelpS1Title => '1. Protokol API';

  @override
  String get setAiHelpS1Body =>
      'Menggunakan Chat Completions kompatibel OpenAI:\n• Uji: GET <Base URL>/models\n• Analisis / Cari / Pilihan: POST <Base URL>/chat/completions\n• Autentikasi: Authorization: Bearer <API Key> (opsional untuk server lokal)';

  @override
  String get setAiHelpS2Title => '2. Persyaratan Model (Penting)';

  @override
  String get setAiHelpS2Body =>
      'Analisis frame mengirim image_url (data:image/jpeg;base64,...), jadi diperlukan model visi/multimodal. Model teks saja hanya berfungsi untuk pencarian semantik dan rekomendasi.';

  @override
  String get setAiHelpS3Title => '3. Contoh Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (lokal/LAN): http://192.168.1.100:11434/v1\n  Model visi: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (kompatibel Gemini):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• API kompatibel lain (vLLM, OpenAI, OpenRouter, dll.): masukkan Base URL berakhiran /v1, API key, dan ID model visi.';

  @override
  String get setAiHelpS4Title => '4. Privasi';

  @override
  String get setAiHelpS4Body =>
      'Frame dan metadata hanya dikirim saat Anda memicu analisis AI, pencarian, atau rekomendasi. Endpoint LAN tidak pernah mengirim data ke internet publik.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'Tema $name';
  }

  @override
  String get setThemeLockedProDesc =>
      'Paket gratis mencakup 3 tema (iOS Gelap, iOS Terang, Cyan Aurora). 7 tema pilihan lainnya dibuka dengan Pro.';

  @override
  String get setSectionAdvanced => 'Lanjutan';

  @override
  String get setAutoPlayEnterFeedTitle => 'Putar Otomatis Saat Masuk Beranda';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Jika mati, Beranda tetap dijeda saat dibuka agar suara tidak langsung terdengar';

  @override
  String get setFeedSourceTitle => 'Sumber Beranda';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Potret $portrait · Lanskap $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Imersif · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Sembunyikan $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Lanjut ≥$min mnt';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Lanjut semua';

  @override
  String get setPlaybackResumeOffShort => 'Lanjut mati';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'Dipakai $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Sumber Jaringan & Skrip';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'Header default M3U/JSON · segarkan tiap $hours jam';
  }

  @override
  String get setSectionStats => 'Statistik & Preferensi';

  @override
  String get setStatsEntryTitle => 'Laporan Statistik Tontonan';

  @override
  String get setStatsEntrySub =>
      'Waktu tonton, tingkat selesai, kategori & tag teratas';

  @override
  String get setStatsProFeatureName => 'Laporan Statistik Tontonan';

  @override
  String get setStatsProDesc =>
      'Total waktu tonton, peringkat preferensi, dan analitik pustaka dibuka dengan Pro.';

  @override
  String get setAiHelpEntrySub =>
      'Protokol kompatibel OpenAI, syarat visi & contoh URL';

  @override
  String get setAiModelLabel => 'Nama Model';

  @override
  String get setAiApiKeyLabel => 'API Key (opsional)';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key (opsional · poster & tag)';

  @override
  String get setAiTmdbKeyHint =>
      'Kosongkan untuk mengutamakan .nfo lokal, lalu kembali ke analisis AI';

  @override
  String get setAiStrategyTitle => 'Kebijakan Tag AI';

  @override
  String get setAiCategoryMgrTitle => 'Kategori & Tag';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats kategori · $tags tag AI (dukung buat massal)';
  }

  @override
  String get setSectionCommunityPro => 'Komunitas & Lisensi Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · Aktif';

  @override
  String get setProActivateTileTitle => 'Aktifkan AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (ID $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Masukkan kunci offline (AIX-...) untuk membuka semua fitur Pro';

  @override
  String get setQqGroupTitle => 'Grup QQ AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'Grup: $group (masukan, dukungan & kunci Pro)';
  }

  @override
  String get setVersionLoading => 'Membaca versi…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (Debug)';

  @override
  String get setLicenseFree => 'Gratis';

  @override
  String get setAppVersionTitle => 'Versi Aplikasi';

  @override
  String get setVersionCopiedSnack => 'Info versi dan lingkungan disalin';

  @override
  String get setCheckUpdateTitle => 'Periksa Pembaruan';

  @override
  String get setCheckUpdateChecking => 'Memeriksa rilis terbaru…';

  @override
  String get setCheckUpdateIdle =>
      'Pemeriksaan latar senyap; pemeriksaan manual memberi tahu';

  @override
  String get setPinDialogTitle => 'Atur PIN Privasi';

  @override
  String get setPinDialogLabel => 'Masukkan 4–6 digit';

  @override
  String get setPinDialogMinErr => 'Masukkan minimal 4 digit';

  @override
  String get libSizeFilterLabel => 'Ukuran';

  @override
  String get libSizeUnlimited => 'Semua';

  @override
  String get libSizeFilterTitle => 'Filter berdasarkan Ukuran File';

  @override
  String get libSizeRangeInvalid => 'Rentang tidak valid';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '$matched / $total cocok';
  }

  @override
  String get libSizeQuickRanges => 'Preset';

  @override
  String get libSizeDragToAdjust => 'Seret untuk menyesuaikan';

  @override
  String get libSizeNoLimit => 'Tanpa batas';

  @override
  String get libSizeExactInputHint => 'Nilai tepat (kosong = tanpa batas)';

  @override
  String get libSizeMin => 'Min';

  @override
  String get libSizeMax => 'Maks';

  @override
  String get libSizeMinGreaterThanMax => 'Min tidak boleh melebihi Maks';

  @override
  String get libSizeIncludeUnknown => 'Sertakan ukuran tak dikenal';

  @override
  String get libSizeIncludeUnknownSub =>
      'Pertahankan item dengan ukuran 0 saat memfilter';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Terapkan ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Terapkan (Semua)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | $count putar';
  }

  @override
  String libColdExportCopied(String count) {
    return 'Menyalin $count jalur untuk transcode H.265';
  }

  @override
  String get libColdConfirmMoveTitle => 'Pindah ke Sampah?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '$count video dipilih ($size).\nAnda masih bisa memulihkannya dari Sampah. Lanjutkan?';
  }

  @override
  String get libColdConfirmMoveBtn => 'Pindahkan';

  @override
  String get libColdConfirmEmptyTitle => 'Kosongkan Sampah?';

  @override
  String get libColdConfirmEmptyBody =>
      'Semua video di Sampah akan dihapus permanen. Tindakan ini tidak bisa dibatalkan.';

  @override
  String get libColdEmptyConfirmBtn => 'Kosongkan Selamanya';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '$selected / $total dipilih ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Tidak ada video besar yang jarang ditonton. Penyimpanan terlihat rapi!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · $count putar · $path';
  }

  @override
  String get libDupNoneFound => 'Tidak ada duplikat ditemukan';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '$exact grup persis (hemat $reclaim) · $suspected mirip';
  }

  @override
  String get libDupSelectExtras => 'Pilih Ekstra';

  @override
  String get libDupEmptyState => 'Bagus! Tidak ada video duplikat terdeteksi.';

  @override
  String get libDupExactBadge => 'Persis';

  @override
  String get libDupSuspectedBadge => 'Mirip';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count salinan';
  }

  @override
  String get libDupRecommendedKeep => 'Simpan';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · $count putar · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Pembersihan Penyimpanan';

  @override
  String get libColdEmptyTrashBtn => 'Kosongkan Sampah';

  @override
  String libCleanupTabCold(String count) {
    return 'Besar Jarang ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Duplikat ($count)';
  }

  @override
  String get libColdExportBtn => 'Ekspor Daftar';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'Sampah ($count)';
  }

  @override
  String get libFolderGoUp => 'Naik Satu Level';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos video · $subs folder · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos video · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Aplikasi Saja';

  @override
  String get libFolderActions => 'Aksi Folder';

  @override
  String get libFolderOpen => 'Buka Folder';

  @override
  String get libFolderPlayAll => 'Putar Semua di Folder';

  @override
  String get libFolderUnhideMenu => 'Tampilkan (Tampil di Galeri)';

  @override
  String get libFolderHideMenu => 'Kunci & Sembunyikan (Aplikasi Saja)';

  @override
  String get libAiSearchEx1 => 'Favorit yang baru saya tonton';

  @override
  String get libAiSearchEx2 => 'Fiksi ilmiah atau aksi di atas 10 mnt';

  @override
  String get libAiSearchEx3 => 'Klip NAS lucu untuk makan siang';

  @override
  String get libAiSearchEx4 => 'Video pantai atau perjalanan HD';

  @override
  String libAiSearchFailed(String error) {
    return 'Pencarian AI gagal: $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'Semua video dalam cakupan sudah diindeks';

  @override
  String libAiSearchBackfillDone(String count) {
    return 'Mengindeks $count video';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Pengindeksan terganggu: $error';
  }

  @override
  String get libAiSearchTitle => 'Pencarian Semantik AI';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Putar ($count)';
  }

  @override
  String get libAiSearchHint => 'Jelaskan apa yang ingin Anda tonton…';

  @override
  String get libAiSearchSubmit => 'Cari';

  @override
  String get libAiSearchScopeAll => 'Semua';

  @override
  String get libAiSearchScopeLocal => 'Lokal';

  @override
  String get libAiSearchScopeNetwork => 'Jaringan (NAS)';

  @override
  String get libAiSearchTryLabel => 'Coba tanya:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'Niat AI · $count hasil';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Niat offline · $count hasil';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Mengindeks diam-diam ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count video belum punya indeks ringkasan/tag';
  }

  @override
  String get libAiSearchBackfillBtn => 'Indeks 10 Berikutnya';

  @override
  String get libAiSearchEmpty =>
      'Tidak ada hasil. Coba ubah kalimat atau indeks lebih banyak video.';

  @override
  String get libBadgeLocal => 'Lokal';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Disimpan permanen ke $dest';
  }

  @override
  String get libCachePromoteFailed =>
      'Gagal menyimpan. File cache mungkin hilang.';

  @override
  String get libCacheTasksTitle => 'Unduhan & Cache';

  @override
  String get libCacheClearFinished => 'Bersihkan Selesai';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Unduhan ($total) · $active aktif';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Unduhan ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Cache ($total) · $active aktif';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Cache ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Semua ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Aktif ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Selesai ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Belum ada unduhan permanen\nDisimpan ke Movies/AIxPlayer dan bebas dari pembersihan cache';

  @override
  String get libCacheEmptyDownloadsActive => 'Tidak ada unduhan aktif';

  @override
  String get libCacheEmptyDownloadsCompleted => 'Tidak ada unduhan selesai';

  @override
  String get libCacheEmptyCachesAll =>
      'Belum ada cache sementara\nPutar video jaringan atau ketuk Cache Lokal untuk melihat progres';

  @override
  String get libCacheEmptyCachesActive => 'Tidak ada tugas cache aktif';

  @override
  String get libCacheEmptyCachesCompleted => 'Tidak ada tugas cache selesai';

  @override
  String get libCacheStatusQueued => 'Antre…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'Diunduh $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Dijeda · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Dijeda · $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Selesai · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Dibatalkan';

  @override
  String libCacheStatusFailed(String error) {
    return 'Gagal: $error';
  }

  @override
  String get libCacheUnknownError => 'Kesalahan tidak diketahui';

  @override
  String get libCacheTooltipPause => 'Jeda';

  @override
  String get libCacheTooltipResume => 'Lanjutkan';

  @override
  String get libCacheTooltipCancel => 'Batal';

  @override
  String get libCacheTooltipDeleteTask => 'Hapus Tugas';

  @override
  String get libCacheTooltipPromote => 'Simpan Permanen';

  @override
  String get libCacheTooltipPlayDownload => 'Putar Unduhan';

  @override
  String get libCacheTooltipPlayCache => 'Putar Cache';

  @override
  String get libTagBatchCreateCatsTitle => 'Buat Kategori Massal';

  @override
  String get libTagBatchCreateCatsSub =>
      'Pisahkan dengan baris baru atau koma untuk membuat beberapa kategori sekaligus:';

  @override
  String get libTagBatchCreateCatsHint =>
      'mis. Genre, Gaya, Pemeran\natau satu per baris';

  @override
  String get libTagCreateAction => 'Buat';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return 'Membuat $count kategori';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Tambah Tag ke \"$category\"';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Pisahkan dengan koma, #, atau baris baru (tag di kategori lain akan pindah ke sini):';

  @override
  String get libTagBatchAddToCatHint =>
      'mis. Aksi, Fiksi Ilmiah, Misteri\natau #Drama #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return 'Menambahkan $count tag ke \"$category\"';
  }

  @override
  String get libTagRenameCatTitle => 'Ganti Nama Kategori';

  @override
  String get libTagCatNameLabel => 'Nama kategori';

  @override
  String libTagPickColorTitle(String category) {
    return 'Pilih Warna untuk \"$category\"';
  }

  @override
  String get libTagApplyTplTitle => 'Terapkan Templat';

  @override
  String get libTagAiGenTplBtn => 'Buat dengan AI';

  @override
  String get libTagTplMergeTitle => 'Gabung dengan yang ada (Disarankan)';

  @override
  String get libTagTplMergeOnSub =>
      'Mempertahankan kategori & tag saat ini; hanya menambah yang kurang';

  @override
  String get libTagTplMergeOffSub =>
      'Mengganti kategori kustom saat ini dengan templat terpilih';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Menerapkan templat \"$title\"';
  }

  @override
  String get libTagTplApplyBtn => 'Terapkan';

  @override
  String get libTagAiGenTplProName => 'Generator Templat Kategori AI';

  @override
  String get libTagAiGenTplProDesc =>
      'Membuat templat kategori dari pustaka Anda dengan AI adalah fitur Pro. Templat bawaan tetap gratis.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return 'Membuat dan menggabungkan $count kategori';
  }

  @override
  String get libTagNeedAtLeastOneCat =>
      'Buat minimal satu kategori terlebih dahulu';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Pindahkan $count Tag Terpilih Ke';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count tag';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return 'Memindahkan $count tag';
  }

  @override
  String get libTagNeedTwoToMerge => 'Pilih minimal 2 tag untuk digabung';

  @override
  String libTagMergedSnack(String count, String target) {
    return 'Menggabungkan $count tag menjadi #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Hapus Tag Terpilih?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Menghapus $count tag dari kategori dan semua video (file video tidak dihapus).';
  }

  @override
  String get libTagRemoveBtn => 'Hapus';

  @override
  String libTagBatchDeletedSnack(String count) {
    return 'Menghapus $count tag';
  }

  @override
  String get libTagUngrouped => 'Tanpa Grup';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Kategori: $category · $count video';
  }

  @override
  String get libTagMoveToOtherCat => 'Pindah ke Kategori';

  @override
  String get libTagRenameSyncAll => 'Ganti Nama (semua video)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Hapus dari Kategori (biarkan tanpa grup)';

  @override
  String get libTagDeleteFromAllVideos => 'Hapus dari Semua Video';

  @override
  String get libTagRenameTitle => 'Ganti Nama Tag';

  @override
  String get libTagNewNameLabel => 'Nama tag baru';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return 'Mengganti #$oldTag menjadi #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return 'Menghapus #$tag dari kategori';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return 'Menghapus #$tag dari semua video';
  }

  @override
  String get libTagAiPolicyTitle => 'Kebijakan Tag AI';

  @override
  String get libTagAiBuildTplShort => 'Templat AI';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Kategori ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Templat';

  @override
  String get libTagBatchCreateShort => 'Buat Massal';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count tag · Ketuk untuk ciutkan';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count tag · Ketuk untuk bentangkan';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Menghapus kategori \"$category\"';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Tambah Tag Massal';

  @override
  String get libTagDeleteCatMenu => 'Hapus Kategori';

  @override
  String get libTagCatEmptyHint =>
      'Belum ada tag. Ketuk di bawah untuk menambah massal.';

  @override
  String get libTagBatchAddShort => 'Tambah Tag';

  @override
  String get libTagSearchHint => 'Cari tag…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Tanpa Grup ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Tak Terpakai ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Pilih yang Tampil';

  @override
  String get libTagEmptyFilter => 'Tidak ada tag yang cocok';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count video';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count dipilih';
  }

  @override
  String get libTagManagerTitle => 'Kategori & Tag';

  @override
  String get libTagMultiSelectTooltip => 'Pilih Banyak';

  @override
  String libTagPoolTab(String count) {
    return 'Semua Tag ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Pindah';

  @override
  String get libTagMergeBtn => 'Gabung';

  @override
  String get libTagCleanupBtn => 'Hapus';

  @override
  String libTagParsedCount(String count) {
    return 'Terdeteksi $count:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'Gabung $count Tag';
  }

  @override
  String get libTagMergeDialogSub =>
      'Tag ini akan digabung menjadi satu tag di semua video:';

  @override
  String get libTagMergeTargetLabel => 'Nama tag tujuan';

  @override
  String get libTagMergeConfirmBtn => 'Gabung';

  @override
  String get libTagAiTplEmptyErr =>
      'AI tidak mengembalikan kategori valid. Tambahkan deskripsi lalu coba lagi.';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Gagal membuat: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'Generator Kategori AI';

  @override
  String get libTagAiTplDialogSub =>
      'Jelaskan jenis pustaka atau preferensi Anda (opsional; AI juga memeriksa judul & tag yang ada):';

  @override
  String get libTagAiTplDialogHint =>
      'mis. Anime & MMD, Vlog berkemah, Film fiksi ilmiah…';

  @override
  String get libTagAiTplGenerating => 'Membuat…';

  @override
  String get libTagAiTplGenAndMerge => 'Buat & Gabung';

  @override
  String get libSrcPasswordSavedKeep =>
      'Kata sandi (tersimpan · kosongkan untuk mempertahankan)';

  @override
  String get libSrcPasswordKeepOrig => 'Kata sandi (kosongkan untuk tetap)';

  @override
  String get libSrcPasswordKeep => 'Kata sandi (kosongkan untuk tetap)';

  @override
  String get libSrcPasswordOptional => 'Kata sandi (opsional)';

  @override
  String get libSrcNeedHost => 'Masukkan host atau alamat IP terlebih dahulu';

  @override
  String get libSrcFetchingShares => 'Mengambil share SMB…';

  @override
  String get libSrcNoSharesFound =>
      'Terhubung, tetapi tidak ada share terlihat. Masukkan manual atau periksa izin.';

  @override
  String libSrcSharesFound(String count) {
    return 'Ditemukan $count share. Pilih untuk menambahkan.';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count share)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Share dipilih: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return 'Memilih $count share: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Gagal mengambil share: $error';
  }

  @override
  String get libSrcFetchingExports => 'Mengambil ekspor NFS…';

  @override
  String get libSrcNoExportsFound =>
      'Terhubung, tetapi tidak ada ekspor terlihat. Masukkan manual (mis. /volume1/video).';

  @override
  String libSrcExportsFound(String count) {
    return 'Ditemukan $count ekspor. Pilih satu.';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Pilih Ekspor NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Ekspor dipilih: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Gagal mengambil ekspor: $error';
  }

  @override
  String get libSrcNeedHostAndExport =>
      'Masukkan host dan jalur ekspor terlebih dahulu';

  @override
  String get libSrcNeedExportPath =>
      'Masukkan atau jelajahi jalur ekspor terlebih dahulu';

  @override
  String get libSrcTestingNfs => 'Menguji koneksi NFS…';

  @override
  String get libSrcTestNfsOk => 'Terhubung. Ekspor NFS dapat diakses.';

  @override
  String libSrcTestFailed(String error) {
    return 'Koneksi gagal: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Masukkan URL WebDAV terlebih dahulu';

  @override
  String get libSrcTestingWebDav => 'Menguji koneksi WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'Drive WebDAV';

  @override
  String get libSrcTestWebDavOk => 'Terhubung. Direktori WebDAV dapat diakses.';

  @override
  String get libSrcCloudGuideTitle => 'Memasang Cloud Drive melalui WebDAV';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Jalankan OpenList (AList) atau CloudDrive2 di PC, NAS, atau router lalu masuk ke akun cloud drive Anda.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Aktifkan WebDAV (pengalihan 302 disarankan di OpenList untuk streaming CDN langsung).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Masukkan http://<LAN-IP>:<port>/dav dan kredensial di sini, ketuk Uji, lalu simpan.';

  @override
  String get libSrcCloudGuideNote =>
      'Catatan: Memasang lewat WebDAV adalah metode paling stabil dan aman bagi akun saat API cloud resmi dibatasi.';

  @override
  String get libSrcNeedHostAndShare =>
      'Masukkan host dan pilih share terlebih dahulu';

  @override
  String get libSrcTestingConn => 'Menguji koneksi…';

  @override
  String get libSrcTestSmbOk => 'Terhubung. Share dapat diakses.';

  @override
  String get libSrcWebDemoDir => 'Folder Demo Web';

  @override
  String get libSrcPickLocalDirTitle => 'Pilih Folder Video Lokal';

  @override
  String get libSrcDefaultLocalFolder => 'Folder Lokal';

  @override
  String get libSrcDefaultLocalDirName => 'Direktori Lokal';

  @override
  String get libSrcDefaultFeedName => 'Feed Jarak Jauh';

  @override
  String get libSrcNeedNfsExport =>
      'Masukkan atau pilih jalur ekspor NFS terlebih dahulu';

  @override
  String get libSrcNeedSmbShare =>
      'Masukkan atau pilih share SMB terlebih dahulu';

  @override
  String get libSrcEditLocalTitle => 'Edit Folder Lokal';

  @override
  String get libSrcEditNetworkTitle => 'Edit Sumber Jaringan';

  @override
  String get libAddLocalDir => 'Tambah Folder Lokal';

  @override
  String get libAddNetworkResource => 'Tambah Sumber Jaringan';

  @override
  String get libSrcAddTitle => 'Tambah Sumber';

  @override
  String get libSrcLocalFolderSeg => 'Folder Lokal';

  @override
  String get libSrcProtocolLabel => 'Protokol';

  @override
  String get libSrcProtoWebDav => 'WebDAV (termasuk Cloud Mount)';

  @override
  String get libSrcProtoFeed => 'Feed M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'Nama Tampilan (opsional)';

  @override
  String get libSrcWebDavUrlLabel => 'URL WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'Nama Pengguna (opsional)';

  @override
  String get libSrcCloudHintTitle => 'Streaming dari Cloud Drive?';

  @override
  String get libSrcCloudGuideBtn => 'Panduan';

  @override
  String get libSrcCloudHintSub =>
      'Pasang lewat OpenList / AList / CloudDrive2 sebagai WebDAV lalu masukkan URL di atas (dukung 302).';

  @override
  String get libSrcOpenListName => 'Drive OpenList';

  @override
  String get libSrcCloudDrive2Name => 'Drive CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'Host / IP *';

  @override
  String get libSrcPortLabel => 'Port';

  @override
  String get libSrcExportPathRequiredLabel => 'Jalur Ekspor *';

  @override
  String get libSrcNfsExportHelper =>
      'Aktifkan port tidak aman di NAS; rw diperlukan untuk hapus/sampah';

  @override
  String get libSrcBrowseBtn => 'Jelajahi';

  @override
  String get libSrcSubdirOptionalLabel => 'Subfolder (opsional)';

  @override
  String get libSrcFeedUrlLabel => 'URL Feed';

  @override
  String get libSrcFeedFormatLabel => 'Format';

  @override
  String get libSrcFeedFormatAuto => 'Otomatis (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'Daftar Putar M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON / MacCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (opsional)';

  @override
  String get libSrcAllLocalVideosChip => 'Semua Video Perangkat';

  @override
  String get libSrcLocalLibraryShort => 'Pustaka Perangkat';

  @override
  String get libSrcDirPathLabel => 'Jalur Folder';

  @override
  String get libSrcPickBtn => 'Jelajahi';

  @override
  String get libSrcSmbUserLabel => 'Nama Pengguna (kosong = tamu)';

  @override
  String get libSrcShareRequiredLabel => 'Share *';

  @override
  String get libSrcShareHint => 'movies atau jelajahi';

  @override
  String get libSrcShareHelper =>
      'Ketuk Jelajahi untuk pilih banyak share; tanpa /';

  @override
  String get libSrcMultiShareRootHelper =>
      'Memindai root dari setiap share terpilih';

  @override
  String get libSrcDomainOptionalLabel => 'Workgroup / Domain (opsional)';

  @override
  String get libSrcTestConnBtn => 'Uji';

  @override
  String get libSrcSaveAndScanBtn => 'Simpan & Pindai';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Pilih Share ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '$selected / $total dipilih';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'OK ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Pustaka Demo Web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return ' ($count offline)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return 'Menganalisis $count video';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Analisis gagal: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return 'Menyimpan $count video ke cache lokal';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Gagal menyimpan cache: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return 'Membersihkan $count cache lokal';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return 'Memulihkan $count video';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'Memulihkan $count video dari Sampah';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return 'Memulihkan $restored, $failed gagal. Periksa folder asli atau konflik nama file.';
  }

  @override
  String get libRestoreCancelled => 'Pemulihan dibatalkan';

  @override
  String libRestoreFailed(String error) {
    return 'Pemulihan gagal: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Hapus Permanen?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'Hapus permanen $count video terpilih ($size)? Tidak bisa dibatalkan.';
  }

  @override
  String get libPermDeleteBtn => 'Hapus Selamanya';

  @override
  String libBatchDeletedPermSnack(String count) {
    return 'Menghapus permanen $count video';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return 'Memindahkan $count video ke Sampah';
  }

  @override
  String get libCleanupCancelled => 'Dibatalkan';

  @override
  String get libDeleteSourceTitle => 'Hapus Sumber';

  @override
  String libDeleteSourceBody(String name) {
    return 'Hapus \"$name\"?\nIni membersihkan entri pustaka tanpa menghapus file asli di perangkat atau NAS.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'Menghapus \"$name\"';
  }

  @override
  String get libSourceEditConfig => 'Edit';

  @override
  String get libSourceRescan => 'Pindai Ulang';

  @override
  String get libSourceSpeedTest => 'Uji Kecepatan';

  @override
  String get libScanCancelledNote =>
      ' (dihentikan lebih awal; hasil tersimpan)';

  @override
  String get libScanLimitNote => ' (batas pindai tercapai; coba subfolder)';

  @override
  String libScanSkippedNote(String count) {
    return ', $count dir gagal dilewati';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', $count entri lama dibersihkan';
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
    return 'Pindai selesai: $count video di \"$name\"$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Pindai selesai: $count video di \"$name\", $removed entri lama dibersihkan';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Pindai selesai: $count video di \"$name\"';
  }

  @override
  String libScanFailed(String error) {
    return 'Gagal memindai: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Izinkan Akses Semua File';

  @override
  String get libAllFilesAccessBody =>
      'Menyembunyikan folder memerlukan Akses Semua File sekali. Setelah itu, sembunyi dan pulihkan cukup satu ketukan.';

  @override
  String get libAllFilesAccessGrantBtn => 'Izinkan';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'Akses Semua File ditolak. Penyembunyian folder dibatalkan.';

  @override
  String get libMigrateLegacyTitle => 'Migrasi Video Pribadi Lama?';

  @override
  String get libMigrateLegacyBody =>
      'Video hasil migrasi diputar langsung di Pustaka dan Beranda di bawah Kunci Aplikasi, tanpa perintah terpisah.';

  @override
  String libMigrateLegacyDone(String count) {
    return 'Memigrasi $count video ke unduhan pribadi';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Migrasi belum selesai: $error';
  }

  @override
  String get libContinueBtn => 'Lanjutkan';

  @override
  String get libLockHideShort => 'Kunci & Sembunyikan';

  @override
  String get libIosMoveProDesc =>
      'Pindahkan video Foto ke penyimpanan privat aplikasi.';

  @override
  String get libIosFilesAppName => 'File';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'Pulihkan $count video ke $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return 'Kunci & sembunyikan $count video?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Video yang dipulihkan akan muncul di $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Video yang dipulihkan akan muncul di $dest sebagai item baru.';
  }

  @override
  String libIosLockBody(String size) {
    return 'Sekitar $size akan diimpor; iOS akan meminta menghapus file asli setelah verifikasi. Memengaruhi iCloud & perangkat sinkron. Mencopot AIxPlayer menghapus video privat—cadangkan dulu.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Dipulihkan ke $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Dipindah ke penyimpanan privat (AIxPlayer saja)';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Belum selesai. Segarkan Pustaka untuk cek: $error';
  }

  @override
  String get libIosLockFolderTitle => 'Kunci & Sembunyikan Seluruh Folder?';

  @override
  String get libIosLockFolderBody =>
      'Semua file pindah dari File ke AIxPlayer dan akan terhapus jika aplikasi dicopot. Cadangkan dulu.';

  @override
  String get libToggleFolderVisFailed => 'Gagal mengubah visibilitas folder';

  @override
  String libFolderHiddenSnack(String name) {
    return 'Menyembunyikan \"$name\" (Aplikasi saja)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return 'Menampilkan \"$name\" (memicu pindai ulang galeri)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Disegarkan: $count video lokal baru';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Pustaka lokal sudah terbaru ($count video)';
  }

  @override
  String get libNetRefreshFailed =>
      'Gagal menyegarkan jaringan. Periksa koneksi Anda.';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count sumber gagal';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Jaringan disegarkan ($count video$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Duplikat & Pembersihan Penyimpanan';

  @override
  String get libCleanupProDesc =>
      'Analisis file besar jarang ditonton dan pembersihan duplikat sidik jari adalah fitur Pro. Hapus biasa dan Sampah tetap gratis.';

  @override
  String libCleanupFailed(String error) {
    return 'Pembersihan gagal: $error';
  }

  @override
  String get libIosUnknownLocalSource =>
      'Tidak dapat memverifikasi sumber video lokal';

  @override
  String libIosDeletedCount(String count) {
    return 'Menghapus $count video';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return 'Menghapus $count, $failed gagal (catatan dipertahankan)';
  }

  @override
  String get libLocalTrashEmpty => 'Sampah lokal kosong';

  @override
  String get libEmptyLocalTrashTitle => 'Kosongkan Sampah Lokal?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Menghapus semua video Sampah lokal ($count, $size), termasuk item yang terfilter. File dalam aplikasi tidak bisa dipulihkan. Membatalkan dialog Foto menghentikan seluruh operasi.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Menghapus semua video Sampah lokal ($count, $size), termasuk item yang terfilter. File dalam aplikasi tidak bisa dipulihkan.';
  }

  @override
  String get libConfirmEmptyBtn => 'Kosongkan';

  @override
  String get libEmptyTrashCancelled => 'Dibatalkan. Semua video disimpan.';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Belum selesai: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash dikosongkan ($count file dibebaskan)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Dipulihkan: $title';
  }

  @override
  String get libAiSearchProName => 'Pencarian Semantik AI';

  @override
  String get libAiSearchProDesc =>
      'Pencarian semantik AI lintas pustaka dan pemeringkatan ulang adalah fitur Pro. Pencarian kata kunci dan filter tag tetap gratis.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Tata letak: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Pilih Tata Letak Tampilan';

  @override
  String get libSortNewestShort => 'Terbaru';

  @override
  String get libSortOldestShort => 'Terlama';

  @override
  String get libSortNameAscShort => 'Nama A–Z';

  @override
  String get libSortNameDescShort => 'Nama Z–A';

  @override
  String get libSortSizeDescShort => 'Terbesar';

  @override
  String get libSortSizeAscShort => 'Terkecil';

  @override
  String get libSortDurationDescShort => 'Terpanjang';

  @override
  String get libSortDurationAscShort => 'Terpendek';

  @override
  String get libSortLastPlayed => 'Baru Diputar';

  @override
  String get libSortPlayCountDescShort => 'Terbanyak';

  @override
  String get libSortPlayCountAscShort => 'Tersedikit';

  @override
  String get libSortColdLargeShort => 'Besar & Jarang';

  @override
  String get libEmptyTrashIos => 'Sampah kosong';

  @override
  String get libEmptyTrashSwipe => 'Sampah (.swipe_trash) kosong';

  @override
  String get libEmptyUnwatched => 'Tidak ada video belum ditonton';

  @override
  String get libEmptyDisliked => 'Tidak ada video tidak disukai';

  @override
  String get libEmptyCached => 'Tidak ada video jaringan tercache';

  @override
  String libEmptySizeFilter(String range) {
    return 'Tidak ada video cocok rentang ukuran ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Tidak ada video cocok kategori/tag terpilih';

  @override
  String get libEmptyNetwork =>
      'Belum ada video jaringan. Mendukung SMB / NFS / WebDAV.';

  @override
  String get libEmptyLocal =>
      'Belum ada video lokal. Pindai perangkat atau tambah folder.';

  @override
  String get libTagFilterSheetTitle => 'Filter Kategori & Tag';

  @override
  String get libManageCatsBtn => 'Kelola';

  @override
  String get libSearchCatOrTagHint => 'Cari kategori atau tag…';

  @override
  String get libCatGroupSelected => 'Grup dipilih';

  @override
  String get libFilterWholeCat => 'Filter Grup';

  @override
  String get libCatTagFilterChip => 'Tag';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Tag ($count)';
  }

  @override
  String get libSortNewestOpt => 'Terbaru Dulu';

  @override
  String get libSortOldestOpt => 'Terlama Dulu';

  @override
  String get libSortSizeDescOpt => 'Ukuran: Terbesar Dulu';

  @override
  String get libSortSizeAscOpt => 'Ukuran: Terkecil Dulu';

  @override
  String get libSortNameAscOpt => 'Nama: A–Z';

  @override
  String get libSortNameDescOpt => 'Nama: Z–A';

  @override
  String get libSortDurationDescOpt => 'Durasi: Terpanjang Dulu';

  @override
  String get libSortDurationAscOpt => 'Durasi: Terpendek Dulu';

  @override
  String get libSortPlayCountDescOpt => 'Terbanyak Diputar Dulu';

  @override
  String get libSortPlayCountAscOpt => 'Tersedikit Diputar Dulu';

  @override
  String get libSortColdLargeOpt => 'File Besar Jarang Dulu';

  @override
  String get libCloseSortMenu => 'Tutup Menu Urutkan';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count offline)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nMenampilkan entri tercache; video tercache tetap bisa diputar.';
  }

  @override
  String get libCheckingSourcesBtn => 'Memeriksa';

  @override
  String get libSortModeTooltip => 'Urutkan';

  @override
  String get libClearFiltersBtn => 'Hapus Filter';

  @override
  String get libRestoreToPhotosBtn => 'Pulihkan ke Foto';

  @override
  String get libRestoreBtn => 'Pulihkan';

  @override
  String get libBatchClearCacheBtn => 'Hapus Cache';

  @override
  String get libBatchCacheSelectedBtn => 'Cache';

  @override
  String get libBatchAiEnrichBtn => 'Tag AI';

  @override
  String get libIosMovingBanner =>
      'Memindah & memverifikasi video. Biarkan aplikasi terbuka.';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (ketuk untuk ganti · tahan untuk pilih)';
  }

  @override
  String get libSearchVideosHint => 'Cari video…';

  @override
  String get libClearSearchTooltip => 'Hapus pencarian';

  @override
  String get libMoreActionsTooltip => 'Lainnya';

  @override
  String libScanAllLocalDone(String count) {
    return 'Pindai perangkat selesai: $count video ditemukan';
  }

  @override
  String get libMigrateLegacyMenu => 'Migrasi Video Pribadi Lama';

  @override
  String get libScanAllLocalMenu => 'Pindai Semua Video Perangkat';

  @override
  String get libCacheTasksMenu => 'Unduhan & Cache';

  @override
  String get libManageSourceTooltip => 'Opsi Sumber';

  @override
  String get libFilterUnwatched => 'Belum Ditonton';

  @override
  String get libFilterCached => 'Tercache';

  @override
  String get libEmptyLocalTrashTooltip => 'Kosongkan Sampah Lokal';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'Memindai WebDAV: $dirs dir · $videos video · $concurrency×';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return 'Memindai $protocol: $dirs dir · $videos video$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · $count dilewati';
  }

  @override
  String get libStopBtn => 'Berhenti';

  @override
  String get libAddNetworkSourceBtn => 'Tambah Sumber Jaringan';

  @override
  String get libCurrentFolderEmpty => 'Tidak ada video di folder ini';

  @override
  String get libBackToRootBtn => 'Kembali ke Root';

  @override
  String get libFolderLockProName => 'Folder Pribadi Tersembunyi';

  @override
  String get libFolderLockProDesc =>
      'Folder terkunci hanya terlihat di AIxPlayer dan tersembunyi dari galeri sistem. Upgrade ke Pro untuk membuka.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Uji Kecepatan · $name';
  }

  @override
  String get libSpeedTestRunning => 'Menguji latensi dan kecepatan baca…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Latensi: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Kecepatan baca: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Sampel: $mb MB / $sec dtk';
  }

  @override
  String get libSpeedTestNoVideos =>
      'Tidak ada video di sumber ini untuk uji kecepatan';

  @override
  String get libSpeedTestNoSample => 'Tidak dapat mengukur kecepatan baca';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Penilaian putar: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Uji kecepatan gagal';

  @override
  String get libSpeedTestRetestBtn => 'Uji Ulang';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count putar';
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
