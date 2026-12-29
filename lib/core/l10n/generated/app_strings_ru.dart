// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppStringsRu extends AppStrings {
  AppStringsRu([String locale = 'ru']) : super(locale);

  @override
  String get tabFeed => 'Лента';

  @override
  String get tabLibrary => 'Медиатека';

  @override
  String get tabLocalLibrary => 'Локально';

  @override
  String get tabNetworkLibrary => 'Сеть';

  @override
  String get tabBrowser => 'Браузер';

  @override
  String get tabSettings => 'Настройки';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get sectionAppearanceLanguage => 'Оформление и язык';

  @override
  String get themeTitle => 'Тема интерфейса';

  @override
  String get languageTitle => 'Язык приложения';

  @override
  String get followSystem => 'Системный (по умолчанию)';

  @override
  String get followSystemShort => 'Системный';

  @override
  String get followSystemSubtitle =>
      'Автоподбор языка устройства; приоритет для топ-20 языков';

  @override
  String get searchLanguageHint => 'Поиск страны или языка…';

  @override
  String get languagePickerTitle => 'Выбор языка (топ-20 с вычиткой)';

  @override
  String get themeIosDark => 'iOS Тёмная';

  @override
  String get themeIosLight => 'iOS Светлая';

  @override
  String get themeObsidian => 'Кинообсидиан';

  @override
  String get themeAurora => 'Сияние';

  @override
  String get themeSakura => 'Сакура';

  @override
  String get themeCatppuccin => 'Catppuccin Мокко';

  @override
  String get themeTokyoNight => 'Ночной Токио';

  @override
  String get themeNordFrost => 'Нордический иней';

  @override
  String get themeRosePineDawn => 'Рассвет Rosé Pine';

  @override
  String get themeEverforest => 'Вечнозелёный лес';

  @override
  String get sectionPlaybackStorage => 'Удаление и кэш';

  @override
  String get deleteMoveToTrashTitle => 'В .swipe_trash (безопасно)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Можно восстановить или очистить в корзине';

  @override
  String get deletePermanentTitle => 'Удалять навсегда с подтверждением';

  @override
  String get deletePermanentSubtitle =>
      'Физическое удаление с устройства или NAS без возврата';

  @override
  String get thumbnailCacheTitle => 'Кэш обложек';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return '.nomedia · лимит $cap · занято $size MB';
  }

  @override
  String get clearCacheButton => 'Очистить';

  @override
  String get cacheClearedSnack => 'Кэш обложек очищен';

  @override
  String get sectionPrivacy => 'Приватность и защита';

  @override
  String get privacyCurtainTitle => 'Размывать и ставить на паузу в фоне';

  @override
  String get privacyCurtainSubtitle =>
      'Скрывать экран при выходе из приложения';

  @override
  String get secureScreenTitle => 'Защита от скриншотов и превью';

  @override
  String get secureScreenSubtitle =>
      'Скрывать кадр в списке недавних задач Android';

  @override
  String get appLockTitle => 'Блокировка приложения (PIN)';

  @override
  String get appLockSubtitle => 'Запрашивать код при запуске и возврате';

  @override
  String get biometricTitle => 'Вход по отпечатку / лицу';

  @override
  String get sectionAiEngine => 'ИИ-распознавание и модели';

  @override
  String get aiSubtitle =>
      'Мультимодальные модели с поддержкой изображений (локально или API) для описаний, тегов и умного поиска.';

  @override
  String get saveAndTestConnection => 'Сохранить и проверить';

  @override
  String get testingConnection => 'Проверка…';

  @override
  String get favorite => 'В избранное';

  @override
  String get favorited => 'В избранном';

  @override
  String get notInterested => 'Не интересно';

  @override
  String get undoNotInterested => 'Вернуть интерес';

  @override
  String get markedNotInterestedSnack => 'Отмечено как неинтересное';

  @override
  String get undoAction => 'Отмена';

  @override
  String get manageTags => 'Теги';

  @override
  String get tagInputHint => 'Введите теги через запятую…';

  @override
  String get addTagButton => 'Добавить';

  @override
  String get saveButton => 'Сохранить';

  @override
  String get existingTagsTitle => 'Существующие теги';

  @override
  String get enterFullscreen => 'На весь экран';

  @override
  String get exitFullscreen => 'Выйти из полного экрана';

  @override
  String get exitClearScreen => 'Выйти из чистого экрана';

  @override
  String get audioOnlyHeader => 'Аудиорежим · играет в фоне';

  @override
  String get switchToVideo => 'К видео';

  @override
  String get emptyFeedTitle => 'Пока нет видео для ленты';

  @override
  String get emptyFeedSubtitle =>
      'Добавьте локальную папку или NAS (SMB) в «Медиатеке», чтобы смотреть ленту.';

  @override
  String get scanLocalNow => 'Загрузить видео с устройства';

  @override
  String get goToLibrary => 'В медиатеку';

  @override
  String get viewsUnit => 'просм.';

  @override
  String get libraryTitle => 'Медиатека';

  @override
  String get localLibraryTitle => 'Локально';

  @override
  String get networkLibraryTitle => 'Сеть';

  @override
  String get allSources => 'Все источники';

  @override
  String get filterAll => 'Все';

  @override
  String get filterFavorites => 'Избранное';

  @override
  String get filterDisliked => 'Не интересно';

  @override
  String get filterTrash => 'Корзина';

  @override
  String get searchLibraryHint => 'Поиск по названию или тегам…';

  @override
  String get tagMatchAny => 'Любой из';

  @override
  String get tagMatchAll => 'Все теги';

  @override
  String get clearTagFilter => 'Сбросить теги';

  @override
  String get batchSelect => 'Выбрать';

  @override
  String get exitBatchSelect => 'Готово';

  @override
  String get selectAll => 'Выбрать все';

  @override
  String get deselectAll => 'Снять выбор';

  @override
  String get restoreInterested => 'Вернуть';

  @override
  String get deleteSelected => 'Удалить выбранные';

  @override
  String get autoPlayNext => 'Автовоспроизведение';

  @override
  String get autoPlayNextHint => 'Переходить к следующему видео по окончании';

  @override
  String get cleanupToTrash => 'В корзину / очистить';

  @override
  String get tagFilterLabel => 'Теги';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonConfirm => 'Подтвердить';

  @override
  String get commonSave => 'Сохранить';

  @override
  String get commonCopy => 'Копировать';

  @override
  String get commonClose => 'Закрыть';

  @override
  String get commonDelete => 'Удалить';

  @override
  String get commonEdit => 'Изменить';

  @override
  String get commonAdd => 'Добавить';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonReset => 'Сбросить';

  @override
  String get commonClear => 'Очистить';

  @override
  String get commonBack => 'Назад';

  @override
  String get commonGotIt => 'Понятно';

  @override
  String get commonUnknown => 'Неизвестно';

  @override
  String get commonEnabled => 'Вкл.';

  @override
  String get commonDisabled => 'Выкл.';

  @override
  String get commonLoading => 'Загрузка…';

  @override
  String get commonRefresh => 'Обновить';

  @override
  String get commonSearch => 'Поиск';

  @override
  String get commonMore => 'Ещё';

  @override
  String get commonOk => 'ОК';

  @override
  String get commonYes => 'Да';

  @override
  String get commonNo => 'Нет';

  @override
  String get commonNever => 'Никогда';

  @override
  String commonSeconds(String count) {
    return '$count с';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'Вечный доступ AIxPlayer Pro';

  @override
  String get proHeroSubtitle =>
      'Разовая покупка · офлайн на всех устройствах · будущие функции включены';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Активно: $tier (№ $id)';
  }

  @override
  String get proPromoBanner =>
      'Промо-цена ¥4.9 (вместо ¥24.9) на 3 месяца, лицензия навсегда.';

  @override
  String get proBenefitsTitle => 'Преимущества Pro';

  @override
  String get proBenefitVaultTitle => 'Скрытие приватных папок';

  @override
  String get proBenefitVaultSub =>
      'Записывает .nomedia: папки видны только в AIxPlayer, не в галерее';

  @override
  String get proBenefitAiTitle => 'Набор ИИ-организации и поиска';

  @override
  String get proBenefitAiSub =>
      'Автотеги по кадрам, семантический поиск, умная лента и ИИ-шаблоны';

  @override
  String get proBenefitThemesTitle => '10 тем и кастомизация';

  @override
  String get proBenefitThemesSub =>
      'Catppuccin, Tokyo Night, Nord, Rosé Pine и свои иконки избранного';

  @override
  String get proBenefitDownloadsTitle => 'Безлимитная загрузка потоков';

  @override
  String get proBenefitDownloadsSub =>
      'Без лимита 3 загрузки в день, многопоточность и докачка';

  @override
  String get proBenefitStatsTitle => 'Отчёты и очистка диска';

  @override
  String get proBenefitStatsSub =>
      'Поиск дубликатов, крупных невостребованных файлов и статистика';

  @override
  String get proBenefitPriorityTitle => 'Приоритет идей и ранний доступ';

  @override
  String get proBenefitPrioritySub =>
      'Быстрое рассмотрение пожеланий и доступ к бета-функциям';

  @override
  String get proPromoSectionTitle => 'Разовая покупка по акции';

  @override
  String get proPromoSectionSub =>
      'Акция длится 3 месяца; купленная лицензия действует бессрочно';

  @override
  String get proPromoTag => 'Акция';

  @override
  String get proPromoPermanentNote =>
      'Навсегда · после акции обычная цена ¥24.9';

  @override
  String get proPromoOriginalPrice => 'Обычно ¥24.9';

  @override
  String get proHowToBuyTitle => 'Как получить ключ';

  @override
  String get proHowToBuyStepsZh =>
      '1. Скопируйте номер официальной группы QQ ниже и подайте заявку\n2. Свяжитесь с администратором для получения ключа (AIX-...)\n3. Вставьте ключ в приложении для офлайн-активации Pro';

  @override
  String proOfficialQqGroup(String group) {
    return 'Официальная группа QQ: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'Номер группы QQ скопирован: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'Номер группы QQ $group скопирован — найдите группу в QQ';
  }

  @override
  String get proCopyQqBuyBtn => 'Скопировать QQ-группу для покупки';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Скопируйте или откройте официальный репозиторий GitHub ниже\n2. Создайте Issue, чтобы связаться с автором и запросить ключ Pro (AIX-...)\n3. Вставьте ключ в приложении для офлайн-активации всех функций Pro';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'Ссылка GitHub скопирована: $url';
  }

  @override
  String get proCopyGithubBtn => 'Скопировать GitHub для связи с автором';

  @override
  String get proEnterExistingKeyBtn => 'У меня есть ключ — активировать';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '«$feature» — функция Pro. Базовое воспроизведение, ручные теги, локальные NFO, базовые темы и 3 загрузки в день остаются бесплатными.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Акция на вечную лицензию:\n· ¥4.9 (вместо ¥24.9)\n· Действует 3 месяца, затем обычная цена';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Для получения ключа:\nГруппа QQ: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Свяжитесь на GitHub для получения ключа:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Ввести ключ';

  @override
  String get proBuyCodeBtn => 'Купить ключ';

  @override
  String get proActivateDialogTitle => 'Активация AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'Вставьте офлайн-ключ формата AIX-..., чтобы разблокировать все функции Pro без интернета.';

  @override
  String get proActivateEmptyErr =>
      'Введите ключ активации (начинается с AIX-)';

  @override
  String get proActivateInvalidErr =>
      'Ключ недействителен, истёк или имеет неверный формат';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'Активировано: $tier (№ $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Нет ключа? Акция: ¥4.9 навсегда (вместо ¥24.9, ещё 3 месяца). Вступите в группу QQ $group, чтобы получить ключ.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Нет ключа? Свяжитесь с автором на GitHub ($url), чтобы запросить вечный ключ Pro.';
  }

  @override
  String get proActivateBuyRowBtn => 'Купить ключ · преимущества и цены Pro';

  @override
  String get proClearLicenseBtn => 'Сбросить лицензию';

  @override
  String get proActivateNowBtn => 'Активировать';

  @override
  String get proTierFounder50 => 'Основатель';

  @override
  String get proTierEarly100 => 'Ранняя пташка';

  @override
  String get proTierEarly300 => 'Ранний доступ Pro';

  @override
  String get proTierEarly500 => 'Первопроходец Pro';

  @override
  String get proTierDefault => 'Pro навсегда';

  @override
  String get speedQualityLatencyOnly => 'Проверена только задержка';

  @override
  String get speedQualityUltra => 'Ультра (4K без буферизации)';

  @override
  String get speedQualitySmooth => 'Плавно (1080p / 4K)';

  @override
  String get speedQualityGood => 'Хорошо (1080p)';

  @override
  String get speedQualitySlow => 'Медленно (возможны лаги)';

  @override
  String get cacheStrategyInstant => 'Сразу';

  @override
  String get cacheStrategyBalanced => 'Баланс';

  @override
  String get cacheStrategyDeepWatch => 'После просмотра (по умолч.)';

  @override
  String get cacheStrategyDisabled => 'Без кэша';

  @override
  String get cacheStrategyInstantDesc =>
      'Кэшировать целиком с начала — удобно при быстром Wi-Fi';

  @override
  String get cacheStrategyBalancedDesc =>
      'Кэшировать после ≥ 5 с или ≥ 30% просмотра';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Кэшировать после ≥ 15 с или ≥ 60% — экономит место';

  @override
  String get cacheStrategyDisabledDesc =>
      'Только поток, без сохранения во временный кэш';

  @override
  String get cacheRetention1Day => '1 день';

  @override
  String get cacheRetention3Days => '3 дня';

  @override
  String get cacheRetention7Days => '7 дней (по умолч.)';

  @override
  String get cacheRetention30Days => '30 дней';

  @override
  String get cacheRetentionForever => 'Навсегда';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (по умолч.)';

  @override
  String get cacheTriggerAuto => 'Автокэш';

  @override
  String get cacheTriggerManual => 'Вручную';

  @override
  String get cachePausedDownload => 'Загрузка на паузе';

  @override
  String get cacheCanceledDownload => 'Загрузка отменена';

  @override
  String get aiModeStrict => 'Только существующие';

  @override
  String get aiModePreferExisting => 'Существующие + минимум новых';

  @override
  String get aiModeFree => 'Свободно';

  @override
  String get aiModeStrictDesc =>
      'Использовать только заданные теги из выбранных категорий; новые не создавать.';

  @override
  String get aiModePreferExistingDesc =>
      'Предпочитать имеющиеся категории и теги, добавляя 1–2 новых при необходимости.';

  @override
  String get aiModeFreeDesc =>
      'ИИ свободно создаёт теги на основе кадров и названия.';

  @override
  String get portraitAutoClear1s => '1 с';

  @override
  String get portraitAutoClear3s => '3 с (по умолч.)';

  @override
  String get portraitAutoClear5s => '5 с';

  @override
  String get portraitAutoClear10s => '10 с';

  @override
  String get portraitAutoClearNever => 'Никогда';

  @override
  String get favIconHeart => 'Сердце';

  @override
  String get favIconStar => 'Звезда';

  @override
  String get favIconBookmark => 'Закладка';

  @override
  String get favIconDiamond => 'Алмаз';

  @override
  String get favIconSparkle => 'Искра';

  @override
  String get favIconCustom => 'Своя иконка';

  @override
  String get favIconHidden => 'Скрыта';

  @override
  String get edgeSpeedTiered => 'Шкала уровней (реком.)';

  @override
  String get edgeSpeedCapsule => 'Капсула';

  @override
  String get edgeSpeedTieredDesc =>
      'Чётко видны 2x / 1.5x / 1.25x / 1x / 0.75x — удобно вслепую';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Узкая полупрозрачная капсула, исчезает через 1 с';

  @override
  String get edgeActionVariableSpeed => 'Шкала скоростей';

  @override
  String get edgeActionFixed2xLock => 'Фикс. 2x (фиксация свайпом)';

  @override
  String get edgeActionMenu => 'Меню плеера';

  @override
  String get edgeActionDeleteSlide => 'Удалить (свайп для подтверждения)';

  @override
  String get edgeActionFixed2xLockShort => 'Фикс. 2x';

  @override
  String get edgeActionMenuShort => 'Меню';

  @override
  String get edgeActionDeleteSlideShort => 'Свайп-удаление';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Удержание открывает 5 скоростей; проведите вверх/вниз и отпустите';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Удерживайте для 2x, потяните к замку для фиксации; отпустив на месте, вернёте скорость';

  @override
  String get edgeActionMenuDesc =>
      'Открывает меню воспроизведения с любого края';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Удержание показывает пузырь удаления; проведите внутрь и отпустите для удаления';

  @override
  String get videoFitContain => 'Вписать';

  @override
  String get videoFitCover => 'Заполнить';

  @override
  String get videoFitFill => 'Растянуть';

  @override
  String get libBrowseFolder => 'Папки';

  @override
  String get libBrowseGrid2 => 'Сетка (2 колонки)';

  @override
  String get libBrowseGrid3 => 'Сетка (3 колонки)';

  @override
  String get libBrowseList => 'Список';

  @override
  String get feedSourceAll => 'Все видео';

  @override
  String get feedSourceLocalOnly => 'Только локально';

  @override
  String get feedSourceNetworkOnly => 'Только сеть';

  @override
  String get feedSourceCustom => 'Свой выбор';

  @override
  String get feedSourceAllDesc => 'Смешивать все локальные и сетевые видео';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Только видео с устройства и локальных папок';

  @override
  String get feedSourceNetworkOnlyDesc => 'Только SMB / WebDAV / подписки';

  @override
  String get feedSourceCustomDesc => 'Только отмеченные источники';

  @override
  String get netThumbAlways => 'Всегда извлекать';

  @override
  String get netThumbCachedOnly => 'По требованию (реком.)';

  @override
  String get netThumbDisabled => 'Отключить обложки';

  @override
  String get netThumbAlwaysDesc =>
      'Автоматически извлекать кадры для видимых сетевых видео';

  @override
  String get netThumbCachedOnlyDesc =>
      'Не тянуть поток в списке; сохранять обложку после кэша/загрузки или 3 с просмотра';

  @override
  String get netThumbDisabledDesc =>
      'Не извлекать сетевые обложки, показывать заглушку';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (по умолч.)';

  @override
  String get iosDestAsk => 'Спрашивать каждый раз';

  @override
  String get iosDestAskDesc =>
      'Выбирать место сохранения перед каждой загрузкой';

  @override
  String get iosDestPhotos => 'Фото';

  @override
  String get iosDestPhotosDesc =>
      'Сохранять прямо в системную медиатеку «Фото»';

  @override
  String get iosDestFiles => 'Файлы · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Только в папке приложения, без добавления в «Фото»';

  @override
  String get iosDestPrivate => 'Только в AIxPlayer';

  @override
  String get iosDestPrivateDesc =>
      'В приватном каталоге; удалится вместе с приложением';

  @override
  String get iosDestDialogTitle => 'Куда сохранять загрузку';

  @override
  String get iosDestRemember => 'Запомнить выбор';

  @override
  String get dupReasonFingerprint => 'Размер и отпечаток файла совпадают';

  @override
  String get dupReasonNameSize => 'Имя и размер файла совпадают';

  @override
  String get dupReasonSimilarTitle =>
      'Похожее название (возможно, другое качество или копия)';

  @override
  String get updateErrRateLimited =>
      'Слишком частые запросы к GitHub, повторите позже';

  @override
  String updateErrHttp(String code) {
    return 'Ошибка проверки (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Не удалось прочитать номер версии';

  @override
  String get updateErrTimeout => 'Тайм-аут: возможно, нет доступа к GitHub';

  @override
  String get updateErrParse => 'Не удалось разобрать данные о версии';

  @override
  String get updateErrNetwork => 'Ошибка сети при обращении к GitHub';

  @override
  String get updateUnknownVersion => 'Неизвестная версия';

  @override
  String get updateDlUnsupported =>
      'Загрузка APK внутри приложения не поддерживается на этой платформе';

  @override
  String get updateDlUnsupportedWeb => 'Загрузка APK не поддерживается в Web';

  @override
  String updateDlFailedHttp(String code) {
    return 'Ошибка загрузки (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'Скачанный файл пуст';

  @override
  String get updateDlCanceled => 'Загрузка отменена';

  @override
  String get privacyBiometricReason =>
      'Подтвердите отпечаток или лицо, чтобы разблокировать AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer заблокирован';

  @override
  String get privacyLockSubtitle => 'Введите PIN или используйте биометрию';

  @override
  String get privacyPinHint => 'Введите PIN';

  @override
  String get privacyPinWrong => 'Неверный PIN, попробуйте снова';

  @override
  String get privacyUnlockBtn => 'Разблокировать';

  @override
  String get privacyBiometricBtn => 'Биометрия';

  @override
  String get privacyVaultUnavailableWeb =>
      'Скрытие папок недоступно в Web-режиме';

  @override
  String get defaultLocalSourceName => 'Медиатека устройства (по умолч.)';

  @override
  String get defaultBrowserDownloadTag => 'Из браузера';

  @override
  String get folderHideInvalidPath => 'Неверный путь к папке';

  @override
  String get folderHideWebUnsupported =>
      'Скрытие от галереи недоступно в Web-режиме';

  @override
  String get folderHideSimulated =>
      'Отмечено как скрытое (симуляция на немобильной ОС)';

  @override
  String get folderUnhideDone => 'Папка снова видна';

  @override
  String get folderHideCleared => 'Статус скрытия очищен';

  @override
  String get folderHideNoNativeResult => 'Нет ответа от нативного канала';

  @override
  String get folderHideIosHint =>
      'В iOS .nomedia не поддерживается — включите блокировку приложения (Face ID) в «Настройках»';

  @override
  String get folderHideRecorded => 'Скрытая папка сохранена';

  @override
  String get folderUnhideRecorded => 'Скрытие папки снято';

  @override
  String get folderHideFailed => 'Не удалось изменить видимость папки';

  @override
  String llmTestConnected(String code) {
    return 'Подключено (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Ошибка ответа сервера: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Ошибка подключения: $error';
  }

  @override
  String get errNetworkOpenStream => 'Не удалось открыть сетевой видеопоток';

  @override
  String get errNetworkEmptyStream => 'Пустой видеопоток';

  @override
  String errSmbConnectFailed(String detail) {
    return 'Ошибка SMB: $detail';
  }

  @override
  String get errSmbAuthFailed => 'Ошибка входа SMB: проверьте логин и пароль';

  @override
  String get errSmbShareNotFound => 'Общая папка SMB не найдена';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'Ошибка WebDAV: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'Ошибка входа WebDAV: проверьте учётные данные';

  @override
  String get errWebdavNotFound => 'Путь WebDAV не найден (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'Ошибка NFS: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'Ошибка монтирования NFS: проверьте путь и права';

  @override
  String get errSourceTimeout => 'Тайм-аут: проверьте сеть или адрес сервера';

  @override
  String errGenericFailed(String detail) {
    return 'Ошибка: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Поиск Bing';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Закладка удалена';

  @override
  String get brwBookmarkAdded => 'Добавлено в закладки';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Добавлено в папку «$folder»';
  }

  @override
  String get brwSniffedTag => 'Из сниффера';

  @override
  String get brwSniffedSourceName => 'Найденные видео (браузер)';

  @override
  String get brwSavedToNetworkLib => 'Сохранено в «Медиатека → Сеть»';

  @override
  String get brwDailyLimitTitle => 'Дневной лимит загрузок исчерпан';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'В бесплатной версии доступно $limit загрузки в день (использовано $usedToday/$limit), сброс в 0:00. Онлайн-просмотр и сохранение в сетевую медиатеку безлимитны. Pro снимает ограничения.';
  }

  @override
  String get brwViewProBenefits => 'Узнать о Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Загрузка в $target…';
  }

  @override
  String get brwViewProgress => 'Прогресс';

  @override
  String brwDownloadedTo(String target) {
    return 'Сохранено в $target';
  }

  @override
  String get brwPlayNow => 'Смотреть';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Загрузка прервана (можно докачать в задачах): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Экспорт закладок Chrome';

  @override
  String get brwBookmarksExported =>
      'Закладки экспортированы (совместимы с Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml => 'HTML закладок скопирован в буфер';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Импорт закладок Chrome / Edge (HTML)';

  @override
  String get brwImportNoValidBookmarks => 'Действительные закладки не найдены';

  @override
  String brwBookmarksImportedCount(String count) {
    return 'Импортировано закладок: $count';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Закладки ($count)';
  }

  @override
  String get brwImportBtn => 'Импорт';

  @override
  String get brwExportChromeBtn => 'Экспорт Chrome';

  @override
  String brwAllCount(String count) {
    return 'Все ($count)';
  }

  @override
  String get brwUngrouped => 'Без папки';

  @override
  String get brwBookmarksEmpty =>
      'Закладок нет — нажмите звёздочку в адресной строке';

  @override
  String get brwBookmarkFolderEmpty => 'В этой папке нет закладок';

  @override
  String get brwMoveFolderTooltip => 'Переместить в папку';

  @override
  String brwHistorySheetTitle(String count) {
    return 'История ($count)';
  }

  @override
  String get brwClearAll => 'Очистить всё';

  @override
  String get brwHistoryEmpty => 'История пуста';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Ошибка Eruda: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Сначала откройте страницу для запуска скрипта';

  @override
  String brwScriptRanOnPage(String name) {
    return 'Скрипт «$name» запущен на странице';
  }

  @override
  String get brwHome => 'Главная';

  @override
  String get brwHomeSearchHint => 'Поиск или URL';

  @override
  String get brwGoTooltip => 'Перейти';

  @override
  String get brwFrequentSites => 'Частые сайты';

  @override
  String get brwMyBookmarks => 'Мои закладки';

  @override
  String get brwManageExport => 'Управление / экспорт';

  @override
  String get brwNavBack => 'Назад';

  @override
  String get brwNavForward => 'Вперёд';

  @override
  String get brwStopLoading => 'Остановить';

  @override
  String get brwMenuTooltip => 'Меню браузера';

  @override
  String get brwMenuBookmarks => 'Закладки';

  @override
  String get brwMenuHistory => 'История';

  @override
  String get brwMenuDownloads => 'Загрузки';

  @override
  String get brwMenuUserscripts => 'Скрипты Via';

  @override
  String get brwAdblockOn => 'Адблок: вкл.';

  @override
  String get brwAdblockOff => 'Адблок: выкл.';

  @override
  String get brwAddBookmark => 'В закладки';

  @override
  String get brwReloadPage => 'Обновить';

  @override
  String get brwBackToHome => 'На главную';

  @override
  String get brwAddressBarHint => 'Введите URL или запрос';

  @override
  String get brwUnbookmarkTooltip => 'Убрать из закладок';

  @override
  String get brwBookmarkTooltip => 'Добавить в закладки';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Загрузка ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Загрузка ($count): $title · $size';
  }

  @override
  String get brwView => 'Открыть';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Ошибка загрузки: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'На главную';

  @override
  String brwFoundVideosCount(String count) {
    return 'Найдено видео: $count';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return 'Перехвачено видео: $count';
  }

  @override
  String get brwProbingDurationSize => 'Определение длительности и размера…';

  @override
  String get brwNoSniffedVideos => 'Видео для загрузки не найдены';

  @override
  String get brwRenameFileTooltip => 'Переименовать';

  @override
  String get brwProbing => 'Проверка…';

  @override
  String brwVariantHighest(String label) {
    return '$label (макс.)';
  }

  @override
  String get brwPlay => 'Смотреть';

  @override
  String get brwDownload => 'Скачать';

  @override
  String get brwCustomFileNameTitle => 'Имя файла';

  @override
  String get brwDownloadFileNameLabel => 'Имя файла (без расширения)';

  @override
  String get brwSelectedFileEmpty => 'Выбранный файл пуст';

  @override
  String brwScriptImported(String name) {
    return 'Скрипт импортирован: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Ошибка импорта: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Скрипты Via / UserScript ($count)';
  }

  @override
  String get brwErudaTitle => 'Отладчик страниц (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Загружается с CDN по требованию, добавляет плавающую кнопку';

  @override
  String get brwRun => 'Запуск';

  @override
  String get brwPasteUserscriptLabel =>
      'Вставьте JS-скрипт (поддерживается // ==UserScript==)';

  @override
  String get brwImportFile => 'Из файла';

  @override
  String get brwAddScript => 'Добавить скрипт';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Журнал консоли ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Логов пока нет (здесь появится вывод console и ошибки)';

  @override
  String get brwEditScriptTitle => 'Изменить скрипт';

  @override
  String get brwScriptNameLabel => 'Название скрипта';

  @override
  String get brwScriptMatchesLabel =>
      'Правила URL (через запятую, напр. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'JS-код';

  @override
  String get brwNameLabel => 'Название';

  @override
  String get brwFolderInputLabel =>
      'Папка (пусто — без папки, или введите новую)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Переместить закладку';

  @override
  String get brwFolderNameInputLabel => 'Название папки (пусто — без папки)';

  @override
  String get brwOpenWindowTitle => 'Открыть окно';

  @override
  String get brwCloseWindowTooltip => 'Закрыть окно';

  @override
  String get feedModeSequential => 'По порядку';

  @override
  String get feedModeListLoop => 'Повтор списка';

  @override
  String get feedModeSingleLoop => 'Повтор видео';

  @override
  String get feedModeShuffleNoRepeat => 'Случайно без повторов';

  @override
  String get feedModeSmartRecommend => 'Умные рекомендации';

  @override
  String get feedModeUnwatchedRecommend => 'Непросмотренные';

  @override
  String get feedDefaultLocalSourceName => 'Медиатека устройства (по умолч.)';

  @override
  String get feedAiNotConfiguredTitle => 'ИИ не настроен';

  @override
  String get feedAiNotConfiguredContent =>
      'Сначала настройте ИИ в разделе «Настройки»';

  @override
  String get feedAiGoToSettingsBtn => 'Настроить';

  @override
  String get feedIntroTitle => 'Подсказка';

  @override
  String get feedIntroContent =>
      '· Долгое нажатие открывает «Источники ленты» (до конкретной папки локально или на NAS), скорость, детали, яркость и громкость до 200%.\n· Удерживайте ускорение и потяните к замку внизу, чтобы зафиксировать скорость.';

  @override
  String get feedIntroDontShowAgain => 'Больше не показывать';

  @override
  String get feedIntroConfirm => 'Понятно';

  @override
  String get feedLocalCacheDeleted => 'Локальный кэш удалён';

  @override
  String get feedLocalCacheStarted => 'Кэширование запущено в фоне';

  @override
  String get feedAlreadyDownloadedPermanent => 'Видео уже сохранено навсегда';

  @override
  String get feedPromotingCacheToDownload =>
      'Перенос кэша в постоянные загрузки…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Сохранено в $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Не удалось перенести, повторите';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Постоянная загрузка в $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Продолжено с $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'Умная ИИ-лента';

  @override
  String get feedProSmartRecommendDesc =>
      'Умные рекомендации ИИ доступны в Pro. Обычные режимы, повтор и случайный порядок бесплатны.';

  @override
  String get feedProAiEnrichTitle => 'ИИ-распознавание и автотеги';

  @override
  String get feedProAiEnrichDesc =>
      'ИИ-тегирование по кадрам доступно в Pro. Ручные теги и локальные NFO остаются бесплатными.';

  @override
  String get feedCastSystemHint =>
      'Включите «Беспроводной экран / Трансляция» в настройках системы';

  @override
  String get feedAiEnriching => 'Анализ и подбор тегов…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source: создано тегов — $count';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Ошибка анализа: $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Удалить навсегда?';

  @override
  String feedDeletePermanentContent(String title) {
    return '«$title» будет удалено безвозвратно. Файлы SMB не попадают в корзину.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Удалить навсегда';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'Файл не найден, запись удалена: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Ошибка: файл отсутствует или нет прав';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Удалено навсегда: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Ошибка удаления: $error';
  }

  @override
  String get feedTrashCanceled => 'Очистка отменена, файл не перемещён';

  @override
  String feedTrashFailed(String error) {
    return 'Ошибка очистки: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'В корзине: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Не удалось отменить: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Убрано из избранного';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Медленная сеть (~$speed) — можно закэшировать';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Медленная сеть — попробуйте закэшировать видео';

  @override
  String get feedVideoLoadFailed => 'Ошибка загрузки видео';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Ошибка загрузки: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Не удаётся воспроизвести сетевое видео. Проверьте сеть и сервер';

  @override
  String get feedReloadVideo => 'Перезагрузить';

  @override
  String get feedUnlockScreenTooltip => 'Разблокировать экран';

  @override
  String get feedLockScreenTooltip => 'Заблокировать экран';

  @override
  String get feedSpeedLabel => 'Скорость';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'ИИ · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Нет доступных видео';

  @override
  String get feedSourceSummaryAll => 'Все (локально + сеть)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Свой выбор (пусто)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Свой выбор ($sources ист. · $folders папок)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Свой выбор (источников: $count)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Свой выбор: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Свой выбор: $names и ещё $count';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Корень)';

  @override
  String get feedSourceSheetTitle => 'Источники ленты';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Источники и папки ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Снять все';

  @override
  String get feedSourceNoConfigured =>
      'Источники не настроены. Отсканируйте устройство или добавьте сетевой источник в «Медиатеке».';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · все папки';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · папок: $count';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Свернуть папки';

  @override
  String get feedSourceExpandFoldersTooltip => 'Выбрать папки деревом';

  @override
  String get feedSourceCollapseAll => 'Свернуть всё';

  @override
  String get feedSourceExpandAll => 'Развернуть всё';

  @override
  String get feedSourceRestoreAllFolders => 'Все папки';

  @override
  String get feedOptFavoriteTapToCancel => 'Нажмите для отмены';

  @override
  String get feedOptNotFavorited => 'Не в избранном';

  @override
  String get feedOptAiEnrichTitle => 'ИИ-теги / метаданные';

  @override
  String get feedOptCachedDeleteTitle => 'В кэше · удалить кэш';

  @override
  String get feedOptCacheToLocalTitle => 'Кэшировать локально';

  @override
  String get feedOptCachedBadge => 'В кэше';

  @override
  String get feedOptTempCleanableBadge => 'Временный';

  @override
  String get feedOptDownloadedTitle => 'Сохранено в галерею';

  @override
  String get feedOptDownloadingTitle => 'Сохранение в галерею…';

  @override
  String get feedOptPromoteCacheTitle => 'Перенести кэш в загрузки';

  @override
  String get feedOptDownloadPermanentTitle => 'Скачать навсегда';

  @override
  String get feedOptDownloadedBadge => 'Скачано';

  @override
  String get feedOptDownloadingBadge => 'Загрузка';

  @override
  String get feedOptQuickPromoteBadge => 'Быстро';

  @override
  String get feedOptExemptCleanBadge => 'Не очищается';

  @override
  String get feedOptVideoDetailsTitle => 'О видео';

  @override
  String get feedOptVideoDetailsTrailing => 'Кодек / разр. / битрейт';

  @override
  String get feedOptBrightnessTitle => 'Яркость';

  @override
  String get feedOptResetDefault => 'Сбросить';

  @override
  String get feedOptVolumeTitle => 'Громкость';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (усил.)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'Усиление $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'Масштаб кадра';

  @override
  String get feedOptVideoZoomTitle => 'Масштаб видео';

  @override
  String get feedOptPlaybackOrderTitle => 'Порядок';

  @override
  String get feedOptCastTitle => 'Трансляция';

  @override
  String get feedOptCastTrailing => 'Настройки экрана';

  @override
  String get feedOptAudioOnlyTitle => 'Только звук';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Вкл. (нажмите чтобы выкл.)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Фоновый звук / экономия';

  @override
  String get feedOptClearScreenTitle => 'Чистый экран';

  @override
  String get feedOptRotateScreenTitle => 'Повернуть экран';

  @override
  String get feedOptClearScreenOffTrailing => 'Скрыть кнопки и текст';

  @override
  String get feedDetailsSourceLocal => 'Локальная медиатека';

  @override
  String get feedDetailsSourceSmb => 'SMB (локальная сеть)';

  @override
  String get feedDetailsSourceWebdav => 'WebDAV';

  @override
  String get feedDetailsSourceNfs => 'NFS (локальная сеть)';

  @override
  String get feedDetailsSourceRemoteFeed => 'Подписка / поток';

  @override
  String get feedDetailsSourceScript => 'Расширение';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Видео $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Аудио $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Название';

  @override
  String get feedDetailsFieldContainer => 'Контейнер';

  @override
  String get feedDetailsFieldVideoCodec => 'Видеокодек';

  @override
  String get feedDetailsFieldAudioCodec => 'Аудиокодек';

  @override
  String get feedDetailsFieldResolution => 'Разрешение';

  @override
  String get feedDetailsFieldFps => 'Кадры/с';

  @override
  String get feedDetailsFieldBitrate => 'Битрейт';

  @override
  String get feedDetailsFieldDuration => 'Длительность';

  @override
  String get feedDetailsFieldSize => 'Размер';

  @override
  String get feedDetailsFieldSource => 'Источник';

  @override
  String get feedDetailsFieldPath => 'Путь / адрес';

  @override
  String get feedSpeedPickerTitle => 'Скорость';

  @override
  String get feedSpeedNormal1x => '1.0x обычная';

  @override
  String get feedZoomRestoredToast => 'Масштаб сброшен';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Зум $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Скорость 1x';

  @override
  String get feedSpeedLocked2xToast => 'Зафиксировано 2x';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Скорость: $speed';
  }

  @override
  String get feedZoomResetButton => 'Сброс';

  @override
  String get feedDeleteReleaseConfirm => 'Отпустите для удаления';

  @override
  String get feedDeleteSlideInHint => 'Сюда для удаления';

  @override
  String get feedSpeedReleaseRestore1x => 'Отпустите для 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Отпустите для фиксации 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'Потяните вниз для фиксации 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Вверх/вниз · отпустите: $speed';
  }

  @override
  String get setFavIconTitle => 'Иконка избранного';

  @override
  String get setFavIconBuiltinSection => 'Встроенные иконки';

  @override
  String get setFavIconCustomSection => 'Своя иконка';

  @override
  String get setFavIconCustomFeatureName => 'Своя иконка избранного';

  @override
  String get setFavIconCustomProDesc =>
      'Загрузка своей картинки доступна в Pro. Встроенные иконки бесплатны.';

  @override
  String get setFavIconWebUnsupported =>
      'Импорт изображений недоступен в Web-режиме';

  @override
  String get setFavIconPickerTitle => 'Выбрать иконку избранного';

  @override
  String get setFavIconImportedSnack => 'Своя иконка импортирована и применена';

  @override
  String get setFavIconImportRowTitle => 'Импорт из галереи (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Иконка установлена — нажмите, чтобы заменить';

  @override
  String get setFavIconImportEmptySub => 'Рекомендуется PNG с прозрачным фоном';

  @override
  String get setFavIconClearRestore => 'Удалить свою иконку и сбросить';

  @override
  String get setFavIconDisplayModeSection => 'Режим отображения';

  @override
  String get setFavIconHiddenSub =>
      'Скрыть иконку на видео; статус виден в меню, двойной тап переключает с подсказкой';

  @override
  String get setGestureTitle => 'Жесты';

  @override
  String get setGesturePortraitSection => 'Вертикальный режим';

  @override
  String get setGestureLandscapeSection => 'Горизонтальный полный экран';

  @override
  String get setGestureVerticalSection =>
      'Вертикальный свайп (левые/правые 1/4)';

  @override
  String get setGestureLeftBrightnessTitle => 'Яркость свайпом слева';

  @override
  String get setGestureLeftBrightnessSub =>
      'Вверх/вниз в левой четверти экрана (5%–100%)';

  @override
  String get setGestureRightVolumeTitle => 'Громкость свайпом справа';

  @override
  String get setGestureRightVolumeSub =>
      'Вверх/вниз в правой четверти экрана (0%–200%)';

  @override
  String get setGestureEdgeSection =>
      'Удержание краёв (классика · левая/правая 1/4)';

  @override
  String get setGestureLeftEdgeTitle => 'Удержание слева';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Действие при удержании слева';

  @override
  String get setGestureRightEdgeTitle => 'Удержание справа';

  @override
  String get setGestureRightEdgeSheetTitle => 'Действие при удержании справа';

  @override
  String get setGestureQuickBothVariable => 'Шкала с обеих сторон';

  @override
  String get setGestureQuickBothFixed2x => '2x с обеих сторон';

  @override
  String get setGestureSpeedBarSection => 'Вид шкалы скорости';

  @override
  String get setGestureClassicTitle => 'Классические жесты';

  @override
  String get setGestureClassicSub =>
      'Тап: пауза · двойной: избранное · удержание: меню';

  @override
  String get setGestureDouyinTitle => 'Стиль коротких видео';

  @override
  String get setGestureDouyinSub =>
      'Тап: скрыть UI · двойной: пауза · удержание: скорость';

  @override
  String get setVideoFitTitle => 'Масштаб и заполнение';

  @override
  String get setVideoFitLandscapeSection => 'Горизонтально (реком.: заполнить)';

  @override
  String get setVideoFitPortraitSection => 'Вертикально (реком.: вписать)';

  @override
  String get setVideoFitContainTitle => 'Вписать (оригинальные пропорции)';

  @override
  String get setVideoFitContainSub =>
      'Весь кадр виден целиком; возможны чёрные полосы';

  @override
  String get setVideoFitCoverTitle => 'Заполнить (обрезка по краям)';

  @override
  String get setVideoFitCoverSub =>
      'Без чёрных полос, с небольшой обрезкой краёв';

  @override
  String get setVideoFitFillTitle => 'Растянуть (на весь экран)';

  @override
  String get setVideoFitFillSub => 'Без обрезки, возможны искажения пропорций';

  @override
  String get setNetFeedTitle => 'Подписки и WebDAV';

  @override
  String get setNetFeedSavedSnack => 'Настройки подписок и WebDAV сохранены';

  @override
  String get setNetFeedIntro =>
      'Глобальные заголовки и интервал обновления для M3U/JSON и потоков. Каждый источник может переопределить их.';

  @override
  String get setNetFeedUaLabel => 'User-Agent по умолчанию (необяз.)';

  @override
  String get setNetFeedRefererLabel => 'Referer по умолчанию (необяз.)';

  @override
  String get setNetFeedRefreshTitle => 'Автообновление подписок';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Проверять каждые $hours ч';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours ч';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days дн.';
  }

  @override
  String get setNetCacheTitle => 'Сетевой кэш';

  @override
  String get setNetCacheThumbClearedSnack => 'Кэш обложек очищен';

  @override
  String get setNetCacheClearedSnack => 'Сетевой видеокэш очищен';

  @override
  String get setNetCacheStrategySheetTitle => 'Стратегия кэширования';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'Извлечение сетевых обложек';

  @override
  String get setNetCacheRetentionSheetTitle => 'Срок хранения кэша';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Лимит кэша обложек';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Папки превью обновлены — пересканируйте сеть';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Лимит объёма кэша';

  @override
  String get setNetCacheIosLocTitle => 'Место загрузки на iOS';

  @override
  String get setNetCacheStorageSection => 'Объём и очистка';

  @override
  String get setNetCacheUsageTitle => 'Занято видеокэшем';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return '$size (видео: $count) · лимит $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Задачи кэша и загрузок';

  @override
  String setNetCacheTasksActive(String count) {
    return 'Активно: $count';
  }

  @override
  String get setNetCacheTasksViewList => 'Список';

  @override
  String get setNetCachePolicySection => 'Правила автокэша и хранения';

  @override
  String get setNetCacheStrategyTitle => 'Когда кэшировать';

  @override
  String get setNetCacheRetentionTitle => 'Хранение кэша';

  @override
  String get setNetCacheMaxSizeTitle => 'Лимит кэша';

  @override
  String get setNetCacheThumbPolicyTitle => 'Обложки сетевых видео';

  @override
  String get setNetCacheSidecarTitle => 'Готовые превью с NAS';

  @override
  String get setNetCacheSidecarSub =>
      'Искать одноимённые картинки рядом и в папках превью перед извлечением кадра';

  @override
  String get setNetCacheRemoteFolderTitle => 'Папки превью';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'Занято: $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Имена папок через запятую. При сканировании проверяются одноимённые JPG/PNG/WebP в той же и указанных папках.';

  @override
  String get setNetCacheRestoreDefault => 'По умолчанию';

  @override
  String get setPlaybackTitle => 'Воспроизведение и экран';

  @override
  String get setPlaybackImmersiveSection => 'Полное погружение';

  @override
  String get setPlaybackImmersiveTitle => 'Скрывать строку состояния';

  @override
  String get setPlaybackImmersiveSub =>
      'Прятать время и заряд при просмотре; свайп сверху временно покажет их';

  @override
  String get setPlaybackAutoClearSection => 'Автоскрытие UI (классика)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Скрывать элементы интерфейса после бездействия; тап по экрану вернёт их.';

  @override
  String get setPlaybackAutoClearCustomChip => 'По таймеру';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Задержка скрытия';

  @override
  String get setPlaybackAutoClearDelayHint => 'Напр.: 3';

  @override
  String get setPlaybackSecondsSuffix => 'с';

  @override
  String get setPlaybackAutoClearDelayHelper => 'От 1 до 600 с (по умолч. 3 с)';

  @override
  String get setPlaybackHideBottomBarTitle => 'Скрывать нижнюю панель в ленте';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Прятать 4 вкладки в ленте без мерцания при листании';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Показ нижней панели';

  @override
  String get setPlaybackWakeBackOnly => 'Только кнопка «Назад»';

  @override
  String get setPlaybackWakeTapOrBack => 'Тап / кнопка «Назад»';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Тап ставит паузу без показа вкладок; панель открывается только кнопкой «Назад».';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Панель показывается по тапу или кнопке «Назад».';

  @override
  String get setPlaybackAutoResumeSection => 'Автопродолжение';

  @override
  String get setPlaybackAutoResumeTitle => 'Запоминать позицию';

  @override
  String get setPlaybackAutoResumeSub =>
      'Открывать видео с последнего места просмотра';

  @override
  String get setPlaybackResumeMinLabel => 'Мин. длительность для продолжения';

  @override
  String get setPlaybackMinutesSuffix => 'мин';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 — без ограничения (по умолч. ≥ 3 мин)';

  @override
  String get setPlaybackResumeToastTitle => 'Подсказка при продолжении';

  @override
  String get setPlaybackResumeToastSub =>
      'Показывать в углу «Продолжено с XX:XX»';

  @override
  String get setPlaybackResumeSafeRule =>
      'Правило: срабатывает при просмотре ≥ 10 с и остатке ≥ 15 с (прогресс < 95%).';

  @override
  String get setPlaybackInfoSection => 'Подсказки на экране';

  @override
  String get setPlaybackResBadgeTitle => 'Показывать разрешение';

  @override
  String get setPlaybackResBadgeSub =>
      'При старте или смене видео показать разрешение (напр. 1920 x 1080) на 3 с';

  @override
  String get setPlaybackZoomResetTitle => 'Кнопка сброса зума';

  @override
  String get setPlaybackZoomResetSub =>
      'Показывать кнопку «Сброс» после масштабирования; двойной тап двумя пальцами работает всегда';

  @override
  String get setPlaybackVisualSection => 'Экран и иконки';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Верт.: $portrait · Полный: $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'Ссылка скопирована, откройте её в браузере';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Доступна версия $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Текущая версия: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Вышла новая версия. Установите поверх — медиатека, теги и закладки сохранятся.';

  @override
  String get setUpdateIgnoreBtn => 'Пропустить';

  @override
  String get setUpdateLaterBtn => 'Позже';

  @override
  String get setUpdateNowBtn => 'Обновить';

  @override
  String get setUpdateCheckFailedTitle => 'Не удалось проверить обновления';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nПовторите позже или скачайте пакет на зеркале / GitHub Releases, а также в группе QQ.';
  }

  @override
  String get setUpdateGithubDlBtn => 'Скачать с GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'Зеркало';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'Не удалось открыть установщик — скачайте пакет через браузер.';

  @override
  String get setUpdateDownloadingPct => 'Загрузка…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Загрузка $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Нужно разрешение на установку';

  @override
  String get setUpdateDlFailedTitle => 'Ошибка загрузки обновления';

  @override
  String get setUpdateNeedsPermBody =>
      'Пакет загружен.\n\nРазрешите «AIxPlayer» установку из неизвестных источников в настройках системы, затем нажмите «Повторить установку».';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nМожно также открыть страницу загрузки в браузере.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Ошибка сети';

  @override
  String get setUpdateRetryInstallBtn => 'Повторить установку';

  @override
  String get setStatsTitle => 'Статистика и предпочтения';

  @override
  String get setStatsPeriodDay => 'День';

  @override
  String get setStatsPeriodWeek => 'Неделя';

  @override
  String get setStatsPeriodMonth => 'Месяц';

  @override
  String get setStatsPeriodYear => 'Год';

  @override
  String get setStatsPeriodCustom => 'Период';

  @override
  String get setStatsWindowAll => 'За всё время';

  @override
  String setStatsWindowYear(String year) {
    return '$year год';
  }

  @override
  String get setStatsWindowCustom => 'Выбранный период';

  @override
  String get setStatsAdvFilterTitle => 'Расширенный фильтр';

  @override
  String get setStatsQuickRanges => 'Быстрый выбор';

  @override
  String get setStatsYesterday => 'Вчера';

  @override
  String get setStatsLast7Days => '7 дней';

  @override
  String get setStatsLast30Days => '30 дней';

  @override
  String get setStatsLastMonth => 'Прошлый месяц';

  @override
  String get setStatsLastYear => 'Прошлый год';

  @override
  String get setStatsDatePickerHelp => 'Выберите любые даты / недели / месяцы';

  @override
  String get setStatsCustomRangeBtn => 'Свой диапазон дат';

  @override
  String get setStatsDurZeroMin => '0 мин';

  @override
  String setStatsDurMin(String mins) {
    return '$mins мин';
  }

  @override
  String setStatsDurHours(String hours) {
    return '$hours ч';
  }

  @override
  String setStatsDurHoursMin(String hours, String mins) {
    return '$hours ч $mins мин';
  }

  @override
  String get setStatsAdvFilterTooltip => 'Расширенный фильтр дат';

  @override
  String get setStatsPeriodHint =>
      'Учитывается дата последнего просмотра · нажмите дату для фильтра';

  @override
  String get setStatsHeroAllLabel => 'Общее время просмотра';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Время за $period';
  }

  @override
  String get setStatsMetricPlays => 'Просмотров';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Досмотр';

  @override
  String get setStatsMetricFavRatio => 'Избранное';

  @override
  String get setStatsRankTitle => 'Топ видео (нажмите для просмотра)';

  @override
  String get setStatsRankRewatched => 'Чаще других';

  @override
  String get setStatsRankLongest => 'Дольше всего';

  @override
  String get setStatsRankRecent => 'Недавние';

  @override
  String get setStatsRankEmptyAll =>
      'История пока пуста — посмотрите несколько видео';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'За $period просмотров не было';
  }

  @override
  String get setStatsRankPlayerTitle => 'Топ просмотров';

  @override
  String get setStatsLibraryTitle => 'Состав и объём медиатеки';

  @override
  String get setStatsNetworkLibLabel => 'Сеть (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count видео · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Любимые категории';

  @override
  String get setStatsCatRankSub => 'По просмотрам, досмотру и избранному';

  @override
  String get setStatsCatRankEmpty =>
      'Недостаточно данных о просмотрах и категориях';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% совпадение';
  }

  @override
  String get setStatsTagRankTitle => 'Топ-8 тегов';

  @override
  String get setStatsTagRankEmpty => 'Нет данных по тегам';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Без папки';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return 'Просм.: $plays · Время: $watch · Досмотр: $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'Не удалось сохранить PIN — проверьте права хранилища';

  @override
  String get setPinSavedSnack => 'PIN зашифрован и блокировка включена';

  @override
  String get setLlmTestingStatus => 'Проверка доступности API…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'Установлена последняя версия ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback => 'Ошибка сети, повторите позже';

  @override
  String get setLangSectionTop20 => 'Популярные языки (топ-20)';

  @override
  String get setLangSectionExtended => 'Дополнительные языки';

  @override
  String get setGestureShortClassic => 'Классика';

  @override
  String get setGestureShortDouyin => 'Короткие';

  @override
  String get setStartupTabTitle => 'Стартовый экран';

  @override
  String setStartupTabSub(String tab) {
    return 'При запуске открывать: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Все видео (локально + сеть)';

  @override
  String get setFeedSourceCustomEmpty => 'Свой выбор (пусто)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Свой выбор ($sources ист. · $folders папок)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Свой выбор (источников: $sources)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Свой выбор: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Свой выбор: $names и ещё $count';
  }

  @override
  String get setAiHelpTitle => 'Протоколы и модели';

  @override
  String get setAiHelpS1Title => '1. Протокол API';

  @override
  String get setAiHelpS1Body =>
      'Совместим с OpenAI Chat Completions:\n• Проверка: GET <Base URL>/models\n• Теги/поиск/рекомендации: POST <Base URL>/chat/completions\n• Авторизация: Authorization: Bearer <API Key> (локально можно пусто)';

  @override
  String get setAiHelpS2Title => '2. Требования к модели';

  @override
  String get setAiHelpS2Body =>
      'Для распознавания кадров передаётся image_url (data:image/jpeg;base64,...), поэтому нужна мультимодальная модель (Vision). Текстовые модели работают только для поиска и рекомендаций.';

  @override
  String get setAiHelpS3Title => '3. Примеры Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (локально/LAN): http://192.168.1.100:11434/v1\n  Модели: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (совместим с Gemini):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Другие сервисы (vLLM, OpenAI, OpenRouter, SiliconFlow, Qwen): укажите Base URL с /v1, API Key и имя Vision-модели.';

  @override
  String get setAiHelpS4Title => '4. Приватность';

  @override
  String get setAiHelpS4Body =>
      'Кадры и метаданные отправляются на ваш API только при ручном запуске функций ИИ. При локальном адресе данные не покидают сеть.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'Тема «$name»';
  }

  @override
  String get setThemeLockedProDesc =>
      'В бесплатной версии доступны 3 темы (iOS Тёмная / iOS Светлая / Сияние). Остальные 7 тем входят в Pro.';

  @override
  String get setSectionAdvanced => 'Дополнительно';

  @override
  String get setAutoPlayEnterFeedTitle => 'Автозапуск в ленте';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Если выключено, лента остаётся на паузе при входе — без внезапного звука';

  @override
  String get setFeedSourceTitle => 'Источники ленты';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Верт.: $portrait · Полный: $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Иммерсив · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Скрытие $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Позиция ≥$min мин';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Позиция всегда';

  @override
  String get setPlaybackResumeOffShort => 'Позиция выкл.';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return 'Занято $size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Сетевые источники и скрипты';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'Заголовки M3U/JSON и обновление каждые $hours ч';
  }

  @override
  String get setSectionStats => 'Статистика и вкусы';

  @override
  String get setStatsEntryTitle => 'Отчёт о просмотрах';

  @override
  String get setStatsEntrySub =>
      'Время просмотра, досмотр, любимые категории и теги';

  @override
  String get setStatsProFeatureName => 'Отчёт о просмотрах и предпочтениях';

  @override
  String get setStatsProDesc =>
      'Подробная статистика времени, рейтинги и анализ медиатеки доступны в Pro.';

  @override
  String get setAiHelpEntrySub =>
      'Протокол OpenAI, требования к Vision и примеры Base URL';

  @override
  String get setAiModelLabel => 'Модель';

  @override
  String get setAiApiKeyLabel => 'API Key (необяз.)';

  @override
  String get setAiTmdbKeyLabel => 'TMDB API Key (необяз. · приоритет постеров)';

  @override
  String get setAiTmdbKeyHint => 'Пусто — сначала локальный .nfo, затем ИИ';

  @override
  String get setAiStrategyTitle => 'Стратегия ИИ-тегов';

  @override
  String get setAiCategoryMgrTitle => 'Категории и теги';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return 'Категорий: $cats · ИИ-тегов: $tags';
  }

  @override
  String get setSectionCommunityPro => 'Сообщество и Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · активно';

  @override
  String get setProActivateTileTitle => 'Активировать AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (№ $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Введите офлайн-ключ (AIX-...) для разблокировки функций';

  @override
  String get setQqGroupTitle => 'Официальная группа QQ AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'Группа: $group (отзывы и ключи Pro)';
  }

  @override
  String get setVersionLoading => 'Чтение версии…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (отладка)';

  @override
  String get setLicenseFree => 'Бесплатная';

  @override
  String get setAppVersionTitle => 'Версия приложения';

  @override
  String get setVersionCopiedSnack => 'Информация о версии скопирована';

  @override
  String get setCheckUpdateTitle => 'Проверить обновления';

  @override
  String get setCheckUpdateChecking => 'Проверка последней версии…';

  @override
  String get setCheckUpdateIdle =>
      'Фоновая проверка без ошибок; уведомления только вручную';

  @override
  String get setPinDialogTitle => 'Задать PIN-код';

  @override
  String get setPinDialogLabel => 'Введите PIN (4–6 цифр)';

  @override
  String get setPinDialogMinErr => 'Введите PIN минимум из 4 цифр';

  @override
  String get libSizeFilterLabel => 'Размер';

  @override
  String get libSizeUnlimited => 'Любой';

  @override
  String get libSizeFilterTitle => 'Фильтр по размеру';

  @override
  String get libSizeRangeInvalid => 'Неверный диапазон';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return 'Найдено $matched / $total';
  }

  @override
  String get libSizeQuickRanges => 'Быстрые диапазоны';

  @override
  String get libSizeDragToAdjust => 'Потяните для настройки';

  @override
  String get libSizeNoLimit => 'Без ограничения';

  @override
  String get libSizeExactInputHint => 'Точно (пусто — без лимита)';

  @override
  String get libSizeMin => 'Мин.';

  @override
  String get libSizeMax => 'Макс.';

  @override
  String get libSizeMinGreaterThanMax =>
      'Минимум не может быть больше максимума';

  @override
  String get libSizeIncludeUnknown => 'Включать файлы с неизвестным размером';

  @override
  String get libSizeIncludeUnknownSub =>
      'Сохранять записи с нулевым размером при включённом фильтре';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Применить ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Применить (любой)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | просм.: $count';
  }

  @override
  String libColdExportCopied(String count) {
    return 'Скопировано путей для H.265: $count';
  }

  @override
  String get libColdConfirmMoveTitle => 'Переместить в корзину?';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return 'Выбрано видео: $count ($size).\nИх можно восстановить из корзины. Продолжить?';
  }

  @override
  String get libColdConfirmMoveBtn => 'В корзину';

  @override
  String get libColdConfirmEmptyTitle => 'Очистить корзину?';

  @override
  String get libColdConfirmEmptyBody =>
      'Все видео в корзине будут удалены навсегда! Продолжить?';

  @override
  String get libColdEmptyConfirmBtn => 'Удалить навсегда';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return 'Выбрано $selected / $total ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Крупных невостребованных видео нет — диск в порядке!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · просм.: $count · $path';
  }

  @override
  String get libDupNoneFound => 'Дубликаты не найдены';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return 'Точных групп: $exact (освободит $reclaim) · похожих: $suspected';
  }

  @override
  String get libDupSelectExtras => 'Выбрать лишние копии';

  @override
  String get libDupEmptyState => 'Отлично, дубликаты не обнаружены!';

  @override
  String get libDupExactBadge => 'Точный дубль';

  @override
  String get libDupSuspectedBadge => 'Похожее видео';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count шт.';
  }

  @override
  String get libDupRecommendedKeep => 'Оставить';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · просм.: $count · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Очистка диска';

  @override
  String get libColdEmptyTrashBtn => 'Очистить корзину';

  @override
  String libCleanupTabCold(String count) {
    return 'Крупные редкие ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Дубликаты ($count)';
  }

  @override
  String get libColdExportBtn => 'Экспорт списка';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'В корзину ($count)';
  }

  @override
  String get libFolderGoUp => 'Вверх';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return 'Видео: $videos · папок: $subs · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return 'Видео: $videos · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Только здесь';

  @override
  String get libFolderActions => 'Действия с папкой';

  @override
  String get libFolderOpen => 'Открыть папку';

  @override
  String get libFolderPlayAll => 'Смотреть все видео в папке';

  @override
  String get libFolderUnhideMenu => 'Показать снова (вернуть в галерею)';

  @override
  String get libFolderHideMenu => 'Скрыть (только в AIxPlayer)';

  @override
  String get libAiSearchEx1 => 'Недавно просмотренное избранное';

  @override
  String get libAiSearchEx2 => 'Фантастика или боевик длиннее 10 мин';

  @override
  String get libAiSearchEx3 => 'Лёгкая комедия с NAS';

  @override
  String get libAiSearchEx4 => 'Высокое качество с тегом море или путешествие';

  @override
  String libAiSearchFailed(String error) {
    return 'Ошибка ИИ-поиска: $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'Все видео в этом разделе проиндексированы';

  @override
  String libAiSearchBackfillDone(String count) {
    return 'Проиндексировано видео: $count';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Индексация прервана: $error';
  }

  @override
  String get libAiSearchTitle => 'ИИ-поиск по смыслу';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Смотреть ($count)';
  }

  @override
  String get libAiSearchHint => 'Опишите видео своими словами…';

  @override
  String get libAiSearchSubmit => 'Найти';

  @override
  String get libAiSearchScopeAll => 'Вся медиатека';

  @override
  String get libAiSearchScopeLocal => 'Локально';

  @override
  String get libAiSearchScopeNetwork => 'Сеть (NAS)';

  @override
  String get libAiSearchTryLabel => 'Примеры:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'Семантика ИИ · найдено $count';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Офлайн-разбор · найдено $count';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Тихая индексация ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return 'Без описания/тегов: $count видео';
  }

  @override
  String get libAiSearchBackfillBtn => 'Индекс 10 шт.';

  @override
  String get libAiSearchEmpty =>
      'Ничего не найдено — измените запрос или дополните индекс';

  @override
  String get libBadgeLocal => 'Локально';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Сохранено в $dest (навсегда)';
  }

  @override
  String get libCachePromoteFailed => 'Ошибка переноса — файл кэша недоступен';

  @override
  String get libCacheTasksTitle => 'Загрузки и кэш';

  @override
  String get libCacheClearFinished => 'Убрать готовые';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Загрузки ($total) · $active акт.';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Загрузки ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Кэш ($total) · $active акт.';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Кэш ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Все ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Активные ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Готовые ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Постоянных загрузок нет\nФайлы в Movies/AIxPlayer не удаляются автоочисткой';

  @override
  String get libCacheEmptyDownloadsActive => 'Нет активных загрузок';

  @override
  String get libCacheEmptyDownloadsCompleted => 'Нет завершённых загрузок';

  @override
  String get libCacheEmptyCachesAll =>
      'Временного кэша нет\nПросмотр сети или «Кэшировать» покажет прогресс здесь';

  @override
  String get libCacheEmptyCachesActive => 'Нет активных кэш-задач';

  @override
  String get libCacheEmptyCachesCompleted => 'Нет завершённых кэш-задач';

  @override
  String get libCacheStatusQueued => 'В очереди…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'Загружено $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Пауза · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Пауза · загружено $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Готово · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Отменено';

  @override
  String libCacheStatusFailed(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get libCacheUnknownError => 'Неизвестная ошибка';

  @override
  String get libCacheTooltipPause => 'Пауза';

  @override
  String get libCacheTooltipResume => 'Продолжить';

  @override
  String get libCacheTooltipCancel => 'Отменить';

  @override
  String get libCacheTooltipDeleteTask => 'Удалить задачу';

  @override
  String get libCacheTooltipPromote => 'Сохранить навсегда';

  @override
  String get libCacheTooltipPlayDownload => 'Смотреть загрузку';

  @override
  String get libCacheTooltipPlayCache => 'Смотреть кэш';

  @override
  String get libTagBatchCreateCatsTitle => 'Создать категории списком';

  @override
  String get libTagBatchCreateCatsSub =>
      'Разделяйте переносом строки или запятой:';

  @override
  String get libTagBatchCreateCatsHint =>
      'Напр.: Жанр, Стиль, Люди\nили по одной в строке';

  @override
  String get libTagCreateAction => 'Создать';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return 'Добавлено категорий: $count';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Добавить теги в «$category»';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Через запятую, # или с новой строки (существующие перенесутся сюда):';

  @override
  String get libTagBatchAddToCatHint =>
      'Напр.: боевик, фантастика\nили #драма #4K';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return 'Добавлено $count тегов в «$category»';
  }

  @override
  String get libTagRenameCatTitle => 'Переименовать категорию';

  @override
  String get libTagCatNameLabel => 'Название категории';

  @override
  String libTagPickColorTitle(String category) {
    return 'Цвет для «$category»';
  }

  @override
  String get libTagApplyTplTitle => 'Применить шаблон';

  @override
  String get libTagAiGenTplBtn => 'ИИ-шаблон';

  @override
  String get libTagTplMergeTitle => 'Объединить с текущими (реком.)';

  @override
  String get libTagTplMergeOnSub =>
      'Сохранить существующие и добавить новые из шаблона';

  @override
  String get libTagTplMergeOffSub =>
      'Заменить текущие категории выбранным шаблоном';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Применён шаблон «$title»';
  }

  @override
  String get libTagTplApplyBtn => 'Применить';

  @override
  String get libTagAiGenTplProName => 'ИИ-генерация шаблона категорий';

  @override
  String get libTagAiGenTplProDesc =>
      'Создание шаблона по вашей медиатеке доступно в Pro. Встроенные шаблоны бесплатны.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return 'ИИ добавил категорий: $count';
  }

  @override
  String get libTagNeedAtLeastOneCat =>
      'Сначала создайте хотя бы одну категорию';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Переместить $count тегов в';
  }

  @override
  String libTagCatExistingCount(String count) {
    return 'Тегов: $count';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return 'Перемещено тегов: $count';
  }

  @override
  String get libTagNeedTwoToMerge => 'Выберите минимум 2 тега для объединения';

  @override
  String libTagMergedSnack(String count, String target) {
    return 'Объединено $count тегов в #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Удалить выбранные теги?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Будет убрано $count тегов из категорий и видео (файлы не удаляются). Продолжить?';
  }

  @override
  String get libTagRemoveBtn => 'Убрать';

  @override
  String libTagBatchDeletedSnack(String count) {
    return 'Удалено тегов: $count';
  }

  @override
  String get libTagUngrouped => 'Без группы';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Категория: $category · видео: $count';
  }

  @override
  String get libTagMoveToOtherCat => 'В другую категорию';

  @override
  String get libTagRenameSyncAll => 'Переименовать везде';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Убрать из категории (оставить без группы)';

  @override
  String get libTagDeleteFromAllVideos => 'Удалить со всех видео';

  @override
  String get libTagRenameTitle => 'Переименовать тег';

  @override
  String get libTagNewNameLabel => 'Новое имя тега';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag переименован в #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag убран из категории';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag удалён со всех видео';
  }

  @override
  String get libTagAiPolicyTitle => 'Стратегия ИИ-тегов';

  @override
  String get libTagAiBuildTplShort => 'ИИ-шаблон';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Категории ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Шаблоны';

  @override
  String get libTagBatchCreateShort => 'Списком';

  @override
  String libTagCatCardCollapse(String count) {
    return 'Тегов: $count · свернуть';
  }

  @override
  String libTagCatCardExpand(String count) {
    return 'Тегов: $count · раскрыть';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Удалена категория «$category»';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Добавить теги списком';

  @override
  String get libTagDeleteCatMenu => 'Удалить категорию';

  @override
  String get libTagCatEmptyHint => 'Тегов пока нет — добавьте их кнопкой ниже';

  @override
  String get libTagBatchAddShort => 'Добавить теги';

  @override
  String get libTagSearchHint => 'Поиск тегов…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Без группы ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Пустые ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Выбрать все';

  @override
  String get libTagEmptyFilter => 'По фильтру тегов нет';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · видео: $count';
  }

  @override
  String libTagSelectedCount(String count) {
    return 'Выбрано: $count';
  }

  @override
  String get libTagManagerTitle => 'Категории и теги';

  @override
  String get libTagMultiSelectTooltip => 'Массовый выбор';

  @override
  String libTagPoolTab(String count) {
    return 'Теги ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Переместить';

  @override
  String get libTagMergeBtn => 'Объединить';

  @override
  String get libTagCleanupBtn => 'Удалить';

  @override
  String libTagParsedCount(String count) {
    return 'Найдено: $count';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'Объединить теги ($count)';
  }

  @override
  String get libTagMergeDialogSub =>
      'Выбранные теги станут одним общим тегом на всех видео:';

  @override
  String get libTagMergeTargetLabel => 'Итоговое имя тега';

  @override
  String get libTagMergeConfirmBtn => 'Объединить';

  @override
  String get libTagAiTplEmptyErr =>
      'ИИ не вернул корректную структуру — уточните запрос';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Ошибка генерации: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'ИИ-схема категорий';

  @override
  String get libTagAiTplDialogSub =>
      'Опишите тип вашей медиатеки (можно пусто — ИИ изучит названия и теги):';

  @override
  String get libTagAiTplDialogHint =>
      'Напр.: аниме, кемпинг-влоги, научная фантастика…';

  @override
  String get libTagAiTplGenerating => 'Генерация…';

  @override
  String get libTagAiTplGenAndMerge => 'Создать и добавить';

  @override
  String get libSrcPasswordSavedKeep => 'Пароль (сохранён, пусто — оставить)';

  @override
  String get libSrcPasswordKeepOrig => 'Пароль (пусто — оставить прежний)';

  @override
  String get libSrcPasswordKeep => 'Пароль (пусто — оставить)';

  @override
  String get libSrcPasswordOptional => 'Пароль (необяз.)';

  @override
  String get libSrcNeedHost => 'Укажите хост или IP-адрес';

  @override
  String get libSrcFetchingShares => 'Получение списка общих папок…';

  @override
  String get libSrcNoSharesFound =>
      'Подключено, но общих папок не найдено — введите вручную';

  @override
  String libSrcSharesFound(String count) {
    return 'Найдено общих папок: $count';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host (папок: $count)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Выбрана папка: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return 'Выбрано папок ($count): $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Не удалось получить папки: $error';
  }

  @override
  String get libSrcFetchingExports => 'Получение списка экспортов NFS…';

  @override
  String get libSrcNoExportsFound =>
      'Подключено, но экспортов не найдено — введите путь (напр. /volume1/video)';

  @override
  String libSrcExportsFound(String count) {
    return 'Найдено экспортов: $count';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Экспорт NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Выбран экспорт: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Не удалось получить экспорты: $error';
  }

  @override
  String get libSrcNeedHostAndExport => 'Укажите хост и путь экспорта';

  @override
  String get libSrcNeedExportPath => 'Укажите или выберите путь экспорта';

  @override
  String get libSrcTestingNfs => 'Проверка NFS…';

  @override
  String get libSrcTestNfsOk => 'Подключено: экспорт NFS доступен';

  @override
  String libSrcTestFailed(String error) {
    return 'Ошибка подключения: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Укажите адрес WebDAV';

  @override
  String get libSrcTestingWebDav => 'Проверка WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'Диск WebDAV';

  @override
  String get libSrcTestWebDavOk => 'Подключено: каталог WebDAV доступен';

  @override
  String get libSrcCloudGuideTitle => 'Подключение 115 / Quark / Aliyun Drive';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Запустите OpenList (AList) или CloudDrive2 на ПК, NAS или роутере и войдите в облачный диск.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Включите WebDAV (в OpenList рекомендуется «302 Redirect» для прямой потоковой передачи).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Укажите здесь http://IP:порт/dav и логин/пароль WebDAV, проверьте соединение и сохраните.';

  @override
  String get libSrcCloudGuideNote =>
      'Примечание: официальный API 115 приостановлен — WebDAV сейчас самый стабильный вариант.';

  @override
  String get libSrcNeedHostAndShare => 'Укажите хост и выберите общую папку';

  @override
  String get libSrcTestingConn => 'Проверка подключения…';

  @override
  String get libSrcTestSmbOk => 'Подключено: общая папка доступна';

  @override
  String get libSrcWebDemoDir => 'Демо-папка Web';

  @override
  String get libSrcPickLocalDirTitle => 'Выбрать локальную папку';

  @override
  String get libSrcDefaultLocalFolder => 'Локальная папка';

  @override
  String get libSrcDefaultLocalDirName => 'Локальный каталог';

  @override
  String get libSrcDefaultFeedName => 'Сетевая подписка';

  @override
  String get libSrcNeedNfsExport => 'Укажите или выберите экспорт NFS';

  @override
  String get libSrcNeedSmbShare => 'Укажите или выберите общую папку';

  @override
  String get libSrcEditLocalTitle => 'Изменить локальную папку';

  @override
  String get libSrcEditNetworkTitle => 'Изменить сетевой источник';

  @override
  String get libAddLocalDir => 'Добавить папку';

  @override
  String get libAddNetworkResource => 'Добавить сеть';

  @override
  String get libSrcAddTitle => 'Добавить источник';

  @override
  String get libSrcLocalFolderSeg => 'Локальная папка';

  @override
  String get libSrcProtocolLabel => 'Протокол';

  @override
  String get libSrcProtoWebDav => 'WebDAV (вкл. облака)';

  @override
  String get libSrcProtoFeed => 'Подписка M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'Название (необяз.)';

  @override
  String get libSrcWebDavUrlLabel => 'Адрес WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'Логин (необяз.)';

  @override
  String get libSrcCloudHintTitle => 'Смотреть 115 / Quark / Aliyun / Baidu?';

  @override
  String get libSrcCloudGuideBtn => 'Инструкция';

  @override
  String get libSrcCloudHintSub =>
      'Смонтируйте через OpenList / AList / CloudDrive2 как WebDAV (с поддержкой 302).';

  @override
  String get libSrcOpenListName => 'Диск OpenList';

  @override
  String get libSrcCloudDrive2Name => 'Диск CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'Хост / IP *';

  @override
  String get libSrcPortLabel => 'Порт';

  @override
  String get libSrcExportPathRequiredLabel => 'Путь экспорта *';

  @override
  String get libSrcNfsExportHelper =>
      'На NAS включите insecure; для удаления нужны права rw';

  @override
  String get libSrcBrowseBtn => 'Обзор';

  @override
  String get libSrcSubdirOptionalLabel => 'Подпапка (необяз.)';

  @override
  String get libSrcFeedUrlLabel => 'URL подписки';

  @override
  String get libSrcFeedFormatLabel => 'Формат';

  @override
  String get libSrcFeedFormatAuto => 'Авто (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'Список M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON / AppleCMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (необяз.)';

  @override
  String get libSrcAllLocalVideosChip => 'Все видео устройства';

  @override
  String get libSrcLocalLibraryShort => 'Локальная библиотека';

  @override
  String get libSrcDirPathLabel => 'Путь к папке';

  @override
  String get libSrcPickBtn => 'Выбрать';

  @override
  String get libSrcSmbUserLabel => 'Логин (пусто — анонимно)';

  @override
  String get libSrcShareRequiredLabel => 'Общая папка *';

  @override
  String get libSrcShareHint => 'movies или «Обзор»';

  @override
  String get libSrcShareHelper =>
      'Через «Обзор» можно выбрать несколько папок (без /)';

  @override
  String get libSrcMultiShareRootHelper =>
      'При выборе нескольких папок сканируются их корни';

  @override
  String get libSrcDomainOptionalLabel => 'Домен / группа (необяз.)';

  @override
  String get libSrcTestConnBtn => 'Проверить';

  @override
  String get libSrcSaveAndScanBtn => 'Сохранить и сканировать';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Общие папки ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return 'Выбрано $selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'ОК ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Демо-медиатека Web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return ' (офлайн источников: $count)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return 'Обработано видео (ИИ): $count';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Ошибка анализа: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return 'Закэшировано видео: $count';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Ошибка кэширования: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return 'Очищено кэш-файлов: $count';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return 'Восстановлено видео: $count';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return 'Восстановлено из корзины: $count';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return 'Восстановлено $restored, не удалось: $failed — проверьте папку';
  }

  @override
  String get libRestoreCancelled => 'Восстановление отменено';

  @override
  String libRestoreFailed(String error) {
    return 'Ошибка восстановления: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Удалить навсегда?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'Удалить выбранные видео ($count шт., $size) безвозвратно?';
  }

  @override
  String get libPermDeleteBtn => 'Удалить навсегда';

  @override
  String libBatchDeletedPermSnack(String count) {
    return 'Удалено навсегда: $count';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return 'В корзине: $count';
  }

  @override
  String get libCleanupCancelled => 'Очистка отменена';

  @override
  String get libDeleteSourceTitle => 'Удалить источник';

  @override
  String libDeleteSourceBody(String name) {
    return 'Удалить «$name» из медиатеки?\nИндекс удалится, но исходные файлы на устройстве или NAS останутся.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'Источник «$name» удалён';
  }

  @override
  String get libSourceEditConfig => 'Настроить';

  @override
  String get libSourceRescan => 'Пересканировать';

  @override
  String get libSourceSpeedTest => 'Тест скорости';

  @override
  String get libScanCancelledNote => ' (остановлено, найденное сохранено)';

  @override
  String get libScanLimitNote => ' (достигнут лимит, укажите подпапку)';

  @override
  String libScanSkippedNote(String count) {
    return ', пропущено папок: $count';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', удалено записей: $count';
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
    return 'Готово: в «$name» найдено $count$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Готово: в «$name» найдено $count, очищено $removed';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Готово: в «$name» найдено $count';
  }

  @override
  String libScanFailed(String error) {
    return 'Ошибка сканирования: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Доступ ко всем файлам';

  @override
  String get libAllFilesAccessBody =>
      'Для первого скрытия папки требуется один раз разрешить доступ ко всем файлам.';

  @override
  String get libAllFilesAccessGrantBtn => 'Открыть настройки';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'Нет доступа ко всем файлам — скрытие отменено';

  @override
  String get libMigrateLegacyTitle => 'Перенести старые приватные видео?';

  @override
  String get libMigrateLegacyBody =>
      'После переноса они появятся в медиатеке и ленте под защитой общей блокировки приложения.';

  @override
  String libMigrateLegacyDone(String count) {
    return 'Перенесено видео: $count';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Ошибка переноса: $error';
  }

  @override
  String get libContinueBtn => 'Продолжить';

  @override
  String get libLockHideShort => 'Скрыть';

  @override
  String get libIosMoveProDesc =>
      'Перенос видео из «Фото» в приватный каталог приложения.';

  @override
  String get libIosFilesAppName => '«Файлы»';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'Восстановить $count видео в $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return 'Скрыть $count видео?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'После восстановления видео появятся в $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Видео появятся в $dest как новые элементы.';
  }

  @override
  String libIosLockBody(String size) {
    return 'Будет импортировано ~$size, затем система запросит удаление оригиналов (затронет iCloud). Удаление AIxPlayer удалит приватные видео — сделайте копию.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Восстановлено в $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Перенесено в приватный раздел AIxPlayer';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Не завершено, обновите медиатеку: $error';
  }

  @override
  String get libIosLockFolderTitle => 'Скрыть всю папку?';

  @override
  String get libIosLockFolderBody =>
      'Все файлы будут перенесены из «Файлов» в AIxPlayer и удалятся вместе с приложением. Сделайте копию.';

  @override
  String get libToggleFolderVisFailed => 'Не удалось изменить видимость папки';

  @override
  String libFolderHiddenSnack(String name) {
    return 'Папка «$name» скрыта (только AIxPlayer)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return 'Папка «$name» снова видна в галерее';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Обновлено: новых видео $count';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Медиатека актуальна (всего $count)';
  }

  @override
  String get libNetRefreshFailed =>
      'Не удалось обновить сеть — проверьте соединение';

  @override
  String libNetRefreshFailNote(String count) {
    return ', ошибок: $count';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Сеть обновлена (всего $count$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Поиск дубликатов и очистка диска';

  @override
  String get libCleanupProDesc =>
      'Поиск дубликатов и редких крупных файлов доступен в Pro. Обычное удаление и корзина бесплатны.';

  @override
  String libCleanupFailed(String error) {
    return 'Ошибка очистки: $error';
  }

  @override
  String get libIosUnknownLocalSource =>
      'Не удалось определить локальный источник';

  @override
  String libIosDeletedCount(String count) {
    return 'Удалено видео: $count';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return 'Удалено $count, не удалось: $failed (записи сохранены)';
  }

  @override
  String get libLocalTrashEmpty => 'Локальная корзина пуста';

  @override
  String get libEmptyLocalTrashTitle => 'Очистить локальную корзину?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Будут удалены все видео в корзине ($count шт., $size). Файлы в приложении не восстанавливаются. Отмена системного окна остановит очистку.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Будут удалены все видео в корзине ($count шт., $size). Файлы в приложении не восстанавливаются.';
  }

  @override
  String get libConfirmEmptyBtn => 'Очистить';

  @override
  String get libEmptyTrashCancelled => 'Очистка отменена, видео сохранены';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Ошибка очистки: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return 'Корзина .swipe_trash очищена ($count)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Восстановлено: $title';
  }

  @override
  String get libAiSearchProName => 'ИИ-поиск по смыслу';

  @override
  String get libAiSearchProDesc =>
      'Кросс-библиотечный ИИ-поиск доступен в Pro. Обычный поиск и теги бесплатны.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Вид: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Выбор вида медиатеки';

  @override
  String get libSortNewestShort => 'Новые';

  @override
  String get libSortOldestShort => 'Старые';

  @override
  String get libSortNameAscShort => 'Имя А–Я';

  @override
  String get libSortNameDescShort => 'Имя Я–А';

  @override
  String get libSortSizeDescShort => 'Крупнее';

  @override
  String get libSortSizeAscShort => 'Мельче';

  @override
  String get libSortDurationDescShort => 'Длиннее';

  @override
  String get libSortDurationAscShort => 'Короче';

  @override
  String get libSortLastPlayed => 'Недавние';

  @override
  String get libSortPlayCountDescShort => 'Популярные';

  @override
  String get libSortPlayCountAscShort => 'Редкие';

  @override
  String get libSortColdLargeShort => 'Крупные редкие';

  @override
  String get libEmptyTrashIos => 'Корзина пуста';

  @override
  String get libEmptyTrashSwipe => 'Корзина (.swipe_trash) пуста';

  @override
  String get libEmptyUnwatched => 'Нет непросмотренных видео';

  @override
  String get libEmptyDisliked => 'Нет неинтересных видео';

  @override
  String get libEmptyCached => 'Нет кэшированных сетевых видео';

  @override
  String libEmptySizeFilter(String range) {
    return 'Нет видео в диапазоне ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Нет видео по выбранным тегам';

  @override
  String get libEmptyNetwork =>
      'Нет сетевых видео — добавьте SMB / NFS / WebDAV';

  @override
  String get libEmptyLocal =>
      'Нет локальных видео — отсканируйте или добавьте папку';

  @override
  String get libTagFilterSheetTitle => 'Фильтр по категориям и тегам';

  @override
  String get libManageCatsBtn => 'Категории';

  @override
  String get libSearchCatOrTagHint => 'Поиск категории или тега…';

  @override
  String get libCatGroupSelected => 'Группа выбрана';

  @override
  String get libFilterWholeCat => 'Вся группа';

  @override
  String get libCatTagFilterChip => 'Теги';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Теги ($count)';
  }

  @override
  String get libSortNewestOpt => 'Сначала новые';

  @override
  String get libSortOldestOpt => 'Сначала старые';

  @override
  String get libSortSizeDescOpt => 'По размеру (убыв.)';

  @override
  String get libSortSizeAscOpt => 'По размеру (возр.)';

  @override
  String get libSortNameAscOpt => 'По имени A–Z';

  @override
  String get libSortNameDescOpt => 'По имени Z–A';

  @override
  String get libSortDurationDescOpt => 'По длительности (убыв.)';

  @override
  String get libSortDurationAscOpt => 'По длительности (возр.)';

  @override
  String get libSortPlayCountDescOpt => 'Сначала популярные';

  @override
  String get libSortPlayCountAscOpt => 'Сначала редкие';

  @override
  String get libSortColdLargeOpt => 'Сначала крупные редкие';

  @override
  String get libCloseSortMenu => 'Закрыть сортировку';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first (офлайн источников: $count)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nПоказаны кэшированные записи; кэш доступен для просмотра.';
  }

  @override
  String get libCheckingSourcesBtn => 'Проверка…';

  @override
  String get libSortModeTooltip => 'Сортировка';

  @override
  String get libClearFiltersBtn => 'Сбросить фильтры';

  @override
  String get libRestoreToPhotosBtn => 'В «Фото»';

  @override
  String get libRestoreBtn => 'Восстановить';

  @override
  String get libBatchClearCacheBtn => 'Убрать кэш';

  @override
  String get libBatchCacheSelectedBtn => 'Кэшировать';

  @override
  String get libBatchAiEnrichBtn => 'ИИ-теги';

  @override
  String get libIosMovingBanner =>
      'Перенос и проверка видео — не закрывайте приложение';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (тап — сменить · удержание — выбрать)';
  }

  @override
  String get libSearchVideosHint => 'Поиск видео…';

  @override
  String get libClearSearchTooltip => 'Очистить поиск';

  @override
  String get libMoreActionsTooltip => 'Ещё';

  @override
  String libScanAllLocalDone(String count) {
    return 'Сканирование завершено: найдено $count';
  }

  @override
  String get libMigrateLegacyMenu => 'Перенести старые приватные';

  @override
  String get libScanAllLocalMenu => 'Сканировать всё устройство';

  @override
  String get libCacheTasksMenu => 'Загрузки и кэш';

  @override
  String get libManageSourceTooltip => 'Источники';

  @override
  String get libFilterUnwatched => 'Не просмотрено';

  @override
  String get libFilterCached => 'В кэше';

  @override
  String get libEmptyLocalTrashTooltip => 'Очистить локальную корзину';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'WebDAV: папок $dirs · видео $videos · потоков $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return '$protocol: папок $dirs · видео $videos$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · пропущено $count';
  }

  @override
  String get libStopBtn => 'Стоп';

  @override
  String get libAddNetworkSourceBtn => 'Добавить сеть';

  @override
  String get libCurrentFolderEmpty => 'В этой папке нет видео';

  @override
  String get libBackToRootBtn => 'В корень';

  @override
  String get libFolderLockProName => 'Скрытие папок';

  @override
  String get libFolderLockProDesc =>
      'Скрытые папки видны только в AIxPlayer и не попадают в галерею. Доступно в Pro.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Тест скорости · $name';
  }

  @override
  String get libSpeedTestRunning => 'Измерение задержки и скорости чтения…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Задержка: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Скорость: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Тест: $mb MB / $sec с';
  }

  @override
  String get libSpeedTestNoVideos =>
      'Нет видео для теста пропускной способности';

  @override
  String get libSpeedTestNoSample => 'Не удалось измерить скорость чтения';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Оценка: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Ошибка теста';

  @override
  String get libSpeedTestRetestBtn => 'Повторить';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return 'Просм.: $count';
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
