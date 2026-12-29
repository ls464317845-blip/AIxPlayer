// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppStringsUk extends AppStrings {
  AppStringsUk([String locale = 'uk']) : super(locale);

  @override
  String get tabFeed => 'Стрічка';

  @override
  String get tabLibrary => 'Медіатека';

  @override
  String get tabLocalLibrary => 'Локально';

  @override
  String get tabNetworkLibrary => 'Мережа';

  @override
  String get tabBrowser => 'Браузер';

  @override
  String get tabSettings => 'Параметри';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get sectionAppearanceLanguage => 'Оформлення та мова';

  @override
  String get themeTitle => 'Тема інтерфейсу';

  @override
  String get languageTitle => 'Мова додатка';

  @override
  String get followSystem => 'Системна (за замовч.)';

  @override
  String get followSystemShort => 'Системна';

  @override
  String get followSystemSubtitle =>
      'Автовибір мови пристрою; пріоритет для топ-20 мов';

  @override
  String get searchLanguageHint => 'Пошук країни чи мови…';

  @override
  String get languagePickerTitle => 'Вибір мови (топ-20 вичитано)';

  @override
  String get themeIosDark => 'iOS Темна';

  @override
  String get themeIosLight => 'iOS Світла';

  @override
  String get themeObsidian => 'Кінообсидіан';

  @override
  String get themeAurora => 'Сяйво';

  @override
  String get themeSakura => 'Сакура';

  @override
  String get themeCatppuccin => 'Catppuccin Мокко';

  @override
  String get themeTokyoNight => 'Нічний Токіо';

  @override
  String get themeNordFrost => 'Північний іній';

  @override
  String get themeRosePineDawn => 'Світанок Rosé Pine';

  @override
  String get themeEverforest => 'Вічнозелений ліс';

  @override
  String get sectionPlaybackStorage => 'Видалення і кеш';

  @override
  String get deleteMoveToTrashTitle => 'У .swipe_trash (безпечно)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Можна відновити або очистити в кошику';

  @override
  String get deletePermanentTitle => 'Видаляти назавжди з підтвердженням';

  @override
  String get deletePermanentSubtitle =>
      'Фізичне видалення з пристрою або NAS без повернення';

  @override
  String get thumbnailCacheTitle => 'Кеш обкладинок';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return '.nomedia · ліміт $cap · зайнято $size MB';
  }

  @override
  String get clearCacheButton => 'Очистити';

  @override
  String get cacheClearedSnack => 'Кеш обкладинок очищено';

  @override
  String get sectionPrivacy => 'Приватність і захист';

  @override
  String get privacyCurtainTitle => 'Розмивати й ставити на паузу у фоні';

  @override
  String get privacyCurtainSubtitle => 'Приховувати екран при виході з додатка';

  @override
  String get secureScreenTitle => 'Захист від скриншотів і прев’ю';

  @override
  String get secureScreenSubtitle =>
      'Приховувати кадр у списку недавніх програм Android';

  @override
  String get appLockTitle => 'Блокування додатка (PIN)';

  @override
  String get appLockSubtitle => 'Запитувати код під час запуску й повернення';

  @override
  String get biometricTitle => 'Вхід за відбитком / обличчям';

  @override
  String get sectionAiEngine => 'ШІ-розпізнавання та моделі';

  @override
  String get aiSubtitle =>
      'Мультимодальні моделі з підтримкою зображень (локально або API) для описів, тегів і розумного пошуку.';

  @override
  String get saveAndTestConnection => 'Зберегти й перевірити';

  @override
  String get testingConnection => 'Перевірка…';

  @override
  String get favorite => 'В обране';

  @override
  String get favorited => 'В обраному';

  @override
  String get notInterested => 'Не цікаво';

  @override
  String get undoNotInterested => 'Повернути інтерес';

  @override
  String get markedNotInterestedSnack => 'Позначено як нецікаве';

  @override
  String get undoAction => 'Скасувати';

  @override
  String get manageTags => 'Теги';

  @override
  String get tagInputHint => 'Введіть теги через кому…';

  @override
  String get addTagButton => 'Додати';

  @override
  String get saveButton => 'Зберегти';

  @override
  String get existingTagsTitle => 'Наявні теги';

  @override
  String get enterFullscreen => 'На весь екран';

  @override
  String get exitFullscreen => 'Вийти з повного екрана';

  @override
  String get exitClearScreen => 'Вийти з чистого екрана';

  @override
  String get audioOnlyHeader => 'Аудіорежим · грає у фоні';

  @override
  String get switchToVideo => 'До відео';

  @override
  String get emptyFeedTitle => 'Поки немає відео для стрічки';

  @override
  String get emptyFeedSubtitle =>
      'Додайте локальну теку або NAS (SMB) у «Медіатеці», щоб переглядати стрічку.';

  @override
  String get scanLocalNow => 'Завантажити відео з пристрою';

  @override
  String get goToLibrary => 'До медіатеки';

  @override
  String get viewsUnit => 'перегл.';

  @override
  String get libraryTitle => 'Медіатека';

  @override
  String get localLibraryTitle => 'Локально';

  @override
  String get networkLibraryTitle => 'Мережа';

  @override
  String get allSources => 'Усі джерела';

  @override
  String get filterAll => 'Усі';

  @override
  String get filterFavorites => 'Обране';

  @override
  String get filterDisliked => 'Не цікаво';

  @override
  String get filterTrash => 'Кошик';

  @override
  String get searchLibraryHint => 'Пошук за назвою чи тегами…';

  @override
  String get tagMatchAny => 'Будь-який';

  @override
  String get tagMatchAll => 'Усі теги';

  @override
  String get clearTagFilter => 'Скинути теги';

  @override
  String get batchSelect => 'Вибрати';

  @override
  String get exitBatchSelect => 'Готово';

  @override
  String get selectAll => 'Вибрати всі';

  @override
  String get deselectAll => 'Зняти вибір';

  @override
  String get restoreInterested => 'Повернути';

  @override
  String get deleteSelected => 'Видалити вибрані';

  @override
  String get autoPlayNext => 'Автовідтворення';

  @override
  String get autoPlayNextHint =>
      'Переходити до наступного відео після завершення';

  @override
  String get cleanupToTrash => 'У кошик / очистити';

  @override
  String get tagFilterLabel => 'Теги';

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonConfirm => 'Підтвердити';

  @override
  String get commonSave => 'Зберегти';

  @override
  String get commonCopy => 'Копіювати';

  @override
  String get commonClose => 'Закрити';

  @override
  String get commonDelete => 'Видалити';

  @override
  String get commonEdit => 'Змінити';

  @override
  String get commonAdd => 'Додати';

  @override
  String get commonRetry => 'Повторити';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonReset => 'Скинути';

  @override
  String get commonClear => 'Очистити';

  @override
  String get commonBack => 'Назад';

  @override
  String get commonGotIt => 'Зрозуміло';

  @override
  String get commonUnknown => 'Невідомо';

  @override
  String get commonEnabled => 'Увімк.';

  @override
  String get commonDisabled => 'Вимк.';

  @override
  String get commonLoading => 'Завантаження…';

  @override
  String get commonRefresh => 'Оновити';

  @override
  String get commonSearch => 'Пошук';

  @override
  String get commonMore => 'Ще';

  @override
  String get commonOk => 'ОК';

  @override
  String get commonYes => 'Так';

  @override
  String get commonNo => 'Ні';

  @override
  String get commonNever => 'Ніколи';

  @override
  String commonSeconds(String count) {
    return '$count с';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'Вічний доступ AIxPlayer Pro';

  @override
  String get proHeroSubtitle =>
      'Разова купівля · офлайн на всіх пристроях · майбутні функції включено';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Активно: $tier (№ $id)';
  }

  @override
  String get proPromoBanner =>
      'Промо-ціна ¥4.9 (замість ¥24.9) на 3 місяці, ліцензія назавжди.';

  @override
  String get proBenefitsTitle => 'Переваги Pro';

  @override
  String get proBenefitVaultTitle => 'Приховування приватних тек';

  @override
  String get proBenefitVaultSub =>
      'Записує .nomedia: теки видно лише в AIxPlayer, не в галереї';

  @override
  String get proBenefitAiTitle => 'Набір ШІ-організації та пошуку';

  @override
  String get proBenefitAiSub =>
      'Автотеги за кадрами, семантичний пошук, розумна стрічка та ШІ-шаблони';

  @override
  String get proBenefitThemesTitle => '10 тем і персоналізація';

  @override
  String get proBenefitThemesSub =>
      'Catppuccin, Tokyo Night, Nord, Rosé Pine та власні значки обраного';

  @override
  String get proBenefitDownloadsTitle => 'Безлімітне завантаження потоків';

  @override
  String get proBenefitDownloadsSub =>
      'Без ліміту 3 завантаження на день, багатопоточність і докачування';

  @override
  String get proBenefitStatsTitle => 'Звіти та очищення диска';

  @override
  String get proBenefitStatsSub =>
      'Пошук дублікатів, великих рідкісних файлів і статистика';

  @override
  String get proBenefitPriorityTitle => 'Пріоритет ідей і ранній доступ';

  @override
  String get proBenefitPrioritySub =>
      'Швидкий розгляд побажань і доступ до бета-функцій';

  @override
  String get proPromoSectionTitle => 'Разова купівля за акцією';

  @override
  String get proPromoSectionSub =>
      'Акція триває 3 місяці; придбана ліцензія діє безстроково';

  @override
  String get proPromoTag => 'Акція';

  @override
  String get proPromoPermanentNote =>
      'Назавжди · після акції звичайна ціна ¥24.9';

  @override
  String get proPromoOriginalPrice => 'Звичайно ¥24.9';

  @override
  String get proHowToBuyTitle => 'Як отримати ключ';

  @override
  String get proHowToBuyStepsZh =>
      '1. Скопіюйте номер офіційної групи QQ нижче та подайте заявку\n2. Зв’яжіться з адміністратором, щоб отримати ключ (AIX-...)\n3. Вставте ключ у додатку для офлайн-активації Pro';

  @override
  String proOfficialQqGroup(String group) {
    return 'Офіційна група QQ: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'Номер групи QQ скопійовано: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'Номер групи QQ $group скопійовано — знайдіть групу в QQ';
  }

  @override
  String get proCopyQqBuyBtn => 'Скопіювати QQ-групу для купівлі';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Скопіюйте або відкрийте офіційний репозиторій GitHub нижче\n2. Створіть Issue, щоб зв’язатися з автором і отримати ключ Pro (AIX-...)\n3. Вставте ключ у додатку для офлайн-активації всіх функцій Pro';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'Посилання GitHub скопійовано: $url';
  }

  @override
  String get proCopyGithubBtn => 'Скопіювати GitHub для зв’язку з автором';

  @override
  String get proEnterExistingKeyBtn => 'У мене є ключ — активувати';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '«$feature» — функція Pro. Базове відтворення, ручні теги, локальні NFO, базові теми та 3 завантаження на день залишаються безкоштовними.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Акція на вічну ліцензію:\n· ¥4.9 (замість ¥24.9)\n· Діє 3 місяці, далі звичайна ціна';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Для отримання ключа:\nГрупа QQ: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Зв’яжіться на GitHub для отримання ключа:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Ввести ключ';

  @override
  String get proBuyCodeBtn => 'Купити ключ';

  @override
  String get proActivateDialogTitle => 'Активація AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'Вставте офлайн-ключ формату AIX-..., щоб розблокувати всі функції Pro без інтернету.';

  @override
  String get proActivateEmptyErr =>
      'Введіть ключ активації (починається з AIX-)';

  @override
  String get proActivateInvalidErr =>
      'Ключ недійсний, прострочений або має хибний формат';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'Активовано: $tier (№ $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Немає ключа? Акція: ¥4.9 назавжди (замість ¥24.9, ще 3 місяці). Приєднайтеся до групи QQ $group, щоб отримати ключ.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Немає ключа? Зв’яжіться з автором на GitHub ($url), щоб запросити вічний ключ Pro.';
  }

  @override
  String get proActivateBuyRowBtn => 'Купити ключ · переваги та ціни Pro';

  @override
  String get proClearLicenseBtn => 'Скинути ліцензію';

  @override
  String get proActivateNowBtn => 'Активувати';

  @override
  String get proTierFounder50 => 'Засновник';

  @override
  String get proTierEarly100 => 'Рання пташка';

  @override
  String get proTierEarly300 => 'Ранній доступ Pro';

  @override
  String get proTierEarly500 => 'Першопрохідець Pro';

  @override
  String get proTierDefault => 'Pro назавжди';

  @override
  String get speedQualityLatencyOnly => 'Перевірено лише затримку';

  @override
  String get speedQualityUltra => 'Ультра (4K без буферизації)';

  @override
  String get speedQualitySmooth => 'Плавно (1080p / 4K)';

  @override
  String get speedQualityGood => 'Добре (1080p)';

  @override
  String get speedQualitySlow => 'Повільно (можливі затримки)';

  @override
  String get cacheStrategyInstant => 'Одразу';

  @override
  String get cacheStrategyBalanced => 'Баланс';

  @override
  String get cacheStrategyDeepWatch => 'Після перегляду (за замовч.)';

  @override
  String get cacheStrategyDisabled => 'Без кешу';

  @override
  String get cacheStrategyInstantDesc =>
      'Кешувати повністю з початку — зручно на швидкому Wi-Fi';

  @override
  String get cacheStrategyBalancedDesc =>
      'Кешувати після ≥ 5 с або ≥ 30% перегляду';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Кешувати після ≥ 15 с або ≥ 60% — економить місце';

  @override
  String get cacheStrategyDisabledDesc =>
      'Лише потік, без збереження у тимчасовий кеш';

  @override
  String get cacheRetention1Day => '1 день';

  @override
  String get cacheRetention3Days => '3 дні';

  @override
  String get cacheRetention7Days => '7 днів (за замовч.)';

  @override
  String get cacheRetention30Days => '30 днів';

  @override
  String get cacheRetentionForever => 'Назавжди';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (за замовч.)';

  @override
  String get cacheTriggerAuto => 'Автокеш';

  @override
  String get cacheTriggerManual => 'Уручну';

  @override
  String get cachePausedDownload => 'Завантаження на паузі';

  @override
  String get cacheCanceledDownload => 'Завантаження скасовано';

  @override
  String get aiModeStrict => 'Лише наявні';

  @override
  String get aiModePreferExisting => 'Наявні + мінімум нових';

  @override
  String get aiModeFree => 'Вільно';

  @override
  String get aiModeStrictDesc =>
      'Використовувати лише задані теги з обраних категорій; нових не створювати.';

  @override
  String get aiModePreferExistingDesc =>
      'Віддавати перевагу наявним категоріям і тегам, додаючи 1–2 нових за потреби.';

  @override
  String get aiModeFreeDesc =>
      'ШІ вільно створює теги на основі кадрів і назви.';

  @override
  String get portraitAutoClear1s => '1 с';

  @override
  String get portraitAutoClear3s => '3 с (за замовч.)';

  @override
  String get portraitAutoClear5s => '5 с';

  @override
  String get portraitAutoClear10s => '10 с';

  @override
  String get portraitAutoClearNever => 'Ніколи';

  @override
  String get favIconHeart => 'Серце';

  @override
  String get favIconStar => 'Зірка';

  @override
  String get favIconBookmark => 'Закладка';

  @override
  String get favIconDiamond => 'Діамант';

  @override
  String get favIconSparkle => 'Іскра';

  @override
  String get favIconCustom => 'Свій значок';

  @override
  String get favIconHidden => 'Приховано';

  @override
  String get edgeSpeedTiered => 'Шкала рівнів (реком.)';

  @override
  String get edgeSpeedCapsule => 'Капсула';

  @override
  String get edgeSpeedTieredDesc =>
      'Чітко видно 2x / 1.5x / 1.25x / 1x / 0.75x — зручно наосліп';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Вузька напівпрозора капсула, зникає за 1 с';

  @override
  String get edgeActionVariableSpeed => 'Шкала швидкостей';

  @override
  String get edgeActionFixed2xLock => 'Фікс. 2x (фіксація свайпом)';

  @override
  String get edgeActionMenu => 'Меню плеєра';

  @override
  String get edgeActionDeleteSlide => 'Видалити (свайп для підтвердж.)';

  @override
  String get edgeActionFixed2xLockShort => 'Фікс. 2x';

  @override
  String get edgeActionMenuShort => 'Меню';

  @override
  String get edgeActionDeleteSlideShort => 'Свайп-видалення';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Утримання відкриває 5 швидкостей; проведіть угору/вниз і відпустіть';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Утримуйте для 2x, потягніть до замка для фіксації; відпустивши на місці, повернете швидкість';

  @override
  String get edgeActionMenuDesc =>
      'Відкриває меню відтворення з будь-якого краю';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Утримання показує бульбашку видалення; проведіть усередину й відпустіть для видалення';

  @override
  String get videoFitContain => 'Вписати';

  @override
  String get videoFitCover => 'Заповнити';

  @override
  String get videoFitFill => 'Розтягнути';

  @override
  String get libBrowseFolder => 'Теки';

  @override
  String get libBrowseGrid2 => 'Сітка (2 колонки)';

  @override
  String get libBrowseGrid3 => 'Сітка (3 колонки)';

  @override
  String get libBrowseList => 'Список';

  @override
  String get feedSourceAll => 'Усі відео';

  @override
  String get feedSourceLocalOnly => 'Лише локально';

  @override
  String get feedSourceNetworkOnly => 'Лише мережа';

  @override
  String get feedSourceCustom => 'Свій вибір';

  @override
  String get feedSourceAllDesc => 'Змішувати всі локальні та мережеві відео';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Лише відео з пристрою та локальних тек';

  @override
  String get feedSourceNetworkOnlyDesc => 'Лише SMB / WebDAV / підписки';

  @override
  String get feedSourceCustomDesc => 'Лише позначені джерела';

  @override
  String get netThumbAlways => 'Завжди витягати';

  @override
  String get netThumbCachedOnly => 'За запитом (реком.)';

  @override
  String get netThumbDisabled => 'Вимкнути обкладинки';

  @override
  String get netThumbAlwaysDesc =>
      'Автоматично витягати кадри для видимих мережевих відео';

  @override
  String get netThumbCachedOnlyDesc =>
      'Не тягнути потік у списку; зберігати обкладинку після кешу/завантаження або 3 с перегляду';

  @override
  String get netThumbDisabledDesc =>
      'Не витягати мережеві обкладинки, показувати заглушку';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (за замовч.)';

  @override
  String get iosDestAsk => 'Питати щоразу';

  @override
  String get iosDestAskDesc =>
      'Обирати місце збереження перед кожним завантаженням';

  @override
  String get iosDestPhotos => 'Фото';

  @override
  String get iosDestPhotosDesc => 'Зберігати прямо в системну медіатеку «Фото»';

  @override
  String get iosDestFiles => 'Файли · AIxPlayer';

  @override
  String get iosDestFilesDesc => 'Лише в теці додатка, без додавання у «Фото»';

  @override
  String get iosDestPrivate => 'Лише в AIxPlayer';

  @override
  String get iosDestPrivateDesc =>
      'У приватному каталозі; видалиться разом із додатком';

  @override
  String get iosDestDialogTitle => 'Куди зберігати завантаження';

  @override
  String get iosDestRemember => 'Запам’ятати вибір';

  @override
  String get dupReasonFingerprint => 'Розмір і відбиток файлу збігаються';

  @override
  String get dupReasonNameSize => 'Ім’я та розмір файлу збігаються';

  @override
  String get dupReasonSimilarTitle =>
      'Схожа назва (можливо, інша якість або копія)';

  @override
  String get updateErrRateLimited =>
      'Забагато запитів до GitHub, спробуйте пізніше';

  @override
  String updateErrHttp(String code) {
    return 'Помилка перевірки (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Не вдалося прочитати номер версії';

  @override
  String get updateErrTimeout =>
      'Час очікування вичерпано: можливо, немає доступу до GitHub';

  @override
  String get updateErrParse => 'Не вдалося розібрати дані про версію';

  @override
  String get updateErrNetwork => 'Помилка мережі під час звернення до GitHub';

  @override
  String get updateUnknownVersion => 'Невідома версія';

  @override
  String get updateDlUnsupported =>
      'Завантаження APK у додатку не підтримується на цій платформі';

  @override
  String get updateDlUnsupportedWeb =>
      'Завантаження APK не підтримується у Web';

  @override
  String updateDlFailedHttp(String code) {
    return 'Помилка завантаження (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'Завантажений файл порожній';

  @override
  String get updateDlCanceled => 'Завантаження скасовано';

  @override
  String get privacyBiometricReason =>
      'Підтвердіть відбиток або обличчя, щоб розблокувати AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer заблоковано';

  @override
  String get privacyLockSubtitle => 'Введіть PIN або скористайтеся біометрією';

  @override
  String get privacyPinHint => 'Введіть PIN';

  @override
  String get privacyPinWrong => 'Неправильний PIN, спробуйте знову';

  @override
  String get privacyUnlockBtn => 'Розблокувати';

  @override
  String get privacyBiometricBtn => 'Біометрія';

  @override
  String get privacyVaultUnavailableWeb =>
      'Приховування тек недоступне у Web-режимі';

  @override
  String get defaultLocalSourceName => 'Медіатека пристрою (за замовч.)';

  @override
  String get defaultBrowserDownloadTag => 'Із браузера';

  @override
  String get folderHideInvalidPath => 'Недійсний шлях до теки';

  @override
  String get folderHideWebUnsupported =>
      'Приховування від галереї недоступне у Web-режимі';

  @override
  String get folderHideSimulated =>
      'Позначено як приховану (симуляція на немобільній ОС)';

  @override
  String get folderUnhideDone => 'Тека знову видима';

  @override
  String get folderHideCleared => 'Статус приховування очищено';

  @override
  String get folderHideNoNativeResult => 'Немає відповіді від нативного каналу';

  @override
  String get folderHideIosHint =>
      'В iOS .nomedia не підтримується — увімкніть блокування додатка (Face ID) у «Налаштуваннях»';

  @override
  String get folderHideRecorded => 'Приховану теку збережено';

  @override
  String get folderUnhideRecorded => 'Приховування теки знято';

  @override
  String get folderHideFailed => 'Не вдалося змінити видимість теки';

  @override
  String llmTestConnected(String code) {
    return 'Підключено (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Помилка відповіді сервера: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Помилка підключення: $error';
  }

  @override
  String get errNetworkOpenStream => 'Не вдалося відкрити мережевий відеопотік';

  @override
  String get errNetworkEmptyStream => 'Порожній відеопотік';

  @override
  String errSmbConnectFailed(String detail) {
    return 'Помилка SMB: $detail';
  }

  @override
  String get errSmbAuthFailed => 'Помилка входу SMB: перевірте логін і пароль';

  @override
  String get errSmbShareNotFound => 'Спільну теку SMB не знайдено';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'Помилка WebDAV: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'Помилка входу WebDAV: перевірте облікові дані';

  @override
  String get errWebdavNotFound => 'Шлях WebDAV не знайдено (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'Помилка NFS: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'Помилка монтування NFS: перевірте шлях і права';

  @override
  String get errSourceTimeout =>
      'Час очікування вичерпано: перевірте мережу чи адресу сервера';

  @override
  String errGenericFailed(String detail) {
    return 'Помилка: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Пошук Bing';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Закладку видалено';

  @override
  String get brwBookmarkAdded => 'Додано до закладок';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Додано до теки «$folder»';
  }

  @override
  String get brwSniffedTag => 'Зі сніфера';

  @override
  String get brwSniffedSourceName => 'Знайдені відео (браузер)';

  @override
  String get brwSavedToNetworkLib => 'Збережено в «Медіатека → Мережа»';

  @override
  String get brwDailyLimitTitle => 'Денний ліміт завантажень вичерпано';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'У безкоштовній версії доступно $limit завантаження на день (використано $usedToday/$limit), скидання о 0:00. Онлайн-перегляд і збереження в мережеву медіатеку безлімітні. Pro знімає обмеження.';
  }

  @override
  String get brwViewProBenefits => 'Дізнатися про Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Завантаження в $target…';
  }

  @override
  String get brwViewProgress => 'Прогрес';

  @override
  String brwDownloadedTo(String target) {
    return 'Збережено в $target';
  }

  @override
  String get brwPlayNow => 'Дивитися';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Завантаження перервано (можна докачати в завданнях): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Експорт закладок Chrome';

  @override
  String get brwBookmarksExported =>
      'Закладки експортовано (сумісні з Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml => 'HTML закладок скопійовано в буфер';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Імпорт закладок Chrome / Edge (HTML)';

  @override
  String get brwImportNoValidBookmarks => 'Дійсні закладки не знайдено';

  @override
  String brwBookmarksImportedCount(String count) {
    return 'Імпортовано закладок: $count';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Закладки ($count)';
  }

  @override
  String get brwImportBtn => 'Імпорт';

  @override
  String get brwExportChromeBtn => 'Експорт Chrome';

  @override
  String brwAllCount(String count) {
    return 'Усі ($count)';
  }

  @override
  String get brwUngrouped => 'Без теки';

  @override
  String get brwBookmarksEmpty =>
      'Закладок немає — натисніть зірочку в адресному рядку';

  @override
  String get brwBookmarkFolderEmpty => 'У цій теці немає закладок';

  @override
  String get brwMoveFolderTooltip => 'Перемістити в теку';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Історія ($count)';
  }

  @override
  String get brwClearAll => 'Очистити все';

  @override
  String get brwHistoryEmpty => 'Історія порожня';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Помилка Eruda: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Спершу відкрийте сторінку для запуску скрипту';

  @override
  String brwScriptRanOnPage(String name) {
    return 'Скрипт «$name» запущено на сторінці';
  }

  @override
  String get brwHome => 'Головна';

  @override
  String get brwHomeSearchHint => 'Пошук або URL';

  @override
  String get brwGoTooltip => 'Перейти';

  @override
  String get brwFrequentSites => 'Часті сайти';

  @override
  String get brwMyBookmarks => 'Мої закладки';

  @override
  String get brwManageExport => 'Керування / експорт';

  @override
  String get brwNavBack => 'Назад';

  @override
  String get brwNavForward => 'Уперед';

  @override
  String get brwStopLoading => 'Зупинити';

  @override
  String get brwMenuTooltip => 'Меню браузера';

  @override
  String get brwMenuBookmarks => 'Закладки';

  @override
  String get brwMenuHistory => 'Історія';

  @override
  String get brwMenuDownloads => 'Завантаження';

  @override
  String get brwMenuUserscripts => 'Скрипти Via';

  @override
  String get brwAdblockOn => 'Адблок: увімк.';

  @override
  String get brwAdblockOff => 'Адблок: вимк.';

  @override
  String get brwAddBookmark => 'У закладки';

  @override
  String get brwReloadPage => 'Оновити';

  @override
  String get brwBackToHome => 'На головну';

  @override
  String get brwAddressBarHint => 'Введіть URL або запит';

  @override
  String get brwUnbookmarkTooltip => 'Прибрати із закладок';

  @override
  String get brwBookmarkTooltip => 'Додати в закладки';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Завантаження ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Завантаження ($count): $title · $size';
  }

  @override
  String get brwView => 'Відкрити';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Помилка завантаження: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'На головну';

  @override
  String brwFoundVideosCount(String count) {
    return 'Знайдено відео: $count';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return 'Перехоплено відео: $count';
  }

  @override
  String get brwProbingDurationSize => 'Визначення тривалості та розміру…';

  @override
  String get brwNoSniffedVideos => 'Відео для завантаження не знайдено';

  @override
  String get brwRenameFileTooltip => 'Перейменувати';

  @override
  String get brwProbing => 'Перевірка…';

  @override
  String brwVariantHighest(String label) {
    return '$label (макс.)';
  }

  @override
  String get brwPlay => 'Дивитися';

  @override
  String get brwDownload => 'Завантажити';

  @override
  String get brwCustomFileNameTitle => 'Ім’я файлу';

  @override
  String get brwDownloadFileNameLabel => 'Ім’я файлу (без розширення)';

  @override
  String get brwSelectedFileEmpty => 'Вибраний файл порожній';

  @override
  String brwScriptImported(String name) {
    return 'Скрипт імпортовано: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Помилка імпорту: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Скрипти Via / UserScript ($count)';
  }

  @override
  String get brwErudaTitle => 'Налагоджувач сторінок (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Завантажується з CDN за запитом, додає плаваючу кнопку';

  @override
  String get brwRun => 'Запуск';

  @override
  String get brwPasteUserscriptLabel =>
      'Вставте JS-скрипт (підтримується // ==UserScript==)';

  @override
  String get brwImportFile => 'З файлу';

  @override
  String get brwAddScript => 'Додати скрипт';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Журнал консолі ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Логів поки немає (тут з’явиться вивід console і помилки)';

  @override
  String get brwEditScriptTitle => 'Змінити скрипт';

  @override
  String get brwScriptNameLabel => 'Назва скрипту';

  @override
  String get brwScriptMatchesLabel => 'Правила URL (через кому, напр. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'JS-код';

  @override
  String get brwNameLabel => 'Назва';

  @override
  String get brwFolderInputLabel =>
      'Тека (порожньо — без теки, або введіть нову)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Перемістити закладку';

  @override
  String get brwFolderNameInputLabel => 'Назва теки (порожньо — без теки)';

  @override
  String get brwOpenWindowTitle => 'Відкрити вікно';

  @override
  String get brwCloseWindowTooltip => 'Закрити вікно';

  @override
  String get feedModeSequential => 'По черзі';

  @override
  String get feedModeListLoop => 'Повтор списку';

  @override
  String get feedModeSingleLoop => 'Повтор відео';

  @override
  String get feedModeShuffleNoRepeat => 'Випадково без повторів';

  @override
  String get feedModeSmartRecommend => 'Розумні рекомендації';

  @override
  String get feedModeUnwatchedRecommend => 'Непереглянуті';

  @override
  String get feedDefaultLocalSourceName => 'Медіатека пристрою (за замовч.)';

  @override
  String get feedAiNotConfiguredTitle => 'ШІ не налаштовано';

  @override
  String get feedAiNotConfiguredContent =>
      'Спершу налаштуйте ШІ в розділі «Налаштування»';

  @override
  String get feedAiGoToSettingsBtn => 'Налаштувати';

  @override
  String get feedIntroTitle => 'Підказка';

  @override
  String get feedIntroContent =>
      '· Довге натискання відкриває «Джерела стрічки» (до конкретної теки локально або на NAS), швидкість, деталі, яскравість і гучність до 200%.\n· Утримуйте прискорення й потягніть до замка внизу, щоб зафіксувати швидкість.';

  @override
  String get feedIntroDontShowAgain => 'Більше не показувати';

  @override
  String get feedIntroConfirm => 'Зрозуміло';

  @override
  String get feedLocalCacheDeleted => 'Локальний кеш видалено';

  @override
  String get feedLocalCacheStarted => 'Кешування запущено у фоні';

  @override
  String get feedAlreadyDownloadedPermanent => 'Відео вже збережено назавжди';

  @override
  String get feedPromotingCacheToDownload =>
      'Перенесення кешу в постійні завантаження…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Збережено в $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Не вдалося перенести, повторіть';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Постійне завантаження в $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Продовжено з $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'Розумна ШІ-стрічка';

  @override
  String get feedProSmartRecommendDesc =>
      'Розумні рекомендації ШІ доступні в Pro. Звичайні режими, повтор і випадковий порядок безкоштовні.';

  @override
  String get feedProAiEnrichTitle => 'ШІ-розпізнавання та автотеги';

  @override
  String get feedProAiEnrichDesc =>
      'ШІ-тегування за кадрами доступне в Pro. Ручні теги та локальні NFO залишаються безкоштовними.';

  @override
  String get feedCastSystemHint =>
      'Увімкніть «Бездротовий екран / Трансляція» у налаштуваннях системи';

  @override
  String get feedAiEnriching => 'Аналіз і підбір тегів…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source: створено тегів — $count';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Помилка аналізу: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Видалити назавжди?';

  @override
  String feedDeletePermanentContent(String title) {
    return '«$title» буде видалено безповоротно. Файли SMB не потрапляють до кошика.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Видалити назавжди';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'Файл не знайдено, запис видалено: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Помилка: файл відсутній або немає прав';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Видалено назавжди: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Помилка видалення: $error';
  }

  @override
  String get feedTrashCanceled => 'Очищення скасовано, файл не переміщено';

  @override
  String feedTrashFailed(String error) {
    return 'Помилка очищення: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'У кошику: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Не вдалося скасувати: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Прибрано з обраного';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Повільна мережа (~$speed) — можна закешувати';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Повільна мережа — спробуйте закешувати відео';

  @override
  String get feedVideoLoadFailed => 'Помилка завантаження відео';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Помилка завантаження: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Не вдається відтворити мережеве відео. Перевірте мережу та сервер';

  @override
  String get feedReloadVideo => 'Перезавантажити';

  @override
  String get feedUnlockScreenTooltip => 'Розблокувати екран';

  @override
  String get feedLockScreenTooltip => 'Заблокувати екран';

  @override
  String get feedSpeedLabel => 'Швидкість';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'ШІ · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Немає доступних відео';

  @override
  String get feedSourceSummaryAll => 'Усі (локально + мережа)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Свій вибір (порожньо)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Свій вибір ($sources джер. · $folders тек)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Свій вибір (джерел: $count)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Свій вибір: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Свій вибір: $names та ще $count';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Корінь)';

  @override
  String get feedSourceSheetTitle => 'Джерела стрічки';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Джерела та теки ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Зняти всі';

  @override
  String get feedSourceNoConfigured =>
      'Джерела не налаштовано. Проскануйте пристрій або додайте мережеве джерело в «Медіатеці».';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · усі теки';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · тек: $count';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Згорнути теки';

  @override
  String get feedSourceExpandFoldersTooltip => 'Вибрати теки деревом';

  @override
  String get feedSourceCollapseAll => 'Згорнути все';

  @override
  String get feedSourceExpandAll => 'Розгорнути все';

  @override
  String get feedSourceRestoreAllFolders => 'Усі теки';

  @override
  String get feedOptFavoriteTapToCancel => 'Натисніть для скасування';

  @override
  String get feedOptNotFavorited => 'Не в обраному';

  @override
  String get feedOptAiEnrichTitle => 'ШІ-теги / метадані';

  @override
  String get feedOptCachedDeleteTitle => 'У кеші · видалити кеш';

  @override
  String get feedOptCacheToLocalTitle => 'Кешувати локально';

  @override
  String get feedOptCachedBadge => 'У кеші';

  @override
  String get feedOptTempCleanableBadge => 'Тимчасовий';

  @override
  String get feedOptDownloadedTitle => 'Збережено в галерею';

  @override
  String get feedOptDownloadingTitle => 'Збереження в галерею…';

  @override
  String get feedOptPromoteCacheTitle => 'Перенести кеш у завантаження';

  @override
  String get feedOptDownloadPermanentTitle => 'Завантажити назавжди';

  @override
  String get feedOptDownloadedBadge => 'Завантажено';

  @override
  String get feedOptDownloadingBadge => 'Завантаження';

  @override
  String get feedOptQuickPromoteBadge => 'Швидко';

  @override
  String get feedOptExemptCleanBadge => 'Не очищується';

  @override
  String get feedOptVideoDetailsTitle => 'Про відео';

  @override
  String get feedOptVideoDetailsTrailing => 'Кодек / розд. / бітрейт';

  @override
  String get feedOptBrightnessTitle => 'Яскравість';

  @override
  String get feedOptResetDefault => 'Скинути';

  @override
  String get feedOptVolumeTitle => 'Гучність';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (підсил.)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'Підсилення $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'Масштаб кадру';

  @override
  String get feedOptVideoZoomTitle => 'Масштаб відео';

  @override
  String get feedOptPlaybackOrderTitle => 'Порядок';

  @override
  String get feedOptCastTitle => 'Трансляція';

  @override
  String get feedOptCastTrailing => 'Налаштування екрана';

  @override
  String get feedOptAudioOnlyTitle => 'Лише звук';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Увімк. (натисніть щоб вимк.)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Фоновий звук / економія';

  @override
  String get feedOptClearScreenTitle => 'Чистий екран';

  @override
  String get feedOptRotateScreenTitle => 'Повернути екран';

  @override
  String get feedOptClearScreenOffTrailing => 'Сховати кнопки й текст';

  @override
  String get feedDetailsSourceLocal => 'Локальна медіатека';

  @override
  String get feedDetailsSourceSmb => 'SMB (локальна мережа)';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'NFS (локальна мережа)';

  @override
  String get feedDetailsSourceRemoteFeed => 'Підписка / потік';

  @override
  String get feedDetailsSourceScript => 'Розширення';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Відео $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Аудіо $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Назва';

  @override
  String get feedDetailsFieldContainer => 'Контейнер';

  @override
  String get feedDetailsFieldVideoCodec => 'Відеокодек';

  @override
  String get feedDetailsFieldAudioCodec => 'Аудіокодек';

  @override
  String get feedDetailsFieldResolution => 'Роздільність';

  @override
  String get feedDetailsFieldFps => 'Кадри/с';

  @override
  String get feedDetailsFieldBitrate => 'Бітрейт';

  @override
  String get feedDetailsFieldDuration => 'Тривалість';

  @override
  String get feedDetailsFieldSize => 'Розмір';

  @override
  String get feedDetailsFieldSource => 'Джерело';

  @override
  String get feedDetailsFieldPath => 'Шлях / адреса';

  @override
  String get feedSpeedPickerTitle => 'Швидкість';

  @override
  String get feedSpeedNormal1x => '1.0x звичайна';

  @override
  String get feedZoomRestoredToast => 'Масштаб скинуто';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Зум $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Швидкість 1x';

  @override
  String get feedSpeedLocked2xToast => 'Зафіксовано 2x';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Швидкість: $speed';
  }

  @override
  String get feedZoomResetButton => 'Скинути';

  @override
  String get feedDeleteReleaseConfirm => 'Відпустіть для видалення';

  @override
  String get feedDeleteSlideInHint => 'Сюди для видалення';

  @override
  String get feedSpeedReleaseRestore1x => 'Відпустіть для 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Відпустіть для фіксації 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'Потягніть униз для фіксації 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Вгору/вниз · відпустіть: $speed';
  }

  @override
  String get setFavIconTitle => 'Значок обраного';

  @override
  String get setFavIconBuiltinSection => 'Вбудовані значки';

  @override
  String get setFavIconCustomSection => 'Свій значок';

  @override
  String get setFavIconCustomFeatureName => 'Свій значок обраного';

  @override
  String get setFavIconCustomProDesc =>
      'Завантаження власної картинки доступне в Pro. Вбудовані значки безкоштовні.';

  @override
  String get setFavIconWebUnsupported =>
      'Імпорт зображень недоступний у Web-режимі';

  @override
  String get setFavIconPickerTitle => 'Обрати значок обраного';

  @override
  String get setFavIconImportedSnack => 'Свій значок імпортовано й застосовано';

  @override
  String get setFavIconImportRowTitle => 'Імпорт із галереї (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Значок установлено — натисніть для заміни';

  @override
  String get setFavIconImportEmptySub => 'Рекомендується PNG із прозорим фоном';

  @override
  String get setFavIconClearRestore => 'Видалити свій значок і скинути';

  @override
  String get setFavIconDisplayModeSection => 'Режим показу';

  @override
  String get setFavIconHiddenSub =>
      'Приховати значок на відео; статус видно в меню, подвійний тап перемикає з підказкою';

  @override
  String get setGestureTitle => 'Жести';

  @override
  String get setGesturePortraitSection => 'Вертикальний режим';

  @override
  String get setGestureLandscapeSection => 'Горизонтальний повний екран';

  @override
  String get setGestureVerticalSection => 'Вертикальний свайп (ліві/праві 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'Яскравість свайпом ліворуч';

  @override
  String get setGestureLeftBrightnessSub =>
      'Угору/вниз у лівій чверті екрана (5%–100%)';

  @override
  String get setGestureRightVolumeTitle => 'Гучність свайпом праворуч';

  @override
  String get setGestureRightVolumeSub =>
      'Угору/вниз у правій чверті екрана (0%–200%)';

  @override
  String get setGestureEdgeSection =>
      'Утримання країв (класика · ліва/права 1/4)';

  @override
  String get setGestureLeftEdgeTitle => 'Утримання ліворуч';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Дія при утриманні ліворуч';

  @override
  String get setGestureRightEdgeTitle => 'Утримання праворуч';

  @override
  String get setGestureRightEdgeSheetTitle => 'Дія при утриманні праворуч';

  @override
  String get setGestureQuickBothVariable => 'Шкала з обох боків';

  @override
  String get setGestureQuickBothFixed2x => '2x з обох боків';

  @override
  String get setGestureSpeedBarSection => 'Вигляд шкали швидкості';

  @override
  String get setGestureClassicTitle => 'Класичні жести';

  @override
  String get setGestureClassicSub =>
      'Тап: пауза · подвійний: обране · утримання: меню';

  @override
  String get setGestureDouyinTitle => 'Стиль коротких відео';

  @override
  String get setGestureDouyinSub =>
      'Тап: сховати UI · подвійний: пауза · утримання: швидкість';

  @override
  String get setVideoFitTitle => 'Масштаб і заповнення';

  @override
  String get setVideoFitLandscapeSection => 'Горизонтально (реком.: заповнити)';

  @override
  String get setVideoFitPortraitSection => 'Вертикально (реком.: вписати)';

  @override
  String get setVideoFitContainTitle => 'Вписати (оригінальні пропорції)';

  @override
  String get setVideoFitContainSub =>
      'Увесь кадр видно цілком; можливі чорні смуги';

  @override
  String get setVideoFitCoverTitle => 'Заповнити (обрізка по краях)';

  @override
  String get setVideoFitCoverSub =>
      'Без чорних смуг, із невеликою обрізкою країв';

  @override
  String get setVideoFitFillTitle => 'Розтягнути (на весь екран)';

  @override
  String get setVideoFitFillSub => 'Без обрізки, можливі спотворення пропорцій';

  @override
  String get setNetFeedTitle => 'Підписки та WebDAV';

  @override
  String get setNetFeedSavedSnack => 'Налаштування підписок і WebDAV збережено';

  @override
  String get setNetFeedIntro =>
      'Глобальні заголовки та інтервал оновлення для M3U/JSON і потоків. Кожне джерело може перевизначити їх.';

  @override
  String get setNetFeedUaLabel => 'User-Agent за замовч. (необов’язк.)';

  @override
  String get setNetFeedRefererLabel => 'Referer за замовч. (необов’язк.)';

  @override
  String get setNetFeedRefreshTitle => 'Автооновлення підписок';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Перевіряти кожні $hours год';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours год';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days дн.';
  }

  @override
  String get setNetCacheTitle => 'Мережевий кеш';

  @override
  String get setNetCacheThumbClearedSnack => 'Кеш обкладинок очищено';

  @override
  String get setNetCacheClearedSnack => 'Мережевий відеокеш очищено';

  @override
  String get setNetCacheStrategySheetTitle => 'Стратегія кешування';

  @override
  String get setNetCacheThumbPolicySheetTitle =>
      'Витягання мережевих обкладинок';

  @override
  String get setNetCacheRetentionSheetTitle => 'Термін зберігання кешу';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Ліміт кешу обкладинок';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Теки прев’ю оновлено — перескануйте мережу';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Ліміт обсягу кешу';

  @override
  String get setNetCacheIosLocTitle => 'Місце завантаження на iOS';

  @override
  String get setNetCacheStorageSection => 'Обсяг і очищення';

  @override
  String get setNetCacheUsageTitle => 'Зайнято відеокешем';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return '$size (відео: $count) · ліміт $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Завдання кешу й завантажень';

  @override
  String setNetCacheTasksActive(String count) {
    return 'Активно: $count';
  }

  @override
  String get setNetCacheTasksViewList => 'Список';

  @override
  String get setNetCachePolicySection => 'Правила автокешу та зберігання';

  @override
  String get setNetCacheStrategyTitle => 'Коли кешувати';

  @override
  String get setNetCacheRetentionTitle => 'Зберігання кешу';

  @override
  String get setNetCacheMaxSizeTitle => 'Ліміт кешу';

  @override
  String get setNetCacheThumbPolicyTitle => 'Обкладинки мережевих відео';

  @override
  String get setNetCacheSidecarTitle => 'Готові прев’ю з NAS';

  @override
  String get setNetCacheSidecarSub =>
      'Шукати однойменні картинки поруч і в теках прев’ю перед витяганням кадру';

  @override
  String get setNetCacheRemoteFolderTitle => 'Теки прев’ю';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'Зайнято: $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Назви тек через кому. Під час сканування перевіряються однойменні JPG/PNG/WebP у тій самій та вказаних теках.';

  @override
  String get setNetCacheRestoreDefault => 'За замовч.';

  @override
  String get setPlaybackTitle => 'Відтворення та екран';

  @override
  String get setPlaybackImmersiveSection => 'Повне занурення';

  @override
  String get setPlaybackImmersiveTitle => 'Приховувати рядок стану';

  @override
  String get setPlaybackImmersiveSub =>
      'Ховати час і заряд під час перегляду; свайп зверху тимчасово покаже їх';

  @override
  String get setPlaybackAutoClearSection => 'Автоприховування UI (класика)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Ховати елементи інтерфейсу після бездіяльності; тап по екрану поверне їх.';

  @override
  String get setPlaybackAutoClearCustomChip => 'За таймером';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Затримка приховування';

  @override
  String get setPlaybackAutoClearDelayHint => 'Напр.: 3';

  @override
  String get setPlaybackSecondsSuffix => 'с';

  @override
  String get setPlaybackAutoClearDelayHelper =>
      'Від 1 до 600 с (за замовч. 3 с)';

  @override
  String get setPlaybackHideBottomBarTitle => 'Ховати нижню панель у стрічці';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Приховувати 4 вкладки у стрічці без мерехтіння при гортанні';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Показ нижньої панелі';

  @override
  String get setPlaybackWakeBackOnly => 'Лише кнопка «Назад»';

  @override
  String get setPlaybackWakeTapOrBack => 'Тап / кнопка «Назад»';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Тап ставить паузу без показу вкладок; панель відкривається лише кнопкою «Назад».';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Панель показується за тапом або кнопкою «Назад».';

  @override
  String get setPlaybackAutoResumeSection => 'Автопродовження';

  @override
  String get setPlaybackAutoResumeTitle => 'Запам’ятовувати позицію';

  @override
  String get setPlaybackAutoResumeSub =>
      'Відкривати відео з останнього місця перегляду';

  @override
  String get setPlaybackResumeMinLabel => 'Мін. тривалість для продовження';

  @override
  String get setPlaybackMinutesSuffix => 'хв';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 — без обмежень (за замовч. ≥ 3 хв)';

  @override
  String get setPlaybackResumeToastTitle => 'Підказка при продовженні';

  @override
  String get setPlaybackResumeToastSub =>
      'Показувати в кутку «Продовжено з XX:XX»';

  @override
  String get setPlaybackResumeSafeRule =>
      'Правило: спрацьовує при перегляді ≥ 10 с і залишку ≥ 15 с (прогрес < 95%).';

  @override
  String get setPlaybackInfoSection => 'Підказки на екрані';

  @override
  String get setPlaybackResBadgeTitle => 'Показувати роздільність';

  @override
  String get setPlaybackResBadgeSub =>
      'При старті чи зміні відео показати роздільність (напр. 1920 x 1080) на 3 с';

  @override
  String get setPlaybackZoomResetTitle => 'Кнопка скидання зуму';

  @override
  String get setPlaybackZoomResetSub =>
      'Показувати кнопку «Скинути» після масштабування; подвійний тап двома пальцями працює завжди';

  @override
  String get setPlaybackVisualSection => 'Екран і значки';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Верт.: $portrait · Повний: $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'Посилання скопійовано, відкрийте його в браузері';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Доступна версія $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Поточна версія: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Вийшла нова версія. Встановіть поверх — медіатека, теги та закладки збережуться.';

  @override
  String get setUpdateIgnoreBtn => 'Пропустити';

  @override
  String get setUpdateLaterBtn => 'Пізніше';

  @override
  String get setUpdateNowBtn => 'Оновити';

  @override
  String get setUpdateCheckFailedTitle => 'Не вдалося перевірити оновлення';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nПовторіть пізніше або завантажте пакет на дзеркалі / GitHub Releases, а також у групі QQ.';
  }

  @override
  String get setUpdateGithubDlBtn => 'Завантажити з GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'Дзеркало';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'Не вдалося відкрити інсталятор — завантажте пакет через браузер.';

  @override
  String get setUpdateDownloadingPct => 'Завантаження…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Завантаження $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Потрібен дозвіл на встановлення';

  @override
  String get setUpdateDlFailedTitle => 'Помилка завантаження оновлення';

  @override
  String get setUpdateNeedsPermBody =>
      'Пакет завантажено.\n\nДозвольте «AIxPlayer» встановлення з невідомих джерел у налаштуваннях системи, а потім натисніть «Повторити».';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nМожна також відкрити сторінку завантаження у браузері.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Помилка мережі';

  @override
  String get setUpdateRetryInstallBtn => 'Повторити';

  @override
  String get setStatsTitle => 'Статистика та вподобання';

  @override
  String get setStatsPeriodDay => 'День';

  @override
  String get setStatsPeriodWeek => 'Тиждень';

  @override
  String get setStatsPeriodMonth => 'Місяць';

  @override
  String get setStatsPeriodYear => 'Рік';

  @override
  String get setStatsPeriodCustom => 'Період';

  @override
  String get setStatsWindowAll => 'За весь час';

  @override
  String setStatsWindowYear(String year) {
    return '$year рік';
  }

  @override
  String get setStatsWindowCustom => 'Вибраний період';

  @override
  String get setStatsAdvFilterTitle => 'Розширений фільтр';

  @override
  String get setStatsQuickRanges => 'Швидкий вибір';

  @override
  String get setStatsYesterday => 'Учора';

  @override
  String get setStatsLast7Days => '7 днів';

  @override
  String get setStatsLast30Days => '30 днів';

  @override
  String get setStatsLastMonth => 'Минулий місяць';

  @override
  String get setStatsLastYear => 'Минулий рік';

  @override
  String get setStatsDatePickerHelp => 'Оберіть будь-які дати / тижні / місяці';

  @override
  String get setStatsCustomRangeBtn => 'Власний діапазон дат';

  @override
  String get setStatsDurZeroMin => '0 хв';

  @override
  String setStatsDurMin(String mins) {
    return '$mins хв';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours год';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours год $mins хв';
  }

  @override
  String get setStatsAdvFilterTooltip => 'Розширений фільтр дат';

  @override
  String get setStatsPeriodHint =>
      'Ураховується дата останнього перегляду · натисніть дату для фільтра';

  @override
  String get setStatsHeroAllLabel => 'Загальний час перегляду';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Час за $period';
  }

  @override
  String get setStatsMetricPlays => 'Переглядів';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Догляд';

  @override
  String get setStatsMetricFavRatio => 'Обране';

  @override
  String get setStatsRankTitle => 'Топ відео (натисніть для перегляду)';

  @override
  String get setStatsRankRewatched => 'Найчастіше';

  @override
  String get setStatsRankLongest => 'Найдовше';

  @override
  String get setStatsRankRecent => 'Недавні';

  @override
  String get setStatsRankEmptyAll =>
      'Історія поки порожня — подивіться кілька відео';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'За $period переглядів не було';
  }

  @override
  String get setStatsRankPlayerTitle => 'Топ переглядів';

  @override
  String get setStatsLibraryTitle => 'Склад та обсяг медіатеки';

  @override
  String get setStatsNetworkLibLabel => 'Мережа (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count відео · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Улюблені категорії';

  @override
  String get setStatsCatRankSub => 'За переглядами, доглядом і обраним';

  @override
  String get setStatsCatRankEmpty =>
      'Недостатньо даних про перегляди й категорії';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% збіг';
  }

  @override
  String get setStatsTagRankTitle => 'Топ-8 тегів';

  @override
  String get setStatsTagRankEmpty => 'Немає даних за тегами';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Без теки';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return 'Перегл.: $plays · Час: $watch · Догляд: $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'Не вдалося зберегти PIN — перевірте права сховища';

  @override
  String get setPinSavedSnack => 'PIN зашифровано й блокування ввімкнено';

  @override
  String get setLlmTestingStatus => 'Перевірка доступності API…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'Установлено останню версію ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'Помилка мережі, повторіть пізніше';

  @override
  String get setLangSectionTop20 => 'Популярні мови (топ-20)';

  @override
  String get setLangSectionExtended => 'Додаткові мови';

  @override
  String get setGestureShortClassic => 'Класика';

  @override
  String get setGestureShortDouyin => 'Короткі';

  @override
  String get setStartupTabTitle => 'Стартовий екран';

  @override
  String setStartupTabSub(String tab) {
    return 'Під час запуску відкривати: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Усі відео (локально + мережа)';

  @override
  String get setFeedSourceCustomEmpty => 'Свій вибір (порожньо)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Свій вибір ($sources джер. · $folders тек)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Свій вибір (джерел: $sources)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Свій вибір: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Свій вибір: $names та ще $count';
  }

  @override
  String get setAiHelpTitle => 'Протоколи та моделі';

  @override
  String get setAiHelpS1Title => '1. Протокол API';

  @override
  String get setAiHelpS1Body =>
      'Сумісний з OpenAI Chat Completions:\n• Перевірка: GET <Base URL>/models\n• Теги/пошук/рекомендації: POST <Base URL>/chat/completions\n• Авторизація: Authorization: Bearer <API Key> (локально можна порожньо)';

  @override
  String get setAiHelpS2Title => '2. Вимоги до моделі';

  @override
  String get setAiHelpS2Body =>
      'Для розпізнавання кадрів передається image_url (data:image/jpeg;base64,...), тому потрібна мультимодальна модель (Vision). Текстові моделі працюють лише для пошуку та рекомендацій.';

  @override
  String get setAiHelpS3Title => '3. Приклади Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (локально/LAN): http://192.168.1.100:11434/v1\n  Моделі: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (сумісний із Gemini):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Інші сервіси (vLLM, OpenAI, OpenRouter, SiliconFlow, Qwen): вкажіть Base URL із /v1, API Key та назву Vision-моделі.';

  @override
  String get setAiHelpS4Title => '4. Приватність';

  @override
  String get setAiHelpS4Body =>
      'Кадри та метадані надсилаються на ваш API лише за ручного запуску функцій ШІ. За локальної адреси дані не залишають мережу.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'Тема «$name»';
  }

  @override
  String get setThemeLockedProDesc =>
      'У безкоштовній версії доступні 3 теми (iOS Темна / iOS Світла / Сяйво). Інші 7 тем входять до Pro.';

  @override
  String get setSectionAdvanced => 'Додатково';

  @override
  String get setAutoPlayEnterFeedTitle => 'Автозапуск у стрічці';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Якщо вимкнено, стрічка лишається на паузі при вході — без раптового звуку';

  @override
  String get setFeedSourceTitle => 'Джерела стрічки';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Верт.: $portrait · Повний: $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Імерсив · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Приховув. $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Позиція ≥$min хв';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Позиція завжди';

  @override
  String get setPlaybackResumeOffShort => 'Позиція вимк.';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'Зайнято $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Мережеві джерела та скрипти';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'Заголовки M3U/JSON і оновлення кожні $hours год';
  }

  @override
  String get setSectionStats => 'Статистика та смаки';

  @override
  String get setStatsEntryTitle => 'Звіт про перегляди';

  @override
  String get setStatsEntrySub =>
      'Час перегляду, догляд, улюблені категорії та теги';

  @override
  String get setStatsProFeatureName => 'Звіт про перегляди та вподобання';

  @override
  String get setStatsProDesc =>
      'Детальна статистика часу, рейтинги та аналіз медіатеки доступні в Pro.';

  @override
  String get setAiHelpEntrySub =>
      'Протокол OpenAI, вимоги до Vision і приклади Base URL';

  @override
  String get setAiModelLabel => 'Модель';

  @override
  String get setAiApiKeyLabel => 'API Key (необов’язк.)';

  @override
  String get setAiTmdbKeyLabel =>
      'TMDB API Key (необов’язк. · пріоритет постерів)';

  @override
  String get setAiTmdbKeyHint => 'Порожньо — спершу локальний .nfo, потім ШІ';

  @override
  String get setAiStrategyTitle => 'Стратегія ШІ-тегів';

  @override
  String get setAiCategoryMgrTitle => 'Категорії та теги';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return 'Категорій: $cats · ШІ-тегів: $tags';
  }

  @override
  String get setSectionCommunityPro => 'Спільнота і Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · активно';

  @override
  String get setProActivateTileTitle => 'Активувати AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (№ $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Введіть офлайн-ключ (AIX-...) для розблокування функцій';

  @override
  String get setQqGroupTitle => 'Офіційна група QQ AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'Група: $group (відгуки та ключі Pro)';
  }

  @override
  String get setVersionLoading => 'Читання версії…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (налагодж.)';

  @override
  String get setLicenseFree => 'Безкоштовна';

  @override
  String get setAppVersionTitle => 'Версія додатка';

  @override
  String get setVersionCopiedSnack => 'Інформацію про версію скопійовано';

  @override
  String get setCheckUpdateTitle => 'Перевірити оновлення';

  @override
  String get setCheckUpdateChecking => 'Перевірка останньої версії…';

  @override
  String get setCheckUpdateIdle =>
      'Фонова перевірка без помилок; сповіщення лише вручну';

  @override
  String get setPinDialogTitle => 'Задати PIN-код';

  @override
  String get setPinDialogLabel => 'Введіть PIN (4–6 цифр)';

  @override
  String get setPinDialogMinErr => 'Введіть PIN щонайменше з 4 цифр';

  @override
  String get libSizeFilterLabel => 'Розмір';

  @override
  String get libSizeUnlimited => 'Будь-який';

  @override
  String get libSizeFilterTitle => 'Фільтр за розміром';

  @override
  String get libSizeRangeInvalid => 'Хибний діапазон';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return 'Знайдено $matched / $total';
  }

  @override
  String get libSizeQuickRanges => 'Швидкі діапазони';

  @override
  String get libSizeDragToAdjust => 'Потягніть для налаштування';

  @override
  String get libSizeNoLimit => 'Без обмеження';

  @override
  String get libSizeExactInputHint => 'Точно (порожньо — без ліміту)';

  @override
  String get libSizeMin => 'Мін.';

  @override
  String get libSizeMax => 'Макс.';

  @override
  String get libSizeMinGreaterThanMax =>
      'Мінімум не може бути більшим за максимум';

  @override
  String get libSizeIncludeUnknown => 'Включати файли з невідомим розміром';

  @override
  String get libSizeIncludeUnknownSub =>
      'Зберігати записи з нульовим розміром при увімкненому фільтрі';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Застосувати ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Застосувати (будь-який)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | перегл.: $count';
  }

  @override
  String libColdExportCopied(String count) {
    return 'Скопійовано шляхів для H.265: $count';
  }

  @override
  String get libColdConfirmMoveTitle => 'Перемістити до кошика?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return 'Вибрано відео: $count ($size).\nЇх можна відновити з кошика. Продовжити?';
  }

  @override
  String get libColdConfirmMoveBtn => 'У кошик';

  @override
  String get libColdConfirmEmptyTitle => 'Очистити кошик?';

  @override
  String get libColdConfirmEmptyBody =>
      'Усі відео в кошику буде видалено назавжди! Продовжити?';

  @override
  String get libColdEmptyConfirmBtn => 'Видалити назавжди';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return 'Вибрано $selected / $total ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Великих рідкісних відео немає — диск у порядку!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · перегл.: $count · $path';
  }

  @override
  String get libDupNoneFound => 'Дублікатів не знайдено';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return 'Точних груп: $exact (звільнить $reclaim) · схожих: $suspected';
  }

  @override
  String get libDupSelectExtras => 'Вибрати зайві копії';

  @override
  String get libDupEmptyState => 'Чудово, дублікатів не виявлено!';

  @override
  String get libDupExactBadge => 'Точний дубль';

  @override
  String get libDupSuspectedBadge => 'Схоже відео';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count шт.';
  }

  @override
  String get libDupRecommendedKeep => 'Залишити';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · перегл.: $count · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Очищення диска';

  @override
  String get libColdEmptyTrashBtn => 'Очистити кошик';

  @override
  String libCleanupTabCold(String count) {
    return 'Великі рідкісні ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Дублікати ($count)';
  }

  @override
  String get libColdExportBtn => 'Експорт списку';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'У кошик ($count)';
  }

  @override
  String get libFolderGoUp => 'Угору';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return 'Відео: $videos · тек: $subs · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return 'Відео: $videos · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Лише тут';

  @override
  String get libFolderActions => 'Дії з текою';

  @override
  String get libFolderOpen => 'Відкрити теку';

  @override
  String get libFolderPlayAll => 'Дивитися всі відео в теці';

  @override
  String get libFolderUnhideMenu => 'Показати знову (повернути в галерею)';

  @override
  String get libFolderHideMenu => 'Приховати (лише в AIxPlayer)';

  @override
  String get libAiSearchEx1 => 'Нещодавно переглянуте обране';

  @override
  String get libAiSearchEx2 => 'Фантастика або бойовик довший за 10 хв';

  @override
  String get libAiSearchEx3 => 'Легка комедія з NAS';

  @override
  String get libAiSearchEx4 => 'Висока якість із тегом море або подорож';

  @override
  String libAiSearchFailed(String error) {
    return 'Помилка ШІ-пошуку: $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'Усі відео в цьому розділі проіндексовано';

  @override
  String libAiSearchBackfillDone(String count) {
    return 'Проіндексовано відео: $count';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Індексацію перервано: $error';
  }

  @override
  String get libAiSearchTitle => 'ШІ-пошук за змістом';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Дивитися ($count)';
  }

  @override
  String get libAiSearchHint => 'Опишіть відео своїми словами…';

  @override
  String get libAiSearchSubmit => 'Знайти';

  @override
  String get libAiSearchScopeAll => 'Уся медіатека';

  @override
  String get libAiSearchScopeLocal => 'Локально';

  @override
  String get libAiSearchScopeNetwork => 'Мережа (NAS)';

  @override
  String get libAiSearchTryLabel => 'Приклади:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'Семантика ШІ · знайдено $count';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Офлайн-розбір · знайдено $count';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Тиха індексація ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return 'Без опису/тегів: $count відео';
  }

  @override
  String get libAiSearchBackfillBtn => 'Індекс 10 шт.';

  @override
  String get libAiSearchEmpty =>
      'Нічого не знайдено — змініть запит або доповніть індекс';

  @override
  String get libBadgeLocal => 'Локально';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Збережено в $dest (назавжди)';
  }

  @override
  String get libCachePromoteFailed =>
      'Помилка перенесення — файл кешу недоступний';

  @override
  String get libCacheTasksTitle => 'Завантаження та кеш';

  @override
  String get libCacheClearFinished => 'Прибрати готові';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Завантаження ($total) · $active акт.';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Завантаження ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Кеш ($total) · $active акт.';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Кеш ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Усі ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Активні ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Готові ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Постійних завантажень немає\nФайли в Movies/AIxPlayer не видаляються автоочищенням';

  @override
  String get libCacheEmptyDownloadsActive => 'Немає активних завантажень';

  @override
  String get libCacheEmptyDownloadsCompleted => 'Немає завершених завантажень';

  @override
  String get libCacheEmptyCachesAll =>
      'Тимчасового кешу немає\nПерегляд мережі або «Кешувати» покаже прогрес тут';

  @override
  String get libCacheEmptyCachesActive => 'Немає активних кеш-завдань';

  @override
  String get libCacheEmptyCachesCompleted => 'Немає завершених кеш-завдань';

  @override
  String get libCacheStatusQueued => 'У черзі…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'Завантажено $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Пауза · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Пауза · завантажено $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Готово · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Скасовано';

  @override
  String libCacheStatusFailed(String error) {
    return 'Помилка: $error';
  }

  @override
  String get libCacheUnknownError => 'Невідома помилка';

  @override
  String get libCacheTooltipPause => 'Пауза';

  @override
  String get libCacheTooltipResume => 'Продовжити';

  @override
  String get libCacheTooltipCancel => 'Скасувати';

  @override
  String get libCacheTooltipDeleteTask => 'Видалити завдання';

  @override
  String get libCacheTooltipPromote => 'Зберегти назавжди';

  @override
  String get libCacheTooltipPlayDownload => 'Дивитися завантаження';

  @override
  String get libCacheTooltipPlayCache => 'Дивитися кеш';

  @override
  String get libTagBatchCreateCatsTitle => 'Створити категорії списком';

  @override
  String get libTagBatchCreateCatsSub =>
      'Розділяйте переносом рядка або комою:';

  @override
  String get libTagBatchCreateCatsHint =>
      'Напр.: Жанр, Стиль, Люди\nабо по одній у рядку';

  @override
  String get libTagCreateAction => 'Створити';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return 'Додано категорій: $count';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Додати теги до «$category»';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Через кому, # або з нового рядка (наявні перенесуться сюди):';

  @override
  String get libTagBatchAddToCatHint =>
      'Напр.: бойовик, фантастика\nабо #драма #4K';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return 'Додано $count тегів до «$category»';
  }

  @override
  String get libTagRenameCatTitle => 'Перейменувати категорію';

  @override
  String get libTagCatNameLabel => 'Назва категорії';

  @override
  String libTagPickColorTitle(String category) {
    return 'Колір для «$category»';
  }

  @override
  String get libTagApplyTplTitle => 'Застосувати шаблон';

  @override
  String get libTagAiGenTplBtn => 'ШІ-шаблон';

  @override
  String get libTagTplMergeTitle => 'Об’єднати з поточними (реком.)';

  @override
  String get libTagTplMergeOnSub => 'Зберегти наявні та додати нові із шаблону';

  @override
  String get libTagTplMergeOffSub =>
      'Замінити поточні категорії вибраним шаблоном';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Застосовано шаблон «$title»';
  }

  @override
  String get libTagTplApplyBtn => 'Застосувати';

  @override
  String get libTagAiGenTplProName => 'ШІ-генерація шаблону категорій';

  @override
  String get libTagAiGenTplProDesc =>
      'Створення шаблону за вашою медіатекою доступне в Pro. Вбудовані шаблони безкоштовні.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return 'ШІ додав категорій: $count';
  }

  @override
  String get libTagNeedAtLeastOneCat =>
      'Спершу створіть щонайменше одну категорію';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Перемістити $count тегів до';
  }

  @override
  String libTagCatExistingCount(String count) {
    return 'Тегів: $count';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return 'Переміщено тегів: $count';
  }

  @override
  String get libTagNeedTwoToMerge => 'Оберіть щонайменше 2 теги для об’єднання';

  @override
  String libTagMergedSnack(String count, String target) {
    return 'Об’єднано $count тегів у #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Видалити вибрані теги?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Буде прибрано $count тегів із категорій і відео (файли не видаляються). Продовжити?';
  }

  @override
  String get libTagRemoveBtn => 'Прибрати';

  @override
  String libTagBatchDeletedSnack(String count) {
    return 'Видалено тегів: $count';
  }

  @override
  String get libTagUngrouped => 'Без групи';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Категорія: $category · відео: $count';
  }

  @override
  String get libTagMoveToOtherCat => 'В іншу категорію';

  @override
  String get libTagRenameSyncAll => 'Перейменувати всюди';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Прибрати з категорії (лишити без групи)';

  @override
  String get libTagDeleteFromAllVideos => 'Видалити з усіх відео';

  @override
  String get libTagRenameTitle => 'Перейменувати тег';

  @override
  String get libTagNewNameLabel => 'Нова назва тегу';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag перейменовано на #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag прибрано з категорії';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag видалено з усіх відео';
  }

  @override
  String get libTagAiPolicyTitle => 'Стратегія ШІ-тегів';

  @override
  String get libTagAiBuildTplShort => 'ШІ-шаблон';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Категорії ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Шаблони';

  @override
  String get libTagBatchCreateShort => 'Списком';

  @override
  String libTagCatCardCollapse(String count) {
    return 'Тегів: $count · згорнути';
  }

  @override
  String libTagCatCardExpand(String count) {
    return 'Тегів: $count · розгорнути';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Видалено категорію «$category»';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Додати теги списком';

  @override
  String get libTagDeleteCatMenu => 'Видалити категорію';

  @override
  String get libTagCatEmptyHint =>
      'Тегів поки немає — додайте їх кнопкою нижче';

  @override
  String get libTagBatchAddShort => 'Додати теги';

  @override
  String get libTagSearchHint => 'Пошук тегів…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Без групи ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Порожні ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Вибрати всі';

  @override
  String get libTagEmptyFilter => 'За фільтром тегів немає';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · відео: $count';
  }

  @override
  String libTagSelectedCount(String count) {
    return 'Вибрано: $count';
  }

  @override
  String get libTagManagerTitle => 'Категорії та теги';

  @override
  String get libTagMultiSelectTooltip => 'Масовий вибір';

  @override
  String libTagPoolTab(String count) {
    return 'Теги ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Перемістити';

  @override
  String get libTagMergeBtn => 'Об’єднати';

  @override
  String get libTagCleanupBtn => 'Видалити';

  @override
  String libTagParsedCount(String count) {
    return 'Знайдено: $count';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'Об’єднати теги ($count)';
  }

  @override
  String get libTagMergeDialogSub =>
      'Вибрані теги стануть одним спільним тегом на всіх відео:';

  @override
  String get libTagMergeTargetLabel => 'Підсумкова назва тегу';

  @override
  String get libTagMergeConfirmBtn => 'Об’єднати';

  @override
  String get libTagAiTplEmptyErr =>
      'ШІ не повернув коректної структури — уточніть запит';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Помилка генерації: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'ШІ-схема категорій';

  @override
  String get libTagAiTplDialogSub =>
      'Опишіть тип вашої медіатеки (можна порожньо — ШІ вивчить назви й теги):';

  @override
  String get libTagAiTplDialogHint =>
      'Напр.: аніме, кемпінг-влоги, наукова фантастика…';

  @override
  String get libTagAiTplGenerating => 'Генерація…';

  @override
  String get libTagAiTplGenAndMerge => 'Створити й додати';

  @override
  String get libSrcPasswordSavedKeep => 'Пароль (збережено, порожньо — лишити)';

  @override
  String get libSrcPasswordKeepOrig => 'Пароль (порожньо — лишити попередній)';

  @override
  String get libSrcPasswordKeep => 'Пароль (порожньо — лишити)';

  @override
  String get libSrcPasswordOptional => 'Пароль (необов’язк.)';

  @override
  String get libSrcNeedHost => 'Вкажіть хост або IP-адресу';

  @override
  String get libSrcFetchingShares => 'Отримання списку спільних тек…';

  @override
  String get libSrcNoSharesFound =>
      'Підключено, але спільних тек не знайдено — введіть уручну';

  @override
  String libSrcSharesFound(String count) {
    return 'Знайдено спільних тек: $count';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host (тек: $count)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Вибрано теку: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return 'Вибрано тек ($count): $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Не вдалося отримати теки: $error';
  }

  @override
  String get libSrcFetchingExports => 'Отримання списку експортів NFS…';

  @override
  String get libSrcNoExportsFound =>
      'Підключено, але експортів не знайдено — введіть шлях (напр. /volume1/video)';

  @override
  String libSrcExportsFound(String count) {
    return 'Знайдено експортів: $count';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Експорт NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Вибрано експорт: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Не вдалося отримати експорти: $error';
  }

  @override
  String get libSrcNeedHostAndExport => 'Вкажіть хост і шлях експорту';

  @override
  String get libSrcNeedExportPath => 'Вкажіть або виберіть шлях експорту';

  @override
  String get libSrcTestingNfs => 'Перевірка NFS…';

  @override
  String get libSrcTestNfsOk => 'Підключено: експорт NFS доступний';

  @override
  String libSrcTestFailed(String error) {
    return 'Помилка підключення: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Вкажіть адресу WebDAV';

  @override
  String get libSrcTestingWebDav => 'Перевірка WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'Диск WebDAV';

  @override
  String get libSrcTestWebDavOk => 'Підключено: каталог WebDAV доступний';

  @override
  String get libSrcCloudGuideTitle => 'Підключення 115 / Quark / Aliyun Drive';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Запустіть OpenList (AList) або CloudDrive2 на ПК, NAS чи роутері та увійдіть у хмарний диск.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Увімкніть WebDAV (в OpenList рекомендовано «302 Redirect» для прямого потоку).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Вкажіть тут http://IP:порт/dav і логін/пароль WebDAV, перевірте з’єднання та збережіть.';

  @override
  String get libSrcCloudGuideNote =>
      'Примітка: офіційний API 115 призупинено — WebDAV зараз найстабільніший варіант.';

  @override
  String get libSrcNeedHostAndShare => 'Вкажіть хост і виберіть спільну теку';

  @override
  String get libSrcTestingConn => 'Перевірка підключення…';

  @override
  String get libSrcTestSmbOk => 'Підключено: спільна тека доступна';

  @override
  String get libSrcWebDemoDir => 'Демо-тека Web';

  @override
  String get libSrcPickLocalDirTitle => 'Вибрати локальну теку';

  @override
  String get libSrcDefaultLocalFolder => 'Локальна тека';

  @override
  String get libSrcDefaultLocalDirName => 'Локальний каталог';

  @override
  String get libSrcDefaultFeedName => 'Мережева підписка';

  @override
  String get libSrcNeedNfsExport => 'Вкажіть або виберіть експорт NFS';

  @override
  String get libSrcNeedSmbShare => 'Вкажіть або виберіть спільну теку';

  @override
  String get libSrcEditLocalTitle => 'Змінити локальну теку';

  @override
  String get libSrcEditNetworkTitle => 'Змінити мережеве джерело';

  @override
  String get libAddLocalDir => 'Додати теку';

  @override
  String get libAddNetworkResource => 'Додати мережу';

  @override
  String get libSrcAddTitle => 'Додати джерело';

  @override
  String get libSrcLocalFolderSeg => 'Локальна тека';

  @override
  String get libSrcProtocolLabel => 'Протокол';

  @override
  String get libSrcProtoWebDav => 'WebDAV (вкл. хмари)';

  @override
  String get libSrcProtoFeed => 'Підписка M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'Назва (необов’язк.)';

  @override
  String get libSrcWebDavUrlLabel => 'Адреса WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'Логін (необов’язк.)';

  @override
  String get libSrcCloudHintTitle => 'Дивитися 115 / Quark / Aliyun / Baidu?';

  @override
  String get libSrcCloudGuideBtn => 'Інструкція';

  @override
  String get libSrcCloudHintSub =>
      'Змонтуйте через OpenList / AList / CloudDrive2 як WebDAV (із підтримкою 302).';

  @override
  String get libSrcOpenListName => 'Диск OpenList';

  @override
  String get libSrcCloudDrive2Name => 'Диск CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'Хост / IP *';

  @override
  String get libSrcPortLabel => 'Порт';

  @override
  String get libSrcExportPathRequiredLabel => 'Шлях експорту *';

  @override
  String get libSrcNfsExportHelper =>
      'На NAS увімкніть insecure; для видалення потрібні права rw';

  @override
  String get libSrcBrowseBtn => 'Огляд';

  @override
  String get libSrcSubdirOptionalLabel => 'Підтека (необов’язк.)';

  @override
  String get libSrcFeedUrlLabel => 'URL підписки';

  @override
  String get libSrcFeedFormatLabel => 'Формат';

  @override
  String get libSrcFeedFormatAuto => 'Авто (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'Список M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON / AppleCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (необов’язк.)';

  @override
  String get libSrcAllLocalVideosChip => 'Усі відео пристрою';

  @override
  String get libSrcLocalLibraryShort => 'Локальна бібліотека';

  @override
  String get libSrcDirPathLabel => 'Шлях до теки';

  @override
  String get libSrcPickBtn => 'Вибрати';

  @override
  String get libSrcSmbUserLabel => 'Логін (порожньо — анонімно)';

  @override
  String get libSrcShareRequiredLabel => 'Спільна тека *';

  @override
  String get libSrcShareHint => 'movies або «Огляд»';

  @override
  String get libSrcShareHelper =>
      'Через «Огляд» можна вибрати кілька тек (без /)';

  @override
  String get libSrcMultiShareRootHelper =>
      'При виборі кількох тек скануються їхні корені';

  @override
  String get libSrcDomainOptionalLabel => 'Домен / група (необов’язк.)';

  @override
  String get libSrcTestConnBtn => 'Перевірити';

  @override
  String get libSrcSaveAndScanBtn => 'Зберегти й сканувати';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Спільні теки ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return 'Вибрано $selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'ОК ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Демо-медіатека Web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return ' (офлайн джерел: $count)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return 'Оброблено відео (ШІ): $count';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Помилка аналізу: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return 'Закешовано відео: $count';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Помилка кешування: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return 'Очищено кеш-файлів: $count';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return 'Відновлено відео: $count';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'Відновлено з кошика: $count';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return 'Відновлено $restored, не вдалося: $failed — перевірте теку';
  }

  @override
  String get libRestoreCancelled => 'Відновлення скасовано';

  @override
  String libRestoreFailed(String error) {
    return 'Помилка відновлення: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Видалити назавжди?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'Видалити вибрані відео ($count шт., $size) безповоротно?';
  }

  @override
  String get libPermDeleteBtn => 'Видалити назавжди';

  @override
  String libBatchDeletedPermSnack(String count) {
    return 'Видалено назавжди: $count';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return 'У кошику: $count';
  }

  @override
  String get libCleanupCancelled => 'Очищення скасовано';

  @override
  String get libDeleteSourceTitle => 'Видалити джерело';

  @override
  String libDeleteSourceBody(String name) {
    return 'Видалити «$name» із медіатеки?\nІндекс видалиться, але вихідні файли на пристрої або NAS залишаться.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'Джерело «$name» видалено';
  }

  @override
  String get libSourceEditConfig => 'Налаштувати';

  @override
  String get libSourceRescan => 'Пересканувати';

  @override
  String get libSourceSpeedTest => 'Тест швидкості';

  @override
  String get libScanCancelledNote => ' (зупинено, знайдене збережено)';

  @override
  String get libScanLimitNote => ' (досягнуто ліміту, вкажіть підтеку)';

  @override
  String libScanSkippedNote(String count) {
    return ', пропущено тек: $count';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', видалено записів: $count';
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
    return 'Готово: у «$name» знайдено $count$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Готово: у «$name» знайдено $count, очищено $removed';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Готово: у «$name» знайдено $count';
  }

  @override
  String libScanFailed(String error) {
    return 'Помилка сканування: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Доступ до всіх файлів';

  @override
  String get libAllFilesAccessBody =>
      'Для першого приховування теки потрібно один раз дозволити доступ до всіх файлів.';

  @override
  String get libAllFilesAccessGrantBtn => 'Відкрити налаштування';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'Немає доступу до всіх файлів — приховування скасовано';

  @override
  String get libMigrateLegacyTitle => 'Перенести старі приватні відео?';

  @override
  String get libMigrateLegacyBody =>
      'Після перенесення вони з’являться у медіатеці та стрічці під захистом спільного блокування додатка.';

  @override
  String libMigrateLegacyDone(String count) {
    return 'Перенесено відео: $count';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Помилка перенесення: $error';
  }

  @override
  String get libContinueBtn => 'Продовжити';

  @override
  String get libLockHideShort => 'Приховати';

  @override
  String get libIosMoveProDesc =>
      'Перенесення відео з «Фото» до приватного каталогу додатка.';

  @override
  String get libIosFilesAppName => '«Файли»';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'Відновити $count відео в $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return 'Приховати $count відео?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Після відновлення відео з’являться в $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Відео з’являться в $dest як нові елементи.';
  }

  @override
  String libIosLockBody(String size) {
    return 'Буде імпортовано ~$size, потім система запитає видалення оригіналів (торкнеться iCloud). Видалення AIxPlayer видалить приватні відео — зробіть копію.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Відновлено в $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Перенесено до приватного розділу AIxPlayer';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Не завершено, оновіть медіатеку: $error';
  }

  @override
  String get libIosLockFolderTitle => 'Приховати всю теку?';

  @override
  String get libIosLockFolderBody =>
      'Усі файли будуть перенесені з «Файлів» в AIxPlayer і видаляться разом із додатком. Зробіть копію.';

  @override
  String get libToggleFolderVisFailed => 'Не вдалося змінити видимість теки';

  @override
  String libFolderHiddenSnack(String name) {
    return 'Теку «$name» приховано (лише AIxPlayer)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return 'Тека «$name» знову видима в галереї';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Оновлено: нових відео $count';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Медіатека актуальна (усього $count)';
  }

  @override
  String get libNetRefreshFailed =>
      'Не вдалося оновити мережу — перевірте з’єднання';

  @override
  String libNetRefreshFailNote(String count) {
    return ', помилок: $count';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Мережу оновлено (усього $count$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Пошук дублікатів і очищення диска';

  @override
  String get libCleanupProDesc =>
      'Пошук дублікатів і рідкісних великих файлів доступний у Pro. Звичайне видалення і кошик безкоштовні.';

  @override
  String libCleanupFailed(String error) {
    return 'Помилка очищення: $error';
  }

  @override
  String get libIosUnknownLocalSource =>
      'Не вдалося визначити локальне джерело';

  @override
  String libIosDeletedCount(String count) {
    return 'Видалено відео: $count';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return 'Видалено $count, не вдалося: $failed (записи збережено)';
  }

  @override
  String get libLocalTrashEmpty => 'Локальний кошик порожній';

  @override
  String get libEmptyLocalTrashTitle => 'Очистити локальний кошик?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Будуть видалені всі відео в кошику ($count шт., $size). Файли у додатку не відновлюються. Скасування системного вікна зупинить очищення.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Будуть видалені всі відео в кошику ($count шт., $size). Файли у додатку не відновлюються.';
  }

  @override
  String get libConfirmEmptyBtn => 'Очистити';

  @override
  String get libEmptyTrashCancelled => 'Очищення скасовано, відео збережено';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Помилка очищення: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return 'Кошик .swipe_trash очищено ($count)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Відновлено: $title';
  }

  @override
  String get libAiSearchProName => 'ШІ-пошук за змістом';

  @override
  String get libAiSearchProDesc =>
      'Крос-бібліотечний ШІ-пошук доступний у Pro. Звичайний пошук і теги безкоштовні.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Вигляд: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Вибір вигляду медіатеки';

  @override
  String get libSortNewestShort => 'Новіші';

  @override
  String get libSortOldestShort => 'Старіші';

  @override
  String get libSortNameAscShort => 'Ім’я А–Я';

  @override
  String get libSortNameDescShort => 'Ім’я Я–А';

  @override
  String get libSortSizeDescShort => 'Більші';

  @override
  String get libSortSizeAscShort => 'Менші';

  @override
  String get libSortDurationDescShort => 'Довші';

  @override
  String get libSortDurationAscShort => 'Коротші';

  @override
  String get libSortLastPlayed => 'Недавні';

  @override
  String get libSortPlayCountDescShort => 'Популярні';

  @override
  String get libSortPlayCountAscShort => 'Рідкісні';

  @override
  String get libSortColdLargeShort => 'Великі рідкісні';

  @override
  String get libEmptyTrashIos => 'Кошик порожній';

  @override
  String get libEmptyTrashSwipe => 'Кошик (.swipe_trash) порожній';

  @override
  String get libEmptyUnwatched => 'Немає непереглянутих відео';

  @override
  String get libEmptyDisliked => 'Немає нецікавих відео';

  @override
  String get libEmptyCached => 'Немає кешованих мережевих відео';

  @override
  String libEmptySizeFilter(String range) {
    return 'Немає відео в діапазоні ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Немає відео за вибраними тегами';

  @override
  String get libEmptyNetwork =>
      'Немає мережевих відео — додайте SMB / NFS / WebDAV';

  @override
  String get libEmptyLocal =>
      'Немає локальних відео — проскануйте або додайте теку';

  @override
  String get libTagFilterSheetTitle => 'Фільтр за категоріями та тегами';

  @override
  String get libManageCatsBtn => 'Категорії';

  @override
  String get libSearchCatOrTagHint => 'Пошук категорії чи тегу…';

  @override
  String get libCatGroupSelected => 'Групу вибрано';

  @override
  String get libFilterWholeCat => 'Уся група';

  @override
  String get libCatTagFilterChip => 'Теги';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Теги ($count)';
  }

  @override
  String get libSortNewestOpt => 'Спочатку новіші';

  @override
  String get libSortOldestOpt => 'Спочатку старіші';

  @override
  String get libSortSizeDescOpt => 'За розміром (спад.)';

  @override
  String get libSortSizeAscOpt => 'За розміром (зрост.)';

  @override
  String get libSortNameAscOpt => 'За ім’ям A–Z';

  @override
  String get libSortNameDescOpt => 'За ім’ям Z–A';

  @override
  String get libSortDurationDescOpt => 'За тривалістю (спад.)';

  @override
  String get libSortDurationAscOpt => 'За тривалістю (зрост.)';

  @override
  String get libSortPlayCountDescOpt => 'Спочатку популярні';

  @override
  String get libSortPlayCountAscOpt => 'Спочатку рідкісні';

  @override
  String get libSortColdLargeOpt => 'Спочатку великі рідкісні';

  @override
  String get libCloseSortMenu => 'Закрити сортування';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first (офлайн джерел: $count)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nПоказано кешовані записи; кеш доступний для перегляду.';
  }

  @override
  String get libCheckingSourcesBtn => 'Перевірка…';

  @override
  String get libSortModeTooltip => 'Сортування';

  @override
  String get libClearFiltersBtn => 'Скинути фільтри';

  @override
  String get libRestoreToPhotosBtn => 'У «Фото»';

  @override
  String get libRestoreBtn => 'Відновити';

  @override
  String get libBatchClearCacheBtn => 'Прибрати кеш';

  @override
  String get libBatchCacheSelectedBtn => 'Кешувати';

  @override
  String get libBatchAiEnrichBtn => 'ШІ-теги';

  @override
  String get libIosMovingBanner =>
      'Перенесення та перевірка відео — не закривайте додаток';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (тап — змінити · утримання — вибрати)';
  }

  @override
  String get libSearchVideosHint => 'Пошук відео…';

  @override
  String get libClearSearchTooltip => 'Очистити пошук';

  @override
  String get libMoreActionsTooltip => 'Ще';

  @override
  String libScanAllLocalDone(String count) {
    return 'Сканування завершено: знайдено $count';
  }

  @override
  String get libMigrateLegacyMenu => 'Перенести старі приватні';

  @override
  String get libScanAllLocalMenu => 'Сканувати весь пристрій';

  @override
  String get libCacheTasksMenu => 'Завантаження та кеш';

  @override
  String get libManageSourceTooltip => 'Джерела';

  @override
  String get libFilterUnwatched => 'Не переглянуто';

  @override
  String get libFilterCached => 'У кеші';

  @override
  String get libEmptyLocalTrashTooltip => 'Очистити локальний кошик';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'WebDAV: тек $dirs · відео $videos · потоків $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return '$protocol: тек $dirs · відео $videos$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · пропущено $count';
  }

  @override
  String get libStopBtn => 'Стоп';

  @override
  String get libAddNetworkSourceBtn => 'Додати мережу';

  @override
  String get libCurrentFolderEmpty => 'У цій теці немає відео';

  @override
  String get libBackToRootBtn => 'У корінь';

  @override
  String get libFolderLockProName => 'Приховування тек';

  @override
  String get libFolderLockProDesc =>
      'Приховані теки видно лише в AIxPlayer і не потрапляють у галерею. Доступно в Pro.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Тест швидкості · $name';
  }

  @override
  String get libSpeedTestRunning =>
      'Вимірювання затримки та швидкості читання…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Затримка: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Швидкість: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Тест: $mb MB / $sec с';
  }

  @override
  String get libSpeedTestNoVideos =>
      'Немає відео для тесту пропускної здатності';

  @override
  String get libSpeedTestNoSample => 'Не вдалося виміряти швидкість читання';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Оцінка: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Помилка тесту';

  @override
  String get libSpeedTestRetestBtn => 'Повторити';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return 'Перегл.: $count';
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
