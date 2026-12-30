// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppStringsEs extends AppStrings {
  AppStringsEs([String locale = 'es']) : super(locale);

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabLibrary => 'Biblioteca';

  @override
  String get tabLocalLibrary => 'Local';

  @override
  String get tabNetworkLibrary => 'Red';

  @override
  String get tabBrowser => 'Navegador';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get sectionAppearanceLanguage => 'Apariencia e idioma';

  @override
  String get themeTitle => 'Tema';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get followSystem => 'Seguir al sistema (Recomendado)';

  @override
  String get followSystemShort => 'Sistema';

  @override
  String get followSystemSubtitle =>
      'Coincide con el idioma del dispositivo (20 idiomas principales revisados)';

  @override
  String get searchLanguageHint => 'Buscar país o idioma…';

  @override
  String get languagePickerTitle => 'Elegir idioma (20 principales revisados)';

  @override
  String get themeIosDark => 'iOS Oscuro';

  @override
  String get themeIosLight => 'iOS Claro';

  @override
  String get themeObsidian => 'Obsidiana Cine';

  @override
  String get themeAurora => 'Aurora Cian';

  @override
  String get themeSakura => 'Sakura Suave';

  @override
  String get themeCatppuccin => 'Catppuccin Moca';

  @override
  String get themeTokyoNight => 'Tokyo Night';

  @override
  String get themeNordFrost => 'Nord Frost';

  @override
  String get themeRosePineDawn => 'Rosé Pine Dawn';

  @override
  String get themeEverforest => 'Everforest';

  @override
  String get sectionPlaybackStorage => 'Eliminación y caché';

  @override
  String get deleteMoveToTrashTitle => 'Mover a .swipe_trash (Recomendado)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Restaura o vacía elementos luego desde la papelera';

  @override
  String get deletePermanentTitle => 'Eliminar permanentemente tras confirmar';

  @override
  String get deletePermanentSubtitle =>
      'Borra directamente del dispositivo o NAS sin recuperación';

  @override
  String get thumbnailCacheTitle => 'Caché de miniaturas';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return 'Aislado con .nomedia · Límite $cap · En uso $size MB';
  }

  @override
  String get clearCacheButton => 'Limpiar';

  @override
  String get cacheClearedSnack => 'Caché de miniaturas vaciada';

  @override
  String get sectionPrivacy => 'Privacidad y seguridad';

  @override
  String get privacyCurtainTitle => 'Difuminar y pausar en segundo plano';

  @override
  String get privacyCurtainSubtitle =>
      'Difumina la pantalla al salir para evitar miradas';

  @override
  String get secureScreenTitle => 'Bloquear capturas y vista previa';

  @override
  String get secureScreenSubtitle =>
      'Oculta el fotograma en recientes de Android';

  @override
  String get appLockTitle => 'Bloqueo de app (PIN)';

  @override
  String get appLockSubtitle =>
      'Solicita desbloqueo al abrir o volver a la app';

  @override
  String get biometricTitle => 'Permitir huella / Face ID';

  @override
  String get sectionAiEngine => 'IA de vídeo y modelo';

  @override
  String get aiSubtitle =>
      'Compatible con modelos multimodales de visión (local o API) para resúmenes, etiquetas y búsqueda semántica.';

  @override
  String get saveAndTestConnection => 'Guardar y probar';

  @override
  String get testingConnection => 'Probando…';

  @override
  String get favorite => 'Favorito';

  @override
  String get favorited => 'En favoritos';

  @override
  String get notInterested => 'No me interesa';

  @override
  String get undoNotInterested => 'Deshacer';

  @override
  String get markedNotInterestedSnack => 'Marcado como no me interesa';

  @override
  String get undoAction => 'Deshacer';

  @override
  String get manageTags => 'Gestionar etiquetas';

  @override
  String get tagInputHint => 'Añade etiquetas (separadas por comas)…';

  @override
  String get addTagButton => 'Añadir';

  @override
  String get saveButton => 'Guardar';

  @override
  String get existingTagsTitle => 'Etiquetas existentes';

  @override
  String get enterFullscreen => 'Pantalla completa';

  @override
  String get exitFullscreen => 'Salir de pantalla completa';

  @override
  String get exitClearScreen => 'Salir de modo limpio';

  @override
  String get audioOnlyHeader => 'Solo audio · Reproduciendo en segundo plano';

  @override
  String get switchToVideo => 'Volver al vídeo';

  @override
  String get emptyFeedTitle => 'Aún no hay vídeos';

  @override
  String get emptyFeedSubtitle =>
      'Ve a «Biblioteca» para añadir una carpeta local o recurso NAS (SMB) y empezar.';

  @override
  String get scanLocalNow => 'Cargar vídeos locales';

  @override
  String get goToLibrary => 'Ir a Biblioteca';

  @override
  String get viewsUnit => 'vistas';

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get localLibraryTitle => 'Local';

  @override
  String get networkLibraryTitle => 'Red';

  @override
  String get allSources => 'Todas las fuentes';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterFavorites => 'Favoritos';

  @override
  String get filterDisliked => 'No interesa';

  @override
  String get filterTrash => 'Papelera';

  @override
  String get searchLibraryHint => 'Buscar título o etiqueta…';

  @override
  String get tagMatchAny => 'Cualquiera';

  @override
  String get tagMatchAll => 'Todas';

  @override
  String get clearTagFilter => 'Limpiar etiquetas';

  @override
  String get batchSelect => 'Selección múltiple';

  @override
  String get exitBatchSelect => 'Salir de selección';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get deselectAll => 'Deseleccionar';

  @override
  String get restoreInterested => 'Restaurar';

  @override
  String get deleteSelected => 'Eliminar selección';

  @override
  String get autoPlayNext => 'Reproducción automática';

  @override
  String get autoPlayNextHint => 'Pasa al siguiente vídeo al terminar';

  @override
  String get cleanupToTrash => 'Mover a papelera';

  @override
  String get tagFilterLabel => 'Etiquetas';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonConfirm => 'Confirmar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonCopy => 'Copiar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonAdd => 'Añadir';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonDone => 'Listo';

  @override
  String get commonReset => 'Restablecer';

  @override
  String get commonClear => 'Limpiar';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonGotIt => 'Entendido';

  @override
  String get commonUnknown => 'Desconocido';

  @override
  String get commonEnabled => 'Activado';

  @override
  String get commonDisabled => 'Desactivado';

  @override
  String get commonLoading => 'Cargando…';

  @override
  String get commonRefresh => 'Actualizar';

  @override
  String get commonSearch => 'Buscar';

  @override
  String get commonMore => 'Más';

  @override
  String get commonOk => 'Aceptar';

  @override
  String get commonYes => 'Sí';

  @override
  String get commonNo => 'No';

  @override
  String get commonNever => 'Nunca';

  @override
  String commonSeconds(String count) {
    return '$count s';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'Miembro de por vida AIxPlayer Pro';

  @override
  String get proHeroSubtitle =>
      'Pago único · Multidispositivo sin conexión · Futuras funciones incluidas';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Activo: $tier (ID $id)';
  }

  @override
  String get proPromoBanner =>
      'Oferta de lanzamiento ¥4.9 (precio normal ¥24.9), válida por 3 meses, acceso de por vida.';

  @override
  String get proBenefitsTitle => 'Ventajas Pro';

  @override
  String get proBenefitVaultTitle => 'Ocultar carpetas privadas';

  @override
  String get proBenefitVaultSub =>
      'Usa .nomedia para mostrarlas solo en AIxPlayer y ocultarlas en la galería';

  @override
  String get proBenefitAiTitle => 'Suite IA de organización y búsqueda';

  @override
  String get proBenefitAiSub =>
      'Etiquetado por fotogramas, búsqueda semántica, recomendaciones y plantillas IA';

  @override
  String get proBenefitThemesTitle => '10 temas y estilos personalizados';

  @override
  String get proBenefitThemesSub =>
      'Desbloquea Catppuccin, Tokyo Night, Nord, Rosé Pine e iconos de favoritos';

  @override
  String get proBenefitDownloadsTitle =>
      'Descargas ilimitadas de alta velocidad';

  @override
  String get proBenefitDownloadsSub =>
      'Sin límite de 3 al día, con descarga multihilo y reanudación';

  @override
  String get proBenefitStatsTitle => 'Informes detallados y limpieza';

  @override
  String get proBenefitStatsSub =>
      'Detección de duplicados, limpieza de archivos pesados y reportes por periodo';

  @override
  String get proBenefitPriorityTitle => 'Soporte prioritario y beta anticipada';

  @override
  String get proBenefitPrioritySub =>
      'Prioridad para sugerencias comunes y acceso temprano a novedades';

  @override
  String get proPromoSectionTitle => 'Oferta de lanzamiento vitalicia';

  @override
  String get proPromoSectionSub =>
      'Promoción activa por 3 meses; quienes compren conservan el acceso para siempre';

  @override
  String get proPromoTag => 'Oferta';

  @override
  String get proPromoPermanentNote =>
      'De por vida · Vuelve a ¥24.9 tras 3 meses';

  @override
  String get proPromoOriginalPrice => 'Antes ¥24.9';

  @override
  String get proHowToBuyTitle => 'Cómo obtener tu licencia';

  @override
  String get proHowToBuyStepsZh =>
      '1. Copia el número del grupo oficial QQ y solicita unirte\n2. Contacta al administrador para pedir tu clave (AIX-...)\n3. Pega la clave en la app para activar Pro sin conexión';

  @override
  String proOfficialQqGroup(String group) {
    return 'Grupo oficial QQ: $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'Grupo QQ copiado: $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'Grupo QQ $group copiado. Búscalo en QQ para contactar al administrador';
  }

  @override
  String get proCopyQqBuyBtn => 'Copiar grupo QQ para comprar';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Copia o visita el repositorio oficial en GitHub\n2. Abre un Issue para solicitar una clave Pro (AIX-...)\n3. Pega la clave en la app para desbloquear todas las funciones Pro sin conexión';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub: $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'Enlace de GitHub copiado: $url';
  }

  @override
  String get proCopyGithubBtn => 'Copiar GitHub para contactar';

  @override
  String get proEnterExistingKeyBtn => 'Ya tengo una clave, activar ahora';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Función Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '«$feature» es exclusivo de Pro. La reproducción básica, etiquetas manuales, .nfo local, temas básicos y 3 descargas diarias siguen siendo gratis.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Oferta vitalicia:\n· Precio promocional ¥4.9 (normal ¥24.9)\n· Finaliza en 3 meses';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Solicitar licencia:\nGrupo QQ: $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Contacta en GitHub para obtener tu licencia:\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Introducir clave';

  @override
  String get proBuyCodeBtn => 'Comprar clave';

  @override
  String get proActivateDialogTitle => 'Activar AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'Pega tu clave offline que empieza por AIX- para desbloquear Pro sin conexión.';

  @override
  String get proActivateEmptyErr => 'Introduce una clave (empieza por AIX-)';

  @override
  String get proActivateInvalidErr =>
      'Clave inválida, caducada o con formato incorrecto';

  @override
  String proActivatedSnack(String tier, String id) {
    return 'Activado $tier (ID $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return '¿Aún no tienes clave? Oferta vitalicia ¥4.9 (normal ¥24.9, 3 meses). Únete al grupo QQ $group.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return '¿No tienes clave? Contacta en GitHub ($url) para solicitar tu clave Pro vitalicia.';
  }

  @override
  String get proActivateBuyRowBtn =>
      'Comprar clave · Ver ventajas y precio Pro';

  @override
  String get proClearLicenseBtn => 'Borrar licencia';

  @override
  String get proActivateNowBtn => 'Activar ahora';

  @override
  String get proTierFounder50 => 'Miembro Fundador';

  @override
  String get proTierEarly100 => 'Fundador Anticipado';

  @override
  String get proTierEarly300 => 'Miembro Anticipado Vitalicio';

  @override
  String get proTierEarly500 => 'Miembro Inicial Vitalicio';

  @override
  String get proTierDefault => 'Miembro Pro Vitalicio';

  @override
  String get speedQualityLatencyOnly => 'Solo latencia medida';

  @override
  String get speedQualityUltra => 'Ultra rápida (4K fluido)';

  @override
  String get speedQualitySmooth => 'Fluida (1080p / 4K sin cortes)';

  @override
  String get speedQualityGood => 'Buena (1080p fluido)';

  @override
  String get speedQualitySlow => 'Lenta (posible buffering en alto bitrate)';

  @override
  String get cacheStrategyInstant => 'Caché inmediata';

  @override
  String get cacheStrategyBalanced => 'Equilibrada';

  @override
  String get cacheStrategyDeepWatch => 'Tras ver bastante (Predeterminado)';

  @override
  String get cacheStrategyDisabled => 'Solo streaming';

  @override
  String get cacheStrategyInstantDesc =>
      'Cachea todo al iniciar reproducción (ideal en Wi-Fi rápido)';

  @override
  String get cacheStrategyBalancedDesc =>
      'Cachea tras ≥ 5 s o ≥ 30% para no gastar espacio';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Cachea tras ≥ 15 s o ≥ 60% para ahorrar almacenamiento';

  @override
  String get cacheStrategyDisabledDesc =>
      'Solo streaming en tiempo real, sin caché local';

  @override
  String get cacheRetention1Day => '1 día';

  @override
  String get cacheRetention3Days => '3 días';

  @override
  String get cacheRetention7Days => '7 días (Predeterminado)';

  @override
  String get cacheRetention30Days => '30 días';

  @override
  String get cacheRetentionForever => 'Para siempre';

  @override
  String get cacheMaxSize2GbDefault => '2 GB (Predeterminado)';

  @override
  String get cacheTriggerAuto => 'Caché automática';

  @override
  String get cacheTriggerManual => 'Caché manual';

  @override
  String get cachePausedDownload => 'Descarga en pausa';

  @override
  String get cacheCanceledDownload => 'Descarga cancelada';

  @override
  String get aiModeStrict => 'Solo existentes';

  @override
  String get aiModePreferExisting => 'Existentes + algunas nuevas';

  @override
  String get aiModeFree => 'Generación libre';

  @override
  String get aiModeStrictDesc =>
      'Usa solo etiquetas predefinidas en categorías marcadas; nunca crea nuevas.';

  @override
  String get aiModePreferExistingDesc =>
      'Prioriza etiquetas existentes y añade 1 o 2 nuevas solo si faltan.';

  @override
  String get aiModeFreeDesc =>
      'La IA genera etiquetas libremente según la imagen y el título.';

  @override
  String get portraitAutoClear1s => '1 s';

  @override
  String get portraitAutoClear3s => '3 s (Predeterminado)';

  @override
  String get portraitAutoClear5s => '5 s';

  @override
  String get portraitAutoClear10s => '10 s';

  @override
  String get portraitAutoClearNever => 'Nunca';

  @override
  String get favIconHeart => 'Corazón suave';

  @override
  String get favIconStar => 'Estrella';

  @override
  String get favIconBookmark => 'Marcador';

  @override
  String get favIconDiamond => 'Diamante';

  @override
  String get favIconSparkle => 'Destello';

  @override
  String get favIconCustom => 'Icono personalizado';

  @override
  String get favIconHidden => 'Oculto';

  @override
  String get edgeSpeedTiered => 'Barra por niveles (Recomendado)';

  @override
  String get edgeSpeedCapsule => 'Cápsula';

  @override
  String get edgeSpeedTieredDesc =>
      'Muestra 2x / 1.5x / 1.25x / 1x / 0.75x de forma clara';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Cápsula compacta que tapa menos pantalla (se oculta en 1 s)';

  @override
  String get edgeActionVariableSpeed => 'Selector de velocidad';

  @override
  String get edgeActionFixed2xLock => '2x fijo (deslizar para bloquear)';

  @override
  String get edgeActionMenu => 'Abrir menú';

  @override
  String get edgeActionDeleteSlide =>
      'Eliminar vídeo (deslizar para confirmar)';

  @override
  String get edgeActionFixed2xLockShort => '2x fijo';

  @override
  String get edgeActionMenuShort => 'Menú';

  @override
  String get edgeActionDeleteSlideShort => 'Deslizar y borrar';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Mantén pulsado para abrir 5 velocidades; desliza y suelta para aplicar';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Mantén para 2x temporal; desliza al candado inferior para bloquear';

  @override
  String get edgeActionMenuDesc => 'Abre siempre el menú de reproducción';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Mantén para mostrar eliminar; desliza dentro y suelta para borrar';

  @override
  String get videoFitContain => 'Ajustar';

  @override
  String get videoFitCover => 'Rellenar';

  @override
  String get videoFitFill => 'Estirar';

  @override
  String get libBrowseFolder => 'Carpetas';

  @override
  String get libBrowseGrid2 => 'Cuadrícula 2 col.';

  @override
  String get libBrowseGrid3 => 'Cuadrícula 3 col.';

  @override
  String get libBrowseList => 'Lista detallada';

  @override
  String get feedSourceAll => 'Todos los vídeos';

  @override
  String get feedSourceLocalOnly => 'Solo local';

  @override
  String get feedSourceNetworkOnly => 'Solo red';

  @override
  String get feedSourceCustom => 'Fuentes personalizadas';

  @override
  String get feedSourceAllDesc => 'Mezcla vídeos locales y de red en el feed';

  @override
  String get feedSourceLocalOnlyDesc =>
      'Solo vídeos del dispositivo y carpetas locales';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'Solo vídeos de SMB / WebDAV / suscripciones';

  @override
  String get feedSourceCustomDesc => 'Solo fuentes específicas seleccionadas';

  @override
  String get netThumbAlways => 'Extraer siempre';

  @override
  String get netThumbCachedOnly => 'Bajo demanda (Recomendado)';

  @override
  String get netThumbDisabled => 'Desactivar';

  @override
  String get netThumbAlwaysDesc =>
      'Genera miniaturas automáticamente al navegar fuentes de red';

  @override
  String get netThumbCachedOnlyDesc =>
      'Sin carga al navegar; guarda al cachear, descargar o reproducir 3 s';

  @override
  String get netThumbDisabledDesc =>
      'No genera miniaturas de red; solo muestra el póster base';

  @override
  String get thumbCacheCap1GbDefault => '1 GB (Predeterminado)';

  @override
  String get iosDestAsk => 'Preguntar cada vez';

  @override
  String get iosDestAskDesc => 'Elegir ubicación antes de cada descarga';

  @override
  String get iosDestPhotos => 'Fotos';

  @override
  String get iosDestPhotosDesc =>
      'Visible directamente en la app Fotos del iPhone';

  @override
  String get iosDestFiles => 'Archivos · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Se guarda en la carpeta de la app sin añadirse a Fotos';

  @override
  String get iosDestPrivate => 'Solo AIxPlayer';

  @override
  String get iosDestPrivateDesc =>
      'Carpeta privada; se borra al desinstalar la app';

  @override
  String get iosDestDialogTitle => 'Ubicación de descarga';

  @override
  String get iosDestRemember => 'Recordar mi elección';

  @override
  String get dupReasonFingerprint => 'Mismo tamaño y huella inicial/final';

  @override
  String get dupReasonNameSize => 'Mismo nombre y tamaño exactos';

  @override
  String get dupReasonSimilarTitle =>
      'Título normalizado igual (posible copia o resolución distinta)';

  @override
  String get updateErrRateLimited =>
      'Demasiadas peticiones a GitHub, inténtalo más tarde';

  @override
  String updateErrHttp(String code) {
    return 'Error al comprobar (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'No se pudo leer la versión remota';

  @override
  String get updateErrTimeout =>
      'Tiempo agotado; puede que GitHub no sea accesible';

  @override
  String get updateErrParse => 'Error al analizar la versión';

  @override
  String get updateErrNetwork =>
      'Error de red; puede que GitHub no sea accesible';

  @override
  String get updateUnknownVersion => 'Versión desconocida';

  @override
  String get updateDlUnsupported =>
      'Esta plataforma no admite instalación APK integrada';

  @override
  String get updateDlUnsupportedWeb => 'Web no admite instalación de APK';

  @override
  String updateDlFailedHttp(String code) {
    return 'Descarga fallida (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'El archivo descargado está vacío';

  @override
  String get updateDlCanceled => 'Descarga cancelada';

  @override
  String get privacyBiometricReason =>
      'Verifica tu huella o rostro para desbloquear AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer bloqueado';

  @override
  String get privacyLockSubtitle =>
      'Introduce tu PIN o usa biometría para desbloquear';

  @override
  String get privacyPinHint => 'Introducir PIN';

  @override
  String get privacyPinWrong => 'PIN incorrecto, inténtalo de nuevo';

  @override
  String get privacyUnlockBtn => 'Desbloquear';

  @override
  String get privacyBiometricBtn => 'Biometría';

  @override
  String get privacyVaultUnavailableWeb =>
      'La vista previa web no admite ocultar carpetas';

  @override
  String get defaultLocalSourceName => 'Biblioteca local (Predet.)';

  @override
  String get defaultBrowserDownloadTag => 'Descarga navegador';

  @override
  String get folderHideInvalidPath => 'Ruta de carpeta inválida';

  @override
  String get folderHideWebUnsupported =>
      'La vista previa web no puede cambiar la galería del sistema';

  @override
  String get folderHideSimulated =>
      'Marcada como oculta (simulado fuera de móvil)';

  @override
  String get folderUnhideDone => 'Carpeta visible de nuevo';

  @override
  String get folderHideCleared => 'Estado oculto limpiado';

  @override
  String get folderHideNoNativeResult => 'Sin respuesta del canal nativo';

  @override
  String get folderHideIosHint =>
      'iOS no admite ocultar mediante .nomedia. Activa el bloqueo por Face ID en Ajustes';

  @override
  String get folderHideRecorded => 'Carpeta oculta registrada';

  @override
  String get folderUnhideRecorded => 'Carpeta visible registrada';

  @override
  String get folderHideFailed =>
      'No se pudo cambiar la visibilidad de la carpeta';

  @override
  String llmTestConnected(String code) {
    return 'Conexión exitosa (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Estado inesperado del servidor: HTTP $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Error de conexión: $error';
  }

  @override
  String get errNetworkOpenStream => 'No se pudo abrir el flujo de red';

  @override
  String get errNetworkEmptyStream => 'Flujo de vídeo vacío';

  @override
  String errSmbConnectFailed(String detail) {
    return 'Error SMB: $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'Error de autenticación SMB. Revisa usuario y contraseña';

  @override
  String get errSmbShareNotFound => 'Recurso compartido SMB no encontrado';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'Error WebDAV: $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'Error de autenticación WebDAV. Revisa credenciales o token';

  @override
  String get errWebdavNotFound => 'Ruta WebDAV no encontrada (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'Error NFS: $detail';
  }

  @override
  String get errNfsMountFailed =>
      'Error al montar NFS. Revisa exportación y permisos';

  @override
  String get errSourceTimeout => 'Tiempo agotado. Revisa la red o el servidor';

  @override
  String errGenericFailed(String detail) {
    return 'Error: $detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Marcador eliminado';

  @override
  String get brwBookmarkAdded => 'Añadido a marcadores';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Añadido a «$folder»';
  }

  @override
  String get brwSniffedTag => 'Navegador';

  @override
  String get brwSniffedSourceName => 'Recursos detectados';

  @override
  String get brwSavedToNetworkLib => 'Guardado en «Biblioteca → Red»';

  @override
  String get brwDailyLimitTitle => 'Límite diario alcanzado';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'La versión gratis permite $limit descargas/día ($usedToday/$limit usadas hoy; se reinicia a medianoche). Reproducir y guardar en Red es ilimitado. Mejora a Pro para descargas sin límite.';
  }

  @override
  String get brwViewProBenefits => 'Ver ventajas Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Descargando en $target…';
  }

  @override
  String get brwViewProgress => 'Ver progreso';

  @override
  String brwDownloadedTo(String target) {
    return 'Descargado en $target';
  }

  @override
  String get brwPlayNow => 'Reproducir';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Descarga interrumpida (reanudable en tareas): $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Exportar marcadores para Chrome';

  @override
  String get brwBookmarksExported =>
      'Marcadores exportados (compatibles con Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml =>
      'HTML de marcadores copiado al portapapeles';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Importar marcadores HTML (Chrome/Edge)';

  @override
  String get brwImportNoValidBookmarks =>
      'No se encontraron marcadores válidos';

  @override
  String brwBookmarksImportedCount(String count) {
    return '$count marcadores nuevos importados';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Marcadores ($count)';
  }

  @override
  String get brwImportBtn => 'Importar';

  @override
  String get brwExportChromeBtn => 'Exportar';

  @override
  String brwAllCount(String count) {
    return 'Todos ($count)';
  }

  @override
  String get brwUngrouped => 'Sin grupo';

  @override
  String get brwBookmarksEmpty =>
      'Sin marcadores. Pulsa la estrella en la barra para guardar';

  @override
  String get brwBookmarkFolderEmpty => 'No hay marcadores en esta carpeta';

  @override
  String get brwMoveFolderTooltip => 'Mover carpeta';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Historial ($count)';
  }

  @override
  String get brwClearAll => 'Vaciar todo';

  @override
  String get brwHistoryEmpty => 'Sin historial de navegación';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Error de Eruda: $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Abre una página web antes de ejecutar el script';

  @override
  String brwScriptRanOnPage(String name) {
    return '«$name» ejecutado en esta página';
  }

  @override
  String get brwHome => 'Inicio';

  @override
  String get brwHomeSearchHint => 'Buscar o escribir URL';

  @override
  String get brwGoTooltip => 'Ir';

  @override
  String get brwFrequentSites => 'Sitios frecuentes';

  @override
  String get brwMyBookmarks => 'Mis marcadores';

  @override
  String get brwManageExport => 'Gestionar / Exportar';

  @override
  String get brwNavBack => 'Atrás';

  @override
  String get brwNavForward => 'Adelante';

  @override
  String get brwStopLoading => 'Detener';

  @override
  String get brwMenuTooltip => 'Menú del navegador';

  @override
  String get brwMenuBookmarks => 'Marcadores';

  @override
  String get brwMenuHistory => 'Historial';

  @override
  String get brwMenuDownloads => 'Descargas';

  @override
  String get brwMenuUserscripts => 'Scripts Via';

  @override
  String get brwAdblockOn => 'Bloqueador: Sí';

  @override
  String get brwAdblockOff => 'Bloqueador: No';

  @override
  String get brwAddBookmark => 'Añadir marcador';

  @override
  String get brwReloadPage => 'Recargar';

  @override
  String get brwBackToHome => 'Ir a inicio';

  @override
  String get brwAddressBarHint => 'URL o búsqueda';

  @override
  String get brwUnbookmarkTooltip => 'Quitar marcador';

  @override
  String get brwBookmarkTooltip => 'Añadir marcador';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Descargando ($count): $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Descargando ($count): $title · $size';
  }

  @override
  String get brwView => 'Ver';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Error al cargar: $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Volver a inicio';

  @override
  String brwFoundVideosCount(String count) {
    return '$count vídeos encontrados';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '$count vídeos detectados';
  }

  @override
  String get brwProbingDurationSize => 'Analizando duración y tamaño…';

  @override
  String get brwNoSniffedVideos => 'No se detectaron vídeos descargables';

  @override
  String get brwRenameFileTooltip => 'Renombrar archivo';

  @override
  String get brwProbing => 'Analizando…';

  @override
  String brwVariantHighest(String label) {
    return '$label (Máx.)';
  }

  @override
  String get brwPlay => 'Reproducir';

  @override
  String get brwDownload => 'Descargar';

  @override
  String get brwCustomFileNameTitle => 'Nombre personalizado';

  @override
  String get brwDownloadFileNameLabel => 'Nombre de archivo (sin extensión)';

  @override
  String get brwSelectedFileEmpty => 'El archivo seleccionado está vacío';

  @override
  String brwScriptImported(String name) {
    return 'Script importado: $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Error al importar: $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Scripts Via / Usuario ($count)';
  }

  @override
  String get brwErudaTitle => 'Depurador web (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Carga por CDN bajo demanda (sin peso extra) con botón flotante';

  @override
  String get brwRun => 'Ejecutar';

  @override
  String get brwPasteUserscriptLabel =>
      'Pega script JS (admite // ==UserScript==)';

  @override
  String get brwImportFile => 'Importar archivo';

  @override
  String get brwAddScript => 'Añadir script';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Consola ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Sin registros (console y errores aparecerán aquí)';

  @override
  String get brwEditScriptTitle => 'Editar script';

  @override
  String get brwScriptNameLabel => 'Nombre del script';

  @override
  String get brwScriptMatchesLabel => 'Reglas (por comas, ej. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'Código JS';

  @override
  String get brwNameLabel => 'Nombre';

  @override
  String get brwFolderInputLabel => 'Carpeta (vacío = sin grupo)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Mover marcador';

  @override
  String get brwFolderNameInputLabel => 'Nombre de carpeta (vacío = sin grupo)';

  @override
  String get brwOpenWindowTitle => 'Abrir ventana';

  @override
  String get brwCloseWindowTooltip => 'Cerrar ventana';

  @override
  String get feedModeSequential => 'Secuencial';

  @override
  String get feedModeListLoop => 'Repetir lista';

  @override
  String get feedModeSingleLoop => 'Repetir uno';

  @override
  String get feedModeShuffleNoRepeat => 'Aleatorio sin repetir';

  @override
  String get feedModeSmartRecommend => 'Recomendación IA';

  @override
  String get feedModeUnwatchedRecommend => 'No vistos';

  @override
  String get feedDefaultLocalSourceName => 'Biblioteca local (Predet.)';

  @override
  String get feedAiNotConfiguredTitle => 'IA no configurada';

  @override
  String get feedAiNotConfiguredContent => 'Configura primero la IA en Ajustes';

  @override
  String get feedAiGoToSettingsBtn => 'Configurar';

  @override
  String get feedIntroTitle => 'Consejos del feed';

  @override
  String get feedIntroContent =>
      '· Mantén pulsado para elegir «Fuentes del feed» (incluso por carpeta), velocidad, detalles, brillo y volumen al 200%.\n· Mantén para acelerar y desliza al candado inferior para fijar o soltar.';

  @override
  String get feedIntroDontShowAgain => 'No mostrar más';

  @override
  String get feedIntroConfirm => 'Aceptar';

  @override
  String get feedLocalCacheDeleted => 'Caché local eliminada';

  @override
  String get feedLocalCacheStarted => 'Cacheando en segundo plano';

  @override
  String get feedAlreadyDownloadedPermanent => 'Este vídeo ya está descargado';

  @override
  String get feedPromotingCacheToDownload =>
      'Moviendo caché a descarga permanente…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Guardado en $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Error al mover, reintenta';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Descarga permanente iniciada en $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Reanudado en $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'Recomendación inteligente IA';

  @override
  String get feedProSmartRecommendDesc =>
      'Disponible en Pro. Secuencial, repetir lista, repetir uno y aleatorio sin repetir siguen siendo gratis.';

  @override
  String get feedProAiEnrichTitle => 'Reconocimiento y etiquetado IA';

  @override
  String get feedProAiEnrichDesc =>
      'Disponible en Pro. Etiquetas manuales y archivos .nfo locales siguen siendo gratis.';

  @override
  String get feedCastSystemHint =>
      'Abre «Pantalla inalámbrica / Duplicar pantalla» en los ajustes del sistema';

  @override
  String get feedAiEnriching => 'Analizando y etiquetando…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source listo: $count etiquetas generadas';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Error de análisis: $error';
  }

  @override
  String get feedDeletePermanentTitle => '¿Eliminar permanentemente?';

  @override
  String feedDeletePermanentContent(String title) {
    return 'Se eliminará «$title» para siempre. En SMB no va a la papelera y no se puede deshacer.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Eliminar';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'Archivo inexistente; registro limpiado: $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Error: el archivo no existe o falta permiso';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Eliminado: $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Error al eliminar: $error';
  }

  @override
  String get feedTrashCanceled => 'Cancelado, el vídeo no se movió';

  @override
  String feedTrashFailed(String error) {
    return 'Error al mover: $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Movido a papelera: $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Error al deshacer: $error';
  }

  @override
  String get feedUnfavoritedToast => 'Quitado de favoritos';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Red lenta · ~$speed recomendado; mantén para cachear';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Red lenta · Usa una red estable o mantén para cachear';

  @override
  String get feedVideoLoadFailed => 'Error al cargar vídeo';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Error al cargar vídeo: $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'No se pudo reproducir el vídeo en red. Revisa la conexión o el servidor';

  @override
  String get feedReloadVideo => 'Recargar';

  @override
  String get feedUnlockScreenTooltip => 'Desbloquear pantalla';

  @override
  String get feedLockScreenTooltip => 'Bloquear pantalla';

  @override
  String get feedSpeedLabel => 'Velocidad';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'IA · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Sin vídeos reproducibles';

  @override
  String get feedSourceSummaryAll => 'Todos los vídeos (local + red)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Personalizado (sin selección)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Personalizado ($sources fuentes · $folders carpetas)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Personalizado ($count fuentes)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Personalizado: $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Personalizado: $names y $count más';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Raíz)';

  @override
  String get feedSourceSheetTitle => 'Fuentes del feed';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Elegir fuentes y carpetas ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Ninguna';

  @override
  String get feedSourceNoConfigured =>
      'No hay fuentes configuradas. Escanea el dispositivo o añade una fuente en «Biblioteca».';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · Todas las carpetas';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count carpetas';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Contraer carpetas';

  @override
  String get feedSourceExpandFoldersTooltip => 'Elegir carpetas en árbol';

  @override
  String get feedSourceCollapseAll => 'Contraer todo';

  @override
  String get feedSourceExpandAll => 'Expandir todo';

  @override
  String get feedSourceRestoreAllFolders => 'Restaurar carpetas';

  @override
  String get feedOptFavoriteTapToCancel => 'Pulsa para quitar';

  @override
  String get feedOptNotFavorited => 'No favorito';

  @override
  String get feedOptAiEnrichTitle => 'IA / Etiquetado';

  @override
  String get feedOptCachedDeleteTitle => 'En caché · Borrar caché';

  @override
  String get feedOptCacheToLocalTitle => 'Guardar en caché';

  @override
  String get feedOptCachedBadge => 'En caché';

  @override
  String get feedOptTempCleanableBadge => 'Temporal';

  @override
  String get feedOptDownloadedTitle => 'Guardado en galería';

  @override
  String get feedOptDownloadingTitle => 'Descargando en galería…';

  @override
  String get feedOptPromoteCacheTitle => 'Pasar caché a descarga';

  @override
  String get feedOptDownloadPermanentTitle => 'Descargar en galería';

  @override
  String get feedOptDownloadedBadge => 'Descargado';

  @override
  String get feedOptDownloadingBadge => 'Descargando';

  @override
  String get feedOptQuickPromoteBadge => 'Rápido';

  @override
  String get feedOptExemptCleanBadge => 'Permanente';

  @override
  String get feedOptVideoDetailsTitle => 'Detalles del vídeo';

  @override
  String get feedOptVideoDetailsTrailing => 'Códec / Resolución / Bitrate';

  @override
  String get feedOptBrightnessTitle => 'Brillo';

  @override
  String get feedOptResetDefault => 'Restablecer';

  @override
  String get feedOptVolumeTitle => 'Volumen';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (Boost)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'Boost $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'Ajuste de pantalla';

  @override
  String get feedOptVideoZoomTitle => 'Zoom de pantalla';

  @override
  String get feedOptPlaybackOrderTitle => 'Orden';

  @override
  String get feedOptCastTitle => 'Transmitir';

  @override
  String get feedOptCastTrailing => 'Pantalla inalámbrica';

  @override
  String get feedOptAudioOnlyTitle => 'Solo audio';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Activo (pulsa para salir)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Apagar pantalla / fondo';

  @override
  String get feedOptClearScreenTitle => 'Modo limpio';

  @override
  String get feedOptRotateScreenTitle => 'Girar pantalla';

  @override
  String get feedOptClearScreenOffTrailing => 'Ocultar botones y texto';

  @override
  String get feedDetailsSourceLocal => 'Biblioteca local';

  @override
  String get feedDetailsSourceSmb => 'Compartición SMB';

  @override
  String get feedDetailsSourceWebdav => 'Remoto WebDAV';

  @override
  String get feedDetailsSourceNfs => 'Compartición NFS';

  @override
  String get feedDetailsSourceRemoteFeed => 'Suscripción / Stream';

  @override
  String get feedDetailsSourceScript => 'Extensión';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Vídeo $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Audio $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Título';

  @override
  String get feedDetailsFieldContainer => 'Contenedor';

  @override
  String get feedDetailsFieldVideoCodec => 'Códec vídeo';

  @override
  String get feedDetailsFieldAudioCodec => 'Códec audio';

  @override
  String get feedDetailsFieldResolution => 'Resolución';

  @override
  String get feedDetailsFieldFps => 'FPS';

  @override
  String get feedDetailsFieldBitrate => 'Bitrate';

  @override
  String get feedDetailsFieldDuration => 'Duración';

  @override
  String get feedDetailsFieldSize => 'Tamaño';

  @override
  String get feedDetailsFieldSource => 'Fuente';

  @override
  String get feedDetailsFieldPath => 'Ruta / URL';

  @override
  String get feedSpeedPickerTitle => 'Velocidad';

  @override
  String get feedSpeedNormal1x => '1.0x Normal';

  @override
  String get feedZoomRestoredToast => 'Zoom restablecido';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Zoom $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Velocidad 1x restaurada';

  @override
  String get feedSpeedLocked2xToast => 'Velocidad 2x bloqueada';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Cambiado a $speed';
  }

  @override
  String get feedZoomResetButton => 'Restablecer';

  @override
  String get feedDeleteReleaseConfirm => 'Suelta para borrar';

  @override
  String get feedDeleteSlideInHint => 'Desliza para borrar';

  @override
  String get feedSpeedReleaseRestore1x => 'Suelta para 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Suelta para fijar 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'Desliza aquí para fijar 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Desliza para elegir · Suelta: $speed';
  }

  @override
  String get setFavIconTitle => 'Icono de favoritos';

  @override
  String get setFavIconBuiltinSection => 'Iconos integrados';

  @override
  String get setFavIconCustomSection => 'Icono personalizado';

  @override
  String get setFavIconCustomFeatureName => 'Icono de favoritos personalizado';

  @override
  String get setFavIconCustomProDesc =>
      'Importar tu propia imagen como icono de favoritos es exclusivo de Pro. Los iconos integrados son gratis.';

  @override
  String get setFavIconWebUnsupported =>
      'La vista previa web no admite importar imágenes';

  @override
  String get setFavIconPickerTitle => 'Elegir icono personalizado';

  @override
  String get setFavIconImportedSnack => 'Icono personalizado aplicado';

  @override
  String get setFavIconImportRowTitle => 'Importar de galería (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Icono importado · pulsa para cambiar';

  @override
  String get setFavIconImportEmptySub =>
      'Se recomienda PNG con fondo transparente';

  @override
  String get setFavIconClearRestore =>
      'Quitar icono y restaurar predeterminado';

  @override
  String get setFavIconDisplayModeSection => 'Modo de visualización';

  @override
  String get setFavIconHiddenSub =>
      'Oculta el icono en pantalla. El estado sigue en el menú y puedes tocar dos veces para cambiarlo';

  @override
  String get setGestureTitle => 'Gestos';

  @override
  String get setGesturePortraitSection => 'Modo vertical';

  @override
  String get setGestureLandscapeSection => 'Pantalla completa horizontal';

  @override
  String get setGestureVerticalSection =>
      'Deslizamiento vertical (Izq. 1/4 · Der. 1/4)';

  @override
  String get setGestureLeftBrightnessTitle =>
      'Brillo deslizando a la izquierda';

  @override
  String get setGestureLeftBrightnessSub =>
      'Desliza arriba/abajo en el 1/4 izquierdo (5%~100%)';

  @override
  String get setGestureRightVolumeTitle => 'Volumen deslizando a la derecha';

  @override
  String get setGestureRightVolumeSub =>
      'Desliza arriba/abajo en el 1/4 derecho (0%~200%)';

  @override
  String get setGestureEdgeSection => 'Pulsación larga en bordes (Clásico)';

  @override
  String get setGestureLeftEdgeTitle => 'Borde izquierdo';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Acción borde izquierdo';

  @override
  String get setGestureRightEdgeTitle => 'Borde derecho';

  @override
  String get setGestureRightEdgeSheetTitle => 'Acción borde derecho';

  @override
  String get setGestureQuickBothVariable => 'Ambos: multivelocidad';

  @override
  String get setGestureQuickBothFixed2x => 'Ambos: 2x fijo';

  @override
  String get setGestureSpeedBarSection => 'Estilo de barra de velocidad';

  @override
  String get setGestureClassicTitle => 'Gesto clásico';

  @override
  String get setGestureClassicSub =>
      'Toque: pausa/reproducir · Doble: favorito · Largo: menú';

  @override
  String get setGestureDouyinTitle => 'Modo vídeo corto';

  @override
  String get setGestureDouyinSub =>
      'Toque: controles · Doble: pausa/reproducir · Largo: velocidad';

  @override
  String get setVideoFitTitle => 'Proporción y ajuste';

  @override
  String get setVideoFitLandscapeSection =>
      'Horizontal (Recomendado: Rellenar)';

  @override
  String get setVideoFitPortraitSection => 'Vertical (Recomendado: Ajustar)';

  @override
  String get setVideoFitContainTitle => 'Ajustar (Original)';

  @override
  String get setVideoFitContainSub =>
      'Muestra todo el cuadro; puede dejar bordes negros';

  @override
  String get setVideoFitCoverTitle => 'Rellenar (Recorte proporcional)';

  @override
  String get setVideoFitCoverSub =>
      'Llena la pantalla sin bordes con recorte mínimo';

  @override
  String get setVideoFitFillTitle => 'Estirar (Forzar)';

  @override
  String get setVideoFitFillSub =>
      'Sin recortes; puede distorsionar ligeramente';

  @override
  String get setNetFeedTitle => 'Suscripciones y WebDAV';

  @override
  String get setNetFeedSavedSnack => 'Ajustes de red guardados';

  @override
  String get setNetFeedIntro =>
      'Configura encabezados y actualización predeterminados para M3U/JSON. Cada fuente puede sobrescribirlos.';

  @override
  String get setNetFeedUaLabel => 'User-Agent predeterminado (opcional)';

  @override
  String get setNetFeedRefererLabel => 'Referer predeterminado (opcional)';

  @override
  String get setNetFeedRefreshTitle => 'Intervalo de actualización';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Comprobar cada $hours h';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours h';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days d';
  }

  @override
  String get setNetCacheTitle => 'Caché de red';

  @override
  String get setNetCacheThumbClearedSnack => 'Caché de miniaturas vaciada';

  @override
  String get setNetCacheClearedSnack => 'Caché de vídeo vaciada';

  @override
  String get setNetCacheStrategySheetTitle => 'Estrategia de caché';

  @override
  String get setNetCacheThumbPolicySheetTitle => 'Miniaturas de red';

  @override
  String get setNetCacheRetentionSheetTitle => 'Retención de caché';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Límite de miniaturas';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Subcarpeta actualizada; reescanea la red para aplicar';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Límite de caché de red';

  @override
  String get setNetCacheIosLocTitle => 'Ubicación de descarga iOS';

  @override
  String get setNetCacheStorageSection => 'Espacio y limpieza';

  @override
  String get setNetCacheUsageTitle => 'Uso de caché de vídeo';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return '$size ($count vídeos) · Límite $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Tareas y progreso';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count activas';
  }

  @override
  String get setNetCacheTasksViewList => 'Ver lista';

  @override
  String get setNetCachePolicySection => 'Política y retención';

  @override
  String get setNetCacheStrategyTitle => 'Estrategia de caché';

  @override
  String get setNetCacheRetentionTitle => 'Tiempo de retención';

  @override
  String get setNetCacheMaxSizeTitle => 'Límite máximo';

  @override
  String get setNetCacheThumbPolicyTitle => 'Extracción de miniaturas';

  @override
  String get setNetCacheSidecarTitle => 'Priorizar vistas previas del NAS';

  @override
  String get setNetCacheSidecarSub =>
      'Busca imágenes con igual nombre en la carpeta y subcarpetas';

  @override
  String get setNetCacheRemoteFolderTitle => 'Subcarpetas de miniaturas';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'En uso: $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Separa varios nombres con comas. Se buscarán JPG/PNG/WebP con el mismo nombre.';

  @override
  String get setNetCacheRestoreDefault => 'Restablecer';

  @override
  String get setPlaybackTitle => 'Reproducción y pantalla';

  @override
  String get setPlaybackImmersiveSection => 'Pantalla inmersiva';

  @override
  String get setPlaybackImmersiveTitle => 'Ocultar barra de estado';

  @override
  String get setPlaybackImmersiveSub =>
      'Oculta hora y batería al reproducir; desliza desde arriba para verlas';

  @override
  String get setPlaybackAutoClearSection => 'Autoocultado vertical (Clásico)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Oculta controles y barra inferior tras el tiempo de inactividad.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Autoocultar';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Retardo';

  @override
  String get setPlaybackAutoClearDelayHint => 'Ej.: 3';

  @override
  String get setPlaybackSecondsSuffix => 's';

  @override
  String get setPlaybackAutoClearDelayHelper => 'Rango 1 ~ 600 s (predet. 3 s)';

  @override
  String get setPlaybackHideBottomBarTitle =>
      'Ocultar barra inferior en el feed';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Oculta las 4 pestañas al entrar para evitar parpadeos';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Mostrar barra con';

  @override
  String get setPlaybackWakeBackOnly => 'Solo botón Atrás';

  @override
  String get setPlaybackWakeTapOrBack => 'Toque / Botón Atrás';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Tocar para pausar no muestra la barra; solo el botón Atrás.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Tocar la pantalla o pulsar Atrás muestra las 4 pestañas.';

  @override
  String get setPlaybackAutoResumeSection => 'Reanudación automática';

  @override
  String get setPlaybackAutoResumeTitle => 'Recordar progreso';

  @override
  String get setPlaybackAutoResumeSub =>
      'Salta al último punto guardado al reabrir el vídeo';

  @override
  String get setPlaybackResumeMinLabel => 'Duración mínima';

  @override
  String get setPlaybackMinutesSuffix => 'min';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = sin límite (predet. ≥ 3 min para evitar clips cortos)';

  @override
  String get setPlaybackResumeToastTitle => 'Aviso breve al reanudar';

  @override
  String get setPlaybackResumeToastSub =>
      'Muestra «Reanudado en XX:XX» abajo a la derecha';

  @override
  String get setPlaybackResumeSafeRule =>
      'Regla: solo si reproducido ≥ 10 s y quedan ≥ 15 s (< 95%).';

  @override
  String get setPlaybackInfoSection => 'Indicadores en pantalla';

  @override
  String get setPlaybackResBadgeTitle => 'Mostrar resolución al iniciar';

  @override
  String get setPlaybackResBadgeSub =>
      'Muestra la resolución (ej. 1920 x 1080) arriba por 3 s';

  @override
  String get setPlaybackZoomResetTitle => 'Botón para restablecer zoom';

  @override
  String get setPlaybackZoomResetSub =>
      'Visible tras hacer zoom; oculto aún funciona doble toque con dos dedos';

  @override
  String get setPlaybackVisualSection => 'Imagen e iconos';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Vertical $portrait · Horizontal $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'Enlace copiado, ábrelo en el navegador';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Nueva versión $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Versión actual: $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Nueva versión disponible. Actualiza encima para conservar biblioteca, etiquetas y marcadores.';

  @override
  String get setUpdateIgnoreBtn => 'Ignorar versión';

  @override
  String get setUpdateLaterBtn => 'Más tarde';

  @override
  String get setUpdateNowBtn => 'Actualizar';

  @override
  String get setUpdateCheckFailedTitle => 'Error al buscar actualizaciones';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nReintenta luego o descarga desde GitHub Releases / página alternativa o grupo QQ.';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'Espejo';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'No se pudo abrir el instalador. Descarga desde el navegador.';

  @override
  String get setUpdateDownloadingPct => 'Descargando…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Descargando $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Permiso requerido';

  @override
  String get setUpdateDlFailedTitle => 'Error de descarga';

  @override
  String get setUpdateNeedsPermBody =>
      'Descarga completa.\n\nActiva «Permitir instalar apps desconocidas» para AIxPlayer y pulsa «Reintentar instalación».';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nTambién puedes abrir la página de descarga en el navegador.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Error de red';

  @override
  String get setUpdateRetryInstallBtn => 'Reintentar instalación';

  @override
  String get setStatsTitle => 'Estadísticas y preferencias';

  @override
  String get setStatsPeriodDay => 'Día';

  @override
  String get setStatsPeriodWeek => 'Sem.';

  @override
  String get setStatsPeriodMonth => 'Mes';

  @override
  String get setStatsPeriodYear => 'Año';

  @override
  String get setStatsPeriodCustom => 'Rango';

  @override
  String get setStatsWindowAll => 'Todo el historial';

  @override
  String setStatsWindowYear(String year) {
    return 'Año $year';
  }

  @override
  String get setStatsWindowCustom => 'Rango personalizado';

  @override
  String get setStatsAdvFilterTitle => 'Filtro avanzado de fechas';

  @override
  String get setStatsQuickRanges => 'Rangos rápidos';

  @override
  String get setStatsYesterday => 'Ayer';

  @override
  String get setStatsLast7Days => 'Últimos 7 días';

  @override
  String get setStatsLast30Days => 'Últimos 30 días';

  @override
  String get setStatsLastMonth => 'Mes pasado';

  @override
  String get setStatsLastYear => 'Año pasado';

  @override
  String get setStatsDatePickerHelp => 'Elige días / semanas / meses';

  @override
  String get setStatsCustomRangeBtn => 'Elegir rango de fechas';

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
  String get setStatsAdvFilterTooltip => 'Filtro avanzado';

  @override
  String get setStatsPeriodHint =>
      'Agrupado por última visualización · Pulsa la fecha para filtrar';

  @override
  String get setStatsHeroAllLabel => 'Tiempo total estimado';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Tiempo estimado ($period)';
  }

  @override
  String get setStatsMetricPlays => 'Reproducciones';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Finalización';

  @override
  String get setStatsMetricFavRatio => 'Favoritos';

  @override
  String get setStatsRankTitle => 'Ranking de vídeos (pulsa para abrir)';

  @override
  String get setStatsRankRewatched => 'Más vistos';

  @override
  String get setStatsRankLongest => 'Más tiempo';

  @override
  String get setStatsRankRecent => 'Recientes';

  @override
  String get setStatsRankEmptyAll =>
      'Aún no hay historial; mira algunos vídeos primero';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'Sin registros en $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'Ranking';

  @override
  String get setStatsLibraryTitle => 'Biblioteca y espacio';

  @override
  String get setStatsNetworkLibLabel => 'Red (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count vídeos · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Categorías favoritas';

  @override
  String get setStatsCatRankSub =>
      'Basado en reproducciones, finalización y favoritos';

  @override
  String get setStatsCatRankEmpty => 'Aún no hay datos suficientes';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% afinidad';
  }

  @override
  String get setStatsTagRankTitle => 'Top 8 etiquetas';

  @override
  String get setStatsTagRankEmpty => 'Sin registros de etiquetas';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Sin grupo';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '$plays vistas · $watch · $completion% · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'Error al guardar PIN. Revisa el almacenamiento seguro';

  @override
  String get setPinSavedSnack => 'PIN cifrado guardado y bloqueo activado';

  @override
  String get setLlmTestingStatus => 'Probando conexión API...';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'Ya tienes la última versión ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback => 'Error de red, reintenta luego';

  @override
  String get setLangSectionTop20 => 'Principales (Top 20 · Revisados)';

  @override
  String get setLangSectionExtended => 'Más idiomas (Extendido)';

  @override
  String get setGestureShortClassic => 'Clásico';

  @override
  String get setGestureShortDouyin => 'Vídeo corto';

  @override
  String get setStartupTabTitle => 'Pestaña de inicio';

  @override
  String setStartupTabSub(String tab) {
    return 'Abrir al iniciar: $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Todos los vídeos (local + red)';

  @override
  String get setFeedSourceCustomEmpty => 'Personalizado (vacío)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Personalizado ($sources fuentes · $folders carpetas)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Personalizado ($sources fuentes)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Personalizado: $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Personalizado: $names y $count más';
  }

  @override
  String get setAiHelpTitle => 'Protocolos y modelos compatibles';

  @override
  String get setAiHelpS1Title => '1. Protocolo API';

  @override
  String get setAiHelpS1Body =>
      'Usa Chat Completions compatible con OpenAI:\n• Prueba: GET <Base URL>/models\n• Análisis/Búsqueda/Recomendación: POST <Base URL>/chat/completions\n• Auth: Authorization: Bearer <API Key> (opcional en local)';

  @override
  String get setAiHelpS2Title => '2. Requisitos del modelo';

  @override
  String get setAiHelpS2Body =>
      'El análisis envía fotogramas mediante image_url (data:image/jpeg;base64,...), así que requiere un modelo multimodal de visión. Modelos solo texto sirven para búsqueda y recomendación.';

  @override
  String get setAiHelpS3Title => '3. Ejemplos de Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (local/LAN): http://192.168.1.100:11434/v1\n  Modelos: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (Gemini):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Otros compatibles (vLLM, OpenAI, OpenRouter…): introduce Base URL con /v1, API Key y modelo de visión.';

  @override
  String get setAiHelpS4Title => '4. Privacidad';

  @override
  String get setAiHelpS4Body =>
      'Solo se envían fotogramas o metadatos cuando usas funciones IA. Con una dirección LAN, los datos no salen a Internet.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'Tema $name';
  }

  @override
  String get setThemeLockedProDesc =>
      'La versión gratis incluye 3 temas (iOS Oscuro, iOS Claro, Aurora Cian). Los otros 7 temas son exclusivos de Pro.';

  @override
  String get setSectionAdvanced => 'Avanzado';

  @override
  String get setAutoPlayEnterFeedTitle => 'Reproducción automática en feed';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Al desactivar, el feed queda en pausa al entrar para evitar sonido accidental';

  @override
  String get setFeedSourceTitle => 'Fuentes del feed';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Vertical $portrait · Horizontal $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Inmersivo · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Limpio $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Reanudar ≥$min min';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Reanudar siempre';

  @override
  String get setPlaybackResumeOffShort => 'Reanudación desactivada';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return '$size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Fuentes de red y scripts';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'Encabezados M3U/JSON y actualización cada $hours h';
  }

  @override
  String get setSectionStats => 'Estadísticas y preferencias';

  @override
  String get setStatsEntryTitle => 'Informe de tiempo y preferencias';

  @override
  String get setStatsEntrySub =>
      'Tiempo total, finalización, categorías y etiquetas favoritas';

  @override
  String get setStatsProFeatureName => 'Estadísticas y preferencias';

  @override
  String get setStatsProDesc =>
      'El tiempo total, rankings y análisis de biblioteca son exclusivos de Pro.';

  @override
  String get setAiHelpEntrySub =>
      'Ver protocolo OpenAI, requisitos de visión y ejemplos de Base URL';

  @override
  String get setAiModelLabel => 'Nombre del modelo';

  @override
  String get setAiApiKeyLabel => 'API Key (opcional)';

  @override
  String get setAiTmdbKeyLabel =>
      'TMDB API Key (opcional · pósters y etiquetas)';

  @override
  String get setAiTmdbKeyHint => 'Vacío: prioriza .nfo local y luego IA';

  @override
  String get setAiStrategyTitle => 'Estrategia de etiquetado IA';

  @override
  String get setAiCategoryMgrTitle => 'Categorías y etiquetas';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats categorías · $tags etiquetas IA';
  }

  @override
  String get setSectionCommunityPro => 'Comunidad y licencia Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · Activo';

  @override
  String get setProActivateTileTitle => 'Activar AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (ID $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Introduce una clave offline (AIX-...) para desbloquear todo';

  @override
  String get setQqGroupTitle => 'Grupo oficial QQ de AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'Grupo: $group (soporte, comunidad y claves Pro)';
  }

  @override
  String get setVersionLoading => 'Leyendo versión…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (Debug)';

  @override
  String get setLicenseFree => 'Gratis';

  @override
  String get setAppVersionTitle => 'Versión';

  @override
  String get setVersionCopiedSnack => 'Versión y entorno copiados';

  @override
  String get setCheckUpdateTitle => 'Buscar actualizaciones';

  @override
  String get setCheckUpdateChecking => 'Comprobando…';

  @override
  String get setCheckUpdateIdle =>
      'Las comprobaciones automáticas son silenciosas';

  @override
  String get setPinDialogTitle => 'Configurar PIN de privacidad';

  @override
  String get setPinDialogLabel => 'PIN de 4 a 6 dígitos';

  @override
  String get setPinDialogMinErr => 'Introduce al menos 4 dígitos';

  @override
  String get libSizeFilterLabel => 'Tamaño';

  @override
  String get libSizeUnlimited => 'Sin límite';

  @override
  String get libSizeFilterTitle => 'Filtrar por tamaño';

  @override
  String get libSizeRangeInvalid => 'Rango inválido';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '$matched / $total';
  }

  @override
  String get libSizeQuickRanges => 'Rangos rápidos';

  @override
  String get libSizeDragToAdjust => 'Arrastra para ajustar';

  @override
  String get libSizeNoLimit => 'Sin límite';

  @override
  String get libSizeExactInputHint => 'Entrada exacta (vacío = sin límite)';

  @override
  String get libSizeMin => 'Mín.';

  @override
  String get libSizeMax => 'Máx.';

  @override
  String get libSizeMinGreaterThanMax => 'El mínimo no puede superar al máximo';

  @override
  String get libSizeIncludeUnknown => 'Incluir tamaño desconocido';

  @override
  String get libSizeIncludeUnknownSub =>
      'Mantener vídeos con tamaño 0 al filtrar';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Aplicar ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Aplicar (sin límite)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | $count vistas';
  }

  @override
  String libColdExportCopied(String count) {
    return '$count rutas para comprimir (H.265) copiadas';
  }

  @override
  String get libColdConfirmMoveTitle => 'Mover a la papelera';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return 'Seleccionaste $count vídeos ($size).\nPodrás restaurarlos luego desde la papelera. ¿Continuar?';
  }

  @override
  String get libColdConfirmMoveBtn => 'Mover';

  @override
  String get libColdConfirmEmptyTitle => 'Vaciar papelera';

  @override
  String get libColdConfirmEmptyBody =>
      'Se eliminarán permanentemente todos los vídeos en la papelera. ¡No se puede deshacer!';

  @override
  String get libColdEmptyConfirmBtn => 'Vaciar';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '$selected / $total seleccionados ($size)';
  }

  @override
  String get libColdEmptyState =>
      'No hay archivos grandes sin ver. ¡Todo en orden!';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · $count vistas · $path';
  }

  @override
  String get libDupNoneFound => 'No se encontraron duplicados';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '$exact exactos (ahorro $reclaim) · $suspected posibles';
  }

  @override
  String get libDupSelectExtras => 'Seleccionar copias extra';

  @override
  String get libDupEmptyState => '¡Genial! No hay vídeos duplicados.';

  @override
  String get libDupExactBadge => 'Duplicado exacto';

  @override
  String get libDupSuspectedBadge => 'Posible copia';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count copias';
  }

  @override
  String get libDupRecommendedKeep => 'Conservar';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · $count vistas · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Asistente de limpieza';

  @override
  String get libColdEmptyTrashBtn => 'Vaciar papelera';

  @override
  String libCleanupTabCold(String count) {
    return 'Grandes sin ver ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Duplicados ($count)';
  }

  @override
  String get libColdExportBtn => 'Copiar lista H.265';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'A papelera ($count)';
  }

  @override
  String get libFolderGoUp => 'Subir nivel';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos vídeos · $subs subcarpetas · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos vídeos · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'Solo app';

  @override
  String get libFolderActions => 'Opciones de carpeta';

  @override
  String get libFolderOpen => 'Abrir carpeta';

  @override
  String get libFolderPlayAll => 'Reproducir todo';

  @override
  String get libFolderUnhideMenu => 'Mostrar en galería';

  @override
  String get libFolderHideMenu => 'Ocultar (solo AIxPlayer)';

  @override
  String get libAiSearchEx1 => 'Favoritos vistos recientemente';

  @override
  String get libAiSearchEx2 => 'Ciencia ficción o acción de más de 10 min';

  @override
  String get libAiSearchEx3 => 'Vídeos graciosos en mi NAS';

  @override
  String get libAiSearchEx4 => 'Alta calidad con etiqueta playa o viaje';

  @override
  String libAiSearchFailed(String error) {
    return 'Error en búsqueda IA: $error';
  }

  @override
  String get libAiSearchAllIndexed => 'Todos los vídeos ya están indexados';

  @override
  String libAiSearchBackfillDone(String count) {
    return 'Índice completado para $count vídeos';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Interrumpido: $error';
  }

  @override
  String get libAiSearchTitle => 'Búsqueda semántica IA';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Reproducir ($count)';
  }

  @override
  String get libAiSearchHint => 'Describe el vídeo que buscas…';

  @override
  String get libAiSearchSubmit => 'Buscar';

  @override
  String get libAiSearchScopeAll => 'Todo';

  @override
  String get libAiSearchScopeLocal => 'Solo local';

  @override
  String get libAiSearchScopeNetwork => 'Solo red (NAS)';

  @override
  String get libAiSearchTryLabel => 'Prueba buscar:';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'Análisis IA · $count resultados';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Análisis local · $count resultados';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Indexando ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count vídeos sin descripción ni etiquetas';
  }

  @override
  String get libAiSearchBackfillBtn => 'Indexar 10';

  @override
  String get libAiSearchEmpty =>
      'Sin resultados; prueba otra descripción o indexa más vídeos';

  @override
  String get libBadgeLocal => 'Local';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Guardado en $dest (permanente)';
  }

  @override
  String get libCachePromoteFailed =>
      'Error al guardar; la caché puede haber expirado';

  @override
  String get libCacheTasksTitle => 'Descargas y caché';

  @override
  String get libCacheClearFinished => 'Limpiar finalizadas';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Descargas ($total) · $active act.';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Descargas ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Caché ($total) · $active act.';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Caché ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Todas ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'Activas ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Listas ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'No hay descargas permanentes\nLos vídeos en Movies/AIxPlayer no se borran automáticamente';

  @override
  String get libCacheEmptyDownloadsActive => 'No hay descargas activas';

  @override
  String get libCacheEmptyDownloadsCompleted => 'No hay descargas completadas';

  @override
  String get libCacheEmptyCachesAll =>
      'No hay tareas de caché\nReproduce un vídeo de red o elige «Guardar en caché»';

  @override
  String get libCacheEmptyCachesActive => 'No hay cachés activas';

  @override
  String get libCacheEmptyCachesCompleted => 'No hay cachés completadas';

  @override
  String get libCacheStatusQueued => 'En cola…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return 'Descargado $received…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'En pausa · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'En pausa · $received';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Completado · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Cancelado';

  @override
  String libCacheStatusFailed(String error) {
    return 'Error: $error';
  }

  @override
  String get libCacheUnknownError => 'Error desconocido';

  @override
  String get libCacheTooltipPause => 'Pausar';

  @override
  String get libCacheTooltipResume => 'Reanudar';

  @override
  String get libCacheTooltipCancel => 'Cancelar';

  @override
  String get libCacheTooltipDeleteTask => 'Eliminar tarea';

  @override
  String get libCacheTooltipPromote => 'Guardar permanente';

  @override
  String get libCacheTooltipPlayDownload => 'Reproducir descarga';

  @override
  String get libCacheTooltipPlayCache => 'Reproducir caché';

  @override
  String get libTagBatchCreateCatsTitle => 'Crear categorías en lote';

  @override
  String get libTagBatchCreateCatsSub => 'Separa con comas o saltos de línea:';

  @override
  String get libTagBatchCreateCatsHint =>
      'Ej.: Género, Estilo, Tema\no una por línea';

  @override
  String get libTagCreateAction => 'Crear';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '$count categorías creadas';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Añadir etiquetas a «$category»';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Separa con comas, # o líneas (se moverán desde otras categorías):';

  @override
  String get libTagBatchAddToCatHint =>
      'Ej.: Acción, Sci-Fi, Thriller\no #Drama #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '$count etiquetas añadidas a «$category»';
  }

  @override
  String get libTagRenameCatTitle => 'Renombrar categoría';

  @override
  String get libTagCatNameLabel => 'Nombre';

  @override
  String libTagPickColorTitle(String category) {
    return 'Color de «$category»';
  }

  @override
  String get libTagApplyTplTitle => 'Aplicar plantilla';

  @override
  String get libTagAiGenTplBtn => 'Generar con IA';

  @override
  String get libTagTplMergeTitle => 'Combinar con existentes (Recomendado)';

  @override
  String get libTagTplMergeOnSub =>
      'Conserva tus categorías y solo añade nuevas';

  @override
  String get libTagTplMergeOffSub =>
      'Reemplaza las categorías actuales por la plantilla';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Plantilla «$title» aplicada';
  }

  @override
  String get libTagTplApplyBtn => 'Aplicar';

  @override
  String get libTagAiGenTplProName => 'Plantilla IA con un toque';

  @override
  String get libTagAiGenTplProDesc =>
      'Generar plantillas automáticamente con IA es exclusivo de Pro. Las plantillas integradas y la gestión manual son gratis.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return '$count categorías generadas y combinadas';
  }

  @override
  String get libTagNeedAtLeastOneCat => 'Crea primero al menos una categoría';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Mover $count etiquetas a';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count etiquetas';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '$count etiquetas movidas';
  }

  @override
  String get libTagNeedTwoToMerge =>
      'Selecciona al menos 2 etiquetas para combinar';

  @override
  String libTagMergedSnack(String count, String target) {
    return '$count etiquetas combinadas en #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Confirmar eliminación';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Se quitarán $count etiquetas de las categorías y vídeos (no borra los vídeos). ¿Continuar?';
  }

  @override
  String get libTagRemoveBtn => 'Quitar';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '$count etiquetas eliminadas';
  }

  @override
  String get libTagUngrouped => 'Sin grupo';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Categoría: $category · $count vídeos';
  }

  @override
  String get libTagMoveToOtherCat => 'Mover a otra categoría';

  @override
  String get libTagRenameSyncAll => 'Renombrar (todos los vídeos)';

  @override
  String get libTagRemoveFromCatKeepUngrouped =>
      'Quitar de categoría (dejar sin grupo)';

  @override
  String get libTagDeleteFromAllVideos => 'Eliminar de todos los vídeos';

  @override
  String get libTagRenameTitle => 'Renombrar etiqueta';

  @override
  String get libTagNewNameLabel => 'Nuevo nombre';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag renombrada a #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag quitada de la categoría';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag eliminada de todos los vídeos';
  }

  @override
  String get libTagAiPolicyTitle => 'Estrategia de categorías IA';

  @override
  String get libTagAiBuildTplShort => 'Plantilla IA';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Categorías ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Plantillas';

  @override
  String get libTagBatchCreateShort => 'Crear lote';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count etiquetas · contraer';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count etiquetas · expandir';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Categoría «$category» eliminada';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Añadir etiquetas en lote';

  @override
  String get libTagDeleteCatMenu => 'Eliminar categoría';

  @override
  String get libTagCatEmptyHint => 'Sin etiquetas; añádelas abajo';

  @override
  String get libTagBatchAddShort => 'Añadir';

  @override
  String get libTagSearchHint => 'Buscar etiqueta…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Sin grupo ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Vacías ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Seleccionar visibles';

  @override
  String get libTagEmptyFilter => 'Sin etiquetas para este filtro';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count vídeos';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count selec.';
  }

  @override
  String get libTagManagerTitle => 'Categorías y etiquetas';

  @override
  String get libTagMultiSelectTooltip => 'Selección múltiple';

  @override
  String libTagPoolTab(String count) {
    return 'Etiquetas ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Mover';

  @override
  String get libTagMergeBtn => 'Combinar';

  @override
  String get libTagCleanupBtn => 'Limpiar';

  @override
  String libTagParsedCount(String count) {
    return '$count detectadas:';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'Combinar $count etiquetas';
  }

  @override
  String get libTagMergeDialogSub =>
      'Se unirán en una sola etiqueta en todos los vídeos:';

  @override
  String get libTagMergeTargetLabel => 'Etiqueta destino';

  @override
  String get libTagMergeConfirmBtn => 'Combinar';

  @override
  String get libTagAiTplEmptyErr =>
      'La IA no devolvió una estructura válida; detalla más tu descripción';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Error al generar: $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'Generar categorías con IA';

  @override
  String get libTagAiTplDialogSub =>
      'Describe tu biblioteca (opcional; la IA analizará tus vídeos y etiquetas):';

  @override
  String get libTagAiTplDialogHint =>
      'Ej.: anime, vlogs de viaje, cine sci-fi…';

  @override
  String get libTagAiTplGenerating => 'Generando…';

  @override
  String get libTagAiTplGenAndMerge => 'Generar y combinar';

  @override
  String get libSrcPasswordSavedKeep =>
      'Contraseña (guardada, vacío = mantener)';

  @override
  String get libSrcPasswordKeepOrig => 'Contraseña (vacío = mantener)';

  @override
  String get libSrcPasswordKeep => 'Contraseña (vacío = mantener)';

  @override
  String get libSrcPasswordOptional => 'Contraseña (opcional)';

  @override
  String get libSrcNeedHost => 'Introduce primero el host / IP';

  @override
  String get libSrcFetchingShares => 'Obteniendo carpetas compartidas…';

  @override
  String get libSrcNoSharesFound =>
      'Conectado, pero no se ven carpetas compartidas. Escríbela manualmente';

  @override
  String libSrcSharesFound(String count) {
    return '$count carpetas encontradas; selecciona';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count carpetas)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Seleccionada: $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '$count seleccionadas: $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Error al listar comparticiones: $error';
  }

  @override
  String get libSrcFetchingExports => 'Obteniendo exportaciones NFS…';

  @override
  String get libSrcNoExportsFound =>
      'Conectado, pero sin exportaciones visibles. Escríbela (ej. /volume1/video)';

  @override
  String libSrcExportsFound(String count) {
    return '$count exportaciones encontradas';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Elegir exportación NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Seleccionada: $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Error al listar NFS: $error';
  }

  @override
  String get libSrcNeedHostAndExport => 'Introduce host y ruta de exportación';

  @override
  String get libSrcNeedExportPath =>
      'Introduce o elige una ruta de exportación';

  @override
  String get libSrcTestingNfs => 'Probando NFS…';

  @override
  String get libSrcTestNfsOk => 'Conexión exitosa; exportación NFS accesible';

  @override
  String libSrcTestFailed(String error) {
    return 'Error de conexión: $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Introduce la URL WebDAV';

  @override
  String get libSrcTestingWebDav => 'Probando WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'Unidad WebDAV';

  @override
  String get libSrcTestWebDavOk =>
      'Conexión exitosa; directorio WebDAV accesible';

  @override
  String get libSrcCloudGuideTitle => 'Montar nubes vía WebDAV';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Instala OpenList (AList) o CloudDrive2 en tu PC, NAS o router e inicia sesión en tu nube.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Activa el servicio WebDAV (se recomienda «Redirección 302» en OpenList).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Vuelve aquí e introduce http://IP_LAN:puerto/dav con tu usuario/contraseña y pulsa «Probar».';

  @override
  String get libSrcCloudGuideNote =>
      'Nota: WebDAV es el método más estable cuando las API oficiales están limitadas.';

  @override
  String get libSrcNeedHostAndShare =>
      'Introduce el host y elige una carpeta compartida';

  @override
  String get libSrcTestingConn => 'Probando conexión…';

  @override
  String get libSrcTestSmbOk => 'Conexión exitosa; carpeta accesible';

  @override
  String get libSrcWebDemoDir => 'Carpeta demo web';

  @override
  String get libSrcPickLocalDirTitle => 'Elegir carpeta local';

  @override
  String get libSrcDefaultLocalFolder => 'Carpeta local';

  @override
  String get libSrcDefaultLocalDirName => 'Directorio local';

  @override
  String get libSrcDefaultFeedName => 'Suscripción web';

  @override
  String get libSrcNeedNfsExport => 'Introduce o elige una exportación NFS';

  @override
  String get libSrcNeedSmbShare =>
      'Introduce o selecciona una carpeta compartida';

  @override
  String get libSrcEditLocalTitle => 'Editar carpeta local';

  @override
  String get libSrcEditNetworkTitle => 'Editar fuente de red';

  @override
  String get libAddLocalDir => 'Añadir carpeta local';

  @override
  String get libAddNetworkResource => 'Añadir fuente de red';

  @override
  String get libSrcAddTitle => 'Añadir fuente';

  @override
  String get libSrcLocalFolderSeg => 'Carpeta local';

  @override
  String get libSrcProtocolLabel => 'Protocolo';

  @override
  String get libSrcProtoWebDav => 'WebDAV (nubes incluidas)';

  @override
  String get libSrcProtoFeed => 'Suscripción M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'Nombre visible (opcional)';

  @override
  String get libSrcWebDavUrlLabel => 'URL WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'Usuario (opcional)';

  @override
  String get libSrcCloudHintTitle => '¿Usas almacenamiento en la nube?';

  @override
  String get libSrcCloudGuideBtn => 'Guía';

  @override
  String get libSrcCloudHintSub =>
      'Móntalo como WebDAV con OpenList / AList / CloudDrive2 y pega la dirección arriba (soporta 302).';

  @override
  String get libSrcOpenListName => 'Unidad OpenList';

  @override
  String get libSrcCloudDrive2Name => 'Unidad CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'Host / IP *';

  @override
  String get libSrcPortLabel => 'Puerto';

  @override
  String get libSrcExportPathRequiredLabel => 'Ruta de exportación *';

  @override
  String get libSrcNfsExportHelper =>
      'Activa «insecure» en NAS; rw para borrar/papelera';

  @override
  String get libSrcBrowseBtn => 'Explorar';

  @override
  String get libSrcSubdirOptionalLabel => 'Subcarpeta (opcional)';

  @override
  String get libSrcFeedUrlLabel => 'URL de suscripción';

  @override
  String get libSrcFeedFormatLabel => 'Formato';

  @override
  String get libSrcFeedFormatAuto => 'Automático (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'Lista M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON estándar / CMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (opcional)';

  @override
  String get libSrcAllLocalVideosChip => 'Todos los vídeos locales';

  @override
  String get libSrcLocalLibraryShort => 'Biblioteca local';

  @override
  String get libSrcDirPathLabel => 'Ruta';

  @override
  String get libSrcPickBtn => 'Elegir';

  @override
  String get libSrcSmbUserLabel => 'Usuario (vacío = anónimo)';

  @override
  String get libSrcShareRequiredLabel => 'Carpeta compartida *';

  @override
  String get libSrcShareHint => 'movies o pulsa Explorar';

  @override
  String get libSrcShareHelper => 'Pulsa «Explorar» para elegir varias (sin /)';

  @override
  String get libSrcMultiShareRootHelper =>
      'En modo múltiple se escanea la raíz de cada recurso';

  @override
  String get libSrcDomainOptionalLabel => 'Grupo / Dominio (opcional)';

  @override
  String get libSrcTestConnBtn => 'Probar';

  @override
  String get libSrcSaveAndScanBtn => 'Guardar y escanear';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Elegir carpetas ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '$selected / $total';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'Aceptar ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Biblioteca demo web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return '($count fuentes sin conexión)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return 'Análisis IA completado en $count vídeos';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Error IA: $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '$count vídeos guardados en caché';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Error de caché: $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '$count cachés eliminadas';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '$count vídeos restaurados';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return '$count vídeos restaurados de la papelera';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '$restored restaurados, $failed fallidos. Revisa la ruta original';
  }

  @override
  String get libRestoreCancelled => 'Restauración cancelada';

  @override
  String libRestoreFailed(String error) {
    return 'Error al restaurar: $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Confirmar eliminación permanente';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return '¿Eliminar permanentemente $count vídeos ($size)? No se puede deshacer.';
  }

  @override
  String get libPermDeleteBtn => 'Eliminar';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '$count vídeos eliminados';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return 'Movidos a papelera: $count vídeos';
  }

  @override
  String get libCleanupCancelled => 'Limpieza cancelada';

  @override
  String get libDeleteSourceTitle => 'Eliminar fuente';

  @override
  String libDeleteSourceBody(String name) {
    return '¿Quitar «$name»?\nSolo borra el índice en la app, nunca los archivos del dispositivo o NAS.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'Fuente «$name» eliminada';
  }

  @override
  String get libSourceEditConfig => 'Editar configuración';

  @override
  String get libSourceRescan => 'Reescanear';

  @override
  String get libSourceSpeedTest => 'Test de velocidad';

  @override
  String get libScanCancelledNote => '(detenido, se mantiene lo escaneado)';

  @override
  String get libScanLimitNote => '(límite alcanzado; usa una subcarpeta)';

  @override
  String libScanSkippedNote(String count) {
    return ', $count carpetas omitidas';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', $count registros limpios';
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
    return 'Escaneo listo: $count vídeos en «$name»$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Escaneo listo: $count en «$name», $removed limpiados';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Escaneo listo: $count vídeos en «$name»';
  }

  @override
  String libScanFailed(String error) {
    return 'Error al escanear: $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Permiso de acceso a archivos';

  @override
  String get libAllFilesAccessBody =>
      'Ocultar carpetas requiere permiso de «Acceso a todos los archivos» una sola vez.';

  @override
  String get libAllFilesAccessGrantBtn => 'Activar';

  @override
  String get libAllFilesAccessDeniedSnack =>
      'Permiso denegado; ocultación cancelada';

  @override
  String get libMigrateLegacyTitle => '¿Migrar vídeos privados antiguos?';

  @override
  String get libMigrateLegacyBody =>
      'Tras migrar podrás verlos desde la biblioteca protegidos por el bloqueo de la app.';

  @override
  String libMigrateLegacyDone(String count) {
    return '$count vídeos migrados';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Migración incompleta: $error';
  }

  @override
  String get libContinueBtn => 'Continuar';

  @override
  String get libLockHideShort => 'Ocultar';

  @override
  String get libIosMoveProDesc =>
      'Mueve vídeos de Fotos al área privada de la app.';

  @override
  String get libIosFilesAppName => 'app «Archivos»';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return '¿Restaurar $count vídeos a $dest?';
  }

  @override
  String libIosLockTitle(String count) {
    return '¿Ocultar $count vídeos?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Los vídeos volverán a verse en $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Los vídeos volverán a verse en $dest como elementos nuevos.';
  }

  @override
  String libIosLockBody(String size) {
    return 'Se importarán ~$size; tras verificar podrás confirmar borrar el original. Esto afecta a iCloud. Desinstalar AIxPlayer borra vídeos privados; haz copia de seguridad.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Restaurado en $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Movido a álbum privado (solo AIxPlayer)';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Operación incompleta; actualiza para comprobar: $error';
  }

  @override
  String get libIosLockFolderTitle => '¿Ocultar toda la carpeta?';

  @override
  String get libIosLockFolderBody =>
      'Todos los archivos saldrán de «Archivos» hacia AIxPlayer y se borrarán si desinstalas la app.';

  @override
  String get libToggleFolderVisFailed => 'No se pudo cambiar la visibilidad';

  @override
  String libFolderHiddenSnack(String name) {
    return '«$name» ocultada (solo AIxPlayer)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '«$name» visible de nuevo';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return '$count vídeos locales nuevos encontrados';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'Biblioteca local al día ($count vídeos)';
  }

  @override
  String get libNetRefreshFailed =>
      'Error al actualizar red; revisa la conexión';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count fuentes fallaron';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Red actualizada ($count vídeos$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Limpieza y detector de duplicados';

  @override
  String get libCleanupProDesc =>
      'Análisis de archivos grandes y duplicados exclusivo de Pro. El borrado normal y la papelera son gratis.';

  @override
  String libCleanupFailed(String error) {
    return 'Error al limpiar: $error';
  }

  @override
  String get libIosUnknownLocalSource =>
      'No se pudo identificar el origen del vídeo';

  @override
  String libIosDeletedCount(String count) {
    return '$count vídeos eliminados';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '$count eliminados, $failed conservados';
  }

  @override
  String get libLocalTrashEmpty => 'La papelera local está vacía';

  @override
  String get libEmptyLocalTrashTitle => '¿Vaciar papelera local?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Se borrarán todos los vídeos en la papelera local ($count, $size). Los archivos de la app no se pueden recuperar; cancelar en Fotos detendrá todo.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Se borrarán todos los vídeos en la papelera local ($count, $size). No se puede recuperar.';
  }

  @override
  String get libConfirmEmptyBtn => 'Vaciar';

  @override
  String get libEmptyTrashCancelled => 'Vaciado cancelado; vídeos conservados';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Error al vaciar: $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash vaciada ($count archivos)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Restaurado: $title';
  }

  @override
  String get libAiSearchProName => 'Búsqueda semántica IA';

  @override
  String get libAiSearchProDesc =>
      'La búsqueda semántica IA es exclusiva de Pro. Búsqueda por título y filtros son gratis.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Vista: $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Diseño de biblioteca';

  @override
  String get libSortNewestShort => 'Recientes';

  @override
  String get libSortOldestShort => 'Antiguos';

  @override
  String get libSortNameAscShort => 'Nombre A-Z';

  @override
  String get libSortNameDescShort => 'Nombre Z-A';

  @override
  String get libSortSizeDescShort => 'Más pesados';

  @override
  String get libSortSizeAscShort => 'Más ligeros';

  @override
  String get libSortDurationDescShort => 'Más largos';

  @override
  String get libSortDurationAscShort => 'Más cortos';

  @override
  String get libSortLastPlayed => 'Última vista';

  @override
  String get libSortPlayCountDescShort => 'Más vistos';

  @override
  String get libSortPlayCountAscShort => 'Menos vistos';

  @override
  String get libSortColdLargeShort => 'Grandes sin ver';

  @override
  String get libEmptyTrashIos => 'La papelera está vacía';

  @override
  String get libEmptyTrashSwipe => 'La papelera (.swipe_trash) está vacía';

  @override
  String get libEmptyUnwatched => 'No hay vídeos sin ver';

  @override
  String get libEmptyDisliked => 'No hay vídeos en «No me interesa»';

  @override
  String get libEmptyCached => 'No hay vídeos de red en caché';

  @override
  String libEmptySizeFilter(String range) {
    return 'Ningún vídeo coincide con el rango ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Ningún vídeo coincide con las etiquetas';

  @override
  String get libEmptyNetwork => 'Sin vídeos de red (SMB / NFS / WebDAV)';

  @override
  String get libEmptyLocal =>
      'Sin vídeos locales; escanea o añade una carpeta arriba';

  @override
  String get libTagFilterSheetTitle => 'Filtrar por categoría/etiqueta';

  @override
  String get libManageCatsBtn => 'Gestionar';

  @override
  String get libSearchCatOrTagHint => 'Buscar categoría o etiqueta…';

  @override
  String get libCatGroupSelected => 'Grupo selec.';

  @override
  String get libFilterWholeCat => 'Filtrar grupo';

  @override
  String get libCatTagFilterChip => 'Etiquetas';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Etiquetas ($count)';
  }

  @override
  String get libSortNewestOpt => 'Más recientes primero';

  @override
  String get libSortOldestOpt => 'Más antiguos primero';

  @override
  String get libSortSizeDescOpt => 'Mayor tamaño primero';

  @override
  String get libSortSizeAscOpt => 'Menor tamaño primero';

  @override
  String get libSortNameAscOpt => 'Nombre A-Z';

  @override
  String get libSortNameDescOpt => 'Nombre Z-A';

  @override
  String get libSortDurationDescOpt => 'Mayor duración';

  @override
  String get libSortDurationAscOpt => 'Menor duración';

  @override
  String get libSortPlayCountDescOpt => 'Más reproducidos';

  @override
  String get libSortPlayCountAscOpt => 'Menos reproducidos';

  @override
  String get libSortColdLargeOpt => 'Grandes sin ver primero';

  @override
  String get libCloseSortMenu => 'Cerrar menú';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count fuentes sin conexión)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nMostrando caché local; los vídeos guardados siguen disponibles.';
  }

  @override
  String get libCheckingSourcesBtn => 'Comprobando';

  @override
  String get libSortModeTooltip => 'Ordenar';

  @override
  String get libClearFiltersBtn => 'Limpiar filtros';

  @override
  String get libRestoreToPhotosBtn => 'Restaurar a Fotos';

  @override
  String get libRestoreBtn => 'Restaurar';

  @override
  String get libBatchClearCacheBtn => 'Borrar caché';

  @override
  String get libBatchCacheSelectedBtn => 'Cachear';

  @override
  String get libBatchAiEnrichBtn => 'IA';

  @override
  String get libIosMovingBanner =>
      'Migrando y verificando vídeos; mantén la app abierta';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (toca: cambiar · largo: elegir)';
  }

  @override
  String get libSearchVideosHint => 'Buscar vídeos…';

  @override
  String get libClearSearchTooltip => 'Limpiar búsqueda';

  @override
  String get libMoreActionsTooltip => 'Más opciones';

  @override
  String libScanAllLocalDone(String count) {
    return 'Escaneo local listo: $count vídeos';
  }

  @override
  String get libMigrateLegacyMenu => 'Migrar vídeos privados antiguos';

  @override
  String get libScanAllLocalMenu => 'Escanear todo el dispositivo';

  @override
  String get libCacheTasksMenu => 'Descargas y caché';

  @override
  String get libManageSourceTooltip => 'Gestionar fuentes';

  @override
  String get libFilterUnwatched => 'No vistos';

  @override
  String get libFilterCached => 'En caché';

  @override
  String get libEmptyLocalTrashTooltip => 'Vaciar papelera local';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'Escaneando WebDAV: $dirs carpetas · $videos vídeos · $concurrency hilos';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return 'Escaneando $protocol: $dirs carpetas · $videos vídeos$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · $count omitidas';
  }

  @override
  String get libStopBtn => 'Detener';

  @override
  String get libAddNetworkSourceBtn => 'Añadir fuente';

  @override
  String get libCurrentFolderEmpty => 'Esta carpeta está vacía';

  @override
  String get libBackToRootBtn => 'Volver a la raíz';

  @override
  String get libFolderLockProName => 'Ocultar carpeta';

  @override
  String get libFolderLockProDesc =>
      'Los vídeos ocultos solo se ven en AIxPlayer y no en la galería. Activa Pro para desbloquear.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Test velocidad · $name';
  }

  @override
  String get libSpeedTestRunning => 'Midiendo latencia y velocidad de lectura…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Latencia: $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Velocidad: $mbps MB/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Muestra: $mb MB / $sec s';
  }

  @override
  String get libSpeedTestNoVideos => 'Sin vídeos para medir velocidad';

  @override
  String get libSpeedTestNoSample => 'No se obtuvieron datos válidos';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Calidad: $quality';
  }

  @override
  String get libSpeedTestFailed => 'Test fallido';

  @override
  String get libSpeedTestRetestBtn => 'Repetir';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count vistas';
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
