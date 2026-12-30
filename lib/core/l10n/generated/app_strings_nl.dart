// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppStringsNl extends AppStrings {
  AppStringsNl([String locale = 'nl']) : super(locale);

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabLibrary => 'Bibliotheek';

  @override
  String get tabLocalLibrary => 'Lokaal';

  @override
  String get tabNetworkLibrary => 'Netwerk';

  @override
  String get tabBrowser => 'Browser';

  @override
  String get tabSettings => 'Instellingen';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get sectionAppearanceLanguage => 'Uiterlijk en taal';

  @override
  String get themeTitle => 'Thema';

  @override
  String get languageTitle => 'Taal';

  @override
  String get followSystem => 'Systeem volgen (Aanbevolen)';

  @override
  String get followSystemShort => 'Systeem';

  @override
  String get followSystemSubtitle =>
      'Volgt de apparaattaal, met verfijnde vertalingen voor de top 20 talen';

  @override
  String get searchLanguageHint => 'Zoek taal of regio…';

  @override
  String get languagePickerTitle => 'Kies taal (Top 20)';

  @override
  String get themeIosDark => 'iOS Donker';

  @override
  String get themeIosLight => 'iOS Licht';

  @override
  String get themeObsidian => 'Obsidiaan Goud';

  @override
  String get themeAurora => 'Aurora Cyaan';

  @override
  String get themeSakura => 'Sakura Nevel';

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
  String get sectionPlaybackStorage => 'Verwijderen en cache';

  @override
  String get deleteMoveToTrashTitle =>
      'Verplaats naar .swipe_trash (Aanbevolen)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Herstel of leeg later via het filter Prullenbak';

  @override
  String get deletePermanentTitle => 'Definitief verwijderen na bevestiging';

  @override
  String get deletePermanentSubtitle =>
      'Verwijdert bestanden direct van opslag of NAS (onomkeerbaar)';

  @override
  String get thumbnailCacheTitle => 'Miniatuurcache';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return 'Verborgen met .nomedia · Limiet $cap · In gebruik $size MB';
  }

  @override
  String get clearCacheButton => 'Wissen';

  @override
  String get cacheClearedSnack => 'Miniatuurcache gewist';

  @override
  String get sectionPrivacy => 'Privacy en beveiliging';

  @override
  String get privacyCurtainTitle => 'Vervagen en pauzeren op achtergrond';

  @override
  String get privacyCurtainSubtitle =>
      'Vervaagt het scherm zodra je de app verlaat';

  @override
  String get secureScreenTitle => 'Blokkeer screenshots en recente preview';

  @override
  String get secureScreenSubtitle =>
      'Verbergt het huidige beeld in de Android-appwisselaar (FLAG_SECURE)';

  @override
  String get appLockTitle => 'App-vergrendeling (PIN)';

  @override
  String get appLockSubtitle =>
      'Ontgrendeling vereisen bij openen of hervatten';

  @override
  String get biometricTitle => 'Biometrisch ontgrendelen toestaan';

  @override
  String get sectionAiEngine => 'AI-analyse en model';

  @override
  String get aiSubtitle =>
      'Ondersteunt multimodale vision-modellen (lokaal of cloud) voor samenvattingen, tags en slim zoeken.';

  @override
  String get saveAndTestConnection => 'Opslaan & testen';

  @override
  String get testingConnection => 'Testen…';

  @override
  String get favorite => 'Favoriet';

  @override
  String get favorited => 'Favoriet';

  @override
  String get notInterested => 'Niet interessant';

  @override
  String get undoNotInterested => 'Ongedaan maken';

  @override
  String get markedNotInterestedSnack => 'Gemarkeerd als niet interessant';

  @override
  String get undoAction => 'Ongedaan';

  @override
  String get manageTags => 'Tags beheren';

  @override
  String get tagInputHint => 'Voer tags in (kommagescheiden)…';

  @override
  String get addTagButton => 'Toevoegen';

  @override
  String get saveButton => 'Opslaan';

  @override
  String get existingTagsTitle => 'Bestaande tags';

  @override
  String get enterFullscreen => 'Volledig scherm';

  @override
  String get exitFullscreen => 'Volledig scherm sluiten';

  @override
  String get exitClearScreen => 'Bediening tonen';

  @override
  String get audioOnlyHeader => 'Audiomodus · Speelt op achtergrond';

  @override
  String get switchToVideo => 'Video tonen';

  @override
  String get emptyFeedTitle => 'Nog geen video\'s';

  @override
  String get emptyFeedSubtitle =>
      'Ga naar Bibliotheek om lokale mappen of een NAS (SMB)-share toe te voegen en te swipen.';

  @override
  String get scanLocalNow => 'Lokale video\'s laden';

  @override
  String get goToLibrary => 'Open Bibliotheek';

  @override
  String get viewsUnit => 'weergaven';

  @override
  String get libraryTitle => 'Bibliotheek';

  @override
  String get localLibraryTitle => 'Lokaal';

  @override
  String get networkLibraryTitle => 'Netwerk';

  @override
  String get allSources => 'Alle bronnen';

  @override
  String get filterAll => 'Alles';

  @override
  String get filterFavorites => 'Favorieten';

  @override
  String get filterDisliked => 'Afgewezen';

  @override
  String get filterTrash => 'Prullenbak';

  @override
  String get searchLibraryHint => 'Zoek titel of tags…';

  @override
  String get tagMatchAny => 'Een van beide';

  @override
  String get tagMatchAll => 'Alle tags';

  @override
  String get clearTagFilter => 'Tagfilter wissen';

  @override
  String get batchSelect => 'Selecteren';

  @override
  String get exitBatchSelect => 'Klaar';

  @override
  String get selectAll => 'Alles selecteren';

  @override
  String get deselectAll => 'Niets selecteren';

  @override
  String get restoreInterested => 'Herstellen';

  @override
  String get deleteSelected => 'Verwijderen';

  @override
  String get autoPlayNext => 'Volgende automatisch';

  @override
  String get autoPlayNextHint => 'Ga automatisch verder na afloop';

  @override
  String get cleanupToTrash => 'Naar Prullenbak';

  @override
  String get tagFilterLabel => 'Tags';

  @override
  String get commonCancel => 'Annuleren';

  @override
  String get commonConfirm => 'Bevestigen';

  @override
  String get commonSave => 'Opslaan';

  @override
  String get commonCopy => 'Kopiëren';

  @override
  String get commonClose => 'Sluiten';

  @override
  String get commonDelete => 'Verwijderen';

  @override
  String get commonEdit => 'Bewerken';

  @override
  String get commonAdd => 'Toevoegen';

  @override
  String get commonRetry => 'Opnieuw';

  @override
  String get commonDone => 'Klaar';

  @override
  String get commonReset => 'Resetten';

  @override
  String get commonClear => 'Wissen';

  @override
  String get commonBack => 'Terug';

  @override
  String get commonGotIt => 'Begrepen';

  @override
  String get commonUnknown => 'Onbekend';

  @override
  String get commonEnabled => 'Aan';

  @override
  String get commonDisabled => 'Uit';

  @override
  String get commonLoading => 'Laden…';

  @override
  String get commonRefresh => 'Vernieuwen';

  @override
  String get commonSearch => 'Zoeken';

  @override
  String get commonMore => 'Meer';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Ja';

  @override
  String get commonNo => 'Nee';

  @override
  String get commonNever => 'Nooit';

  @override
  String commonSeconds(String count) {
    return '${count}s';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro Levenslang';

  @override
  String get proHeroSubtitle =>
      'Eenmalige aankoop · Offline op apparaten · Alle toekomstige updates inbegrepen';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Actief: $tier (ID $id)';
  }

  @override
  String get proPromoBanner =>
      'Tijdelijke actie: ¥4.9 (normaal ¥24.9). Eindigt over 3 maanden. Levenslang.';

  @override
  String get proBenefitsTitle => 'Pro-voordelen';

  @override
  String get proBenefitVaultTitle => 'Verborgen privémappen';

  @override
  String get proBenefitVaultSub =>
      'Schrijft .nomedia zodat mappen alleen in AIxPlayer zichtbaar zijn, niet in de galerij';

  @override
  String get proBenefitAiTitle => 'AI-tagging en zoeksuite';

  @override
  String get proBenefitAiSub =>
      'Keyframe-tags, natuurlijk zoeken, slimme aanbevelingen en AI-categorieën';

  @override
  String get proBenefitThemesTitle => '10 thema\'s en eigen pictogrammen';

  @override
  String get proBenefitThemesSub =>
      'Ontgrendelt Catppuccin, Tokyo Night, Nord, Rosé Pine en eigen favorieticonen';

  @override
  String get proBenefitDownloadsTitle => 'Onbeperkte snelle downloads';

  @override
  String get proBenefitDownloadsSub =>
      'Heft de limiet van 3/dag op met multithread-downloads en hervatten';

  @override
  String get proBenefitStatsTitle => 'Diepe statistieken & opschonen';

  @override
  String get proBenefitStatsSub =>
      'Dubbele bestanden via vingerafdruk, oude bestanden opruimen en uitgebreide rapporten';

  @override
  String get proBenefitPriorityTitle => 'Prioritaire hulp & vroege toegang';

  @override
  String get proBenefitPrioritySub =>
      'Populaire functieverzoeken krijgen voorrang plus vroege toegang tot nieuwe versies';

  @override
  String get proPromoSectionTitle => 'Introductieprijs';

  @override
  String get proPromoSectionSub =>
      'Actie van 3 maanden. Gekochte licenties blijven voor altijd geldig zonder extra kosten.';

  @override
  String get proPromoTag => 'ACTIE';

  @override
  String get proPromoPermanentNote =>
      'Levenslange licentie · Daarna terug naar ¥24.9';

  @override
  String get proPromoOriginalPrice => 'Normaal ¥24.9';

  @override
  String get proHowToBuyTitle => 'Licentiesleutel verkrijgen';

  @override
  String get proHowToBuyStepsZh =>
      '1. Kopieer het officiële QQ-groepsnummer hieronder en word lid\n2. Neem contact op met de beheerder voor je sleutel (AIX-...)\n3. Plak hem in de app om Pro offline te ontgrendelen';

  @override
  String proOfficialQqGroup(String group) {
    return 'Officiële QQ-groep: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'QQ-groep gekopieerd: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'QQ-groep $group gekopieerd. Zoek in QQ om lid te worden en de beheerder te berichten.';
  }

  @override
  String get proCopyQqBuyBtn => 'Kopieer QQ-groep om te kopen';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Kopieer of bezoek de officiële GitHub-repo hieronder\n2. Open een Issue om de auteur een Pro-sleutel te vragen (AIX-...)\n3. Plak je sleutel in de app om Pro offline te ontgrendelen';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'GitHub-URL gekopieerd: $url';
  }

  @override
  String get proCopyGithubBtn => 'Kopieer GitHub-URL';

  @override
  String get proEnterExistingKeyBtn => 'Ik heb al een sleutel · Nu activeren';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '\"$feature\" is een Pro-functie. Basisweergave, handmatige tags, lokale .nfo, basisthema\'s en 3 downloads/dag blijven gratis.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Tijdelijke levenslange actie:\n· Actieprijs ¥4.9 (normaal ¥24.9)\n· Eindigt over 3 maanden, daarna normale prijs';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Licentiesleutel aanvragen:\nQQ-groep: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Neem contact op via GitHub voor een sleutel:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Sleutel invoeren';

  @override
  String get proBuyCodeBtn => 'Pro nemen';

  @override
  String get proActivateDialogTitle => 'AIxPlayer Pro activeren';

  @override
  String get proActivateDesc =>
      'Plak je offline sleutel beginnend met AIX- om Pro zonder internet te ontgrendelen.';

  @override
  String get proActivateEmptyErr =>
      'Voer een licentiesleutel in die begint met AIX-';

  @override
  String get proActivateInvalidErr =>
      'Ongeldige, verlopen of foutieve sleutel. Controleer en probeer opnieuw.';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'Geactiveerd: $tier (ID $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Nog geen sleutel? Levenslange actie ¥4.9 (normaal ¥24.9, nog 3 maanden). Word lid van QQ-groep $group.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Nog geen sleutel? Vraag een levenslange Pro-sleutel aan via GitHub ($url).';
  }

  @override
  String get proActivateBuyRowBtn =>
      'Sleutel aanvragen · Bekijk Pro-voordelen & prijzen';

  @override
  String get proClearLicenseBtn => 'Licentie wissen';

  @override
  String get proActivateNowBtn => 'Activeren';

  @override
  String get proTierFounder50 => 'Oprichtend lid';

  @override
  String get proTierEarly100 => 'Vroege oprichter';

  @override
  String get proTierEarly300 => 'Early Bird levenslang';

  @override
  String get proTierEarly500 => 'Vroege toegang levenslang';

  @override
  String get proTierDefault => 'Pro levenslang';

  @override
  String get speedQualityLatencyOnly => 'Alleen latentietest';

  @override
  String get speedQualityUltra => 'Ultra (vloeiende 4K-remux)';

  @override
  String get speedQualitySmooth => 'Vloeiend (makkelijk 1080p / 4K)';

  @override
  String get speedQualityGood => 'Goed (vloeiend 1080p)';

  @override
  String get speedQualitySlow => 'Traag (hoge bitrate kan bufferen)';

  @override
  String get cacheStrategyInstant => 'Direct cachen';

  @override
  String get cacheStrategyBalanced => 'Slim gebalanceerd';

  @override
  String get cacheStrategyDeepWatch => 'Lang kijken (Standaard)';

  @override
  String get cacheStrategyDisabled => 'Alleen streamen (Geen cache)';

  @override
  String get cacheStrategyInstantDesc =>
      'Cachet de hele video op de achtergrond bij starten; ideaal op snelle wifi';

  @override
  String get cacheStrategyBalancedDesc =>
      'Cachet na ≥ 5s of ≥ 30% gekeken om ruimte te sparen bij snel skippen';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Cachet na ≥ 15s of ≥ 60% gekeken om opslag te besparen';

  @override
  String get cacheStrategyDisabledDesc =>
      'Streamt realtime zonder lokale cachebestanden op te slaan';

  @override
  String get cacheRetention1Day => '1 dag';

  @override
  String get cacheRetention3Days => '3 dagen';

  @override
  String get cacheRetention7Days => '7 dagen (Standaard)';

  @override
  String get cacheRetention30Days => '30 dagen';

  @override
  String get cacheRetentionForever => 'Voor altijd';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (Standaard)';

  @override
  String get cacheTriggerAuto => 'Auto-cache';

  @override
  String get cacheTriggerManual => 'Handmatige cache';

  @override
  String get cachePausedDownload => 'Gepauzeerd';

  @override
  String get cacheCanceledDownload => 'Geannuleerd';

  @override
  String get aiModeStrict => 'Strikt (Alleen bestaand)';

  @override
  String get aiModePreferExisting => 'Voorkeur bestaand + weinig nieuw';

  @override
  String get aiModeFree => 'Vrij genereren';

  @override
  String get aiModeStrictDesc =>
      'Gebruikt alleen ingestelde tags uit gekozen categorieën; verzint nooit nieuwe.';

  @override
  String get aiModePreferExistingDesc =>
      'Kiest eerst bestaande tags en voegt alleen zo nodig 1–2 nieuwe tags toe.';

  @override
  String get aiModeFreeDesc =>
      'Laat AI vrij tags maken op basis van frames en titels.';

  @override
  String get portraitAutoClear1s => '1s';

  @override
  String get portraitAutoClear3s => '3s (Standaard)';

  @override
  String get portraitAutoClear5s => '5s';

  @override
  String get portraitAutoClear10s => '10s';

  @override
  String get portraitAutoClearNever => 'Nooit';

  @override
  String get favIconHeart => 'Zacht hart';

  @override
  String get favIconStar => 'Ronde ster';

  @override
  String get favIconBookmark => 'Bladwijzerlint';

  @override
  String get favIconDiamond => 'Heldere diamant';

  @override
  String get favIconSparkle => 'Vonk';

  @override
  String get favIconCustom => 'Eigen pictogram';

  @override
  String get favIconHidden => 'Verborgen';

  @override
  String get edgeSpeedTiered => 'Trappenbalk (Aanbevolen)';

  @override
  String get edgeSpeedCapsule => 'Apple-capsulebalk';

  @override
  String get edgeSpeedTieredDesc =>
      'Toont duidelijk 2x / 1.5x / 1.25x / 1x / 0.75x voor blinde bediening';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Slanke doorschijnende balk met minder schermdekking; vervaagt na 1s';

  @override
  String get edgeActionVariableSpeed => 'Multisnelheidsbalk';

  @override
  String get edgeActionFixed2xLock => 'Vast 2x (Omlaag om te blokkeren)';

  @override
  String get edgeActionMenu => 'Open afspeelmenu';

  @override
  String get edgeActionDeleteSlide => 'Video verwijderen (Schuif)';

  @override
  String get edgeActionFixed2xLockShort => 'Vast 2x';

  @override
  String get edgeActionMenuShort => 'Menu';

  @override
  String get edgeActionDeleteSlideShort => 'Schuif wissen';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Houd vast voor 5-stappenbalk; schuif omhoog/omlaag en laat los';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Houd vast voor 2x, schuif naar het slot om vast te zetten; laat los voor herstel';

  @override
  String get edgeActionMenuDesc =>
      'Opent het afspeelmenu vanaf beide schermranden';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Toont een verwijderknop naast je duim; schuif erheen en laat los';

  @override
  String get videoFitContain => 'Passend';

  @override
  String get videoFitCover => 'Scherm vullen';

  @override
  String get videoFitFill => 'Uitrekken';

  @override
  String get libBrowseFolder => 'Mappen';

  @override
  String get libBrowseGrid2 => 'Raster 2 kol.';

  @override
  String get libBrowseGrid3 => 'Raster 3 kol.';

  @override
  String get libBrowseList => 'Lijst';

  @override
  String get feedSourceAll => 'Alle video\'s';

  @override
  String get feedSourceLocalOnly => 'Alleen lokaal';

  @override
  String get feedSourceNetworkOnly => 'Alleen netwerk';

  @override
  String get feedSourceCustom => 'Aangepaste bronnen';

  @override
  String get feedSourceAllDesc =>
      'Mixt video\'s uit lokale en netwerkbibliotheken';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Alleen video\'s van dit apparaat en lokale mappen';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'Alleen video\'s van SMB / WebDAV / NFS / feeds';

  @override
  String get feedSourceCustomDesc =>
      'Alleen video\'s uit geselecteerde bronnen en mappen';

  @override
  String get netThumbAlways => 'Altijd ophalen';

  @override
  String get netThumbCachedOnly => 'Op aanvraag (Aanbevolen)';

  @override
  String get netThumbDisabled => 'Uit';

  @override
  String get netThumbAlwaysDesc =>
      'Haalt automatisch covers op tijdens bladeren en afspelen';

  @override
  String get netThumbCachedOnlyDesc =>
      'Geen achtergrondstream; bewaart covers bij cachen, downloaden of 3s kijken';

  @override
  String get netThumbDisabledDesc =>
      'Haalt geen netwerkcovers op; toont alleen placeholders';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (Standaard)';

  @override
  String get iosDestAsk => 'Altijd vragen';

  @override
  String get iosDestAskDesc => 'Kies vóór elke download waar op te slaan';

  @override
  String get iosDestPhotos => 'Foto\'s';

  @override
  String get iosDestPhotosDesc =>
      'Opgeslagen video\'s verschijnen direct in de iPhone Foto\'s-app';

  @override
  String get iosDestFiles => 'Bestanden · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Opgeslagen in de Bestanden-map van de app, niet in Foto\'s';

  @override
  String get iosDestPrivate => 'Alleen AIxPlayer';

  @override
  String get iosDestPrivateDesc =>
      'Privé opgeslagen in de app; verwijderd bij deïnstallatie';

  @override
  String get iosDestDialogTitle => 'Kies downloadlocatie';

  @override
  String get iosDestRemember => 'Mijn keuze onthouden';

  @override
  String get dupReasonFingerprint =>
      'Identieke grootte en begin-/eindvingerafdruk';

  @override
  String get dupReasonNameSize => 'Identieke bestandsnaam en grootte';

  @override
  String get dupReasonSimilarTitle =>
      'Gelijke genormaliseerde titel (kwaliteit kan verschillen)';

  @override
  String get updateErrRateLimited =>
      'GitHub-limiet bereikt. Probeer later opnieuw.';

  @override
  String updateErrHttp(String code) {
    return 'Controle mislukt (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Kan externe versie niet lezen';

  @override
  String get updateErrTimeout => 'Time-out. GitHub is mogelijk onbereikbaar.';

  @override
  String get updateErrParse => 'Versie-info kon niet worden gelezen';

  @override
  String get updateErrNetwork =>
      'Netwerkfout. GitHub is mogelijk onbereikbaar.';

  @override
  String get updateUnknownVersion => 'Onbekende versie';

  @override
  String get updateDlUnsupported =>
      'In-app APK-updates worden hier niet ondersteund';

  @override
  String get updateDlUnsupportedWeb =>
      'In-app APK-updates worden op het web niet ondersteund';

  @override
  String updateDlFailedHttp(String code) {
    return 'Download mislukt (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'Gedownload bestand is leeg';

  @override
  String get updateDlCanceled => 'Download geannuleerd';

  @override
  String get privacyBiometricReason => 'Verifieer om AIxPlayer te ontgrendelen';

  @override
  String get privacyLockTitle => 'AIxPlayer vergrendeld';

  @override
  String get privacyLockSubtitle =>
      'Voer je PIN in of gebruik biometrie om te ontgrendelen';

  @override
  String get privacyPinHint => 'PIN invoeren';

  @override
  String get privacyPinWrong => 'Onjuiste PIN. Probeer opnieuw.';

  @override
  String get privacyUnlockBtn => 'Ontgrendelen';

  @override
  String get privacyBiometricBtn => 'Biometrie gebruiken';

  @override
  String get privacyVaultUnavailableWeb =>
      'Verborgen mappen worden op het web niet ondersteund';

  @override
  String get defaultLocalSourceName => 'Apparaatbibliotheek (Standaard)';

  @override
  String get defaultBrowserDownloadTag => 'Browserdownload';

  @override
  String get folderHideInvalidPath => 'Ongeldig mappad';

  @override
  String get folderHideWebUnsupported =>
      'Zichtbaarheid in galerij kan niet worden gewijzigd op het web';

  @override
  String get folderHideSimulated =>
      'Als verborgen gemarkeerd (gesimuleerd buiten mobiel)';

  @override
  String get folderUnhideDone => 'Weer zichtbaar';

  @override
  String get folderHideCleared => 'Verborgen status gewist';

  @override
  String get folderHideNoNativeResult =>
      'Geen resultaat ontvangen van native bridge';

  @override
  String get folderHideIosHint =>
      'iOS ondersteunt .nomedia niet voor Foto\'s. Schakel App-vergrendeling (Face ID) in bij Instellingen.';

  @override
  String get folderHideRecorded => 'Verborgen map geregistreerd';

  @override
  String get folderUnhideRecorded => 'Record verborgen map verwijderd';

  @override
  String get folderHideFailed => 'Kon mapzichtbaarheid niet bijwerken';

  @override
  String llmTestConnected(String code) {
    return 'Verbonden (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Onverwachte status: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Verbinding mislukt: $error';
  }

  @override
  String get errNetworkOpenStream => 'Kan netwerkvideostream niet openen';

  @override
  String get errNetworkEmptyStream => 'Lege videostream';

  @override
  String errSmbConnectFailed(String detail) {
    return 'SMB-verbinding mislukt: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'SMB-verificatie mislukt. Controleer gebruiker en wachtwoord.';

  @override
  String get errSmbShareNotFound => 'SMB-share niet gevonden';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'WebDAV-verbinding mislukt: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'WebDAV-verificatie mislukt. Controleer gegevens of token.';

  @override
  String get errWebdavNotFound => 'WebDAV-pad niet gevonden (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'NFS-verbinding mislukt: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'NFS-mount mislukt. Controleer exportpad en rechten.';

  @override
  String get errSourceTimeout =>
      'Time-out. Controleer het netwerk of serveradres.';

  @override
  String errGenericFailed(String detail) {
    return 'Bewerking mislukt: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing Zoeken';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Bladwijzer verwijderd';

  @override
  String get brwBookmarkAdded => 'Toegevoegd aan bladwijzers';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Toegevoegd aan \"$folder\"';
  }

  @override
  String get brwSniffedTag => 'Gedetecteerd';

  @override
  String get brwSniffedSourceName => 'Gedetecteerde webvideo\'s';

  @override
  String get brwSavedToNetworkLib => 'Opgeslagen in Bibliotheek → Netwerk';

  @override
  String get brwDailyLimitTitle => 'Dagelijkse downloadlimiet bereikt';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'Gratis abonnement biedt $limit downloads/dag ($usedToday/$limit vandaag gebruikt), gereset om 00:00. Online afspelen en opslaan in Netwerk zijn onbeperkt. Upgrade naar Pro voor onbeperkte downloads.';
  }

  @override
  String get brwViewProBenefits => 'Bekijk Pro-voordelen';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Downloaden naar $target…';
  }

  @override
  String get brwViewProgress => 'Bekijk voortgang';

  @override
  String brwDownloadedTo(String target) {
    return 'Gedownload naar $target';
  }

  @override
  String get brwPlayNow => 'Afspelen';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Download onderbroken (hervat in Taken): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Chrome-bladwijzers exporteren';

  @override
  String get brwBookmarksExported =>
      'Bladwijzers geëxporteerd (compatibel met Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml => 'Chrome-bladwijzer-HTML gekopieerd';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Chrome / Edge-bladwijzer-HTML importeren';

  @override
  String get brwImportNoValidBookmarks =>
      'Geen geldige bladwijzers gevonden in bestand';

  @override
  String brwBookmarksImportedCount(String count) {
    return '$count nieuwe bladwijzers geïmporteerd';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Bladwijzers ($count)';
  }

  @override
  String get brwImportBtn => 'Importeren';

  @override
  String get brwExportChromeBtn => 'Exporteren';

  @override
  String brwAllCount(String count) {
    return 'Alle ($count)';
  }

  @override
  String get brwUngrouped => 'Zonder map';

  @override
  String get brwBookmarksEmpty =>
      'Nog geen bladwijzers. Tik op de ster in de adresbalk om een pagina op te slaan.';

  @override
  String get brwBookmarkFolderEmpty => 'Geen bladwijzers in deze map';

  @override
  String get brwMoveFolderTooltip => 'Verplaats naar map';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Geschiedenis ($count)';
  }

  @override
  String get brwClearAll => 'Alles wissen';

  @override
  String get brwHistoryEmpty => 'Nog geen browsegeschiedenis';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Eruda-fout: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Open eerst een webpagina om een script uit te voeren';

  @override
  String brwScriptRanOnPage(String name) {
    return '\"$name\" uitgevoerd op huidige pagina';
  }

  @override
  String get brwHome => 'Home';

  @override
  String get brwHomeSearchHint => 'Zoek of voer URL in';

  @override
  String get brwGoTooltip => 'Ga';

  @override
  String get brwFrequentSites => 'Snelkoppelingen';

  @override
  String get brwMyBookmarks => 'Mijn bladwijzers';

  @override
  String get brwManageExport => 'Beheren / Exporteren';

  @override
  String get brwNavBack => 'Terug';

  @override
  String get brwNavForward => 'Vooruit';

  @override
  String get brwStopLoading => 'Stoppen';

  @override
  String get brwMenuTooltip => 'Browsermenu';

  @override
  String get brwMenuBookmarks => 'Bladwijzers';

  @override
  String get brwMenuHistory => 'Geschiedenis';

  @override
  String get brwMenuDownloads => 'Downloads';

  @override
  String get brwMenuUserscripts => 'Userscripts';

  @override
  String get brwAdblockOn => 'Adblock: Aan';

  @override
  String get brwAdblockOff => 'Adblock: Uit';

  @override
  String get brwAddBookmark => 'Bladwijzer toevoegen';

  @override
  String get brwReloadPage => 'Herladen';

  @override
  String get brwBackToHome => 'Home';

  @override
  String get brwAddressBarHint => 'Voer URL of zoekterm in';

  @override
  String get brwUnbookmarkTooltip => 'Bladwijzer verwijderen';

  @override
  String get brwBookmarkTooltip => 'Pagina opslaan';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Downloaden ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Downloaden ($count): $title · $size';
  }

  @override
  String get brwView => 'Bekijken';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Laden mislukt: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Naar Home';

  @override
  String brwFoundVideosCount(String count) {
    return '$count video\'s gevonden';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '$count video\'s gedetecteerd';
  }

  @override
  String get brwProbingDurationSize => 'Duur en grootte controleren…';

  @override
  String get brwNoSniffedVideos =>
      'Nog geen downloadbare video\'s gedetecteerd';

  @override
  String get brwRenameFileTooltip => 'Bestand hernoemen';

  @override
  String get brwProbing => 'Analyseren…';

  @override
  String brwVariantHighest(String label) {
    return '$label (Beste)';
  }

  @override
  String get brwPlay => 'Afspelen';

  @override
  String get brwDownload => 'Downloaden';

  @override
  String get brwCustomFileNameTitle => 'Aangepaste bestandsnaam';

  @override
  String get brwDownloadFileNameLabel => 'Bestandsnaam (zonder extensie)';

  @override
  String get brwSelectedFileEmpty => 'Geselecteerd bestand is leeg';

  @override
  String brwScriptImported(String name) {
    return 'Script geïmporteerd: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Importeren mislukt: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Userscripts ($count)';
  }

  @override
  String get brwErudaTitle => 'Webdebugger (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Laadt op aanvraag via CDN (geen extra appgrootte)';

  @override
  String get brwRun => 'Uitvoeren';

  @override
  String get brwPasteUserscriptLabel =>
      'Plak JS-userscript (ondersteunt // ==UserScript==)';

  @override
  String get brwImportFile => 'Bestand importeren';

  @override
  String get brwAddScript => 'Script toevoegen';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Consolelogs ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Nog geen logs (uitvoer en fouten verschijnen hier)';

  @override
  String get brwEditScriptTitle => 'Script bewerken';

  @override
  String get brwScriptNameLabel => 'Scriptnaam';

  @override
  String get brwScriptMatchesLabel =>
      'URL-patronen (kommagescheiden, bijv. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'JS-code';

  @override
  String get brwNameLabel => 'Naam';

  @override
  String get brwFolderInputLabel => 'Map (leeg voor geen map)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Bladwijzermap verplaatsen';

  @override
  String get brwFolderNameInputLabel => 'Mapnaam (leeg voor geen map)';

  @override
  String get brwOpenWindowTitle => 'Venster openen';

  @override
  String get brwCloseWindowTooltip => 'Venster sluiten';

  @override
  String get feedModeSequential => 'Op volgorde';

  @override
  String get feedModeListLoop => 'Lijst herhalen';

  @override
  String get feedModeSingleLoop => 'Eén herhalen';

  @override
  String get feedModeShuffleNoRepeat => 'Willekeurig';

  @override
  String get feedModeSmartRecommend => 'Slimme keuze';

  @override
  String get feedModeUnwatchedRecommend => 'Niet gezien eerst';

  @override
  String get feedDefaultLocalSourceName => 'Apparaatbibliotheek (Standaard)';

  @override
  String get feedAiNotConfiguredTitle => 'AI niet ingesteld';

  @override
  String get feedAiNotConfiguredContent =>
      'AI is nog niet ingesteld. Configureer het eerst in Instellingen.';

  @override
  String get feedAiGoToSettingsBtn => 'Open Instellingen';

  @override
  String get feedIntroTitle => 'Snelle tips';

  @override
  String get feedIntroContent =>
      '· Houd lang ingedrukt om Feedbronnen (tot lokale of NAS-mappen), snelheid, details, helderheid en 200% volume te kiezen.\n· Houd vast om te versnellen en schuif naar het slotje onderaan om te vergrendelen.';

  @override
  String get feedIntroDontShowAgain => 'Niet meer tonen';

  @override
  String get feedIntroConfirm => 'OK';

  @override
  String get feedLocalCacheDeleted => 'Lokale cache verwijderd';

  @override
  String get feedLocalCacheStarted => 'Op achtergrond lokaal cachen';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'Al permanent opgeslagen op apparaat';

  @override
  String get feedPromotingCacheToDownload =>
      'Cache opslaan als permanente download…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Opgeslagen in $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Opslaan mislukt. Probeer opnieuw.';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Permanent downloaden naar $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Hervat op $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'AI slimme keuzes';

  @override
  String get feedProSmartRecommendDesc =>
      'AI slimme keuzes is een Pro-functie. Op volgorde, Herhalen en Willekeurig blijven gratis.';

  @override
  String get feedProAiEnrichTitle => 'AI-beeldtags';

  @override
  String get feedProAiEnrichDesc =>
      'Multimodale AI-keyframe-tags zijn Pro. Handmatige tags en lokale .nfo blijven gratis.';

  @override
  String get feedCastSystemHint =>
      'Open Draadloos scherm / Mirroring in systeeminstellingen om te casten';

  @override
  String get feedAiEnriching => 'Analyseren en tags genereren…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source klaar: $count tags gemaakt';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Analyse mislukt: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Definitief verwijderen?';

  @override
  String feedDeletePermanentContent(String title) {
    return '\"$title\" definitief verwijderen? Externe SMB-verwijderingen omzeilen de Prullenbak en zijn onomkeerbaar.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Altijd verwijderen';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'Bestand ontbreekt; record opgeruimd: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Verwijderen mislukt: bestand ontbreekt of geen toegang';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Definitief verwijderd: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Verwijderen mislukt: $error';
  }

  @override
  String get feedTrashCanceled => 'Geannuleerd. Video is niet verplaatst.';

  @override
  String feedTrashFailed(String error) {
    return 'Naar Prullenbak mislukt: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Naar Prullenbak: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Ongedaan maken mislukt: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Verwijderd uit Favorieten';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Traag netwerk (~$speed). Houd vast om te cachen.';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Traag netwerk. Gebruik een snellere verbinding of houd vast om te cachen.';

  @override
  String get feedVideoLoadFailed => 'Kan video niet laden';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Kan video niet laden: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Kan netwerkvideo niet afspelen. Controleer verbinding of server.';

  @override
  String get feedReloadVideo => 'Herladen';

  @override
  String get feedUnlockScreenTooltip => 'Scherm ontgrendelen';

  @override
  String get feedLockScreenTooltip => 'Scherm vergrendelen';

  @override
  String get feedSpeedLabel => 'Snelheid';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'AI-tip · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Geen afspeelbare video\'s';

  @override
  String get feedSourceSummaryAll => 'Alle video\'s (Lokaal + Netwerk)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Aangepast (niets gekozen)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Aangepast ($sources bronnen · $folders mappen)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Aangepast ($count bronnen)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Aangepast: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Aangepast: $names +$count';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Hoofdmap)';

  @override
  String get feedSourceSheetTitle => 'Feedbronnen';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Bronnen en mappen ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Alles wissen';

  @override
  String get feedSourceNoConfigured =>
      'Nog geen bronnen ingesteld. Ga naar Bibliotheek om te scannen of een bron toe te voegen.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · Alle mappen';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count mappen gekozen';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Mappen samenvouwen';

  @override
  String get feedSourceExpandFoldersTooltip => 'Kies mappen uit boom';

  @override
  String get feedSourceCollapseAll => 'Alles samenvouwen';

  @override
  String get feedSourceExpandAll => 'Alles uitvouwen';

  @override
  String get feedSourceRestoreAllFolders => 'Alle mappen herstellen';

  @override
  String get feedOptFavoriteTapToCancel => 'Tik om te verwijderen';

  @override
  String get feedOptNotFavorited => 'Niet opgeslagen';

  @override
  String get feedOptAiEnrichTitle => 'AI-analyse / Tags';

  @override
  String get feedOptCachedDeleteTitle => 'In cache · Cache verwijderen';

  @override
  String get feedOptCacheToLocalTitle => 'Lokaal cachen';

  @override
  String get feedOptCachedBadge => 'In cache';

  @override
  String get feedOptTempCleanableBadge => 'Tijdelijk';

  @override
  String get feedOptDownloadedTitle => 'Opgeslagen in Galerij';

  @override
  String get feedOptDownloadingTitle => 'Opslaan in Galerij…';

  @override
  String get feedOptPromoteCacheTitle => 'Cache permanent bewaren';

  @override
  String get feedOptDownloadPermanentTitle =>
      'Downloaden naar Galerij (Permanent)';

  @override
  String get feedOptDownloadedBadge => 'Opgeslagen';

  @override
  String get feedOptDownloadingBadge => 'Downloaden';

  @override
  String get feedOptQuickPromoteBadge => 'Direct';

  @override
  String get feedOptExemptCleanBadge => 'Beschermd';

  @override
  String get feedOptVideoDetailsTitle => 'Videodetails';

  @override
  String get feedOptVideoDetailsTrailing => 'Codec / Res / Bitrate';

  @override
  String get feedOptBrightnessTitle => 'Helderheid';

  @override
  String get feedOptResetDefault => 'Resetten';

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
  String get feedOptVideoFitTitle => 'Beeldverhouding';

  @override
  String get feedOptVideoZoomTitle => 'Beeldzoom';

  @override
  String get feedOptPlaybackOrderTitle => 'Volgorde';

  @override
  String get feedOptCastTitle => 'Casten';

  @override
  String get feedOptCastTrailing => 'Draadloos scherm';

  @override
  String get feedOptAudioOnlyTitle => 'Audiomodus';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Aan (tik om te stoppen)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Achtergrondaudio';

  @override
  String get feedOptClearScreenTitle => 'Schone weergave';

  @override
  String get feedOptRotateScreenTitle => 'Scherm draaien';

  @override
  String get feedOptClearScreenOffTrailing => 'Verberg knoppen en tekst';

  @override
  String get feedDetailsSourceLocal => 'Lokale bibliotheek';

  @override
  String get feedDetailsSourceSmb => 'SMB-share';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'NFS-share';

  @override
  String get feedDetailsSourceRemoteFeed => 'Externe feed / Stream';

  @override
  String get feedDetailsSourceScript => 'Extensiebron';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Video $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Audio $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Titel';

  @override
  String get feedDetailsFieldContainer => 'Container';

  @override
  String get feedDetailsFieldVideoCodec => 'Videocodec';

  @override
  String get feedDetailsFieldAudioCodec => 'Audiocodec';

  @override
  String get feedDetailsFieldResolution => 'Resolutie';

  @override
  String get feedDetailsFieldFps => 'Framerate';

  @override
  String get feedDetailsFieldBitrate => 'Bitrate';

  @override
  String get feedDetailsFieldDuration => 'Duur';

  @override
  String get feedDetailsFieldSize => 'Bestandsgrootte';

  @override
  String get feedDetailsFieldSource => 'Bron';

  @override
  String get feedDetailsFieldPath => 'Pad / URL';

  @override
  String get feedSpeedPickerTitle => 'Snelheid';

  @override
  String get feedSpeedNormal1x => '1.0x Normaal';

  @override
  String get feedZoomRestoredToast => 'Zoom gereset';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Zoom $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Snelheid terug naar 1x';

  @override
  String get feedSpeedLocked2xToast => 'Vergrendeld op 2x';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Snelheid: $speed';
  }

  @override
  String get feedZoomResetButton => 'Resetten';

  @override
  String get feedDeleteReleaseConfirm => 'Laat los om te verwijderen';

  @override
  String get feedDeleteSlideInHint => 'Schuif om te verwijderen';

  @override
  String get feedSpeedReleaseRestore1x => 'Laat los voor 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Laat los om 2x te vergrendelen';

  @override
  String get feedSpeedSlideDownLock2x => 'Omlaag om 2x te vergrendelen';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Schuif · Laat los voor $speed';
  }

  @override
  String get setFavIconTitle => 'Favorietpictogram';

  @override
  String get setFavIconBuiltinSection => 'Ingebouwde pictogrammen';

  @override
  String get setFavIconCustomSection => 'Eigen pictogram';

  @override
  String get setFavIconCustomFeatureName => 'Eigen favorietpictogram';

  @override
  String get setFavIconCustomProDesc =>
      'Een eigen afbeelding als favorietpictogram is Pro. Ingebouwde pictogrammen blijven gratis.';

  @override
  String get setFavIconWebUnsupported =>
      'Afbeeldingen importeren wordt op het web niet ondersteund';

  @override
  String get setFavIconPickerTitle => 'Kies eigen pictogram';

  @override
  String get setFavIconImportedSnack => 'Eigen pictogram toegepast';

  @override
  String get setFavIconImportRowTitle => 'Importeren uit Foto\'s (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Eigen pictogram actief · Tik om te vervangen';

  @override
  String get setFavIconImportEmptySub => 'Transparante PNG aanbevolen';

  @override
  String get setFavIconClearRestore => 'Eigen pictogram wissen';

  @override
  String get setFavIconDisplayModeSection => 'Weergavemodus';

  @override
  String get setFavIconHiddenSub =>
      'Verbergt de knop in de speler; status blijft in menu en dubbele tik';

  @override
  String get setGestureTitle => 'Gebaren';

  @override
  String get setGesturePortraitSection => 'Portret-feed';

  @override
  String get setGestureLandscapeSection => 'Liggend volledig scherm';

  @override
  String get setGestureVerticalSection => 'Verticaal vegen (Li / Re 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'Helderheid links';

  @override
  String get setGestureLeftBrightnessSub =>
      'Veeg omhoog/omlaag op linker kwart (5%–100%)';

  @override
  String get setGestureRightVolumeTitle => 'Volume rechts';

  @override
  String get setGestureRightVolumeSub =>
      'Veeg omhoog/omlaag op rechter kwart (0%–200%)';

  @override
  String get setGestureEdgeSection => 'Rand lang indrukken (Klassiek · 1/4)';

  @override
  String get setGestureLeftEdgeTitle => 'Linkerrand';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Actie linkerrand';

  @override
  String get setGestureRightEdgeTitle => 'Rechterrand';

  @override
  String get setGestureRightEdgeSheetTitle => 'Actie rechterrand';

  @override
  String get setGestureQuickBothVariable => 'Beide multisnelheid';

  @override
  String get setGestureQuickBothFixed2x => 'Beide vast 2x';

  @override
  String get setGestureSpeedBarSection => 'Stijl snelheidsbalk';

  @override
  String get setGestureClassicTitle => 'Klassiek vegen';

  @override
  String get setGestureClassicSub =>
      'Tik pauze/afspelen · Dubbel favoriet · Vasthouden menu';

  @override
  String get setGestureDouyinTitle => 'Korte-videomodus';

  @override
  String get setGestureDouyinSub =>
      'Tik wisselt UI · Dubbel pauze/afspelen · Vasthouden snelheid';

  @override
  String get setVideoFitTitle => 'Beeldverhouding en schaal';

  @override
  String get setVideoFitLandscapeSection => 'Liggend (Aanbevolen: Vullen)';

  @override
  String get setVideoFitPortraitSection => 'Staand (Aanbevolen: Passend)';

  @override
  String get setVideoFitContainTitle => 'Passend (Originele verhouding)';

  @override
  String get setVideoFitContainSub =>
      'Toont het hele beeld; soms zwarte balken';

  @override
  String get setVideoFitCoverTitle => 'Scherm vullen (Bijsnijden)';

  @override
  String get setVideoFitCoverSub =>
      'Schaalt om balken te verwijderen met lichte randbijsnijding';

  @override
  String get setVideoFitFillTitle => 'Uitrekken (Exacte passing)';

  @override
  String get setVideoFitFillSub =>
      'Vult zonder bijsnijden; kan verhouding licht vervormen';

  @override
  String get setNetFeedTitle => 'Feeds en WebDAV';

  @override
  String get setNetFeedSavedSnack => 'Feed- en WebDAV-instellingen opgeslagen';

  @override
  String get setNetFeedIntro =>
      'Stel standaardheaders en verversintervallen in voor M3U/JSON-feeds. Bronnen kunnen dit overschrijven.';

  @override
  String get setNetFeedUaLabel => 'Standaard User-Agent (optioneel)';

  @override
  String get setNetFeedRefererLabel => 'Standaard Referer (optioneel)';

  @override
  String get setNetFeedRefreshTitle => 'Automatisch vernieuwen';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Controleer elke $hours uur op updates';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '${hours}u';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '${days}d';
  }

  @override
  String get setNetCacheTitle => 'Netwerkcache';

  @override
  String get setNetCacheThumbClearedSnack => 'Miniatuurcache gewist';

  @override
  String get setNetCacheClearedSnack => 'Netwerkvideocache gewist';

  @override
  String get setNetCacheStrategySheetTitle => 'Cachebeleid';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'Netwerkcovers ophalen';

  @override
  String get setNetCacheRetentionSheetTitle => 'Cachebewaartijd';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Miniatuurlimiet';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Voorbeeldsubmappen bijgewerkt. Scan netwerk opnieuw.';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Cachelimiet';

  @override
  String get setNetCacheIosLocTitle => 'iOS-downloadlocatie';

  @override
  String get setNetCacheStorageSection => 'Opslag en opschonen';

  @override
  String get setNetCacheUsageTitle => 'Netwerkvideocache';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return 'In gebruik $size ($count video\'s) · Limiet $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Cachetaken en voortgang';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count actief';
  }

  @override
  String get setNetCacheTasksViewList => 'Bekijk lijst';

  @override
  String get setNetCachePolicySection => 'Auto-cache en bewaren';

  @override
  String get setNetCacheStrategyTitle => 'Cachetrigger';

  @override
  String get setNetCacheRetentionTitle => 'Bewaartijd';

  @override
  String get setNetCacheMaxSizeTitle => 'Cachelimiet';

  @override
  String get setNetCacheThumbPolicyTitle => 'Netwerkcovers';

  @override
  String get setNetCacheSidecarTitle => 'Voorkeur voor NAS-voorbeelden';

  @override
  String get setNetCacheSidecarSub =>
      'Zoekt gelijknamige afbeeldingen in de map of submappen vóór extraheren';

  @override
  String get setNetCacheRemoteFolderTitle => 'Voorbeeldsubmappen';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'In gebruik $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Kommagescheiden mapnamen. Overeenkomende JPG/PNG/WebP hebben voorrang.';

  @override
  String get setNetCacheRestoreDefault => 'Standaard herstellen';

  @override
  String get setPlaybackTitle => 'Afspelen en weergave';

  @override
  String get setPlaybackImmersiveSection => 'Volledig scherm';

  @override
  String get setPlaybackImmersiveTitle => 'Statusbalk verbergen bij video';

  @override
  String get setPlaybackImmersiveSub =>
      'Verbergt klok en batterij; veeg vanaf bovenrand om te kijken';

  @override
  String get setPlaybackAutoClearSection =>
      'UI automatisch verbergen (Klassiek)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Verbergt knoppen en tabs na inactiviteit. Tik om terug te brengen.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Eigen vertraging';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Vertraging verbergen';

  @override
  String get setPlaybackAutoClearDelayHint => 'bijv. 3';

  @override
  String get setPlaybackSecondsSuffix => 's';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'Bereik: 1–600 seconden (standaard 3s)';

  @override
  String get setPlaybackHideBottomBarTitle => 'Onderste tabs verbergen in Feed';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Verbergt de 4 tabs in Feed zodat swipen rustiger blijft';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Onderste tabs tonen bij';

  @override
  String get setPlaybackWakeBackOnly => 'Alleen Terug-knop';

  @override
  String get setPlaybackWakeTapOrBack => 'Tik of Terug-knop';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Tikken om te pauzeren houdt tabs verborgen; druk Terug om te tonen.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Tikken voor bediening of Terug drukken toont de 4 tabs.';

  @override
  String get setPlaybackAutoResumeSection => 'Automatisch hervatten';

  @override
  String get setPlaybackAutoResumeTitle => 'Hervat laatste positie';

  @override
  String get setPlaybackAutoResumeSub =>
      'Springt automatisch naar waar je gebleven was';

  @override
  String get setPlaybackResumeMinLabel => 'Minimale videolengte';

  @override
  String get setPlaybackMinutesSuffix => 'min';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = geen minimum (standaard ≥ 3 min om korte clips over te slaan)';

  @override
  String get setPlaybackResumeToastTitle => 'Melding tonen bij hervatten';

  @override
  String get setPlaybackResumeToastSub =>
      'Toont kort \"Hervat op XX:XX\" rechtsonder';

  @override
  String get setPlaybackResumeSafeRule =>
      'Regel: hervat pas na ≥ 10s gekeken en ≥ 15s over (< 95%).';

  @override
  String get setPlaybackInfoSection => 'Info op scherm';

  @override
  String get setPlaybackResBadgeTitle => 'Resolutiebadge';

  @override
  String get setPlaybackResBadgeSub =>
      'Toont resolutie (bijv. 1920 x 1080) 3s bovenaan bij starten';

  @override
  String get setPlaybackZoomResetTitle => 'Zoom-resetknop';

  @override
  String get setPlaybackZoomResetSub =>
      'Toont Reset bij inzoomen; twee vingers tikken reset ook';

  @override
  String get setPlaybackVisualSection => 'Weergave en iconen';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Staand $portrait · Liggend $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'Downloadlink gekopieerd. Open in je browser.';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Nieuwe versie $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Huidig: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Nieuwe versie beschikbaar. Installeer eroverheen om bibliotheek, tags en bladwijzers te behouden.';

  @override
  String get setUpdateIgnoreBtn => 'Negeren';

  @override
  String get setUpdateLaterBtn => 'Later';

  @override
  String get setUpdateNowBtn => 'Bijwerken';

  @override
  String get setUpdateCheckFailedTitle => 'Updatecontrole mislukt';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nProbeer later opnieuw, of download via GitHub Releases / mirror of QQ-groepsbestanden.';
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
      'Kan systeeminstaller niet openen. Download en installeer via de browser.';

  @override
  String get setUpdateDownloadingPct => 'Downloaden…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return '$tag downloaden';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Installatierechten nodig';

  @override
  String get setUpdateDlFailedTitle => 'Update downloaden mislukt';

  @override
  String get setUpdateNeedsPermBody =>
      'APK is gedownload.\n\nSta AIxPlayer toe onbekende apps te installeren en tik op Opnieuw installeren.';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nJe kunt de downloadpagina ook in de browser openen.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Netwerkfout';

  @override
  String get setUpdateRetryInstallBtn => 'Opnieuw installeren';

  @override
  String get setStatsTitle => 'Kijkstatistieken en inzichten';

  @override
  String get setStatsPeriodDay => 'Dag';

  @override
  String get setStatsPeriodWeek => 'Week';

  @override
  String get setStatsPeriodMonth => 'Maand';

  @override
  String get setStatsPeriodYear => 'Jaar';

  @override
  String get setStatsPeriodCustom => 'Aangepast';

  @override
  String get setStatsWindowAll => 'Altijd';

  @override
  String setStatsWindowYear(String year) {
    return '$year';
  }

  @override
  String get setStatsWindowCustom => 'Eigen bereik';

  @override
  String get setStatsAdvFilterTitle => 'Geavanceerd datumfilter';

  @override
  String get setStatsQuickRanges => 'Snel kiezen';

  @override
  String get setStatsYesterday => 'Gisteren';

  @override
  String get setStatsLast7Days => 'Laatste 7 dagen';

  @override
  String get setStatsLast30Days => 'Laatste 30 dagen';

  @override
  String get setStatsLastMonth => 'Vorige maand';

  @override
  String get setStatsLastYear => 'Vorig jaar';

  @override
  String get setStatsDatePickerHelp => 'Selecteer een datumbereik';

  @override
  String get setStatsCustomRangeBtn => 'Aangepast datumbereik';

  @override
  String get setStatsDurZeroMin => '0 min';

  @override
  String setStatsDurMin(String mins) {
    return '$mins min';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours u';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours u $mins min';
  }

  @override
  String get setStatsAdvFilterTooltip =>
      'Geavanceerd filter (eigen datumbereik)';

  @override
  String get setStatsPeriodHint =>
      'Gegroepeerd op laatst bekeken · Tik op datum voor filter';

  @override
  String get setStatsHeroAllLabel => 'Geschatte totale kijktijd';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Kijktijd ($period)';
  }

  @override
  String get setStatsMetricPlays => 'Weergaven';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Gem. voltooid';

  @override
  String get setStatsMetricFavRatio => 'Favorieten';

  @override
  String get setStatsRankTitle => 'Topvideo\'s (Tik om te spelen)';

  @override
  String get setStatsRankRewatched => 'Meest herhaald';

  @override
  String get setStatsRankLongest => 'Langst bekeken';

  @override
  String get setStatsRankRecent => 'Recent bekeken';

  @override
  String get setStatsRankEmptyAll =>
      'Nog geen kijkgeschiedenis. Bekijk wat video\'s voor statistieken.';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'Geen geschiedenis in $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'Topvideo\'s';

  @override
  String get setStatsLibraryTitle => 'Bibliotheekoverzicht';

  @override
  String get setStatsNetworkLibLabel => 'Netwerk (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count video\'s · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Topcategorieën';

  @override
  String get setStatsCatRankSub =>
      'Gewogen op weergaven, voltooiing en favorieten';

  @override
  String get setStatsCatRankEmpty =>
      'Nog onvoldoende kijk- en categoriegegevens';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% match';
  }

  @override
  String get setStatsTagRankTitle => 'Top 8 tags';

  @override
  String get setStatsTagRankEmpty => 'Nog geen geschiedenis met tags';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Zonder groep';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '$plays× · $watch · $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'PIN opslaan mislukt. Controleer rechten van veilige opslag.';

  @override
  String get setPinSavedSnack => 'PIN versleuteld en App-vergrendeling aan';

  @override
  String get setLlmTestingStatus => 'Verbinding testen…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'Je bent up-to-date ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'Netwerkfout. Probeer later opnieuw.';

  @override
  String get setLangSectionTop20 => 'Populaire talen (Top 20)';

  @override
  String get setLangSectionExtended => 'Meer talen (Uitgebreid)';

  @override
  String get setGestureShortClassic => 'Klassiek';

  @override
  String get setGestureShortDouyin => 'Korte video';

  @override
  String get setStartupTabTitle => 'Starttabblad';

  @override
  String setStartupTabSub(String tab) {
    return 'Standaardtab bij openen: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Alle video\'s (Lokaal + Netwerk)';

  @override
  String get setFeedSourceCustomEmpty => 'Aangepast (niets gekozen)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Aangepast ($sources bronnen · $folders mappen)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Aangepast ($sources bronnen)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Aangepast: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Aangepast: $names +$count';
  }

  @override
  String get setAiHelpTitle => 'Ondersteunde protocollen & modellen';

  @override
  String get setAiHelpS1Title => '1. API-protocol';

  @override
  String get setAiHelpS1Body =>
      'Gebruikt OpenAI-compatibele Chat Completions:\n• Test: GET <Base URL>/models\n• Analyse / Zoeken / Tips: POST <Base URL>/chat/completions\n• Auth: Authorization: Bearer <API Key> (optioneel lokaal)';

  @override
  String get setAiHelpS2Title => '2. Modelvereiste (Belangrijk)';

  @override
  String get setAiHelpS2Body =>
      'Beeldanalyse stuurt image_url (data:image/jpeg;base64,...), dus een vision-/multimodaal model is vereist. Tekstmodellen werken alleen voor zoeken en tips.';

  @override
  String get setAiHelpS3Title => '3. Voorbeelden Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (lokaal/LAN): http://192.168.1.100:11434/v1\n  Vision-modellen: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (Gemini-compatibel):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Andere compatibele API\'s (vLLM, OpenAI, OpenRouter, enz.): Base URL eindigend op /v1, API-sleutel en vision-model.';

  @override
  String get setAiHelpS4Title => '4. Privacy';

  @override
  String get setAiHelpS4Body =>
      'Frames en metadata gaan pas weg als je AI-analyse, zoeken of tips start. LAN-endpoints sturen niets naar internet.';

  @override
  String setThemeLockedFeatureName(String name) {
    return '$name-thema';
  }

  @override
  String get setThemeLockedProDesc =>
      'Gratis versie bevat 3 thema\'s (iOS Donker, iOS Licht, Aurora Cyaan). De overige 7 thema\'s zijn Pro.';

  @override
  String get setSectionAdvanced => 'Geavanceerd';

  @override
  String get setAutoPlayEnterFeedTitle => 'Auto-afspelen bij openen Feed';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Indien uit, blijft de Feed gepauzeerd om onverwacht geluid te voorkomen';

  @override
  String get setFeedSourceTitle => 'Feedbronnen';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Staand $portrait · Liggend $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Volledig · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Verberg $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Hervat ≥${min}m';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Altijd hervatten';

  @override
  String get setPlaybackResumeOffShort => 'Hervatten uit';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'Gebruik $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Netwerkbronnen & scripts';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'M3U/JSON-headers · ververs elke ${hours}u';
  }

  @override
  String get setSectionStats => 'Statistieken & voorkeuren';

  @override
  String get setStatsEntryTitle => 'Kijkstatistiekenrapport';

  @override
  String get setStatsEntrySub => 'Kijktijd, voltooiing, categorieën en tags';

  @override
  String get setStatsProFeatureName => 'Kijkstatistiekenrapport';

  @override
  String get setStatsProDesc =>
      'Totale kijktijd, voorkeursranglijsten en bibliotheekanalyse zijn Pro.';

  @override
  String get setAiHelpEntrySub =>
      'OpenAI-protocollen, vision-eisen en URL-voorbeelden';

  @override
  String get setAiModelLabel => 'Modelnaam';

  @override
  String get setAiApiKeyLabel => 'API-sleutel (optioneel)';

  @override
  String get setAiTmdbKeyLabel =>
      'TMDB API-sleutel (optioneel · posters & tags)';

  @override
  String get setAiTmdbKeyHint => 'Leeg: eerst lokale .nfo, dan AI';

  @override
  String get setAiStrategyTitle => 'AI-tagbeleid';

  @override
  String get setAiCategoryMgrTitle => 'Categorieën en tags';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats categorieën · $tags AI-tags (batch mogelijk)';
  }

  @override
  String get setSectionCommunityPro => 'Community & Pro-licentie';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · Actief';

  @override
  String get setProActivateTileTitle => 'AIxPlayer Pro activeren';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (ID $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Voer offline sleutel in (AIX-...) voor alle Pro-functies';

  @override
  String get setQqGroupTitle => 'AIxPlayer QQ-groep';

  @override
  String setQqGroupSub(String group) {
    return 'Groep: $group (hulp, feedback & Pro-sleutels)';
  }

  @override
  String get setVersionLoading => 'Versie lezen…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (Debug)';

  @override
  String get setLicenseFree => 'Gratis';

  @override
  String get setAppVersionTitle => 'App-versie';

  @override
  String get setVersionCopiedSnack => 'Versie en omgevingsinfo gekopieerd';

  @override
  String get setCheckUpdateTitle => 'Controleren op updates';

  @override
  String get setCheckUpdateChecking => 'Zoeken naar nieuwste versie…';

  @override
  String get setCheckUpdateIdle => 'Automatisch stil; handmatig met melding';

  @override
  String get setPinDialogTitle => 'Privacy-PIN instellen';

  @override
  String get setPinDialogLabel => 'Voer 4–6 cijfers in';

  @override
  String get setPinDialogMinErr => 'Voer minimaal 4 cijfers in';

  @override
  String get libSizeFilterLabel => 'Grootte';

  @override
  String get libSizeUnlimited => 'Alle';

  @override
  String get libSizeFilterTitle => 'Filteren op bestandsgrootte';

  @override
  String get libSizeRangeInvalid => 'Ongeldig bereik';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '$matched / $total gevonden';
  }

  @override
  String get libSizeQuickRanges => 'Voorinstellingen';

  @override
  String get libSizeDragToAdjust => 'Sleep om aan te passen';

  @override
  String get libSizeNoLimit => 'Geen limiet';

  @override
  String get libSizeExactInputHint => 'Exacte waarde (leeg = onbeperkt)';

  @override
  String get libSizeMin => 'Min';

  @override
  String get libSizeMax => 'Max';

  @override
  String get libSizeMinGreaterThanMax => 'Min mag niet groter zijn dan Max';

  @override
  String get libSizeIncludeUnknown => 'Onbekende groottes meenemen';

  @override
  String get libSizeIncludeUnknownSub =>
      'Behoud items met grootte 0 bij filteren';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Toepassen ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Toepassen (Alle)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | $count×';
  }

  @override
  String libColdExportCopied(String count) {
    return '$count paden gekopieerd voor H.265-transcodering';
  }

  @override
  String get libColdConfirmMoveTitle => 'Naar Prullenbak?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '$count video\'s geselecteerd ($size).\nJe kunt ze nog herstellen uit de Prullenbak. Doorgaan?';
  }

  @override
  String get libColdConfirmMoveBtn => 'Verplaatsen';

  @override
  String get libColdConfirmEmptyTitle => 'Prullenbak legen?';

  @override
  String get libColdConfirmEmptyBody =>
      'Alle video\'s in de Prullenbak worden definitief verwijderd. Onomkeerbaar.';

  @override
  String get libColdEmptyConfirmBtn => 'Definitief legen';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '$selected / $total geselecteerd ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Geen grote onbekeken video\'s. Opslag ziet er goed uit!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · $count× · $path';
  }

  @override
  String get libDupNoneFound => 'Geen duplicaten gevonden';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '$exact exacte groepen (bespaar $reclaim) · $suspected gelijkend';
  }

  @override
  String get libDupSelectExtras => 'Extra\'s selecteren';

  @override
  String get libDupEmptyState => 'Top! Geen dubbele video\'s gedetecteerd.';

  @override
  String get libDupExactBadge => 'Exact';

  @override
  String get libDupSuspectedBadge => 'Gelijkend';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count kopieën';
  }

  @override
  String get libDupRecommendedKeep => 'Bewaren';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · $count× · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Opslag opschonen';

  @override
  String get libColdEmptyTrashBtn => 'Prullenbak legen';

  @override
  String libCleanupTabCold(String count) {
    return 'Groot & oud ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Duplicaten ($count)';
  }

  @override
  String get libColdExportBtn => 'Lijst exporteren';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'Prullenbak ($count)';
  }

  @override
  String get libFolderGoUp => 'Niveau omhoog';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos video\'s · $subs mappen · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos video\'s · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Alleen app';

  @override
  String get libFolderActions => 'Mapacties';

  @override
  String get libFolderOpen => 'Map openen';

  @override
  String get libFolderPlayAll => 'Alles afspelen';

  @override
  String get libFolderUnhideMenu => 'Tonen (in Galerij)';

  @override
  String get libFolderHideMenu => 'Vergrendelen & verbergen (Alleen app)';

  @override
  String get libAiSearchEx1 => 'Favorieten die ik recent keek';

  @override
  String get libAiSearchEx2 => 'Sci-fi of actie langer dan 10 min';

  @override
  String get libAiSearchEx3 => 'Grappige NAS-clips voor de lunch';

  @override
  String get libAiSearchEx4 => 'HD-strand- of reisvideo\'s';

  @override
  String libAiSearchFailed(String error) {
    return 'AI-zoekopdracht mislukt: $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'Alle video\'s in dit bereik zijn geïndexeerd';

  @override
  String libAiSearchBackfillDone(String count) {
    return '$count video\'s geïndexeerd';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Indexeren onderbroken: $error';
  }

  @override
  String get libAiSearchTitle => 'AI semantisch zoeken';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Afspelen ($count)';
  }

  @override
  String get libAiSearchHint => 'Beschrijf wat je wilt kijken…';

  @override
  String get libAiSearchSubmit => 'Zoeken';

  @override
  String get libAiSearchScopeAll => 'Alles';

  @override
  String get libAiSearchScopeLocal => 'Lokaal';

  @override
  String get libAiSearchScopeNetwork => 'Netwerk (NAS)';

  @override
  String get libAiSearchTryLabel => 'Probeer eens:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'AI-intentie · $count resultaten';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Offline intentie · $count resultaten';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Stil indexeren ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count video\'s hebben nog geen samenvatting/tags';
  }

  @override
  String get libAiSearchBackfillBtn => 'Volgende 10 indexeren';

  @override
  String get libAiSearchEmpty =>
      'Geen resultaten. Probeer anders te zoeken of meer te indexeren.';

  @override
  String get libBadgeLocal => 'Lokaal';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Definitief opgeslagen in $dest';
  }

  @override
  String get libCachePromoteFailed =>
      'Opslaan mislukt. Cachebestand ontbreekt mogelijk.';

  @override
  String get libCacheTasksTitle => 'Downloads & cache';

  @override
  String get libCacheClearFinished => 'Voltooide wissen';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Downloads ($total) · $active actief';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Downloads ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Cache ($total) · $active actief';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Cache ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Alle ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Actief ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Klaar ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Nog geen permanente downloads\nOpgeslagen in Movies/AIxPlayer en uitgesloten van opruimen';

  @override
  String get libCacheEmptyDownloadsActive => 'Geen actieve downloads';

  @override
  String get libCacheEmptyDownloadsCompleted => 'Geen voltooide downloads';

  @override
  String get libCacheEmptyCachesAll =>
      'Nog geen tijdelijke caches\nSpeel een netwerkvideo af of tik op Lokaal cachen';

  @override
  String get libCacheEmptyCachesActive => 'Geen actieve cachetaken';

  @override
  String get libCacheEmptyCachesCompleted => 'Geen voltooide cachetaken';

  @override
  String get libCacheStatusQueued => 'In wachtrij…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'Gedownload $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Gepauzeerd · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Gepauzeerd · $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Klaar · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Geannuleerd';

  @override
  String libCacheStatusFailed(String error) {
    return 'Mislukt: $error';
  }

  @override
  String get libCacheUnknownError => 'Onbekende fout';

  @override
  String get libCacheTooltipPause => 'Pauzeren';

  @override
  String get libCacheTooltipResume => 'Hervatten';

  @override
  String get libCacheTooltipCancel => 'Annuleren';

  @override
  String get libCacheTooltipDeleteTask => 'Taak verwijderen';

  @override
  String get libCacheTooltipPromote => 'Permanent opslaan';

  @override
  String get libCacheTooltipPlayDownload => 'Download afspelen';

  @override
  String get libCacheTooltipPlayCache => 'Cache afspelen';

  @override
  String get libTagBatchCreateCatsTitle => 'Categorieën in batch maken';

  @override
  String get libTagBatchCreateCatsSub =>
      'Scheid met komma\'s of nieuwe regels:';

  @override
  String get libTagBatchCreateCatsHint =>
      'bijv. Genre, Stijl, Cast\nof één per regel';

  @override
  String get libTagCreateAction => 'Maken';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '$count categorieën gemaakt';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Tags toevoegen aan \"$category\"';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Scheid met komma\'s, # of regels (tags in andere categorieën verhuizen):';

  @override
  String get libTagBatchAddToCatHint =>
      'bijv. Actie, Sci-Fi, Mysterie\nof #Drama #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '$count tags toegevoegd aan \"$category\"';
  }

  @override
  String get libTagRenameCatTitle => 'Categorie hernoemen';

  @override
  String get libTagCatNameLabel => 'Categorienaam';

  @override
  String libTagPickColorTitle(String category) {
    return 'Kies kleur voor \"$category\"';
  }

  @override
  String get libTagApplyTplTitle => 'Sjabloon toepassen';

  @override
  String get libTagAiGenTplBtn => 'AI-generatie';

  @override
  String get libTagTplMergeTitle => 'Samenvoegen met bestaand (Aanbevolen)';

  @override
  String get libTagTplMergeOnSub =>
      'Behoudt huidige categorieën en tags; voegt alleen ontbrekende toe';

  @override
  String get libTagTplMergeOffSub =>
      'Vervangt huidige eigen categorieën door het gekozen sjabloon';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Sjabloon \"$title\" toegepast';
  }

  @override
  String get libTagTplApplyBtn => 'Toepassen';

  @override
  String get libTagAiGenTplProName => 'AI-sjabloongenerator';

  @override
  String get libTagAiGenTplProDesc =>
      'Categoriesjablonen genereren met AI is Pro. Ingebouwde sjablonen blijven gratis.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return '$count categorieën gemaakt en samengevoegd';
  }

  @override
  String get libTagNeedAtLeastOneCat => 'Maak eerst minstens één categorie';

  @override
  String libTagMoveSelectedTitle(String count) {
    return '$count geselecteerde tags verplaatsen naar';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count tags';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '$count tags verplaatst';
  }

  @override
  String get libTagNeedTwoToMerge =>
      'Selecteer minimaal 2 tags om samen te voegen';

  @override
  String libTagMergedSnack(String count, String target) {
    return '$count tags samengevoegd tot #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Geselecteerde tags verwijderen?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Verwijdert $count tags uit categorieën en alle video\'s (videobestanden blijven staan).';
  }

  @override
  String get libTagRemoveBtn => 'Verwijderen';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '$count tags verwijderd';
  }

  @override
  String get libTagUngrouped => 'Zonder groep';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Categorie: $category · $count video\'s';
  }

  @override
  String get libTagMoveToOtherCat => 'Naar categorie verplaatsen';

  @override
  String get libTagRenameSyncAll => 'Hernoemen (alle video\'s)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Uit categorie halen (zonder groep)';

  @override
  String get libTagDeleteFromAllVideos => 'Uit alle video\'s verwijderen';

  @override
  String get libTagRenameTitle => 'Tag hernoemen';

  @override
  String get libTagNewNameLabel => 'Nieuwe tagnaam';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag hernoemd naar #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag uit categorie gehaald';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag uit alle video\'s verwijderd';
  }

  @override
  String get libTagAiPolicyTitle => 'AI-tagbeleid';

  @override
  String get libTagAiBuildTplShort => 'AI-sjabloon';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Categorieën ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Sjablonen';

  @override
  String get libTagBatchCreateShort => 'Batch';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count tags · Tik om samen te vouwen';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count tags · Tik om uit te vouwen';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Categorie \"$category\" verwijderd';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Tags in batch toevoegen';

  @override
  String get libTagDeleteCatMenu => 'Categorie verwijderen';

  @override
  String get libTagCatEmptyHint =>
      'Nog geen tags. Tik onderaan om in batch toe te voegen.';

  @override
  String get libTagBatchAddShort => 'Tags toevoegen';

  @override
  String get libTagSearchHint => 'Zoek tags…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Zonder groep ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Ongebruikt ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Zichtbare selecteren';

  @override
  String get libTagEmptyFilter => 'Geen overeenkomende tags';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count video\'s';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count geselecteerd';
  }

  @override
  String get libTagManagerTitle => 'Categorieën en tags';

  @override
  String get libTagMultiSelectTooltip => 'Meerdere selecteren';

  @override
  String libTagPoolTab(String count) {
    return 'Alle tags ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Verplaats';

  @override
  String get libTagMergeBtn => 'Voeg samen';

  @override
  String get libTagCleanupBtn => 'Verwijder';

  @override
  String libTagParsedCount(String count) {
    return '$count gevonden:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return '$count tags samenvoegen';
  }

  @override
  String get libTagMergeDialogSub =>
      'Deze tags worden samengevoegd tot één tag in alle video\'s:';

  @override
  String get libTagMergeTargetLabel => 'Doeltagnaam';

  @override
  String get libTagMergeConfirmBtn => 'Samenvoegen';

  @override
  String get libTagAiTplEmptyErr =>
      'AI gaf geen geldige categorieën terug. Voeg een beschrijving toe en probeer opnieuw.';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Genereren mislukt: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'AI-categoriegenerator';

  @override
  String get libTagAiTplDialogSub =>
      'Beschrijf je bibliotheek of voorkeuren (optioneel; AI bekijkt ook titels en tags):';

  @override
  String get libTagAiTplDialogHint =>
      'bijv. Anime & MMD, Kampeervlogs, Sci-fi films…';

  @override
  String get libTagAiTplGenerating => 'Genereren…';

  @override
  String get libTagAiTplGenAndMerge => 'Genereren & samenvoegen';

  @override
  String get libSrcPasswordSavedKeep =>
      'Wachtwoord (opgeslagen · leeg behoudt)';

  @override
  String get libSrcPasswordKeepOrig => 'Wachtwoord (leeg behoudt huidig)';

  @override
  String get libSrcPasswordKeep => 'Wachtwoord (leeg behoudt)';

  @override
  String get libSrcPasswordOptional => 'Wachtwoord (optioneel)';

  @override
  String get libSrcNeedHost => 'Voer eerst een host of IP-adres in';

  @override
  String get libSrcFetchingShares => 'SMB-shares ophalen…';

  @override
  String get libSrcNoSharesFound =>
      'Verbonden, maar geen zichtbare shares. Voer handmatig in of controleer rechten.';

  @override
  String libSrcSharesFound(String count) {
    return '$count shares gevonden. Selecteer om toe te voegen.';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count shares)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Geselecteerde share: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '$count shares geselecteerd: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Shares ophalen mislukt: $error';
  }

  @override
  String get libSrcFetchingExports => 'NFS-exports ophalen…';

  @override
  String get libSrcNoExportsFound =>
      'Verbonden, maar geen zichtbare exports. Voer handmatig in (bijv. /volume1/video).';

  @override
  String libSrcExportsFound(String count) {
    return '$count exports gevonden. Kies er één.';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Kies NFS-export ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Geselecteerde export: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Exports ophalen mislukt: $error';
  }

  @override
  String get libSrcNeedHostAndExport => 'Voer eerst host en exportpad in';

  @override
  String get libSrcNeedExportPath => 'Voer eerst een exportpad in of blader';

  @override
  String get libSrcTestingNfs => 'NFS-verbinding testen…';

  @override
  String get libSrcTestNfsOk => 'Verbonden. NFS-export is bereikbaar.';

  @override
  String libSrcTestFailed(String error) {
    return 'Verbinding mislukt: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Voer eerst een WebDAV-URL in';

  @override
  String get libSrcTestingWebDav => 'WebDAV-verbinding testen…';

  @override
  String get libSrcDefaultWebDavName => 'WebDAV-schijf';

  @override
  String get libSrcTestWebDavOk => 'Verbonden. WebDAV-map is bereikbaar.';

  @override
  String get libSrcCloudGuideTitle => 'Cloudschijven koppelen via WebDAV';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Draai OpenList (AList) of CloudDrive2 op je pc, NAS of router en log in op je cloud.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Zet WebDAV aan (302-redirect aanbevolen op OpenList voor directe CDN-streams).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Voer http://<LAN-IP>:<poort>/dav en gegevens in, tik op Testen en sla op.';

  @override
  String get libSrcCloudGuideNote =>
      'Tip: Koppelen via WebDAV is het stabielst en veiligst als officiële cloud-API\'s beperkt zijn.';

  @override
  String get libSrcNeedHostAndShare => 'Voer host in en kies eerst een share';

  @override
  String get libSrcTestingConn => 'Verbinding testen…';

  @override
  String get libSrcTestSmbOk => 'Verbonden. Share is bereikbaar.';

  @override
  String get libSrcWebDemoDir => 'Web-demomap';

  @override
  String get libSrcPickLocalDirTitle => 'Selecteer lokale videomap';

  @override
  String get libSrcDefaultLocalFolder => 'Lokale map';

  @override
  String get libSrcDefaultLocalDirName => 'Lokale map';

  @override
  String get libSrcDefaultFeedName => 'Externe feed';

  @override
  String get libSrcNeedNfsExport =>
      'Voer eerst een NFS-exportpad in of kies er één';

  @override
  String get libSrcNeedSmbShare => 'Voer eerst een SMB-share in of kies er één';

  @override
  String get libSrcEditLocalTitle => 'Lokale map bewerken';

  @override
  String get libSrcEditNetworkTitle => 'Netwerkbron bewerken';

  @override
  String get libAddLocalDir => 'Lokale map toevoegen';

  @override
  String get libAddNetworkResource => 'Netwerkbron toevoegen';

  @override
  String get libSrcAddTitle => 'Bron toevoegen';

  @override
  String get libSrcLocalFolderSeg => 'Lokale map';

  @override
  String get libSrcProtocolLabel => 'Protocol';

  @override
  String get libSrcProtoWebDav => 'WebDAV (incl. Cloud)';

  @override
  String get libSrcProtoFeed => 'M3U / JSON-feed';

  @override
  String get libSrcDisplayNameLabel => 'Weergavenaam (optioneel)';

  @override
  String get libSrcWebDavUrlLabel => 'WebDAV-URL';

  @override
  String get libSrcUserOptionalLabel => 'Gebruikersnaam (optioneel)';

  @override
  String get libSrcCloudHintTitle => 'Cloudschijf streamen?';

  @override
  String get libSrcCloudGuideBtn => 'Uitleg';

  @override
  String get libSrcCloudHintSub =>
      'Koppel via OpenList / AList / CloudDrive2 als WebDAV en vul de URL in (302 ondersteund).';

  @override
  String get libSrcOpenListName => 'OpenList-schijf';

  @override
  String get libSrcCloudDrive2Name => 'CloudDrive2-schijf';

  @override
  String get libSrcHostRequiredLabel => 'Host / IP *';

  @override
  String get libSrcPortLabel => 'Poort';

  @override
  String get libSrcExportPathRequiredLabel => 'Exportpad *';

  @override
  String get libSrcNfsExportHelper =>
      'Zet onveilige poorten aan op NAS; rw nodig voor verwijderen/Prullenbak';

  @override
  String get libSrcBrowseBtn => 'Bladeren';

  @override
  String get libSrcSubdirOptionalLabel => 'Submap (optioneel)';

  @override
  String get libSrcFeedUrlLabel => 'Feed-URL';

  @override
  String get libSrcFeedFormatLabel => 'Formaat';

  @override
  String get libSrcFeedFormatAuto => 'Auto (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'M3U / M3U8-afspeellijst';

  @override
  String get libSrcFeedFormatJson => 'JSON / MacCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (optioneel)';

  @override
  String get libSrcAllLocalVideosChip => 'Alle apparaatvideo\'s';

  @override
  String get libSrcLocalLibraryShort => 'Apparaatbibliotheek';

  @override
  String get libSrcDirPathLabel => 'Mappad';

  @override
  String get libSrcPickBtn => 'Bladeren';

  @override
  String get libSrcSmbUserLabel => 'Gebruiker (leeg = gast)';

  @override
  String get libSrcShareRequiredLabel => 'Share *';

  @override
  String get libSrcShareHint => 'movies of bladeren';

  @override
  String get libSrcShareHelper =>
      'Tik op Bladeren om meerdere shares te kiezen; zonder /';

  @override
  String get libSrcMultiShareRootHelper =>
      'Scant de hoofdmap van elke gekozen share';

  @override
  String get libSrcDomainOptionalLabel => 'Werkgroep / Domein (optioneel)';

  @override
  String get libSrcTestConnBtn => 'Testen';

  @override
  String get libSrcSaveAndScanBtn => 'Opslaan & scannen';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Selecteer shares ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '$selected / $total geselecteerd';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'OK ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Web-demobibliotheek';

  @override
  String libOfflineSourcesSuffix(String count) {
    return ' ($count offline)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '$count video\'s geanalyseerd';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Analyse mislukt: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '$count video\'s lokaal gecachet';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Cachen mislukt: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '$count lokale caches gewist';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '$count video\'s hersteld';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return '$count video\'s uit Prullenbak hersteld';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '$restored hersteld, $failed mislukt. Controleer originele map of dubbele namen.';
  }

  @override
  String get libRestoreCancelled => 'Herstellen geannuleerd';

  @override
  String libRestoreFailed(String error) {
    return 'Herstellen mislukt: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Definitief verwijderen?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return '$count geselecteerde video\'s ($size) definitief verwijderen? Onomkeerbaar.';
  }

  @override
  String get libPermDeleteBtn => 'Definitief wissen';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '$count video\'s definitief verwijderd';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '$count video\'s naar Prullenbak verplaatst';
  }

  @override
  String get libCleanupCancelled => 'Geannuleerd';

  @override
  String get libDeleteSourceTitle => 'Bron verwijderen';

  @override
  String libDeleteSourceBody(String name) {
    return '\"$name\" verwijderen?\nDit wist alleen de vermeldingen in de bibliotheek, niet de originele bestanden.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return '\"$name\" verwijderd';
  }

  @override
  String get libSourceEditConfig => 'Bewerken';

  @override
  String get libSourceRescan => 'Opnieuw scannen';

  @override
  String get libSourceSpeedTest => 'Snelheidstest';

  @override
  String get libScanCancelledNote => ' (vroeg gestopt; gevonden items bewaard)';

  @override
  String get libScanLimitNote => ' (limiet bereikt; probeer een submap)';

  @override
  String libScanSkippedNote(String count) {
    return ', $count mislukte mappen overgeslagen';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', $count verouderde items opgeruimd';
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
    return 'Scan klaar: $count video\'s in \"$name\"$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Scan klaar: $count video\'s in \"$name\", $removed verouderde items opgeruimd';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Scan klaar: $count video\'s in \"$name\"';
  }

  @override
  String libScanFailed(String error) {
    return 'Scan mislukt: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Toegang tot alle bestanden toestaan';

  @override
  String get libAllFilesAccessBody =>
      'Mappen verbergen vereist dit eenmalig. Daarna werkt verbergen en herstellen met één tik.';

  @override
  String get libAllFilesAccessGrantBtn => 'Toestaan';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'Toegang geweigerd. Map verbergen geannuleerd.';

  @override
  String get libMigrateLegacyTitle => 'Oude privévideo\'s migreren?';

  @override
  String get libMigrateLegacyBody =>
      'Gemigreerde video\'s spelen direct in Bibliotheek en Feed onder je App-vergrendeling.';

  @override
  String libMigrateLegacyDone(String count) {
    return '$count video\'s gemigreerd naar privédownloads';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Migratie onvolledig: $error';
  }

  @override
  String get libContinueBtn => 'Doorgaan';

  @override
  String get libLockHideShort => 'Vergrendel & verberg';

  @override
  String get libIosMoveProDesc =>
      'Verplaats Foto\'s-video\'s naar privéopslag in de app.';

  @override
  String get libIosFilesAppName => 'Bestanden';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return '$count video\'s herstellen naar $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return '$count video\'s vergrendelen & verbergen?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Herstelde video\'s verschijnen in $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Herstelde video\'s verschijnen in $dest als nieuwe items.';
  }

  @override
  String libIosLockBody(String size) {
    return 'Ongeveer $size wordt geïmporteerd; iOS vraagt om originelen te verwijderen na controle. Beïnvloedt iCloud. Verwijderen van AIxPlayer wist privévideo\'s—maak eerst een back-up.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Hersteld naar $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Verplaatst naar privéopslag (alleen AIxPlayer)';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Onvolledig. Vernieuw Bibliotheek om te controleren: $error';
  }

  @override
  String get libIosLockFolderTitle => 'Hele map vergrendelen & verbergen?';

  @override
  String get libIosLockFolderBody =>
      'Alle bestanden gaan van Bestanden naar AIxPlayer en worden gewist als je de app verwijdert. Maak een back-up.';

  @override
  String get libToggleFolderVisFailed => 'Kon mapzichtbaarheid niet wijzigen';

  @override
  String libFolderHiddenSnack(String name) {
    return '\"$name\" verborgen (Alleen app)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '\"$name\" zichtbaar (galerij gescand)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Vernieuwd: $count nieuwe lokale video\'s';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Lokale bibliotheek is up-to-date ($count video\'s)';
  }

  @override
  String get libNetRefreshFailed =>
      'Netwerk vernieuwen mislukt. Controleer de verbinding.';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count bronnen mislukt';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Netwerk vernieuwd ($count video\'s$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Duplicaten & opslag opschonen';

  @override
  String get libCleanupProDesc =>
      'Analyse van grote oude bestanden en dubbele vingerafdrukken is Pro. Normaal verwijderen en Prullenbak blijven gratis.';

  @override
  String libCleanupFailed(String error) {
    return 'Opschonen mislukt: $error';
  }

  @override
  String get libIosUnknownLocalSource => 'Kan lokale videobron niet verifiëren';

  @override
  String libIosDeletedCount(String count) {
    return '$count video\'s verwijderd';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '$count verwijderd, $failed mislukt (records bewaard)';
  }

  @override
  String get libLocalTrashEmpty => 'Lokale Prullenbak is leeg';

  @override
  String get libEmptyLocalTrashTitle => 'Lokale Prullenbak legen?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Verwijdert alle lokale Prullenbak-video\'s ($count, $size), ook weggefilterde. In-app bestanden zijn niet te herstellen. Foto\'s-prompt annuleren stopt alles.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Verwijdert alle lokale Prullenbak-video\'s ($count, $size), ook weggefilterde. In-app bestanden zijn niet te herstellen.';
  }

  @override
  String get libConfirmEmptyBtn => 'Legen';

  @override
  String get libEmptyTrashCancelled => 'Geannuleerd. Alle video\'s bewaard.';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Onvolledig: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash geleegd ($count bestanden vrijgemaakt)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Hersteld: $title';
  }

  @override
  String get libAiSearchProName => 'AI semantisch zoeken';

  @override
  String get libAiSearchProDesc =>
      'Semantisch zoeken en herschikken over bibliotheken is Pro. Trefwoordzoeken en tagfilters blijven gratis.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Indeling: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Kies weergave';

  @override
  String get libSortNewestShort => 'Nieuwste';

  @override
  String get libSortOldestShort => 'Oudste';

  @override
  String get libSortNameAscShort => 'Naam A–Z';

  @override
  String get libSortNameDescShort => 'Naam Z–A';

  @override
  String get libSortSizeDescShort => 'Grootste';

  @override
  String get libSortSizeAscShort => 'Kleinste';

  @override
  String get libSortDurationDescShort => 'Langste';

  @override
  String get libSortDurationAscShort => 'Kortste';

  @override
  String get libSortLastPlayed => 'Recent gespeeld';

  @override
  String get libSortPlayCountDescShort => 'Meest gespeeld';

  @override
  String get libSortPlayCountAscShort => 'Minst gespeeld';

  @override
  String get libSortColdLargeShort => 'Groot & oud';

  @override
  String get libEmptyTrashIos => 'Prullenbak is leeg';

  @override
  String get libEmptyTrashSwipe => 'Prullenbak (.swipe_trash) is leeg';

  @override
  String get libEmptyUnwatched => 'Geen onbekeken video\'s';

  @override
  String get libEmptyDisliked => 'Geen afgewezen video\'s';

  @override
  String get libEmptyCached => 'Geen gecachete netwerkvideo\'s';

  @override
  String libEmptySizeFilter(String range) {
    return 'Geen video\'s in groottebereik ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Geen video\'s voor gekozen categorieën/tags';

  @override
  String get libEmptyNetwork =>
      'Nog geen netwerkvideo\'s. Ondersteunt SMB / NFS / WebDAV.';

  @override
  String get libEmptyLocal =>
      'Nog geen lokale video\'s. Scan apparaat of voeg een map toe.';

  @override
  String get libTagFilterSheetTitle => 'Filter op categorie & tag';

  @override
  String get libManageCatsBtn => 'Beheren';

  @override
  String get libSearchCatOrTagHint => 'Zoek categorieën of tags…';

  @override
  String get libCatGroupSelected => 'Groep gekozen';

  @override
  String get libFilterWholeCat => 'Filter groep';

  @override
  String get libCatTagFilterChip => 'Tags';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Tags ($count)';
  }

  @override
  String get libSortNewestOpt => 'Nieuwste eerst';

  @override
  String get libSortOldestOpt => 'Oudste eerst';

  @override
  String get libSortSizeDescOpt => 'Grootte: grootste eerst';

  @override
  String get libSortSizeAscOpt => 'Grootte: kleinste eerst';

  @override
  String get libSortNameAscOpt => 'Naam: A–Z';

  @override
  String get libSortNameDescOpt => 'Naam: Z–A';

  @override
  String get libSortDurationDescOpt => 'Duur: langste eerst';

  @override
  String get libSortDurationAscOpt => 'Duur: kortste eerst';

  @override
  String get libSortPlayCountDescOpt => 'Meest afgespeeld';

  @override
  String get libSortPlayCountAscOpt => 'Minst afgespeeld';

  @override
  String get libSortColdLargeOpt => 'Grote oude eerst';

  @override
  String get libCloseSortMenu => 'Sorteermenu sluiten';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count offline)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nToont gecachete items; gecachete video\'s blijven afspeelbaar.';
  }

  @override
  String get libCheckingSourcesBtn => 'Controleren';

  @override
  String get libSortModeTooltip => 'Sorteren';

  @override
  String get libClearFiltersBtn => 'Filters wissen';

  @override
  String get libRestoreToPhotosBtn => 'Herstellen naar Foto\'s';

  @override
  String get libRestoreBtn => 'Herstellen';

  @override
  String get libBatchClearCacheBtn => 'Cache wissen';

  @override
  String get libBatchCacheSelectedBtn => 'Cache';

  @override
  String get libBatchAiEnrichBtn => 'AI-tag';

  @override
  String get libIosMovingBanner =>
      'Video\'s verplaatsen en controleren. Houd app open.';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (tik wisselt · houd vast kiest)';
  }

  @override
  String get libSearchVideosHint => 'Zoek video\'s…';

  @override
  String get libClearSearchTooltip => 'Zoekopdracht wissen';

  @override
  String get libMoreActionsTooltip => 'Meer';

  @override
  String libScanAllLocalDone(String count) {
    return 'Apparaatscan klaar: $count video\'s gevonden';
  }

  @override
  String get libMigrateLegacyMenu => 'Oude privévideo\'s migreren';

  @override
  String get libScanAllLocalMenu => 'Scan alle apparaatvideo\'s';

  @override
  String get libCacheTasksMenu => 'Downloads & cache';

  @override
  String get libManageSourceTooltip => 'Bronopties';

  @override
  String get libFilterUnwatched => 'Onbekeken';

  @override
  String get libFilterCached => 'Gecachet';

  @override
  String get libEmptyLocalTrashTooltip => 'Lokale Prullenbak legen';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'WebDAV scannen: $dirs mappen · $videos video\'s · $concurrency×';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return '$protocol scannen: $dirs mappen · $videos video\'s$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · $count overgeslagen';
  }

  @override
  String get libStopBtn => 'Stop';

  @override
  String get libAddNetworkSourceBtn => 'Netwerkbron toevoegen';

  @override
  String get libCurrentFolderEmpty => 'Geen video\'s in deze map';

  @override
  String get libBackToRootBtn => 'Terug naar hoofdmap';

  @override
  String get libFolderLockProName => 'Verborgen privémappen';

  @override
  String get libFolderLockProDesc =>
      'Vergrendelde mappen zijn alleen zichtbaar in AIxPlayer en verborgen in de galerij. Upgrade naar Pro.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Snelheidstest · $name';
  }

  @override
  String get libSpeedTestRunning => 'Latentie en leessnelheid testen…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Latentie: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Leessnelheid: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Steekproef: $mb MB / ${sec}s';
  }

  @override
  String get libSpeedTestNoVideos =>
      'Geen video\'s in deze bron om snelheid te meten';

  @override
  String get libSpeedTestNoSample => 'Kon doorvoersnelheid niet meten';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Beoordeling: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Snelheidstest mislukt';

  @override
  String get libSpeedTestRetestBtn => 'Opnieuw';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count×';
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
