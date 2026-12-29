// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppStringsIt extends AppStrings {
  AppStringsIt([String locale = 'it']) : super(locale);

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabLibrary => 'Libreria';

  @override
  String get tabLocalLibrary => 'Locale';

  @override
  String get tabNetworkLibrary => 'Rete';

  @override
  String get tabBrowser => 'Browser';

  @override
  String get tabSettings => 'Impostazioni';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get sectionAppearanceLanguage => 'Aspetto e lingua';

  @override
  String get themeTitle => 'Tema';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get followSystem => 'Segui sistema (Consigliato)';

  @override
  String get followSystemShort => 'Sistema';

  @override
  String get followSystemSubtitle =>
      'Usa la lingua del dispositivo, con traduzioni curate per le 20 lingue principali';

  @override
  String get searchLanguageHint => 'Cerca lingua o area…';

  @override
  String get languagePickerTitle => 'Scegli lingua (20 principali)';

  @override
  String get themeIosDark => 'iOS Scuro';

  @override
  String get themeIosLight => 'iOS Chiaro';

  @override
  String get themeObsidian => 'Ossidiana Oro';

  @override
  String get themeAurora => 'Aurora Ciano';

  @override
  String get themeSakura => 'Nebbia Sakura';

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
  String get sectionPlaybackStorage => 'Eliminazione e cache';

  @override
  String get deleteMoveToTrashTitle => 'Sposta in .swipe_trash (Consigliato)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Ripristina o svuota in seguito dal filtro Cestino';

  @override
  String get deletePermanentTitle => 'Elimina definitivamente dopo conferma';

  @override
  String get deletePermanentSubtitle =>
      'Rimuove subito i file da memoria locale o NAS (irreversibile)';

  @override
  String get thumbnailCacheTitle => 'Cache miniature';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return 'Nascosta con .nomedia · Limite $cap · In uso $size MB';
  }

  @override
  String get clearCacheButton => 'Svuota';

  @override
  String get cacheClearedSnack => 'Cache miniature svuotata';

  @override
  String get sectionPrivacy => 'Privacy e sicurezza';

  @override
  String get privacyCurtainTitle => 'Sfoca e pausa in background';

  @override
  String get privacyCurtainSubtitle => 'Sfoca lo schermo appena esci dall\'app';

  @override
  String get secureScreenTitle => 'Blocca screenshot e anteprima recenti';

  @override
  String get secureScreenSubtitle =>
      'Nasconde il fotogramma nel selettore app di Android (FLAG_SECURE)';

  @override
  String get appLockTitle => 'Blocco app (PIN)';

  @override
  String get appLockSubtitle => 'Richiedi sblocco all\'avvio o al ritorno';

  @override
  String get biometricTitle => 'Consenti sblocco biometrico';

  @override
  String get sectionAiEngine => 'Analisi e modello IA';

  @override
  String get aiSubtitle =>
      'Supporta modelli multimodali con visione (locali o cloud) per riassunti, tag e ricerca semantica.';

  @override
  String get saveAndTestConnection => 'Salva e testa';

  @override
  String get testingConnection => 'Test in corso…';

  @override
  String get favorite => 'Preferito';

  @override
  String get favorited => 'Nei preferiti';

  @override
  String get notInterested => 'Non interessa';

  @override
  String get undoNotInterested => 'Annulla';

  @override
  String get markedNotInterestedSnack => 'Segnato come non interessato';

  @override
  String get undoAction => 'Annulla';

  @override
  String get manageTags => 'Gestisci tag';

  @override
  String get tagInputHint => 'Inserisci tag (separati da virgola)…';

  @override
  String get addTagButton => 'Aggiungi';

  @override
  String get saveButton => 'Salva';

  @override
  String get existingTagsTitle => 'Tag esistenti';

  @override
  String get enterFullscreen => 'Schermo intero';

  @override
  String get exitFullscreen => 'Esci da schermo intero';

  @override
  String get exitClearScreen => 'Mostra controlli';

  @override
  String get audioOnlyHeader => 'Modalità audio · In background';

  @override
  String get switchToVideo => 'Mostra video';

  @override
  String get emptyFeedTitle => 'Nessun video';

  @override
  String get emptyFeedSubtitle =>
      'Vai in Libreria per aggiungere cartelle locali o una condivisione NAS (SMB) e inizia a scorrere.';

  @override
  String get scanLocalNow => 'Carica video locali';

  @override
  String get goToLibrary => 'Apri Libreria';

  @override
  String get viewsUnit => 'riproduzioni';

  @override
  String get libraryTitle => 'Libreria';

  @override
  String get localLibraryTitle => 'Locale';

  @override
  String get networkLibraryTitle => 'Rete';

  @override
  String get allSources => 'Tutte le fonti';

  @override
  String get filterAll => 'Tutti';

  @override
  String get filterFavorites => 'Preferiti';

  @override
  String get filterDisliked => 'Non graditi';

  @override
  String get filterTrash => 'Cestino';

  @override
  String get searchLibraryHint => 'Cerca titolo o tag…';

  @override
  String get tagMatchAny => 'Qualsiasi';

  @override
  String get tagMatchAll => 'Tutti';

  @override
  String get clearTagFilter => 'Rimuovi filtro tag';

  @override
  String get batchSelect => 'Seleziona';

  @override
  String get exitBatchSelect => 'Fine';

  @override
  String get selectAll => 'Seleziona tutto';

  @override
  String get deselectAll => 'Deseleziona tutto';

  @override
  String get restoreInterested => 'Ripristina';

  @override
  String get deleteSelected => 'Elimina';

  @override
  String get autoPlayNext => 'Riproduzione automatica';

  @override
  String get autoPlayNextHint => 'Passa automaticamente al video successivo';

  @override
  String get cleanupToTrash => 'Sposta nel Cestino';

  @override
  String get tagFilterLabel => 'Tag';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonConfirm => 'Conferma';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonCopy => 'Copia';

  @override
  String get commonClose => 'Chiudi';

  @override
  String get commonDelete => 'Elimina';

  @override
  String get commonEdit => 'Modifica';

  @override
  String get commonAdd => 'Aggiungi';

  @override
  String get commonRetry => 'Riprova';

  @override
  String get commonDone => 'Fine';

  @override
  String get commonReset => 'Ripristina';

  @override
  String get commonClear => 'Svuota';

  @override
  String get commonBack => 'Indietro';

  @override
  String get commonGotIt => 'Ho capito';

  @override
  String get commonUnknown => 'Sconosciuto';

  @override
  String get commonEnabled => 'Attivo';

  @override
  String get commonDisabled => 'Disattivo';

  @override
  String get commonLoading => 'Caricamento…';

  @override
  String get commonRefresh => 'Aggiorna';

  @override
  String get commonSearch => 'Cerca';

  @override
  String get commonMore => 'Altro';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Sì';

  @override
  String get commonNo => 'No';

  @override
  String get commonNever => 'Mai';

  @override
  String commonSeconds(String count) {
    return '${count}s';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro a vita';

  @override
  String get proHeroSubtitle =>
      'Acquisto unico · Offline su più dispositivi · Tutti gli aggiornamenti inclusi';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Attivo: $tier (ID $id)';
  }

  @override
  String get proPromoBanner =>
      'Promo limitata: ¥4.9 (invece di ¥24.9). Scade tra 3 mesi. Licenza a vita.';

  @override
  String get proBenefitsTitle => 'Vantaggi Pro';

  @override
  String get proBenefitVaultTitle => 'Cartelle private nascoste';

  @override
  String get proBenefitVaultSub =>
      'Scrive .nomedia per rendere le cartelle visibili solo in AIxPlayer, fuori dalla galleria';

  @override
  String get proBenefitAiTitle => 'Suite tag e ricerca IA';

  @override
  String get proBenefitAiSub =>
      'Tag da fotogrammi chiave, ricerca in linguaggio naturale, consigli e tassonomie IA';

  @override
  String get proBenefitThemesTitle => '10 temi e icone personalizzate';

  @override
  String get proBenefitThemesSub =>
      'Sblocca Catppuccin, Tokyo Night, Nord, Rosé Pine e icone preferiti personalizzate';

  @override
  String get proBenefitDownloadsTitle => 'Download rapidi illimitati';

  @override
  String get proBenefitDownloadsSub =>
      'Rimuove il limite di 3/giorno con download multithread e ripresa';

  @override
  String get proBenefitStatsTitle => 'Statistiche e pulizia profonda';

  @override
  String get proBenefitStatsSub =>
      'Rileva duplicati tramite impronta, pulisce file vecchi e offre report completi';

  @override
  String get proBenefitPriorityTitle => 'Supporto prioritario e anteprime';

  @override
  String get proBenefitPrioritySub =>
      'Priorità alle richieste più comuni e accesso anticipato alle nuove build';

  @override
  String get proPromoSectionTitle => 'Prezzo promo di lancio';

  @override
  String get proPromoSectionSub =>
      'Promo di 3 mesi. Le licenze acquistate restano valide per sempre senza costi extra.';

  @override
  String get proPromoTag => 'PROMO';

  @override
  String get proPromoPermanentNote =>
      'Licenza a vita · Torna a ¥24.9 dopo 3 mesi';

  @override
  String get proPromoOriginalPrice => 'Listino ¥24.9';

  @override
  String get proHowToBuyTitle => 'Come ottenere la chiave di licenza';

  @override
  String get proHowToBuyStepsZh =>
      '1. Copia il numero del gruppo QQ ufficiale qui sotto e unisciti\n2. Contatta l\'admin per ricevere la tua chiave (AIX-...)\n3. Incollala nell\'app per sbloccare Pro offline';

  @override
  String proOfficialQqGroup(String group) {
    return 'Gruppo QQ ufficiale: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'Gruppo QQ copiato: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'Gruppo QQ $group copiato. Cercalo in QQ per entrare e contattare l\'admin.';
  }

  @override
  String get proCopyQqBuyBtn => 'Copia gruppo QQ per acquistare';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Copia o visita il repository GitHub ufficiale qui sotto\n2. Apri una Issue per contattare l\'autore e richiedere la chiave Pro (AIX-...)\n3. Incolla la chiave nell\'app per sbloccare Pro offline';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'URL GitHub copiato: $url';
  }

  @override
  String get proCopyGithubBtn => 'Copia URL GitHub';

  @override
  String get proEnterExistingKeyBtn => 'Ho già una chiave · Attiva ora';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '\"$feature\" è una funzione Pro. Riproduzione base, tag manuali, .nfo locali, temi base e 3 download/giorno restano gratuiti.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Promo a vita a tempo limitato:\n· Prezzo promo ¥4.9 (listino ¥24.9)\n· Scade tra 3 mesi, poi torna al prezzo pieno';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Ottieni una chiave di licenza:\nGruppo QQ: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Contatta su GitHub per ottenere una chiave:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Inserisci chiave';

  @override
  String get proBuyCodeBtn => 'Passa a Pro';

  @override
  String get proActivateDialogTitle => 'Attiva AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'Incolla la tua chiave offline che inizia con AIX- per sbloccare Pro senza connessione.';

  @override
  String get proActivateEmptyErr =>
      'Inserisci una chiave di licenza che inizia con AIX-';

  @override
  String get proActivateInvalidErr =>
      'Chiave non valida, scaduta o malformata. Controlla e riprova.';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'Attivato $tier (ID $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Non hai ancora una chiave? Promo a vita ¥4.9 (listino ¥24.9, scade tra 3 mesi). Entra nel gruppo QQ $group.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Non hai ancora una chiave? Contatta l\'autore su GitHub ($url) per richiedere una chiave Pro a vita.';
  }

  @override
  String get proActivateBuyRowBtn =>
      'Ottieni chiave · Vedi vantaggi e prezzi Pro';

  @override
  String get proClearLicenseBtn => 'Rimuovi licenza';

  @override
  String get proActivateNowBtn => 'Attiva';

  @override
  String get proTierFounder50 => 'Membro Fondatore';

  @override
  String get proTierEarly100 => 'Fondatore Early Bird';

  @override
  String get proTierEarly300 => 'Early Bird a vita';

  @override
  String get proTierEarly500 => 'Accesso anticipato a vita';

  @override
  String get proTierDefault => 'Pro a vita';

  @override
  String get speedQualityLatencyOnly => 'Solo test latenza';

  @override
  String get speedQualityUltra => 'Ultra (remux 4K fluido)';

  @override
  String get speedQualitySmooth => 'Fluido (1080p / 4K facile)';

  @override
  String get speedQualityGood => 'Buono (1080p fluido)';

  @override
  String get speedQualitySlow => 'Lento (bitrate alti possono buffering)';

  @override
  String get cacheStrategyInstant => 'Cache immediata';

  @override
  String get cacheStrategyBalanced => 'Bilanciato smart';

  @override
  String get cacheStrategyDeepWatch => 'Visione lunga (Predef.)';

  @override
  String get cacheStrategyDisabled => 'Solo streaming (No cache)';

  @override
  String get cacheStrategyInstantDesc =>
      'Mette in cache l\'intero video in background all\'avvio; ideale su Wi-Fi veloce';

  @override
  String get cacheStrategyBalancedDesc =>
      'Mette in cache dopo ≥ 5s o ≥ 30% visti per evitare sprechi quando salti';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Mette in cache dopo ≥ 15s o ≥ 60% visti per risparmiare spazio';

  @override
  String get cacheStrategyDisabledDesc =>
      'Riproduce in tempo reale senza salvare file di cache locale';

  @override
  String get cacheRetention1Day => '1 giorno';

  @override
  String get cacheRetention3Days => '3 giorni';

  @override
  String get cacheRetention7Days => '7 giorni (Predef.)';

  @override
  String get cacheRetention30Days => '30 giorni';

  @override
  String get cacheRetentionForever => 'Per sempre';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (Predef.)';

  @override
  String get cacheTriggerAuto => 'Cache auto';

  @override
  String get cacheTriggerManual => 'Cache manuale';

  @override
  String get cachePausedDownload => 'In pausa';

  @override
  String get cacheCanceledDownload => 'Annullato';

  @override
  String get aiModeStrict => 'Rigoroso (Solo esistenti)';

  @override
  String get aiModePreferExisting => 'Preferisci esistenti + pochi nuovi';

  @override
  String get aiModeFree => 'Generazione libera';

  @override
  String get aiModeStrictDesc =>
      'Assegna solo tag predefiniti dalle categorie scelte; non crea mai nuovi tag.';

  @override
  String get aiModePreferExistingDesc =>
      'Usa prima i tag esistenti e aggiunge 1–2 nuovi tag solo se serve davvero.';

  @override
  String get aiModeFreeDesc =>
      'Lascia che l\'IA generi tag liberamente da fotogrammi e titoli.';

  @override
  String get portraitAutoClear1s => '1s';

  @override
  String get portraitAutoClear3s => '3s (Predef.)';

  @override
  String get portraitAutoClear5s => '5s';

  @override
  String get portraitAutoClear10s => '10s';

  @override
  String get portraitAutoClearNever => 'Mai';

  @override
  String get favIconHeart => 'Cuore morbido';

  @override
  String get favIconStar => 'Stella arrotondata';

  @override
  String get favIconBookmark => 'Segnalibro';

  @override
  String get favIconDiamond => 'Diamante';

  @override
  String get favIconSparkle => 'Scintilla';

  @override
  String get favIconCustom => 'Icona personalizzata';

  @override
  String get favIconHidden => 'Nascosta';

  @override
  String get edgeSpeedTiered => 'Barra a livelli (Consigliata)';

  @override
  String get edgeSpeedCapsule => 'Barra capsula Apple';

  @override
  String get edgeSpeedTieredDesc =>
      'Mostra chiaramente 2x / 1.5x / 1.25x / 1x / 0.75x per un controllo senza guardare';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Barra sottile traslucida che copre meno lo schermo; scompare dopo 1s';

  @override
  String get edgeActionVariableSpeed => 'Barra multi-velocità';

  @override
  String get edgeActionFixed2xLock => '2x fisso (Scorri giù per bloccare)';

  @override
  String get edgeActionMenu => 'Apri menu riproduzione';

  @override
  String get edgeActionDeleteSlide => 'Elimina video (Scorri per confermare)';

  @override
  String get edgeActionFixed2xLockShort => '2x fisso';

  @override
  String get edgeActionMenuShort => 'Menu';

  @override
  String get edgeActionDeleteSlideShort => 'Elimina scorrendo';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Tieni premuto per la barra a 5 livelli; scorri e rilascia per applicare';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Tieni premuto per 2x, scorri sul lucchetto per bloccare; rilascia lì per ripristinare';

  @override
  String get edgeActionMenuDesc =>
      'Apre il menu opzioni di riproduzione da entrambi i bordi';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Mostra una bolla di eliminazione accanto al dito; scorri e rilascia per eliminare';

  @override
  String get videoFitContain => 'Adatta';

  @override
  String get videoFitCover => 'Riempi schermo';

  @override
  String get videoFitFill => 'Allunga';

  @override
  String get libBrowseFolder => 'Cartelle';

  @override
  String get libBrowseGrid2 => 'Griglia 2 col.';

  @override
  String get libBrowseGrid3 => 'Griglia 3 col.';

  @override
  String get libBrowseList => 'Elenco';

  @override
  String get feedSourceAll => 'Tutti i video';

  @override
  String get feedSourceLocalOnly => 'Solo locali';

  @override
  String get feedSourceNetworkOnly => 'Solo rete';

  @override
  String get feedSourceCustom => 'Fonti personalizzate';

  @override
  String get feedSourceAllDesc =>
      'Mischia i video della libreria locale e di rete';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Solo video da questo dispositivo e cartelle locali';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'Solo video da SMB / WebDAV / NFS / feed remoti';

  @override
  String get feedSourceCustomDesc =>
      'Solo video dalle fonti e cartelle selezionate';

  @override
  String get netThumbAlways => 'Estrai sempre';

  @override
  String get netThumbCachedOnly => 'Su richiesta (Consigliato)';

  @override
  String get netThumbDisabled => 'Disattivo';

  @override
  String get netThumbAlwaysDesc =>
      'Estrae automaticamente le copertine durante navigazione e riproduzione';

  @override
  String get netThumbCachedOnlyDesc =>
      'Nessuno streaming in background; salva copertine con cache, download o dopo 3s di riproduzione';

  @override
  String get netThumbDisabledDesc =>
      'Non estrarre o salvare copertine di rete; mostra solo segnaposto';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (Predef.)';

  @override
  String get iosDestAsk => 'Chiedi ogni volta';

  @override
  String get iosDestAskDesc => 'Scegli dove salvare prima di ogni download';

  @override
  String get iosDestPhotos => 'Foto';

  @override
  String get iosDestPhotosDesc =>
      'I video salvati appaiono direttamente nell\'app Foto di iPhone';

  @override
  String get iosDestFiles => 'File · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Salvati nella cartella File dell\'app senza aggiungerli a Foto';

  @override
  String get iosDestPrivate => 'Solo AIxPlayer';

  @override
  String get iosDestPrivateDesc =>
      'Archiviati privatamente nell\'app; eliminati se disinstalli';

  @override
  String get iosDestDialogTitle => 'Scegli destinazione download';

  @override
  String get iosDestRemember => 'Ricorda la mia scelta';

  @override
  String get dupReasonFingerprint =>
      'Dimensione e impronta testa/coda identiche';

  @override
  String get dupReasonNameSize => 'Nome file e dimensione identici';

  @override
  String get dupReasonSimilarTitle =>
      'Titolo normalizzato uguale (qualità forse diversa)';

  @override
  String get updateErrRateLimited =>
      'Limite GitHub raggiunto. Riprova più tardi.';

  @override
  String updateErrHttp(String code) {
    return 'Verifica fallita (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Impossibile leggere la versione remota';

  @override
  String get updateErrTimeout =>
      'Timeout connessione. GitHub potrebbe non essere raggiungibile.';

  @override
  String get updateErrParse => 'Errore lettura info versione';

  @override
  String get updateErrNetwork =>
      'Errore di rete. GitHub potrebbe non essere raggiungibile.';

  @override
  String get updateUnknownVersion => 'Versione sconosciuta';

  @override
  String get updateDlUnsupported =>
      'Aggiornamento APK in-app non supportato su questa piattaforma';

  @override
  String get updateDlUnsupportedWeb =>
      'Aggiornamento APK in-app non supportato sul Web';

  @override
  String updateDlFailedHttp(String code) {
    return 'Download fallito (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'Il file scaricato è vuoto';

  @override
  String get updateDlCanceled => 'Download annullato';

  @override
  String get privacyBiometricReason => 'Autenticati per sbloccare AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer bloccato';

  @override
  String get privacyLockSubtitle =>
      'Inserisci il PIN o usa la biometria per sbloccare';

  @override
  String get privacyPinHint => 'Inserisci PIN';

  @override
  String get privacyPinWrong => 'PIN errato. Riprova.';

  @override
  String get privacyUnlockBtn => 'Sblocca';

  @override
  String get privacyBiometricBtn => 'Usa biometria';

  @override
  String get privacyVaultUnavailableWeb =>
      'Le cartelle nascoste non sono supportate nell\'anteprima Web';

  @override
  String get defaultLocalSourceName => 'Libreria dispositivo (Predef.)';

  @override
  String get defaultBrowserDownloadTag => 'Download browser';

  @override
  String get folderHideInvalidPath => 'Percorso cartella non valido';

  @override
  String get folderHideWebUnsupported =>
      'Impossibile modificare la visibilità nella galleria sul Web';

  @override
  String get folderHideSimulated =>
      'Segnata come nascosta (simulato fuori da mobile)';

  @override
  String get folderUnhideDone => 'Mostrata di nuovo';

  @override
  String get folderHideCleared => 'Stato nascosto rimosso';

  @override
  String get folderHideNoNativeResult =>
      'Nessun risultato restituito dal bridge nativo';

  @override
  String get folderHideIosHint =>
      'iOS non supporta .nomedia per nascondere Foto. Attiva invece Blocco app (Face ID) in Impostazioni.';

  @override
  String get folderHideRecorded => 'Cartella nascosta registrata';

  @override
  String get folderUnhideRecorded => 'Record cartella nascosta rimosso';

  @override
  String get folderHideFailed =>
      'Impossibile aggiornare la visibilità della cartella';

  @override
  String llmTestConnected(String code) {
    return 'Connesso (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Stato imprevisto: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Connessione fallita: $error';
  }

  @override
  String get errNetworkOpenStream =>
      'Impossibile aprire lo stream video di rete';

  @override
  String get errNetworkEmptyStream => 'Stream video vuoto';

  @override
  String errSmbConnectFailed(String detail) {
    return 'Connessione SMB fallita: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'Autenticazione SMB fallita. Controlla utente e password.';

  @override
  String get errSmbShareNotFound => 'Condivisione SMB non trovata';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'Connessione WebDAV fallita: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'Autenticazione WebDAV fallita. Controlla credenziali o token.';

  @override
  String get errWebdavNotFound => 'Percorso WebDAV non trovato (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'Connessione NFS fallita: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'Mount NFS fallito. Controlla export e permessi.';

  @override
  String get errSourceTimeout =>
      'Timeout connessione. Controlla la rete o l\'indirizzo del server.';

  @override
  String errGenericFailed(String detail) {
    return 'Operazione fallita: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Ricerca Bing';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Segnalibro rimosso';

  @override
  String get brwBookmarkAdded => 'Aggiunto ai segnalibri';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Aggiunto a \"$folder\"';
  }

  @override
  String get brwSniffedTag => 'Rilevato';

  @override
  String get brwSniffedSourceName => 'Video web rilevati';

  @override
  String get brwSavedToNetworkLib => 'Salvato in Libreria → Rete';

  @override
  String get brwDailyLimitTitle => 'Limite giornaliero di download raggiunto';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'Il piano gratuito consente $limit download/giorno ($usedToday/$limit usati oggi), azzeramento alle 00:00. Riproduzione online e salvataggio in Rete sono illimitati. Passa a Pro per download illimitati.';
  }

  @override
  String get brwViewProBenefits => 'Vedi vantaggi Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Download in $target…';
  }

  @override
  String get brwViewProgress => 'Vedi progresso';

  @override
  String brwDownloadedTo(String target) {
    return 'Scaricato in $target';
  }

  @override
  String get brwPlayNow => 'Riproduci';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Download interrotto (riprendi in Attività): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Esporta segnalibri Chrome';

  @override
  String get brwBookmarksExported =>
      'Segnalibri esportati (compatibili con Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml => 'HTML dei segnalibri Chrome copiato';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Importa HTML segnalibri Chrome / Edge';

  @override
  String get brwImportNoValidBookmarks =>
      'Nessun segnalibro valido trovato nel file';

  @override
  String brwBookmarksImportedCount(String count) {
    return 'Importati $count nuovi segnalibri';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Segnalibri ($count)';
  }

  @override
  String get brwImportBtn => 'Importa';

  @override
  String get brwExportChromeBtn => 'Esporta';

  @override
  String brwAllCount(String count) {
    return 'Tutti ($count)';
  }

  @override
  String get brwUngrouped => 'Senza cartella';

  @override
  String get brwBookmarksEmpty =>
      'Nessun segnalibro. Tocca la stella nella barra degli indirizzi per salvare una pagina.';

  @override
  String get brwBookmarkFolderEmpty => 'Nessun segnalibro in questa cartella';

  @override
  String get brwMoveFolderTooltip => 'Sposta in cartella';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Cronologia ($count)';
  }

  @override
  String get brwClearAll => 'Svuota tutto';

  @override
  String get brwHistoryEmpty => 'Nessuna cronologia';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Errore Eruda: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Apri una pagina web prima di eseguire uno script';

  @override
  String brwScriptRanOnPage(String name) {
    return '\"$name\" eseguito sulla pagina corrente';
  }

  @override
  String get brwHome => 'Home';

  @override
  String get brwHomeSearchHint => 'Cerca o inserisci URL';

  @override
  String get brwGoTooltip => 'Vai';

  @override
  String get brwFrequentSites => 'Accesso rapido';

  @override
  String get brwMyBookmarks => 'I miei segnalibri';

  @override
  String get brwManageExport => 'Gestisci / Esporta';

  @override
  String get brwNavBack => 'Indietro';

  @override
  String get brwNavForward => 'Avanti';

  @override
  String get brwStopLoading => 'Stop';

  @override
  String get brwMenuTooltip => 'Menu browser';

  @override
  String get brwMenuBookmarks => 'Segnalibri';

  @override
  String get brwMenuHistory => 'Cronologia';

  @override
  String get brwMenuDownloads => 'Download';

  @override
  String get brwMenuUserscripts => 'Userscript';

  @override
  String get brwAdblockOn => 'Adblock: On';

  @override
  String get brwAdblockOff => 'Adblock: Off';

  @override
  String get brwAddBookmark => 'Aggiungi segnalibro';

  @override
  String get brwReloadPage => 'Ricarica';

  @override
  String get brwBackToHome => 'Home';

  @override
  String get brwAddressBarHint => 'Inserisci URL o ricerca';

  @override
  String get brwUnbookmarkTooltip => 'Rimuovi segnalibro';

  @override
  String get brwBookmarkTooltip => 'Salva pagina';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Download ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Download ($count): $title · $size';
  }

  @override
  String get brwView => 'Vedi';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Caricamento fallito: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Torna alla Home';

  @override
  String brwFoundVideosCount(String count) {
    return '$count video trovati';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '$count video rilevati';
  }

  @override
  String get brwProbingDurationSize => 'Rilevamento durata e dimensione…';

  @override
  String get brwNoSniffedVideos => 'Nessun video scaricabile rilevato';

  @override
  String get brwRenameFileTooltip => 'Rinomina file';

  @override
  String get brwProbing => 'Analisi…';

  @override
  String brwVariantHighest(String label) {
    return '$label (Migliore)';
  }

  @override
  String get brwPlay => 'Riproduci';

  @override
  String get brwDownload => 'Scarica';

  @override
  String get brwCustomFileNameTitle => 'Nome file personalizzato';

  @override
  String get brwDownloadFileNameLabel => 'Nome file (senza estensione)';

  @override
  String get brwSelectedFileEmpty => 'Il file selezionato è vuoto';

  @override
  String brwScriptImported(String name) {
    return 'Script importato: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Importazione fallita: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Userscript ($count)';
  }

  @override
  String get brwErudaTitle => 'Debugger web (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Caricato da CDN su richiesta (zero peso sull\'app)';

  @override
  String get brwRun => 'Esegui';

  @override
  String get brwPasteUserscriptLabel =>
      'Incolla userscript JS (supporta // ==UserScript==)';

  @override
  String get brwImportFile => 'Importa file';

  @override
  String get brwAddScript => 'Aggiungi script';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Log console ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Nessun log (output ed errori compaiono qui)';

  @override
  String get brwEditScriptTitle => 'Modifica script';

  @override
  String get brwScriptNameLabel => 'Nome script';

  @override
  String get brwScriptMatchesLabel =>
      'Pattern URL (separati da virgola, es. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'Codice JS';

  @override
  String get brwNameLabel => 'Nome';

  @override
  String get brwFolderInputLabel => 'Cartella (vuoto per nessuna)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Sposta cartella segnalibri';

  @override
  String get brwFolderNameInputLabel => 'Nome cartella (vuoto per nessuna)';

  @override
  String get brwOpenWindowTitle => 'Apri finestra';

  @override
  String get brwCloseWindowTooltip => 'Chiudi finestra';

  @override
  String get feedModeSequential => 'Sequenziale';

  @override
  String get feedModeListLoop => 'Ripeti lista';

  @override
  String get feedModeSingleLoop => 'Ripeti uno';

  @override
  String get feedModeShuffleNoRepeat => 'Casuale';

  @override
  String get feedModeSmartRecommend => 'Scelti dall\'IA';

  @override
  String get feedModeUnwatchedRecommend => 'Non visti prima';

  @override
  String get feedDefaultLocalSourceName => 'Libreria dispositivo (Predef.)';

  @override
  String get feedAiNotConfiguredTitle => 'IA non configurata';

  @override
  String get feedAiNotConfiguredContent =>
      'L\'IA non è ancora configurata. Impostala prima nelle Impostazioni.';

  @override
  String get feedAiGoToSettingsBtn => 'Apri Impostazioni';

  @override
  String get feedIntroTitle => 'Suggerimenti rapidi';

  @override
  String get feedIntroContent =>
      '· Tieni premuto per scegliere Fonti del Feed (fino alle cartelle locali o NAS), velocità, dettagli, luminosità e volume al 200%.\n· Tieni premuto per accelerare e scorri sul lucchetto in basso per bloccare/sbloccare.';

  @override
  String get feedIntroDontShowAgain => 'Non mostrare più';

  @override
  String get feedIntroConfirm => 'OK';

  @override
  String get feedLocalCacheDeleted => 'Cache locale eliminata';

  @override
  String get feedLocalCacheStarted => 'Salvataggio in cache locale';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'Già salvato definitivamente sul dispositivo';

  @override
  String get feedPromotingCacheToDownload =>
      'Salvataggio cache come download definitivo…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Salvato in $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Salvataggio fallito. Riprova.';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Download definitivo in $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Ripreso da $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'Scelte smart IA';

  @override
  String get feedProSmartRecommendDesc =>
      'Scelte smart IA è una funzione Pro. Sequenziale, Ripeti lista, Ripeti uno e Casuale restano gratuiti.';

  @override
  String get feedProAiEnrichTitle => 'Tag visione IA';

  @override
  String get feedProAiEnrichDesc =>
      'I tag multimodali IA da fotogrammi chiave sono Pro. Tag manuali e .nfo locali restano gratuiti.';

  @override
  String get feedCastSystemHint =>
      'Apri Schermo wireless / Mirroring nelle impostazioni di sistema per trasmettere';

  @override
  String get feedAiEnriching => 'Analisi e generazione tag…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source completato: $count tag generati';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Analisi fallita: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Eliminare definitivamente?';

  @override
  String feedDeletePermanentContent(String title) {
    return 'Eliminare \"$title\" definitivamente? Le eliminazioni SMB remote saltano il Cestino e sono irreversibili.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Elimina per sempre';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'File mancante; record pulito: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Eliminazione fallita: file mancante o permessi negati';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Eliminato definitivamente: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Eliminazione fallita: $error';
  }

  @override
  String get feedTrashCanceled => 'Annullato. Video non spostato.';

  @override
  String feedTrashFailed(String error) {
    return 'Spostamento nel Cestino fallito: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Spostato nel Cestino: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Annullamento fallito: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Rimosso dai Preferiti';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Rete lenta (~$speed). Tieni premuto per mettere in cache.';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Rete lenta. Usa una connessione migliore o tieni premuto per la cache.';

  @override
  String get feedVideoLoadFailed => 'Caricamento video fallito';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Caricamento video fallito: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Impossibile riprodurre il video di rete. Controlla connessione o server.';

  @override
  String get feedReloadVideo => 'Ricarica';

  @override
  String get feedUnlockScreenTooltip => 'Sblocca schermo';

  @override
  String get feedLockScreenTooltip => 'Blocca schermo';

  @override
  String get feedSpeedLabel => 'Velocità';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'IA · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Nessun video riproducibile';

  @override
  String get feedSourceSummaryAll => 'Tutti i video (Locale + Rete)';

  @override
  String get feedSourceSummaryCustomEmpty =>
      'Personalizzato (nulla selezionato)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Personalizzato ($sources fonti · $folders cartelle)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Personalizzato ($count fonti)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Personalizzato: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Personalizzato: $names +$count';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Radice)';

  @override
  String get feedSourceSheetTitle => 'Fonti del Feed';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Fonti e cartelle ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Deseleziona tutto';

  @override
  String get feedSourceNoConfigured =>
      'Nessuna fonte configurata. Vai in Libreria per scansionare o aggiungere una fonte di rete.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · Tutte le cartelle';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count cartelle selezionate';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Comprimi cartelle';

  @override
  String get feedSourceExpandFoldersTooltip =>
      'Seleziona cartelle dall\'albero';

  @override
  String get feedSourceCollapseAll => 'Comprimi tutto';

  @override
  String get feedSourceExpandAll => 'Espandi tutto';

  @override
  String get feedSourceRestoreAllFolders => 'Ripristina tutte le cartelle';

  @override
  String get feedOptFavoriteTapToCancel => 'Tocca per rimuovere';

  @override
  String get feedOptNotFavorited => 'Non salvato';

  @override
  String get feedOptAiEnrichTitle => 'Analisi IA / Tag';

  @override
  String get feedOptCachedDeleteTitle => 'In cache · Rimuovi cache';

  @override
  String get feedOptCacheToLocalTitle => 'Salva in cache locale';

  @override
  String get feedOptCachedBadge => 'In cache';

  @override
  String get feedOptTempCleanableBadge => 'Temporaneo';

  @override
  String get feedOptDownloadedTitle => 'Salvato in Galleria';

  @override
  String get feedOptDownloadingTitle => 'Salvataggio in Galleria…';

  @override
  String get feedOptPromoteCacheTitle => 'Mantieni cache per sempre';

  @override
  String get feedOptDownloadPermanentTitle =>
      'Scarica in Galleria (Definitivo)';

  @override
  String get feedOptDownloadedBadge => 'Salvato';

  @override
  String get feedOptDownloadingBadge => 'Download';

  @override
  String get feedOptQuickPromoteBadge => 'Istantaneo';

  @override
  String get feedOptExemptCleanBadge => 'Protetto';

  @override
  String get feedOptVideoDetailsTitle => 'Dettagli video';

  @override
  String get feedOptVideoDetailsTrailing => 'Codec / Ris / Bitrate';

  @override
  String get feedOptBrightnessTitle => 'Luminosità';

  @override
  String get feedOptResetDefault => 'Ripristina';

  @override
  String get feedOptVolumeTitle => 'Volume';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (Boost)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'Boost $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'Proporzioni';

  @override
  String get feedOptVideoZoomTitle => 'Zoom video';

  @override
  String get feedOptPlaybackOrderTitle => 'Ordine';

  @override
  String get feedOptCastTitle => 'Trasmetti';

  @override
  String get feedOptCastTrailing => 'Schermo wireless';

  @override
  String get feedOptAudioOnlyTitle => 'Modalità audio';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Attiva (tocca per uscire)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Audio in background';

  @override
  String get feedOptClearScreenTitle => 'Vista pulita';

  @override
  String get feedOptRotateScreenTitle => 'Ruota schermo';

  @override
  String get feedOptClearScreenOffTrailing => 'Nascondi pulsanti e testi';

  @override
  String get feedDetailsSourceLocal => 'Libreria locale';

  @override
  String get feedDetailsSourceSmb => 'Condivisione SMB';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'Condivisione NFS';

  @override
  String get feedDetailsSourceRemoteFeed => 'Feed remoto / Stream';

  @override
  String get feedDetailsSourceScript => 'Fonte estensione';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Video $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Audio $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Titolo';

  @override
  String get feedDetailsFieldContainer => 'Contenitore';

  @override
  String get feedDetailsFieldVideoCodec => 'Codec video';

  @override
  String get feedDetailsFieldAudioCodec => 'Codec audio';

  @override
  String get feedDetailsFieldResolution => 'Risoluzione';

  @override
  String get feedDetailsFieldFps => 'Frame rate';

  @override
  String get feedDetailsFieldBitrate => 'Bitrate';

  @override
  String get feedDetailsFieldDuration => 'Durata';

  @override
  String get feedDetailsFieldSize => 'Dimensione';

  @override
  String get feedDetailsFieldSource => 'Fonte';

  @override
  String get feedDetailsFieldPath => 'Percorso / URL';

  @override
  String get feedSpeedPickerTitle => 'Velocità';

  @override
  String get feedSpeedNormal1x => '1.0x Normale';

  @override
  String get feedZoomRestoredToast => 'Zoom ripristinato';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Zoom $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Velocità ripristinata a 1x';

  @override
  String get feedSpeedLocked2xToast => 'Bloccato a 2x';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Velocità: $speed';
  }

  @override
  String get feedZoomResetButton => 'Ripristina';

  @override
  String get feedDeleteReleaseConfirm => 'Rilascia per eliminare';

  @override
  String get feedDeleteSlideInHint => 'Scorri per eliminare';

  @override
  String get feedSpeedReleaseRestore1x => 'Rilascia per 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Rilascia per bloccare 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'Scorri giù per bloccare 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Scorri · Rilascia per $speed';
  }

  @override
  String get setFavIconTitle => 'Icona preferiti';

  @override
  String get setFavIconBuiltinSection => 'Icone integrate';

  @override
  String get setFavIconCustomSection => 'Icona personalizzata';

  @override
  String get setFavIconCustomFeatureName => 'Icona preferiti personalizzata';

  @override
  String get setFavIconCustomProDesc =>
      'Importare un\'immagine come icona preferiti è Pro. Le icone integrate restano gratuite.';

  @override
  String get setFavIconWebUnsupported =>
      'Importazione immagini non supportata sul Web';

  @override
  String get setFavIconPickerTitle => 'Scegli icona personalizzata';

  @override
  String get setFavIconImportedSnack => 'Icona personalizzata applicata';

  @override
  String get setFavIconImportRowTitle => 'Importa da Foto (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub => 'Icona attiva · Tocca per cambiare';

  @override
  String get setFavIconImportEmptySub => 'Consigliato PNG trasparente';

  @override
  String get setFavIconClearRestore => 'Rimuovi icona personalizzata';

  @override
  String get setFavIconDisplayModeSection => 'Modalità display';

  @override
  String get setFavIconHiddenSub =>
      'Nasconde il pulsante sul player; lo stato resta nel menu e nel doppio tocco';

  @override
  String get setGestureTitle => 'Gesti';

  @override
  String get setGesturePortraitSection => 'Feed verticale';

  @override
  String get setGestureLandscapeSection => 'Schermo intero orizzontale';

  @override
  String get setGestureVerticalSection => 'Scorrimenti verticali (Sx / Dx 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'Luminosità a sinistra';

  @override
  String get setGestureLeftBrightnessSub =>
      'Scorri su/giù sul quarto sinistro (5%–100%)';

  @override
  String get setGestureRightVolumeTitle => 'Volume a destra';

  @override
  String get setGestureRightVolumeSub =>
      'Scorri su/giù sul quarto destro (0%–200%)';

  @override
  String get setGestureEdgeSection => 'Pressione bordi (Classico · 1/4)';

  @override
  String get setGestureLeftEdgeTitle => 'Bordo sinistro';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Azione bordo sinistro';

  @override
  String get setGestureRightEdgeTitle => 'Bordo destro';

  @override
  String get setGestureRightEdgeSheetTitle => 'Azione bordo destro';

  @override
  String get setGestureQuickBothVariable => 'Entrambi multi-velocità';

  @override
  String get setGestureQuickBothFixed2x => 'Entrambi 2x fisso';

  @override
  String get setGestureSpeedBarSection => 'Stile barra velocità';

  @override
  String get setGestureClassicTitle => 'Scorrimento classico';

  @override
  String get setGestureClassicSub =>
      'Tocca pausa/play · Doppio preferito · Tieni per menu';

  @override
  String get setGestureDouyinTitle => 'Modalità video brevi';

  @override
  String get setGestureDouyinSub =>
      'Tocca mostra/nascondi UI · Doppio pausa/play · Tieni per velocità';

  @override
  String get setVideoFitTitle => 'Proporzioni e scala';

  @override
  String get setVideoFitLandscapeSection => 'Orizzontale (Consigliato: Riempi)';

  @override
  String get setVideoFitPortraitSection => 'Verticale (Consigliato: Adatta)';

  @override
  String get setVideoFitContainTitle => 'Adatta (Proporzioni originali)';

  @override
  String get setVideoFitContainSub =>
      'Mostra tutto il fotogramma; possibili bande nere';

  @override
  String get setVideoFitCoverTitle => 'Riempi schermo (Ritaglia)';

  @override
  String get setVideoFitCoverSub =>
      'Scala eliminando bande nere con lieve ritaglio';

  @override
  String get setVideoFitFillTitle => 'Allunga (Adattamento esatto)';

  @override
  String get setVideoFitFillSub =>
      'Riempie senza ritagli; può alterare lievemente le proporzioni';

  @override
  String get setNetFeedTitle => 'Feed e WebDAV';

  @override
  String get setNetFeedSavedSnack => 'Impostazioni Feed e WebDAV salvate';

  @override
  String get setNetFeedIntro =>
      'Imposta header predefiniti e intervalli di aggiornamento per feed M3U/JSON. Ogni fonte può sovrascriverli.';

  @override
  String get setNetFeedUaLabel => 'User-Agent predefinito (opzionale)';

  @override
  String get setNetFeedRefererLabel => 'Referer predefinito (opzionale)';

  @override
  String get setNetFeedRefreshTitle => 'Aggiornamento automatico';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Controlla aggiornamenti ogni $hours ore';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '${hours}h';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '${days}g';
  }

  @override
  String get setNetCacheTitle => 'Cache di rete';

  @override
  String get setNetCacheThumbClearedSnack => 'Cache miniature svuotata';

  @override
  String get setNetCacheClearedSnack => 'Cache video di rete svuotata';

  @override
  String get setNetCacheStrategySheetTitle => 'Politica di cache';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'Estrazione copertine di rete';

  @override
  String get setNetCacheRetentionSheetTitle => 'Durata cache';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Limite miniature';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Sottocartelle anteprima aggiornate. Riscansiona la rete per applicare.';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Limite cache';

  @override
  String get setNetCacheIosLocTitle => 'Posizione download iOS';

  @override
  String get setNetCacheStorageSection => 'Archiviazione e pulizia';

  @override
  String get setNetCacheUsageTitle => 'Cache video di rete';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return 'In uso $size ($count video) · Limite $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Attività cache e progresso';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count attive';
  }

  @override
  String get setNetCacheTasksViewList => 'Vedi elenco';

  @override
  String get setNetCachePolicySection => 'Cache automatica e durata';

  @override
  String get setNetCacheStrategyTitle => 'Attivazione cache';

  @override
  String get setNetCacheRetentionTitle => 'Conservazione';

  @override
  String get setNetCacheMaxSizeTitle => 'Limite cache';

  @override
  String get setNetCacheThumbPolicyTitle => 'Copertine di rete';

  @override
  String get setNetCacheSidecarTitle => 'Preferisci anteprime NAS';

  @override
  String get setNetCacheSidecarSub =>
      'Cerca immagini omonime nella cartella o sottocartelle prima di estrarre';

  @override
  String get setNetCacheRemoteFolderTitle => 'Sottocartelle anteprima';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'In uso $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Nomi separati da virgola. Immagini JPG/PNG/WebP corrispondenti hanno la priorità.';

  @override
  String get setNetCacheRestoreDefault => 'Ripristina predefiniti';

  @override
  String get setPlaybackTitle => 'Riproduzione e schermo';

  @override
  String get setPlaybackImmersiveSection => 'Schermo intero immersivo';

  @override
  String get setPlaybackImmersiveTitle => 'Nascondi barra di stato nel video';

  @override
  String get setPlaybackImmersiveSub =>
      'Nasconde ora e batteria durante la visione; scorri dall\'alto per vedere';

  @override
  String get setPlaybackAutoClearSection => 'Nascondi UI (Modalità classica)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Nasconde controlli e schede dopo inattività. Tocca per mostrarli.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Ritardo personalizzato';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Ritardo scomparsa';

  @override
  String get setPlaybackAutoClearDelayHint => 'es. 3';

  @override
  String get setPlaybackSecondsSuffix => 's';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'Intervallo: 1–600 secondi (predef. 3s)';

  @override
  String get setPlaybackHideBottomBarTitle =>
      'Nascondi schede inferiori nel Feed';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Nasconde le 4 schede nel Feed per scorrere più stabilmente';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Mostra schede con';

  @override
  String get setPlaybackWakeBackOnly => 'Solo tasto Indietro';

  @override
  String get setPlaybackWakeTapOrBack => 'Tocco o Indietro';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Toccare per pausa tiene nascoste le schede; premi Indietro per mostrarle.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Toccare per i controlli o premere Indietro mostra le 4 schede.';

  @override
  String get setPlaybackAutoResumeSection => 'Ripresa automatica';

  @override
  String get setPlaybackAutoResumeTitle => 'Riprendi dall\'ultima posizione';

  @override
  String get setPlaybackAutoResumeSub =>
      'Salta automaticamente al punto in cui hai smesso';

  @override
  String get setPlaybackResumeMinLabel => 'Durata minima video';

  @override
  String get setPlaybackMinutesSuffix => 'min';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = nessun minimo (predef. ≥ 3 min per saltare clip brevi)';

  @override
  String get setPlaybackResumeToastTitle => 'Mostra avviso di ripresa';

  @override
  String get setPlaybackResumeToastSub =>
      'Mostra \"Ripreso da XX:XX\" in basso a destra';

  @override
  String get setPlaybackResumeSafeRule =>
      'Regola: riprende solo dopo ≥ 10s visti e ≥ 15s rimanenti (< 95%).';

  @override
  String get setPlaybackInfoSection => 'Info su schermo';

  @override
  String get setPlaybackResBadgeTitle => 'Badge risoluzione';

  @override
  String get setPlaybackResBadgeSub =>
      'Mostra la risoluzione (es. 1920 x 1080) in alto per 3s all\'avvio';

  @override
  String get setPlaybackZoomResetTitle => 'Pulsante reset zoom';

  @override
  String get setPlaybackZoomResetSub =>
      'Mostra Reset con zoom attivo; anche doppio dito ripristina';

  @override
  String get setPlaybackVisualSection => 'Schermo e icone';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Verticale $portrait · Orizzontale $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack => 'Link copiato. Aprilo nel browser.';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Nuova versione $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Attuale: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Nuova versione disponibile. Installa sopra per mantenere libreria, tag e segnalibri.';

  @override
  String get setUpdateIgnoreBtn => 'Ignora';

  @override
  String get setUpdateLaterBtn => 'Dopo';

  @override
  String get setUpdateNowBtn => 'Aggiorna';

  @override
  String get setUpdateCheckFailedTitle => 'Controllo aggiornamenti fallito';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nRiprova più tardi, o scarica da GitHub Releases / mirror o dai file del gruppo QQ.';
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
      'Impossibile avviare il programma di installazione. Scarica dal browser.';

  @override
  String get setUpdateDownloadingPct => 'Download…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Download di $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Permesso richiesto';

  @override
  String get setUpdateDlFailedTitle => 'Download aggiornamento fallito';

  @override
  String get setUpdateNeedsPermBody =>
      'Download APK completato.\n\nConsenti ad AIxPlayer di installare app sconosciute e tocca Riprova installazione.';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nPuoi anche aprire la pagina nel browser.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Errore di rete';

  @override
  String get setUpdateRetryInstallBtn => 'Riprova installazione';

  @override
  String get setStatsTitle => 'Statistiche e preferenze';

  @override
  String get setStatsPeriodDay => 'Giorno';

  @override
  String get setStatsPeriodWeek => 'Settimana';

  @override
  String get setStatsPeriodMonth => 'Mese';

  @override
  String get setStatsPeriodYear => 'Anno';

  @override
  String get setStatsPeriodCustom => 'Periodo';

  @override
  String get setStatsWindowAll => 'Sempre';

  @override
  String setStatsWindowYear(String year) {
    return '$year';
  }

  @override
  String get setStatsWindowCustom => 'Intervallo personalizzato';

  @override
  String get setStatsAdvFilterTitle => 'Filtro date avanzato';

  @override
  String get setStatsQuickRanges => 'Rapidi';

  @override
  String get setStatsYesterday => 'Ieri';

  @override
  String get setStatsLast7Days => 'Ultimi 7 giorni';

  @override
  String get setStatsLast30Days => 'Ultimi 30 giorni';

  @override
  String get setStatsLastMonth => 'Mese scorso';

  @override
  String get setStatsLastYear => 'Anno scorso';

  @override
  String get setStatsDatePickerHelp => 'Seleziona un intervallo di date';

  @override
  String get setStatsCustomRangeBtn => 'Intervallo personalizzato';

  @override
  String get setStatsDurZeroMin => '0 min';

  @override
  String setStatsDurMin(String mins) {
    return '$mins min';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours h';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours h $mins min';
  }

  @override
  String get setStatsAdvFilterTooltip => 'Filtro avanzato (intervallo date)';

  @override
  String get setStatsPeriodHint =>
      'Raggruppato per ultima visione · Tocca la data per filtrare';

  @override
  String get setStatsHeroAllLabel => 'Tempo totale stimato';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Tempo di visione ($period)';
  }

  @override
  String get setStatsMetricPlays => 'Riproduzioni';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Completamento medio';

  @override
  String get setStatsMetricFavRatio => 'Preferiti';

  @override
  String get setStatsRankTitle => 'Video migliori (Tocca per aprire)';

  @override
  String get setStatsRankRewatched => 'Più rivisti';

  @override
  String get setStatsRankLongest => 'Più lunghi';

  @override
  String get setStatsRankRecent => 'Recenti';

  @override
  String get setStatsRankEmptyAll =>
      'Nessuna cronologia. Guarda qualche video per vedere le statistiche.';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'Nessuna cronologia in $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'Video migliori';

  @override
  String get setStatsLibraryTitle => 'Dettaglio libreria';

  @override
  String get setStatsNetworkLibLabel => 'Rete (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count video · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Categorie top';

  @override
  String get setStatsCatRankSub =>
      'Pesato per riproduzioni, completamento e preferiti';

  @override
  String get setStatsCatRankEmpty =>
      'Dati di visione e categorie insufficienti';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% affinità';
  }

  @override
  String get setStatsTagRankTitle => 'Top 8 tag';

  @override
  String get setStatsTagRankEmpty => 'Nessuna cronologia con tag';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Senza gruppo';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '$plays ripr. · $watch · $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'Salvataggio PIN fallito. Controlla permessi archiviazione sicura.';

  @override
  String get setPinSavedSnack => 'PIN crittografato e blocco app attivo';

  @override
  String get setLlmTestingStatus => 'Test connessione…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'L\'app è aggiornata ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'Errore di rete. Riprova più tardi.';

  @override
  String get setLangSectionTop20 => 'Lingue popolari (Top 20)';

  @override
  String get setLangSectionExtended => 'Altre lingue (Estese)';

  @override
  String get setGestureShortClassic => 'Classico';

  @override
  String get setGestureShortDouyin => 'Video brevi';

  @override
  String get setStartupTabTitle => 'Scheda iniziale';

  @override
  String setStartupTabSub(String tab) {
    return 'Scheda predefinita all\'avvio: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Tutti i video (Locale + Rete)';

  @override
  String get setFeedSourceCustomEmpty => 'Personalizzato (nulla selezionato)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Personalizzato ($sources fonti · $folders cartelle)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Personalizzato ($sources fonti)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Personalizzato: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Personalizzato: $names +$count';
  }

  @override
  String get setAiHelpTitle => 'Protocolli e modelli supportati';

  @override
  String get setAiHelpS1Title => '1. Protocollo API';

  @override
  String get setAiHelpS1Body =>
      'Usa Chat Completions compatibile OpenAI:\n• Test: GET <Base URL>/models\n• Analisi / Ricerca / Scelte: POST <Base URL>/chat/completions\n• Auth: Authorization: Bearer <API Key> (opzionale in locale)';

  @override
  String get setAiHelpS2Title => '2. Requisito modello (Importante)';

  @override
  String get setAiHelpS2Body =>
      'L\'analisi fotogrammi invia image_url (data:image/jpeg;base64,...), quindi serve un modello visione/multimodale. I modelli solo testo funzionano solo per ricerca e consigli.';

  @override
  String get setAiHelpS3Title => '3. Esempi di Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (locale/LAN): http://192.168.1.100:11434/v1\n  Modelli visione: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (compatibile Gemini):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Altre API compatibili (vLLM, OpenAI, OpenRouter, ecc.): inserisci un Base URL che finisce in /v1, API Key e modello visione.';

  @override
  String get setAiHelpS4Title => '4. Privacy';

  @override
  String get setAiHelpS4Body =>
      'Fotogrammi e metadati partono solo quando avvii analisi, ricerca o consigli IA. Gli endpoint LAN non inviano mai dati su Internet.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'Tema $name';
  }

  @override
  String get setThemeLockedProDesc =>
      'Il piano gratuito include 3 temi (iOS Scuro, iOS Chiaro, Aurora Ciano). Gli altri 7 temi si sbloccano con Pro.';

  @override
  String get setSectionAdvanced => 'Avanzate';

  @override
  String get setAutoPlayEnterFeedTitle => 'Auto-riproduci nel Feed';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Se disattivo, il Feed resta in pausa all\'apertura per evitare audio imprevisto';

  @override
  String get setFeedSourceTitle => 'Fonti del Feed';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Verticale $portrait · Orizzontale $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Immersivo · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Nascondi $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Riprendi ≥${min}m';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Riprendi tutto';

  @override
  String get setPlaybackResumeOffShort => 'Ripresa off';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'In uso $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Fonti di rete e script';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'Header M3U/JSON · aggiorna ogni ${hours}h';
  }

  @override
  String get setSectionStats => 'Statistiche e preferenze';

  @override
  String get setStatsEntryTitle => 'Report statistiche visione';

  @override
  String get setStatsEntrySub => 'Tempo, completamento, categorie e tag';

  @override
  String get setStatsProFeatureName => 'Report statistiche visione';

  @override
  String get setStatsProDesc =>
      'Tempo totale, classifiche di preferenza e analisi libreria si sbloccano con Pro.';

  @override
  String get setAiHelpEntrySub =>
      'Protocolli OpenAI, requisiti visione ed esempi URL';

  @override
  String get setAiModelLabel => 'Nome modello';

  @override
  String get setAiApiKeyLabel => 'API Key (opzionale)';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key (opzionale · copertine e tag)';

  @override
  String get setAiTmdbKeyHint => 'Vuoto: preferisce .nfo locale, poi IA';

  @override
  String get setAiStrategyTitle => 'Politica tag IA';

  @override
  String get setAiCategoryMgrTitle => 'Categorie e tag';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats categorie · $tags tag IA (supporta batch)';
  }

  @override
  String get setSectionCommunityPro => 'Community e licenza Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · Attivo';

  @override
  String get setProActivateTileTitle => 'Attiva AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (ID $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Inserisci la chiave offline (AIX-...) per sbloccare Pro';

  @override
  String get setQqGroupTitle => 'Gruppo QQ di AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'Gruppo: $group (supporto, feedback e chiavi Pro)';
  }

  @override
  String get setVersionLoading => 'Lettura versione…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (Debug)';

  @override
  String get setLicenseFree => 'Gratuito';

  @override
  String get setAppVersionTitle => 'Versione app';

  @override
  String get setVersionCopiedSnack => 'Versione e ambiente copiati';

  @override
  String get setCheckUpdateTitle => 'Verifica aggiornamenti';

  @override
  String get setCheckUpdateChecking => 'Ricerca ultima versione…';

  @override
  String get setCheckUpdateIdle =>
      'Controlli automatici silenziosi; manuali con avviso';

  @override
  String get setPinDialogTitle => 'Imposta PIN privacy';

  @override
  String get setPinDialogLabel => 'Inserisci 4–6 cifre';

  @override
  String get setPinDialogMinErr => 'Inserisci almeno 4 cifre';

  @override
  String get libSizeFilterLabel => 'Dimensione';

  @override
  String get libSizeUnlimited => 'Qualsiasi';

  @override
  String get libSizeFilterTitle => 'Filtra per dimensione';

  @override
  String get libSizeRangeInvalid => 'Intervallo non valido';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '$matched / $total trovati';
  }

  @override
  String get libSizeQuickRanges => 'Predefiniti';

  @override
  String get libSizeDragToAdjust => 'Trascina per regolare';

  @override
  String get libSizeNoLimit => 'Nessun limite';

  @override
  String get libSizeExactInputHint => 'Valore esatto (vuoto = libero)';

  @override
  String get libSizeMin => 'Min';

  @override
  String get libSizeMax => 'Max';

  @override
  String get libSizeMinGreaterThanMax => 'Min non può superare Max';

  @override
  String get libSizeIncludeUnknown => 'Includi dimensioni ignote';

  @override
  String get libSizeIncludeUnknownSub =>
      'Mantiene i file con dimensione 0 nel filtro';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Applica ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Applica (Tutti)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | $count ripr.';
  }

  @override
  String libColdExportCopied(String count) {
    return 'Copiati $count percorsi per transcodifica H.265';
  }

  @override
  String get libColdConfirmMoveTitle => 'Spostare nel Cestino?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '$count video selezionati ($size).\nPuoi ripristinarli dal Cestino. Continuare?';
  }

  @override
  String get libColdConfirmMoveBtn => 'Sposta';

  @override
  String get libColdConfirmEmptyTitle => 'Svuotare il Cestino?';

  @override
  String get libColdConfirmEmptyBody =>
      'Tutti i video nel Cestino saranno eliminati definitivamente. Irreversibile.';

  @override
  String get libColdEmptyConfirmBtn => 'Svuota per sempre';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '$selected / $total selezionati ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Nessun video grande non visto. Spazio ottimale!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · $count ripr. · $path';
  }

  @override
  String get libDupNoneFound => 'Nessun duplicato trovato';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '$exact gruppi esatti (liberi $reclaim) · $suspected simili';
  }

  @override
  String get libDupSelectExtras => 'Seleziona extra';

  @override
  String get libDupEmptyState => 'Ottimo! Nessun video duplicato rilevato.';

  @override
  String get libDupExactBadge => 'Esatto';

  @override
  String get libDupSuspectedBadge => 'Simile';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count copie';
  }

  @override
  String get libDupRecommendedKeep => 'Tieni';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · $count ripr. · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Pulizia spazio';

  @override
  String get libColdEmptyTrashBtn => 'Svuota Cestino';

  @override
  String libCleanupTabCold(String count) {
    return 'Grandi fermi ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Duplicati ($count)';
  }

  @override
  String get libColdExportBtn => 'Esporta elenco';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'Cestino ($count)';
  }

  @override
  String get libFolderGoUp => 'Livello superiore';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos video · $subs cartelle · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos video · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Solo app';

  @override
  String get libFolderActions => 'Azioni cartella';

  @override
  String get libFolderOpen => 'Apri cartella';

  @override
  String get libFolderPlayAll => 'Riproduci tutto';

  @override
  String get libFolderUnhideMenu => 'Mostra (in Galleria)';

  @override
  String get libFolderHideMenu => 'Blocca e nascondi (Solo app)';

  @override
  String get libAiSearchEx1 => 'Preferiti visti di recente';

  @override
  String get libAiSearchEx2 => 'Fantascienza o azione oltre 10 min';

  @override
  String get libAiSearchEx3 => 'Clip divertenti del NAS';

  @override
  String get libAiSearchEx4 => 'Video HD di mare o viaggi';

  @override
  String libAiSearchFailed(String error) {
    return 'Ricerca IA fallita: $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'Tutti i video nell\'ambito sono indicizzati';

  @override
  String libAiSearchBackfillDone(String count) {
    return '$count video indicizzati';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Indicizzazione interrotta: $error';
  }

  @override
  String get libAiSearchTitle => 'Ricerca semantica IA';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Riproduci ($count)';
  }

  @override
  String get libAiSearchHint => 'Descrivi cosa vuoi guardare…';

  @override
  String get libAiSearchSubmit => 'Cerca';

  @override
  String get libAiSearchScopeAll => 'Tutti';

  @override
  String get libAiSearchScopeLocal => 'Locale';

  @override
  String get libAiSearchScopeNetwork => 'Rete (NAS)';

  @override
  String get libAiSearchTryLabel => 'Prova a chiedere:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'Intento IA · $count risultati';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Intento offline · $count risultati';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Indicizzazione silenziosa ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count video ancora senza riassunto/tag';
  }

  @override
  String get libAiSearchBackfillBtn => 'Indicizza altri 10';

  @override
  String get libAiSearchEmpty =>
      'Nessun risultato. Riprova o indicizza altri video.';

  @override
  String get libBadgeLocal => 'Locale';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Salvato definitivamente in $dest';
  }

  @override
  String get libCachePromoteFailed =>
      'Salvataggio fallito. File cache forse assente.';

  @override
  String get libCacheTasksTitle => 'Download e cache';

  @override
  String get libCacheClearFinished => 'Rimuovi completati';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Download ($total) · $active attivi';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Download ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Cache ($total) · $active attivi';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Cache ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Tutti ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Attivi ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Completati ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Nessun download definitivo\nSalvati in Movies/AIxPlayer ed esclusi dalla pulizia cache';

  @override
  String get libCacheEmptyDownloadsActive => 'Nessun download attivo';

  @override
  String get libCacheEmptyDownloadsCompleted => 'Nessun download completato';

  @override
  String get libCacheEmptyCachesAll =>
      'Nessuna cache temporanea\nRiproduci dalla rete o tocca Salva in cache locale';

  @override
  String get libCacheEmptyCachesActive => 'Nessuna attività cache attiva';

  @override
  String get libCacheEmptyCachesCompleted =>
      'Nessuna attività cache completata';

  @override
  String get libCacheStatusQueued => 'In coda…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'Scaricato $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'In pausa · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'In pausa · $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Completato · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Annullato';

  @override
  String libCacheStatusFailed(String error) {
    return 'Fallito: $error';
  }

  @override
  String get libCacheUnknownError => 'Errore sconosciuto';

  @override
  String get libCacheTooltipPause => 'Pausa';

  @override
  String get libCacheTooltipResume => 'Riprendi';

  @override
  String get libCacheTooltipCancel => 'Annulla';

  @override
  String get libCacheTooltipDeleteTask => 'Rimuovi attività';

  @override
  String get libCacheTooltipPromote => 'Salva per sempre';

  @override
  String get libCacheTooltipPlayDownload => 'Riproduci download';

  @override
  String get libCacheTooltipPlayCache => 'Riproduci cache';

  @override
  String get libTagBatchCreateCatsTitle => 'Crea categorie in blocco';

  @override
  String get libTagBatchCreateCatsSub => 'Separa con virgole o a capo:';

  @override
  String get libTagBatchCreateCatsHint =>
      'es. Genere, Stile, Cast\no una per riga';

  @override
  String get libTagCreateAction => 'Crea';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '$count categorie create';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Aggiungi tag a \"$category\"';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Separa con virgole, # o a capo (i tag in altre categorie verranno spostati):';

  @override
  String get libTagBatchAddToCatHint =>
      'es. Azione, Sci-Fi, Mistero\no #Dramma #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '$count tag aggiunti a \"$category\"';
  }

  @override
  String get libTagRenameCatTitle => 'Rinomina categoria';

  @override
  String get libTagCatNameLabel => 'Nome categoria';

  @override
  String libTagPickColorTitle(String category) {
    return 'Scegli colore per \"$category\"';
  }

  @override
  String get libTagApplyTplTitle => 'Applica modello';

  @override
  String get libTagAiGenTplBtn => 'Genera con IA';

  @override
  String get libTagTplMergeTitle => 'Unisci agli esistenti (Consigliato)';

  @override
  String get libTagTplMergeOnSub =>
      'Mantiene categorie e tag attuali; aggiunge solo i mancanti';

  @override
  String get libTagTplMergeOffSub =>
      'Sostituisce le categorie personalizzate con il modello scelto';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Modello \"$title\" applicato';
  }

  @override
  String get libTagTplApplyBtn => 'Applica';

  @override
  String get libTagAiGenTplProName => 'Generatore modelli IA';

  @override
  String get libTagAiGenTplProDesc =>
      'Generare modelli di categorie con IA è Pro. I modelli integrati restano gratuiti.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return '$count categorie generate e unite';
  }

  @override
  String get libTagNeedAtLeastOneCat => 'Crea prima almeno una categoria';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Sposta $count tag selezionati in';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count tag';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '$count tag spostati';
  }

  @override
  String get libTagNeedTwoToMerge => 'Seleziona almeno 2 tag da unire';

  @override
  String libTagMergedSnack(String count, String target) {
    return '$count tag uniti in #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Eliminare i tag selezionati?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Rimuove $count tag dalle categorie e da tutti i video (i file non vengono eliminati).';
  }

  @override
  String get libTagRemoveBtn => 'Rimuovi';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '$count tag rimossi';
  }

  @override
  String get libTagUngrouped => 'Senza gruppo';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Categoria: $category · $count video';
  }

  @override
  String get libTagMoveToOtherCat => 'Sposta in categoria';

  @override
  String get libTagRenameSyncAll => 'Rinomina (tutti i video)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Rimuovi dalla categoria (senza gruppo)';

  @override
  String get libTagDeleteFromAllVideos => 'Elimina da tutti i video';

  @override
  String get libTagRenameTitle => 'Rinomina tag';

  @override
  String get libTagNewNameLabel => 'Nuovo nome tag';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag rinominato in #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag rimosso dalla categoria';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag eliminato da tutti i video';
  }

  @override
  String get libTagAiPolicyTitle => 'Politica tag IA';

  @override
  String get libTagAiBuildTplShort => 'Modello IA';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Categorie ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Modelli';

  @override
  String get libTagBatchCreateShort => 'In blocco';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count tag · Tocca per comprimere';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count tag · Tocca per espandere';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Categoria \"$category\" eliminata';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Aggiungi tag in blocco';

  @override
  String get libTagDeleteCatMenu => 'Elimina categoria';

  @override
  String get libTagCatEmptyHint =>
      'Nessun tag. Tocca qui sotto per aggiungerne in blocco.';

  @override
  String get libTagBatchAddShort => 'Aggiungi tag';

  @override
  String get libTagSearchHint => 'Cerca tag…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Senza gruppo ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Non usati ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Seleziona visibili';

  @override
  String get libTagEmptyFilter => 'Nessun tag corrispondente';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count video';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count selezionati';
  }

  @override
  String get libTagManagerTitle => 'Categorie e tag';

  @override
  String get libTagMultiSelectTooltip => 'Selezione multipla';

  @override
  String libTagPoolTab(String count) {
    return 'Tutti i tag ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Sposta';

  @override
  String get libTagMergeBtn => 'Unisci';

  @override
  String get libTagCleanupBtn => 'Rimuovi';

  @override
  String libTagParsedCount(String count) {
    return 'Rilevati $count:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'Unisci $count tag';
  }

  @override
  String get libTagMergeDialogSub =>
      'Questi tag saranno uniti in uno solo su tutti i video:';

  @override
  String get libTagMergeTargetLabel => 'Nome tag finale';

  @override
  String get libTagMergeConfirmBtn => 'Unisci';

  @override
  String get libTagAiTplEmptyErr =>
      'L\'IA non ha restituito categorie valide. Aggiungi una descrizione e riprova.';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Generazione fallita: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'Generatore categorie IA';

  @override
  String get libTagAiTplDialogSub =>
      'Descrivi il tipo di libreria o preferenze (opzionale; l\'IA legge anche titoli e tag):';

  @override
  String get libTagAiTplDialogHint =>
      'es. Anime e MMD, Vlog campeggio, Film sci-fi…';

  @override
  String get libTagAiTplGenerating => 'Generazione…';

  @override
  String get libTagAiTplGenAndMerge => 'Genera e unisci';

  @override
  String get libSrcPasswordSavedKeep => 'Password (salvata · vuoto mantiene)';

  @override
  String get libSrcPasswordKeepOrig => 'Password (vuoto mantiene attuale)';

  @override
  String get libSrcPasswordKeep => 'Password (vuoto mantiene)';

  @override
  String get libSrcPasswordOptional => 'Password (opzionale)';

  @override
  String get libSrcNeedHost => 'Inserisci prima host o indirizzo IP';

  @override
  String get libSrcFetchingShares => 'Recupero condivisioni SMB…';

  @override
  String get libSrcNoSharesFound =>
      'Connesso, ma nessuna condivisione visibile. Inserisci manualmente o controlla i permessi.';

  @override
  String libSrcSharesFound(String count) {
    return 'Trovate $count condivisioni. Seleziona per aggiungere.';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count cond.)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Condivisione selezionata: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '$count condivisioni selezionate: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Recupero condivisioni fallito: $error';
  }

  @override
  String get libSrcFetchingExports => 'Recupero export NFS…';

  @override
  String get libSrcNoExportsFound =>
      'Connesso, ma nessun export visibile. Inserisci manualmente (es. /volume1/video).';

  @override
  String libSrcExportsFound(String count) {
    return 'Trovati $count export. Scegline uno.';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Scegli export NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Export selezionato: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Recupero export fallito: $error';
  }

  @override
  String get libSrcNeedHostAndExport =>
      'Inserisci prima host e percorso export';

  @override
  String get libSrcNeedExportPath =>
      'Inserisci o sfoglia prima un percorso export';

  @override
  String get libSrcTestingNfs => 'Test connessione NFS…';

  @override
  String get libSrcTestNfsOk => 'Connesso. Export NFS accessibile.';

  @override
  String libSrcTestFailed(String error) {
    return 'Connessione fallita: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Inserisci prima l\'URL WebDAV';

  @override
  String get libSrcTestingWebDav => 'Test connessione WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'Unità WebDAV';

  @override
  String get libSrcTestWebDavOk => 'Connesso. Cartella WebDAV accessibile.';

  @override
  String get libSrcCloudGuideTitle => 'Montare cloud tramite WebDAV';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Avvia OpenList (AList) o CloudDrive2 su PC, NAS o router e accedi al tuo cloud.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Attiva WebDAV (redirect 302 consigliato su OpenList per streaming diretto CDN).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Inserisci http://<IP-LAN>:<porta>/dav e credenziali qui, tocca Testa e salva.';

  @override
  String get libSrcCloudGuideNote =>
      'Nota: Montare via WebDAV è il metodo più stabile e sicuro quando le API ufficiali sono limitate.';

  @override
  String get libSrcNeedHostAndShare =>
      'Inserisci host e seleziona prima una condivisione';

  @override
  String get libSrcTestingConn => 'Test connessione…';

  @override
  String get libSrcTestSmbOk => 'Connesso. Condivisione accessibile.';

  @override
  String get libSrcWebDemoDir => 'Cartella demo Web';

  @override
  String get libSrcPickLocalDirTitle => 'Seleziona cartella video locale';

  @override
  String get libSrcDefaultLocalFolder => 'Cartella locale';

  @override
  String get libSrcDefaultLocalDirName => 'Directory locale';

  @override
  String get libSrcDefaultFeedName => 'Feed remoto';

  @override
  String get libSrcNeedNfsExport => 'Inserisci o seleziona prima un export NFS';

  @override
  String get libSrcNeedSmbShare =>
      'Inserisci o seleziona prima una condivisione SMB';

  @override
  String get libSrcEditLocalTitle => 'Modifica cartella locale';

  @override
  String get libSrcEditNetworkTitle => 'Modifica fonte di rete';

  @override
  String get libAddLocalDir => 'Aggiungi cartella locale';

  @override
  String get libAddNetworkResource => 'Aggiungi fonte di rete';

  @override
  String get libSrcAddTitle => 'Aggiungi fonte';

  @override
  String get libSrcLocalFolderSeg => 'Cartella locale';

  @override
  String get libSrcProtocolLabel => 'Protocollo';

  @override
  String get libSrcProtoWebDav => 'WebDAV (incl. Cloud)';

  @override
  String get libSrcProtoFeed => 'Feed M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'Nome visualizzato (opzionale)';

  @override
  String get libSrcWebDavUrlLabel => 'URL WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'Nome utente (opzionale)';

  @override
  String get libSrcCloudHintTitle => 'Usi un cloud drive?';

  @override
  String get libSrcCloudGuideBtn => 'Guida';

  @override
  String get libSrcCloudHintSub =>
      'Monta tramite OpenList / AList / CloudDrive2 come WebDAV e inserisci l\'URL qui sopra (302 supportato).';

  @override
  String get libSrcOpenListName => 'Unità OpenList';

  @override
  String get libSrcCloudDrive2Name => 'Unità CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'Host / IP *';

  @override
  String get libSrcPortLabel => 'Porta';

  @override
  String get libSrcExportPathRequiredLabel => 'Percorso export *';

  @override
  String get libSrcNfsExportHelper =>
      'Attiva porte insicure sul NAS; rw richiesto per elimina/Cestino';

  @override
  String get libSrcBrowseBtn => 'Sfoglia';

  @override
  String get libSrcSubdirOptionalLabel => 'Sottocartella (opzionale)';

  @override
  String get libSrcFeedUrlLabel => 'URL del feed';

  @override
  String get libSrcFeedFormatLabel => 'Formato';

  @override
  String get libSrcFeedFormatAuto => 'Auto (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'Playlist M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON / MacCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (opzionale)';

  @override
  String get libSrcAllLocalVideosChip => 'Tutti i video locali';

  @override
  String get libSrcLocalLibraryShort => 'Libreria locale';

  @override
  String get libSrcDirPathLabel => 'Percorso cartella';

  @override
  String get libSrcPickBtn => 'Sfoglia';

  @override
  String get libSrcSmbUserLabel => 'Utente (vuoto = ospite)';

  @override
  String get libSrcShareRequiredLabel => 'Condivisione *';

  @override
  String get libSrcShareHint => 'movies o sfoglia';

  @override
  String get libSrcShareHelper =>
      'Tocca Sfoglia per scegliere più condivisioni; ometti /';

  @override
  String get libSrcMultiShareRootHelper =>
      'Scansiona la radice di ogni condivisione';

  @override
  String get libSrcDomainOptionalLabel => 'Workgroup / Dominio (opzionale)';

  @override
  String get libSrcTestConnBtn => 'Testa';

  @override
  String get libSrcSaveAndScanBtn => 'Salva e scansiona';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Seleziona condivisioni ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '$selected / $total selezionate';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'OK ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Libreria demo Web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return ' ($count offline)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '$count video analizzati';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Analisi fallita: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '$count video messi in cache locale';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Cache fallita: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '$count cache locali svuotate';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '$count video ripristinati';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return '$count video ripristinati dal Cestino';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '$restored ripristinati, $failed falliti. Controlla cartella originale o conflitti di nome.';
  }

  @override
  String get libRestoreCancelled => 'Ripristino annullato';

  @override
  String libRestoreFailed(String error) {
    return 'Ripristino fallito: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Eliminare definitivamente?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'Eliminare $count video selezionati ($size) per sempre? Irreversibile.';
  }

  @override
  String get libPermDeleteBtn => 'Elimina per sempre';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '$count video eliminati definitivamente';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '$count video spostati nel Cestino';
  }

  @override
  String get libCleanupCancelled => 'Annullato';

  @override
  String get libDeleteSourceTitle => 'Rimuovi fonte';

  @override
  String libDeleteSourceBody(String name) {
    return 'Rimuovere \"$name\"?\nVerranno cancellati i record in libreria senza eliminare i file originali su dispositivo o NAS.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return '\"$name\" rimossa';
  }

  @override
  String get libSourceEditConfig => 'Modifica';

  @override
  String get libSourceRescan => 'Riscansiona';

  @override
  String get libSourceSpeedTest => 'Test velocità';

  @override
  String get libScanCancelledNote =>
      ' (fermata prima; elementi trovati mantenuti)';

  @override
  String get libScanLimitNote => ' (limite raggiunto; prova una sottocartella)';

  @override
  String libScanSkippedNote(String count) {
    return ', $count cartelle fallite saltate';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', $count record obsoleti rimossi';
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
    return 'Scansione completata: $count video in \"$name\"$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Scansione completata: $count video in \"$name\", $removed record obsoleti rimossi';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Scansione completata: $count video in \"$name\"';
  }

  @override
  String libScanFailed(String error) {
    return 'Scansione fallita: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Consenti accesso a tutti i file';

  @override
  String get libAllFilesAccessBody =>
      'Nascondere le cartelle richiede questo permesso una sola volta. Poi nascondere e ripristinare richiede un tocco.';

  @override
  String get libAllFilesAccessGrantBtn => 'Concedi';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'Accesso negato. Occultamento cartella annullato.';

  @override
  String get libMigrateLegacyTitle => 'Migrare vecchi video privati?';

  @override
  String get libMigrateLegacyBody =>
      'I video migrati si aprono direttamente in Libreria e Feed sotto il blocco app.';

  @override
  String libMigrateLegacyDone(String count) {
    return '$count video migrati nei download privati';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Migrazione incompleta: $error';
  }

  @override
  String get libContinueBtn => 'Continua';

  @override
  String get libLockHideShort => 'Blocca e nascondi';

  @override
  String get libIosMoveProDesc =>
      'Sposta i video di Foto nella memoria privata dell\'app.';

  @override
  String get libIosFilesAppName => 'File';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'Ripristinare $count video in $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return 'Bloccare e nascondere $count video?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'I video ripristinati appariranno in $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'I video ripristinati appariranno in $dest come nuovi elementi.';
  }

  @override
  String libIosLockBody(String size) {
    return 'Circa $size saranno importati; iOS chiederà di eliminare gli originali dopo verifica. Influisce su iCloud. Disinstallare AIxPlayer elimina i video privati—fai backup.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Ripristinato in $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Spostato in memoria privata (solo AIxPlayer)';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Incompleto. Aggiorna la Libreria per verificare: $error';
  }

  @override
  String get libIosLockFolderTitle =>
      'Bloccare e nascondere l\'intera cartella?';

  @override
  String get libIosLockFolderBody =>
      'Tutti i file passano da File ad AIxPlayer e vengono eliminati disinstallando l\'app. Fai backup.';

  @override
  String get libToggleFolderVisFailed =>
      'Impossibile cambiare visibilità della cartella';

  @override
  String libFolderHiddenSnack(String name) {
    return '\"$name\" nascosta (Solo app)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '\"$name\" mostrata (galleria riscansionata)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Aggiornato: $count nuovi video locali';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Libreria locale aggiornata ($count video)';
  }

  @override
  String get libNetRefreshFailed =>
      'Aggiornamento rete fallito. Controlla la connessione.';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count fonti fallite';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Rete aggiornata ($count video$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Duplicati e pulizia spazio';

  @override
  String get libCleanupProDesc =>
      'Analisi file grandi vecchi e duplicati tramite impronta sono Pro. Elimina e Cestino restano gratuiti.';

  @override
  String libCleanupFailed(String error) {
    return 'Pulizia fallita: $error';
  }

  @override
  String get libIosUnknownLocalSource =>
      'Impossibile verificare l\'origine locale del video';

  @override
  String libIosDeletedCount(String count) {
    return '$count video eliminati';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '$count eliminati, $failed falliti (record mantenuti)';
  }

  @override
  String get libLocalTrashEmpty => 'Il Cestino locale è vuoto';

  @override
  String get libEmptyLocalTrashTitle => 'Svuotare il Cestino locale?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Elimina tutti i video nel Cestino locale ($count, $size), inclusi quelli filtrati. I file in-app non sono recuperabili. Annullare l\'avviso di Foto ferma tutto.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Elimina tutti i video nel Cestino locale ($count, $size), inclusi quelli filtrati. I file in-app non sono recuperabili.';
  }

  @override
  String get libConfirmEmptyBtn => 'Svuota';

  @override
  String get libEmptyTrashCancelled => 'Annullato. Tutti i video mantenuti.';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Incompleto: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash svuotata ($count file liberati)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Ripristinato: $title';
  }

  @override
  String get libAiSearchProName => 'Ricerca semantica IA';

  @override
  String get libAiSearchProDesc =>
      'Ricerca semantica e riordino tra librerie sono Pro. Ricerca per parole chiave e filtri tag restano gratuiti.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Layout: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Scegli layout';

  @override
  String get libSortNewestShort => 'Più recenti';

  @override
  String get libSortOldestShort => 'Meno recenti';

  @override
  String get libSortNameAscShort => 'Nome A–Z';

  @override
  String get libSortNameDescShort => 'Nome Z–A';

  @override
  String get libSortSizeDescShort => 'Più grandi';

  @override
  String get libSortSizeAscShort => 'Più piccoli';

  @override
  String get libSortDurationDescShort => 'Più lunghi';

  @override
  String get libSortDurationAscShort => 'Più brevi';

  @override
  String get libSortLastPlayed => 'Visti di recente';

  @override
  String get libSortPlayCountDescShort => 'Più visti';

  @override
  String get libSortPlayCountAscShort => 'Meno visti';

  @override
  String get libSortColdLargeShort => 'Grandi fermi';

  @override
  String get libEmptyTrashIos => 'Il Cestino è vuoto';

  @override
  String get libEmptyTrashSwipe => 'Il Cestino (.swipe_trash) è vuoto';

  @override
  String get libEmptyUnwatched => 'Nessun video non visto';

  @override
  String get libEmptyDisliked => 'Nessun video non gradito';

  @override
  String get libEmptyCached => 'Nessun video di rete in cache';

  @override
  String libEmptySizeFilter(String range) {
    return 'Nessun video nella fascia ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Nessun video corrisponde a categorie/tag';

  @override
  String get libEmptyNetwork =>
      'Nessun video di rete. Supporta SMB / NFS / WebDAV.';

  @override
  String get libEmptyLocal =>
      'Nessun video locale. Scansiona il dispositivo o aggiungi una cartella.';

  @override
  String get libTagFilterSheetTitle => 'Filtra per categoria e tag';

  @override
  String get libManageCatsBtn => 'Gestisci';

  @override
  String get libSearchCatOrTagHint => 'Cerca categorie o tag…';

  @override
  String get libCatGroupSelected => 'Gruppo selezionato';

  @override
  String get libFilterWholeCat => 'Filtra gruppo';

  @override
  String get libCatTagFilterChip => 'Tag';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Tag ($count)';
  }

  @override
  String get libSortNewestOpt => 'Più recenti prima';

  @override
  String get libSortOldestOpt => 'Meno recenti prima';

  @override
  String get libSortSizeDescOpt => 'Dimensione: decrescente';

  @override
  String get libSortSizeAscOpt => 'Dimensione: crescente';

  @override
  String get libSortNameAscOpt => 'Nome: A–Z';

  @override
  String get libSortNameDescOpt => 'Nome: Z–A';

  @override
  String get libSortDurationDescOpt => 'Durata: decrescente';

  @override
  String get libSortDurationAscOpt => 'Durata: crescente';

  @override
  String get libSortPlayCountDescOpt => 'Più riprodotti';

  @override
  String get libSortPlayCountAscOpt => 'Meno riprodotti';

  @override
  String get libSortColdLargeOpt => 'Grandi fermi prima';

  @override
  String get libCloseSortMenu => 'Chiudi ordinamento';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count offline)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nVengono mostrati i record in cache; i video in cache restano riproducibili.';
  }

  @override
  String get libCheckingSourcesBtn => 'Controllo';

  @override
  String get libSortModeTooltip => 'Ordina';

  @override
  String get libClearFiltersBtn => 'Rimuovi filtri';

  @override
  String get libRestoreToPhotosBtn => 'Ripristina in Foto';

  @override
  String get libRestoreBtn => 'Ripristina';

  @override
  String get libBatchClearCacheBtn => 'Svuota cache';

  @override
  String get libBatchCacheSelectedBtn => 'Cache';

  @override
  String get libBatchAiEnrichBtn => 'Tag IA';

  @override
  String get libIosMovingBanner =>
      'Spostamento e verifica video. Tieni l\'app aperta.';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (tocca cicla · tieni scegli)';
  }

  @override
  String get libSearchVideosHint => 'Cerca video…';

  @override
  String get libClearSearchTooltip => 'Cancella ricerca';

  @override
  String get libMoreActionsTooltip => 'Altro';

  @override
  String libScanAllLocalDone(String count) {
    return 'Scansione completata: $count video trovati';
  }

  @override
  String get libMigrateLegacyMenu => 'Migra vecchi video privati';

  @override
  String get libScanAllLocalMenu => 'Scansiona tutti i video locali';

  @override
  String get libCacheTasksMenu => 'Download e cache';

  @override
  String get libManageSourceTooltip => 'Opzioni fonte';

  @override
  String get libFilterUnwatched => 'Non visti';

  @override
  String get libFilterCached => 'In cache';

  @override
  String get libEmptyLocalTrashTooltip => 'Svuota Cestino locale';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'Scansione WebDAV: $dirs cartelle · $videos video · $concurrency×';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return 'Scansione $protocol: $dirs cartelle · $videos video$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · $count saltate';
  }

  @override
  String get libStopBtn => 'Stop';

  @override
  String get libAddNetworkSourceBtn => 'Aggiungi fonte di rete';

  @override
  String get libCurrentFolderEmpty => 'Nessun video in questa cartella';

  @override
  String get libBackToRootBtn => 'Torna alla radice';

  @override
  String get libFolderLockProName => 'Cartelle private nascoste';

  @override
  String get libFolderLockProDesc =>
      'Le cartelle bloccate restano visibili solo in AIxPlayer e nascoste dalla galleria. Passa a Pro.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Test velocità · $name';
  }

  @override
  String get libSpeedTestRunning => 'Test latenza e velocità di lettura…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Latenza: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Lettura: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Campione: $mb MB / ${sec}s';
  }

  @override
  String get libSpeedTestNoVideos => 'Nessun video in questa fonte per il test';

  @override
  String get libSpeedTestNoSample => 'Impossibile misurare la velocità';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Valutazione: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Test velocità fallito';

  @override
  String get libSpeedTestRetestBtn => 'Ritesta';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count ripr.';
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
