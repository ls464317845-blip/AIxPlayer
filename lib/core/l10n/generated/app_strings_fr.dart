// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppStringsFr extends AppStrings {
  AppStringsFr([String locale = 'fr']) : super(locale);

  @override
  String get tabFeed => 'Flux';

  @override
  String get tabLibrary => 'Biblio';

  @override
  String get tabLocalLibrary => 'Local';

  @override
  String get tabNetworkLibrary => 'Réseau';

  @override
  String get tabBrowser => 'Navig.';

  @override
  String get tabSettings => 'Réglages';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get sectionAppearanceLanguage => 'Apparence et langue';

  @override
  String get themeTitle => 'Thème';

  @override
  String get languageTitle => 'Langue de l\'app';

  @override
  String get followSystem => 'Suivre le système (priorité)';

  @override
  String get followSystemShort => 'Système';

  @override
  String get followSystemSubtitle =>
      'S\'adapte à la langue de l\'appareil (top 20 mondial optimisé)';

  @override
  String get searchLanguageHint => 'Rechercher un pays ou une langue…';

  @override
  String get languagePickerTitle => 'Choisir la langue (top 20 optimisé)';

  @override
  String get themeIosDark => 'iOS sombre';

  @override
  String get themeIosLight => 'iOS clair';

  @override
  String get themeObsidian => 'Cinéma or noir';

  @override
  String get themeAurora => 'Aurore cyan';

  @override
  String get themeSakura => 'Sakura poudré';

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
  String get sectionPlaybackStorage => 'Suppression et cache';

  @override
  String get deleteMoveToTrashTitle =>
      'Déplacer vers .swipe_trash (recommandé)';

  @override
  String get deleteMoveToTrashSubtitle =>
      'Restaurable ou vidable depuis la corbeille';

  @override
  String get deletePermanentTitle =>
      'Supprimer définitivement (après confirmation)';

  @override
  String get deletePermanentSubtitle =>
      'Supprime le fichier sur l\'appareil ou le NAS (irréversible)';

  @override
  String get thumbnailCacheTitle => 'Cache des miniatures';

  @override
  String thumbnailCacheSubtitle(String cap, String size) {
    return 'Isolé .nomedia · Limite $cap · Utilisé $size Mo';
  }

  @override
  String get clearCacheButton => 'Vider';

  @override
  String get cacheClearedSnack => 'Cache des miniatures vidé';

  @override
  String get sectionPrivacy => 'Confidentialité et sécurité';

  @override
  String get privacyCurtainTitle => 'Flouter et pauser en arrière-plan';

  @override
  String get privacyCurtainSubtitle =>
      'Floute l\'écran instantanément en quittant l\'app';

  @override
  String get secureScreenTitle => 'Bloquer captures et aperçu récent';

  @override
  String get secureScreenSubtitle =>
      'Masque l\'écran dans le sélecteur d\'apps Android';

  @override
  String get appLockTitle => 'Verrouillage par code PIN';

  @override
  String get appLockSubtitle =>
      'Demande le déverrouillage au lancement ou retour';

  @override
  String get biometricTitle => 'Autoriser empreinte / Face ID';

  @override
  String get sectionAiEngine => 'IA et modèles de vision';

  @override
  String get aiSubtitle =>
      'Compatible avec les modèles vision multimodaux (local ou API en ligne) pour générer résumés, tags et recherche sémantique.';

  @override
  String get saveAndTestConnection => 'Enregistrer et tester';

  @override
  String get testingConnection => 'Test en cours…';

  @override
  String get favorite => 'Favori';

  @override
  String get favorited => 'En favori';

  @override
  String get notInterested => 'Pas intéressé';

  @override
  String get undoNotInterested => 'Annuler « Pas intéressé »';

  @override
  String get markedNotInterestedSnack => 'Marqué comme « Pas intéressé »';

  @override
  String get undoAction => 'Annuler';

  @override
  String get manageTags => 'Gérer les tags';

  @override
  String get tagInputHint => 'Saisir des tags (séparés par des virgules)…';

  @override
  String get addTagButton => 'Ajouter';

  @override
  String get saveButton => 'Enregistrer';

  @override
  String get existingTagsTitle => 'Tags existants';

  @override
  String get enterFullscreen => 'Plein écran';

  @override
  String get exitFullscreen => 'Quitter plein écran';

  @override
  String get exitClearScreen => 'Quitter mode épuré';

  @override
  String get audioOnlyHeader => 'Mode audio · Lecture en arrière-plan';

  @override
  String get switchToVideo => 'Afficher la vidéo';

  @override
  String get emptyFeedTitle => 'Aucune vidéo à lire';

  @override
  String get emptyFeedSubtitle =>
      'Ajoutez un dossier local ou un partage NAS (SMB) dans « Biblio » pour commencer.';

  @override
  String get scanLocalNow => 'Charger les vidéos locales';

  @override
  String get goToLibrary => 'Ouvrir la biblio';

  @override
  String get viewsUnit => 'vues';

  @override
  String get libraryTitle => 'Bibliothèque';

  @override
  String get localLibraryTitle => 'Local';

  @override
  String get networkLibraryTitle => 'Réseau';

  @override
  String get allSources => 'Toutes les sources';

  @override
  String get filterAll => 'Tout';

  @override
  String get filterFavorites => 'Favoris';

  @override
  String get filterDisliked => 'Ignorés';

  @override
  String get filterTrash => 'Corbeille';

  @override
  String get searchLibraryHint => 'Rechercher titre ou tag…';

  @override
  String get tagMatchAny => 'Au moins un';

  @override
  String get tagMatchAll => 'Tous';

  @override
  String get clearTagFilter => 'Effacer le filtre';

  @override
  String get batchSelect => 'Sélection';

  @override
  String get exitBatchSelect => 'Quitter sélection';

  @override
  String get selectAll => 'Tout sélect.';

  @override
  String get deselectAll => 'Tout désélect.';

  @override
  String get restoreInterested => 'Restaurer';

  @override
  String get deleteSelected => 'Supprimer';

  @override
  String get autoPlayNext => 'Lecture auto';

  @override
  String get autoPlayNextHint => 'Passe automatiquement à la vidéo suivante';

  @override
  String get cleanupToTrash => 'Déplacer vers la corbeille';

  @override
  String get tagFilterLabel => 'Tags';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonConfirm => 'Confirmer';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonCopy => 'Copier';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonEdit => 'Modifier';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonDone => 'Terminé';

  @override
  String get commonReset => 'Réinitialiser';

  @override
  String get commonClear => 'Vider';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonGotIt => 'Compris';

  @override
  String get commonUnknown => 'Inconnu';

  @override
  String get commonEnabled => 'Activé';

  @override
  String get commonDisabled => 'Désactivé';

  @override
  String get commonLoading => 'Chargement…';

  @override
  String get commonRefresh => 'Actualiser';

  @override
  String get commonSearch => 'Rechercher';

  @override
  String get commonMore => 'Plus';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Oui';

  @override
  String get commonNo => 'Non';

  @override
  String get commonNever => 'Jamais';

  @override
  String commonSeconds(String count) {
    return '$count s';
  }

  @override
  String get proBadge => 'PRO';

  @override
  String get proTitle => 'AIxPlayer Pro';

  @override
  String get proLifetimeMember => 'Membre à vie AIxPlayer Pro';

  @override
  String get proHeroSubtitle =>
      'Achat unique · Hors ligne multi-appareils · Mises à jour incluses';

  @override
  String proActivatedStatus(String tier, String id) {
    return 'Activé : $tier (n° $id)';
  }

  @override
  String get proPromoBanner =>
      'Offre promo : ¥4.9 (au lieu de ¥24.9), valable 3 mois, licence à vie.';

  @override
  String get proBenefitsTitle => 'Avantages Pro';

  @override
  String get proBenefitVaultTitle => 'Dossiers privés masqués';

  @override
  String get proBenefitVaultSub =>
      'Écrit .nomedia : visible uniquement dans AIxPlayer, masqué de la galerie';

  @override
  String get proBenefitAiTitle => 'Suite IA de tri et recherche';

  @override
  String get proBenefitAiSub =>
      'Tags auto par vision, recherche sémantique, recommandations et modèles IA';

  @override
  String get proBenefitThemesTitle => '10 thèmes et icônes perso';

  @override
  String get proBenefitThemesSub =>
      'Débloque Catppuccin, Tokyo Night, Nord, Rosé Pine et icône de favori perso';

  @override
  String get proBenefitDownloadsTitle => 'Téléchargements illimités';

  @override
  String get proBenefitDownloadsSub =>
      'Supprime la limite de 3/jour : multi-thread et reprise de téléchargement';

  @override
  String get proBenefitStatsTitle => 'Rapports et nettoyage disque';

  @override
  String get proBenefitStatsSub =>
      'Détection de doublons, gros fichiers oubliés et stats jour/sem./mois/an';

  @override
  String get proBenefitPriorityTitle => 'Support prioritaire et bêtas';

  @override
  String get proBenefitPrioritySub =>
      'Demandes prioritaires et accès anticipé aux nouvelles fonctionnalités';

  @override
  String get proPromoSectionTitle => 'Offre à vie de lancement';

  @override
  String get proPromoSectionSub =>
      'Offre limitée à 3 mois. Les acheteurs gardent l\'accès à vie sans supplément.';

  @override
  String get proPromoTag => 'Promo';

  @override
  String get proPromoPermanentNote =>
      'Achat unique · Prix normal ¥24.9 après 3 mois';

  @override
  String get proPromoOriginalPrice => 'Normal ¥24.9';

  @override
  String get proHowToBuyTitle => 'Comment obtenir une clé';

  @override
  String get proHowToBuyStepsZh =>
      '1. Copiez le numéro du groupe QQ officiel et rejoignez-le\n2. Demandez votre clé personnelle (AIX-...) à l\'admin\n3. Collez-la dans l\'app pour activer Pro hors ligne';

  @override
  String proOfficialQqGroup(String group) {
    return 'Groupe QQ officiel : $group';
  }

  @override
  String proCopiedQqGroup(String group) {
    return 'Groupe QQ copié : $group';
  }

  @override
  String proCopiedQqGroupGuide(String group) {
    return 'Groupe QQ $group copié. Recherchez-le dans QQ pour contacter l\'admin.';
  }

  @override
  String get proCopyQqBuyBtn => 'Copier le groupe QQ pour acheter';

  @override
  String get proHowToBuyStepsIntl =>
      '1. Copiez ou ouvrez le dépôt GitHub officiel ci-dessous\n2. Ouvrez une Issue pour demander une clé de licence Pro (AIX-...)\n3. Collez votre clé dans l\'app pour activer toutes les fonctions Pro hors ligne';

  @override
  String proOfficialGithubLabel(String url) {
    return 'GitHub : $url';
  }

  @override
  String proCopiedGithubGuide(String url) {
    return 'Lien GitHub copié : $url';
  }

  @override
  String get proCopyGithubBtn =>
      'Copier le lien GitHub pour contacter l\'auteur';

  @override
  String get proEnterExistingKeyBtn => 'J\'ai déjà une clé, activer';

  @override
  String proFeatureDialogTitle(String feature) {
    return '$feature (Pro)';
  }

  @override
  String proFeatureDialogDefaultDesc(String feature) {
    return '« $feature » est réservé à Pro. Lecture, tags manuels, .nfo local, thèmes de base et 3 téléchargements/jour restent gratuits.';
  }

  @override
  String get proFeatureDialogPromo =>
      'Offre à vie limitée :\n· Promo ¥4.9 (normal ¥24.9)\n· Fin de l\'offre dans 3 mois';

  @override
  String proFeatureDialogContactZh(String group) {
    return 'Pour obtenir une clé :\nGroupe QQ : $group';
  }

  @override
  String proFeatureDialogContactIntl(String url) {
    return 'Contactez l\'auteur sur GitHub pour obtenir une clé :\n$url';
  }

  @override
  String get proEnterCodeBtn => 'Saisir la clé';

  @override
  String get proBuyCodeBtn => 'Acheter une clé';

  @override
  String get proActivateDialogTitle => 'Activer AIxPlayer Pro';

  @override
  String get proActivateDesc =>
      'Collez votre clé hors ligne commençant par AIX- pour débloquer toutes les fonctions Pro sans réseau.';

  @override
  String get proActivateEmptyErr => 'Saisissez une clé (commençant par AIX-)';

  @override
  String get proActivateInvalidErr =>
      'Clé invalide, expirée ou mal formatée. Vérifiez et réessayez.';

  @override
  String proActivatedSnack(String tier, String id) {
    return '$tier activé (n° $id)';
  }

  @override
  String proActivatePromoHintZh(String group) {
    return 'Pas encore de clé ? Offre promo ¥4.9 (normal ¥24.9, valable 3 mois). Rejoignez le groupe QQ $group.';
  }

  @override
  String proActivatePromoHintIntl(String url) {
    return 'Pas encore de clé ? Contactez l\'auteur via GitHub ($url) pour demander une licence Pro à vie.';
  }

  @override
  String get proActivateBuyRowBtn => 'Acheter · Voir avantages Pro et tarifs';

  @override
  String get proClearLicenseBtn => 'Supprimer licence';

  @override
  String get proActivateNowBtn => 'Activer';

  @override
  String get proTierFounder50 => 'Membre fondateur';

  @override
  String get proTierEarly100 => 'Early Bird fondateur';

  @override
  String get proTierEarly300 => 'Membre Early Bird à vie';

  @override
  String get proTierEarly500 => 'Membre pionnier à vie';

  @override
  String get proTierDefault => 'Membre Pro à vie';

  @override
  String get speedQualityLatencyOnly => 'Latence uniquement';

  @override
  String get speedQualityUltra => 'Ultra-rapide (4K natif fluide)';

  @override
  String get speedQualitySmooth => 'Fluide (1080p / 4K facile)';

  @override
  String get speedQualityGood => 'Bon (1080p fluide)';

  @override
  String get speedQualitySlow => 'Lent (débits élevés saccadés)';

  @override
  String get cacheStrategyInstant => 'Immédiat';

  @override
  String get cacheStrategyBalanced => 'Équilibré';

  @override
  String get cacheStrategyDeepWatch => 'Après visionnage (défaut)';

  @override
  String get cacheStrategyDisabled => 'Streaming seul';

  @override
  String get cacheStrategyInstantDesc =>
      'Met tout en cache dès la lecture (idéal en Wi-Fi rapide)';

  @override
  String get cacheStrategyBalancedDesc =>
      'Cache après ≥ 5 s ou ≥ 30 % pour éviter le gaspillage';

  @override
  String get cacheStrategyDeepWatchDesc =>
      'Cache après ≥ 15 s ou ≥ 60 % pour économiser l\'espace';

  @override
  String get cacheStrategyDisabledDesc =>
      'Lecture en continu uniquement, sans cache local';

  @override
  String get cacheRetention1Day => '1 jour';

  @override
  String get cacheRetention3Days => '3 jours';

  @override
  String get cacheRetention7Days => '7 jours (défaut)';

  @override
  String get cacheRetention30Days => '30 jours';

  @override
  String get cacheRetentionForever => 'Illimité';

  @override
  String get cacheMaxSize2GbDefault => '2 Go (défaut)';

  @override
  String get cacheTriggerAuto => 'Cache auto';

  @override
  String get cacheTriggerManual => 'Cache manuel';

  @override
  String get cachePausedDownload => 'Téléchargement en pause';

  @override
  String get cacheCanceledDownload => 'Téléchargement annulé';

  @override
  String get aiModeStrict => 'Strict (existants)';

  @override
  String get aiModePreferExisting => 'Existants + ajout léger';

  @override
  String get aiModeFree => 'Libre';

  @override
  String get aiModeStrictDesc =>
      'Utilise uniquement les tags cochés ; ne crée jamais de nouveau tag.';

  @override
  String get aiModePreferExistingDesc =>
      'Privilégie les tags existants et ajoute 1 à 2 tags si nécessaire.';

  @override
  String get aiModeFreeDesc =>
      'Laisse l\'IA créer librement les tags selon l\'image et le titre.';

  @override
  String get portraitAutoClear1s => '1 s';

  @override
  String get portraitAutoClear3s => '3 s (défaut)';

  @override
  String get portraitAutoClear5s => '5 s';

  @override
  String get portraitAutoClear10s => '10 s';

  @override
  String get portraitAutoClearNever => 'Jamais';

  @override
  String get favIconHeart => 'Cœur doux';

  @override
  String get favIconStar => 'Étoile ronde';

  @override
  String get favIconBookmark => 'Signet';

  @override
  String get favIconDiamond => 'Diamant';

  @override
  String get favIconSparkle => 'Étincelle';

  @override
  String get favIconCustom => 'Icône perso';

  @override
  String get favIconHidden => 'Masquer';

  @override
  String get edgeSpeedTiered => 'Barre à paliers (reco.)';

  @override
  String get edgeSpeedCapsule => 'Capsule épaisse';

  @override
  String get edgeSpeedTieredDesc =>
      'Affiche 2x / 1.5x / 1.25x / 1x / 0.75x pour un contrôle intuitif';

  @override
  String get edgeSpeedCapsuleDesc =>
      'Capsule translucide discrète, disparaît 1 s après réglage';

  @override
  String get edgeActionVariableSpeed => 'Barre multi-vitesses';

  @override
  String get edgeActionFixed2xLock => '2x fixe (glisser verrouiller)';

  @override
  String get edgeActionMenu => 'Menu de lecture';

  @override
  String get edgeActionDeleteSlide => 'Supprimer (glisser valider)';

  @override
  String get edgeActionFixed2xLockShort => '2x fixe';

  @override
  String get edgeActionMenuShort => 'Menu lecture';

  @override
  String get edgeActionDeleteSlideShort => 'Suppr. glissée';

  @override
  String get edgeActionVariableSpeedDesc =>
      'Appui long : 5 vitesses, glissez pour choisir, relâchez pour appliquer';

  @override
  String get edgeActionFixed2xLockDesc =>
      'Appui long : 2x temporaire, glissez vers le cadenas pour verrouiller';

  @override
  String get edgeActionMenuDesc =>
      'Ouvre le menu de lecture sur n\'importe quel bord';

  @override
  String get edgeActionDeleteSlideDesc =>
      'Affiche une bulle de suppression ; glissez dedans et relâchez pour supprimer';

  @override
  String get videoFitContain => 'Ajuster';

  @override
  String get videoFitCover => 'Remplir';

  @override
  String get videoFitFill => 'Étirer';

  @override
  String get libBrowseFolder => 'Dossiers';

  @override
  String get libBrowseGrid2 => 'Grille 2 col.';

  @override
  String get libBrowseGrid3 => 'Grille 3 col.';

  @override
  String get libBrowseList => 'Liste détaillée';

  @override
  String get feedSourceAll => 'Toutes les vidéos';

  @override
  String get feedSourceLocalOnly => 'Local seul';

  @override
  String get feedSourceNetworkOnly => 'Réseau seul';

  @override
  String get feedSourceCustom => 'Personnalisé';

  @override
  String get feedSourceAllDesc => 'Mélange toutes les vidéos locales et réseau';

  @override
  String get feedSourceLocalOnlyDesc => 'Affiche uniquement les vidéos locales';

  @override
  String get feedSourceNetworkOnlyDesc =>
      'Affiche uniquement SMB / WebDAV / flux abonnés';

  @override
  String get feedSourceCustomDesc => 'Affiche uniquement les sources cochées';

  @override
  String get netThumbAlways => 'Toujours auto';

  @override
  String get netThumbCachedOnly => 'À la demande (reco.)';

  @override
  String get netThumbDisabled => 'Désactivé';

  @override
  String get netThumbAlwaysDesc =>
      'Extrait auto les miniatures visibles en parcourant le réseau';

  @override
  String get netThumbCachedOnlyDesc =>
      'Enregistre la miniature une fois en cache ou après 3 s de lecture';

  @override
  String get netThumbDisabledDesc =>
      'N\'extrait pas les miniatures réseau (affiche un espace réservé)';

  @override
  String get thumbCacheCap1GbDefault => '1 Go (défaut)';

  @override
  String get iosDestAsk => 'Demander à chaque fois';

  @override
  String get iosDestAskDesc =>
      'Choisir l\'emplacement avant chaque téléchargement';

  @override
  String get iosDestPhotos => 'Photos';

  @override
  String get iosDestPhotosDesc =>
      'Visible directement dans l\'app Photos de l\'iPhone';

  @override
  String get iosDestFiles => 'Fichiers · AIxPlayer';

  @override
  String get iosDestFilesDesc =>
      'Enregistré dans le dossier de l\'app, hors Photos';

  @override
  String get iosDestPrivate => 'AIxPlayer uniquement';

  @override
  String get iosDestPrivateDesc =>
      'Dossier privé de l\'app (supprimé à la désinstallation)';

  @override
  String get iosDestDialogTitle => 'Emplacement d\'enregistrement';

  @override
  String get iosDestRemember => 'Mémoriser mon choix';

  @override
  String get dupReasonFingerprint => 'Taille et empreinte début/fin identiques';

  @override
  String get dupReasonNameSize => 'Nom et taille de fichier identiques';

  @override
  String get dupReasonSimilarTitle =>
      'Titre normalisé identique (qualité ou copie différente)';

  @override
  String get updateErrRateLimited =>
      'Trop de requêtes GitHub, réessayez plus tard';

  @override
  String updateErrHttp(String code) {
    return 'Échec de la vérification (HTTP $code)';
  }

  @override
  String get updateErrNoVersion => 'Numéro de version distant introuvable';

  @override
  String get updateErrTimeout =>
      'Délai dépassé : GitHub est peut-être inaccessible';

  @override
  String get updateErrParse => 'Impossible d\'analyser les infos de version';

  @override
  String get updateErrNetwork =>
      'Erreur réseau : GitHub est peut-être inaccessible';

  @override
  String get updateUnknownVersion => 'Version inconnue';

  @override
  String get updateDlUnsupported =>
      'Installation APK intégrée non prise en charge sur cette plateforme';

  @override
  String get updateDlUnsupportedWeb =>
      'Installation APK non prise en charge sur le Web';

  @override
  String updateDlFailedHttp(String code) {
    return 'Échec du téléchargement (HTTP $code)';
  }

  @override
  String get updateDlEmptyFile => 'Le fichier téléchargé est vide';

  @override
  String get updateDlCanceled => 'Téléchargement annulé';

  @override
  String get privacyBiometricReason =>
      'Authentifiez-vous pour déverrouiller AIxPlayer';

  @override
  String get privacyLockTitle => 'AIxPlayer est verrouillé';

  @override
  String get privacyLockSubtitle => 'Saisissez le PIN ou utilisez la biométrie';

  @override
  String get privacyPinHint => 'Code PIN';

  @override
  String get privacyPinWrong => 'Code PIN incorrect, réessayez';

  @override
  String get privacyUnlockBtn => 'Déverrouiller';

  @override
  String get privacyBiometricBtn => 'Biométrie';

  @override
  String get privacyVaultUnavailableWeb =>
      'Le masquage de dossiers n\'est pas disponible sur le Web';

  @override
  String get defaultLocalSourceName => 'Biblio locale (défaut)';

  @override
  String get defaultBrowserDownloadTag => 'Téléch. navigateur';

  @override
  String get folderHideInvalidPath => 'Chemin de dossier invalide';

  @override
  String get folderHideWebUnsupported =>
      'Visibilité galerie non prise en charge sur le Web';

  @override
  String get folderHideSimulated =>
      'Marqué comme masqué (simulation hors mobile)';

  @override
  String get folderUnhideDone => 'Dossier rendu visible';

  @override
  String get folderHideCleared => 'État de masquage effacé';

  @override
  String get folderHideNoNativeResult => 'Aucune réponse du canal natif';

  @override
  String get folderHideIosHint =>
      'iOS ne gère pas .nomedia : activez le verrouillage Face ID dans Réglages';

  @override
  String get folderHideRecorded => 'Dossier masqué enregistré';

  @override
  String get folderUnhideRecorded => 'Masquage du dossier retiré';

  @override
  String get folderHideFailed =>
      'Impossible de modifier la visibilité du dossier';

  @override
  String llmTestConnected(String code) {
    return 'Connecté (HTTP $code)';
  }

  @override
  String llmTestBadStatus(String code) {
    return 'Code HTTP inattendu : $code';
  }

  @override
  String llmTestFailed(String error) {
    return 'Échec de connexion : $error';
  }

  @override
  String get errNetworkOpenStream => 'Impossible d\'ouvrir le flux réseau';

  @override
  String get errNetworkEmptyStream => 'Flux vidéo vide';

  @override
  String errSmbConnectFailed(String detail) {
    return 'Échec SMB : $detail';
  }

  @override
  String get errSmbAuthFailed =>
      'Échec d\'auth SMB : vérifiez identifiant et mot de passe';

  @override
  String get errSmbShareNotFound => 'Partage SMB introuvable';

  @override
  String errWebdavConnectFailed(String detail) {
    return 'Échec WebDAV : $detail';
  }

  @override
  String get errWebdavAuthFailed =>
      'Échec d\'auth WebDAV : vérifiez identifiants ou jeton';

  @override
  String get errWebdavNotFound => 'Chemin WebDAV introuvable (HTTP 404)';

  @override
  String errNfsConnectFailed(String detail) {
    return 'Échec NFS : $detail';
  }

  @override
  String get errNfsMountFailed =>
      'Échec montage NFS : vérifiez export et droits';

  @override
  String get errSourceTimeout =>
      'Délai dépassé : vérifiez le réseau ou l\'adresse';

  @override
  String errGenericFailed(String detail) {
    return 'Échec : $detail';
  }

  @override
  String get brwSiteBingSearch => 'Bing';

  @override
  String get brwSiteBilibili => 'Bilibili';

  @override
  String get brwBookmarkRemoved => 'Favori retiré';

  @override
  String get brwBookmarkAdded => 'Ajouté aux favoris';

  @override
  String brwBookmarkAddedToFolder(String folder) {
    return 'Ajouté au dossier « $folder »';
  }

  @override
  String get brwSniffedTag => 'Détecté';

  @override
  String get brwSniffedSourceName => 'Vidéos détectées';

  @override
  String get brwSavedToNetworkLib => 'Enregistré dans « Biblio → Réseau »';

  @override
  String get brwDailyLimitTitle => 'Limite quotidienne atteinte';

  @override
  String brwDailyLimitBody(String limit, String usedToday) {
    return 'Version gratuite : $limit téléchargements/jour ($usedToday/$limit utilisés). Réinitialisation à minuit. Lecture et ajout en réseau restent illimités. Passez Pro pour télécharger sans limite.';
  }

  @override
  String get brwViewProBenefits => 'Voir Pro';

  @override
  String brwDownloadStartedTo(String target) {
    return 'Téléchargement vers $target…';
  }

  @override
  String get brwViewProgress => 'Voir progrès';

  @override
  String brwDownloadedTo(String target) {
    return 'Enregistré dans $target';
  }

  @override
  String get brwPlayNow => 'Lire';

  @override
  String brwDownloadInterrupted(String error) {
    return 'Interrompu (reprise dispo dans Tâches) : $error';
  }

  @override
  String get brwExportBookmarksDialogTitle => 'Exporter les favoris Chrome';

  @override
  String get brwBookmarksExported =>
      'Favoris exportés (compatibles Chrome/Edge)';

  @override
  String get brwBookmarksCopiedHtml =>
      'HTML des favoris copié dans le presse-papiers';

  @override
  String get brwImportBookmarksDialogTitle =>
      'Importer des favoris Chrome / Edge (HTML)';

  @override
  String get brwImportNoValidBookmarks =>
      'Aucun favori valide trouvé dans ce fichier';

  @override
  String brwBookmarksImportedCount(String count) {
    return '$count nouveaux favoris importés';
  }

  @override
  String brwBookmarksSheetTitle(String count) {
    return 'Favoris ($count)';
  }

  @override
  String get brwImportBtn => 'Importer';

  @override
  String get brwExportChromeBtn => 'Export Chrome';

  @override
  String brwAllCount(String count) {
    return 'Tous ($count)';
  }

  @override
  String get brwUngrouped => 'Sans dossier';

  @override
  String get brwBookmarksEmpty =>
      'Aucun favori. Touchez l\'étoile de la barre d\'adresse pour en ajouter.';

  @override
  String get brwBookmarkFolderEmpty => 'Aucun favori dans ce dossier';

  @override
  String get brwMoveFolderTooltip => 'Déplacer';

  @override
  String brwHistorySheetTitle(String count) {
    return 'Historique ($count)';
  }

  @override
  String get brwClearAll => 'Tout effacer';

  @override
  String get brwHistoryEmpty => 'Aucun historique';

  @override
  String brwErudaExecFailed(String error) {
    return '[AIxPlayer] Échec Eruda : $error';
  }

  @override
  String get brwOpenPageFirstForScript =>
      'Ouvrez d\'abord une page Web avant de lancer un script';

  @override
  String brwScriptRanOnPage(String name) {
    return '« $name » exécuté sur la page';
  }

  @override
  String get brwHome => 'Accueil';

  @override
  String get brwHomeSearchHint => 'Rechercher ou saisir une URL';

  @override
  String get brwGoTooltip => 'Aller';

  @override
  String get brwFrequentSites => 'Sites fréquents';

  @override
  String get brwMyBookmarks => 'Mes favoris';

  @override
  String get brwManageExport => 'Gérer / Exporter';

  @override
  String get brwNavBack => 'Précédent';

  @override
  String get brwNavForward => 'Suivant';

  @override
  String get brwStopLoading => 'Arrêter';

  @override
  String get brwMenuTooltip => 'Menu';

  @override
  String get brwMenuBookmarks => 'Favoris';

  @override
  String get brwMenuHistory => 'Historique';

  @override
  String get brwMenuDownloads => 'Téléch.';

  @override
  String get brwMenuUserscripts => 'Scripts Via';

  @override
  String get brwAdblockOn => 'Anti-pub : ON';

  @override
  String get brwAdblockOff => 'Anti-pub : OFF';

  @override
  String get brwAddBookmark => 'Ajouter favori';

  @override
  String get brwReloadPage => 'Actualiser';

  @override
  String get brwBackToHome => 'Accueil';

  @override
  String get brwAddressBarHint => 'URL ou recherche';

  @override
  String get brwUnbookmarkTooltip => 'Retirer favori';

  @override
  String get brwBookmarkTooltip => 'Ajouter favori';

  @override
  String brwDownloadingBannerPct(String count, String title, String pct) {
    return 'Téléch. ($count) : $title · $pct%';
  }

  @override
  String brwDownloadingBannerSize(String count, String title, String size) {
    return 'Téléch. ($count) : $title · $size';
  }

  @override
  String get brwView => 'Voir';

  @override
  String brwPageLoadFailed(String desc, String type) {
    return 'Échec de chargement : $desc ($type)';
  }

  @override
  String get brwReturnHome => 'Retour accueil';

  @override
  String brwFoundVideosCount(String count) {
    return '$count vidéo(s) trouvée(s)';
  }

  @override
  String brwSniffedVideosCount(String count) {
    return '$count vidéo(s) détectée(s)';
  }

  @override
  String get brwProbingDurationSize => 'Analyse durée et taille…';

  @override
  String get brwNoSniffedVideos => 'Aucune vidéo téléchargeable détectée';

  @override
  String get brwRenameFileTooltip => 'Renommer';

  @override
  String get brwProbing => 'Analyse…';

  @override
  String brwVariantHighest(String label) {
    return '$label (max)';
  }

  @override
  String get brwPlay => 'Lire';

  @override
  String get brwDownload => 'Télécharger';

  @override
  String get brwCustomFileNameTitle => 'Nom de fichier perso';

  @override
  String get brwDownloadFileNameLabel => 'Nom (sans extension)';

  @override
  String get brwSelectedFileEmpty => 'Le fichier sélectionné est vide';

  @override
  String brwScriptImported(String name) {
    return 'Script importé : $name';
  }

  @override
  String brwImportFailed(String error) {
    return 'Échec import : $error';
  }

  @override
  String brwUserscriptSheetTitle(String count) {
    return 'Scripts Via / Utilisateur ($count)';
  }

  @override
  String get brwErudaTitle => 'Débogueur page (Eruda)';

  @override
  String get brwErudaSubtitle =>
      'Chargé via CDN (0 Mo ajouté), bouton flottant de débogage';

  @override
  String get brwRun => 'Lancer';

  @override
  String get brwPasteUserscriptLabel =>
      'Coller un script JS (supporte // ==UserScript==)';

  @override
  String get brwImportFile => 'Importer';

  @override
  String get brwAddScript => 'Ajouter script';

  @override
  String brwConsoleLogsTitle(String count) {
    return 'Journaux console ($count)';
  }

  @override
  String get brwConsoleLogsEmpty =>
      'Aucun journal (sorties console et erreurs JS apparaissent ici)';

  @override
  String get brwEditScriptTitle => 'Modifier le script';

  @override
  String get brwScriptNameLabel => 'Nom du script';

  @override
  String get brwScriptMatchesLabel => 'Règles URL (virgules, ex. *://*/*)';

  @override
  String get brwScriptCodeLabel => 'Code JS';

  @override
  String get brwNameLabel => 'Nom';

  @override
  String get brwFolderInputLabel =>
      'Dossier (vide = sans dossier, ou nouveau nom)';

  @override
  String get brwMoveBookmarkFolderTitle => 'Déplacer le favori';

  @override
  String get brwFolderNameInputLabel => 'Nom du dossier (vide = sans dossier)';

  @override
  String get brwOpenWindowTitle => 'Ouvrir fenêtre';

  @override
  String get brwCloseWindowTooltip => 'Fermer fenêtre';

  @override
  String get feedModeSequential => 'Séquentiel';

  @override
  String get feedModeListLoop => 'Boucle liste';

  @override
  String get feedModeSingleLoop => 'Boucle vidéo';

  @override
  String get feedModeShuffleNoRepeat => 'Aléatoire sans répét.';

  @override
  String get feedModeSmartRecommend => 'Reco. IA';

  @override
  String get feedModeUnwatchedRecommend => 'Non vues';

  @override
  String get feedDefaultLocalSourceName => 'Biblio locale (défaut)';

  @override
  String get feedAiNotConfiguredTitle => 'IA non configurée';

  @override
  String get feedAiNotConfiguredContent =>
      'Veuillez d\'abord configurer l\'IA dans les réglages.';

  @override
  String get feedAiGoToSettingsBtn => 'Configurer';

  @override
  String get feedIntroTitle => 'Astuces du flux';

  @override
  String get feedIntroContent =>
      '· Appui long pour choisir la source (dossiers locaux ou NAS), la vitesse, les détails, la luminosité et le volume jusqu\'à 200 %.\n· Maintenez pour accélérer et glissez en bas vers le cadenas pour verrouiller la vitesse.';

  @override
  String get feedIntroDontShowAgain => 'Ne plus afficher';

  @override
  String get feedIntroConfirm => 'OK';

  @override
  String get feedLocalCacheDeleted => 'Cache local supprimé';

  @override
  String get feedLocalCacheStarted => 'Mise en cache locale démarrée';

  @override
  String get feedAlreadyDownloadedPermanent =>
      'Vidéo déjà téléchargée de façon permanente';

  @override
  String get feedPromotingCacheToDownload =>
      'Conversion du cache en téléchargement permanent…';

  @override
  String feedPromotedToDestination(String dest) {
    return 'Enregistré dans $dest';
  }

  @override
  String get feedPromoteFailedRetry => 'Échec de la conversion, réessayez';

  @override
  String feedPermanentDownloadStarted(String dest) {
    return 'Téléchargement permanent vers $dest';
  }

  @override
  String feedResumedAtPosition(String time) {
    return 'Reprise à $time';
  }

  @override
  String get feedProSmartRecommendTitle => 'Recommandations IA';

  @override
  String get feedProSmartRecommendDesc =>
      'Les recommandations IA sont disponibles dans Pro. Les modes séquentiel, boucle et aléatoire restent gratuits.';

  @override
  String get feedProAiEnrichTitle => 'Vision IA et tags auto';

  @override
  String get feedProAiEnrichDesc =>
      'Le taggage IA par vision est réservé à Pro. Tags manuels et .nfo local restent gratuits.';

  @override
  String get feedCastSystemHint =>
      'Activez « Diffusion sans fil / Miroir d\'écran » dans les réglages système';

  @override
  String get feedAiEnriching => 'Analyse et génération des tags…';

  @override
  String feedAiEnrichSuccess(String source, String count) {
    return '$source terminé : $count tag(s) généré(s)';
  }

  @override
  String feedAiEnrichFailed(String error) {
    return 'Échec analyse/scraping : $error';
  }

  @override
  String get feedDeletePermanentTitle => 'Supprimer définitivement ?';

  @override
  String feedDeletePermanentContent(String title) {
    return '« $title » sera supprimé définitivement (sans corbeille sur SMB). Action irréversible.';
  }

  @override
  String get feedDeletePermanentConfirmBtn => 'Supprimer';

  @override
  String feedDeleteMissingCleaned(String title) {
    return 'Fichier absent, entrée nettoyée : $title';
  }

  @override
  String get feedDeleteMissingOrNoPerm =>
      'Échec : fichier absent ou accès refusé';

  @override
  String feedDeletePermanentDone(String title) {
    return 'Supprimé : $title';
  }

  @override
  String feedDeleteFailed(String error) {
    return 'Échec de suppression : $error';
  }

  @override
  String get feedTrashCanceled => 'Nettoyage annulé, vidéo conservée';

  @override
  String feedTrashFailed(String error) {
    return 'Échec : $error';
  }

  @override
  String feedMovedToTrash(String title) {
    return 'Déplacé en corbeille : $title';
  }

  @override
  String feedUndoTrashFailed(String error) {
    return 'Échec annulation : $error';
  }

  @override
  String get feedUnfavoritedToast => 'Retiré des favoris';

  @override
  String feedNetworkSlowWithSpeed(String speed) {
    return 'Réseau lent · ~$speed, appui long pour cacher';
  }

  @override
  String get feedNetworkSlowGeneric =>
      'Réseau lent · changez de réseau ou mettez en cache';

  @override
  String get feedVideoLoadFailed => 'Échec de chargement vidéo';

  @override
  String feedVideoLoadFailedDetail(String error) {
    return 'Échec de chargement : $error';
  }

  @override
  String get feedNetworkPlayFailed =>
      'Lecture réseau impossible. Vérifiez la connexion et le serveur.';

  @override
  String get feedReloadVideo => 'Recharger';

  @override
  String get feedUnlockScreenTooltip => 'Déverrouiller l\'écran';

  @override
  String get feedLockScreenTooltip => 'Verrouiller l\'écran';

  @override
  String get feedSpeedLabel => 'Vitesse';

  @override
  String feedAiRecommendBadge(String reason) {
    return 'IA · $reason';
  }

  @override
  String get feedNoPlayableVideo => 'Aucune vidéo lisible';

  @override
  String get feedSourceSummaryAll => 'Toutes (local + réseau)';

  @override
  String get feedSourceSummaryCustomEmpty => 'Perso (aucune sélection)';

  @override
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders) {
    return 'Perso ($sources src · $folders doss.)';
  }

  @override
  String feedSourceSummaryCustomSelectedCount(String count) {
    return 'Perso ($count sources)';
  }

  @override
  String feedSourceSummaryCustomNames(String names) {
    return 'Perso : $names';
  }

  @override
  String feedSourceSummaryCustomNamesMore(String names, String count) {
    return 'Perso : $names et $count src';
  }

  @override
  String get feedSourceListSeparator => ', ';

  @override
  String get feedFolderRootName => '(Racine)';

  @override
  String get feedSourceSheetTitle => 'Sources du flux';

  @override
  String feedSourcePickHeader(String selected, String total) {
    return 'Sources et dossiers ($selected/$total)';
  }

  @override
  String get feedSourceDeselectAll => 'Tout désélect.';

  @override
  String get feedSourceNoConfigured =>
      'Aucune source configurée. Allez dans « Biblio » pour ajouter des vidéos.';

  @override
  String feedSourceAllFoldersSubtitle(String type) {
    return '$type · Tous les dossiers';
  }

  @override
  String feedSourceLimitedFoldersSubtitle(String type, String count) {
    return '$type · $count dossier(s) sélectionné(s)';
  }

  @override
  String get feedSourceCollapseFoldersTooltip => 'Replier les dossiers';

  @override
  String get feedSourceExpandFoldersTooltip => 'Choisir des dossiers en arbre';

  @override
  String get feedSourceCollapseAll => 'Tout replier';

  @override
  String get feedSourceExpandAll => 'Tout déplier';

  @override
  String get feedSourceRestoreAllFolders => 'Tous les dossiers';

  @override
  String get feedOptFavoriteTapToCancel => 'Toucher pour retirer';

  @override
  String get feedOptNotFavorited => 'Non favori';

  @override
  String get feedOptAiEnrichTitle => 'Vision IA / Scraper tags';

  @override
  String get feedOptCachedDeleteTitle => 'En cache · Supprimer cache';

  @override
  String get feedOptCacheToLocalTitle => 'Mettre en cache local';

  @override
  String get feedOptCachedBadge => 'En cache';

  @override
  String get feedOptTempCleanableBadge => 'Temporaire';

  @override
  String get feedOptDownloadedTitle => 'Téléchargé dans la galerie';

  @override
  String get feedOptDownloadingTitle => 'Téléchargement en cours…';

  @override
  String get feedOptPromoteCacheTitle => 'Convertir cache en permanent';

  @override
  String get feedOptDownloadPermanentTitle => 'Télécharger (permanent)';

  @override
  String get feedOptDownloadedBadge => 'Téléchargé';

  @override
  String get feedOptDownloadingBadge => 'En cours';

  @override
  String get feedOptQuickPromoteBadge => 'Rapide';

  @override
  String get feedOptExemptCleanBadge => 'Protégé';

  @override
  String get feedOptVideoDetailsTitle => 'Détails vidéo';

  @override
  String get feedOptVideoDetailsTrailing => 'Codec / rés. / débit';

  @override
  String get feedOptBrightnessTitle => 'Luminosité';

  @override
  String get feedOptResetDefault => 'Défaut';

  @override
  String get feedOptVolumeTitle => 'Volume';

  @override
  String feedOptVolumeBoostBadge(String percent) {
    return '$percent% (boost)';
  }

  @override
  String feedOptVolumeBoostLabel(String percent) {
    return 'Boost $percent%';
  }

  @override
  String get feedOptVideoFitTitle => 'Format image';

  @override
  String get feedOptVideoZoomTitle => 'Zoom vidéo';

  @override
  String get feedOptPlaybackOrderTitle => 'Ordre de lecture';

  @override
  String get feedOptCastTitle => 'Caster';

  @override
  String get feedOptCastTrailing => 'Diffusion sans fil';

  @override
  String get feedOptAudioOnlyTitle => 'Audio seul';

  @override
  String get feedOptAudioOnlyOnTrailing => 'Activé (toucher couper)';

  @override
  String get feedOptAudioOnlyOffTrailing => 'Écran éteint / arrière-plan';

  @override
  String get feedOptClearScreenTitle => 'Mode épuré';

  @override
  String get feedOptRotateScreenTitle => 'Pivoter l\'écran';

  @override
  String get feedOptClearScreenOffTrailing => 'Masquer boutons et textes';

  @override
  String get feedDetailsSourceLocal => 'Biblio locale';

  @override
  String get feedDetailsSourceSmb => 'Partage réseau SMB';

  @override
  String get feedDetailsSourceWebdav => 'Serveur WebDAV';

  @override
  String get feedDetailsSourceNfs => 'Partage réseau NFS';

  @override
  String get feedDetailsSourceRemoteFeed => 'Flux abonné / détecté';

  @override
  String get feedDetailsSourceScript => 'Extension';

  @override
  String feedDetailsVideoBitrate(String rate) {
    return 'Vidéo $rate';
  }

  @override
  String feedDetailsAudioBitrate(String rate) {
    return 'Audio $rate';
  }

  @override
  String get feedDetailsFieldTitle => 'Titre';

  @override
  String get feedDetailsFieldContainer => 'Conteneur';

  @override
  String get feedDetailsFieldVideoCodec => 'Codec vidéo';

  @override
  String get feedDetailsFieldAudioCodec => 'Codec audio';

  @override
  String get feedDetailsFieldResolution => 'Résolution';

  @override
  String get feedDetailsFieldFps => 'IPS';

  @override
  String get feedDetailsFieldBitrate => 'Débit';

  @override
  String get feedDetailsFieldDuration => 'Durée';

  @override
  String get feedDetailsFieldSize => 'Taille';

  @override
  String get feedDetailsFieldSource => 'Source';

  @override
  String get feedDetailsFieldPath => 'Chemin / URL';

  @override
  String get feedSpeedPickerTitle => 'Vitesse de lecture';

  @override
  String get feedSpeedNormal1x => '1.0x normale';

  @override
  String get feedZoomRestoredToast => 'Zoom réinitialisé';

  @override
  String feedZoomPercentToast(String pct) {
    return 'Zoom $pct%';
  }

  @override
  String get feedSpeedRestored1xToast => 'Vitesse 1x rétablie';

  @override
  String get feedSpeedLocked2xToast => 'Vitesse 2x verrouillée';

  @override
  String feedSpeedSwitchedToast(String speed) {
    return 'Vitesse : $speed';
  }

  @override
  String get feedZoomResetButton => 'Réinit.';

  @override
  String get feedDeleteReleaseConfirm => 'Relâcher pour supprimer';

  @override
  String get feedDeleteSlideInHint => 'Glisser pour supprimer';

  @override
  String get feedSpeedReleaseRestore1x => 'Relâcher pour revenir à 1x';

  @override
  String get feedSpeedReleaseLock2x => 'Relâcher pour verrouiller 2x';

  @override
  String get feedSpeedSlideDownLock2x => 'Glisser ici pour verrouiller 2x';

  @override
  String feedSpeedSlideSelectHint(String speed) {
    return 'Glisser pour choisir · Relâcher : $speed';
  }

  @override
  String get setFavIconTitle => 'Icône de favori';

  @override
  String get setFavIconBuiltinSection => 'Icônes intégrées';

  @override
  String get setFavIconCustomSection => 'Icône personnalisée';

  @override
  String get setFavIconCustomFeatureName => 'Icône de favori perso';

  @override
  String get setFavIconCustomProDesc =>
      'L\'import d\'image perso est réservé à Pro. Les icônes intégrées restent gratuites.';

  @override
  String get setFavIconWebUnsupported =>
      'Import d\'image locale non supporté sur le Web';

  @override
  String get setFavIconPickerTitle => 'Choisir une icône perso';

  @override
  String get setFavIconImportedSnack => 'Icône personnalisée appliquée';

  @override
  String get setFavIconImportRowTitle =>
      'Importer depuis la galerie (PNG / JPG)';

  @override
  String get setFavIconImportSelectedSub =>
      'Icône perso définie, toucher pour changer';

  @override
  String get setFavIconImportEmptySub => 'PNG transparent recommandé';

  @override
  String get setFavIconClearRestore => 'Supprimer l\'icône perso';

  @override
  String get setFavIconDisplayModeSection => 'Affichage';

  @override
  String get setFavIconHiddenSub =>
      'Masque l\'icône sur le lecteur ; statut visible dans le menu et par double-tap';

  @override
  String get setGestureTitle => 'Gestes';

  @override
  String get setGesturePortraitSection => 'Mode portrait';

  @override
  String get setGestureLandscapeSection => 'Mode paysage plein écran';

  @override
  String get setGestureVerticalSection =>
      'Glissement vertical (1/4 gauche · 1/4 droit)';

  @override
  String get setGestureLeftBrightnessTitle => 'Glisser à gauche : luminosité';

  @override
  String get setGestureLeftBrightnessSub =>
      'Quart gauche : glisser haut/bas (5%~100%)';

  @override
  String get setGestureRightVolumeTitle => 'Glisser à droite : volume';

  @override
  String get setGestureRightVolumeSub =>
      'Quart droit : glisser haut/bas (0%~200%)';

  @override
  String get setGestureEdgeSection =>
      'Appui long sur bord (classique · 1/4 G / D)';

  @override
  String get setGestureLeftEdgeTitle => 'Appui long bord gauche';

  @override
  String get setGestureLeftEdgeSheetTitle => 'Action bord gauche';

  @override
  String get setGestureRightEdgeTitle => 'Appui long bord droit';

  @override
  String get setGestureRightEdgeSheetTitle => 'Action bord droit';

  @override
  String get setGestureQuickBothVariable => 'Multi-vitesse des 2 côtés';

  @override
  String get setGestureQuickBothFixed2x => '2x fixe des 2 côtés';

  @override
  String get setGestureSpeedBarSection => 'Style de barre de vitesse';

  @override
  String get setGestureClassicTitle => 'Gestes classiques';

  @override
  String get setGestureClassicSub =>
      'Tap : pause/lecture · Double-tap : favori · Appui long : menu';

  @override
  String get setGestureDouyinTitle => 'Mode Douyin / TikTok';

  @override
  String get setGestureDouyinSub =>
      'Tap : contrôles · Double-tap : pause/lecture · Appui long : vitesse';

  @override
  String get setVideoFitTitle => 'Format et remplissage';

  @override
  String get setVideoFitLandscapeSection =>
      'Paysage plein écran (recommandé : Remplir)';

  @override
  String get setVideoFitPortraitSection => 'Portrait (recommandé : Ajuster)';

  @override
  String get setVideoFitContainTitle => 'Ajuster (ratio d\'origine)';

  @override
  String get setVideoFitContainSub => 'Tout afficher, bandes noires possibles';

  @override
  String get setVideoFitCoverTitle => 'Remplir (recadrage ratio)';

  @override
  String get setVideoFitCoverSub =>
      'Remplit l\'écran sans bandes, bords légèrement coupés';

  @override
  String get setVideoFitFillTitle => 'Étirer (remplissage forcé)';

  @override
  String get setVideoFitFillSub =>
      'Sans recadrage, légère déformation possible';

  @override
  String get setNetFeedTitle => 'Abonnements et WebDAV';

  @override
  String get setNetFeedSavedSnack =>
      'Paramètres abonnements et WebDAV enregistrés';

  @override
  String get setNetFeedIntro =>
      'En-têtes HTTP et fréquence de mise à jour par défaut pour M3U/JSON et flux distants. Surchargeable par source.';

  @override
  String get setNetFeedUaLabel => 'User-Agent par défaut (optionnel)';

  @override
  String get setNetFeedRefererLabel => 'Referer par défaut (optionnel)';

  @override
  String get setNetFeedRefreshTitle => 'Actualisation auto';

  @override
  String setNetFeedRefreshSub(String hours) {
    return 'Vérifie toutes les $hours h';
  }

  @override
  String setNetFeedHoursUnit(String hours) {
    return '$hours h';
  }

  @override
  String setNetFeedDaysUnit(String days) {
    return '$days j';
  }

  @override
  String get setNetCacheTitle => 'Cache réseau';

  @override
  String get setNetCacheThumbClearedSnack => 'Cache des miniatures vidé';

  @override
  String get setNetCacheClearedSnack => 'Cache vidéo réseau vidé';

  @override
  String get setNetCacheStrategySheetTitle => 'Stratégie de cache réseau';

  @override
  String get setNetCacheThumbPolicySheetTitle =>
      'Extraction des miniatures réseau';

  @override
  String get setNetCacheRetentionSheetTitle => 'Durée de rétention du cache';

  @override
  String get setNetCacheThumbCapSheetTitle => 'Limite du cache miniatures';

  @override
  String get setNetCacheRemoteFolderUpdatedSnack =>
      'Sous-dossiers mis à jour (rescannez le réseau)';

  @override
  String get setNetCacheMaxSizeSheetTitle => 'Taille max du cache réseau';

  @override
  String get setNetCacheIosLocTitle => 'Emplacement téléch. iOS';

  @override
  String get setNetCacheStorageSection => 'Stockage et nettoyage';

  @override
  String get setNetCacheUsageTitle => 'Cache vidéo réseau';

  @override
  String setNetCacheUsageSub(String size, String count, String cap) {
    return '$size utilisés ($count vidéos) · Limite $cap';
  }

  @override
  String get setNetCacheTasksTitle => 'Tâches et progression';

  @override
  String setNetCacheTasksActive(String count) {
    return '$count active(s)';
  }

  @override
  String get setNetCacheTasksViewList => 'Voir la liste';

  @override
  String get setNetCachePolicySection => 'Politique de cache auto';

  @override
  String get setNetCacheStrategyTitle => 'Déclencheur de cache';

  @override
  String get setNetCacheRetentionTitle => 'Rétention du cache';

  @override
  String get setNetCacheMaxSizeTitle => 'Taille maximale';

  @override
  String get setNetCacheThumbPolicyTitle => 'Miniatures réseau';

  @override
  String get setNetCacheSidecarTitle => 'Utiliser les aperçus du NAS';

  @override
  String get setNetCacheSidecarSub =>
      'Cherche des images homonymes dans le dossier et sous-dossiers aperçu';

  @override
  String get setNetCacheRemoteFolderTitle => 'Sous-dossiers d\'aperçu';

  @override
  String setNetCacheThumbCurrentSize(String size) {
    return 'Utilisé : $size';
  }

  @override
  String get setNetCacheRemoteFolderDesc =>
      'Noms séparés par virgules. Recherche JPG/PNG/WebP homonymes dans le même dossier et ces sous-dossiers.';

  @override
  String get setNetCacheRestoreDefault => 'Défaut';

  @override
  String get setPlaybackTitle => 'Lecture et affichage';

  @override
  String get setPlaybackImmersiveSection => 'Plein écran immersif';

  @override
  String get setPlaybackImmersiveTitle => 'Masquer la barre d\'état';

  @override
  String get setPlaybackImmersiveSub =>
      'Cache heure et batterie pendant la lecture ; glissez depuis le haut pour afficher';

  @override
  String get setPlaybackAutoClearSection =>
      'Masquage auto portrait (classique)';

  @override
  String get setPlaybackAutoClearDesc =>
      'Masque l\'interface et la barre du bas après inactivité ; touchez pour réafficher.';

  @override
  String get setPlaybackAutoClearCustomChip => 'Délai auto';

  @override
  String get setPlaybackAutoClearDelayLabel => 'Délai avant masquage';

  @override
  String get setPlaybackAutoClearDelayHint => 'Ex. : 3';

  @override
  String get setPlaybackSecondsSuffix => 's';

  @override
  String get setPlaybackAutoClearDelayHelper => 'De 1 à 600 s (défaut : 3 s)';

  @override
  String get setPlaybackHideBottomBarTitle => 'Masquer la barre d\'onglets';

  @override
  String get setPlaybackHideBottomBarSub =>
      'Cache les 4 onglets dans le flux pour éviter les scintillements';

  @override
  String get setPlaybackBottomBarWakeLabel => 'Afficher la barre du bas';

  @override
  String get setPlaybackWakeBackOnly => 'Bouton Retour seul';

  @override
  String get setPlaybackWakeTapOrBack => 'Tap écran / Retour';

  @override
  String get setPlaybackWakeBackOnlyDesc =>
      'Toucher l\'écran n\'affiche pas les onglets ; seul Retour les affiche.';

  @override
  String get setPlaybackWakeTapOrBackDesc =>
      'Toucher l\'écran ou appuyer sur Retour affiche les onglets.';

  @override
  String get setPlaybackAutoResumeSection => 'Reprise automatique';

  @override
  String get setPlaybackAutoResumeTitle => 'Reprendre là où j\'étais';

  @override
  String get setPlaybackAutoResumeSub =>
      'Saute automatiquement à la dernière position lue';

  @override
  String get setPlaybackResumeMinLabel => 'Durée min pour reprendre';

  @override
  String get setPlaybackMinutesSuffix => 'min';

  @override
  String get setPlaybackResumeMinHelper =>
      '0 = toutes durées (défaut ≥ 3 min pour ignorer les clips courts)';

  @override
  String get setPlaybackResumeToastTitle => 'Notification de reprise';

  @override
  String get setPlaybackResumeToastSub =>
      'Affiche brièvement « Reprise à XX:XX » en bas à droite';

  @override
  String get setPlaybackResumeSafeRule =>
      'Règle : actif si ≥ 10 s lues et ≥ 15 s restantes (< 95 %).';

  @override
  String get setPlaybackInfoSection => 'Infos à l\'écran';

  @override
  String get setPlaybackResBadgeTitle => 'Afficher la résolution';

  @override
  String get setPlaybackResBadgeSub =>
      'Affiche la résolution (ex. 1920 x 1080) pendant 3 s au démarrage';

  @override
  String get setPlaybackZoomResetTitle => 'Bouton de réinit. du zoom';

  @override
  String get setPlaybackZoomResetSub =>
      'Affiche « Réinit. » après zoom ; double-tap à deux doigts reste actif';

  @override
  String get setPlaybackVisualSection => 'Image et icônes';

  @override
  String setPlaybackVideoFitSub(String portrait, String landscape) {
    return 'Portrait $portrait · Paysage $landscape';
  }

  @override
  String get setUpdateCopiedUrlSnack =>
      'Lien copié, ouvrez-le dans votre navigateur';

  @override
  String setUpdateAvailableTitle(String tag) {
    return 'Nouvelle version $tag';
  }

  @override
  String setUpdateCurrentVersion(String version, String sizeSuffix) {
    return 'Actuelle : $version$sizeSuffix';
  }

  @override
  String get setUpdateDefaultNotes =>
      'Mise à jour disponible : installer par-dessus conserve vos médias, tags et favoris.';

  @override
  String get setUpdateIgnoreBtn => 'Ignorer';

  @override
  String get setUpdateLaterBtn => 'Plus tard';

  @override
  String get setUpdateNowBtn => 'Mettre à jour';

  @override
  String get setUpdateCheckFailedTitle => 'Échec de vérification';

  @override
  String setUpdateCheckFailedBody(String message) {
    return '$message\n\nRéessayez plus tard ou téléchargez l\'APK depuis Pgyer / GitHub Releases / groupe QQ.';
  }

  @override
  String get setUpdateGithubDlBtn => 'GitHub';

  @override
  String get setUpdateMirrorDlBtn => 'Miroir CN';

  @override
  String get setUpdateInAppBrowserDlBtn => 'Update in App Browser';

  @override
  String get setUpdateExtBrowserDlBtn => 'Update in External Browser';

  @override
  String get setUpdateMirrorLinkLabel => 'Fast Mirror: ';

  @override
  String get setUpdateInstallLaunchFailed =>
      'Impossible de lancer l\'installeur. Téléchargez via le navigateur.';

  @override
  String get setUpdateDownloadingPct => 'Téléchargement…';

  @override
  String setUpdateDownloadingTitle(String tag) {
    return 'Téléchargement $tag';
  }

  @override
  String get setUpdateNeedsPermTitle => 'Autorisation requise';

  @override
  String get setUpdateDlFailedTitle => 'Échec du téléchargement';

  @override
  String get setUpdateNeedsPermBody =>
      'APK téléchargé.\n\nAutorisez « Installer des applis inconnues » pour AIxPlayer dans les réglages, puis touchez « Réessayer ».';

  @override
  String setUpdateDlFailedBody(String error) {
    return '$error\n\nVous pouvez aussi ouvrir le lien dans le navigateur.';
  }

  @override
  String get setUpdateNetworkErrorFallback => 'Erreur réseau';

  @override
  String get setUpdateRetryInstallBtn => 'Réessayer';

  @override
  String get setStatsTitle => 'Stats et préférences';

  @override
  String get setStatsPeriodDay => 'Jour';

  @override
  String get setStatsPeriodWeek => 'Sem.';

  @override
  String get setStatsPeriodMonth => 'Mois';

  @override
  String get setStatsPeriodYear => 'An';

  @override
  String get setStatsPeriodCustom => 'Perso';

  @override
  String get setStatsWindowAll => 'Tout l\'historique';

  @override
  String setStatsWindowYear(String year) {
    return 'Année $year';
  }

  @override
  String get setStatsWindowCustom => 'Période perso';

  @override
  String get setStatsAdvFilterTitle => 'Filtre de dates avancé';

  @override
  String get setStatsQuickRanges => 'Périodes rapides';

  @override
  String get setStatsYesterday => 'Hier';

  @override
  String get setStatsLast7Days => '7 derniers j';

  @override
  String get setStatsLast30Days => '30 derniers j';

  @override
  String get setStatsLastMonth => 'Mois dernier';

  @override
  String get setStatsLastYear => 'Année dernière';

  @override
  String get setStatsDatePickerHelp => 'Sélectionner jours, semaines ou mois';

  @override
  String get setStatsCustomRangeBtn => 'Plage de dates personnalisée';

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
  String get setStatsAdvFilterTooltip => 'Filtre avancé (dates perso)';

  @override
  String get setStatsPeriodHint =>
      'Classé par dernier visionnage · Touchez la date pour filtrer';

  @override
  String get setStatsHeroAllLabel => 'Temps de visionnage estimé';

  @override
  String setStatsHeroPeriodLabel(String period) {
    return 'Temps estimé ($period)';
  }

  @override
  String get setStatsMetricPlays => 'Lectures';

  @override
  String setStatsMetricPlaysVal(String count) {
    return '$count';
  }

  @override
  String get setStatsMetricCompletion => 'Complétion moy.';

  @override
  String get setStatsMetricFavRatio => 'Taux favoris';

  @override
  String get setStatsRankTitle => 'Top vidéos (toucher pour lire)';

  @override
  String get setStatsRankRewatched => 'Plus revues';

  @override
  String get setStatsRankLongest => 'Plus longues';

  @override
  String get setStatsRankRecent => 'Récentes';

  @override
  String get setStatsRankEmptyAll =>
      'Aucun historique. Regardez quelques vidéos puis revenez.';

  @override
  String setStatsRankEmptyPeriod(String period) {
    return 'Aucune lecture sur : $period';
  }

  @override
  String get setStatsRankPlayerTitle => 'Classement';

  @override
  String get setStatsLibraryTitle => 'Composition et taille';

  @override
  String get setStatsNetworkLibLabel => 'Réseau (NAS)';

  @override
  String setStatsStorageVal(String count, String size) {
    return '$count · $size';
  }

  @override
  String get setStatsCatRankTitle => 'Catégories préférées';

  @override
  String get setStatsCatRankSub => 'Basé sur lectures, complétion et favoris';

  @override
  String get setStatsCatRankEmpty => 'Pas encore assez de données';

  @override
  String setStatsCatMatchPct(String pct) {
    return '$pct% affinité';
  }

  @override
  String get setStatsTagRankTitle => 'Top 8 tags fréquents';

  @override
  String get setStatsTagRankEmpty => 'Aucun tag visionné';

  @override
  String setStatsTagCount(String tag, String count) {
    return '#$tag ($count)';
  }

  @override
  String get setStatsUngrouped => 'Sans dossier';

  @override
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  ) {
    return '$plays lect. · $watch · $completion% vu · $size';
  }

  @override
  String get setPinSaveFailedSnack =>
      'Échec de sauvegarde du PIN, vérifiez le stockage sécurisé';

  @override
  String get setPinSavedSnack =>
      'PIN chiffré enregistré et verrouillage activé';

  @override
  String get setLlmTestingStatus => 'Test de connexion à l\'API…';

  @override
  String setUpdateUpToDateSnack(String version) {
    return 'À jour ($version)';
  }

  @override
  String get setUpdateNetworkRetryFallback =>
      'Erreur réseau, réessayez plus tard';

  @override
  String get setLangSectionTop20 => 'Langues courantes (top 20 · optimisé)';

  @override
  String get setLangSectionExtended => 'Plus de langues (support étendu)';

  @override
  String get setGestureShortClassic => 'Classique';

  @override
  String get setGestureShortDouyin => 'Douyin';

  @override
  String get setStartupTabTitle => 'Onglet de démarrage';

  @override
  String setStartupTabSub(String tab) {
    return 'Ouvrir au lancement : $tab';
  }

  @override
  String get setFeedSourceAllSummary => 'Toutes (local + réseau)';

  @override
  String get setFeedSourceCustomEmpty => 'Perso (aucune sélection)';

  @override
  String setFeedSourceCustomFolders(String sources, String folders) {
    return 'Perso ($sources src · $folders doss.)';
  }

  @override
  String setFeedSourceCustomCount(String sources) {
    return 'Perso ($sources sources)';
  }

  @override
  String setFeedSourceCustomNames(String names) {
    return 'Perso : $names';
  }

  @override
  String setFeedSourceCustomNamesMore(String names, String count) {
    return 'Perso : $names et $count src';
  }

  @override
  String get setAiHelpTitle => 'Protocoles et modèles supportés';

  @override
  String get setAiHelpS1Title => '1. Protocole API';

  @override
  String get setAiHelpS1Body =>
      'Compatible OpenAI Chat Completions :\n• Test : GET <Base URL>/models\n• Vision/Recherche/Reco : POST <Base URL>/chat/completions\n• Auth : Authorization: Bearer <API Key> (facultatif en local)';

  @override
  String get setAiHelpS2Title => '2. Modèle requis (important)';

  @override
  String get setAiHelpS2Body =>
      'La reconnaissance envoie des images en image_url (data:image/jpeg;base64,...). Utilisez un modèle vision/multimodal ; un modèle texte seul ne sert qu\'à la recherche et aux recommandations.';

  @override
  String get setAiHelpS3Title => '3. Exemples de Base URL';

  @override
  String get setAiHelpS3Body =>
      '• Ollama (local/LAN) : http://192.168.1.100:11434/v1\n  Modèles vision : qwen2.5-vl:7b, gemma3\n• LM Studio : http://192.168.1.100:1234/v1\n• Google AI Studio (compatible Gemini) :\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Autres (vLLM, OpenAI, OpenRouter, SiliconFlow, Qwen…) : Base URL finissant par /v1, API Key et nom du modèle vision.';

  @override
  String get setAiHelpS4Title => '4. Confidentialité';

  @override
  String get setAiHelpS4Body =>
      'Les images/métadonnées ne sont envoyées que lorsque vous lancez une action IA. Avec une adresse locale (LAN), rien ne quitte votre réseau.';

  @override
  String setThemeLockedFeatureName(String name) {
    return 'Thème $name';
  }

  @override
  String get setThemeLockedProDesc =>
      'Version gratuite : 3 thèmes de base (iOS sombre / clair / Aurore cyan). Les 7 autres thèmes sont réservés à Pro.';

  @override
  String get setSectionAdvanced => 'Fonctions avancées';

  @override
  String get setAutoPlayEnterFeedTitle => 'Lecture auto dans le flux';

  @override
  String get setAutoPlayEnterFeedSub =>
      'Si désactivé, reste en pause à l\'entrée pour éviter le son en public';

  @override
  String get setFeedSourceTitle => 'Sources du flux';

  @override
  String setGestureEntrySub(String portrait, String landscape) {
    return 'Portrait $portrait · Paysage $landscape';
  }

  @override
  String get setPlaybackImmersivePrefix => 'Immersif · ';

  @override
  String setPlaybackClearPrefix(String label) {
    return 'Épuré $label';
  }

  @override
  String setPlaybackResumeMinShort(String min) {
    return 'Reprise ≥$min min';
  }

  @override
  String get setPlaybackResumeAnyShort => 'Reprise toujours';

  @override
  String get setPlaybackResumeOffShort => 'Reprise désactivée';

  @override
  String setNetCacheEntrySub(String size, String strategy, String retention) {
    return '$size · $strategy · $retention';
  }

  @override
  String get setSectionNetworkSources => 'Sources réseau et scripts';

  @override
  String setNetFeedEntrySub(String hours) {
    return 'En-têtes M3U/JSON et MAJ toutes les $hours h';
  }

  @override
  String get setSectionStats => 'Statistiques et préférences';

  @override
  String get setStatsEntryTitle => 'Rapport et préférences';

  @override
  String get setStatsEntrySub =>
      'Durée cumulée, complétion, catégories et top tags';

  @override
  String get setStatsProFeatureName => 'Rapport de visionnage';

  @override
  String get setStatsProDesc =>
      'Les stats détaillées et classements sont réservés à Pro.';

  @override
  String get setAiHelpEntrySub =>
      'Protocole OpenAI, modèles vision et exemples de Base URL';

  @override
  String get setAiModelLabel => 'Nom du modèle';

  @override
  String get setAiApiKeyLabel => 'API Key (optionnel)';

  @override
  String get setAiTmdbKeyLabel => 'Clé API TMDB (optionnel · posters et tags)';

  @override
  String get setAiTmdbKeyHint => 'Vide = lit d\'abord .nfo local, puis IA';

  @override
  String get setAiStrategyTitle => 'Stratégie de taggage IA';

  @override
  String get setAiCategoryMgrTitle => 'Catégories et tags';

  @override
  String setAiCategoryMgrSub(String cats, String tags) {
    return '$cats catégories · $tags tags IA (création par lot)';
  }

  @override
  String get setSectionCommunityPro => 'Communauté et licence Pro';

  @override
  String get setProActivatedTileTitle => 'AIxPlayer Pro · Activé';

  @override
  String get setProActivateTileTitle => 'Activer AIxPlayer Pro';

  @override
  String setProActivatedTileSub(String tier, String id) {
    return '$tier (n° $id)';
  }

  @override
  String get setProActivateTileSub =>
      'Saisissez votre clé hors ligne (AIX-...) pour tout débloquer';

  @override
  String get setQqGroupTitle => 'Groupe QQ officiel AIxPlayer';

  @override
  String setQqGroupSub(String group) {
    return 'Groupe : $group (support, retours et clés Pro)';
  }

  @override
  String get setVersionLoading => 'Lecture de la version…';

  @override
  String setLicenseProLabel(String tier) {
    return 'Pro ($tier)';
  }

  @override
  String get setLicenseProDebug => 'Pro (débogage)';

  @override
  String get setLicenseFree => 'Gratuit';

  @override
  String get setAppVersionTitle => 'Version';

  @override
  String get setVersionCopiedSnack => 'Infos version et environnement copiées';

  @override
  String get setCheckUpdateTitle => 'Vérifier les mises à jour';

  @override
  String get setCheckUpdateChecking => 'Vérification en cours…';

  @override
  String get setCheckUpdateIdle =>
      'Échec silencieux en auto ; alerte en manuel seul';

  @override
  String get setPinDialogTitle => 'Définir le code PIN';

  @override
  String get setPinDialogLabel => 'PIN de 4 à 6 chiffres';

  @override
  String get setPinDialogMinErr => 'Saisissez au moins 4 chiffres';

  @override
  String get libSizeFilterLabel => 'Taille';

  @override
  String get libSizeUnlimited => 'Toutes';

  @override
  String get libSizeFilterTitle => 'Filtrer par taille';

  @override
  String get libSizeRangeInvalid => 'Plage invalide';

  @override
  String libSizeMatchedCount(String matched, String total) {
    return '$matched / $total trouvé(s)';
  }

  @override
  String get libSizeQuickRanges => 'Plages rapides';

  @override
  String get libSizeDragToAdjust => 'Glisser pour ajuster';

  @override
  String get libSizeNoLimit => 'Sans limite';

  @override
  String get libSizeExactInputHint => 'Saisie précise (vide = sans limite)';

  @override
  String get libSizeMin => 'Min';

  @override
  String get libSizeMax => 'Max';

  @override
  String get libSizeMinGreaterThanMax => 'Le min ne peut pas dépasser le max';

  @override
  String get libSizeIncludeUnknown => 'Inclure tailles inconnues';

  @override
  String get libSizeIncludeUnknownSub =>
      'Garde les éléments de taille 0 lors du filtrage';

  @override
  String libSizeApplyMatched(String matched) {
    return 'Appliquer ($matched)';
  }

  @override
  String get libSizeApplyUnlimited => 'Appliquer (toutes)';

  @override
  String libColdExportLine(String path, String size, String count) {
    return '$path  # $size | $count lect.';
  }

  @override
  String libColdExportCopied(String count) {
    return '$count chemins H.265 copiés';
  }

  @override
  String get libColdConfirmMoveTitle => 'Déplacer vers la corbeille';

  @override
  String libColdConfirmMoveBody(String count, String size) {
    return 'Déplacer $count vidéo(s) ($size) vers la corbeille ? Vous pourrez encore les restaurer.';
  }

  @override
  String get libColdConfirmMoveBtn => 'Déplacer';

  @override
  String get libColdConfirmEmptyTitle => 'Vider la corbeille ?';

  @override
  String get libColdConfirmEmptyBody =>
      'Toutes les vidéos de la corbeille seront supprimées définitivement. Continuer ?';

  @override
  String get libColdEmptyConfirmBtn => 'Vider';

  @override
  String libColdSelectedSummary(String selected, String total, String size) {
    return '$selected / $total sélect. ($size)';
  }

  @override
  String get libColdEmptyState =>
      'Aucun gros fichier oublié. Votre stockage est propre !';

  @override
  String libColdItemSub(String size, String count, String path) {
    return '$size · $count lect. · $path';
  }

  @override
  String get libDupNoneFound => 'Aucun doublon détecté';

  @override
  String libDupSummary(String exact, String reclaim, String suspected) {
    return '$exact doublons exacts ($reclaim récup.) · $suspected probables';
  }

  @override
  String get libDupSelectExtras => 'Sélect. copies en trop';

  @override
  String get libDupEmptyState => 'Super, aucun doublon trouvé !';

  @override
  String get libDupExactBadge => 'Exact';

  @override
  String get libDupSuspectedBadge => 'Probable';

  @override
  String libDupGroupMeta(String reason, String count) {
    return '$reason · $count ex.';
  }

  @override
  String get libDupRecommendedKeep => 'Garder';

  @override
  String libDupItemSub(String size, String count, String path) {
    return '$size · $count lect. · $path';
  }

  @override
  String get libCleanupAssistantTitle => 'Assistant de nettoyage';

  @override
  String get libColdEmptyTrashBtn => 'Vider corbeille';

  @override
  String libCleanupTabCold(String count) {
    return 'Gros oubliés ($count)';
  }

  @override
  String libCleanupTabDup(String count) {
    return 'Doublons ($count)';
  }

  @override
  String get libColdExportBtn => 'Exporter liste';

  @override
  String libCleanupMoveToTrashBtn(String count) {
    return 'Corbeille ($count)';
  }

  @override
  String get libFolderGoUp => 'Dossier parent';

  @override
  String libFolderSubInfoWithSubs(String videos, String subs, String size) {
    return '$videos vidéos · $subs sous-doss. · $size';
  }

  @override
  String libFolderSubInfo(String videos, String size) {
    return '$videos vidéos · $size';
  }

  @override
  String get libFolderAppOnlyBadge => 'App seul';

  @override
  String get libFolderActions => 'Actions du dossier';

  @override
  String get libFolderOpen => 'Ouvrir le dossier';

  @override
  String get libFolderPlayAll => 'Tout lire';

  @override
  String get libFolderUnhideMenu => 'Rendre visible (galerie)';

  @override
  String get libFolderHideMenu => 'Masquer (App seul)';

  @override
  String get libAiSearchEx1 => 'Favoris vus récemment';

  @override
  String get libAiSearchEx2 => 'Sci-fi ou action de plus de 10 min';

  @override
  String get libAiSearchEx3 => 'Vidéos drôles sur le NAS';

  @override
  String get libAiSearchEx4 => 'Vidéos HD plage ou voyage';

  @override
  String libAiSearchFailed(String error) {
    return 'Échec recherche IA : $error';
  }

  @override
  String get libAiSearchAllIndexed =>
      'Toutes les vidéos de cette portée sont indexées';

  @override
  String libAiSearchBackfillDone(String count) {
    return '$count vidéo(s) indexée(s)';
  }

  @override
  String libAiSearchBackfillInterrupted(String error) {
    return 'Indexation interrompue : $error';
  }

  @override
  String get libAiSearchTitle => 'Recherche IA';

  @override
  String libAiSearchPlayAll(String count) {
    return 'Tout lire ($count)';
  }

  @override
  String get libAiSearchHint => 'Décrivez la vidéo recherchée…';

  @override
  String get libAiSearchSubmit => 'Chercher';

  @override
  String get libAiSearchScopeAll => 'Tout';

  @override
  String get libAiSearchScopeLocal => 'Local';

  @override
  String get libAiSearchScopeNetwork => 'Réseau (NAS)';

  @override
  String get libAiSearchTryLabel => 'Essayez :';

  @override
  String libAiSearchIntentLlm(String count) {
    return 'Analyse IA · $count résultat(s)';
  }

  @override
  String libAiSearchIntentOffline(String count) {
    return 'Analyse locale · $count résultat(s)';
  }

  @override
  String libAiSearchBackfilling(String done, String total) {
    return 'Indexation ($done/$total)…';
  }

  @override
  String libAiSearchUnindexedHint(String count) {
    return '$count vidéo(s) sans résumé ni tag';
  }

  @override
  String get libAiSearchBackfillBtn => 'Indexer 10';

  @override
  String get libAiSearchEmpty =>
      'Aucun résultat. Essayez d\'autres mots ou indexez d\'abord.';

  @override
  String get libBadgeLocal => 'Local';

  @override
  String libCachePromoteSuccess(String dest) {
    return 'Enregistré dans $dest (permanent)';
  }

  @override
  String get libCachePromoteFailed =>
      'Échec : le fichier en cache est peut-être expiré';

  @override
  String get libCacheTasksTitle => 'Téléchargements et cache';

  @override
  String get libCacheClearFinished => 'Effacer terminés';

  @override
  String libCacheTabDownloadsActive(String total, String active) {
    return 'Téléch. ($total) · $active actifs';
  }

  @override
  String libCacheTabDownloads(String total) {
    return 'Téléch. ($total)';
  }

  @override
  String libCacheTabCachesActive(String total, String active) {
    return 'Cache ($total) · $active actifs';
  }

  @override
  String libCacheTabCaches(String total) {
    return 'Cache ($total)';
  }

  @override
  String libCountAll(String count) {
    return 'Tout ($count)';
  }

  @override
  String libCacheFilterActive(String count) {
    return 'En cours ($count)';
  }

  @override
  String libCacheFilterCompleted(String count) {
    return 'Terminés ($count)';
  }

  @override
  String get libCacheEmptyDownloadsAll =>
      'Aucun téléchargement permanent\nLes fichiers vont dans Movies/AIxPlayer (hors nettoyage auto)';

  @override
  String get libCacheEmptyDownloadsActive => 'Aucun téléchargement en cours';

  @override
  String get libCacheEmptyDownloadsCompleted => 'Aucun téléchargement terminé';

  @override
  String get libCacheEmptyCachesAll =>
      'Aucune tâche de cache\nLisez une vidéo réseau ou mettez-la en cache pour voir le progrès';

  @override
  String get libCacheEmptyCachesActive => 'Aucun cache en cours';

  @override
  String get libCacheEmptyCachesCompleted => 'Aucun cache terminé';

  @override
  String get libCacheStatusQueued => 'En file d\'attente…';

  @override
  String libCacheStatusDownloadingUnknown(String received) {
    return '$received téléchargés…';
  }

  @override
  String libCacheStatusPaused(String received, String total, String pct) {
    return 'Pause · $received / $total · $pct%';
  }

  @override
  String libCacheStatusPausedUnknown(String received) {
    return 'Pause · $received téléchargés';
  }

  @override
  String libCacheStatusCompleted(String received) {
    return 'Terminé · $received';
  }

  @override
  String get libCacheStatusCancelled => 'Annulé';

  @override
  String libCacheStatusFailed(String error) {
    return 'Échec : $error';
  }

  @override
  String get libCacheUnknownError => 'Erreur inconnue';

  @override
  String get libCacheTooltipPause => 'Pause';

  @override
  String get libCacheTooltipResume => 'Reprendre';

  @override
  String get libCacheTooltipCancel => 'Annuler';

  @override
  String get libCacheTooltipDeleteTask => 'Supprimer tâche';

  @override
  String get libCacheTooltipPromote => 'Rendre permanent';

  @override
  String get libCacheTooltipPlayDownload => 'Lire la vidéo';

  @override
  String get libCacheTooltipPlayCache => 'Lire le cache';

  @override
  String get libTagBatchCreateCatsTitle => 'Créer des catégories';

  @override
  String get libTagBatchCreateCatsSub =>
      'Séparez par retour à la ligne ou virgule :';

  @override
  String get libTagBatchCreateCatsHint =>
      'Ex. : Genre, Style, Personnage\nou un nom par ligne';

  @override
  String get libTagCreateAction => 'Créer';

  @override
  String libTagBatchCreatedCatsSnack(String count) {
    return '$count catégorie(s) ajoutée(s)';
  }

  @override
  String libTagBatchAddToCatTitle(String category) {
    return 'Ajouter des tags à « $category »';
  }

  @override
  String get libTagBatchAddToCatSub =>
      'Séparez par virgule, # ou retour à la ligne (les tags existants seront déplacés ici) :';

  @override
  String get libTagBatchAddToCatHint =>
      'Ex. : Action, Sci-fi, Thriller\nou #Drame #HD';

  @override
  String libTagBatchAddedToCatSnack(String count, String category) {
    return '$count tag(s) ajouté(s) à « $category »';
  }

  @override
  String get libTagRenameCatTitle => 'Renommer la catégorie';

  @override
  String get libTagCatNameLabel => 'Nom de catégorie';

  @override
  String libTagPickColorTitle(String category) {
    return 'Couleur de « $category »';
  }

  @override
  String get libTagApplyTplTitle => 'Appliquer un modèle';

  @override
  String get libTagAiGenTplBtn => 'Générer par IA';

  @override
  String get libTagTplMergeTitle => 'Fusionner avec l\'existant (reco.)';

  @override
  String get libTagTplMergeOnSub =>
      'Conserve vos catégories et ajoute les nouvelles';

  @override
  String get libTagTplMergeOffSub =>
      'Remplace toutes vos catégories par ce modèle';

  @override
  String libTagTplAppliedSnack(String title) {
    return 'Modèle « $title » appliqué';
  }

  @override
  String get libTagTplApplyBtn => 'Appliquer';

  @override
  String get libTagAiGenTplProName => 'Modèles de catégories IA';

  @override
  String get libTagAiGenTplProDesc =>
      'La génération IA de modèles est réservée à Pro. Modèles intégrés et gestion manuelle restent gratuits.';

  @override
  String libTagAiGenTplDoneSnack(String count) {
    return '$count catégorie(s) IA fusionnée(s)';
  }

  @override
  String get libTagNeedAtLeastOneCat => 'Créez d\'abord au moins une catégorie';

  @override
  String libTagMoveSelectedTitle(String count) {
    return 'Déplacer $count tag(s) vers';
  }

  @override
  String libTagCatExistingCount(String count) {
    return '$count tag(s)';
  }

  @override
  String libTagMovedCountSnack(String count) {
    return '$count tag(s) déplacé(s)';
  }

  @override
  String get libTagNeedTwoToMerge => 'Sélectionnez au moins 2 tags à fusionner';

  @override
  String libTagMergedSnack(String count, String target) {
    return '$count tags fusionnés en #$target';
  }

  @override
  String get libTagBatchDeleteTitle => 'Supprimer les tags ?';

  @override
  String libTagBatchDeleteBody(String count) {
    return 'Retire $count tag(s) de toutes les vidéos (les fichiers vidéo ne sont pas supprimés). Continuer ?';
  }

  @override
  String get libTagRemoveBtn => 'Retirer';

  @override
  String libTagBatchDeletedSnack(String count) {
    return '$count tag(s) supprimé(s)';
  }

  @override
  String get libTagUngrouped => 'Sans catégorie';

  @override
  String libTagSingleActionSub(String category, String count) {
    return 'Catégorie : $category · $count vidéo(s)';
  }

  @override
  String get libTagMoveToOtherCat => 'Déplacer vers…';

  @override
  String get libTagRenameSyncAll => 'Renommer partout';

  @override
  String get libTagRemoveFromCatKeepUngrouped => 'Retirer de la catégorie';

  @override
  String get libTagDeleteFromAllVideos => 'Supprimer partout';

  @override
  String get libTagRenameTitle => 'Renommer le tag';

  @override
  String get libTagNewNameLabel => 'Nouveau nom';

  @override
  String libTagRenamedSnack(String oldTag, String newTag) {
    return '#$oldTag renommé en #$newTag';
  }

  @override
  String libTagUngroupedSnack(String tag) {
    return '#$tag retiré de la catégorie';
  }

  @override
  String libTagDeletedSnack(String tag) {
    return '#$tag supprimé de toutes les vidéos';
  }

  @override
  String get libTagAiPolicyTitle => 'Politique IA';

  @override
  String get libTagAiBuildTplShort => 'Modèle IA';

  @override
  String libTagCatGroupHeader(String count) {
    return 'Catégories ($count)';
  }

  @override
  String get libTagTemplatesBtn => 'Modèles';

  @override
  String get libTagBatchCreateShort => 'Par lot';

  @override
  String libTagCatCardCollapse(String count) {
    return '$count tags · toucher replier';
  }

  @override
  String libTagCatCardExpand(String count) {
    return '$count tags · toucher déplier';
  }

  @override
  String libTagCatDeletedSnack(String category) {
    return 'Catégorie « $category » supprimée';
  }

  @override
  String get libTagBatchAddTagsMenu => 'Ajouter tags par lot';

  @override
  String get libTagDeleteCatMenu => 'Supprimer catégorie';

  @override
  String get libTagCatEmptyHint =>
      'Aucun tag. Touchez ci-dessous pour en ajouter.';

  @override
  String get libTagBatchAddShort => 'Ajouter tags';

  @override
  String get libTagSearchHint => 'Rechercher un tag…';

  @override
  String libTagFilterUngrouped(String count) {
    return 'Sans cat. ($count)';
  }

  @override
  String libTagFilterUnused(String count) {
    return 'Inutilisés ($count)';
  }

  @override
  String get libTagSelectAllVisible => 'Tout sélect.';

  @override
  String get libTagEmptyFilter => 'Aucun tag pour ce filtre';

  @override
  String libTagPoolItemSub(String category, String count) {
    return '$category · $count vidéo(s)';
  }

  @override
  String libTagSelectedCount(String count) {
    return '$count sélect.';
  }

  @override
  String get libTagManagerTitle => 'Catégories et tags';

  @override
  String get libTagMultiSelectTooltip => 'Sélection multiple';

  @override
  String libTagPoolTab(String count) {
    return 'Tags ($count)';
  }

  @override
  String get libTagMoveCatBtn => 'Déplacer';

  @override
  String get libTagMergeBtn => 'Fusionner';

  @override
  String get libTagCleanupBtn => 'Supprimer';

  @override
  String libTagParsedCount(String count) {
    return '$count élément(s) détecté(s) :';
  }

  @override
  String libTagMergeDialogTitle(String count) {
    return 'Fusionner $count tags';
  }

  @override
  String get libTagMergeDialogSub =>
      'Ces tags seront fusionnés en un seul sur toutes vos vidéos :';

  @override
  String get libTagMergeTargetLabel => 'Nom du tag cible';

  @override
  String get libTagMergeConfirmBtn => 'Fusionner';

  @override
  String get libTagAiTplEmptyErr =>
      'Structure vide retournée par l\'IA, précisez votre demande';

  @override
  String libTagAiTplGenFailed(String error) {
    return 'Échec : $error';
  }

  @override
  String get libTagAiTplDialogTitle => 'Générer des catégories par IA';

  @override
  String get libTagAiTplDialogSub =>
      'Décrivez votre bibliothèque (facultatif : l\'IA s\'appuie sur vos titres et tags existants) :';

  @override
  String get libTagAiTplDialogHint =>
      'Ex. : anime & MMD, camping vlog, films sci-fi…';

  @override
  String get libTagAiTplGenerating => 'Génération…';

  @override
  String get libTagAiTplGenAndMerge => 'Générer et fusionner';

  @override
  String get libSrcPasswordSavedKeep =>
      'Mot de passe (enregistré, vide = garder)';

  @override
  String get libSrcPasswordKeepOrig => 'Mot de passe (vide = garder l\'actuel)';

  @override
  String get libSrcPasswordKeep => 'Mot de passe (vide = garder)';

  @override
  String get libSrcPasswordOptional => 'Mot de passe (optionnel)';

  @override
  String get libSrcNeedHost => 'Saisissez d\'abord l\'hôte / IP';

  @override
  String get libSrcFetchingShares => 'Récupération des partages…';

  @override
  String get libSrcNoSharesFound =>
      'Connecté, mais aucun partage visible. Saisissez-le manuellement.';

  @override
  String libSrcSharesFound(String count) {
    return '$count partage(s) trouvé(s), sélectionnez';
  }

  @override
  String libSrcHostMultiSharesName(String host, String count) {
    return '$host ($count partages)';
  }

  @override
  String libSrcSelectedOneShare(String share) {
    return 'Partage choisi : $share';
  }

  @override
  String libSrcSelectedMultiShares(String count, String shares) {
    return '$count partages choisis : $shares';
  }

  @override
  String libSrcFetchSharesFailed(String error) {
    return 'Échec liste partages : $error';
  }

  @override
  String get libSrcFetchingExports => 'Récupération des exports NFS…';

  @override
  String get libSrcNoExportsFound =>
      'Connecté, aucun export visible. Saisissez le chemin (ex. /volume1/video).';

  @override
  String libSrcExportsFound(String count) {
    return '$count export(s) trouvé(s), choisissez';
  }

  @override
  String libSrcPickNfsExportTitle(String host) {
    return 'Choisir un export NFS ($host)';
  }

  @override
  String libSrcSelectedExport(String exportPath) {
    return 'Export choisi : $exportPath';
  }

  @override
  String libSrcFetchExportsFailed(String error) {
    return 'Échec liste exports : $error';
  }

  @override
  String get libSrcNeedHostAndExport =>
      'Saisissez l\'hôte et le chemin d\'export';

  @override
  String get libSrcNeedExportPath =>
      'Saisissez ou parcourez un chemin d\'export';

  @override
  String get libSrcTestingNfs => 'Test de connexion NFS…';

  @override
  String get libSrcTestNfsOk => 'Connecté : export NFS accessible';

  @override
  String libSrcTestFailed(String error) {
    return 'Échec de connexion : $error';
  }

  @override
  String get libSrcNeedWebDavUrl => 'Saisissez l\'URL WebDAV';

  @override
  String get libSrcTestingWebDav => 'Test de connexion WebDAV…';

  @override
  String get libSrcDefaultWebDavName => 'Cloud WebDAV';

  @override
  String get libSrcTestWebDavOk => 'Connecté : répertoire WebDAV accessible';

  @override
  String get libSrcCloudGuideTitle => 'Monter 115 / Quark / Aliyun Drive';

  @override
  String get libSrcCloudGuideStep1 =>
      '1. Déployez OpenList (AList) ou CloudDrive2 sur PC, NAS ou routeur et connectez votre cloud.';

  @override
  String get libSrcCloudGuideStep2 =>
      '2. Activez WebDAV (activez la redirection 302 sur OpenList pour streamer directement).';

  @override
  String get libSrcCloudGuideStep3 =>
      '3. Saisissez http://IP-LAN:port/dav et vos identifiants ici, puis testez et enregistrez.';

  @override
  String get libSrcCloudGuideNote =>
      'Note : l\'API officielle 115 est suspendue ; WebDAV reste la méthode la plus stable et sûre.';

  @override
  String get libSrcNeedHostAndShare =>
      'Saisissez l\'hôte et choisissez un partage';

  @override
  String get libSrcTestingConn => 'Test de connexion…';

  @override
  String get libSrcTestSmbOk => 'Connecté : partage accessible';

  @override
  String get libSrcWebDemoDir => 'Dossier démo Web';

  @override
  String get libSrcPickLocalDirTitle => 'Choisir un dossier vidéo local';

  @override
  String get libSrcDefaultLocalFolder => 'Dossier local';

  @override
  String get libSrcDefaultLocalDirName => 'Répertoire local';

  @override
  String get libSrcDefaultFeedName => 'Flux abonné';

  @override
  String get libSrcNeedNfsExport => 'Saisissez ou choisissez un export NFS';

  @override
  String get libSrcNeedSmbShare => 'Saisissez ou choisissez un partage';

  @override
  String get libSrcEditLocalTitle => 'Modifier dossier local';

  @override
  String get libSrcEditNetworkTitle => 'Modifier source réseau';

  @override
  String get libAddLocalDir => 'Ajouter dossier local';

  @override
  String get libAddNetworkResource => 'Ajouter source réseau';

  @override
  String get libSrcAddTitle => 'Ajouter une source';

  @override
  String get libSrcLocalFolderSeg => 'Dossier local';

  @override
  String get libSrcProtocolLabel => 'Protocole';

  @override
  String get libSrcProtoWebDav => 'WebDAV (cloud monté)';

  @override
  String get libSrcProtoFeed => 'Flux M3U / JSON';

  @override
  String get libSrcDisplayNameLabel => 'Nom affiché (optionnel)';

  @override
  String get libSrcWebDavUrlLabel => 'URL WebDAV';

  @override
  String get libSrcUserOptionalLabel => 'Utilisateur (optionnel)';

  @override
  String get libSrcCloudHintTitle => 'Lire 115 / Quark / Aliyun / Baidu ?';

  @override
  String get libSrcCloudGuideBtn => 'Guide';

  @override
  String get libSrcCloudHintSub =>
      'Montez-les en WebDAV via OpenList / AList / CloudDrive2 (supporte 302).';

  @override
  String get libSrcOpenListName => 'Cloud OpenList';

  @override
  String get libSrcCloudDrive2Name => 'Cloud CloudDrive2';

  @override
  String get libSrcHostRequiredLabel => 'Hôte / IP *';

  @override
  String get libSrcPortLabel => 'Port';

  @override
  String get libSrcExportPathRequiredLabel => 'Chemin d\'export *';

  @override
  String get libSrcNfsExportHelper =>
      'Activez « insecure » sur le NAS ; rw requis pour suppression/corbeille';

  @override
  String get libSrcBrowseBtn => 'Parcourir';

  @override
  String get libSrcSubdirOptionalLabel => 'Sous-dossier (optionnel)';

  @override
  String get libSrcFeedUrlLabel => 'URL du flux';

  @override
  String get libSrcFeedFormatLabel => 'Format du flux';

  @override
  String get libSrcFeedFormatAuto => 'Auto (M3U/JSON)';

  @override
  String get libSrcFeedFormatM3u => 'Liste M3U / M3U8';

  @override
  String get libSrcFeedFormatJson => 'JSON standard / Apple CMS';

  @override
  String get libSrcRefererOptionalLabel => 'Referer (optionnel)';

  @override
  String get libSrcAllLocalVideosChip => 'Toutes vidéos locales';

  @override
  String get libSrcLocalLibraryShort => 'Biblio locale';

  @override
  String get libSrcDirPathLabel => 'Chemin du dossier';

  @override
  String get libSrcPickBtn => 'Choisir';

  @override
  String get libSrcSmbUserLabel => 'Utilisateur (vide = anonyme)';

  @override
  String get libSrcShareRequiredLabel => 'Partage *';

  @override
  String get libSrcShareHint => 'movies ou sélection multiple';

  @override
  String get libSrcShareHelper => '« Parcourir » pour multi-sélection, sans /';

  @override
  String get libSrcMultiShareRootHelper =>
      'Scanne la racine de chaque partage sélectionné';

  @override
  String get libSrcDomainOptionalLabel => 'Groupe / Domaine (optionnel)';

  @override
  String get libSrcTestConnBtn => 'Tester';

  @override
  String get libSrcSaveAndScanBtn => 'Enregistrer et scanner';

  @override
  String libSrcPickSmbSharesTitle(String host) {
    return 'Choisir des partages ($host)';
  }

  @override
  String libSrcSelectedSharesCount(String selected, String total) {
    return '$selected / $total sélect.';
  }

  @override
  String libSrcConfirmCountBtn(String count) {
    return 'Confirmer ($count)';
  }

  @override
  String get libWebDemoLibrary => 'Biblio démo Web';

  @override
  String libOfflineSourcesSuffix(String count) {
    return '($count source(s) hors ligne)';
  }

  @override
  String libBatchEnrichDone(String count) {
    return '$count vidéo(s) analysée(s)/scrapée(s)';
  }

  @override
  String libBatchEnrichFailed(String error) {
    return 'Échec analyse/scraping : $error';
  }

  @override
  String libBatchCacheDone(String count) {
    return '$count vidéo(s) mise(s) en cache';
  }

  @override
  String libBatchCacheFailed(String error) {
    return 'Échec mise en cache : $error';
  }

  @override
  String libBatchClearCacheDone(String count) {
    return '$count cache(s) supprimé(s)';
  }

  @override
  String libBatchRestoreInterestedDone(String count) {
    return '$count vidéo(s) restaurée(s)';
  }

  @override
  String libBatchRestoreTrashDone(String count) {
    return '$count vidéo(s) restaurée(s) de la corbeille';
  }

  @override
  String libBatchRestoreTrashPartial(String restored, String failed) {
    return '$restored restaurée(s), $failed échec(s) (vérifiez dossier/doublon)';
  }

  @override
  String get libRestoreCancelled => 'Restauration annulée';

  @override
  String libRestoreFailed(String error) {
    return 'Échec restauration : $error';
  }

  @override
  String get libBatchDeletePermTitle => 'Supprimer définitivement ?';

  @override
  String libBatchDeletePermBody(String count, String size) {
    return 'Supprimer définitivement $count vidéo(s) ($size) ? Action irréversible.';
  }

  @override
  String get libPermDeleteBtn => 'Supprimer';

  @override
  String libBatchDeletedPermSnack(String count) {
    return '$count vidéo(s) supprimée(s) définitivement';
  }

  @override
  String libBatchMovedTrashSnack(String count) {
    return '$count vidéo(s) déplacée(s) en corbeille';
  }

  @override
  String get libCleanupCancelled => 'Nettoyage annulé';

  @override
  String get libDeleteSourceTitle => 'Supprimer la source';

  @override
  String libDeleteSourceBody(String name) {
    return 'Retirer « $name » ?\nSeul l\'index sera supprimé ; vos fichiers originaux restent intacts.';
  }

  @override
  String libSourceRemovedSnack(String name) {
    return 'Source « $name » retirée';
  }

  @override
  String get libSourceEditConfig => 'Modifier';

  @override
  String get libSourceRescan => 'Rescanner';

  @override
  String get libSourceSpeedTest => 'Test débit';

  @override
  String get libScanCancelledNote => ' (arrêté, résultats partiels conservés)';

  @override
  String get libScanLimitNote => ' (limite atteinte, ciblez un sous-dossier)';

  @override
  String libScanSkippedNote(String count) {
    return ', $count dossier(s) ignoré(s)';
  }

  @override
  String libScanRemovedNote(String count) {
    return ', $count entrée(s) obsolète(s) nettoyée(s)';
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
    return 'Terminé : $count vidéo(s) dans « $name »$removed$skipped$limit$cancelled';
  }

  @override
  String libScanDoneLocalRemoved(String name, String count, String removed) {
    return 'Terminé : $count vidéo(s) dans « $name », $removed entrée(s) nettoyée(s)';
  }

  @override
  String libScanDoneLocal(String name, String count) {
    return 'Terminé : $count vidéo(s) dans « $name »';
  }

  @override
  String libScanFailed(String error) {
    return 'Échec du scan : $error';
  }

  @override
  String get libAllFilesAccessTitle => 'Autoriser l\'accès aux fichiers';

  @override
  String get libAllFilesAccessBody =>
      'Requis une seule fois pour masquer/afficher automatiquement les dossiers.';

  @override
  String get libAllFilesAccessGrantBtn => 'Autoriser';

  @override
  String get libAllFilesAccessDeniedSnack => 'Accès refusé, masquage annulé';

  @override
  String get libMigrateLegacyTitle => 'Migrer les anciennes vidéos privées ?';

  @override
  String get libMigrateLegacyBody =>
      'Elles seront lisibles depuis la biblio et le flux, protégées uniquement par le verrou d\'app.';

  @override
  String libMigrateLegacyDone(String count) {
    return '$count vidéo(s) migrée(s)';
  }

  @override
  String libMigrateLegacyFailed(String error) {
    return 'Migration incomplète : $error';
  }

  @override
  String get libContinueBtn => 'Continuer';

  @override
  String get libLockHideShort => 'Masquer';

  @override
  String get libIosMoveProDesc =>
      'Déplace les vidéos de Photos vers le dossier privé de l\'app.';

  @override
  String get libIosFilesAppName => 'app Fichiers';

  @override
  String libIosRestoreTitle(String count, String dest) {
    return 'Restaurer $count vidéo(s) vers $dest ?';
  }

  @override
  String libIosLockTitle(String count) {
    return 'Masquer $count vidéo(s) ?';
  }

  @override
  String libIosRestoreFilesBody(String dest) {
    return 'Les vidéos redeviendront visibles dans $dest.';
  }

  @override
  String libIosRestorePhotosBody(String dest) {
    return 'Les vidéos seront visibles dans $dest (nouveaux éléments créés).';
  }

  @override
  String libIosLockBody(String size) {
    return 'Import d\'environ $size. Après vérification, le système proposera de supprimer les originaux (affecte iCloud). Désinstaller AIxPlayer supprime ces vidéos : sauvegardez d\'abord.';
  }

  @override
  String libIosRestoredSnack(String dest) {
    return 'Restauré vers $dest';
  }

  @override
  String get libIosMovedPrivateSnack =>
      'Déplacé en privé (AIxPlayer uniquement)';

  @override
  String libIosMoveFailedSnack(String error) {
    return 'Opération incomplète, actualisez la biblio : $error';
  }

  @override
  String get libIosLockFolderTitle => 'Masquer tout le dossier ?';

  @override
  String get libIosLockFolderBody =>
      'Tous les fichiers seront déplacés de Fichiers vers AIxPlayer (supprimés à la désinstallation). Sauvegardez d\'abord.';

  @override
  String get libToggleFolderVisFailed => 'Échec du changement de visibilité';

  @override
  String libFolderHiddenSnack(String name) {
    return '« $name » masqué (App seul)';
  }

  @override
  String libFolderUnhiddenSnack(String name) {
    return '« $name » visible (galerie actualisée)';
  }

  @override
  String libLocalRefreshedNew(String count) {
    return 'Actualisé : $count nouvelle(s) vidéo(s)';
  }

  @override
  String libLocalRefreshedUpToDate(String count) {
    return 'À jour ($count vidéos locales)';
  }

  @override
  String get libNetRefreshFailed =>
      'Échec actualisation réseau, vérifiez la connexion';

  @override
  String libNetRefreshFailNote(String count) {
    return ', $count source(s) en échec';
  }

  @override
  String libNetRefreshed(String count, String removed, String failed) {
    return 'Réseau actualisé ($count vidéos$removed$failed)';
  }

  @override
  String get libCleanupProName => 'Doublons et nettoyage disque';

  @override
  String get libCleanupProDesc =>
      'L\'analyse des gros fichiers oubliés et doublons est réservée à Pro. La corbeille reste gratuite.';

  @override
  String libCleanupFailed(String error) {
    return 'Échec nettoyage : $error';
  }

  @override
  String get libIosUnknownLocalSource => 'Source locale introuvable';

  @override
  String libIosDeletedCount(String count) {
    return '$count vidéo(s) supprimée(s)';
  }

  @override
  String libIosDeletedPartial(String count, String failed) {
    return '$count supprimée(s), $failed conservée(s)';
  }

  @override
  String get libLocalTrashEmpty => 'La corbeille locale est vide';

  @override
  String get libEmptyLocalTrashTitle => 'Vider la corbeille locale ?';

  @override
  String libEmptyLocalTrashPhotosBody(String count, String size) {
    return 'Supprime $count vidéo(s) ($size) de la corbeille locale, y compris hors filtre. Action irréversible. Le système demandera confirmation pour Photos.';
  }

  @override
  String libEmptyLocalTrashBody(String count, String size) {
    return 'Supprime $count vidéo(s) ($size) de la corbeille locale, y compris hors filtre. Action irréversible.';
  }

  @override
  String get libConfirmEmptyBtn => 'Vider';

  @override
  String get libEmptyTrashCancelled => 'Vidage annulé, vidéos conservées';

  @override
  String libEmptyTrashFailed(String error) {
    return 'Échec vidage : $error';
  }

  @override
  String libEmptiedSwipeTrash(String count) {
    return '.swipe_trash vidé ($count fichiers libérés)';
  }

  @override
  String libRestoredItemSnack(String title) {
    return 'Restauré : $title';
  }

  @override
  String get libAiSearchProName => 'Recherche sémantique IA';

  @override
  String get libAiSearchProDesc =>
      'La recherche sémantique IA est réservée à Pro. La recherche par titre et les filtres restent gratuits.';

  @override
  String libViewSwitchedSnack(String mode) {
    return 'Vue : $mode';
  }

  @override
  String get libPickBrowseModeTitle => 'Disposition d\'affichage';

  @override
  String get libSortNewestShort => 'Récentes';

  @override
  String get libSortOldestShort => 'Anciennes';

  @override
  String get libSortNameAscShort => 'Nom A-Z';

  @override
  String get libSortNameDescShort => 'Nom Z-A';

  @override
  String get libSortSizeDescShort => 'Plus lourds';

  @override
  String get libSortSizeAscShort => 'Plus légers';

  @override
  String get libSortDurationDescShort => 'Plus longs';

  @override
  String get libSortDurationAscShort => 'Plus courts';

  @override
  String get libSortLastPlayed => 'Dernière lecture';

  @override
  String get libSortPlayCountDescShort => 'Plus vues';

  @override
  String get libSortPlayCountAscShort => 'Moins vues';

  @override
  String get libSortColdLargeShort => 'Gros oubliés';

  @override
  String get libEmptyTrashIos => 'La corbeille est vide';

  @override
  String get libEmptyTrashSwipe => 'Corbeille (.swipe_trash) vide';

  @override
  String get libEmptyUnwatched => 'Aucune vidéo non vue';

  @override
  String get libEmptyDisliked => 'Aucune vidéo ignorée';

  @override
  String get libEmptyCached => 'Aucune vidéo réseau en cache';

  @override
  String libEmptySizeFilter(String range) {
    return 'Aucune vidéo dans la plage ($range)';
  }

  @override
  String get libEmptyTagFilter => 'Aucune vidéo pour ces catégories/tags';

  @override
  String get libEmptyNetwork =>
      'Aucune vidéo réseau. Supporte SMB / NFS / WebDAV';

  @override
  String get libEmptyLocal =>
      'Aucune vidéo locale. Scannez ou ajoutez un dossier';

  @override
  String get libTagFilterSheetTitle => 'Filtrer par catégorie / tag';

  @override
  String get libManageCatsBtn => 'Gérer';

  @override
  String get libSearchCatOrTagHint => 'Rechercher catégorie ou tag…';

  @override
  String get libCatGroupSelected => 'Groupe sélect.';

  @override
  String get libFilterWholeCat => 'Tout le groupe';

  @override
  String get libCatTagFilterChip => 'Catégories';

  @override
  String libCatTagFilterChipCount(String count) {
    return 'Catégories ($count)';
  }

  @override
  String get libSortNewestOpt => 'Plus récentes d\'abord';

  @override
  String get libSortOldestOpt => 'Plus anciennes d\'abord';

  @override
  String get libSortSizeDescOpt => 'Taille décroissante';

  @override
  String get libSortSizeAscOpt => 'Taille croissante';

  @override
  String get libSortNameAscOpt => 'Nom A-Z';

  @override
  String get libSortNameDescOpt => 'Nom Z-A';

  @override
  String get libSortDurationDescOpt => 'Durée décroissante';

  @override
  String get libSortDurationAscOpt => 'Durée croissante';

  @override
  String get libSortPlayCountDescOpt => 'Plus vues d\'abord';

  @override
  String get libSortPlayCountAscOpt => 'Moins vues d\'abord';

  @override
  String get libSortColdLargeOpt => 'Gros fichiers oubliés';

  @override
  String get libCloseSortMenu => 'Fermer le tri';

  @override
  String libOfflineBannerSummaryMulti(String first, String count) {
    return '$first ($count sources hors ligne)';
  }

  @override
  String libOfflineBannerBody(String summary) {
    return '$summary\nCache local affiché ; les vidéos en cache restent lisibles.';
  }

  @override
  String get libCheckingSourcesBtn => 'Test…';

  @override
  String get libSortModeTooltip => 'Trier';

  @override
  String get libClearFiltersBtn => 'Réinitialiser';

  @override
  String get libRestoreToPhotosBtn => 'Vers Photos';

  @override
  String get libRestoreBtn => 'Restaurer';

  @override
  String get libBatchClearCacheBtn => 'Vider cache';

  @override
  String get libBatchCacheSelectedBtn => 'Mettre en cache';

  @override
  String get libBatchAiEnrichBtn => 'Scraper IA';

  @override
  String get libIosMovingBanner =>
      'Migration et vérification… gardez l\'app ouverte';

  @override
  String libBrowseModeTooltip(String mode) {
    return '$mode (toucher : changer · appui long : choisir)';
  }

  @override
  String get libSearchVideosHint => 'Rechercher…';

  @override
  String get libClearSearchTooltip => 'Effacer';

  @override
  String get libMoreActionsTooltip => 'Plus d\'actions';

  @override
  String libScanAllLocalDone(String count) {
    return 'Scan local terminé : $count vidéo(s)';
  }

  @override
  String get libMigrateLegacyMenu => 'Migrer vidéos privées';

  @override
  String get libScanAllLocalMenu => 'Scanner tout le local';

  @override
  String get libCacheTasksMenu => 'Téléch. et cache';

  @override
  String get libManageSourceTooltip => 'Gérer les sources';

  @override
  String get libFilterUnwatched => 'Non vues';

  @override
  String get libFilterCached => 'En cache';

  @override
  String get libEmptyLocalTrashTooltip => 'Vider la corbeille locale';

  @override
  String libScanProgressWebDav(String dirs, String videos, String concurrency) {
    return 'Scan WebDAV : $dirs doss. · $videos vidéos · conc. $concurrency';
  }

  @override
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  ) {
    return 'Scan $protocol : $dirs doss. · $videos vidéos$skipped';
  }

  @override
  String libScanProgressSkippedSuffix(String count) {
    return ' · $count ignoré(s)';
  }

  @override
  String get libStopBtn => 'Arrêter';

  @override
  String get libAddNetworkSourceBtn => 'Ajouter source';

  @override
  String get libCurrentFolderEmpty => 'Ce dossier est vide';

  @override
  String get libBackToRootBtn => 'Retour racine';

  @override
  String get libFolderLockProName => 'Masquer un dossier';

  @override
  String get libFolderLockProDesc =>
      'Les vidéos d\'un dossier masqué sont visibles uniquement dans AIxPlayer. Activez Pro pour débloquer.';

  @override
  String libSpeedTestTitle(String name) {
    return 'Test débit · $name';
  }

  @override
  String get libSpeedTestRunning => 'Test de latence et de vitesse de lecture…';

  @override
  String libSpeedTestLatency(String ms) {
    return 'Latence : $ms ms';
  }

  @override
  String libSpeedTestReadSpeed(String mbps, String bits) {
    return 'Vitesse : $mbps Mo/s ($bits Mbps)';
  }

  @override
  String libSpeedTestSample(String mb, String sec) {
    return 'Échantillon : $mb Mo / $sec s';
  }

  @override
  String get libSpeedTestNoVideos =>
      'Aucune vidéo dans cette source pour le test';

  @override
  String get libSpeedTestNoSample => 'Aucune donnée de débit exploitable';

  @override
  String libSpeedTestQuality(String quality) {
    return 'Fluidité estimée : $quality';
  }

  @override
  String get libSpeedTestFailed => 'Échec du test';

  @override
  String get libSpeedTestRetestBtn => 'Retester';

  @override
  String libCardViewsBadge(String count) {
    return '👁 $count';
  }

  @override
  String libListPlaysCount(String count) {
    return '$count lect.';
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
