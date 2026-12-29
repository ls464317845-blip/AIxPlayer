// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppStringsDe extends AppStrings {
  AppStringsDe([String locale = 'de']) : super(locale);

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabLibrary => 'Mediathek';

  @override
  String get tabLocalLibrary => 'Lokal';

  @override
  String get tabNetworkLibrary => 'Netzwerk';

  @override
  String get tabBrowser => 'Browser';

  @override
  String get tabSettings => 'Optionen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get sectionAppearanceLanguage => 'Design & Sprache';

  @override
  String get themeTitle => 'App-Design';

  @override
  String get languageTitle => 'App-Sprache';

  @override
  String get followSystem => 'Systemsprache (Standard)';

  @override
  String get followSystemShort => 'System';

  @override
  String get followSystemSubtitle =>
      'Passt sich automatisch der Gerätesprache an (Top 20 optimiert)';

  @override
  String get searchLanguageHint => 'Land oder Sprache suchen…';

  @override
  String get languagePickerTitle => 'Sprache wählen (Top 20 optimiert)';

  @override
  String get themeIosDark => 'iOS Dunkel';

  @override
  String get themeIosLight => 'iOS Hell';

  @override
  String get themeObsidian => 'Kino Schwarzgold';

  @override
  String get themeAurora => 'Aurora Cyan';

  @override
  String get themeSakura => 'Sakura Nebel';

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
  String get sectionPlaybackStorage => 'Löschen & Cache';

  @override
  String get deleteMoveToTrashTitle =>
      'In .swipe_trash verschieben (empfohlen)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Im Papierkorb wiederherstellbar oder endgültig leerbar';

  @override
  String get deletePermanentTitle => 'Nach Bestätigung endgültig löschen';

  @override
  String get deletePermanentSubtitle =>
      'Direkt lokal oder auf dem NAS löschen (unwiderruflich)';

  @override
  String get thumbnailCacheTitle => 'Vorschaubild-Cache';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return '.nomedia-isoliert · Limit $cap · Belegt $size MB';
  }

  @override
  String get clearCacheButton => 'Leeren';

  @override
  String get cacheClearedSnack => 'Vorschaubild-Cache geleert';

  @override
  String get sectionPrivacy => 'Datenschutz & Sicherheit';

  @override
  String get privacyCurtainTitle => 'Im Hintergrund weichzeichnen & pausieren';

  @override
  String get privacyCurtainSubtitle =>
      'Verbirgt den Bildschirm sofort beim Verlassen der App';

  @override
  String get secureScreenTitle => 'Screenshots & Vorschau blockieren';

  @override
  String get secureScreenSubtitle =>
      'Blendet Inhalte im Android-App-Umschalter aus';

  @override
  String get appLockTitle => 'App-Sperre (PIN)';

  @override
  String get appLockSubtitle =>
      'Entsperren beim Start oder bei Rückkehr erforderlich';

  @override
  String get biometricTitle => 'Fingerabdruck / Face ID erlauben';

  @override
  String get sectionAiEngine => 'KI-Erkennung & Modell';

  @override
  String get aiSubtitle =>
      'Unterstützt multimodale Vision-Modelle (lokal oder Online-API) für Beschreibungen, Tags und semantische Suche.';

  @override
  String get saveAndTestConnection => 'Speichern & testen';

  @override
  String get testingConnection => 'Teste…';

  @override
  String get favorite => 'Favorit';

  @override
  String get favorited => 'Favorisiert';

  @override
  String get notInterested => 'Kein Interesse';

  @override
  String get undoNotInterested => 'Interesse wiederherstellen';

  @override
  String get markedNotInterestedSnack => 'Als „Kein Interesse“ markiert';

  @override
  String get undoAction => 'Rückgängig';

  @override
  String get manageTags => 'Tags verwalten';

  @override
  String get tagInputHint => 'Tags eingeben (mit Komma trennen)…';

  @override
  String get addTagButton => 'Hinzufügen';

  @override
  String get saveButton => 'Speichern';

  @override
  String get existingTagsTitle => 'Vorhandene Tags';

  @override
  String get enterFullscreen => 'Vollbild';

  @override
  String get exitFullscreen => 'Vollbild beenden';

  @override
  String get exitClearScreen => 'Klarsicht beenden';

  @override
  String get audioOnlyHeader => 'Audio-Modus · Hintergrundwiedergabe';

  @override
  String get switchToVideo => 'Zum Video';

  @override
  String get emptyFeedTitle => 'Noch keine Videos im Feed';

  @override
  String get emptyFeedSubtitle =>
      'Füge unter „Mediathek“ lokale Ordner oder NAS-Freigaben (SMB) hinzu.';

  @override
  String get scanLocalNow => 'Lokale Videos laden';

  @override
  String get goToLibrary => 'Zur Mediathek';

  @override
  String get viewsUnit => 'Aufrufe';

  @override
  String get libraryTitle => 'Mediathek';

  @override
  String get localLibraryTitle => 'Lokal';

  @override
  String get networkLibraryTitle => 'Netzwerk';

  @override
  String get allSources => 'Alle Quellen';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterFavorites => 'Favoriten';

  @override
  String get filterDisliked => 'Ignoriert';

  @override
  String get filterTrash => 'Papierkorb';

  @override
  String get searchLibraryHint => 'Titel oder Tag suchen…';

  @override
  String get tagMatchAny => 'Mind. eins';

  @override
  String get tagMatchAll => 'Alle';

  @override
  String get clearTagFilter => 'Tag-Filter löschen';

  @override
  String get batchSelect => 'Auswahl';

  @override
  String get exitBatchSelect => 'Auswahl beenden';

  @override
  String get selectAll => 'Alle';

  @override
  String get deselectAll => 'Keine';

  @override
  String get restoreInterested => 'Wiederherst.';

  @override
  String get deleteSelected => 'Löschen';

  @override
  String get autoPlayNext => 'Autoplay';

  @override
  String get autoPlayNextHint => 'Automatisch zum nächsten Video wechseln';

  @override
  String get cleanupToTrash => 'In den Papierkorb';

  @override
  String get tagFilterLabel => 'Tags';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonConfirm => 'Bestätigen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonCopy => 'Kopieren';

  @override
  String get commonClose => 'Schließen';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get commonRetry => 'Erneut';

  @override
  String get commonDone => 'Fertig';

  @override
  String get commonReset => 'Zurücksetzen';

  @override
  String get commonClear => 'Leeren';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonGotIt => 'Verstanden';

  @override
  String get commonUnknown => 'Unbekannt';

  @override
  String get commonEnabled => 'Aktiv';

  @override
  String get commonDisabled => 'Aus';

  @override
  String get commonLoading => 'Lädt…';

  @override
  String get commonRefresh => 'Aktualisieren';

  @override
  String get commonSearch => 'Suche';

  @override
  String get commonMore => 'Mehr';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Ja';

  @override
  String get commonNo => 'Nein';

  @override
  String get commonNever => 'Nie';

  @override
  String commonSeconds(String count) {
    return '$count Sek.';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'AIxPlayer Pro Lifetime';

  @override
  String get proHeroSubtitle =>
      'Einmalzahlung · Offline auf allen Geräten · Alle Updates inkl.';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Aktiviert: $tier (Nr. $id)';
  }

  @override
  String get proPromoBanner =>
      'Aktion: ¥4.9 (statt ¥24.9), gültig 3 Monate, lebenslange Lizenz.';

  @override
  String get proBenefitsTitle => 'Pro-Vorteile';

  @override
  String get proBenefitVaultTitle => 'Ordner privat verstecken';

  @override
  String get proBenefitVaultSub =>
      'Schreibt .nomedia: nur in AIxPlayer sichtbar, nicht in der Galerie';

  @override
  String get proBenefitAiTitle => 'KI-Sortierung & Suche';

  @override
  String get proBenefitAiSub =>
      'Auto-Tags per Vision, semantische Suche, KI-Feed & Vorlagen';

  @override
  String get proBenefitThemesTitle => '10 Designs & eigene Icons';

  @override
  String get proBenefitThemesSub =>
      'Catppuccin, Tokyo Night, Nord, Rosé Pine & eigenes Favoriten-Icon';

  @override
  String get proBenefitDownloadsTitle => 'Unbegrenzte Downloads';

  @override
  String get proBenefitDownloadsSub =>
      'Hebt das Limit von 3/Tag auf: Multi-Thread & Fortsetzen';

  @override
  String get proBenefitStatsTitle => 'Statistiken & Aufräumhilfe';

  @override
  String get proBenefitStatsSub =>
      'Duplikatsuche, große Altdateien & Tag-/Wochen-/Monats-/Jahresberichte';

  @override
  String get proBenefitPriorityTitle => 'Priorität & frühe Betas';

  @override
  String get proBenefitPrioritySub =>
      'Schnellere Umsetzung von Wünschen und Vorabzugang zu Features';

  @override
  String get proPromoSectionTitle => 'Lifetime-Einführungsaktion';

  @override
  String get proPromoSectionSub =>
      'Aktionsphase läuft 3 Monate. Käufer behalten Pro lebenslang ohne Aufpreis.';

  @override
  String get proPromoTag => 'Aktion';

  @override
  String get proPromoPermanentNote => 'Einmalzahlung · Danach regulär ¥24.9';

  @override
  String get proPromoOriginalPrice => 'Regulär ¥24.9';

  @override
  String get proHowToBuyTitle => 'Lizenzschlüssel erhalten';

  @override
  String get proHowToBuyStepsZh =>
      '1. Offizielle QQ-Gruppennummer kopieren und beitreten\n2. Admin kontaktieren, um einen Key (AIX-...) zu erhalten\n3. Key in der App einfügen und Pro offline freischalten';

  @override
  String proOfficialQqGroup(String group) {
    return 'Offizielle QQ-Gruppe: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'QQ-Gruppe kopiert: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'QQ-Gruppe $group kopiert. In QQ suchen und Admin kontaktieren.';
  }

  @override
  String get proCopyQqBuyBtn => 'QQ-Gruppe zum Kauf kopieren';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Offizielles GitHub-Repository unten kopieren oder öffnen\n2. Issue öffnen und einen Pro-Lizenzschlüssel (AIX-...) anfragen\n3. Schlüssel in der App einfügen und Pro offline freischalten';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'GitHub-Link kopiert: $url';
  }

  @override
  String get proCopyGithubBtn => 'GitHub-Link kopieren';

  @override
  String get proEnterExistingKeyBtn => 'Ich habe einen Key, aktivieren';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '„$feature“ ist eine Pro-Funktion. Wiedergabe, manuelle Tags, lokale .nfo, Basis-Designs und 3 Downloads/Tag bleiben kostenlos.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Lifetime-Aktionsangebot:\n· Aktion ¥4.9 (regulär ¥24.9)\n· Endet in 3 Monaten';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Kontakt für Lizenzschlüssel:\nQQ-Gruppe: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Auf GitHub nach einem Lizenzschlüssel fragen:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Key eingeben';

  @override
  String get proBuyCodeBtn => 'Key kaufen';

  @override
  String get proActivateDialogTitle => 'AIxPlayer Pro aktivieren';

  @override
  String get proActivateDesc =>
      'Offline-Schlüssel beginnend mit AIX- einfügen, um alle Pro-Funktionen ohne Internet zu aktivieren.';

  @override
  String get proActivateEmptyErr => 'Bitte Key eingeben (beginnt mit AIX-)';

  @override
  String get proActivateInvalidErr =>
      'Key ungültig, abgelaufen oder falsches Format. Bitte prüfen.';

  @override
  String proActivatedSnack(String tier, String id) {
    return '$tier aktiviert (Nr. $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Noch kein Key? Aktion ¥4.9 (regulär ¥24.9, noch 3 Monate). QQ-Gruppe: $group.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Noch kein Key? Kontaktiere den Autor über GitHub ($url) für eine Lifetime-Lizenz.';
  }

  @override
  String get proActivateBuyRowBtn => 'Kaufen · Pro-Vorteile & Preise ansehen';

  @override
  String get proClearLicenseBtn => 'Lizenz löschen';

  @override
  String get proActivateNowBtn => 'Aktivieren';

  @override
  String get proTierFounder50 => 'Gründer-Mitglied';

  @override
  String get proTierEarly100 => 'Early-Bird-Gründer';

  @override
  String get proTierEarly300 => 'Early-Bird Lifetime';

  @override
  String get proTierEarly500 => 'Pionier Lifetime';

  @override
  String get proTierDefault => 'Pro Lifetime';

  @override
  String get speedQualityLatencyOnly => 'Nur Latenztest';

  @override
  String get speedQualityUltra => 'Ultraschnell (4K nativ flüssig)';

  @override
  String get speedQualitySmooth => 'Flüssig (1080p / 4K problemlos)';

  @override
  String get speedQualityGood => 'Gut (1080p flüssig)';

  @override
  String get speedQualitySlow => 'Langsam (hohe Bitraten ruckeln)';

  @override
  String get cacheStrategyInstant => 'Sofort cachen';

  @override
  String get cacheStrategyBalanced => 'Ausgewogen';

  @override
  String get cacheStrategyDeepWatch => 'Nach Ansehen (Standard)';

  @override
  String get cacheStrategyDisabled => 'Nur Streaming';

  @override
  String get cacheStrategyInstantDesc =>
      'Lädt sofort beim Start komplett (ideal bei schnellem WLAN)';

  @override
  String get cacheStrategyBalancedDesc =>
      'Cached ab ≥ 5 Sek. oder ≥ 30 %, spart Speicher';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Cached ab ≥ 15 Sek. oder ≥ 60 %, sehr sparsam';

  @override
  String get cacheStrategyDisabledDesc =>
      'Nur Live-Streaming ohne lokalen Cache';

  @override
  String get cacheRetention1Day => '1 Tag';

  @override
  String get cacheRetention3Days => '3 Tage';

  @override
  String get cacheRetention7Days => '7 Tage (Standard)';

  @override
  String get cacheRetention30Days => '30 Tage';

  @override
  String get cacheRetentionForever => 'Dauerhaft';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (Standard)';

  @override
  String get cacheTriggerAuto => 'Auto-Cache';

  @override
  String get cacheTriggerManual => 'Manuell';

  @override
  String get cachePausedDownload => 'Download pausiert';

  @override
  String get cacheCanceledDownload => 'Download abgebrochen';

  @override
  String get aiModeStrict => 'Strikt (vorhandene)';

  @override
  String get aiModePreferExisting => 'Vorhandene + leicht ergänzen';

  @override
  String get aiModeFree => 'Frei generieren';

  @override
  String get aiModeStrictDesc =>
      'Nutzt nur ausgewählte Tags; erfindet niemals neue.';

  @override
  String get aiModePreferExistingDesc =>
      'Bevorzugt vorhandene Tags, ergänzt max. 1–2 neue.';

  @override
  String get aiModeFreeDesc =>
      'KI generiert frei Tags anhand von Bild und Titel.';

  @override
  String get portraitAutoClear1s => '1 Sek.';

  @override
  String get portraitAutoClear3s => '3 Sek. (Standard)';

  @override
  String get portraitAutoClear5s => '5 Sek.';

  @override
  String get portraitAutoClear10s => '10 Sek.';

  @override
  String get portraitAutoClearNever => 'Nie';

  @override
  String get favIconHeart => 'Sanftes Herz';

  @override
  String get favIconStar => 'Runder Stern';

  @override
  String get favIconBookmark => 'Lesezeichen';

  @override
  String get favIconDiamond => 'Diamant';

  @override
  String get favIconSparkle => 'Funkeln';

  @override
  String get favIconCustom => 'Eigenes Icon';

  @override
  String get favIconHidden => 'Ausblenden';

  @override
  String get edgeSpeedTiered => 'Stufenleiste (empf.)';

  @override
  String get edgeSpeedCapsule => 'Dicke Kapsel';

  @override
  String get edgeSpeedTieredDesc =>
      'Zeigt 2x / 1.5x / 1.25x / 1x / 0.75x übersichtlich an';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Schmale halbtransparente Kapsel, verschwindet nach 1 Sek.';

  @override
  String get edgeActionVariableSpeed => 'Stufen-Tempo';

  @override
  String get edgeActionFixed2xLock => 'Fest 2x (wischen sperren)';

  @override
  String get edgeActionMenu => 'Wiedergabemenü';

  @override
  String get edgeActionDeleteSlide => 'Löschen (wischen bestät.)';

  @override
  String get edgeActionFixed2xLockShort => 'Fest 2x';

  @override
  String get edgeActionMenuShort => 'Menü';

  @override
  String get edgeActionDeleteSlideShort => 'Wisch-Löschen';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Lang drücken: 5 Stufen, hoch/runter wählen, loslassen aktiviert';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Lang drücken: 2x, zum Schloss wischen zum Sperren';

  @override
  String get edgeActionMenuDesc =>
      'Öffnet an beiden Rändern das Wiedergabemenü';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Zeigt Lösch-Blase; hineinwischen und loslassen zum Löschen';

  @override
  String get videoFitContain => 'Einpassen';

  @override
  String get videoFitCover => 'Ausfüllen';

  @override
  String get videoFitFill => 'Strecken';

  @override
  String get libBrowseFolder => 'Ordner';

  @override
  String get libBrowseGrid2 => '2er-Raster';

  @override
  String get libBrowseGrid3 => '3er-Raster';

  @override
  String get libBrowseList => 'Liste';

  @override
  String get feedSourceAll => 'Alle Videos';

  @override
  String get feedSourceLocalOnly => 'Nur lokal';

  @override
  String get feedSourceNetworkOnly => 'Nur Netzwerk';

  @override
  String get feedSourceCustom => 'Benutzerdef.';

  @override
  String get feedSourceAllDesc => 'Mischt alle lokalen und Netzwerk-Videos';

  @override
  String get feedSourceLocalOnlyDesc => 'Zeigt nur lokale Videos auf dem Gerät';

  @override
  String get feedSourceNetworkOnlyDesc => 'Zeigt nur SMB / WebDAV / Feeds';

  @override
  String get feedSourceCustomDesc => 'Zeigt nur ausgewählte Quellen';

  @override
  String get netThumbAlways => 'Immer auto';

  @override
  String get netThumbCachedOnly => 'Bei Bedarf (empf.)';

  @override
  String get netThumbDisabled => 'Aus';

  @override
  String get netThumbAlwaysDesc =>
      'Erstellt automatisch Vorschauen beim Durchsuchen';

  @override
  String get netThumbCachedOnlyDesc =>
      'Speichert Vorschau erst bei Cache oder ab 3 Sek. Wiedergabe';

  @override
  String get netThumbDisabledDesc =>
      'Keine Netzwerk-Vorschauen, nur Platzhalter';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (Standard)';

  @override
  String get iosDestAsk => 'Jedes Mal fragen';

  @override
  String get iosDestAskDesc => 'Speicherort vor jedem Download wählen';

  @override
  String get iosDestPhotos => 'Fotos-App';

  @override
  String get iosDestPhotosDesc => 'Direkt in der iPhone-Fotos-App sichtbar';

  @override
  String get iosDestFiles => 'Dateien · AIxPlayer';

  @override
  String get iosDestFilesDesc => 'Im App-Ordner gespeichert, nicht in Fotos';

  @override
  String get iosDestPrivate => 'Nur in AIxPlayer';

  @override
  String get iosDestPrivateDesc =>
      'Privater App-Ordner (wird bei Deinstallation gelöscht)';

  @override
  String get iosDestDialogTitle => 'Speicherort wählen';

  @override
  String get iosDestRemember => 'Auswahl merken';

  @override
  String get dupReasonFingerprint =>
      'Größe & Kopf-/End-Fingerabdruck identisch';

  @override
  String get dupReasonNameSize => 'Dateiname & Größe identisch';

  @override
  String get dupReasonSimilarTitle =>
      'Normalisierter Titel gleich (evtl. andere Qualität)';

  @override
  String get updateErrRateLimited =>
      'Zu viele GitHub-Anfragen, später erneut versuchen';

  @override
  String updateErrHttp(String code) {
    return 'Prüfung fehlgeschlagen (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Keine Remote-Version gefunden';

  @override
  String get updateErrTimeout =>
      'Zeitüberschreitung: GitHub ggf. nicht erreichbar';

  @override
  String get updateErrParse => 'Versionsinfos konnten nicht gelesen werden';

  @override
  String get updateErrNetwork => 'Netzwerkfehler: GitHub ggf. nicht erreichbar';

  @override
  String get updateUnknownVersion => 'Unbekannte Version';

  @override
  String get updateDlUnsupported =>
      'In-App-APK-Installation hier nicht unterstützt';

  @override
  String get updateDlUnsupportedWeb => 'Im Web nicht unterstützt';

  @override
  String updateDlFailedHttp(String code) {
    return 'Download fehlgeschlagen (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'Heruntergeladene Datei ist leer';

  @override
  String get updateDlCanceled => 'Download abgebrochen';

  @override
  String get privacyBiometricReason =>
      'Authentifizieren, um AIxPlayer zu entsperren';

  @override
  String get privacyLockTitle => 'AIxPlayer ist gesperrt';

  @override
  String get privacyLockSubtitle => 'PIN eingeben oder Biometrie nutzen';

  @override
  String get privacyPinHint => 'PIN eingeben';

  @override
  String get privacyPinWrong => 'Falsche PIN, erneut versuchen';

  @override
  String get privacyUnlockBtn => 'Entsperren';

  @override
  String get privacyBiometricBtn => 'Biometrie';

  @override
  String get privacyVaultUnavailableWeb =>
      'Ordner ausblenden ist im Web nicht verfügbar';

  @override
  String get defaultLocalSourceName => 'Lokale Mediathek (Standard)';

  @override
  String get defaultBrowserDownloadTag => 'Browser-Download';

  @override
  String get folderHideInvalidPath => 'Ungültiger Ordnerpfad';

  @override
  String get folderHideWebUnsupported =>
      'Galerie-Sichtbarkeit im Web nicht unterstützt';

  @override
  String get folderHideSimulated => 'Als versteckt markiert (Simulation)';

  @override
  String get folderUnhideDone => 'Wieder sichtbar';

  @override
  String get folderHideCleared => 'Versteckt-Status entfernt';

  @override
  String get folderHideNoNativeResult => 'Keine Antwort vom nativen Kanal';

  @override
  String get folderHideIosHint =>
      'iOS unterstützt kein .nomedia. Aktiviere Face ID in den Einstellungen.';

  @override
  String get folderHideRecorded => 'Versteckter Ordner gespeichert';

  @override
  String get folderUnhideRecorded => 'Versteckt-Status aufgehoben';

  @override
  String get folderHideFailed =>
      'Ordnersichtbarkeit konnte nicht geändert werden';

  @override
  String llmTestConnected(String code) {
    return 'Verbunden (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Unerwarteter Statuscode: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Verbindung fehlgeschlagen: $error';
  }

  @override
  String get errNetworkOpenStream => 'Videostream konnte nicht geöffnet werden';

  @override
  String get errNetworkEmptyStream => 'Leerer Videostream';

  @override
  String errSmbConnectFailed(String detail) {
    return 'SMB-Fehler: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'SMB-Anmeldung fehlgeschlagen: Zugangsdaten prüfen';

  @override
  String get errSmbShareNotFound => 'SMB-Freigabe nicht gefunden';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'WebDAV-Fehler: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'WebDAV-Anmeldung fehlgeschlagen: Zugangsdaten prüfen';

  @override
  String get errWebdavNotFound => 'WebDAV-Pfad nicht gefunden (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'NFS-Fehler: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'NFS-Mount fehlgeschlagen: Export & Rechte prüfen';

  @override
  String get errSourceTimeout =>
      'Zeitüberschreitung: Netzwerk oder Server prüfen';

  @override
  String errGenericFailed(String detail) {
    return 'Fehlgeschlagen: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Lesezeichen entfernt';

  @override
  String get brwBookmarkAdded => 'Zu Lesezeichen hinzugefügt';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Zu „$folder“ hinzugefügt';
  }

  @override
  String get brwSniffedTag => 'Erkannt';

  @override
  String get brwSniffedSourceName => 'Erkannte Videos';

  @override
  String get brwSavedToNetworkLib => 'In „Mediathek → Netzwerk“ gespeichert';

  @override
  String get brwDailyLimitTitle => 'Tageslimit erreicht';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'Gratis-Version: $limit Downloads/Tag ($usedToday/$limit genutzt). Reset um 0:00 Uhr. Streaming & Netzwerk-Favoriten bleiben unbegrenzt. Upgrade auf Pro für unbegrenzte Downloads.';
  }

  @override
  String get brwViewProBenefits => 'Pro ansehen';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Download nach $target gestartet…';
  }

  @override
  String get brwViewProgress => 'Fortschritt';

  @override
  String brwDownloadedTo(String target) {
    return 'Gespeichert in $target';
  }

  @override
  String get brwPlayNow => 'Abspielen';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Unterbrochen (Fortsetzen in Aufgaben): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Chrome-Lesezeichen exportieren';

  @override
  String get brwBookmarksExported =>
      'Lesezeichen exportiert (Chrome/Edge-kompatibel)';

  @override
  String get brwBookmarksCopiedHtml =>
      'Lesezeichen-HTML in Zwischenablage kopiert';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Chrome-/Edge-Lesezeichen importieren (HTML)';

  @override
  String get brwImportNoValidBookmarks => 'Keine gültigen Lesezeichen gefunden';

  @override
  String brwBookmarksImportedCount(String count) {
    return '$count neue Lesezeichen importiert';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Lesezeichen ($count)';
  }

  @override
  String get brwImportBtn => 'Import';

  @override
  String get brwExportChromeBtn => 'Export Chrome';

  @override
  String brwAllCount(String count) {
    return 'Alle ($count)';
  }

  @override
  String get brwUngrouped => 'Ohne Ordner';

  @override
  String get brwBookmarksEmpty =>
      'Keine Lesezeichen. Stern in der Adressleiste antippen.';

  @override
  String get brwBookmarkFolderEmpty => 'Keine Lesezeichen in diesem Ordner';

  @override
  String get brwMoveFolderTooltip => 'Verschieben';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Verlauf ($count)';
  }

  @override
  String get brwClearAll => 'Alle löschen';

  @override
  String get brwHistoryEmpty => 'Kein Verlauf';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Eruda-Fehler: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Öffne zuerst eine Webseite, um ein Skript auszuführen';

  @override
  String brwScriptRanOnPage(String name) {
    return '„$name“ ausgeführt';
  }

  @override
  String get brwHome => 'Start';

  @override
  String get brwHomeSearchHint => 'Suchen oder URL eingeben';

  @override
  String get brwGoTooltip => 'Los';

  @override
  String get brwFrequentSites => 'Häufige Seiten';

  @override
  String get brwMyBookmarks => 'Meine Lesezeichen';

  @override
  String get brwManageExport => 'Verwalten / Export';

  @override
  String get brwNavBack => 'Zurück';

  @override
  String get brwNavForward => 'Vor';

  @override
  String get brwStopLoading => 'Stopp';

  @override
  String get brwMenuTooltip => 'Menü';

  @override
  String get brwMenuBookmarks => 'Lesezeichen';

  @override
  String get brwMenuHistory => 'Verlauf';

  @override
  String get brwMenuDownloads => 'Downloads';

  @override
  String get brwMenuUserscripts => 'Via-Skripte';

  @override
  String get brwAdblockOn => 'Werbeblocker: EIN';

  @override
  String get brwAdblockOff => 'Werbeblocker: AUS';

  @override
  String get brwAddBookmark => 'Lesezeichen';

  @override
  String get brwReloadPage => 'Neu laden';

  @override
  String get brwBackToHome => 'Startseite';

  @override
  String get brwAddressBarHint => 'URL oder Suche';

  @override
  String get brwUnbookmarkTooltip => 'Entfernen';

  @override
  String get brwBookmarkTooltip => 'Merken';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Lade ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Lade ($count): $title · $size';
  }

  @override
  String get brwView => 'Öffnen';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Laden fehlgeschlagen: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Zur Startseite';

  @override
  String brwFoundVideosCount(String count) {
    return '$count Video(s) gefunden';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '$count Video(s) erkannt';
  }

  @override
  String get brwProbingDurationSize => 'Prüfe Dauer & Größe…';

  @override
  String get brwNoSniffedVideos => 'Keine herunterladbaren Videos erkannt';

  @override
  String get brwRenameFileTooltip => 'Umbenennen';

  @override
  String get brwProbing => 'Prüfe…';

  @override
  String brwVariantHighest(String label) {
    return '$label (Max.)';
  }

  @override
  String get brwPlay => 'Abspielen';

  @override
  String get brwDownload => 'Laden';

  @override
  String get brwCustomFileNameTitle => 'Dateiname anpassen';

  @override
  String get brwDownloadFileNameLabel => 'Dateiname (ohne Endung)';

  @override
  String get brwSelectedFileEmpty => 'Gewählte Datei ist leer';

  @override
  String brwScriptImported(String name) {
    return 'Skript importiert: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Via- / Userskripte ($count)';
  }

  @override
  String get brwErudaTitle => 'Seiten-Debugger (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'CDN bei Bedarf (0 MB App-Größe), schwebendes Debug-Icon';

  @override
  String get brwRun => 'Start';

  @override
  String get brwPasteUserscriptLabel =>
      'JS-Skript einfügen (unterstützt // ==UserScript==)';

  @override
  String get brwImportFile => 'Datei import.';

  @override
  String get brwAddScript => 'Hinzufügen';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Konsolen-Logs ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Keine Logs (console-Ausgaben & JS-Fehler erscheinen hier)';

  @override
  String get brwEditScriptTitle => 'Skript bearbeiten';

  @override
  String get brwScriptNameLabel => 'Skriptname';

  @override
  String get brwScriptMatchesLabel => 'URL-Muster (Komma, z. B. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'JS-Code';

  @override
  String get brwNameLabel => 'Name';

  @override
  String get brwFolderInputLabel => 'Ordner (leer = ohne Ordner)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Lesezeichen verschieben';

  @override
  String get brwFolderNameInputLabel => 'Ordnername (leer = ohne Ordner)';

  @override
  String get brwOpenWindowTitle => 'Fenster öffnen';

  @override
  String get brwCloseWindowTooltip => 'Fenster schließen';

  @override
  String get feedModeSequential => 'Reihenfolge';

  @override
  String get feedModeListLoop => 'Liste wiederh.';

  @override
  String get feedModeSingleLoop => 'Video wiederh.';

  @override
  String get feedModeShuffleNoRepeat => 'Zufall (ohne Wdh.)';

  @override
  String get feedModeSmartRecommend => 'KI-Empfehlung';

  @override
  String get feedModeUnwatchedRecommend => 'Ungesehen';

  @override
  String get feedDefaultLocalSourceName => 'Lokale Mediathek (Std.)';

  @override
  String get feedAiNotConfiguredTitle => 'KI nicht konfiguriert';

  @override
  String get feedAiNotConfiguredContent =>
      'Bitte richte zuerst die KI in den Einstellungen ein.';

  @override
  String get feedAiGoToSettingsBtn => 'Einrichten';

  @override
  String get feedIntroTitle => 'Feed-Tipps';

  @override
  String get feedIntroContent =>
      '· Lang drücken für Quelle (lokale/NAS-Ordner), Tempo, Details, Helligkeit & 200% Lautstärke.\n· Zum Beschleunigen halten und nach unten zum Schloss ziehen, um das Tempo zu sperren.';

  @override
  String get feedIntroDontShowAgain => 'Nicht mehr zeigen';

  @override
  String get feedIntroConfirm => 'OK';

  @override
  String get feedLocalCacheDeleted => 'Lokaler Cache gelöscht';

  @override
  String get feedLocalCacheStarted => 'Hintergrund-Caching gestartet';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'Video bereits dauerhaft heruntergeladen';

  @override
  String get feedPromotingCacheToDownload =>
      'Wandle Cache in dauerhaften Download um…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Gespeichert in $dest';
  }

  @override
  String get feedPromoteFailedRetry =>
      'Umwandlung fehlgeschlagen, erneut versuchen';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Dauerhafter Download nach $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Fortgesetzt bei $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'KI-Empfehlungen';

  @override
  String get feedProSmartRecommendDesc =>
      'KI-Empfehlungen sind in Pro verfügbar. Reihenfolge, Schleife und Zufall bleiben kostenlos.';

  @override
  String get feedProAiEnrichTitle => 'KI-Erkennung & Auto-Tags';

  @override
  String get feedProAiEnrichDesc =>
      'KI-Vision-Tagging ist in Pro verfügbar. Manuelle Tags & lokale .nfo bleiben kostenlos.';

  @override
  String get feedCastSystemHint =>
      'Aktiviere „Drahtlose Übertragung / Bildschirmspiegelung“ in den Systemeinstellungen';

  @override
  String get feedAiEnriching => 'Erkenne Inhalt & erstelle Tags…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source fertig: $count Tag(s) erstellt';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Fehler: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Endgültig löschen?';

  @override
  String feedDeletePermanentContent(String title) {
    return '„$title“ wird dauerhaft gelöscht (SMB ohne Papierkorb). Unwiderruflich.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Löschen';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'Datei fehlt, Eintrag bereinigt: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Fehler: Datei fehlt oder keine Berechtigung';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Gelöscht: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Löschen fehlgeschlagen: $error';
  }

  @override
  String get feedTrashCanceled => 'Abgebrochen, Video behalten';

  @override
  String feedTrashFailed(String error) {
    return 'Fehler: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Im Papierkorb: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Rückgängig fehlgeschlagen: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Aus Favoriten entfernt';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Langsames Netz · ~$speed, lang drücken zum Cachen';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Langsames Netz · WLAN wechseln oder cachen';

  @override
  String get feedVideoLoadFailed => 'Video konnte nicht geladen werden';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Ladefehler: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Netzwerkvideo nicht abspielbar. Verbindung und Server prüfen.';

  @override
  String get feedReloadVideo => 'Neu laden';

  @override
  String get feedUnlockScreenTooltip => 'Entsperren';

  @override
  String get feedLockScreenTooltip => 'Sperren';

  @override
  String get feedSpeedLabel => 'Tempo';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'KI · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Keine abspielbaren Videos';

  @override
  String get feedSourceSummaryAll => 'Alle (lokal + Netzwerk)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Eigene (keine gewählt)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Eigene ($sources Q. · $folders Ord.)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Eigene ($count Quellen)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Eigene: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Eigene: $names +$count';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Stammordner)';

  @override
  String get feedSourceSheetTitle => 'Feed-Quellen';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Quellen & Ordner ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Keine';

  @override
  String get feedSourceNoConfigured =>
      'Keine Quellen vorhanden. In „Mediathek“ scannen oder hinzufügen.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · Alle Ordner';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count Ordner gewählt';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Ordner einklappen';

  @override
  String get feedSourceExpandFoldersTooltip => 'Ordner im Baum wählen';

  @override
  String get feedSourceCollapseAll => 'Alle zuklappen';

  @override
  String get feedSourceExpandAll => 'Alle aufklappen';

  @override
  String get feedSourceRestoreAllFolders => 'Alle Ordner';

  @override
  String get feedOptFavoriteTapToCancel => 'Tippen zum Entfernen';

  @override
  String get feedOptNotFavorited => 'Kein Favorit';

  @override
  String get feedOptAiEnrichTitle => 'KI-Vision / Scraper';

  @override
  String get feedOptCachedDeleteTitle => 'Im Cache · Cache löschen';

  @override
  String get feedOptCacheToLocalTitle => 'Lokal cachen';

  @override
  String get feedOptCachedBadge => 'Gecached';

  @override
  String get feedOptTempCleanableBadge => 'Temporär';

  @override
  String get feedOptDownloadedTitle => 'Dauerhaft gespeichert';

  @override
  String get feedOptDownloadingTitle => 'Wird heruntergeladen…';

  @override
  String get feedOptPromoteCacheTitle => 'Cache dauerhaft speichern';

  @override
  String get feedOptDownloadPermanentTitle => 'Laden (dauerhaft)';

  @override
  String get feedOptDownloadedBadge => 'Geladen';

  @override
  String get feedOptDownloadingBadge => 'Lädt';

  @override
  String get feedOptQuickPromoteBadge => 'Sofort';

  @override
  String get feedOptExemptCleanBadge => 'Geschützt';

  @override
  String get feedOptVideoDetailsTitle => 'Videodetails';

  @override
  String get feedOptVideoDetailsTrailing => 'Codec / Aufl. / Bitrate';

  @override
  String get feedOptBrightnessTitle => 'Helligkeit';

  @override
  String get feedOptResetDefault => 'Standard';

  @override
  String get feedOptVolumeTitle => 'Lautstärke';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (Boost)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return '$percent% Boost';
  }

  @override
  String get feedOptVideoFitTitle => 'Bildformat';

  @override
  String get feedOptVideoZoomTitle => 'Bildzoom';

  @override
  String get feedOptPlaybackOrderTitle => 'Reihenfolge';

  @override
  String get feedOptCastTitle => 'Casten';

  @override
  String get feedOptCastTrailing => 'Drahtlose Übertragung';

  @override
  String get feedOptAudioOnlyTitle => 'Nur Audio';

  @override
  String get feedOptAudioOnlyOnTrailing => 'An (tippen aus)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Display aus / Hintergrund';

  @override
  String get feedOptClearScreenTitle => 'Klarsicht';

  @override
  String get feedOptRotateScreenTitle => 'Bildschirm drehen';

  @override
  String get feedOptClearScreenOffTrailing => 'Buttons & Text ausblenden';

  @override
  String get feedDetailsSourceLocal => 'Lokale Mediathek';

  @override
  String get feedDetailsSourceSmb => 'SMB-Netzwerkfreigabe';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV-Server';

  @override
  String get feedDetailsSourceNfs => 'NFS-Netzwerkfreigabe';

  @override
  String get feedDetailsSourceRemoteFeed => 'Feed / Erkannter Stream';

  @override
  String get feedDetailsSourceScript => 'Erweiterung';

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
  String get feedDetailsFieldResolution => 'Auflösung';

  @override
  String get feedDetailsFieldFps => 'FPS';

  @override
  String get feedDetailsFieldBitrate => 'Bitrate';

  @override
  String get feedDetailsFieldDuration => 'Dauer';

  @override
  String get feedDetailsFieldSize => 'Dateigröße';

  @override
  String get feedDetailsFieldSource => 'Quelle';

  @override
  String get feedDetailsFieldPath => 'Pfad / URL';

  @override
  String get feedSpeedPickerTitle => 'Wiedergabetempo';

  @override
  String get feedSpeedNormal1x => '1.0x Normal';

  @override
  String get feedZoomRestoredToast => 'Zoom zurückgesetzt';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Zoom $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Tempo 1x wiederhergestellt';

  @override
  String get feedSpeedLocked2xToast => 'Tempo 2x gesperrt';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Tempo: $speed';
  }

  @override
  String get feedZoomResetButton => 'Reset';

  @override
  String get feedDeleteReleaseConfirm => 'Loslassen zum Löschen';

  @override
  String get feedDeleteSlideInHint => 'Zum Löschen wischen';

  @override
  String get feedSpeedReleaseRestore1x => 'Loslassen für 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Loslassen zum Sperren (2x)';

  @override
  String get feedSpeedSlideDownLock2x => 'Hierher ziehen für 2x-Sperre';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Ziehen für Wahl · Loslassen: $speed';
  }

  @override
  String get setFavIconTitle => 'Favoriten-Icon';

  @override
  String get setFavIconBuiltinSection => 'Integrierte Icons';

  @override
  String get setFavIconCustomSection => 'Eigenes Icon';

  @override
  String get setFavIconCustomFeatureName => 'Eigenes Favoriten-Icon';

  @override
  String get setFavIconCustomProDesc =>
      'Eigene Bilder als Favoriten-Icon sind in Pro verfügbar. Integrierte Icons bleiben kostenlos.';

  @override
  String get setFavIconWebUnsupported => 'Bildimport im Web nicht unterstützt';

  @override
  String get setFavIconPickerTitle => 'Eigenes Icon wählen';

  @override
  String get setFavIconImportedSnack => 'Eigenes Icon übernommen';

  @override
  String get setFavIconImportRowTitle => 'Aus Galerie importieren (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Eigenes Icon aktiv, tippen zum Ändern';

  @override
  String get setFavIconImportEmptySub => 'Transparentes PNG empfohlen';

  @override
  String get setFavIconClearRestore => 'Eigenes Icon entfernen';

  @override
  String get setFavIconDisplayModeSection => 'Anzeige';

  @override
  String get setFavIconHiddenSub =>
      'Kein Icon im Player; Status im Menü und per Doppeltipp';

  @override
  String get setGestureTitle => 'Gesten';

  @override
  String get setGesturePortraitSection => 'Hochformat-Feed';

  @override
  String get setGestureLandscapeSection => 'Querformat-Vollbild';

  @override
  String get setGestureVerticalSection =>
      'Vertikal wischen (linkes / rechtes Viertel)';

  @override
  String get setGestureLeftBrightnessTitle => 'Links wischen: Helligkeit';

  @override
  String get setGestureLeftBrightnessSub =>
      'Linkes Viertel hoch/runter (5%~100%)';

  @override
  String get setGestureRightVolumeTitle => 'Rechts wischen: Lautstärke';

  @override
  String get setGestureRightVolumeSub =>
      'Rechtes Viertel hoch/runter (0%~200%)';

  @override
  String get setGestureEdgeSection =>
      'Rand lang drücken (Klassisch · 1/4 L / R)';

  @override
  String get setGestureLeftEdgeTitle => 'Linker Rand lang';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Aktion linker Rand';

  @override
  String get setGestureRightEdgeTitle => 'Rechter Rand lang';

  @override
  String get setGestureRightEdgeSheetTitle => 'Aktion rechter Rand';

  @override
  String get setGestureQuickBothVariable => 'Beide Stufen-Tempo';

  @override
  String get setGestureQuickBothFixed2x => 'Beide fest 2x';

  @override
  String get setGestureSpeedBarSection => 'Tempoleisten-Stil';

  @override
  String get setGestureClassicTitle => 'Klassische Gesten';

  @override
  String get setGestureClassicSub =>
      'Tipp: Pause/Play · Doppeltipp: Favorit · Lang: Menü';

  @override
  String get setGestureDouyinTitle => 'Douyin-/TikTok-Modus';

  @override
  String get setGestureDouyinSub =>
      'Tipp: Steuerung · Doppeltipp: Pause/Play · Lang: Tempo';

  @override
  String get setVideoFitTitle => 'Bildformat & Skalierung';

  @override
  String get setVideoFitLandscapeSection => 'Querformat (empfohlen: Ausfüllen)';

  @override
  String get setVideoFitPortraitSection => 'Hochformat (empfohlen: Einpassen)';

  @override
  String get setVideoFitContainTitle => 'Einpassen (Originalformat)';

  @override
  String get setVideoFitContainSub => 'Komplettes Bild, evtl. schwarze Balken';

  @override
  String get setVideoFitCoverTitle => 'Ausfüllen (proportional)';

  @override
  String get setVideoFitCoverSub => 'Keine Balken, Ränder leicht beschnitten';

  @override
  String get setVideoFitFillTitle => 'Strecken (erzwungen)';

  @override
  String get setVideoFitFillSub => 'Kein Beschnitt, ggf. leichte Verzerrung';

  @override
  String get setNetFeedTitle => 'Feeds & WebDAV';

  @override
  String get setNetFeedSavedSnack => 'Feed- & WebDAV-Einstellungen gespeichert';

  @override
  String get setNetFeedIntro =>
      'Standard-Header & Aktualisierung für M3U/JSON-Feeds. Pro Quelle überschreibbar.';

  @override
  String get setNetFeedUaLabel => 'Standard-User-Agent (optional)';

  @override
  String get setNetFeedRefererLabel => 'Standard-Referer (optional)';

  @override
  String get setNetFeedRefreshTitle => 'Auto-Aktualisierung';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Alle $hours Std. prüfen';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours Std.';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days Tage';
  }

  @override
  String get setNetCacheTitle => 'Netzwerk-Cache';

  @override
  String get setNetCacheThumbClearedSnack => 'Vorschaubild-Cache geleert';

  @override
  String get setNetCacheClearedSnack => 'Netzwerk-Video-Cache geleert';

  @override
  String get setNetCacheStrategySheetTitle => 'Cache-Strategie';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'Netzwerk-Vorschaubilder';

  @override
  String get setNetCacheRetentionSheetTitle => 'Cache-Aufbewahrung';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Limit Vorschaubild-Cache';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Unterordner gespeichert (Netzwerk neu scannen)';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Max. Cache-Größe';

  @override
  String get setNetCacheIosLocTitle => 'iOS-Speicherort';

  @override
  String get setNetCacheStorageSection => 'Speicher & Bereinigung';

  @override
  String get setNetCacheUsageTitle => 'Video-Cache belegt';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return '$size ($count Videos) · Limit $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Aufgaben & Fortschritt';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count aktiv';
  }

  @override
  String get setNetCacheTasksViewList => 'Liste öffnen';

  @override
  String get setNetCachePolicySection => 'Auto-Cache-Regeln';

  @override
  String get setNetCacheStrategyTitle => 'Cache-Auslöser';

  @override
  String get setNetCacheRetentionTitle => 'Aufbewahrungsdauer';

  @override
  String get setNetCacheMaxSizeTitle => 'Speicherlimit';

  @override
  String get setNetCacheThumbPolicyTitle => 'Netzwerk-Vorschauen';

  @override
  String get setNetCacheSidecarTitle => 'NAS-Vorschaubilder bevorzugen';

  @override
  String get setNetCacheSidecarSub =>
      'Nutzt gleichnamige Bilder im Ordner & Vorschau-Unterordnern';

  @override
  String get setNetCacheRemoteFolderTitle => 'Vorschau-Unterordner';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'Belegt: $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Kommagetrennt. Sucht JPG/PNG/WebP mit gleichem Namen im Ordner und diesen Unterordnern.';

  @override
  String get setNetCacheRestoreDefault => 'Standard';

  @override
  String get setPlaybackTitle => 'Wiedergabe & Anzeige';

  @override
  String get setPlaybackImmersiveSection => 'Immersives Vollbild';

  @override
  String get setPlaybackImmersiveTitle => 'Statusleiste ausblenden';

  @override
  String get setPlaybackImmersiveSub =>
      'Verbirgt Uhr & Akku beim Abspielen; von oben wischen zum Zeigen';

  @override
  String get setPlaybackAutoClearSection => 'Auto-Ausblenden (Hochformat)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Blendet Bedienelemente bei Inaktivität aus; tippen zum Einblenden.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Auto-Timer';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Verzögerung';

  @override
  String get setPlaybackAutoClearDelayHint => 'z. B. 3';

  @override
  String get setPlaybackSecondsSuffix => 'Sek.';

  @override
  String get setPlaybackAutoClearDelayHelper => '1–600 Sek. (Standard: 3 Sek.)';

  @override
  String get setPlaybackHideBottomBarTitle => 'Navigationsleiste ausblenden';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Verbirgt die 4 Tabs im Feed für ruhigeres Wischen';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Leiste einblenden';

  @override
  String get setPlaybackWakeBackOnly => 'Nur Zurück-Taste';

  @override
  String get setPlaybackWakeTapOrBack => 'Tippen / Zurück';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Tippen blendet Tabs nicht ein; nur Zurück zeigt sie.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Tippen oder Zurück zeigt die 4 Tabs an.';

  @override
  String get setPlaybackAutoResumeSection => 'Auto-Fortsetzen';

  @override
  String get setPlaybackAutoResumeTitle => 'Position merken';

  @override
  String get setPlaybackAutoResumeSub =>
      'Springt beim Öffnen zur letzten Wiedergabeposition';

  @override
  String get setPlaybackResumeMinLabel => 'Mindestdauer für Fortsetzen';

  @override
  String get setPlaybackMinutesSuffix => 'Min.';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = alle (Standard ≥ 3 Min., um kurze Clips zu überspringen)';

  @override
  String get setPlaybackResumeToastTitle => 'Kurzer Hinweis bei Fortsetzung';

  @override
  String get setPlaybackResumeToastSub =>
      'Zeigt unten rechts „Fortgesetzt bei XX:XX“';

  @override
  String get setPlaybackResumeSafeRule =>
      'Regel: aktiv bei ≥ 10 Sek. gespielt & ≥ 15 Sek. übrig (< 95%).';

  @override
  String get setPlaybackInfoSection => 'Bildinfos';

  @override
  String get setPlaybackResBadgeTitle => 'Auflösung anzeigen';

  @override
  String get setPlaybackResBadgeSub =>
      'Zeigt Auflösung (z. B. 1920 x 1080) für 3 Sek. beim Start';

  @override
  String get setPlaybackZoomResetTitle => 'Zoom-Reset-Button';

  @override
  String get setPlaybackZoomResetSub =>
      'Zeigt „Reset“ nach Zoom; 2-Finger-Doppeltipp klappt immer';

  @override
  String get setPlaybackVisualSection => 'Bild & Icons';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Hoch $portrait · Quer $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack => 'Link kopiert, im Browser öffnen';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Neue Version $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Aktuell: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Update verfügbar. Drüberinstallieren behält Mediathek, Tags & Lesezeichen.';

  @override
  String get setUpdateIgnoreBtn => 'Ignorieren';

  @override
  String get setUpdateLaterBtn => 'Später';

  @override
  String get setUpdateNowBtn => 'Aktualisieren';

  @override
  String get setUpdateCheckFailedTitle => 'Prüfung fehlgeschlagen';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nSpäter erneut versuchen oder über Pgyer / GitHub Releases / QQ-Gruppe laden.';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'CN-Spiegel';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'Installer konnte nicht gestartet werden. Bitte im Browser laden.';

  @override
  String get setUpdateDownloadingPct => 'Lädt…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Lade $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Berechtigung nötig';

  @override
  String get setUpdateDlFailedTitle => 'Download fehlgeschlagen';

  @override
  String get setUpdateNeedsPermBody =>
      'APK geladen.\n\nErlaube „Unbekannte Apps installieren“ für AIxPlayer und tippe dann „Erneut“.';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nAlternativ im Browser öffnen.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Netzwerkfehler';

  @override
  String get setUpdateRetryInstallBtn => 'Erneut';

  @override
  String get setStatsTitle => 'Statistik & Vorlieben';

  @override
  String get setStatsPeriodDay => 'Tag';

  @override
  String get setStatsPeriodWeek => 'Wo.';

  @override
  String get setStatsPeriodMonth => 'Mon.';

  @override
  String get setStatsPeriodYear => 'Jahr';

  @override
  String get setStatsPeriodCustom => 'Eigen';

  @override
  String get setStatsWindowAll => 'Gesamter Verlauf';

  @override
  String setStatsWindowYear(String year) {
    return 'Jahr $year';
  }

  @override
  String get setStatsWindowCustom => 'Eigener Zeitraum';

  @override
  String get setStatsAdvFilterTitle => 'Erweiterter Datumsfilter';

  @override
  String get setStatsQuickRanges => 'Schnellauswahl';

  @override
  String get setStatsYesterday => 'Gestern';

  @override
  String get setStatsLast7Days => 'Letzte 7 Tage';

  @override
  String get setStatsLast30Days => 'Letzte 30 Tage';

  @override
  String get setStatsLastMonth => 'Letzter Monat';

  @override
  String get setStatsLastYear => 'Letztes Jahr';

  @override
  String get setStatsDatePickerHelp => 'Tage, Wochen oder Monate wählen';

  @override
  String get setStatsCustomRangeBtn => 'Eigener Datumsbereich';

  @override
  String get setStatsDurZeroMin => '0 Min.';

  @override
  String setStatsDurMin(String mins) {
    return '$mins Min.';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours Std.';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours Std. $mins Min.';
  }

  @override
  String get setStatsAdvFilterTooltip => 'Erweitert (eigener Zeitraum)';

  @override
  String get setStatsPeriodHint =>
      'Nach letztem Aufruf · Datum für Filter antippen';

  @override
  String get setStatsHeroAllLabel => 'Geschätzte Wiedergabezeit';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Zeitraum ($period)';
  }

  @override
  String get setStatsMetricPlays => 'Aufrufe';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Ø Abschluss';

  @override
  String get setStatsMetricFavRatio => 'Favoritenanteil';

  @override
  String get setStatsRankTitle => 'Top-Videos (tippen zum Start)';

  @override
  String get setStatsRankRewatched => 'Oft gesehen';

  @override
  String get setStatsRankLongest => 'Längste Zeit';

  @override
  String get setStatsRankRecent => 'Kürzlich';

  @override
  String get setStatsRankEmptyAll =>
      'Noch kein Verlauf. Schau erst ein paar Videos.';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'Keine Aufrufe in: $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'Rangliste';

  @override
  String get setStatsLibraryTitle => 'Mediathek & Speicher';

  @override
  String get setStatsNetworkLibLabel => 'Netzwerk (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Lieblingskategorien';

  @override
  String get setStatsCatRankSub => 'Aus Aufrufen, Abschlussrate & Favoriten';

  @override
  String get setStatsCatRankEmpty => 'Noch nicht genug Daten';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% Treffer';
  }

  @override
  String get setStatsTagRankTitle => 'Top 8 häufige Tags';

  @override
  String get setStatsTagRankEmpty => 'Keine Tag-Daten';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Ohne Gruppe';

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
  String get setPinSaveFailedSnack => 'PIN konnte nicht gespeichert werden';

  @override
  String get setPinSavedSnack => 'PIN verschlüsselt gespeichert & Sperre aktiv';

  @override
  String get setLlmTestingStatus => 'Teste API-Verbindung…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'Aktuell ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'Netzwerkfehler, später erneut versuchen';

  @override
  String get setLangSectionTop20 => 'Häufige Sprachen (Top 20 · optimiert)';

  @override
  String get setLangSectionExtended => 'Weitere Sprachen (erweitert)';

  @override
  String get setGestureShortClassic => 'Klassisch';

  @override
  String get setGestureShortDouyin => 'Douyin';

  @override
  String get setStartupTabTitle => 'Start-Tab';

  @override
  String setStartupTabSub(String tab) {
    return 'Beim Start öffnen: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Alle (lokal + Netzwerk)';

  @override
  String get setFeedSourceCustomEmpty => 'Eigene (keine gewählt)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Eigene ($sources Q. · $folders Ord.)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Eigene ($sources Quellen)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Eigene: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Eigene: $names +$count';
  }

  @override
  String get setAiHelpTitle => 'Unterstützte Protokolle & Modelle';

  @override
  String get setAiHelpS1Title => '1. API-Protokoll';

  @override
  String get setAiHelpS1Body =>
      'OpenAI-kompatible Chat Completions:\n• Test: GET <Base URL>/models\n• Vision/Suche/Empf.: POST <Base URL>/chat/completions\n• Auth: Authorization: Bearer <API Key> (lokal optional)';

  @override
  String get setAiHelpS2Title => '2. Modellanforderung (wichtig)';

  @override
  String get setAiHelpS2Body =>
      'Bilder werden als image_url (data:image/jpeg;base64,...) gesendet. Bitte ein Vision-/Multimodal-Modell wählen; reine Textmodelle helfen nur bei Suche & Empfehlung.';

  @override
  String get setAiHelpS3Title => '3. Base-URL-Beispiele';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (lokal/LAN): http://192.168.1.100:11434/v1\n  Vision-Modelle: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (Gemini-kompatibel):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Andere (vLLM, OpenAI, OpenRouter, SiliconFlow, Qwen…): Base URL auf /v1, API Key & Vision-Modell.';

  @override
  String get setAiHelpS4Title => '4. Datenschutz';

  @override
  String get setAiHelpS4Body =>
      'Frames/Metadaten werden nur bei aktiver KI-Aktion gesendet. Bei LAN-Adressen verlässt nichts dein Heimnetz.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'Design $name';
  }

  @override
  String get setThemeLockedProDesc =>
      'Gratis: 3 Basis-Designs (iOS Dunkel / Hell / Aurora Cyan). Die 7 weiteren sind Pro vorbehalten.';

  @override
  String get setSectionAdvanced => 'Erweitert';

  @override
  String get setAutoPlayEnterFeedTitle => 'Autoplay im Feed';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Aus = beim Öffnen pausiert, verhindert Ton in der Öffentlichkeit';

  @override
  String get setFeedSourceTitle => 'Feed-Quellen';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Hoch $portrait · Quer $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Immersiv · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Klarsicht $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Fortsetzen ≥$min Min.';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Fortsetzen immer';

  @override
  String get setPlaybackResumeOffShort => 'Fortsetzen aus';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return '$size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Netzwerk & Skripte';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'M3U/JSON-Header & alle $hours Std. aktualisieren';
  }

  @override
  String get setSectionStats => 'Statistik & Vorlieben';

  @override
  String get setStatsEntryTitle => 'Statistikbericht';

  @override
  String get setStatsEntrySub =>
      'Wiedergabezeit, Abschlussrate, Kategorien & Top-Tags';

  @override
  String get setStatsProFeatureName => 'Wiedergabe-Statistiken';

  @override
  String get setStatsProDesc =>
      'Ausführliche Statistiken und Ranglisten sind in Pro enthalten.';

  @override
  String get setAiHelpEntrySub =>
      'OpenAI-Protokoll, Vision-Modelle & Base-URL-Beispiele';

  @override
  String get setAiModelLabel => 'Modellname';

  @override
  String get setAiApiKeyLabel => 'API Key (optional)';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key (optional · Poster & Tags)';

  @override
  String get setAiTmdbKeyHint => 'Leer = lokale .nfo zuerst, dann KI';

  @override
  String get setAiStrategyTitle => 'KI-Tagging-Strategie';

  @override
  String get setAiCategoryMgrTitle => 'Kategorien & Tags';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats Kategorien · $tags KI-Tags (Stapelerstellung)';
  }

  @override
  String get setSectionCommunityPro => 'Community & Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · Aktiv';

  @override
  String get setProActivateTileTitle => 'AIxPlayer Pro aktivieren';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (Nr. $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Offline-Key (AIX-...) eingeben, um alles freizuschalten';

  @override
  String get setQqGroupTitle => 'Offizielle QQ-Gruppe';

  @override
  String setQqGroupSub(String group) {
    return 'Gruppe: $group (Feedback, Support & Pro-Keys)';
  }

  @override
  String get setVersionLoading => 'Lese Version…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (Debug)';

  @override
  String get setLicenseFree => 'Gratis';

  @override
  String get setAppVersionTitle => 'App-Version';

  @override
  String get setVersionCopiedSnack => 'Versions- & Systeminfos kopiert';

  @override
  String get setCheckUpdateTitle => 'Nach Updates suchen';

  @override
  String get setCheckUpdateChecking => 'Prüfe…';

  @override
  String get setCheckUpdateIdle =>
      'Auto-Prüfung still bei Fehler; Meldung nur manuell';

  @override
  String get setPinDialogTitle => 'App-PIN festlegen';

  @override
  String get setPinDialogLabel => '4–6-stellige PIN';

  @override
  String get setPinDialogMinErr => 'Mindestens 4 Ziffern eingeben';

  @override
  String get libSizeFilterLabel => 'Größe';

  @override
  String get libSizeUnlimited => 'Alle';

  @override
  String get libSizeFilterTitle => 'Nach Größe filtern';

  @override
  String get libSizeRangeInvalid => 'Ungültiger Bereich';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '$matched / $total Treffer';
  }

  @override
  String get libSizeQuickRanges => 'Schnellwahl';

  @override
  String get libSizeDragToAdjust => 'Ziehen zum Anpassen';

  @override
  String get libSizeNoLimit => 'Kein Limit';

  @override
  String get libSizeExactInputHint => 'Genaue Eingabe (leer = kein Limit)';

  @override
  String get libSizeMin => 'Min.';

  @override
  String get libSizeMax => 'Max.';

  @override
  String get libSizeMinGreaterThanMax => 'Min. darf nicht größer als Max. sein';

  @override
  String get libSizeIncludeUnknown => 'Unbekannte Größe einbeziehen';

  @override
  String get libSizeIncludeUnknownSub => 'Einträge mit Größe 0 behalten';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Anwenden ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Anwenden (alle)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | $count×';
  }

  @override
  String libColdExportCopied(String count) {
    return '$count H.265-Pfade kopiert';
  }

  @override
  String get libColdConfirmMoveTitle => 'In den Papierkorb?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return '$count Video(s) ($size) in den Papierkorb verschieben? Wiederherstellung möglich.';
  }

  @override
  String get libColdConfirmMoveBtn => 'Verschieben';

  @override
  String get libColdConfirmEmptyTitle => 'Papierkorb leeren?';

  @override
  String get libColdConfirmEmptyBody =>
      'Alle Videos im Papierkorb werden unwiderruflich gelöscht. Fortfahren?';

  @override
  String get libColdEmptyConfirmBtn => 'Leeren';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '$selected / $total gewählt ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Keine großen ungesehenen Videos. Alles sauber!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · $count× · $path';
  }

  @override
  String get libDupNoneFound => 'Keine Duplikate gefunden';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '$exact exakte ($reclaim sparbar) · $suspected mögliche';
  }

  @override
  String get libDupSelectExtras => 'Übrige Kopien wählen';

  @override
  String get libDupEmptyState => 'Super, keine Duplikate gefunden!';

  @override
  String get libDupExactBadge => 'Exakt';

  @override
  String get libDupSuspectedBadge => 'Möglich';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count Dateien';
  }

  @override
  String get libDupRecommendedKeep => 'Behalten';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · $count× · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Aufräumhilfe';

  @override
  String get libColdEmptyTrashBtn => 'Papierkorb leeren';

  @override
  String libCleanupTabCold(String count) {
    return 'Große Altdateien ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Duplikate ($count)';
  }

  @override
  String get libColdExportBtn => 'Liste kopieren';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'Papierkorb ($count)';
  }

  @override
  String get libFolderGoUp => 'Nach oben';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos Videos · $subs Unterordner · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos Videos · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Nur App';

  @override
  String get libFolderActions => 'Ordneraktionen';

  @override
  String get libFolderOpen => 'Ordner öffnen';

  @override
  String get libFolderPlayAll => 'Alle abspielen';

  @override
  String get libFolderUnhideMenu => 'Einblenden (Galerie)';

  @override
  String get libFolderHideMenu => 'Verstecken (nur App)';

  @override
  String get libAiSearchEx1 => 'Kürzlich gesehene Favoriten';

  @override
  String get libAiSearchEx2 => 'Sci-Fi oder Action über 10 Min.';

  @override
  String get libAiSearchEx3 => 'Lustige Videos auf dem NAS';

  @override
  String get libAiSearchEx4 => 'HD-Videos mit Strand oder Reise';

  @override
  String libAiSearchFailed(String error) {
    return 'KI-Suche fehlgeschlagen: $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'Alle Videos in diesem Bereich sind indexiert';

  @override
  String libAiSearchBackfillDone(String count) {
    return '$count Video(s) indexiert';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Unterbrochen: $error';
  }

  @override
  String get libAiSearchTitle => 'KI-Suche';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Alle ($count)';
  }

  @override
  String get libAiSearchHint => 'Gesuchtes Video beschreiben…';

  @override
  String get libAiSearchSubmit => 'Suchen';

  @override
  String get libAiSearchScopeAll => 'Alle';

  @override
  String get libAiSearchScopeLocal => 'Lokal';

  @override
  String get libAiSearchScopeNetwork => 'Netzwerk (NAS)';

  @override
  String get libAiSearchTryLabel => 'Beispiele:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'KI-Analyse · $count Treffer';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Offline-Analyse · $count Treffer';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Indexiere ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count Video(s) ohne Beschreibung/Tags';
  }

  @override
  String get libAiSearchBackfillBtn => '10 indexieren';

  @override
  String get libAiSearchEmpty =>
      'Keine Treffer. Anders formulieren oder erst indexieren.';

  @override
  String get libBadgeLocal => 'Lokal';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'In $dest gespeichert (dauerhaft)';
  }

  @override
  String get libCachePromoteFailed =>
      'Fehlgeschlagen: Cache-Datei ggf. abgelaufen';

  @override
  String get libCacheTasksTitle => 'Downloads & Cache';

  @override
  String get libCacheClearFinished => 'Fertige löschen';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Downloads ($total) · $active aktiv';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Downloads ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Cache ($total) · $active aktiv';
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
    return 'Aktiv ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Fertig ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Keine dauerhaften Downloads\nGespeichert in Movies/AIxPlayer (vom Auto-Leeren ausgenommen)';

  @override
  String get libCacheEmptyDownloadsActive => 'Keine aktiven Downloads';

  @override
  String get libCacheEmptyDownloadsCompleted =>
      'Keine abgeschlossenen Downloads';

  @override
  String get libCacheEmptyCachesAll =>
      'Kein temporärer Cache\nNetzwerkvideo abspielen oder cachen für Live-Fortschritt';

  @override
  String get libCacheEmptyCachesActive => 'Keine aktiven Cache-Aufgaben';

  @override
  String get libCacheEmptyCachesCompleted => 'Keine fertigen Cache-Aufgaben';

  @override
  String get libCacheStatusQueued => 'In Warteschlange…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return '$received geladen…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Pause · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Pause · $received geladen';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Fertig · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Abgebrochen';

  @override
  String libCacheStatusFailed(String error) {
    return 'Fehler: $error';
  }

  @override
  String get libCacheUnknownError => 'Unbekannter Fehler';

  @override
  String get libCacheTooltipPause => 'Pause';

  @override
  String get libCacheTooltipResume => 'Fortsetzen';

  @override
  String get libCacheTooltipCancel => 'Abbrechen';

  @override
  String get libCacheTooltipDeleteTask => 'Entfernen';

  @override
  String get libCacheTooltipPromote => 'Dauerhaft speichern';

  @override
  String get libCacheTooltipPlayDownload => 'Video abspielen';

  @override
  String get libCacheTooltipPlayCache => 'Cache abspielen';

  @override
  String get libTagBatchCreateCatsTitle => 'Kategorien erstellen';

  @override
  String get libTagBatchCreateCatsSub =>
      'Durch Komma oder Zeilenumbruch trennen:';

  @override
  String get libTagBatchCreateCatsHint =>
      'z. B. Genre, Stil, Person\noder ein Name pro Zeile';

  @override
  String get libTagCreateAction => 'Erstellen';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '$count Kategorie(n) erstellt';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Tags zu „$category“ hinzufügen';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Durch Komma, # oder Umbruch trennen (bestehende werden verschoben):';

  @override
  String get libTagBatchAddToCatHint =>
      'z. B. Action, Sci-Fi, Thriller\noder #Drama #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '$count Tag(s) zu „$category“ hinzugefügt';
  }

  @override
  String get libTagRenameCatTitle => 'Kategorie umbenennen';

  @override
  String get libTagCatNameLabel => 'Kategoriename';

  @override
  String libTagPickColorTitle(String category) {
    return 'Farbe für „$category“';
  }

  @override
  String get libTagApplyTplTitle => 'Vorlage anwenden';

  @override
  String get libTagAiGenTplBtn => 'KI-Vorlage';

  @override
  String get libTagTplMergeTitle => 'Mit bestehenden zusammenführen (empf.)';

  @override
  String get libTagTplMergeOnSub => 'Behält Vorhandenes, ergänzt nur Neues';

  @override
  String get libTagTplMergeOffSub =>
      'Ersetzt alle Kategorien durch die Vorlage';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Vorlage „$title“ angewendet';
  }

  @override
  String get libTagTplApplyBtn => 'Anwenden';

  @override
  String get libTagAiGenTplProName => 'KI-Kategorievorlagen';

  @override
  String get libTagAiGenTplProDesc =>
      'KI-generierte Vorlagen sind in Pro enthalten. Integrierte Vorlagen & manuelle Pflege bleiben gratis.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return '$count KI-Kategorie(n) übernommen';
  }

  @override
  String get libTagNeedAtLeastOneCat =>
      'Erst mindestens eine Kategorie erstellen';

  @override
  String libTagMoveSelectedTitle(String count) {
    return '$count Tag(s) verschieben nach';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count Tag(s)';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '$count Tag(s) verschoben';
  }

  @override
  String get libTagNeedTwoToMerge =>
      'Mindestens 2 Tags zum Zusammenführen wählen';

  @override
  String libTagMergedSnack(String count, String target) {
    return '$count Tags als #$target zusammengeführt';
  }

  @override
  String get libTagBatchDeleteTitle => 'Tags entfernen?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Entfernt $count Tag(s) von allen Videos (Dateien bleiben erhalten). Fortfahren?';
  }

  @override
  String get libTagRemoveBtn => 'Entfernen';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '$count Tag(s) entfernt';
  }

  @override
  String get libTagUngrouped => 'Ohne Kategorie';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Kategorie: $category · $count Video(s)';
  }

  @override
  String get libTagMoveToOtherCat => 'Verschieben nach…';

  @override
  String get libTagRenameSyncAll => 'Überall umbenennen';

  @override
  String get libTagRemoveFromCatKeepUngrouped => 'Aus Kategorie lösen';

  @override
  String get libTagDeleteFromAllVideos => 'Überall entfernen';

  @override
  String get libTagRenameTitle => 'Tag umbenennen';

  @override
  String get libTagNewNameLabel => 'Neuer Name';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag in #$newTag umbenannt';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag aus Kategorie gelöst';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag überall entfernt';
  }

  @override
  String get libTagAiPolicyTitle => 'KI-Richtlinie';

  @override
  String get libTagAiBuildTplShort => 'KI-Vorlage';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Kategorien ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Vorlagen';

  @override
  String get libTagBatchCreateShort => 'Stapel';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count Tags · einklappen';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count Tags · ausklappen';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Kategorie „$category“ gelöscht';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Tags per Stapel';

  @override
  String get libTagDeleteCatMenu => 'Kategorie löschen';

  @override
  String get libTagCatEmptyHint => 'Noch keine Tags. Unten hinzufügen.';

  @override
  String get libTagBatchAddShort => 'Tags hinzu';

  @override
  String get libTagSearchHint => 'Tag suchen…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Ohne Kat. ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Ungenutzt ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Alle';

  @override
  String get libTagEmptyFilter => 'Keine Tags für diesen Filter';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count Video(s)';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count gewählt';
  }

  @override
  String get libTagManagerTitle => 'Kategorien & Tags';

  @override
  String get libTagMultiSelectTooltip => 'Mehrfachauswahl';

  @override
  String libTagPoolTab(String count) {
    return 'Tags ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Verschieben';

  @override
  String get libTagMergeBtn => 'Vereinen';

  @override
  String get libTagCleanupBtn => 'Entfernen';

  @override
  String libTagParsedCount(String count) {
    return '$count erkannt:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return '$count Tags zusammenführen';
  }

  @override
  String get libTagMergeDialogSub =>
      'Diese Tags werden überall zu einem zusammengeführt:';

  @override
  String get libTagMergeTargetLabel => 'Ziel-Tagname';

  @override
  String get libTagMergeConfirmBtn => 'Vereinen';

  @override
  String get libTagAiTplEmptyErr =>
      'Keine gültige Struktur von KI erhalten, bitte präzisieren';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Fehler: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'KI-Kategorien generieren';

  @override
  String get libTagAiTplDialogSub =>
      'Beschreibe deine Mediathek (optional: KI nutzt vorhandene Titel & Tags):';

  @override
  String get libTagAiTplDialogHint =>
      'z. B. Anime & MMD, Camping-Vlog, Sci-Fi-Filme…';

  @override
  String get libTagAiTplGenerating => 'Erstelle…';

  @override
  String get libTagAiTplGenAndMerge => 'Erstellen & einfügen';

  @override
  String get libSrcPasswordSavedKeep => 'Passwort (gespeichert, leer lassen)';

  @override
  String get libSrcPasswordKeepOrig => 'Passwort (leer = behalten)';

  @override
  String get libSrcPasswordKeep => 'Passwort (leer = behalten)';

  @override
  String get libSrcPasswordOptional => 'Passwort (optional)';

  @override
  String get libSrcNeedHost => 'Bitte zuerst Host / IP eingeben';

  @override
  String get libSrcFetchingShares => 'Lade Freigaben…';

  @override
  String get libSrcNoSharesFound =>
      'Verbunden, keine sichtbaren Freigaben. Manuell eingeben.';

  @override
  String libSrcSharesFound(String count) {
    return '$count Freigabe(n) gefunden';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count Freigaben)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Freigabe: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '$count Freigaben: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Fehler beim Laden: $error';
  }

  @override
  String get libSrcFetchingExports => 'Lade NFS-Exporte…';

  @override
  String get libSrcNoExportsFound =>
      'Verbunden, keine Exporte sichtbar. Pfad eingeben (z. B. /volume1/video).';

  @override
  String libSrcExportsFound(String count) {
    return '$count Export(e) gefunden';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'NFS-Export wählen ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Export: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Export-Liste fehlgeschlagen: $error';
  }

  @override
  String get libSrcNeedHostAndExport => 'Host und Export-Pfad eingeben';

  @override
  String get libSrcNeedExportPath => 'Export-Pfad eingeben oder wählen';

  @override
  String get libSrcTestingNfs => 'Teste NFS-Verbindung…';

  @override
  String get libSrcTestNfsOk => 'Verbunden: NFS-Export erreichbar';

  @override
  String libSrcTestFailed(String error) {
    return 'Verbindung fehlgeschlagen: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'WebDAV-URL eingeben';

  @override
  String get libSrcTestingWebDav => 'Teste WebDAV-Verbindung…';

  @override
  String get libSrcDefaultWebDavName => 'WebDAV-Cloud';

  @override
  String get libSrcTestWebDavOk => 'Verbunden: WebDAV erreichbar';

  @override
  String get libSrcCloudGuideTitle => '115 / Quark / Aliyun Drive einbinden';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. OpenList (AList) oder CloudDrive2 auf PC, NAS oder Router starten und Cloud anmelden.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. WebDAV aktivieren (302-Weiterleitung in OpenList empfohlen für Direktstream).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Hier http://LAN-IP:Port/dav & Zugangsdaten eintragen, testen & speichern.';

  @override
  String get libSrcCloudGuideNote =>
      'Hinweis: Die offizielle 115-API ist pausiert; WebDAV ist stabil und sicher.';

  @override
  String get libSrcNeedHostAndShare => 'Host eingeben und Freigabe wählen';

  @override
  String get libSrcTestingConn => 'Teste Verbindung…';

  @override
  String get libSrcTestSmbOk => 'Verbunden: Freigabe erreichbar';

  @override
  String get libSrcWebDemoDir => 'Web-Demo-Ordner';

  @override
  String get libSrcPickLocalDirTitle => 'Lokalen Videoordner wählen';

  @override
  String get libSrcDefaultLocalFolder => 'Lokaler Ordner';

  @override
  String get libSrcDefaultLocalDirName => 'Lokales Verzeichnis';

  @override
  String get libSrcDefaultFeedName => 'Netzwerk-Feed';

  @override
  String get libSrcNeedNfsExport => 'NFS-Export eingeben oder wählen';

  @override
  String get libSrcNeedSmbShare => 'Freigabe eingeben oder wählen';

  @override
  String get libSrcEditLocalTitle => 'Lokalen Ordner bearbeiten';

  @override
  String get libSrcEditNetworkTitle => 'Netzwerkquelle bearbeiten';

  @override
  String get libAddLocalDir => 'Lokaler Ordner';

  @override
  String get libAddNetworkResource => 'Netzwerkquelle';

  @override
  String get libSrcAddTitle => 'Quelle hinzufügen';

  @override
  String get libSrcLocalFolderSeg => 'Lokaler Ordner';

  @override
  String get libSrcProtocolLabel => 'Protokoll';

  @override
  String get libSrcProtoWebDav => 'WebDAV (inkl. Cloud)';

  @override
  String get libSrcProtoFeed => 'M3U / JSON-Feed';

  @override
  String get libSrcDisplayNameLabel => 'Anzeigename (optional)';

  @override
  String get libSrcWebDavUrlLabel => 'WebDAV-URL';

  @override
  String get libSrcUserOptionalLabel => 'Benutzer (optional)';

  @override
  String get libSrcCloudHintTitle => '115 / Quark / Aliyun / Baidu nutzen?';

  @override
  String get libSrcCloudGuideBtn => 'Anleitung';

  @override
  String get libSrcCloudHintSub =>
      'Per OpenList / AList / CloudDrive2 als WebDAV einbinden (inkl. 302).';

  @override
  String get libSrcOpenListName => 'OpenList-Cloud';

  @override
  String get libSrcCloudDrive2Name => 'CloudDrive2-Cloud';

  @override
  String get libSrcHostRequiredLabel => 'Host / IP *';

  @override
  String get libSrcPortLabel => 'Port';

  @override
  String get libSrcExportPathRequiredLabel => 'Export-Pfad *';

  @override
  String get libSrcNfsExportHelper =>
      'Auf NAS „insecure“ aktivieren; rw für Löschen/Papierkorb nötig';

  @override
  String get libSrcBrowseBtn => 'Durchsuchen';

  @override
  String get libSrcSubdirOptionalLabel => 'Unterordner (optional)';

  @override
  String get libSrcFeedUrlLabel => 'Feed-URL';

  @override
  String get libSrcFeedFormatLabel => 'Format';

  @override
  String get libSrcFeedFormatAuto => 'Auto (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'M3U / M3U8-Liste';

  @override
  String get libSrcFeedFormatJson => 'Standard-JSON / Apple CMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (optional)';

  @override
  String get libSrcAllLocalVideosChip => 'Alle lokalen Videos';

  @override
  String get libSrcLocalLibraryShort => 'Lokale Mediathek';

  @override
  String get libSrcDirPathLabel => 'Ordnerpfad';

  @override
  String get libSrcPickBtn => 'Wählen';

  @override
  String get libSrcSmbUserLabel => 'Benutzer (leer = anonym)';

  @override
  String get libSrcShareRequiredLabel => 'Freigabe *';

  @override
  String get libSrcShareHint => 'movies oder mehrfach wählen';

  @override
  String get libSrcShareHelper => '„Durchsuchen“ für Mehrfachwahl, ohne /';

  @override
  String get libSrcMultiShareRootHelper =>
      'Scannt den Stammordner jeder Freigabe';

  @override
  String get libSrcDomainOptionalLabel => 'Arbeitsgruppe / Domäne (opt.)';

  @override
  String get libSrcTestConnBtn => 'Testen';

  @override
  String get libSrcSaveAndScanBtn => 'Speichern & scannen';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Freigaben wählen ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '$selected / $total gewählt';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'OK ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Web-Demo-Mediathek';

  @override
  String libOfflineSourcesSuffix(String count) {
    return '($count Quelle(n) offline)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '$count Video(s) analysiert/gescrapt';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Fehler: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '$count Video(s) gecached';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Caching fehlgeschlagen: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '$count Cache(s) geleert';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '$count Video(s) wiederhergestellt';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return '$count Video(s) aus Papierkorb wiederhergestellt';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '$restored wiederherst., $failed fehlgeschlagen';
  }

  @override
  String get libRestoreCancelled => 'Wiederherstellung abgebrochen';

  @override
  String libRestoreFailed(String error) {
    return 'Fehler: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Endgültig löschen?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return '$count Video(s) ($size) unwiderruflich löschen?';
  }

  @override
  String get libPermDeleteBtn => 'Löschen';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '$count Video(s) endgültig gelöscht';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '$count Video(s) im Papierkorb';
  }

  @override
  String get libCleanupCancelled => 'Abgebrochen';

  @override
  String get libDeleteSourceTitle => 'Quelle entfernen';

  @override
  String libDeleteSourceBody(String name) {
    return '„$name“ entfernen?\nNur der Index wird gelöscht, Originaldateien bleiben erhalten.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'Quelle „$name“ entfernt';
  }

  @override
  String get libSourceEditConfig => 'Bearbeiten';

  @override
  String get libSourceRescan => 'Neu scannen';

  @override
  String get libSourceSpeedTest => 'Tempo-Test';

  @override
  String get libScanCancelledNote => ' (gestoppt, Teilergebnis behalten)';

  @override
  String get libScanLimitNote => ' (Limit erreicht, Unterordner angeben)';

  @override
  String libScanSkippedNote(String count) {
    return ', $count Ordner übersprungen';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', $count veraltete Einträge entfernt';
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
    return 'Fertig: $count Video(s) in „$name“$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Fertig: $count Video(s) in „$name“, $removed entfernt';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Fertig: $count Video(s) in „$name“';
  }

  @override
  String libScanFailed(String error) {
    return 'Scan fehlgeschlagen: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Dateizugriff erlauben';

  @override
  String get libAllFilesAccessBody =>
      'Einmalig nötig, um Ordner automatisch zu verstecken/zeigen.';

  @override
  String get libAllFilesAccessGrantBtn => 'Erlauben';

  @override
  String get libAllFilesAccessDeniedSnack => 'Zugriff verweigert, abgebrochen';

  @override
  String get libMigrateLegacyTitle => 'Alte Privatvideos migrieren?';

  @override
  String get libMigrateLegacyBody =>
      'Danach direkt in Mediathek & Feed abspielbar, geschützt durch App-Sperre.';

  @override
  String libMigrateLegacyDone(String count) {
    return '$count Video(s) migriert';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Migration unvollständig: $error';
  }

  @override
  String get libContinueBtn => 'Weiter';

  @override
  String get libLockHideShort => 'Verstecken';

  @override
  String get libIosMoveProDesc =>
      'Verschiebt Fotos-Videos in den privaten App-Ordner.';

  @override
  String get libIosFilesAppName => 'Dateien-App';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return '$count Video(s) nach $dest wiederherstellen?';
  }

  @override
  String libIosLockTitle(String count) {
    return '$count Video(s) verstecken?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Videos sind danach wieder in $dest sichtbar.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Videos sind in $dest sichtbar (neue Einträge).';
  }

  @override
  String libIosLockBody(String size) {
    return 'Ca. $size werden importiert. Danach fragt das System, ob Originale gelöscht werden (betrifft iCloud). Deinstallation löscht Privatvideos – vorher sichern!';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Wiederhergestellt in $dest';
  }

  @override
  String get libIosMovedPrivateSnack => 'In privaten Bereich verschoben';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Unvollständig, Mediathek aktualisieren: $error';
  }

  @override
  String get libIosLockFolderTitle => 'Ganzen Ordner verstecken?';

  @override
  String get libIosLockFolderBody =>
      'Alle Dateien werden nach AIxPlayer verschoben (bei Deinstallation gelöscht). Vorher sichern!';

  @override
  String get libToggleFolderVisFailed => 'Umschalten fehlgeschlagen';

  @override
  String libFolderHiddenSnack(String name) {
    return '„$name“ versteckt (nur App)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '„$name“ wieder sichtbar';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Aktualisiert: $count neue Videos';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Aktuell ($count lokale Videos)';
  }

  @override
  String get libNetRefreshFailed =>
      'Aktualisierung fehlgeschlagen, Verbindung prüfen';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count Quelle(n) fehlerhaft';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Netzwerk aktualisiert ($count Videos$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Duplikate & Aufräumhilfe';

  @override
  String get libCleanupProDesc =>
      'Duplikat- und Altdatei-Analyse ist in Pro verfügbar. Papierkorb bleibt gratis.';

  @override
  String libCleanupFailed(String error) {
    return 'Fehler: $error';
  }

  @override
  String get libIosUnknownLocalSource => 'Lokale Quelle unbekannt';

  @override
  String libIosDeletedCount(String count) {
    return '$count Video(s) gelöscht';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '$count gelöscht, $failed behalten';
  }

  @override
  String get libLocalTrashEmpty => 'Lokaler Papierkorb ist leer';

  @override
  String get libEmptyLocalTrashTitle => 'Lokalen Papierkorb leeren?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Löscht $count Video(s) ($size) unwiderruflich (auch gefilterte). System fragt für Fotos-Bestätigung.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Löscht $count Video(s) ($size) unwiderruflich (auch gefilterte).';
  }

  @override
  String get libConfirmEmptyBtn => 'Leeren';

  @override
  String get libEmptyTrashCancelled => 'Abgebrochen, alle Videos behalten';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Fehler: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash geleert ($count Dateien)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Wiederhergestellt: $title';
  }

  @override
  String get libAiSearchProName => 'KI-Suche';

  @override
  String get libAiSearchProDesc =>
      'Semantische KI-Suche ist in Pro verfügbar. Titelsuche & Filter bleiben gratis.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Ansicht: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Ansicht wählen';

  @override
  String get libSortNewestShort => 'Neueste';

  @override
  String get libSortOldestShort => 'Älteste';

  @override
  String get libSortNameAscShort => 'Name A-Z';

  @override
  String get libSortNameDescShort => 'Name Z-A';

  @override
  String get libSortSizeDescShort => 'Größte';

  @override
  String get libSortSizeAscShort => 'Kleinste';

  @override
  String get libSortDurationDescShort => 'Längste';

  @override
  String get libSortDurationAscShort => 'Kürzeste';

  @override
  String get libSortLastPlayed => 'Zuletzt';

  @override
  String get libSortPlayCountDescShort => 'Meiste';

  @override
  String get libSortPlayCountAscShort => 'Wenigste';

  @override
  String get libSortColdLargeShort => 'Alt & groß';

  @override
  String get libEmptyTrashIos => 'Papierkorb ist leer';

  @override
  String get libEmptyTrashSwipe => 'Papierkorb (.swipe_trash) leer';

  @override
  String get libEmptyUnwatched => 'Keine ungesehenen Videos';

  @override
  String get libEmptyDisliked => 'Keine ignorierten Videos';

  @override
  String get libEmptyCached => 'Keine gecachten Netzwerkvideos';

  @override
  String libEmptySizeFilter(String range) {
    return 'Keine Videos im Bereich ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Keine Treffer für diese Filter';

  @override
  String get libEmptyNetwork => 'Keine Netzwerkvideos (SMB / NFS / WebDAV)';

  @override
  String get libEmptyLocal =>
      'Keine lokalen Videos. Scannen oder Ordner wählen.';

  @override
  String get libTagFilterSheetTitle => 'Nach Kategorie / Tag filtern';

  @override
  String get libManageCatsBtn => 'Verwalten';

  @override
  String get libSearchCatOrTagHint => 'Kategorie oder Tag suchen…';

  @override
  String get libCatGroupSelected => 'Gruppe gewählt';

  @override
  String get libFilterWholeCat => 'Ganze Gruppe';

  @override
  String get libCatTagFilterChip => 'Kategorien';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Kategorien ($count)';
  }

  @override
  String get libSortNewestOpt => 'Neueste zuerst';

  @override
  String get libSortOldestOpt => 'Älteste zuerst';

  @override
  String get libSortSizeDescOpt => 'Größe absteigend';

  @override
  String get libSortSizeAscOpt => 'Größe aufsteigend';

  @override
  String get libSortNameAscOpt => 'Name A-Z';

  @override
  String get libSortNameDescOpt => 'Name Z-A';

  @override
  String get libSortDurationDescOpt => 'Dauer absteigend';

  @override
  String get libSortDurationAscOpt => 'Dauer aufsteigend';

  @override
  String get libSortPlayCountDescOpt => 'Meistgesehen zuerst';

  @override
  String get libSortPlayCountAscOpt => 'Selten gesehen zuerst';

  @override
  String get libSortColdLargeOpt => 'Große Altdateien zuerst';

  @override
  String get libCloseSortMenu => 'Sortierung schließen';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count Quellen offline)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nLokaler Cache angezeigt; gecachte Videos bleiben abspielbar.';
  }

  @override
  String get libCheckingSourcesBtn => 'Prüfe…';

  @override
  String get libSortModeTooltip => 'Sortieren';

  @override
  String get libClearFiltersBtn => 'Filter löschen';

  @override
  String get libRestoreToPhotosBtn => 'Nach Fotos';

  @override
  String get libRestoreBtn => 'Wiederherst.';

  @override
  String get libBatchClearCacheBtn => 'Cache leeren';

  @override
  String get libBatchCacheSelectedBtn => 'Cachen';

  @override
  String get libBatchAiEnrichBtn => 'KI-Scraper';

  @override
  String get libIosMovingBanner => 'Migriere & prüfe… App geöffnet lassen';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (tippen: wechseln · lang: wählen)';
  }

  @override
  String get libSearchVideosHint => 'Suchen…';

  @override
  String get libClearSearchTooltip => 'Löschen';

  @override
  String get libMoreActionsTooltip => 'Mehr';

  @override
  String libScanAllLocalDone(String count) {
    return 'Scan fertig: $count Video(s)';
  }

  @override
  String get libMigrateLegacyMenu => 'Privatvideos migrieren';

  @override
  String get libScanAllLocalMenu => 'Alle lokalen scannen';

  @override
  String get libCacheTasksMenu => 'Downloads & Cache';

  @override
  String get libManageSourceTooltip => 'Quellen verwalten';

  @override
  String get libFilterUnwatched => 'Ungesehen';

  @override
  String get libFilterCached => 'Gecached';

  @override
  String get libEmptyLocalTrashTooltip => 'Papierkorb leeren';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'Scanne WebDAV: $dirs Ord. · $videos Videos · $concurrency parallel';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return 'Scanne $protocol: $dirs Ord. · $videos Videos$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · $count überspr.';
  }

  @override
  String get libStopBtn => 'Stopp';

  @override
  String get libAddNetworkSourceBtn => 'Quelle hinzu';

  @override
  String get libCurrentFolderEmpty => 'Dieser Ordner ist leer';

  @override
  String get libBackToRootBtn => 'Zum Stammordner';

  @override
  String get libFolderLockProName => 'Ordner verstecken';

  @override
  String get libFolderLockProDesc =>
      'Versteckte Ordner sind nur in AIxPlayer sichtbar. Aktiviere Pro zum Freischalten.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Tempo-Test · $name';
  }

  @override
  String get libSpeedTestRunning => 'Teste Latenz & Lesegeschwindigkeit…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Latenz: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Lesetempo: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Probe: $mb MB / $sec Sek.';
  }

  @override
  String get libSpeedTestNoVideos => 'Keine Videos für Durchsatztest';

  @override
  String get libSpeedTestNoSample => 'Keine brauchbaren Durchsatzdaten';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Einschätzung: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Test fehlgeschlagen';

  @override
  String get libSpeedTestRetestBtn => 'Neu testen';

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
