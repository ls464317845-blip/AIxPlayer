// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppStringsPl extends AppStrings {
  AppStringsPl([String locale = 'pl']) : super(locale);

  @override
  String get tabFeed => 'Kanał';

  @override
  String get tabLibrary => 'Biblioteka';

  @override
  String get tabLocalLibrary => 'Lokalne';

  @override
  String get tabNetworkLibrary => 'Sieć';

  @override
  String get tabBrowser => 'Przeglądarka';

  @override
  String get tabSettings => 'Ustawienia';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get sectionAppearanceLanguage => 'Wygląd i język';

  @override
  String get themeTitle => 'Motyw interfejsu';

  @override
  String get languageTitle => 'Język aplikacji';

  @override
  String get followSystem => 'Systemowy (domyślnie)';

  @override
  String get followSystemShort => 'Systemowy';

  @override
  String get followSystemSubtitle =>
      'Automatycznie dopasuj język urządzenia (priorytet dla top 20)';

  @override
  String get searchLanguageHint => 'Szukaj kraju lub języka…';

  @override
  String get languagePickerTitle => 'Wybór języka (dopracowane top 20)';

  @override
  String get themeIosDark => 'iOS Ciemny';

  @override
  String get themeIosLight => 'iOS Jasny';

  @override
  String get themeObsidian => 'Kinowy obsydian';

  @override
  String get themeAurora => 'Zorza';

  @override
  String get themeSakura => 'Sakura';

  @override
  String get themeCatppuccin => 'Catppuccin Mocha';

  @override
  String get themeTokyoNight => 'Nocne Tokio';

  @override
  String get themeNordFrost => 'Nordycki szron';

  @override
  String get themeRosePineDawn => 'Świt Rosé Pine';

  @override
  String get themeEverforest => 'Wieczny las';

  @override
  String get sectionPlaybackStorage => 'Usuwanie i pamięć podręczna';

  @override
  String get deleteMoveToTrashTitle => 'Do .swipe_trash (bezpieczne)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Można przywrócić lub opróżnić w koszu';

  @override
  String get deletePermanentTitle => 'Usuwaj trwale po potwierdzeniu';

  @override
  String get deletePermanentSubtitle =>
      'Bezpowrotne usuwanie z urządzenia lub NAS';

  @override
  String get thumbnailCacheTitle => 'Pamięć okładek';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return '.nomedia · limit $cap · zajęte $size MB';
  }

  @override
  String get clearCacheButton => 'Wyczyść';

  @override
  String get cacheClearedSnack => 'Wyczyszczono pamięć okładek';

  @override
  String get sectionPrivacy => 'Prywatność i ochrona';

  @override
  String get privacyCurtainTitle => 'Rozmywaj i pauzuj w tle';

  @override
  String get privacyCurtainSubtitle =>
      'Ukrywaj ekran natychmiast po wyjściu z aplikacji';

  @override
  String get secureScreenTitle => 'Blokuj zrzuty i podgląd w tle';

  @override
  String get secureScreenSubtitle =>
      'Ukrywaj kadr na liście ostatnich aplikacji Android';

  @override
  String get appLockTitle => 'Blokada aplikacji (PIN)';

  @override
  String get appLockSubtitle => 'Wymagaj odblokowania przy starcie i powrocie';

  @override
  String get biometricTitle => 'Odblokowanie odciskiem / twarzą';

  @override
  String get sectionAiEngine => 'Rozpoznawanie AI i modele';

  @override
  String get aiSubtitle =>
      'Multimodalne modele wizyjne (lokalne lub API) do opisów, tagów i wyszukiwania semantycznego.';

  @override
  String get saveAndTestConnection => 'Zapisz i sprawdź';

  @override
  String get testingConnection => 'Sprawdzanie…';

  @override
  String get favorite => 'Ulubione';

  @override
  String get favorited => 'W ulubionych';

  @override
  String get notInterested => 'Nie interesuje';

  @override
  String get undoNotInterested => 'Cofnij brak zainteresowania';

  @override
  String get markedNotInterestedSnack => 'Oznaczono jako nieinteresujące';

  @override
  String get undoAction => 'Cofnij';

  @override
  String get manageTags => 'Tagi';

  @override
  String get tagInputHint => 'Wpisz tagi po przecinku…';

  @override
  String get addTagButton => 'Dodaj';

  @override
  String get saveButton => 'Zapisz';

  @override
  String get existingTagsTitle => 'Istniejące tagi';

  @override
  String get enterFullscreen => 'Pełny ekran';

  @override
  String get exitFullscreen => 'Wyjdź z pełnego ekranu';

  @override
  String get exitClearScreen => 'Wyjdź z czystego ekranu';

  @override
  String get audioOnlyHeader => 'Tryb audio · odtwarzanie w tle';

  @override
  String get switchToVideo => 'Pokaż wideo';

  @override
  String get emptyFeedTitle => 'Brak filmów do przewijania';

  @override
  String get emptyFeedSubtitle =>
      'Dodaj lokalny folder lub NAS (SMB) w «Bibliotece», aby oglądać kanał.';

  @override
  String get scanLocalNow => 'Wczytaj filmy z urządzenia';

  @override
  String get goToLibrary => 'Do biblioteki';

  @override
  String get viewsUnit => 'wyśw.';

  @override
  String get libraryTitle => 'Biblioteka';

  @override
  String get localLibraryTitle => 'Lokalne';

  @override
  String get networkLibraryTitle => 'Sieć';

  @override
  String get allSources => 'Wszystkie źródła';

  @override
  String get filterAll => 'Wszystkie';

  @override
  String get filterFavorites => 'Ulubione';

  @override
  String get filterDisliked => 'Nieinteresujące';

  @override
  String get filterTrash => 'Kosz';

  @override
  String get searchLibraryHint => 'Szukaj po tytule lub tagach…';

  @override
  String get tagMatchAny => 'Dowolny';

  @override
  String get tagMatchAll => 'Wszystkie';

  @override
  String get clearTagFilter => 'Wyczyść tagi';

  @override
  String get batchSelect => 'Zaznacz';

  @override
  String get exitBatchSelect => 'Gotowe';

  @override
  String get selectAll => 'Zaznacz wszystko';

  @override
  String get deselectAll => 'Odznacz wszystko';

  @override
  String get restoreInterested => 'Przywróć';

  @override
  String get deleteSelected => 'Usuń zaznaczone';

  @override
  String get autoPlayNext => 'Autoodtwarzanie';

  @override
  String get autoPlayNextHint => 'Automatycznie przejdź do następnego filmu';

  @override
  String get cleanupToTrash => 'Do kosza / wyczyść';

  @override
  String get tagFilterLabel => 'Tagi';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonConfirm => 'Potwierdź';

  @override
  String get commonSave => 'Zapisz';

  @override
  String get commonCopy => 'Kopiuj';

  @override
  String get commonClose => 'Zamknij';

  @override
  String get commonDelete => 'Usuń';

  @override
  String get commonEdit => 'Edytuj';

  @override
  String get commonAdd => 'Dodaj';

  @override
  String get commonRetry => 'Ponów';

  @override
  String get commonDone => 'Gotowe';

  @override
  String get commonReset => 'Resetuj';

  @override
  String get commonClear => 'Wyczyść';

  @override
  String get commonBack => 'Wstecz';

  @override
  String get commonGotIt => 'Rozumiem';

  @override
  String get commonUnknown => 'Nieznane';

  @override
  String get commonEnabled => 'Wł.';

  @override
  String get commonDisabled => 'Wył.';

  @override
  String get commonLoading => 'Ładowanie…';

  @override
  String get commonRefresh => 'Odśwież';

  @override
  String get commonSearch => 'Szukaj';

  @override
  String get commonMore => 'Więcej';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Tak';

  @override
  String get commonNo => 'Nie';

  @override
  String get commonNever => 'Nigdy';

  @override
  String commonSeconds(String count) {
    return '$count s';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'Dożywotni AIxPlayer Pro';

  @override
  String get proHeroSubtitle =>
      'Jednorazowy zakup · offline na wielu urządzeniach · przyszłe funkcje w cenie';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Aktywne: $tier (nr $id)';
  }

  @override
  String get proPromoBanner =>
      'Promocja: ¥4.9 (zamiast ¥24.9) przez 3 miesiące, licencja na zawsze.';

  @override
  String get proBenefitsTitle => 'Korzyści Pro';

  @override
  String get proBenefitVaultTitle => 'Ukrywanie prywatnych folderów';

  @override
  String get proBenefitVaultSub =>
      'Zapisuje .nomedia: foldery widoczne tylko w AIxPlayer, nie w galerii';

  @override
  String get proBenefitAiTitle => 'Pakiet AI do porządkowania i szukania';

  @override
  String get proBenefitAiSub =>
      'Tagowanie klatek, wyszukiwanie semantyczne, inteligentny kanał i szablony AI';

  @override
  String get proBenefitThemesTitle => '10 motywów i personalizacja';

  @override
  String get proBenefitThemesSub =>
      'Catppuccin, Tokyo Night, Nord, Rosé Pine i własne ikony ulubionych';

  @override
  String get proBenefitDownloadsTitle => 'Nielimitowane pobieranie strumieni';

  @override
  String get proBenefitDownloadsSub =>
      'Bez limitu 3 pobrań dziennie, wielowątkowość i wznawianie';

  @override
  String get proBenefitStatsTitle => 'Raporty i czyszczenie dysku';

  @override
  String get proBenefitStatsSub =>
      'Wykrywanie duplikatów, dużych rzadkich plików i statystyki oglądania';

  @override
  String get proBenefitPriorityTitle => 'Priorytet funkcji i wczesny dostęp';

  @override
  String get proBenefitPrioritySub =>
      'Szybsze rozpatrywanie propozycji i wcześniejszy dostęp do nowości';

  @override
  String get proPromoSectionTitle => 'Jednorazowa promocja';

  @override
  String get proPromoSectionSub =>
      'Promocja trwa 3 miesiące; zakupiona licencja obowiązuje bezterminowo';

  @override
  String get proPromoTag => 'Promocja';

  @override
  String get proPromoPermanentNote =>
      'Na zawsze · po promocji cena regularna ¥24.9';

  @override
  String get proPromoOriginalPrice => 'Zwykle ¥24.9';

  @override
  String get proHowToBuyTitle => 'Jak zdobyć klucz';

  @override
  String get proHowToBuyStepsZh =>
      '1. Skopiuj numer oficjalnej grupy QQ poniżej i dołącz\n2. Napisz do administratora po klucz aktywacyjny (AIX-...)\n3. Wklej klucz w aplikacji, aby aktywować Pro offline';

  @override
  String proOfficialQqGroup(String group) {
    return 'Oficjalna grupa QQ: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'Skopiowano numer grupy QQ: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'Skopiowano grupę QQ $group — wyszukaj ją w QQ';
  }

  @override
  String get proCopyQqBuyBtn => 'Kopiuj grupę QQ, aby kupić';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Skopiuj lub otwórz oficjalne repozytorium GitHub poniżej\n2. Otwórz Issue, aby skontaktować się z autorem i poprosić o klucz Pro (AIX-...)\n3. Wklej klucz w aplikacji, aby odblokować funkcje Pro offline';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'Skopiowano adres GitHub: $url';
  }

  @override
  String get proCopyGithubBtn => 'Kopiuj GitHub, aby napisać do autora';

  @override
  String get proEnterExistingKeyBtn => 'Mam już klucz — aktywuj';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '«$feature» to funkcja Pro. Podstawowe odtwarzanie, ręczne tagi, lokalne NFO, podstawowe motywy i 3 pobrania dziennie pozostają darmowe.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Promocja na licencję wieczystą:\n· ¥4.9 (zamiast ¥24.9)\n· Ważna przez 3 miesiące';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Kontakt po klucz:\nGrupa QQ: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Skontaktuj się na GitHub, aby uzyskać klucz:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Wpisz klucz';

  @override
  String get proBuyCodeBtn => 'Kup klucz';

  @override
  String get proActivateDialogTitle => 'Aktywacja AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'Wklej klucz offline zaczynający się od AIX-..., aby odblokować Pro bez internetu.';

  @override
  String get proActivateEmptyErr =>
      'Wpisz klucz aktywacyjny (zaczyna się od AIX-)';

  @override
  String get proActivateInvalidErr =>
      'Klucz jest nieprawidłowy, wygasł lub ma zły format';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'Aktywowano: $tier (nr $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Nie masz klucza? Promocja: ¥4.9 na zawsze (zamiast ¥24.9, jeszcze 3 miesiące). Dołącz do grupy QQ $group.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Nie masz klucza? Napisz do autora na GitHub ($url), aby uzyskać dożywotni klucz Pro.';
  }

  @override
  String get proActivateBuyRowBtn => 'Kup klucz · korzyści i ceny Pro';

  @override
  String get proClearLicenseBtn => 'Usuń licencję';

  @override
  String get proActivateNowBtn => 'Aktywuj';

  @override
  String get proTierFounder50 => 'Założyciel';

  @override
  String get proTierEarly100 => 'Ranny ptaszek';

  @override
  String get proTierEarly300 => 'Wczesny dostęp Pro';

  @override
  String get proTierEarly500 => 'Pionier Pro';

  @override
  String get proTierDefault => 'Pro na zawsze';

  @override
  String get speedQualityLatencyOnly => 'Zmierzono tylko opóźnienie';

  @override
  String get speedQualityUltra => 'Ultra (4K bez zacięć)';

  @override
  String get speedQualitySmooth => 'Płynnie (1080p / 4K)';

  @override
  String get speedQualityGood => 'Dobrze (1080p)';

  @override
  String get speedQualitySlow => 'Wolno (możliwe buforowanie)';

  @override
  String get cacheStrategyInstant => 'Natychmiast';

  @override
  String get cacheStrategyBalanced => 'Zrównoważona';

  @override
  String get cacheStrategyDeepWatch => 'Po obejrzeniu (domyślna)';

  @override
  String get cacheStrategyDisabled => 'Bez pamięci';

  @override
  String get cacheStrategyInstantDesc =>
      'Zapisuj całość od startu — idealne przy szybkim Wi-Fi';

  @override
  String get cacheStrategyBalancedDesc => 'Zapisuj po ≥ 5 s lub ≥ 30% filmu';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Zapisuj po ≥ 15 s lub ≥ 60% — oszczędza miejsce';

  @override
  String get cacheStrategyDisabledDesc =>
      'Tylko strumień, bez zapisu w pamięci tymczasowej';

  @override
  String get cacheRetention1Day => '1 dzień';

  @override
  String get cacheRetention3Days => '3 dni';

  @override
  String get cacheRetention7Days => '7 dni (domyślnie)';

  @override
  String get cacheRetention30Days => '30 dni';

  @override
  String get cacheRetentionForever => 'Na zawsze';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (domyślnie)';

  @override
  String get cacheTriggerAuto => 'Auto';

  @override
  String get cacheTriggerManual => 'Ręcznie';

  @override
  String get cachePausedDownload => 'Pobieranie wstrzymane';

  @override
  String get cacheCanceledDownload => 'Pobieranie anulowane';

  @override
  String get aiModeStrict => 'Tylko istniejące';

  @override
  String get aiModePreferExisting => 'Istniejące + minimum nowych';

  @override
  String get aiModeFree => 'Dowolnie';

  @override
  String get aiModeStrictDesc =>
      'Używaj wyłącznie tagów z wybranych kategorii; nie twórz nowych.';

  @override
  String get aiModePreferExistingDesc =>
      'Preferuj istniejące kategorie i tagi; dodaj 1–2 nowe tylko gdy brakuje.';

  @override
  String get aiModeFreeDesc =>
      'AI swobodnie generuje tagi na podstawie kadrów i tytułu.';

  @override
  String get portraitAutoClear1s => '1 s';

  @override
  String get portraitAutoClear3s => '3 s (domyślnie)';

  @override
  String get portraitAutoClear5s => '5 s';

  @override
  String get portraitAutoClear10s => '10 s';

  @override
  String get portraitAutoClearNever => 'Nigdy';

  @override
  String get favIconHeart => 'Serce';

  @override
  String get favIconStar => 'Gwiazdka';

  @override
  String get favIconBookmark => 'Zakładka';

  @override
  String get favIconDiamond => 'Diament';

  @override
  String get favIconSparkle => 'Iskra';

  @override
  String get favIconCustom => 'Własna ikona';

  @override
  String get favIconHidden => 'Ukryta';

  @override
  String get edgeSpeedTiered => 'Skala poziomów (zalec.)';

  @override
  String get edgeSpeedCapsule => 'Kapsuła';

  @override
  String get edgeSpeedTieredDesc =>
      'Wyraźne 2x / 1.5x / 1.25x / 1x / 0.75x — wygodne bez patrzenia';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Smukła półprzezroczysta kapsuła, znika po 1 s';

  @override
  String get edgeActionVariableSpeed => 'Skala prędkości';

  @override
  String get edgeActionFixed2xLock => 'Stałe 2x (blokada przesunięciem)';

  @override
  String get edgeActionMenu => 'Menu odtwarzacza';

  @override
  String get edgeActionDeleteSlide => 'Usuń (przesuń, aby potwierdzić)';

  @override
  String get edgeActionFixed2xLockShort => 'Stałe 2x';

  @override
  String get edgeActionMenuShort => 'Menu';

  @override
  String get edgeActionDeleteSlideShort => 'Usuń gestem';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Przytrzymanie pokazuje 5 prędkości; przesuń w górę/dół i puść';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Przytrzymaj dla 2x, przesuń na kłódkę aby zablokować; puszczenie w miejscu przywraca prędkość';

  @override
  String get edgeActionMenuDesc =>
      'Otwiera menu odtwarzania na dowolnej krawędzi';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Przytrzymanie wyświetla dymek usuwania; przesuń do środka i puść, aby usunąć';

  @override
  String get videoFitContain => 'Dopasuj';

  @override
  String get videoFitCover => 'Wypełnij';

  @override
  String get videoFitFill => 'Rozciągnij';

  @override
  String get libBrowseFolder => 'Foldery';

  @override
  String get libBrowseGrid2 => 'Siatka (2 kolumny)';

  @override
  String get libBrowseGrid3 => 'Siatka (3 kolumny)';

  @override
  String get libBrowseList => 'Lista';

  @override
  String get feedSourceAll => 'Wszystkie filmy';

  @override
  String get feedSourceLocalOnly => 'Tylko lokalne';

  @override
  String get feedSourceNetworkOnly => 'Tylko sieciowe';

  @override
  String get feedSourceCustom => 'Własny wybór';

  @override
  String get feedSourceAllDesc => 'Mieszaj wszystkie filmy lokalne i sieciowe';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Tylko filmy z urządzenia i folderów lokalnych';

  @override
  String get feedSourceNetworkOnlyDesc => 'Tylko SMB / WebDAV / subskrypcje';

  @override
  String get feedSourceCustomDesc => 'Tylko zaznaczone źródła';

  @override
  String get netThumbAlways => 'Zawsze pobieraj';

  @override
  String get netThumbCachedOnly => 'Na żądanie (zalec.)';

  @override
  String get netThumbDisabled => 'Wyłącz okładki';

  @override
  String get netThumbAlwaysDesc =>
      'Automatycznie pobieraj klatki widocznych filmów sieciowych';

  @override
  String get netThumbCachedOnlyDesc =>
      'Nie buforuj w liście; zapisz okładkę po pobraniu lub 3 s oglądania';

  @override
  String get netThumbDisabledDesc =>
      'Nie pobieraj okładek z sieci, pokazuj zaślepkę';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (domyślnie)';

  @override
  String get iosDestAsk => 'Pytaj za każdym razem';

  @override
  String get iosDestAskDesc => 'Wybieraj miejsce zapisu przed każdym pobraniem';

  @override
  String get iosDestPhotos => 'Zdjęcia';

  @override
  String get iosDestPhotosDesc =>
      'Zapisuj bezpośrednio w systemowej aplikacji «Zdjęcia»';

  @override
  String get iosDestFiles => 'Pliki · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Tylko w folderze aplikacji, bez dodawania do «Zdjęć»';

  @override
  String get iosDestPrivate => 'Tylko w AIxPlayer';

  @override
  String get iosDestPrivateDesc =>
      'W prywatnym katalogu; usunięcie aplikacji usunie plik';

  @override
  String get iosDestDialogTitle => 'Gdzie zapisać pobrany plik';

  @override
  String get iosDestRemember => 'Zapamiętaj wybór';

  @override
  String get dupReasonFingerprint => 'Identyczny rozmiar i odcisk pliku';

  @override
  String get dupReasonNameSize => 'Identyczna nazwa i rozmiar pliku';

  @override
  String get dupReasonSimilarTitle => 'Podobny tytuł (inna jakość lub kopia)';

  @override
  String get updateErrRateLimited =>
      'Zbyt wiele zapytań do GitHub, spróbuj później';

  @override
  String updateErrHttp(String code) {
    return 'Błąd sprawdzania (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Nie odczytano zdalnej wersji';

  @override
  String get updateErrTimeout => 'Przekroczono czas połączenia z GitHub';

  @override
  String get updateErrParse => 'Nie udało się odczytać informacji o wersji';

  @override
  String get updateErrNetwork => 'Błąd sieci podczas łączenia z GitHub';

  @override
  String get updateUnknownVersion => 'Nieznana wersja';

  @override
  String get updateDlUnsupported =>
      'Pobieranie APK w aplikacji nie jest wspierane na tej platformie';

  @override
  String get updateDlUnsupportedWeb =>
      'Pobieranie APK nie jest wspierane w Web';

  @override
  String updateDlFailedHttp(String code) {
    return 'Błąd pobierania (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'Pobrany plik jest pusty';

  @override
  String get updateDlCanceled => 'Anulowano pobieranie';

  @override
  String get privacyBiometricReason =>
      'Potwierdź odcisk palca lub twarz, aby odblokować AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer zablokowany';

  @override
  String get privacyLockSubtitle => 'Wpisz PIN lub użyj biometrii';

  @override
  String get privacyPinHint => 'Wpisz PIN';

  @override
  String get privacyPinWrong => 'Nieprawidłowy PIN, spróbuj ponownie';

  @override
  String get privacyUnlockBtn => 'Odblokuj';

  @override
  String get privacyBiometricBtn => 'Biometria';

  @override
  String get privacyVaultUnavailableWeb =>
      'Ukrywanie folderów jest niedostępne w trybie Web';

  @override
  String get defaultLocalSourceName => 'Biblioteka urządzenia (domyślna)';

  @override
  String get defaultBrowserDownloadTag => 'Z przeglądarki';

  @override
  String get folderHideInvalidPath => 'Nieprawidłowa ścieżka folderu';

  @override
  String get folderHideWebUnsupported =>
      'Ukrywanie przed galerią jest niedostępne w Web';

  @override
  String get folderHideSimulated =>
      'Oznaczono jako ukryte (symulacja poza mobile)';

  @override
  String get folderUnhideDone => 'Folder znów widoczny';

  @override
  String get folderHideCleared => 'Wyczyszczono status ukrycia';

  @override
  String get folderHideNoNativeResult => 'Brak odpowiedzi z kanału natywnego';

  @override
  String get folderHideIosHint =>
      'iOS nie obsługuje .nomedia — włącz blokadę aplikacji (Face ID) w Ustawieniach';

  @override
  String get folderHideRecorded => 'Zapisano ukryty folder';

  @override
  String get folderUnhideRecorded => 'Cofnięto ukrycie folderu';

  @override
  String get folderHideFailed => 'Nie udało się zmienić widoczności folderu';

  @override
  String llmTestConnected(String code) {
    return 'Połączono (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Błędna odpowiedź serwera: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Błąd połączenia: $error';
  }

  @override
  String get errNetworkOpenStream => 'Nie udało się otworzyć strumienia wideo';

  @override
  String get errNetworkEmptyStream => 'Pusty strumień wideo';

  @override
  String errSmbConnectFailed(String detail) {
    return 'Błąd SMB: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'Błąd logowania SMB: sprawdź nazwę użytkownika i hasło';

  @override
  String get errSmbShareNotFound => 'Nie znaleziono udziału SMB';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'Błąd WebDAV: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'Błąd logowania WebDAV: sprawdź dane dostępu';

  @override
  String get errWebdavNotFound => 'Ścieżka WebDAV nie istnieje (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'Błąd NFS: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'Błąd montowania NFS: sprawdź ścieżkę i uprawnienia';

  @override
  String get errSourceTimeout =>
      'Upłynął limit czasu: sprawdź sieć lub adres serwera';

  @override
  String errGenericFailed(String detail) {
    return 'Błąd: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Wyszukiwarka Bing';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Usunięto zakładkę';

  @override
  String get brwBookmarkAdded => 'Dodano do zakładek';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Dodano do folderu «$folder»';
  }

  @override
  String get brwSniffedTag => 'Przechwycone';

  @override
  String get brwSniffedSourceName => 'Wykryte w przeglądarce';

  @override
  String get brwSavedToNetworkLib => 'Zapisano w «Biblioteka → Sieć»';

  @override
  String get brwDailyLimitTitle => 'Wykorzystano dzienny limit pobrań';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'W wersji darmowej możesz pobierać $limit razy dziennie (dzisiaj $usedToday/$limit), reset o 0:00. Odtwarzanie online i zapisywanie w sieci jest bez limitu. Pro znosi ograniczenia.';
  }

  @override
  String get brwViewProBenefits => 'Zobacz korzyści Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Pobieranie do $target…';
  }

  @override
  String get brwViewProgress => 'Postęp';

  @override
  String brwDownloadedTo(String target) {
    return 'Zapisano w $target';
  }

  @override
  String get brwPlayNow => 'Odtwórz';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Przerwano pobieranie (wznów w zadaniach): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Eksport zakładek Chrome';

  @override
  String get brwBookmarksExported =>
      'Wyeksportowano zakładki (zgodne z Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml => 'Skopiowano HTML zakładek do schowka';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Import zakładek Chrome / Edge (HTML)';

  @override
  String get brwImportNoValidBookmarks =>
      'Nie znaleziono prawidłowych zakładek';

  @override
  String brwBookmarksImportedCount(String count) {
    return 'Zaimportowano zakładek: $count';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Zakładki ($count)';
  }

  @override
  String get brwImportBtn => 'Import';

  @override
  String get brwExportChromeBtn => 'Eksport Chrome';

  @override
  String brwAllCount(String count) {
    return 'Wszystkie ($count)';
  }

  @override
  String get brwUngrouped => 'Bez grupy';

  @override
  String get brwBookmarksEmpty =>
      'Brak zakładek — dotknij gwiazdki w pasku adresu';

  @override
  String get brwBookmarkFolderEmpty => 'Ten folder jest pusty';

  @override
  String get brwMoveFolderTooltip => 'Przenieś do folderu';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Historia ($count)';
  }

  @override
  String get brwClearAll => 'Wyczyść wszystko';

  @override
  String get brwHistoryEmpty => 'Historia jest pusta';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Błąd Eruda: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Najpierw otwórz stronę, aby uruchomić skrypt';

  @override
  String brwScriptRanOnPage(String name) {
    return 'Uruchomiono skrypt «$name» na stronie';
  }

  @override
  String get brwHome => 'Start';

  @override
  String get brwHomeSearchHint => 'Szukaj lub wpisz URL';

  @override
  String get brwGoTooltip => 'Przejdź';

  @override
  String get brwFrequentSites => 'Częste strony';

  @override
  String get brwMyBookmarks => 'Moje zakładki';

  @override
  String get brwManageExport => 'Zarządzaj / eksport';

  @override
  String get brwNavBack => 'Wstecz';

  @override
  String get brwNavForward => 'Dalej';

  @override
  String get brwStopLoading => 'Zatrzymaj';

  @override
  String get brwMenuTooltip => 'Menu przeglądarki';

  @override
  String get brwMenuBookmarks => 'Zakładki';

  @override
  String get brwMenuHistory => 'Historia';

  @override
  String get brwMenuDownloads => 'Pobrania';

  @override
  String get brwMenuUserscripts => 'Skrypty Via';

  @override
  String get brwAdblockOn => 'Adblock: wł.';

  @override
  String get brwAdblockOff => 'Adblock: wył.';

  @override
  String get brwAddBookmark => 'Dodaj zakładkę';

  @override
  String get brwReloadPage => 'Odśwież';

  @override
  String get brwBackToHome => 'Strona główna';

  @override
  String get brwAddressBarHint => 'Wpisz adres URL lub frazę';

  @override
  String get brwUnbookmarkTooltip => 'Usuń zakładkę';

  @override
  String get brwBookmarkTooltip => 'Dodaj do zakładek';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Pobieranie ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Pobieranie ($count): $title · $size';
  }

  @override
  String get brwView => 'Otwórz';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Błąd ładowania: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Na stronę główną';

  @override
  String brwFoundVideosCount(String count) {
    return 'Znaleziono filmów: $count';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return 'Wykryto filmów: $count';
  }

  @override
  String get brwProbingDurationSize => 'Sprawdzanie długości i rozmiaru…';

  @override
  String get brwNoSniffedVideos => 'Nie wykryto filmów do pobrania';

  @override
  String get brwRenameFileTooltip => 'Zmień nazwę';

  @override
  String get brwProbing => 'Sprawdzanie…';

  @override
  String brwVariantHighest(String label) {
    return '$label (najwyższa)';
  }

  @override
  String get brwPlay => 'Odtwórz';

  @override
  String get brwDownload => 'Pobierz';

  @override
  String get brwCustomFileNameTitle => 'Nazwa pliku';

  @override
  String get brwDownloadFileNameLabel => 'Nazwa pliku (bez rozszerzenia)';

  @override
  String get brwSelectedFileEmpty => 'Wybrany plik jest pusty';

  @override
  String brwScriptImported(String name) {
    return 'Zaimportowano skrypt: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Błąd importu: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Skrypty Via / UserScript ($count)';
  }

  @override
  String get brwErudaTitle => 'Debuger strony (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Ładowany z CDN na żądanie, dodaje pływający przycisk';

  @override
  String get brwRun => 'Uruchom';

  @override
  String get brwPasteUserscriptLabel =>
      'Wklej skrypt JS (obsługa // ==UserScript==)';

  @override
  String get brwImportFile => 'Z pliku';

  @override
  String get brwAddScript => 'Dodaj skrypt';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Logi konsoli ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Brak logów (tu pojawią się wpisy console i błędy)';

  @override
  String get brwEditScriptTitle => 'Edytuj skrypt';

  @override
  String get brwScriptNameLabel => 'Nazwa skryptu';

  @override
  String get brwScriptMatchesLabel => 'Reguły URL (po przecinku, np. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'Kod JS';

  @override
  String get brwNameLabel => 'Nazwa';

  @override
  String get brwFolderInputLabel => 'Grupa (puste — bez grupy, lub wpisz nową)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Przenieś zakładkę';

  @override
  String get brwFolderNameInputLabel => 'Nazwa grupy (puste — bez grupy)';

  @override
  String get brwOpenWindowTitle => 'Otwórz okno';

  @override
  String get brwCloseWindowTooltip => 'Zamknij okno';

  @override
  String get feedModeSequential => 'Po kolei';

  @override
  String get feedModeListLoop => 'Pętla listy';

  @override
  String get feedModeSingleLoop => 'Pętla filmu';

  @override
  String get feedModeShuffleNoRepeat => 'Losowo bez powtórek';

  @override
  String get feedModeSmartRecommend => 'Polecane AI';

  @override
  String get feedModeUnwatchedRecommend => 'Nieobejrzane';

  @override
  String get feedDefaultLocalSourceName => 'Biblioteka urządzenia (domyślna)';

  @override
  String get feedAiNotConfiguredTitle => 'AI nie skonfigurowano';

  @override
  String get feedAiNotConfiguredContent =>
      'Najpierw skonfiguruj AI w Ustawieniach';

  @override
  String get feedAiGoToSettingsBtn => 'Konfiguruj';

  @override
  String get feedIntroTitle => 'Wskazówka';

  @override
  String get feedIntroContent =>
      '· Przytrzymaj ekran, aby wybrać «Źródła kanału» (do konkretnego folderu lokalnego lub NAS), prędkość, szczegóły, jasność i głośność do 200%.\n· Przytrzymaj przyspieszenie i przesuń na kłódkę u dołu, aby zablokować prędkość.';

  @override
  String get feedIntroDontShowAgain => 'Nie pokazuj ponownie';

  @override
  String get feedIntroConfirm => 'OK';

  @override
  String get feedLocalCacheDeleted => 'Usunięto lokalną pamięć podręczną';

  @override
  String get feedLocalCacheStarted => 'Rozpoczęto buforowanie w tle';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'Film jest już zapisany na stałe';

  @override
  String get feedPromotingCacheToDownload => 'Przenoszenie do stałych pobrań…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Zapisano w $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Nie udało się przenieść, ponów';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Stałe pobieranie do $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Wznowiono od $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'Inteligentny kanał AI';

  @override
  String get feedProSmartRecommendDesc =>
      'Rekomendacje AI są dostępne w Pro. Standardowe tryby, pętla i losowanie są darmowe.';

  @override
  String get feedProAiEnrichTitle => 'Rozpoznawanie i tagowanie AI';

  @override
  String get feedProAiEnrichDesc =>
      'Tagowanie klatek przez AI jest dostępne w Pro. Ręczne tagi i lokalne NFO są darmowe.';

  @override
  String get feedCastSystemHint =>
      'Włącz «Ekran bezprzewodowy / Przesyłanie» w ustawieniach systemu';

  @override
  String get feedAiEnriching => 'Analiza i generowanie tagów…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source: utworzono tagów — $count';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Błąd analizy: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Usunąć trwale?';

  @override
  String feedDeletePermanentContent(String title) {
    return '«$title» zostanie usunięty bezpowrotnie. Pliki SMB nie trafiają do kosza.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Usuń trwale';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'Plik nie istnieje, usunięto wpis: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm => 'Błąd: brak pliku lub uprawnień';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Usunięto trwale: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Błąd usuwania: $error';
  }

  @override
  String get feedTrashCanceled => 'Anulowano czyszczenie, plik pozostał';

  @override
  String feedTrashFailed(String error) {
    return 'Błąd czyszczenia: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Przeniesiono do kosza: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Nie udało się cofnąć: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Usunięto z ulubionych';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Wolna sieć (~$speed) — warto zbuforować';
  }

  @override
  String get feedNetworkSlowGeneric => 'Wolna sieć — spróbuj zbuforować film';

  @override
  String get feedVideoLoadFailed => 'Błąd ładowania filmu';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Błąd ładowania: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Nie można odtworzyć filmu z sieci. Sprawdź połączenie i serwer';

  @override
  String get feedReloadVideo => 'Odśwież';

  @override
  String get feedUnlockScreenTooltip => 'Odblokuj ekran';

  @override
  String get feedLockScreenTooltip => 'Zablokuj ekran';

  @override
  String get feedSpeedLabel => 'Prędkość';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'AI · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Brak filmów do odtworzenia';

  @override
  String get feedSourceSummaryAll => 'Wszystkie (lokalne + sieć)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Własny wybór (puste)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Własny ($sources źr. · $folders fold.)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Własny (źródeł: $count)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Własny: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Własny: $names i jeszcze $count';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Katalog główny)';

  @override
  String get feedSourceSheetTitle => 'Źródła kanału';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Źródła i foldery ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Odznacz';

  @override
  String get feedSourceNoConfigured =>
      'Brak źródeł. Przeskanuj urządzenie lub dodaj źródło sieciowe w «Bibliotece».';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · wszystkie foldery';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · foldery: $count';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Zwiń foldery';

  @override
  String get feedSourceExpandFoldersTooltip => 'Wybierz foldery z drzewa';

  @override
  String get feedSourceCollapseAll => 'Zwiń wszystko';

  @override
  String get feedSourceExpandAll => 'Rozwiń wszystko';

  @override
  String get feedSourceRestoreAllFolders => 'Wszystkie foldery';

  @override
  String get feedOptFavoriteTapToCancel => 'Dotknij, aby cofnąć';

  @override
  String get feedOptNotFavorited => 'Nie w ulubionych';

  @override
  String get feedOptAiEnrichTitle => 'Tagi AI / metadane';

  @override
  String get feedOptCachedDeleteTitle => 'W pamięci · usuń kopię';

  @override
  String get feedOptCacheToLocalTitle => 'Zapisz lokalnie (tymcz.)';

  @override
  String get feedOptCachedBadge => 'W pamięci';

  @override
  String get feedOptTempCleanableBadge => 'Tymczasowy';

  @override
  String get feedOptDownloadedTitle => 'Zapisano w galerii';

  @override
  String get feedOptDownloadingTitle => 'Zapisywanie w galerii…';

  @override
  String get feedOptPromoteCacheTitle => 'Zapisz kopię na stałe';

  @override
  String get feedOptDownloadPermanentTitle => 'Pobierz na stałe';

  @override
  String get feedOptDownloadedBadge => 'Pobrano';

  @override
  String get feedOptDownloadingBadge => 'Pobieranie';

  @override
  String get feedOptQuickPromoteBadge => 'Szybko';

  @override
  String get feedOptExemptCleanBadge => 'Chroniony';

  @override
  String get feedOptVideoDetailsTitle => 'Szczegóły filmu';

  @override
  String get feedOptVideoDetailsTrailing => 'Kodek / rozdz. / bitrate';

  @override
  String get feedOptBrightnessTitle => 'Jasność';

  @override
  String get feedOptResetDefault => 'Domyślne';

  @override
  String get feedOptVolumeTitle => 'Głośność';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (wzm.)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'Wzmocnienie $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'Dopasowanie obrazu';

  @override
  String get feedOptVideoZoomTitle => 'Powiększenie obrazu';

  @override
  String get feedOptPlaybackOrderTitle => 'Kolejność';

  @override
  String get feedOptCastTitle => 'Przesyłanie';

  @override
  String get feedOptCastTrailing => 'Ekran bezprzewodowy';

  @override
  String get feedOptAudioOnlyTitle => 'Tylko dźwięk';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Wł. (dotknij, aby wył.)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Odtwarzanie w tle';

  @override
  String get feedOptClearScreenTitle => 'Czysty ekran';

  @override
  String get feedOptRotateScreenTitle => 'Obróć ekran';

  @override
  String get feedOptClearScreenOffTrailing => 'Ukryj przyciski i tekst';

  @override
  String get feedDetailsSourceLocal => 'Biblioteka lokalna';

  @override
  String get feedDetailsSourceSmb => 'SMB (sieć lokalna)';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'NFS (sieć lokalna)';

  @override
  String get feedDetailsSourceRemoteFeed => 'Subskrypcja / strumień';

  @override
  String get feedDetailsSourceScript => 'Rozszerzenie';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Wideo $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Audio $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Tytuł';

  @override
  String get feedDetailsFieldContainer => 'Kontener';

  @override
  String get feedDetailsFieldVideoCodec => 'Kodek wideo';

  @override
  String get feedDetailsFieldAudioCodec => 'Kodek audio';

  @override
  String get feedDetailsFieldResolution => 'Rozdzielczość';

  @override
  String get feedDetailsFieldFps => 'Kl./s';

  @override
  String get feedDetailsFieldBitrate => 'Bitrate';

  @override
  String get feedDetailsFieldDuration => 'Czas trwania';

  @override
  String get feedDetailsFieldSize => 'Rozmiar';

  @override
  String get feedDetailsFieldSource => 'Źródło';

  @override
  String get feedDetailsFieldPath => 'Ścieżka / adres';

  @override
  String get feedSpeedPickerTitle => 'Prędkość';

  @override
  String get feedSpeedNormal1x => '1.0x normalna';

  @override
  String get feedZoomRestoredToast => 'Przywrócono kadr';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Powiększenie $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Prędkość 1x';

  @override
  String get feedSpeedLocked2xToast => 'Zablokowano 2x';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Prędkość: $speed';
  }

  @override
  String get feedZoomResetButton => 'Reset';

  @override
  String get feedDeleteReleaseConfirm => 'Puść, aby usunąć';

  @override
  String get feedDeleteSlideInHint => 'Przesuń, aby usunąć';

  @override
  String get feedSpeedReleaseRestore1x => 'Puść dla 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Puść, aby zablokować 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'Przesuń w dół, aby zablokować 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Góra/dół · puść: $speed';
  }

  @override
  String get setFavIconTitle => 'Ikona ulubionych';

  @override
  String get setFavIconBuiltinSection => 'Wbudowane ikony';

  @override
  String get setFavIconCustomSection => 'Własna ikona';

  @override
  String get setFavIconCustomFeatureName => 'Własna ikona ulubionych';

  @override
  String get setFavIconCustomProDesc =>
      'Import własnego obrazu jest dostępny w Pro. Wbudowane ikony są darmowe.';

  @override
  String get setFavIconWebUnsupported =>
      'Import obrazów jest niedostępny w Web';

  @override
  String get setFavIconPickerTitle => 'Wybierz ikonę ulubionych';

  @override
  String get setFavIconImportedSnack =>
      'Zaimportowano i ustawiono własną ikonę';

  @override
  String get setFavIconImportRowTitle => 'Import z galerii (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Ikona ustawiona — dotknij, aby zmienić';

  @override
  String get setFavIconImportEmptySub => 'Zalecany PNG z przezroczystym tłem';

  @override
  String get setFavIconClearRestore => 'Usuń własną ikonę i przywróć';

  @override
  String get setFavIconDisplayModeSection => 'Tryb wyświetlania';

  @override
  String get setFavIconHiddenSub =>
      'Ukryj ikonę na filmie; stan widać w menu, podwójne dotknięcie przełącza';

  @override
  String get setGestureTitle => 'Gesty';

  @override
  String get setGesturePortraitSection => 'Tryb pionowy';

  @override
  String get setGestureLandscapeSection => 'Pełny ekran poziomy';

  @override
  String get setGestureVerticalSection =>
      'Przesuwanie pionowe (lewa/prawa 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'Jasność po lewej stronie';

  @override
  String get setGestureLeftBrightnessSub =>
      'Góra/dół w lewej ćwiartce ekranu (5%–100%)';

  @override
  String get setGestureRightVolumeTitle => 'Głośność po prawej stronie';

  @override
  String get setGestureRightVolumeSub =>
      'Góra/dół w prawej ćwiartce ekranu (0%–200%)';

  @override
  String get setGestureEdgeSection =>
      'Przytrzymanie krawędzi (klasyczny · 1/4)';

  @override
  String get setGestureLeftEdgeTitle => 'Przytrzymanie z lewej';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Akcja lewej krawędzi';

  @override
  String get setGestureRightEdgeTitle => 'Przytrzymanie z prawej';

  @override
  String get setGestureRightEdgeSheetTitle => 'Akcja prawej krawędzi';

  @override
  String get setGestureQuickBothVariable => 'Skala z obu stron';

  @override
  String get setGestureQuickBothFixed2x => '2x z obu stron';

  @override
  String get setGestureSpeedBarSection => 'Styl paska prędkości';

  @override
  String get setGestureClassicTitle => 'Gesty klasyczne';

  @override
  String get setGestureClassicSub =>
      'Dotknij: pauza · 2x: ulubione · przytrzymaj: menu';

  @override
  String get setGestureDouyinTitle => 'Tryb krótkich filmów';

  @override
  String get setGestureDouyinSub =>
      'Dotknij: ukryj UI · 2x: pauza · przytrzymaj: prędkość';

  @override
  String get setVideoFitTitle => 'Proporcje i wypełnienie';

  @override
  String get setVideoFitLandscapeSection => 'Poziomo (zalec.: wypełnij)';

  @override
  String get setVideoFitPortraitSection => 'Pionowo (zalec.: dopasuj)';

  @override
  String get setVideoFitContainTitle => 'Dopasuj (oryginalne proporcje)';

  @override
  String get setVideoFitContainSub =>
      'Cały kadr widoczny; mogą pojawić się czarne pasy';

  @override
  String get setVideoFitCoverTitle => 'Wypełnij (przycięcie krawędzi)';

  @override
  String get setVideoFitCoverSub =>
      'Bez czarnych pasów, lekkie przycięcie boków';

  @override
  String get setVideoFitFillTitle => 'Rozciągnij (pełny ekran)';

  @override
  String get setVideoFitFillSub =>
      'Bez przycinania, możliwe zniekształcenie proporcji';

  @override
  String get setNetFeedTitle => 'Subskrypcje i WebDAV';

  @override
  String get setNetFeedSavedSnack => 'Zapisano ustawienia subskrypcji i WebDAV';

  @override
  String get setNetFeedIntro =>
      'Globalne nagłówki i interwał odświeżania dla M3U/JSON. Pojedyncze źródła mogą je nadpisać.';

  @override
  String get setNetFeedUaLabel => 'Domyślny User-Agent (opc.)';

  @override
  String get setNetFeedRefererLabel => 'Domyślny Referer (opc.)';

  @override
  String get setNetFeedRefreshTitle => 'Auto-odświeżanie subskrypcji';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Sprawdzaj co $hours godz.';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours godz.';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days dn.';
  }

  @override
  String get setNetCacheTitle => 'Pamięć sieciowa';

  @override
  String get setNetCacheThumbClearedSnack => 'Wyczyszczono pamięć okładek';

  @override
  String get setNetCacheClearedSnack => 'Wyczyszczono pamięć wideo';

  @override
  String get setNetCacheStrategySheetTitle => 'Strategia zapisu w pamięci';

  @override
  String get setNetCacheThumbPolicySheetTitle =>
      'Pobieranie okładek sieciowych';

  @override
  String get setNetCacheRetentionSheetTitle => 'Czas przechowywania';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Limit pamięci okładek';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Zaktualizowano foldery miniatur — przeskanuj sieć';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Limit rozmiaru pamięci';

  @override
  String get setNetCacheIosLocTitle => 'Miejsce zapisu na iOS';

  @override
  String get setNetCacheStorageSection => 'Zajętość i czyszczenie';

  @override
  String get setNetCacheUsageTitle => 'Pamięć filmów sieciowych';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return '$size (filmów: $count) · limit $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Zadania pobierania i buforowania';

  @override
  String setNetCacheTasksActive(String count) {
    return 'Aktywne: $count';
  }

  @override
  String get setNetCacheTasksViewList => 'Lista';

  @override
  String get setNetCachePolicySection => 'Reguły buforowania i retencji';

  @override
  String get setNetCacheStrategyTitle => 'Kiedy buforować';

  @override
  String get setNetCacheRetentionTitle => 'Czas przechowywania';

  @override
  String get setNetCacheMaxSizeTitle => 'Limit pojemności';

  @override
  String get setNetCacheThumbPolicyTitle => 'Okładki filmów sieciowych';

  @override
  String get setNetCacheSidecarTitle => 'Gotowe miniatury z NAS';

  @override
  String get setNetCacheSidecarSub =>
      'Szukaj obrazów o tej samej nazwie obok i w podfolderach miniatur';

  @override
  String get setNetCacheRemoteFolderTitle => 'Podfoldery miniatur';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'Zajęte: $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Nazwy folderów po przecinku. Podczas skanowania sprawdzane są pliki JPG/PNG/WebP o tej samej nazwie.';

  @override
  String get setNetCacheRestoreDefault => 'Domyślne';

  @override
  String get setPlaybackTitle => 'Odtwarzanie i wyświetlanie';

  @override
  String get setPlaybackImmersiveSection => 'Tryb immersyjny';

  @override
  String get setPlaybackImmersiveTitle => 'Ukrywaj pasek stanu';

  @override
  String get setPlaybackImmersiveSub =>
      'Ukryj czas i baterię podczas oglądania; przesuń od góry, aby podejrzeć';

  @override
  String get setPlaybackAutoClearSection => 'Auto-ukrywanie UI (klasyczny)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Ukrywaj kontrolki po chwili bezczynności; dotknij ekranu, aby je przywrócić.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Zegar';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Opóźnienie ukrycia';

  @override
  String get setPlaybackAutoClearDelayHint => 'Np.: 3';

  @override
  String get setPlaybackSecondsSuffix => 's';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'Zakres 1–600 s (domyślnie 3 s)';

  @override
  String get setPlaybackHideBottomBarTitle => 'Ukrywaj dolny pasek w kanale';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Ukryj 4 karty w kanale bez migotania przy przewijaniu';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Pokazywanie dolnego paska';

  @override
  String get setPlaybackWakeBackOnly => 'Tylko przycisk Wstecz';

  @override
  String get setPlaybackWakeTapOrBack => 'Dotknięcie / Wstecz';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Dotknięcie pauzuje bez pokazywania kart; pasek otwiera tylko Wstecz.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Pasek pojawia się po dotknięciu lub naciśnięciu Wstecz.';

  @override
  String get setPlaybackAutoResumeSection => 'Automatyczne wznawianie';

  @override
  String get setPlaybackAutoResumeTitle => 'Zapamiętuj pozycję';

  @override
  String get setPlaybackAutoResumeSub =>
      'Wznawiaj film od ostatniego oglądanego miejsca';

  @override
  String get setPlaybackResumeMinLabel => 'Min. długość dla wznawiania';

  @override
  String get setPlaybackMinutesSuffix => 'min';

  @override
  String get setPlaybackResumeMinHelper => '0 — bez limitu (domyślnie ≥ 3 min)';

  @override
  String get setPlaybackResumeToastTitle => 'Powiadomienie o wznowieniu';

  @override
  String get setPlaybackResumeToastSub =>
      'Pokaż w rogu krótkie «Wznowiono od XX:XX»';

  @override
  String get setPlaybackResumeSafeRule =>
      'Zasada: działa po obejrzeniu ≥ 10 s, gdy zostało ≥ 15 s (postęp < 95%).';

  @override
  String get setPlaybackInfoSection => 'Wskaźniki na ekranie';

  @override
  String get setPlaybackResBadgeTitle => 'Pokaż rozdzielczość';

  @override
  String get setPlaybackResBadgeSub =>
      'Przy starcie lub zmianie filmu pokaż rozdzielczość (np. 1920 x 1080) przez 3 s';

  @override
  String get setPlaybackZoomResetTitle => 'Przycisk resetu zoomu';

  @override
  String get setPlaybackZoomResetSub =>
      'Pokaż «Reset» po powiększeniu; dwukrotne dotknięcie dwoma palcami działa zawsze';

  @override
  String get setPlaybackVisualSection => 'Ekran i ikony';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Pion: $portrait · Pełny: $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'Skopiowano link — otwórz go w przeglądarce';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Dostępna wersja $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Aktualna wersja: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Nowa wersja jest gotowa. Zainstaluj jako aktualizację — dane i tagi pozostaną.';

  @override
  String get setUpdateIgnoreBtn => 'Pomiń';

  @override
  String get setUpdateLaterBtn => 'Później';

  @override
  String get setUpdateNowBtn => 'Aktualizuj';

  @override
  String get setUpdateCheckFailedTitle => 'Błąd sprawdzania aktualizacji';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nSpróbuj później lub pobierz instalator z mirrora / GitHub Releases albo grupy QQ.';
  }

  @override
  String get setUpdateGithubDlBtn => 'Pobierz z GitHub';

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
      'Nie uruchomiono instalatora — pobierz plik w przeglądarce.';

  @override
  String get setUpdateDownloadingPct => 'Pobieranie…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Pobieranie $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Wymagane uprawnienie instalacji';

  @override
  String get setUpdateDlFailedTitle => 'Błąd pobierania aktualizacji';

  @override
  String get setUpdateNeedsPermBody =>
      'Instalator został pobrany.\n\nZezwól «AIxPlayer» na instalację z nieznanych źródeł w ustawieniach systemu, a potem kliknij «Ponów».';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nMożesz też otworzyć stronę pobierania w przeglądarce.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Błąd sieci';

  @override
  String get setUpdateRetryInstallBtn => 'Ponów';

  @override
  String get setStatsTitle => 'Statystyki i preferencje';

  @override
  String get setStatsPeriodDay => 'Dzień';

  @override
  String get setStatsPeriodWeek => 'Tydzień';

  @override
  String get setStatsPeriodMonth => 'Miesiąc';

  @override
  String get setStatsPeriodYear => 'Rok';

  @override
  String get setStatsPeriodCustom => 'Zakres';

  @override
  String get setStatsWindowAll => 'Cały okres';

  @override
  String setStatsWindowYear(String year) {
    return 'Rok $year';
  }

  @override
  String get setStatsWindowCustom => 'Wybrany okres';

  @override
  String get setStatsAdvFilterTitle => 'Zaawansowany filtr';

  @override
  String get setStatsQuickRanges => 'Szybkie zakresy';

  @override
  String get setStatsYesterday => 'Wczoraj';

  @override
  String get setStatsLast7Days => '7 dni';

  @override
  String get setStatsLast30Days => '30 dni';

  @override
  String get setStatsLastMonth => 'Zeszły miesiąc';

  @override
  String get setStatsLastYear => 'Zeszły rok';

  @override
  String get setStatsDatePickerHelp =>
      'Wybierz dowolne dni / tygodnie / miesiące';

  @override
  String get setStatsCustomRangeBtn => 'Własny zakres dat';

  @override
  String get setStatsDurZeroMin => '0 min';

  @override
  String setStatsDurMin(String mins) {
    return '$mins min';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours godz.';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours godz. $mins min';
  }

  @override
  String get setStatsAdvFilterTooltip => 'Zaawansowany filtr dat';

  @override
  String get setStatsPeriodHint =>
      'Według ostatniego obejrzenia · dotknij daty, aby filtrować';

  @override
  String get setStatsHeroAllLabel => 'Łączny czas oglądania';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Czas w: $period';
  }

  @override
  String get setStatsMetricPlays => 'Odtworzenia';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Ukończenie';

  @override
  String get setStatsMetricFavRatio => 'Ulubione';

  @override
  String get setStatsRankTitle => 'Ranking filmów (dotknij, aby odtworzyć)';

  @override
  String get setStatsRankRewatched => 'Najczęstsze';

  @override
  String get setStatsRankLongest => 'Najdłuższe';

  @override
  String get setStatsRankRecent => 'Ostatnie';

  @override
  String get setStatsRankEmptyAll => 'Brak historii — obejrzyj kilka filmów';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'Brak odtworzeń w: $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'Ranking oglądania';

  @override
  String get setStatsLibraryTitle => 'Struktura i rozmiar biblioteki';

  @override
  String get setStatsNetworkLibLabel => 'Sieć (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count filmów · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Ulubione kategorie';

  @override
  String get setStatsCatRankSub =>
      'Na podstawie odtworzeń, ukończenia i ulubionych';

  @override
  String get setStatsCatRankEmpty => 'Za mało danych o oglądaniu i kategoriach';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% dopas.';
  }

  @override
  String get setStatsTagRankTitle => 'Top 8 tagów';

  @override
  String get setStatsTagRankEmpty => 'Brak danych o tagach';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Bez grupy';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return 'Odtw.: $plays · Czas: $watch · Ukoń.: $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'Nie zapisano PIN — sprawdź uprawnienia pamięci';

  @override
  String get setPinSavedSnack => 'PIN zaszyfrowany, blokada włączona';

  @override
  String get setLlmTestingStatus => 'Sprawdzanie połączenia z API…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'Masz najnowszą wersję ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback => 'Błąd sieci, spróbuj później';

  @override
  String get setLangSectionTop20 => 'Popularne języki (top 20)';

  @override
  String get setLangSectionExtended => 'Więcej języków';

  @override
  String get setGestureShortClassic => 'Klasyczny';

  @override
  String get setGestureShortDouyin => 'Krótkie';

  @override
  String get setStartupTabTitle => 'Ekran startowy';

  @override
  String setStartupTabSub(String tab) {
    return 'Po uruchomieniu otwórz: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Wszystkie filmy (lokalne + sieć)';

  @override
  String get setFeedSourceCustomEmpty => 'Własny wybór (puste)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Własny ($sources źr. · $folders fold.)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Własny (źródeł: $sources)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Własny: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Własny: $names i jeszcze $count';
  }

  @override
  String get setAiHelpTitle => 'Protokoły i modele';

  @override
  String get setAiHelpS1Title => '1. Protokół API';

  @override
  String get setAiHelpS1Body =>
      'Zgodny z OpenAI Chat Completions:\n• Test: GET <Base URL>/models\n• Tagi/szukanie/polecenia: POST <Base URL>/chat/completions\n• Autoryzacja: Authorization: Bearer <API Key> (lokalnie może być puste)';

  @override
  String get setAiHelpS2Title => '2. Wymagania modelu';

  @override
  String get setAiHelpS2Body =>
      'Rozpoznawanie kadrów wysyła image_url (data:image/jpeg;base64,...), więc potrzebny jest model multimodalny (Vision). Modele tekstowe służą tylko do wyszukiwania i poleceń.';

  @override
  String get setAiHelpS3Title => '3. Przykłady Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (lokalnie/LAN): http://192.168.1.100:11434/v1\n  Modele: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (zgodny z Gemini):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Inne usługi (vLLM, OpenAI, OpenRouter, SiliconFlow, Qwen): wpisz Base URL zakończony /v1, API Key i nazwę modelu Vision.';

  @override
  String get setAiHelpS4Title => '4. Prywatność';

  @override
  String get setAiHelpS4Body =>
      'Klatki i metadane są wysyłane do API tylko po ręcznym uruchomieniu funkcji AI. Przy adresie lokalnym dane nie opuszczają sieci.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'Motyw «$name»';
  }

  @override
  String get setThemeLockedProDesc =>
      'W wersji darmowej dostępne są 3 motywy (iOS Ciemny / iOS Jasny / Zorza). Pozostałe 7 wymaga Pro.';

  @override
  String get setSectionAdvanced => 'Zaawansowane';

  @override
  String get setAutoPlayEnterFeedTitle => 'Autoodtwarzanie w kanale';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Wyłączone = pauza po wejściu do kanału (bez niespodziewanego dźwięku)';

  @override
  String get setFeedSourceTitle => 'Źródła kanału';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Pion: $portrait · Pełny: $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Immersja · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Ukryj $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Wznow. ≥$min min';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Wznow. zawsze';

  @override
  String get setPlaybackResumeOffShort => 'Wznow. wył.';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'Zajęte $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Źródła sieciowe i skrypty';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'Nagłówki M3U/JSON, odświeżanie co $hours godz.';
  }

  @override
  String get setSectionStats => 'Statystyki i gusta';

  @override
  String get setStatsEntryTitle => 'Raport oglądania';

  @override
  String get setStatsEntrySub =>
      'Czas oglądania, ukończenie, ulubione kategorie i tagi';

  @override
  String get setStatsProFeatureName => 'Raport oglądania i preferencji';

  @override
  String get setStatsProDesc =>
      'Szczegółowe statystyki czasu, rankingi i analiza biblioteki są dostępne w Pro.';

  @override
  String get setAiHelpEntrySub =>
      'Protokół OpenAI, wymagania Vision i przykłady Base URL';

  @override
  String get setAiModelLabel => 'Model';

  @override
  String get setAiApiKeyLabel => 'API Key (opc.)';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key (opc. · priorytet plakatów)';

  @override
  String get setAiTmdbKeyHint => 'Puste — najpierw lokalny .nfo, potem AI';

  @override
  String get setAiStrategyTitle => 'Strategia tagowania AI';

  @override
  String get setAiCategoryMgrTitle => 'Kategorie i tagi';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return 'Kategorii: $cats · tagów AI: $tags';
  }

  @override
  String get setSectionCommunityPro => 'Społeczność i Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · aktywne';

  @override
  String get setProActivateTileTitle => 'Aktywuj AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (nr $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Wpisz klucz offline (AIX-...), aby odblokować funkcje';

  @override
  String get setQqGroupTitle => 'Oficjalna grupa QQ AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'Grupa: $group (uwagi i klucze Pro)';
  }

  @override
  String get setVersionLoading => 'Odczyt wersji…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (debug)';

  @override
  String get setLicenseFree => 'Darmowa';

  @override
  String get setAppVersionTitle => 'Wersja aplikacji';

  @override
  String get setVersionCopiedSnack => 'Skopiowano informacje o wersji';

  @override
  String get setCheckUpdateTitle => 'Sprawdź aktualizacje';

  @override
  String get setCheckUpdateChecking => 'Sprawdzanie najnowszej wersji…';

  @override
  String get setCheckUpdateIdle =>
      'Sprawdzanie w tle jest ciche; błędy tylko ręcznie';

  @override
  String get setPinDialogTitle => 'Ustaw kod PIN';

  @override
  String get setPinDialogLabel => 'Wpisz PIN (4–6 cyfr)';

  @override
  String get setPinDialogMinErr => 'Wpisz PIN (co najmniej 4 cyfry)';

  @override
  String get libSizeFilterLabel => 'Rozmiar';

  @override
  String get libSizeUnlimited => 'Dowolny';

  @override
  String get libSizeFilterTitle => 'Filtr rozmiaru';

  @override
  String get libSizeRangeInvalid => 'Nieprawidłowy zakres';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return 'Pasuje $matched / $total';
  }

  @override
  String get libSizeQuickRanges => 'Szybkie zakresy';

  @override
  String get libSizeDragToAdjust => 'Przeciągnij, aby dopasować';

  @override
  String get libSizeNoLimit => 'Bez limitu';

  @override
  String get libSizeExactInputHint => 'Dokładnie (puste = bez limitu)';

  @override
  String get libSizeMin => 'Min.';

  @override
  String get libSizeMax => 'Maks.';

  @override
  String get libSizeMinGreaterThanMax =>
      'Minimum nie może być większe niż maksimum';

  @override
  String get libSizeIncludeUnknown => 'Uwzględniaj pliki o nieznanym rozmiarze';

  @override
  String get libSizeIncludeUnknownSub =>
      'Zachowuj wpisy o rozmiarze 0 przy aktywnym filtrze';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Zastosuj ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Zastosuj (dowolny)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | odtw.: $count';
  }

  @override
  String libColdExportCopied(String count) {
    return 'Skopiowano ścieżki dla H.265: $count';
  }

  @override
  String get libColdConfirmMoveTitle => 'Przenieść do kosza?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return 'Zaznaczono filmów: $count ($size).\nMożesz je przywrócić z kosza. Kontynuować?';
  }

  @override
  String get libColdConfirmMoveBtn => 'Do kosza';

  @override
  String get libColdConfirmEmptyTitle => 'Opróżnić kosz?';

  @override
  String get libColdConfirmEmptyBody =>
      'Wszystkie filmy w koszu zostaną usunięte trwale! Kontynuować?';

  @override
  String get libColdEmptyConfirmBtn => 'Usuń trwale';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return 'Zaznaczono $selected / $total ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Brak dużych nieoglądanych filmów — dysk w świetnej kondycji!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · odtw.: $count · $path';
  }

  @override
  String get libDupNoneFound => 'Nie znaleziono duplikatów';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return 'Dokładne: $exact grup (zysk $reclaim) · podobne: $suspected';
  }

  @override
  String get libDupSelectExtras => 'Zaznacz zbędne kopie';

  @override
  String get libDupEmptyState => 'Świetnie, nie wykryto duplikatów!';

  @override
  String get libDupExactBadge => 'Duplikat';

  @override
  String get libDupSuspectedBadge => 'Podobny film';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count szt.';
  }

  @override
  String get libDupRecommendedKeep => 'Zachowaj';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · odtw.: $count · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Czyszczenie dysku';

  @override
  String get libColdEmptyTrashBtn => 'Opróżnij kosz';

  @override
  String libCleanupTabCold(String count) {
    return 'Duże rzadkie ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Duplikaty ($count)';
  }

  @override
  String get libColdExportBtn => 'Eksport listy';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'Do kosza ($count)';
  }

  @override
  String get libFolderGoUp => 'W górę';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return 'Filmów: $videos · podfolderów: $subs · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return 'Filmów: $videos · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Tylko tutaj';

  @override
  String get libFolderActions => 'Opcje folderu';

  @override
  String get libFolderOpen => 'Otwórz folder';

  @override
  String get libFolderPlayAll => 'Odtwórz wszystkie filmy';

  @override
  String get libFolderUnhideMenu => 'Pokaż ponownie (w galerii)';

  @override
  String get libFolderHideMenu => 'Ukryj (tylko w AIxPlayer)';

  @override
  String get libAiSearchEx1 => 'Ostatnio oglądane ulubione';

  @override
  String get libAiSearchEx2 => 'Sci-fi lub akcja powyżej 10 min';

  @override
  String get libAiSearchEx3 => 'Lekka komedia z NAS';

  @override
  String get libAiSearchEx4 => 'Wysoka jakość z tagiem morze lub podróż';

  @override
  String libAiSearchFailed(String error) {
    return 'Błąd wyszukiwania AI: $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'Wszystkie filmy w tym zakresie są zindeksowane';

  @override
  String libAiSearchBackfillDone(String count) {
    return 'Zindeksowano filmów: $count';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Indeksowanie przerwane: $error';
  }

  @override
  String get libAiSearchTitle => 'Wyszukiwanie AI';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Odtwórz ($count)';
  }

  @override
  String get libAiSearchHint => 'Opisz film własnymi słowami…';

  @override
  String get libAiSearchSubmit => 'Szukaj';

  @override
  String get libAiSearchScopeAll => 'Cała biblioteka';

  @override
  String get libAiSearchScopeLocal => 'Lokalne';

  @override
  String get libAiSearchScopeNetwork => 'Sieć (NAS)';

  @override
  String get libAiSearchTryLabel => 'Przykłady:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'Semantyka AI · znaleziono $count';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Analiza offline · znaleziono $count';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Ciche indeksowanie ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return 'Bez opisu/tagów: $count filmów';
  }

  @override
  String get libAiSearchBackfillBtn => 'Indeks 10 szt.';

  @override
  String get libAiSearchEmpty =>
      'Brak wyników — zmień opis lub uzupełnij indeks';

  @override
  String get libBadgeLocal => 'Lokalne';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Zapisano w $dest (na stałe)';
  }

  @override
  String get libCachePromoteFailed =>
      'Błąd przenoszenia — plik bufora niedostępny';

  @override
  String get libCacheTasksTitle => 'Pobrania i pamięć';

  @override
  String get libCacheClearFinished => 'Usuń ukończone';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Pobrania ($total) · $active akt.';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Pobrania ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Bufor ($total) · $active akt.';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Bufor ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Wszystkie ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Aktywne ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Ukończone ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Brak stałych pobrań\nPliki w Movies/AIxPlayer nie są usuwane automatycznie';

  @override
  String get libCacheEmptyDownloadsActive => 'Brak aktywnych pobrań';

  @override
  String get libCacheEmptyDownloadsCompleted => 'Brak ukończonych pobrań';

  @override
  String get libCacheEmptyCachesAll =>
      'Brak bufora tymczasowego\nOglądanie z sieci lub «Zapisz lokalnie» pokaże postęp';

  @override
  String get libCacheEmptyCachesActive => 'Brak aktywnych zadań bufora';

  @override
  String get libCacheEmptyCachesCompleted => 'Brak ukończonych zadań bufora';

  @override
  String get libCacheStatusQueued => 'W kolejce…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'Pobrano $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Pauza · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Pauza · pobrano $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Gotowe · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Anulowano';

  @override
  String libCacheStatusFailed(String error) {
    return 'Błąd: $error';
  }

  @override
  String get libCacheUnknownError => 'Nieznany błąd';

  @override
  String get libCacheTooltipPause => 'Wstrzymaj';

  @override
  String get libCacheTooltipResume => 'Wznów';

  @override
  String get libCacheTooltipCancel => 'Anuluj';

  @override
  String get libCacheTooltipDeleteTask => 'Usuń zadanie';

  @override
  String get libCacheTooltipPromote => 'Zapisz na stałe';

  @override
  String get libCacheTooltipPlayDownload => 'Odtwórz pobrane';

  @override
  String get libCacheTooltipPlayCache => 'Odtwórz z bufora';

  @override
  String get libTagBatchCreateCatsTitle => 'Utwórz kategorie seryjnie';

  @override
  String get libTagBatchCreateCatsSub => 'Rozdzielaj enterem lub przecinkiem:';

  @override
  String get libTagBatchCreateCatsHint =>
      'Np.: Gatunek, Styl, Osoby\nlub po jednej w linii';

  @override
  String get libTagCreateAction => 'Utwórz';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return 'Dodano kategorii: $count';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Dodaj tagi do «$category»';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Po przecinku, # lub nowej linii (istniejące zostaną przeniesione):';

  @override
  String get libTagBatchAddToCatHint => 'Np.: akcja, sci-fi\nlub #dramat #4K';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return 'Dodano $count tagów do «$category»';
  }

  @override
  String get libTagRenameCatTitle => 'Zmień nazwę kategorii';

  @override
  String get libTagCatNameLabel => 'Nazwa kategorii';

  @override
  String libTagPickColorTitle(String category) {
    return 'Kolor dla «$category»';
  }

  @override
  String get libTagApplyTplTitle => 'Zastosuj szablon';

  @override
  String get libTagAiGenTplBtn => 'Szablon AI';

  @override
  String get libTagTplMergeTitle => 'Scal z obecnymi (zalec.)';

  @override
  String get libTagTplMergeOnSub => 'Zachowaj obecne i dodaj nowe z szablonu';

  @override
  String get libTagTplMergeOffSub =>
      'Zastąp obecne kategorie wybranym szablonem';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Zastosowano szablon «$title»';
  }

  @override
  String get libTagTplApplyBtn => 'Zastosuj';

  @override
  String get libTagAiGenTplProName => 'Szablon kategorii AI';

  @override
  String get libTagAiGenTplProDesc =>
      'Tworzenie szablonu na podstawie biblioteki jest dostępne w Pro. Wbudowane szablony są darmowe.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return 'AI dodało kategorii: $count';
  }

  @override
  String get libTagNeedAtLeastOneCat =>
      'Najpierw utwórz co najmniej jedną kategorię';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Przenieś $count tagów do';
  }

  @override
  String libTagCatExistingCount(String count) {
    return 'Tagów: $count';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return 'Przeniesiono tagów: $count';
  }

  @override
  String get libTagNeedTwoToMerge => 'Wybierz co najmniej 2 tagi do scalenia';

  @override
  String libTagMergedSnack(String count, String target) {
    return 'Scalono $count tagów w #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Usunąć wybrane tagi?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Usuniętych zostanie $count tagów z kategorii i filmów (pliki pozostaną). Kontynuować?';
  }

  @override
  String get libTagRemoveBtn => 'Usuń';

  @override
  String libTagBatchDeletedSnack(String count) {
    return 'Usunięto tagów: $count';
  }

  @override
  String get libTagUngrouped => 'Bez grupy';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Kategoria: $category · filmów: $count';
  }

  @override
  String get libTagMoveToOtherCat => 'Do innej kategorii';

  @override
  String get libTagRenameSyncAll => 'Zmień nazwę wszędzie';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Usuń z kategorii (zostaw bez grupy)';

  @override
  String get libTagDeleteFromAllVideos => 'Usuń ze wszystkich filmów';

  @override
  String get libTagRenameTitle => 'Zmień nazwę tagu';

  @override
  String get libTagNewNameLabel => 'Nowa nazwa tagu';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag zmieniono na #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag usunięto z kategorii';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag usunięto ze wszystkich filmów';
  }

  @override
  String get libTagAiPolicyTitle => 'Strategia tagów AI';

  @override
  String get libTagAiBuildTplShort => 'Szablon AI';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Kategorie ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Szablony';

  @override
  String get libTagBatchCreateShort => 'Seryjnie';

  @override
  String libTagCatCardCollapse(String count) {
    return 'Tagów: $count · zwiń';
  }

  @override
  String libTagCatCardExpand(String count) {
    return 'Tagów: $count · rozwiń';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Usunięto kategorię «$category»';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Dodaj tagi seryjnie';

  @override
  String get libTagDeleteCatMenu => 'Usuń kategorię';

  @override
  String get libTagCatEmptyHint => 'Brak tagów — dodaj je przyciskiem poniżej';

  @override
  String get libTagBatchAddShort => 'Dodaj tagi';

  @override
  String get libTagSearchHint => 'Szukaj tagów…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Bez grupy ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Puste ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Zaznacz wszystkie';

  @override
  String get libTagEmptyFilter => 'Brak tagów dla tego filtra';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · filmów: $count';
  }

  @override
  String libTagSelectedCount(String count) {
    return 'Wybrano: $count';
  }

  @override
  String get libTagManagerTitle => 'Kategorie i tagi';

  @override
  String get libTagMultiSelectTooltip => 'Wybór wielokrotny';

  @override
  String libTagPoolTab(String count) {
    return 'Tagi ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Przenieś';

  @override
  String get libTagMergeBtn => 'Scal';

  @override
  String get libTagCleanupBtn => 'Usuń';

  @override
  String libTagParsedCount(String count) {
    return 'Wykryto: $count';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'Scal tagi ($count)';
  }

  @override
  String get libTagMergeDialogSub =>
      'Wybrane tagi zostaną połączone w jeden na wszystkich filmach:';

  @override
  String get libTagMergeTargetLabel => 'Docelowa nazwa tagu';

  @override
  String get libTagMergeConfirmBtn => 'Scal';

  @override
  String get libTagAiTplEmptyErr =>
      'AI nie zwróciło poprawnej struktury — doprecyzuj opis';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Błąd generowania: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'Schemat kategorii AI';

  @override
  String get libTagAiTplDialogSub =>
      'Opisz swoją bibliotekę (możesz zostawić puste — AI przeanalizuje tytuły i tagi):';

  @override
  String get libTagAiTplDialogHint =>
      'Np.: anime, vlogi z biwaku, kino sci-fi…';

  @override
  String get libTagAiTplGenerating => 'Generowanie…';

  @override
  String get libTagAiTplGenAndMerge => 'Utwórz i scal';

  @override
  String get libSrcPasswordSavedKeep => 'Hasło (zapisane, puste = zostaw)';

  @override
  String get libSrcPasswordKeepOrig => 'Hasło (puste = zostaw obecne)';

  @override
  String get libSrcPasswordKeep => 'Hasło (puste = zostaw)';

  @override
  String get libSrcPasswordOptional => 'Hasło (opc.)';

  @override
  String get libSrcNeedHost => 'Podaj host lub adres IP';

  @override
  String get libSrcFetchingShares => 'Pobieranie listy udziałów…';

  @override
  String get libSrcNoSharesFound =>
      'Połączono, brak widocznych udziałów — wpisz ręcznie';

  @override
  String libSrcSharesFound(String count) {
    return 'Znaleziono udziałów: $count';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host (udziałów: $count)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Wybrano udział: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return 'Wybrano udziałów ($count): $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Błąd pobierania udziałów: $error';
  }

  @override
  String get libSrcFetchingExports => 'Pobieranie eksportów NFS…';

  @override
  String get libSrcNoExportsFound =>
      'Połączono, brak eksportów — wpisz ścieżkę (np. /volume1/video)';

  @override
  String libSrcExportsFound(String count) {
    return 'Znaleziono eksportów: $count';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Eksport NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Wybrano eksport: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Błąd pobierania eksportów: $error';
  }

  @override
  String get libSrcNeedHostAndExport => 'Podaj host i ścieżkę eksportu';

  @override
  String get libSrcNeedExportPath => 'Podaj lub wybierz ścieżkę eksportu';

  @override
  String get libSrcTestingNfs => 'Testowanie NFS…';

  @override
  String get libSrcTestNfsOk => 'Połączono: eksport NFS dostępny';

  @override
  String libSrcTestFailed(String error) {
    return 'Błąd połączenia: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Podaj adres WebDAV';

  @override
  String get libSrcTestingWebDav => 'Testowanie WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'Dysk WebDAV';

  @override
  String get libSrcTestWebDavOk => 'Połączono: katalog WebDAV dostępny';

  @override
  String get libSrcCloudGuideTitle => 'Podłączanie 115 / Quark / Aliyun Drive';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Uruchom OpenList (AList) lub CloudDrive2 na PC, NAS lub routerze i zaloguj się do chmury.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Włącz WebDAV (w OpenList zalecamy «302 Redirect» dla bezpośredniego strumienia).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Wpisz tutaj http://IP:port/dav oraz login/hasło WebDAV, sprawdź połączenie i zapisz.';

  @override
  String get libSrcCloudGuideNote =>
      'Uwaga: oficjalne API 115 jest wstrzymane — WebDAV to najstabilniejsza metoda.';

  @override
  String get libSrcNeedHostAndShare => 'Podaj host i wybierz udział';

  @override
  String get libSrcTestingConn => 'Testowanie połączenia…';

  @override
  String get libSrcTestSmbOk => 'Połączono: udział dostępny';

  @override
  String get libSrcWebDemoDir => 'Folder demo Web';

  @override
  String get libSrcPickLocalDirTitle => 'Wybierz lokalny folder';

  @override
  String get libSrcDefaultLocalFolder => 'Folder lokalny';

  @override
  String get libSrcDefaultLocalDirName => 'Katalog lokalny';

  @override
  String get libSrcDefaultFeedName => 'Subskrypcja sieciowa';

  @override
  String get libSrcNeedNfsExport => 'Podaj lub wybierz eksport NFS';

  @override
  String get libSrcNeedSmbShare => 'Podaj lub wybierz udział';

  @override
  String get libSrcEditLocalTitle => 'Edytuj folder lokalny';

  @override
  String get libSrcEditNetworkTitle => 'Edytuj źródło sieciowe';

  @override
  String get libAddLocalDir => 'Dodaj folder';

  @override
  String get libAddNetworkResource => 'Dodaj sieć';

  @override
  String get libSrcAddTitle => 'Dodaj źródło';

  @override
  String get libSrcLocalFolderSeg => 'Folder lokalny';

  @override
  String get libSrcProtocolLabel => 'Protokół';

  @override
  String get libSrcProtoWebDav => 'WebDAV (w tym chmury)';

  @override
  String get libSrcProtoFeed => 'Subskrypcja M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'Nazwa (opc.)';

  @override
  String get libSrcWebDavUrlLabel => 'Adres WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'Login (opc.)';

  @override
  String get libSrcCloudHintTitle => 'Oglądać 115 / Quark / Aliyun / Baidu?';

  @override
  String get libSrcCloudGuideBtn => 'Instrukcja';

  @override
  String get libSrcCloudHintSub =>
      'Zamontuj przez OpenList / AList / CloudDrive2 jako WebDAV (obsługa 302).';

  @override
  String get libSrcOpenListName => 'Dysk OpenList';

  @override
  String get libSrcCloudDrive2Name => 'Dysk CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'Host / IP *';

  @override
  String get libSrcPortLabel => 'Port';

  @override
  String get libSrcExportPathRequiredLabel => 'Ścieżka eksportu *';

  @override
  String get libSrcNfsExportHelper =>
      'Włącz insecure na NAS; usuwanie wymaga uprawnień rw';

  @override
  String get libSrcBrowseBtn => 'Przeglądaj';

  @override
  String get libSrcSubdirOptionalLabel => 'Podfolder (opc.)';

  @override
  String get libSrcFeedUrlLabel => 'URL subskrypcji';

  @override
  String get libSrcFeedFormatLabel => 'Format';

  @override
  String get libSrcFeedFormatAuto => 'Auto (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'Lista M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON / AppleCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (opc.)';

  @override
  String get libSrcAllLocalVideosChip => 'Wszystkie z urządzenia';

  @override
  String get libSrcLocalLibraryShort => 'Biblioteka lokalna';

  @override
  String get libSrcDirPathLabel => 'Ścieżka folderu';

  @override
  String get libSrcPickBtn => 'Wybierz';

  @override
  String get libSrcSmbUserLabel => 'Login (puste = anonimowo)';

  @override
  String get libSrcShareRequiredLabel => 'Udział *';

  @override
  String get libSrcShareHint => 'movies lub «Przeglądaj»';

  @override
  String get libSrcShareHelper =>
      'Przez «Przeglądaj» możesz wybrać wiele (bez /)';

  @override
  String get libSrcMultiShareRootHelper =>
      'Przy wielu udziałach skanowane są ich katalogi główne';

  @override
  String get libSrcDomainOptionalLabel => 'Domena / grupa (opc.)';

  @override
  String get libSrcTestConnBtn => 'Testuj';

  @override
  String get libSrcSaveAndScanBtn => 'Zapisz i skanuj';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Udziały ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return 'Wybrano $selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'OK ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Biblioteka demo Web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return ' (offline: $count)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return 'Przetworzono przez AI: $count';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Błąd analizy: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return 'Zbuforowano filmów: $count';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Błąd buforowania: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return 'Usunięto kopii z bufora: $count';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return 'Przywrócono filmów: $count';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'Przywrócono z kosza: $count';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return 'Przywrócono $restored, nie udało się: $failed — sprawdź folder';
  }

  @override
  String get libRestoreCancelled => 'Anulowano przywracanie';

  @override
  String libRestoreFailed(String error) {
    return 'Błąd przywracania: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Usunąć trwale?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'Usunąć zaznaczone filmy ($count szt., $size) bezpowrotnie?';
  }

  @override
  String get libPermDeleteBtn => 'Usuń trwale';

  @override
  String libBatchDeletedPermSnack(String count) {
    return 'Usunięto trwale: $count';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return 'W koszu: $count';
  }

  @override
  String get libCleanupCancelled => 'Anulowano czyszczenie';

  @override
  String get libDeleteSourceTitle => 'Usuń źródło';

  @override
  String libDeleteSourceBody(String name) {
    return 'Usunąć «$name» z biblioteki?\nIndeks zniknie, ale oryginalne pliki pozostaną.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'Usunięto źródło «$name»';
  }

  @override
  String get libSourceEditConfig => 'Edytuj';

  @override
  String get libSourceRescan => 'Skanuj ponownie';

  @override
  String get libSourceSpeedTest => 'Test prędkości';

  @override
  String get libScanCancelledNote => ' (zatrzymano, wyniki zachowano)';

  @override
  String get libScanLimitNote => ' (osiągnięto limit, wybierz podfolder)';

  @override
  String libScanSkippedNote(String count) {
    return ', pominięto folderów: $count';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', usunięto wpisów: $count';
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
    return 'Gotowe: w «$name» znaleziono $count$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Gotowe: w «$name» znaleziono $count, usunięto $removed';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Gotowe: w «$name» znaleziono $count';
  }

  @override
  String libScanFailed(String error) {
    return 'Błąd skanowania: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Dostęp do wszystkich plików';

  @override
  String get libAllFilesAccessBody =>
      'Pierwsze ukrycie folderu wymaga jednorazowego zezwolenia na dostęp do wszystkich plików.';

  @override
  String get libAllFilesAccessGrantBtn => 'Otwórz ustawienia';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'Brak dostępu do plików — anulowano ukrywanie';

  @override
  String get libMigrateLegacyTitle => 'Przenieść starsze prywatne filmy?';

  @override
  String get libMigrateLegacyBody =>
      'Po przeniesieniu będą widoczne w bibliotece i kanale pod ochroną blokady aplikacji.';

  @override
  String libMigrateLegacyDone(String count) {
    return 'Przeniesiono filmów: $count';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Błąd migracji: $error';
  }

  @override
  String get libContinueBtn => 'Kontynuuj';

  @override
  String get libLockHideShort => 'Ukryj';

  @override
  String get libIosMoveProDesc =>
      'Przenoszenie filmów ze «Zdjęć» do prywatnego folderu aplikacji.';

  @override
  String get libIosFilesAppName => '«Pliki»';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'Przywrócić $count filmów do $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return 'Ukryć $count filmów?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Po przywróceniu filmy będą widoczne w $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Filmy pojawią się w $dest jako nowe elementy.';
  }

  @override
  String libIosLockBody(String size) {
    return 'Zaimportujemy ~$size, potem system poprosi o usunięcie oryginałów (wpłynie na iCloud). Usunięcie AIxPlayer usunie prywatne filmy — zrób kopię.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Przywrócono do $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Przeniesiono do prywatnej sekcji AIxPlayer';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Nie ukończono, odśwież bibliotekę: $error';
  }

  @override
  String get libIosLockFolderTitle => 'Ukryć cały folder?';

  @override
  String get libIosLockFolderBody =>
      'Wszystkie pliki zostaną przeniesione z «Plików» do AIxPlayer i znikną przy odinstalowaniu. Zrób kopię.';

  @override
  String get libToggleFolderVisFailed =>
      'Nie udało się zmienić widoczności folderu';

  @override
  String libFolderHiddenSnack(String name) {
    return 'Folder «$name» ukryty (tylko AIxPlayer)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return 'Folder «$name» znów widoczny w galerii';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Odświeżono: nowych filmów $count';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Biblioteka jest aktualna (łącznie $count)';
  }

  @override
  String get libNetRefreshFailed =>
      'Nie udało się odświeżyć sieci — sprawdź połączenie';

  @override
  String libNetRefreshFailNote(String count) {
    return ', błędów: $count';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Sieć odświeżona (łącznie $count$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Wykrywanie duplikatów i czyszczenie';

  @override
  String get libCleanupProDesc =>
      'Wykrywanie duplikatów i dużych rzadkich plików wymaga Pro. Zwykłe usuwanie i kosz są darmowe.';

  @override
  String libCleanupFailed(String error) {
    return 'Błąd czyszczenia: $error';
  }

  @override
  String get libIosUnknownLocalSource => 'Nie można ustalić źródła lokalnego';

  @override
  String libIosDeletedCount(String count) {
    return 'Usunięto filmów: $count';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return 'Usunięto $count, nie udało się: $failed (wpisy zachowane)';
  }

  @override
  String get libLocalTrashEmpty => 'Lokalny kosz jest pusty';

  @override
  String get libEmptyLocalTrashTitle => 'Opróżnić lokalny kosz?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Usunięte zostaną wszystkie filmy w koszu ($count szt., $size). Pliki w aplikacji są nieodwracalne. Anulowanie okna systemu przerwie operację.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Usunięte zostaną wszystkie filmy w koszu ($count szt., $size). Pliki w aplikacji są nieodwracalne.';
  }

  @override
  String get libConfirmEmptyBtn => 'Opróżnij';

  @override
  String get libEmptyTrashCancelled => 'Anulowano opróżnianie, filmy zachowane';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Błąd opróżniania: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return 'Opróżniono .swipe_trash ($count)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Przywrócono: $title';
  }

  @override
  String get libAiSearchProName => 'Wyszukiwanie semantyczne AI';

  @override
  String get libAiSearchProDesc =>
      'Wyszukiwanie AI w całej bibliotece jest dostępne w Pro. Zwykłe szukanie i tagi są darmowe.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Widok: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Wybierz układ biblioteki';

  @override
  String get libSortNewestShort => 'Najnowsze';

  @override
  String get libSortOldestShort => 'Najstarsze';

  @override
  String get libSortNameAscShort => 'Nazwa A–Z';

  @override
  String get libSortNameDescShort => 'Nazwa Z–A';

  @override
  String get libSortSizeDescShort => 'Największe';

  @override
  String get libSortSizeAscShort => 'Najmniejsze';

  @override
  String get libSortDurationDescShort => 'Najdłuższe';

  @override
  String get libSortDurationAscShort => 'Najkrótsze';

  @override
  String get libSortLastPlayed => 'Ostatnie';

  @override
  String get libSortPlayCountDescShort => 'Najczęstsze';

  @override
  String get libSortPlayCountAscShort => 'Najrzadsze';

  @override
  String get libSortColdLargeShort => 'Duże rzadkie';

  @override
  String get libEmptyTrashIos => 'Kosz jest pusty';

  @override
  String get libEmptyTrashSwipe => 'Kosz (.swipe_trash) jest pusty';

  @override
  String get libEmptyUnwatched => 'Brak nieobejrzanych filmów';

  @override
  String get libEmptyDisliked => 'Brak nieinteresujących filmów';

  @override
  String get libEmptyCached => 'Brak zbuforowanych filmów sieciowych';

  @override
  String libEmptySizeFilter(String range) {
    return 'Brak filmów w zakresie ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Brak filmów dla wybranych tagów';

  @override
  String get libEmptyNetwork =>
      'Brak filmów sieciowych — dodaj SMB / NFS / WebDAV';

  @override
  String get libEmptyLocal =>
      'Brak filmów lokalnych — przeskanuj lub dodaj folder';

  @override
  String get libTagFilterSheetTitle => 'Filtr kategorii i tagów';

  @override
  String get libManageCatsBtn => 'Kategorie';

  @override
  String get libSearchCatOrTagHint => 'Szukaj kategorii lub tagu…';

  @override
  String get libCatGroupSelected => 'Wybrano grupę';

  @override
  String get libFilterWholeCat => 'Cała grupa';

  @override
  String get libCatTagFilterChip => 'Tagi';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Tagi ($count)';
  }

  @override
  String get libSortNewestOpt => 'Od najnowszych';

  @override
  String get libSortOldestOpt => 'Od najstarszych';

  @override
  String get libSortSizeDescOpt => 'Rozmiar malejąco';

  @override
  String get libSortSizeAscOpt => 'Rozmiar rosnąco';

  @override
  String get libSortNameAscOpt => 'Nazwa A–Z';

  @override
  String get libSortNameDescOpt => 'Nazwa Z–A';

  @override
  String get libSortDurationDescOpt => 'Czas trwania malejąco';

  @override
  String get libSortDurationAscOpt => 'Czas trwania rosnąco';

  @override
  String get libSortPlayCountDescOpt => 'Najczęściej oglądane';

  @override
  String get libSortPlayCountAscOpt => 'Najrzadziej oglądane';

  @override
  String get libSortColdLargeOpt => 'Najpierw duże rzadkie';

  @override
  String get libCloseSortMenu => 'Zamknij sortowanie';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first (offline: $count)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nWyświetlane są zapisane wpisy; bufor można odtwarzać.';
  }

  @override
  String get libCheckingSourcesBtn => 'Sprawdzanie…';

  @override
  String get libSortModeTooltip => 'Sortowanie';

  @override
  String get libClearFiltersBtn => 'Wyczyść filtry';

  @override
  String get libRestoreToPhotosBtn => 'Do «Zdjęć»';

  @override
  String get libRestoreBtn => 'Przywróć';

  @override
  String get libBatchClearCacheBtn => 'Usuń bufor';

  @override
  String get libBatchCacheSelectedBtn => 'Buforuj';

  @override
  String get libBatchAiEnrichBtn => 'Tagi AI';

  @override
  String get libIosMovingBanner =>
      'Przenoszenie i weryfikacja — nie zamykaj aplikacji';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (dotknij: zmień · przytrzymaj: wybierz)';
  }

  @override
  String get libSearchVideosHint => 'Szukaj filmów…';

  @override
  String get libClearSearchTooltip => 'Wyczyść wyszukiwanie';

  @override
  String get libMoreActionsTooltip => 'Więcej';

  @override
  String libScanAllLocalDone(String count) {
    return 'Skanowanie ukończone: znaleziono $count';
  }

  @override
  String get libMigrateLegacyMenu => 'Przenieś starsze prywatne';

  @override
  String get libScanAllLocalMenu => 'Skanuj całe urządzenie';

  @override
  String get libCacheTasksMenu => 'Pobrania i bufor';

  @override
  String get libManageSourceTooltip => 'Źródła';

  @override
  String get libFilterUnwatched => 'Nieobejrzane';

  @override
  String get libFilterCached => 'W buforze';

  @override
  String get libEmptyLocalTrashTooltip => 'Opróżnij lokalny kosz';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'WebDAV: folderów $dirs · filmów $videos · wątków $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return '$protocol: folderów $dirs · filmów $videos$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · pominięto $count';
  }

  @override
  String get libStopBtn => 'Stop';

  @override
  String get libAddNetworkSourceBtn => 'Dodaj sieć';

  @override
  String get libCurrentFolderEmpty => 'Brak filmów w tym folderze';

  @override
  String get libBackToRootBtn => 'Do głównego';

  @override
  String get libFolderLockProName => 'Ukrywanie folderów';

  @override
  String get libFolderLockProDesc =>
      'Ukryte foldery są widoczne tylko w AIxPlayer, nie w galerii. Funkcja Pro.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Test prędkości · $name';
  }

  @override
  String get libSpeedTestRunning => 'Pomiar opóźnienia i prędkości odczytu…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Opóźnienie: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Prędkość: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Próbka: $mb MB / $sec s';
  }

  @override
  String get libSpeedTestNoVideos => 'Brak filmów do testu przepustowości';

  @override
  String get libSpeedTestNoSample => 'Nie udało się zmierzyć prędkości';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Ocena: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Błąd testu';

  @override
  String get libSpeedTestRetestBtn => 'Powtórz';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return 'Odtw.: $count';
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
