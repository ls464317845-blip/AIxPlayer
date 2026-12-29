import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_strings_ar.dart';
import 'app_strings_de.dart';
import 'app_strings_en.dart';
import 'app_strings_es.dart';
import 'app_strings_fr.dart';
import 'app_strings_hi.dart';
import 'app_strings_id.dart';
import 'app_strings_it.dart';
import 'app_strings_ja.dart';
import 'app_strings_ko.dart';
import 'app_strings_nl.dart';
import 'app_strings_pl.dart';
import 'app_strings_pt.dart';
import 'app_strings_ru.dart';
import 'app_strings_th.dart';
import 'app_strings_tr.dart';
import 'app_strings_uk.dart';
import 'app_strings_vi.dart';
import 'app_strings_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppStrings
/// returned by `AppStrings.of(context)`.
///
/// Applications need to include `AppStrings.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_strings.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppStrings.localizationsDelegates,
///   supportedLocales: AppStrings.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppStrings.supportedLocales
/// property.
abstract class AppStrings {
  AppStrings(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppStrings of(BuildContext context) {
    return Localizations.of<AppStrings>(context, AppStrings)!;
  }

  static const LocalizationsDelegate<AppStrings> delegate =
      _AppStringsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// No description provided for @tabFeed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get tabFeed;

  /// No description provided for @tabLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get tabLibrary;

  /// No description provided for @tabLocalLibrary.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get tabLocalLibrary;

  /// No description provided for @tabNetworkLibrary.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get tabNetworkLibrary;

  /// No description provided for @tabBrowser.
  ///
  /// In en, this message translates to:
  /// **'Browser'**
  String get tabBrowser;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @sectionAppearanceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Appearance & Language'**
  String get sectionAppearanceLanguage;

  /// No description provided for @themeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeTitle;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @followSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow System (Recommended)'**
  String get followSystem;

  /// No description provided for @followSystemShort.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get followSystemShort;

  /// No description provided for @followSystemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Matches device language, with refined translations for top 20 languages'**
  String get followSystemSubtitle;

  /// No description provided for @searchLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Search language or region…'**
  String get searchLanguageHint;

  /// No description provided for @languagePickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Language (Top 20 Refined)'**
  String get languagePickerTitle;

  /// No description provided for @themeIosDark.
  ///
  /// In en, this message translates to:
  /// **'iOS Dark'**
  String get themeIosDark;

  /// No description provided for @themeIosLight.
  ///
  /// In en, this message translates to:
  /// **'iOS Light'**
  String get themeIosLight;

  /// No description provided for @themeObsidian.
  ///
  /// In en, this message translates to:
  /// **'Nebula Violet'**
  String get themeObsidian;

  /// No description provided for @themeAurora.
  ///
  /// In en, this message translates to:
  /// **'Aurora Cyan'**
  String get themeAurora;

  /// No description provided for @themeSakura.
  ///
  /// In en, this message translates to:
  /// **'Sakura Mist'**
  String get themeSakura;

  /// No description provided for @themeCatppuccin.
  ///
  /// In en, this message translates to:
  /// **'Catppuccin Mocha'**
  String get themeCatppuccin;

  /// No description provided for @themeTokyoNight.
  ///
  /// In en, this message translates to:
  /// **'Tokyo Night'**
  String get themeTokyoNight;

  /// No description provided for @themeNordFrost.
  ///
  /// In en, this message translates to:
  /// **'Nord Frost'**
  String get themeNordFrost;

  /// No description provided for @themeRosePineDawn.
  ///
  /// In en, this message translates to:
  /// **'Rosé Pine Dawn'**
  String get themeRosePineDawn;

  /// No description provided for @themeEverforest.
  ///
  /// In en, this message translates to:
  /// **'Everforest'**
  String get themeEverforest;

  /// No description provided for @sectionPlaybackStorage.
  ///
  /// In en, this message translates to:
  /// **'Deletion & Cache'**
  String get sectionPlaybackStorage;

  /// No description provided for @deleteMoveToTrashTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to .swipe_trash (Recommended)'**
  String get deleteMoveToTrashTitle;

  /// No description provided for @deleteMoveToTrashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore or empty later from the Trash filter'**
  String get deleteMoveToTrashSubtitle;

  /// No description provided for @deletePermanentTitle.
  ///
  /// In en, this message translates to:
  /// **'Permanent Delete After Confirm'**
  String get deletePermanentTitle;

  /// No description provided for @deletePermanentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Immediately removes files from local storage or NAS (cannot be undone)'**
  String get deletePermanentSubtitle;

  /// No description provided for @thumbnailCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail Cache'**
  String get thumbnailCacheTitle;

  /// No description provided for @thumbnailCacheSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hidden with .nomedia · Limit {cap} · Using {size} MB'**
  String thumbnailCacheSubtitle(String cap, String size);

  /// No description provided for @clearCacheButton.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearCacheButton;

  /// No description provided for @cacheClearedSnack.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail cache cleared'**
  String get cacheClearedSnack;

  /// No description provided for @sectionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security'**
  String get sectionPrivacy;

  /// No description provided for @privacyCurtainTitle.
  ///
  /// In en, this message translates to:
  /// **'Blur & Pause in Background'**
  String get privacyCurtainTitle;

  /// No description provided for @privacyCurtainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Blurs the screen as soon as you leave the app'**
  String get privacyCurtainSubtitle;

  /// No description provided for @secureScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Block Screenshots & Recents Preview'**
  String get secureScreenTitle;

  /// No description provided for @secureScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hides current frame in Android app switcher (FLAG_SECURE)'**
  String get secureScreenSubtitle;

  /// No description provided for @appLockTitle.
  ///
  /// In en, this message translates to:
  /// **'App Lock (PIN)'**
  String get appLockTitle;

  /// No description provided for @appLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Require unlock on launch or resume'**
  String get appLockSubtitle;

  /// No description provided for @biometricTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow Biometric Unlock'**
  String get biometricTitle;

  /// No description provided for @sectionAiEngine.
  ///
  /// In en, this message translates to:
  /// **'AI Analysis & Model'**
  String get sectionAiEngine;

  /// No description provided for @aiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Supports vision-capable multimodal models (local or cloud API) for auto summaries, tagging, and semantic search.'**
  String get aiSubtitle;

  /// No description provided for @saveAndTestConnection.
  ///
  /// In en, this message translates to:
  /// **'Save & Test'**
  String get saveAndTestConnection;

  /// No description provided for @testingConnection.
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get testingConnection;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @favorited.
  ///
  /// In en, this message translates to:
  /// **'Favorited'**
  String get favorited;

  /// No description provided for @notInterested.
  ///
  /// In en, this message translates to:
  /// **'Not Interested'**
  String get notInterested;

  /// No description provided for @undoNotInterested.
  ///
  /// In en, this message translates to:
  /// **'Undo Not Interested'**
  String get undoNotInterested;

  /// No description provided for @markedNotInterestedSnack.
  ///
  /// In en, this message translates to:
  /// **'Marked as not interested'**
  String get markedNotInterestedSnack;

  /// No description provided for @undoAction.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undoAction;

  /// No description provided for @manageTags.
  ///
  /// In en, this message translates to:
  /// **'Manage Tags'**
  String get manageTags;

  /// No description provided for @tagInputHint.
  ///
  /// In en, this message translates to:
  /// **'Enter tags (comma-separated)…'**
  String get tagInputHint;

  /// No description provided for @addTagButton.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addTagButton;

  /// No description provided for @saveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// No description provided for @existingTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Existing Tags'**
  String get existingTagsTitle;

  /// No description provided for @enterFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen'**
  String get enterFullscreen;

  /// No description provided for @exitFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Exit Fullscreen'**
  String get exitFullscreen;

  /// No description provided for @exitClearScreen.
  ///
  /// In en, this message translates to:
  /// **'Show Controls'**
  String get exitClearScreen;

  /// No description provided for @audioOnlyHeader.
  ///
  /// In en, this message translates to:
  /// **'Audio Mode · Playing in background'**
  String get audioOnlyHeader;

  /// No description provided for @switchToVideo.
  ///
  /// In en, this message translates to:
  /// **'Show Video'**
  String get switchToVideo;

  /// No description provided for @emptyFeedTitle.
  ///
  /// In en, this message translates to:
  /// **'No Videos Yet'**
  String get emptyFeedTitle;

  /// No description provided for @emptyFeedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Go to Library to add local folders or a LAN NAS (SMB) share and start swiping.'**
  String get emptyFeedSubtitle;

  /// No description provided for @scanLocalNow.
  ///
  /// In en, this message translates to:
  /// **'Load Device Videos'**
  String get scanLocalNow;

  /// No description provided for @goToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Open Library'**
  String get goToLibrary;

  /// No description provided for @viewsUnit.
  ///
  /// In en, this message translates to:
  /// **'views'**
  String get viewsUnit;

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryTitle;

  /// No description provided for @localLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get localLibraryTitle;

  /// No description provided for @networkLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get networkLibraryTitle;

  /// No description provided for @allSources.
  ///
  /// In en, this message translates to:
  /// **'All Sources'**
  String get allSources;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get filterFavorites;

  /// No description provided for @filterDisliked.
  ///
  /// In en, this message translates to:
  /// **'Disliked'**
  String get filterDisliked;

  /// No description provided for @filterTrash.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get filterTrash;

  /// No description provided for @searchLibraryHint.
  ///
  /// In en, this message translates to:
  /// **'Search title or tags…'**
  String get searchLibraryHint;

  /// No description provided for @tagMatchAny.
  ///
  /// In en, this message translates to:
  /// **'Match Any'**
  String get tagMatchAny;

  /// No description provided for @tagMatchAll.
  ///
  /// In en, this message translates to:
  /// **'Match All'**
  String get tagMatchAll;

  /// No description provided for @clearTagFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear Tag Filter'**
  String get clearTagFilter;

  /// No description provided for @batchSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get batchSelect;

  /// No description provided for @exitBatchSelect.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get exitBatchSelect;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get deselectAll;

  /// No description provided for @restoreInterested.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreInterested;

  /// No description provided for @deleteSelected.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteSelected;

  /// No description provided for @autoPlayNext.
  ///
  /// In en, this message translates to:
  /// **'Auto-Play Next'**
  String get autoPlayNext;

  /// No description provided for @autoPlayNextHint.
  ///
  /// In en, this message translates to:
  /// **'Advance automatically when a video ends'**
  String get autoPlayNextHint;

  /// No description provided for @cleanupToTrash.
  ///
  /// In en, this message translates to:
  /// **'Move to Trash'**
  String get cleanupToTrash;

  /// No description provided for @tagFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tagFilterLabel;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get commonConfirm;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get commonCopy;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get commonReset;

  /// No description provided for @commonClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get commonClear;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got It'**
  String get commonGotIt;

  /// No description provided for @commonUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get commonUnknown;

  /// No description provided for @commonEnabled.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get commonEnabled;

  /// No description provided for @commonDisabled.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get commonDisabled;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// No description provided for @commonRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get commonRefresh;

  /// No description provided for @commonSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// No description provided for @commonMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get commonMore;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @commonNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get commonNever;

  /// No description provided for @commonSeconds.
  ///
  /// In en, this message translates to:
  /// **'{count}s'**
  String commonSeconds(String count);

  /// No description provided for @proBadge.
  ///
  /// In en, this message translates to:
  /// **'PRO'**
  String get proBadge;

  /// No description provided for @proTitle.
  ///
  /// In en, this message translates to:
  /// **'AIxPlayer Pro'**
  String get proTitle;

  /// No description provided for @proLifetimeMember.
  ///
  /// In en, this message translates to:
  /// **'AIxPlayer Pro'**
  String get proLifetimeMember;

  /// No description provided for @proHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Offline activation · No account required · Core features stay free forever'**
  String get proHeroSubtitle;

  /// No description provided for @proActivatedStatus.
  ///
  /// In en, this message translates to:
  /// **'Active: {tier} (ID {id})'**
  String proActivatedStatus(String tier, String id);

  /// No description provided for @proPromoBanner.
  ///
  /// In en, this message translates to:
  /// **'Fair AI-era pricing: 1-Year ¥4.9 · Lifetime ¥9.9'**
  String get proPromoBanner;

  /// No description provided for @proBenefitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pro Benefits'**
  String get proBenefitsTitle;

  /// No description provided for @proBenefitVaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Hidden Private Folders'**
  String get proBenefitVaultTitle;

  /// No description provided for @proBenefitVaultSub.
  ///
  /// In en, this message translates to:
  /// **'Writes .nomedia so folders stay visible only inside AIxPlayer, hidden from system gallery'**
  String get proBenefitVaultSub;

  /// No description provided for @proBenefitAiTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Tagging & Search Suite'**
  String get proBenefitAiTitle;

  /// No description provided for @proBenefitAiSub.
  ///
  /// In en, this message translates to:
  /// **'Keyframe auto-tagging, natural-language search, smart recommendations, and AI taxonomy templates'**
  String get proBenefitAiSub;

  /// No description provided for @proBenefitThemesTitle.
  ///
  /// In en, this message translates to:
  /// **'10 Curated Themes & Custom Icons'**
  String get proBenefitThemesTitle;

  /// No description provided for @proBenefitThemesSub.
  ///
  /// In en, this message translates to:
  /// **'Includes 4 free themes (iOS Dark / Light / Aurora Cyan / Nebula Violet), plus 6 Pro themes and custom favorite icons'**
  String get proBenefitThemesSub;

  /// No description provided for @proBenefitDownloadsTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Fast Downloads'**
  String get proBenefitDownloadsTitle;

  /// No description provided for @proBenefitDownloadsSub.
  ///
  /// In en, this message translates to:
  /// **'Removes the 3/day free limit with multi-threaded downloads and resume support'**
  String get proBenefitDownloadsSub;

  /// No description provided for @proBenefitStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Deep Stats & Disk Cleanup'**
  String get proBenefitStatsTitle;

  /// No description provided for @proBenefitStatsSub.
  ///
  /// In en, this message translates to:
  /// **'Duplicate fingerprint finder, cold large-file cleanup, and daily/weekly/monthly/yearly reports'**
  String get proBenefitStatsSub;

  /// No description provided for @proBenefitPriorityTitle.
  ///
  /// In en, this message translates to:
  /// **'Priority Support & Early Access'**
  String get proBenefitPriorityTitle;

  /// No description provided for @proBenefitPrioritySub.
  ///
  /// In en, this message translates to:
  /// **'Common feature requests are prioritized, plus early access to new builds'**
  String get proBenefitPrioritySub;

  /// No description provided for @proPromoSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Simple 2-Tier Pricing'**
  String get proPromoSectionTitle;

  /// No description provided for @proPromoSectionSub.
  ///
  /// In en, this message translates to:
  /// **'Pick your plan, receive an offline key (AIX-...) automatically, and activate with no account required.'**
  String get proPromoSectionSub;

  /// No description provided for @proPromoTag.
  ///
  /// In en, this message translates to:
  /// **'POPULAR'**
  String get proPromoTag;

  /// No description provided for @proPromoPermanentNote.
  ///
  /// In en, this message translates to:
  /// **'True lifetime license · Never expires · Future updates included'**
  String get proPromoPermanentNote;

  /// No description provided for @proPromoOriginalPrice.
  ///
  /// In en, this message translates to:
  /// **'Reg. ¥24.9'**
  String get proPromoOriginalPrice;

  /// No description provided for @proHowToBuyTitle.
  ///
  /// In en, this message translates to:
  /// **'How to Get a License Key'**
  String get proHowToBuyTitle;

  /// No description provided for @proHowToBuyStepsZh.
  ///
  /// In en, this message translates to:
  /// **'1. Tap below to open the authorized store in your browser\n2. Choose a plan and receive your offline key (AIX-...) automatically\n3. Paste it back in the app to unlock all Pro features offline'**
  String get proHowToBuyStepsZh;

  /// No description provided for @proOfficialQqGroup.
  ///
  /// In en, this message translates to:
  /// **'Official QQ Group: {group}'**
  String proOfficialQqGroup(String group);

  /// No description provided for @proCopiedQqGroup.
  ///
  /// In en, this message translates to:
  /// **'Copied QQ group: {group}'**
  String proCopiedQqGroup(String group);

  /// No description provided for @proCopiedQqGroupGuide.
  ///
  /// In en, this message translates to:
  /// **'Copied QQ group {group}. Search in QQ to join and contact the admin.'**
  String proCopiedQqGroupGuide(String group);

  /// No description provided for @proCopyQqBuyBtn.
  ///
  /// In en, this message translates to:
  /// **'Copy QQ Group to Purchase'**
  String get proCopyQqBuyBtn;

  /// No description provided for @proHowToBuyStepsIntl.
  ///
  /// In en, this message translates to:
  /// **'1. Tap below to open the official GitHub repository in your browser\n2. Open an Issue to contact the author and request a Pro license key (AIX-...)\n3. Paste your key back in the app to unlock all Pro features offline'**
  String get proHowToBuyStepsIntl;

  /// No description provided for @proOfficialGithubLabel.
  ///
  /// In en, this message translates to:
  /// **'GitHub: {url}'**
  String proOfficialGithubLabel(String url);

  /// No description provided for @proCopiedGithubGuide.
  ///
  /// In en, this message translates to:
  /// **'Copied GitHub URL: {url}'**
  String proCopiedGithubGuide(String url);

  /// No description provided for @proCopyGithubBtn.
  ///
  /// In en, this message translates to:
  /// **'Copy GitHub URL to Contact Author'**
  String get proCopyGithubBtn;

  /// No description provided for @proEnterExistingKeyBtn.
  ///
  /// In en, this message translates to:
  /// **'I Have a Key · Activate Now'**
  String get proEnterExistingKeyBtn;

  /// No description provided for @proFeatureDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'{feature} (Pro)'**
  String proFeatureDialogTitle(String feature);

  /// No description provided for @proFeatureDialogDefaultDesc.
  ///
  /// In en, this message translates to:
  /// **'\"{feature}\" is a Pro feature. Core playback, manual tags, local .nfo parsing, 4 free themes, and 3 sniffed downloads/day remain free.'**
  String proFeatureDialogDefaultDesc(String feature);

  /// No description provided for @proFeatureDialogPromo.
  ///
  /// In en, this message translates to:
  /// **'Fair 2-tier offline pricing (core features stay free forever):\n· 1-Year ¥4.9\n· Lifetime ¥9.9 (Best Value)'**
  String get proFeatureDialogPromo;

  /// No description provided for @proFeatureDialogContactZh.
  ///
  /// In en, this message translates to:
  /// **'Official QQ Group (support · chat · feedback · custom requests):\n{group}'**
  String proFeatureDialogContactZh(String group);

  /// No description provided for @proFeatureDialogContactIntl.
  ///
  /// In en, this message translates to:
  /// **'Contact on GitHub to obtain a license key:\n{url}'**
  String proFeatureDialogContactIntl(String url);

  /// No description provided for @proEnterCodeBtn.
  ///
  /// In en, this message translates to:
  /// **'Enter Key'**
  String get proEnterCodeBtn;

  /// No description provided for @proBuyCodeBtn.
  ///
  /// In en, this message translates to:
  /// **'Get Pro'**
  String get proBuyCodeBtn;

  /// No description provided for @proActivateDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Activate AIxPlayer Pro'**
  String get proActivateDialogTitle;

  /// No description provided for @proActivateDesc.
  ///
  /// In en, this message translates to:
  /// **'Paste your offline license key starting with AIX- to unlock all Pro features without internet.'**
  String get proActivateDesc;

  /// No description provided for @proActivateEmptyErr.
  ///
  /// In en, this message translates to:
  /// **'Please enter a license key starting with AIX-'**
  String get proActivateEmptyErr;

  /// No description provided for @proActivateInvalidErr.
  ///
  /// In en, this message translates to:
  /// **'Invalid, expired, or malformed license key. Please double-check and try again.'**
  String get proActivateInvalidErr;

  /// No description provided for @proActivatedSnack.
  ///
  /// In en, this message translates to:
  /// **'Activated {tier} (ID {id})'**
  String proActivatedSnack(String tier, String id);

  /// No description provided for @proActivatePromoHintZh.
  ///
  /// In en, this message translates to:
  /// **'No key yet? 1-Year ¥4.9 / Lifetime ¥9.9 — tap below for the authorized store. For support & custom requests, join QQ group {group}.'**
  String proActivatePromoHintZh(String group);

  /// No description provided for @proActivatePromoHintIntl.
  ///
  /// In en, this message translates to:
  /// **'No license key yet? Contact the author via GitHub ({url}) to request a lifetime Pro activation key.'**
  String proActivatePromoHintIntl(String url);

  /// No description provided for @proActivateBuyRowBtn.
  ///
  /// In en, this message translates to:
  /// **'Get a Key · View Pro Benefits & Pricing'**
  String get proActivateBuyRowBtn;

  /// No description provided for @proClearLicenseBtn.
  ///
  /// In en, this message translates to:
  /// **'Clear License'**
  String get proClearLicenseBtn;

  /// No description provided for @proActivateNowBtn.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get proActivateNowBtn;

  /// No description provided for @proTierFounder50.
  ///
  /// In en, this message translates to:
  /// **'Founder Member'**
  String get proTierFounder50;

  /// No description provided for @proTierEarly100.
  ///
  /// In en, this message translates to:
  /// **'Early Bird Founder'**
  String get proTierEarly100;

  /// No description provided for @proTierEarly300.
  ///
  /// In en, this message translates to:
  /// **'Early Bird Lifetime'**
  String get proTierEarly300;

  /// No description provided for @proTierEarly500.
  ///
  /// In en, this message translates to:
  /// **'Early Access Lifetime'**
  String get proTierEarly500;

  /// No description provided for @proTierDefault.
  ///
  /// In en, this message translates to:
  /// **'Pro Lifetime'**
  String get proTierDefault;

  /// No description provided for @speedQualityLatencyOnly.
  ///
  /// In en, this message translates to:
  /// **'Latency test only'**
  String get speedQualityLatencyOnly;

  /// No description provided for @speedQualityUltra.
  ///
  /// In en, this message translates to:
  /// **'Ultra (smooth 4K remux)'**
  String get speedQualityUltra;

  /// No description provided for @speedQualitySmooth.
  ///
  /// In en, this message translates to:
  /// **'Smooth (easy 1080p / 4K)'**
  String get speedQualitySmooth;

  /// No description provided for @speedQualityGood.
  ///
  /// In en, this message translates to:
  /// **'Good (smooth 1080p)'**
  String get speedQualityGood;

  /// No description provided for @speedQualitySlow.
  ///
  /// In en, this message translates to:
  /// **'Slow (high bitrate may buffer)'**
  String get speedQualitySlow;

  /// No description provided for @cacheStrategyInstant.
  ///
  /// In en, this message translates to:
  /// **'Cache Immediately'**
  String get cacheStrategyInstant;

  /// No description provided for @cacheStrategyBalanced.
  ///
  /// In en, this message translates to:
  /// **'Smart Balanced'**
  String get cacheStrategyBalanced;

  /// No description provided for @cacheStrategyDeepWatch.
  ///
  /// In en, this message translates to:
  /// **'Deep Watch (Default)'**
  String get cacheStrategyDeepWatch;

  /// No description provided for @cacheStrategyDisabled.
  ///
  /// In en, this message translates to:
  /// **'Stream Only (No Cache)'**
  String get cacheStrategyDisabled;

  /// No description provided for @cacheStrategyInstantDesc.
  ///
  /// In en, this message translates to:
  /// **'Caches the full video in the background as soon as playback starts; ideal on fast Wi-Fi'**
  String get cacheStrategyInstantDesc;

  /// No description provided for @cacheStrategyBalancedDesc.
  ///
  /// In en, this message translates to:
  /// **'Caches after ≥ 5s or ≥ 30% played to avoid wasting space on quick skips'**
  String get cacheStrategyBalancedDesc;

  /// No description provided for @cacheStrategyDeepWatchDesc.
  ///
  /// In en, this message translates to:
  /// **'Caches after ≥ 15s or ≥ 60% played to save storage'**
  String get cacheStrategyDeepWatchDesc;

  /// No description provided for @cacheStrategyDisabledDesc.
  ///
  /// In en, this message translates to:
  /// **'Streams in real time without storing local cache files'**
  String get cacheStrategyDisabledDesc;

  /// No description provided for @cacheRetention1Day.
  ///
  /// In en, this message translates to:
  /// **'1 day'**
  String get cacheRetention1Day;

  /// No description provided for @cacheRetention3Days.
  ///
  /// In en, this message translates to:
  /// **'3 days'**
  String get cacheRetention3Days;

  /// No description provided for @cacheRetention7Days.
  ///
  /// In en, this message translates to:
  /// **'7 days (Default)'**
  String get cacheRetention7Days;

  /// No description provided for @cacheRetention30Days.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get cacheRetention30Days;

  /// No description provided for @cacheRetentionForever.
  ///
  /// In en, this message translates to:
  /// **'Forever'**
  String get cacheRetentionForever;

  /// No description provided for @cacheMaxSize2GbDefault.
  ///
  /// In en, this message translates to:
  /// **'2 GB (Default)'**
  String get cacheMaxSize2GbDefault;

  /// No description provided for @cacheTriggerAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto cache'**
  String get cacheTriggerAuto;

  /// No description provided for @cacheTriggerManual.
  ///
  /// In en, this message translates to:
  /// **'Manual cache'**
  String get cacheTriggerManual;

  /// No description provided for @cachePausedDownload.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get cachePausedDownload;

  /// No description provided for @cacheCanceledDownload.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get cacheCanceledDownload;

  /// No description provided for @aiModeStrict.
  ///
  /// In en, this message translates to:
  /// **'Strict (Existing Only)'**
  String get aiModeStrict;

  /// No description provided for @aiModePreferExisting.
  ///
  /// In en, this message translates to:
  /// **'Prefer Existing + Few New'**
  String get aiModePreferExisting;

  /// No description provided for @aiModeFree.
  ///
  /// In en, this message translates to:
  /// **'Free Generation'**
  String get aiModeFree;

  /// No description provided for @aiModeStrictDesc.
  ///
  /// In en, this message translates to:
  /// **'Assigns only preset tags from selected categories; never invents new tags.'**
  String get aiModeStrictDesc;

  /// No description provided for @aiModePreferExistingDesc.
  ///
  /// In en, this message translates to:
  /// **'Matches existing tags first and adds 1–2 new tags only when clearly needed.'**
  String get aiModePreferExistingDesc;

  /// No description provided for @aiModeFreeDesc.
  ///
  /// In en, this message translates to:
  /// **'Lets AI freely generate tags from frames and titles.'**
  String get aiModeFreeDesc;

  /// No description provided for @portraitAutoClear1s.
  ///
  /// In en, this message translates to:
  /// **'1s'**
  String get portraitAutoClear1s;

  /// No description provided for @portraitAutoClear3s.
  ///
  /// In en, this message translates to:
  /// **'3s (Default)'**
  String get portraitAutoClear3s;

  /// No description provided for @portraitAutoClear5s.
  ///
  /// In en, this message translates to:
  /// **'5s'**
  String get portraitAutoClear5s;

  /// No description provided for @portraitAutoClear10s.
  ///
  /// In en, this message translates to:
  /// **'10s'**
  String get portraitAutoClear10s;

  /// No description provided for @portraitAutoClearNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get portraitAutoClearNever;

  /// No description provided for @favIconHeart.
  ///
  /// In en, this message translates to:
  /// **'Soft Heart'**
  String get favIconHeart;

  /// No description provided for @favIconStar.
  ///
  /// In en, this message translates to:
  /// **'Rounded Star'**
  String get favIconStar;

  /// No description provided for @favIconBookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark Ribbon'**
  String get favIconBookmark;

  /// No description provided for @favIconDiamond.
  ///
  /// In en, this message translates to:
  /// **'Bright Diamond'**
  String get favIconDiamond;

  /// No description provided for @favIconSparkle.
  ///
  /// In en, this message translates to:
  /// **'Sparkle'**
  String get favIconSparkle;

  /// No description provided for @favIconCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom Icon'**
  String get favIconCustom;

  /// No description provided for @favIconHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get favIconHidden;

  /// No description provided for @edgeSpeedTiered.
  ///
  /// In en, this message translates to:
  /// **'Tiered Bar (Recommended)'**
  String get edgeSpeedTiered;

  /// No description provided for @edgeSpeedCapsule.
  ///
  /// In en, this message translates to:
  /// **'Apple Capsule Bar'**
  String get edgeSpeedCapsule;

  /// No description provided for @edgeSpeedTieredDesc.
  ///
  /// In en, this message translates to:
  /// **'Clearly shows 2x / 1.5x / 1.25x / 1x / 0.75x tiers for easy eyes-free control'**
  String get edgeSpeedTieredDesc;

  /// No description provided for @edgeSpeedCapsuleDesc.
  ///
  /// In en, this message translates to:
  /// **'Slim translucent fill bar with less screen obstruction; fades after 1s'**
  String get edgeSpeedCapsuleDesc;

  /// No description provided for @edgeActionVariableSpeed.
  ///
  /// In en, this message translates to:
  /// **'Multi-speed Bar'**
  String get edgeActionVariableSpeed;

  /// No description provided for @edgeActionFixed2xLock.
  ///
  /// In en, this message translates to:
  /// **'Fixed 2x (Slide Down to Lock)'**
  String get edgeActionFixed2xLock;

  /// No description provided for @edgeActionMenu.
  ///
  /// In en, this message translates to:
  /// **'Open Playback Menu'**
  String get edgeActionMenu;

  /// No description provided for @edgeActionDeleteSlide.
  ///
  /// In en, this message translates to:
  /// **'Delete Video (Slide to Confirm)'**
  String get edgeActionDeleteSlide;

  /// No description provided for @edgeActionFixed2xLockShort.
  ///
  /// In en, this message translates to:
  /// **'Fixed 2x'**
  String get edgeActionFixed2xLockShort;

  /// No description provided for @edgeActionMenuShort.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get edgeActionMenuShort;

  /// No description provided for @edgeActionDeleteSlideShort.
  ///
  /// In en, this message translates to:
  /// **'Slide Delete'**
  String get edgeActionDeleteSlideShort;

  /// No description provided for @edgeActionVariableSpeedDesc.
  ///
  /// In en, this message translates to:
  /// **'Hold to open a 5-step speed bar; slide up/down and release to apply'**
  String get edgeActionVariableSpeedDesc;

  /// No description provided for @edgeActionFixed2xLockDesc.
  ///
  /// In en, this message translates to:
  /// **'Hold for 2x, slide down to lock icon to keep it; release in place to restore'**
  String get edgeActionFixed2xLockDesc;

  /// No description provided for @edgeActionMenuDesc.
  ///
  /// In en, this message translates to:
  /// **'Opens the playback options menu from either edge'**
  String get edgeActionMenuDesc;

  /// No description provided for @edgeActionDeleteSlideDesc.
  ///
  /// In en, this message translates to:
  /// **'Shows a delete bubble beside your thumb; slide in and release to delete'**
  String get edgeActionDeleteSlideDesc;

  /// No description provided for @videoFitContain.
  ///
  /// In en, this message translates to:
  /// **'Fit'**
  String get videoFitContain;

  /// No description provided for @videoFitCover.
  ///
  /// In en, this message translates to:
  /// **'Fill Screen'**
  String get videoFitCover;

  /// No description provided for @videoFitFill.
  ///
  /// In en, this message translates to:
  /// **'Stretch'**
  String get videoFitFill;

  /// No description provided for @libBrowseFolder.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get libBrowseFolder;

  /// No description provided for @libBrowseGrid2.
  ///
  /// In en, this message translates to:
  /// **'2-Column Grid'**
  String get libBrowseGrid2;

  /// No description provided for @libBrowseGrid3.
  ///
  /// In en, this message translates to:
  /// **'3-Column Grid'**
  String get libBrowseGrid3;

  /// No description provided for @libBrowseList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get libBrowseList;

  /// No description provided for @feedSourceAll.
  ///
  /// In en, this message translates to:
  /// **'All Videos'**
  String get feedSourceAll;

  /// No description provided for @feedSourceLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Local Only'**
  String get feedSourceLocalOnly;

  /// No description provided for @feedSourceNetworkOnly.
  ///
  /// In en, this message translates to:
  /// **'Network Only'**
  String get feedSourceNetworkOnly;

  /// No description provided for @feedSourceCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom Sources'**
  String get feedSourceCustom;

  /// No description provided for @feedSourceAllDesc.
  ///
  /// In en, this message translates to:
  /// **'Mix videos from both local and network libraries'**
  String get feedSourceAllDesc;

  /// No description provided for @feedSourceLocalOnlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Only videos from this device and local folders'**
  String get feedSourceLocalOnlyDesc;

  /// No description provided for @feedSourceNetworkOnlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Only videos from SMB / WebDAV / NFS / remote feeds'**
  String get feedSourceNetworkOnlyDesc;

  /// No description provided for @feedSourceCustomDesc.
  ///
  /// In en, this message translates to:
  /// **'Only videos from selected sources and folders'**
  String get feedSourceCustomDesc;

  /// No description provided for @netThumbAlways.
  ///
  /// In en, this message translates to:
  /// **'Always Extract'**
  String get netThumbAlways;

  /// No description provided for @netThumbCachedOnly.
  ///
  /// In en, this message translates to:
  /// **'On Demand (Recommended)'**
  String get netThumbCachedOnly;

  /// No description provided for @netThumbDisabled.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get netThumbDisabled;

  /// No description provided for @netThumbAlwaysDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically extracts visible covers while browsing and during playback'**
  String get netThumbAlwaysDesc;

  /// No description provided for @netThumbCachedOnlyDesc.
  ///
  /// In en, this message translates to:
  /// **'No background streaming while browsing; saves covers when cached, downloaded, or played for 3s'**
  String get netThumbCachedOnlyDesc;

  /// No description provided for @netThumbDisabledDesc.
  ///
  /// In en, this message translates to:
  /// **'Do not extract or save network video covers; show poster placeholders only'**
  String get netThumbDisabledDesc;

  /// No description provided for @thumbCacheCap1GbDefault.
  ///
  /// In en, this message translates to:
  /// **'1 GB (Default)'**
  String get thumbCacheCap1GbDefault;

  /// No description provided for @iosDestAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask Each Time'**
  String get iosDestAsk;

  /// No description provided for @iosDestAskDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose where to save before every download'**
  String get iosDestAskDesc;

  /// No description provided for @iosDestPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get iosDestPhotos;

  /// No description provided for @iosDestPhotosDesc.
  ///
  /// In en, this message translates to:
  /// **'Saved videos appear directly in the iPhone Photos app'**
  String get iosDestPhotosDesc;

  /// No description provided for @iosDestFiles.
  ///
  /// In en, this message translates to:
  /// **'Files · AIxPlayer'**
  String get iosDestFiles;

  /// No description provided for @iosDestFilesDesc.
  ///
  /// In en, this message translates to:
  /// **'Saved in the app\'s Files folder without adding to Photos'**
  String get iosDestFilesDesc;

  /// No description provided for @iosDestPrivate.
  ///
  /// In en, this message translates to:
  /// **'AIxPlayer Only'**
  String get iosDestPrivate;

  /// No description provided for @iosDestPrivateDesc.
  ///
  /// In en, this message translates to:
  /// **'Stored privately inside the app; deleted if you uninstall'**
  String get iosDestPrivateDesc;

  /// No description provided for @iosDestDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Download Destination'**
  String get iosDestDialogTitle;

  /// No description provided for @iosDestRemember.
  ///
  /// In en, this message translates to:
  /// **'Remember my choice'**
  String get iosDestRemember;

  /// No description provided for @dupReasonFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Identical size and head/tail fingerprint'**
  String get dupReasonFingerprint;

  /// No description provided for @dupReasonNameSize.
  ///
  /// In en, this message translates to:
  /// **'Identical file name and size'**
  String get dupReasonNameSize;

  /// No description provided for @dupReasonSimilarTitle.
  ///
  /// In en, this message translates to:
  /// **'Matching normalized title (may differ in quality)'**
  String get dupReasonSimilarTitle;

  /// No description provided for @updateErrRateLimited.
  ///
  /// In en, this message translates to:
  /// **'GitHub rate limit reached. Please try again later.'**
  String get updateErrRateLimited;

  /// No description provided for @updateErrHttp.
  ///
  /// In en, this message translates to:
  /// **'Check failed (HTTP {code})'**
  String updateErrHttp(String code);

  /// No description provided for @updateErrNoVersion.
  ///
  /// In en, this message translates to:
  /// **'Could not read remote version'**
  String get updateErrNoVersion;

  /// No description provided for @updateErrTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. GitHub may be unreachable.'**
  String get updateErrTimeout;

  /// No description provided for @updateErrParse.
  ///
  /// In en, this message translates to:
  /// **'Failed to parse version info'**
  String get updateErrParse;

  /// No description provided for @updateErrNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error. GitHub may be unreachable.'**
  String get updateErrNetwork;

  /// No description provided for @updateUnknownVersion.
  ///
  /// In en, this message translates to:
  /// **'Unknown version'**
  String get updateUnknownVersion;

  /// No description provided for @updateDlUnsupported.
  ///
  /// In en, this message translates to:
  /// **'In-app APK updates are not supported on this platform'**
  String get updateDlUnsupported;

  /// No description provided for @updateDlUnsupportedWeb.
  ///
  /// In en, this message translates to:
  /// **'In-app APK updates are not supported on Web'**
  String get updateDlUnsupportedWeb;

  /// No description provided for @updateDlFailedHttp.
  ///
  /// In en, this message translates to:
  /// **'Download failed (HTTP {code})'**
  String updateDlFailedHttp(String code);

  /// No description provided for @updateDlEmptyFile.
  ///
  /// In en, this message translates to:
  /// **'Downloaded file is empty'**
  String get updateDlEmptyFile;

  /// No description provided for @updateDlCanceled.
  ///
  /// In en, this message translates to:
  /// **'Download canceled'**
  String get updateDlCanceled;

  /// No description provided for @privacyBiometricReason.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to unlock AIxPlayer'**
  String get privacyBiometricReason;

  /// No description provided for @privacyLockTitle.
  ///
  /// In en, this message translates to:
  /// **'AIxPlayer Locked'**
  String get privacyLockTitle;

  /// No description provided for @privacyLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN or use biometrics to unlock'**
  String get privacyLockSubtitle;

  /// No description provided for @privacyPinHint.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN'**
  String get privacyPinHint;

  /// No description provided for @privacyPinWrong.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN. Try again.'**
  String get privacyPinWrong;

  /// No description provided for @privacyUnlockBtn.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get privacyUnlockBtn;

  /// No description provided for @privacyBiometricBtn.
  ///
  /// In en, this message translates to:
  /// **'Use Biometrics'**
  String get privacyBiometricBtn;

  /// No description provided for @privacyVaultUnavailableWeb.
  ///
  /// In en, this message translates to:
  /// **'Hidden folders are not supported in Web preview'**
  String get privacyVaultUnavailableWeb;

  /// No description provided for @defaultLocalSourceName.
  ///
  /// In en, this message translates to:
  /// **'Device Library (Default)'**
  String get defaultLocalSourceName;

  /// No description provided for @defaultBrowserDownloadTag.
  ///
  /// In en, this message translates to:
  /// **'Browser Download'**
  String get defaultBrowserDownloadTag;

  /// No description provided for @folderHideInvalidPath.
  ///
  /// In en, this message translates to:
  /// **'Invalid folder path'**
  String get folderHideInvalidPath;

  /// No description provided for @folderHideWebUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Cannot change gallery visibility in Web preview'**
  String get folderHideWebUnsupported;

  /// No description provided for @folderHideSimulated.
  ///
  /// In en, this message translates to:
  /// **'Marked hidden (simulated on non-mobile platform)'**
  String get folderHideSimulated;

  /// No description provided for @folderUnhideDone.
  ///
  /// In en, this message translates to:
  /// **'Unhidden'**
  String get folderUnhideDone;

  /// No description provided for @folderHideCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared hidden state'**
  String get folderHideCleared;

  /// No description provided for @folderHideNoNativeResult.
  ///
  /// In en, this message translates to:
  /// **'No result returned from native bridge'**
  String get folderHideNoNativeResult;

  /// No description provided for @folderHideIosHint.
  ///
  /// In en, this message translates to:
  /// **'iOS does not support hiding Photos via .nomedia. Enable App Lock (Face ID) in Settings instead.'**
  String get folderHideIosHint;

  /// No description provided for @folderHideRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recorded hidden folder'**
  String get folderHideRecorded;

  /// No description provided for @folderUnhideRecorded.
  ///
  /// In en, this message translates to:
  /// **'Removed hidden folder record'**
  String get folderUnhideRecorded;

  /// No description provided for @folderHideFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update folder visibility'**
  String get folderHideFailed;

  /// No description provided for @llmTestConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected (HTTP {code})'**
  String llmTestConnected(String code);

  /// No description provided for @llmTestBadStatus.
  ///
  /// In en, this message translates to:
  /// **'Unexpected status: HTTP {code}'**
  String llmTestBadStatus(String code);

  /// No description provided for @llmTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed: {error}'**
  String llmTestFailed(String error);

  /// No description provided for @errNetworkOpenStream.
  ///
  /// In en, this message translates to:
  /// **'Unable to open network video stream'**
  String get errNetworkOpenStream;

  /// No description provided for @errNetworkEmptyStream.
  ///
  /// In en, this message translates to:
  /// **'Empty video stream'**
  String get errNetworkEmptyStream;

  /// No description provided for @errSmbConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'SMB connection failed: {detail}'**
  String errSmbConnectFailed(String detail);

  /// No description provided for @errSmbAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'SMB authentication failed. Check username and password.'**
  String get errSmbAuthFailed;

  /// No description provided for @errSmbShareNotFound.
  ///
  /// In en, this message translates to:
  /// **'SMB share not found'**
  String get errSmbShareNotFound;

  /// No description provided for @errWebdavConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'WebDAV connection failed: {detail}'**
  String errWebdavConnectFailed(String detail);

  /// No description provided for @errWebdavAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'WebDAV authentication failed. Check credentials or token.'**
  String get errWebdavAuthFailed;

  /// No description provided for @errWebdavNotFound.
  ///
  /// In en, this message translates to:
  /// **'WebDAV path not found (HTTP 404)'**
  String get errWebdavNotFound;

  /// No description provided for @errNfsConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'NFS connection failed: {detail}'**
  String errNfsConnectFailed(String detail);

  /// No description provided for @errNfsMountFailed.
  ///
  /// In en, this message translates to:
  /// **'NFS mount failed. Check export path and permissions.'**
  String get errNfsMountFailed;

  /// No description provided for @errSourceTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Check network or server address.'**
  String get errSourceTimeout;

  /// No description provided for @errGenericFailed.
  ///
  /// In en, this message translates to:
  /// **'Operation failed: {detail}'**
  String errGenericFailed(String detail);

  /// No description provided for @brwSiteBingSearch.
  ///
  /// In en, this message translates to:
  /// **'Bing Search'**
  String get brwSiteBingSearch;

  /// No description provided for @brwSiteBilibili.
  ///
  /// In en, this message translates to:
  /// **'Bilibili'**
  String get brwSiteBilibili;

  /// No description provided for @brwBookmarkRemoved.
  ///
  /// In en, this message translates to:
  /// **'Bookmark removed'**
  String get brwBookmarkRemoved;

  /// No description provided for @brwBookmarkAdded.
  ///
  /// In en, this message translates to:
  /// **'Bookmarked'**
  String get brwBookmarkAdded;

  /// No description provided for @brwBookmarkAddedToFolder.
  ///
  /// In en, this message translates to:
  /// **'Added to \"{folder}\"'**
  String brwBookmarkAddedToFolder(String folder);

  /// No description provided for @brwSniffedTag.
  ///
  /// In en, this message translates to:
  /// **'Sniffed'**
  String get brwSniffedTag;

  /// No description provided for @brwSniffedSourceName.
  ///
  /// In en, this message translates to:
  /// **'Sniffed Web Videos'**
  String get brwSniffedSourceName;

  /// No description provided for @brwSavedToNetworkLib.
  ///
  /// In en, this message translates to:
  /// **'Saved to Library → Network'**
  String get brwSavedToNetworkLib;

  /// No description provided for @brwDailyLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Download Limit Reached'**
  String get brwDailyLimitTitle;

  /// No description provided for @brwDailyLimitBody.
  ///
  /// In en, this message translates to:
  /// **'Free tier allows {limit} downloads/day ({usedToday}/{limit} used today), resetting at 00:00. Online playback and saving to Network Library are unlimited. Upgrade to Pro for unlimited downloads.'**
  String brwDailyLimitBody(String limit, String usedToday);

  /// No description provided for @brwViewProBenefits.
  ///
  /// In en, this message translates to:
  /// **'View Pro Benefits'**
  String get brwViewProBenefits;

  /// No description provided for @brwDownloadStartedTo.
  ///
  /// In en, this message translates to:
  /// **'Downloading to {target}…'**
  String brwDownloadStartedTo(String target);

  /// No description provided for @brwViewProgress.
  ///
  /// In en, this message translates to:
  /// **'View Progress'**
  String get brwViewProgress;

  /// No description provided for @brwDownloadedTo.
  ///
  /// In en, this message translates to:
  /// **'Downloaded to {target}'**
  String brwDownloadedTo(String target);

  /// No description provided for @brwPlayNow.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get brwPlayNow;

  /// No description provided for @brwDownloadInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Download interrupted (resume in Tasks): {error}'**
  String brwDownloadInterrupted(String error);

  /// No description provided for @brwExportBookmarksDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Chrome Bookmarks'**
  String get brwExportBookmarksDialogTitle;

  /// No description provided for @brwBookmarksExported.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks exported (compatible with Chrome/Edge)'**
  String get brwBookmarksExported;

  /// No description provided for @brwBookmarksCopiedHtml.
  ///
  /// In en, this message translates to:
  /// **'Copied Chrome bookmark HTML to clipboard'**
  String get brwBookmarksCopiedHtml;

  /// No description provided for @brwImportBookmarksDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Chrome / Edge Bookmarks HTML'**
  String get brwImportBookmarksDialogTitle;

  /// No description provided for @brwImportNoValidBookmarks.
  ///
  /// In en, this message translates to:
  /// **'No valid bookmarks found in file'**
  String get brwImportNoValidBookmarks;

  /// No description provided for @brwBookmarksImportedCount.
  ///
  /// In en, this message translates to:
  /// **'Imported {count} new bookmarks'**
  String brwBookmarksImportedCount(String count);

  /// No description provided for @brwBookmarksSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks ({count})'**
  String brwBookmarksSheetTitle(String count);

  /// No description provided for @brwImportBtn.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get brwImportBtn;

  /// No description provided for @brwExportChromeBtn.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get brwExportChromeBtn;

  /// No description provided for @brwAllCount.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String brwAllCount(String count);

  /// No description provided for @brwUngrouped.
  ///
  /// In en, this message translates to:
  /// **'Ungrouped'**
  String get brwUngrouped;

  /// No description provided for @brwBookmarksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet. Tap the star in the address bar to save a page.'**
  String get brwBookmarksEmpty;

  /// No description provided for @brwBookmarkFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks in this folder'**
  String get brwBookmarkFolderEmpty;

  /// No description provided for @brwMoveFolderTooltip.
  ///
  /// In en, this message translates to:
  /// **'Move to Folder'**
  String get brwMoveFolderTooltip;

  /// No description provided for @brwHistorySheetTitle.
  ///
  /// In en, this message translates to:
  /// **'History ({count})'**
  String brwHistorySheetTitle(String count);

  /// No description provided for @brwClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get brwClearAll;

  /// No description provided for @brwHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No browsing history yet'**
  String get brwHistoryEmpty;

  /// No description provided for @brwErudaExecFailed.
  ///
  /// In en, this message translates to:
  /// **'[AIxPlayer] Eruda error: {error}'**
  String brwErudaExecFailed(String error);

  /// No description provided for @brwOpenPageFirstForScript.
  ///
  /// In en, this message translates to:
  /// **'Open a webpage before running a script'**
  String get brwOpenPageFirstForScript;

  /// No description provided for @brwScriptRanOnPage.
  ///
  /// In en, this message translates to:
  /// **'Ran \"{name}\" on current page'**
  String brwScriptRanOnPage(String name);

  /// No description provided for @brwHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get brwHome;

  /// No description provided for @brwHomeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search or enter URL'**
  String get brwHomeSearchHint;

  /// No description provided for @brwGoTooltip.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get brwGoTooltip;

  /// No description provided for @brwFrequentSites.
  ///
  /// In en, this message translates to:
  /// **'Quick Access'**
  String get brwFrequentSites;

  /// No description provided for @brwMyBookmarks.
  ///
  /// In en, this message translates to:
  /// **'My Bookmarks'**
  String get brwMyBookmarks;

  /// No description provided for @brwManageExport.
  ///
  /// In en, this message translates to:
  /// **'Manage / Export'**
  String get brwManageExport;

  /// No description provided for @brwNavBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get brwNavBack;

  /// No description provided for @brwNavForward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get brwNavForward;

  /// No description provided for @brwStopLoading.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get brwStopLoading;

  /// No description provided for @brwMenuTooltip.
  ///
  /// In en, this message translates to:
  /// **'Browser Menu'**
  String get brwMenuTooltip;

  /// No description provided for @brwMenuBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get brwMenuBookmarks;

  /// No description provided for @brwMenuHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get brwMenuHistory;

  /// No description provided for @brwMenuDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get brwMenuDownloads;

  /// No description provided for @brwMenuUserscripts.
  ///
  /// In en, this message translates to:
  /// **'Userscripts'**
  String get brwMenuUserscripts;

  /// No description provided for @brwAdblockOn.
  ///
  /// In en, this message translates to:
  /// **'Adblock: On'**
  String get brwAdblockOn;

  /// No description provided for @brwAdblockOff.
  ///
  /// In en, this message translates to:
  /// **'Adblock: Off'**
  String get brwAdblockOff;

  /// No description provided for @brwAddBookmark.
  ///
  /// In en, this message translates to:
  /// **'Add Bookmark'**
  String get brwAddBookmark;

  /// No description provided for @brwReloadPage.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get brwReloadPage;

  /// No description provided for @brwBackToHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get brwBackToHome;

  /// No description provided for @brwAddressBarHint.
  ///
  /// In en, this message translates to:
  /// **'Enter URL or search query'**
  String get brwAddressBarHint;

  /// No description provided for @brwUnbookmarkTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove Bookmark'**
  String get brwUnbookmarkTooltip;

  /// No description provided for @brwBookmarkTooltip.
  ///
  /// In en, this message translates to:
  /// **'Bookmark Page'**
  String get brwBookmarkTooltip;

  /// No description provided for @brwDownloadingBannerPct.
  ///
  /// In en, this message translates to:
  /// **'Downloading ({count}): {title} · {pct}%'**
  String brwDownloadingBannerPct(String count, String title, String pct);

  /// No description provided for @brwDownloadingBannerSize.
  ///
  /// In en, this message translates to:
  /// **'Downloading ({count}): {title} · {size}'**
  String brwDownloadingBannerSize(String count, String title, String size);

  /// No description provided for @brwView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get brwView;

  /// No description provided for @brwPageLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load: {desc} ({type})'**
  String brwPageLoadFailed(String desc, String type);

  /// No description provided for @brwReturnHome.
  ///
  /// In en, this message translates to:
  /// **'Go Home'**
  String get brwReturnHome;

  /// No description provided for @brwFoundVideosCount.
  ///
  /// In en, this message translates to:
  /// **'{count} videos found'**
  String brwFoundVideosCount(String count);

  /// No description provided for @brwSniffedVideosCount.
  ///
  /// In en, this message translates to:
  /// **'Detected {count} videos'**
  String brwSniffedVideosCount(String count);

  /// No description provided for @brwProbingDurationSize.
  ///
  /// In en, this message translates to:
  /// **'Probing duration & size…'**
  String get brwProbingDurationSize;

  /// No description provided for @brwNoSniffedVideos.
  ///
  /// In en, this message translates to:
  /// **'No downloadable videos detected yet'**
  String get brwNoSniffedVideos;

  /// No description provided for @brwRenameFileTooltip.
  ///
  /// In en, this message translates to:
  /// **'Rename File'**
  String get brwRenameFileTooltip;

  /// No description provided for @brwProbing.
  ///
  /// In en, this message translates to:
  /// **'Probing…'**
  String get brwProbing;

  /// No description provided for @brwVariantHighest.
  ///
  /// In en, this message translates to:
  /// **'{label} (Best)'**
  String brwVariantHighest(String label);

  /// No description provided for @brwPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get brwPlay;

  /// No description provided for @brwDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get brwDownload;

  /// No description provided for @brwCustomFileNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom File Name'**
  String get brwCustomFileNameTitle;

  /// No description provided for @brwDownloadFileNameLabel.
  ///
  /// In en, this message translates to:
  /// **'File name (without extension)'**
  String get brwDownloadFileNameLabel;

  /// No description provided for @brwSelectedFileEmpty.
  ///
  /// In en, this message translates to:
  /// **'Selected file is empty'**
  String get brwSelectedFileEmpty;

  /// No description provided for @brwScriptImported.
  ///
  /// In en, this message translates to:
  /// **'Imported script: {name}'**
  String brwScriptImported(String name);

  /// No description provided for @brwImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String brwImportFailed(String error);

  /// No description provided for @brwUserscriptSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Userscripts ({count})'**
  String brwUserscriptSheetTitle(String count);

  /// No description provided for @brwErudaTitle.
  ///
  /// In en, this message translates to:
  /// **'Web Debugger (Eruda)'**
  String get brwErudaTitle;

  /// No description provided for @brwErudaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Loads from CDN on demand (zero app size increase)'**
  String get brwErudaSubtitle;

  /// No description provided for @brwRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get brwRun;

  /// No description provided for @brwPasteUserscriptLabel.
  ///
  /// In en, this message translates to:
  /// **'Paste JS userscript (supports // ==UserScript==)'**
  String get brwPasteUserscriptLabel;

  /// No description provided for @brwImportFile.
  ///
  /// In en, this message translates to:
  /// **'Import File'**
  String get brwImportFile;

  /// No description provided for @brwAddScript.
  ///
  /// In en, this message translates to:
  /// **'Add Script'**
  String get brwAddScript;

  /// No description provided for @brwConsoleLogsTitle.
  ///
  /// In en, this message translates to:
  /// **'Console Logs ({count})'**
  String brwConsoleLogsTitle(String count);

  /// No description provided for @brwConsoleLogsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No logs yet (console output and script errors appear here)'**
  String get brwConsoleLogsEmpty;

  /// No description provided for @brwEditScriptTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Script'**
  String get brwEditScriptTitle;

  /// No description provided for @brwScriptNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Script name'**
  String get brwScriptNameLabel;

  /// No description provided for @brwScriptMatchesLabel.
  ///
  /// In en, this message translates to:
  /// **'Match patterns (comma-separated, e.g. *://*/*)'**
  String get brwScriptMatchesLabel;

  /// No description provided for @brwScriptCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'JS code'**
  String get brwScriptCodeLabel;

  /// No description provided for @brwNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get brwNameLabel;

  /// No description provided for @brwFolderInputLabel.
  ///
  /// In en, this message translates to:
  /// **'Folder (leave blank for ungrouped)'**
  String get brwFolderInputLabel;

  /// No description provided for @brwMoveBookmarkFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Move Bookmark Folder'**
  String get brwMoveBookmarkFolderTitle;

  /// No description provided for @brwFolderNameInputLabel.
  ///
  /// In en, this message translates to:
  /// **'Folder name (leave blank for ungrouped)'**
  String get brwFolderNameInputLabel;

  /// No description provided for @brwOpenWindowTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Window'**
  String get brwOpenWindowTitle;

  /// No description provided for @brwCloseWindowTooltip.
  ///
  /// In en, this message translates to:
  /// **'Close Window'**
  String get brwCloseWindowTooltip;

  /// No description provided for @feedModeSequential.
  ///
  /// In en, this message translates to:
  /// **'Sequential'**
  String get feedModeSequential;

  /// No description provided for @feedModeListLoop.
  ///
  /// In en, this message translates to:
  /// **'Loop List'**
  String get feedModeListLoop;

  /// No description provided for @feedModeSingleLoop.
  ///
  /// In en, this message translates to:
  /// **'Loop One'**
  String get feedModeSingleLoop;

  /// No description provided for @feedModeShuffleNoRepeat.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get feedModeShuffleNoRepeat;

  /// No description provided for @feedModeSmartRecommend.
  ///
  /// In en, this message translates to:
  /// **'Smart Picks'**
  String get feedModeSmartRecommend;

  /// No description provided for @feedModeUnwatchedRecommend.
  ///
  /// In en, this message translates to:
  /// **'Unwatched First'**
  String get feedModeUnwatchedRecommend;

  /// No description provided for @feedDefaultLocalSourceName.
  ///
  /// In en, this message translates to:
  /// **'Device Library (Default)'**
  String get feedDefaultLocalSourceName;

  /// No description provided for @feedAiNotConfiguredTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Not Configured'**
  String get feedAiNotConfiguredTitle;

  /// No description provided for @feedAiNotConfiguredContent.
  ///
  /// In en, this message translates to:
  /// **'AI is not configured yet. Please set it up in Settings first.'**
  String get feedAiNotConfiguredContent;

  /// No description provided for @feedAiGoToSettingsBtn.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get feedAiGoToSettingsBtn;

  /// No description provided for @feedIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Tips'**
  String get feedIntroTitle;

  /// No description provided for @feedIntroContent.
  ///
  /// In en, this message translates to:
  /// **'· Long-press anywhere to pick Feed Sources (down to local or NAS folders), speed, video details, brightness, and 200% volume boost.\n· Hold to speed up and slide to the bottom lock icon to lock/unlock speed.'**
  String get feedIntroContent;

  /// No description provided for @feedIntroDontShowAgain.
  ///
  /// In en, this message translates to:
  /// **'Don\'t Show Again'**
  String get feedIntroDontShowAgain;

  /// No description provided for @feedIntroConfirm.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get feedIntroConfirm;

  /// No description provided for @feedLocalCacheDeleted.
  ///
  /// In en, this message translates to:
  /// **'Local cache deleted'**
  String get feedLocalCacheDeleted;

  /// No description provided for @feedLocalCacheStarted.
  ///
  /// In en, this message translates to:
  /// **'Caching locally in background'**
  String get feedLocalCacheStarted;

  /// No description provided for @feedAlreadyDownloadedPermanent.
  ///
  /// In en, this message translates to:
  /// **'Already saved permanently on device'**
  String get feedAlreadyDownloadedPermanent;

  /// No description provided for @feedPromotingCacheToDownload.
  ///
  /// In en, this message translates to:
  /// **'Saving cache as permanent download…'**
  String get feedPromotingCacheToDownload;

  /// No description provided for @feedPromotedToDestination.
  ///
  /// In en, this message translates to:
  /// **'Saved to {dest}'**
  String feedPromotedToDestination(String dest);

  /// No description provided for @feedPromoteFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Save failed. Please retry.'**
  String get feedPromoteFailedRetry;

  /// No description provided for @feedPermanentDownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Downloading permanently to {dest}'**
  String feedPermanentDownloadStarted(String dest);

  /// No description provided for @feedResumedAtPosition.
  ///
  /// In en, this message translates to:
  /// **'Resumed at {time}'**
  String feedResumedAtPosition(String time);

  /// No description provided for @feedProSmartRecommendTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Smart Picks'**
  String get feedProSmartRecommendTitle;

  /// No description provided for @feedProSmartRecommendDesc.
  ///
  /// In en, this message translates to:
  /// **'AI Smart Picks is a Pro feature. Sequential, Loop List, Loop One, and Shuffle remain free.'**
  String get feedProSmartRecommendDesc;

  /// No description provided for @feedProAiEnrichTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Vision Tagging'**
  String get feedProAiEnrichTitle;

  /// No description provided for @feedProAiEnrichDesc.
  ///
  /// In en, this message translates to:
  /// **'Multimodal AI keyframe tagging is a Pro feature. Manual tags and local .nfo parsing remain free.'**
  String get feedProAiEnrichDesc;

  /// No description provided for @feedCastSystemHint.
  ///
  /// In en, this message translates to:
  /// **'Open Wireless Display / Screen Mirroring in system settings to cast'**
  String get feedCastSystemHint;

  /// No description provided for @feedAiEnriching.
  ///
  /// In en, this message translates to:
  /// **'Analyzing & generating tags…'**
  String get feedAiEnriching;

  /// No description provided for @feedAiEnrichSuccess.
  ///
  /// In en, this message translates to:
  /// **'{source} done: generated {count} tags'**
  String feedAiEnrichSuccess(String source, String count);

  /// No description provided for @feedAiEnrichFailed.
  ///
  /// In en, this message translates to:
  /// **'Analysis failed: {error}'**
  String feedAiEnrichFailed(String error);

  /// No description provided for @feedDeletePermanentTitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete?'**
  String get feedDeletePermanentTitle;

  /// No description provided for @feedDeletePermanentContent.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete \"{title}\"? Remote SMB deletions bypass the Trash and cannot be undone.'**
  String feedDeletePermanentContent(String title);

  /// No description provided for @feedDeletePermanentConfirmBtn.
  ///
  /// In en, this message translates to:
  /// **'Delete Forever'**
  String get feedDeletePermanentConfirmBtn;

  /// No description provided for @feedDeleteMissingCleaned.
  ///
  /// In en, this message translates to:
  /// **'File missing; cleaned up record: {title}'**
  String feedDeleteMissingCleaned(String title);

  /// No description provided for @feedDeleteMissingOrNoPerm.
  ///
  /// In en, this message translates to:
  /// **'Delete failed: file missing or permission denied'**
  String get feedDeleteMissingOrNoPerm;

  /// No description provided for @feedDeletePermanentDone.
  ///
  /// In en, this message translates to:
  /// **'Permanently deleted: {title}'**
  String feedDeletePermanentDone(String title);

  /// No description provided for @feedDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Delete failed: {error}'**
  String feedDeleteFailed(String error);

  /// No description provided for @feedTrashCanceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled. Video was not moved.'**
  String get feedTrashCanceled;

  /// No description provided for @feedTrashFailed.
  ///
  /// In en, this message translates to:
  /// **'Move to Trash failed: {error}'**
  String feedTrashFailed(String error);

  /// No description provided for @feedMovedToTrash.
  ///
  /// In en, this message translates to:
  /// **'Moved to Trash: {title}'**
  String feedMovedToTrash(String title);

  /// No description provided for @feedUndoTrashFailed.
  ///
  /// In en, this message translates to:
  /// **'Undo failed: {error}'**
  String feedUndoTrashFailed(String error);

  /// No description provided for @feedUnfavoritedToast.
  ///
  /// In en, this message translates to:
  /// **'Removed from Favorites'**
  String get feedUnfavoritedToast;

  /// No description provided for @feedNetworkSlowWithSpeed.
  ///
  /// In en, this message translates to:
  /// **'Slow network (~{speed}). Long-press to cache.'**
  String feedNetworkSlowWithSpeed(String speed);

  /// No description provided for @feedNetworkSlowGeneric.
  ///
  /// In en, this message translates to:
  /// **'Slow network. Try a faster connection or long-press to cache.'**
  String get feedNetworkSlowGeneric;

  /// No description provided for @feedVideoLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load video'**
  String get feedVideoLoadFailed;

  /// No description provided for @feedVideoLoadFailedDetail.
  ///
  /// In en, this message translates to:
  /// **'Failed to load video: {error}'**
  String feedVideoLoadFailedDetail(String error);

  /// No description provided for @feedNetworkPlayFailed.
  ///
  /// In en, this message translates to:
  /// **'Cannot play network video. Check your connection or server status.'**
  String get feedNetworkPlayFailed;

  /// No description provided for @feedReloadVideo.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get feedReloadVideo;

  /// No description provided for @feedUnlockScreenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Unlock Screen'**
  String get feedUnlockScreenTooltip;

  /// No description provided for @feedLockScreenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Lock Screen'**
  String get feedLockScreenTooltip;

  /// No description provided for @feedSpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get feedSpeedLabel;

  /// No description provided for @feedAiRecommendBadge.
  ///
  /// In en, this message translates to:
  /// **'AI Pick · {reason}'**
  String feedAiRecommendBadge(String reason);

  /// No description provided for @feedNoPlayableVideo.
  ///
  /// In en, this message translates to:
  /// **'No playable videos'**
  String get feedNoPlayableVideo;

  /// No description provided for @feedSourceSummaryAll.
  ///
  /// In en, this message translates to:
  /// **'All videos (Local + Network)'**
  String get feedSourceSummaryAll;

  /// No description provided for @feedSourceSummaryCustomEmpty.
  ///
  /// In en, this message translates to:
  /// **'Custom (none selected)'**
  String get feedSourceSummaryCustomEmpty;

  /// No description provided for @feedSourceSummaryCustomSourcesFolders.
  ///
  /// In en, this message translates to:
  /// **'Custom ({sources} sources · {folders} folders)'**
  String feedSourceSummaryCustomSourcesFolders(String sources, String folders);

  /// No description provided for @feedSourceSummaryCustomSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'Custom ({count} sources)'**
  String feedSourceSummaryCustomSelectedCount(String count);

  /// No description provided for @feedSourceSummaryCustomNames.
  ///
  /// In en, this message translates to:
  /// **'Custom: {names}'**
  String feedSourceSummaryCustomNames(String names);

  /// No description provided for @feedSourceSummaryCustomNamesMore.
  ///
  /// In en, this message translates to:
  /// **'Custom: {names} +{count} more'**
  String feedSourceSummaryCustomNamesMore(String names, String count);

  /// No description provided for @feedSourceListSeparator.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get feedSourceListSeparator;

  /// No description provided for @feedFolderRootName.
  ///
  /// In en, this message translates to:
  /// **'(Root)'**
  String get feedFolderRootName;

  /// No description provided for @feedSourceSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Feed Sources'**
  String get feedSourceSheetTitle;

  /// No description provided for @feedSourcePickHeader.
  ///
  /// In en, this message translates to:
  /// **'Sources & Folders ({selected}/{total})'**
  String feedSourcePickHeader(String selected, String total);

  /// No description provided for @feedSourceDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get feedSourceDeselectAll;

  /// No description provided for @feedSourceNoConfigured.
  ///
  /// In en, this message translates to:
  /// **'No sources configured yet. Go to Library to scan device videos or add a network source.'**
  String get feedSourceNoConfigured;

  /// No description provided for @feedSourceAllFoldersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{type} · All folders'**
  String feedSourceAllFoldersSubtitle(String type);

  /// No description provided for @feedSourceLimitedFoldersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{type} · {count} folders selected'**
  String feedSourceLimitedFoldersSubtitle(String type, String count);

  /// No description provided for @feedSourceCollapseFoldersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Collapse folders'**
  String get feedSourceCollapseFoldersTooltip;

  /// No description provided for @feedSourceExpandFoldersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Select folders from tree'**
  String get feedSourceExpandFoldersTooltip;

  /// No description provided for @feedSourceCollapseAll.
  ///
  /// In en, this message translates to:
  /// **'Collapse All'**
  String get feedSourceCollapseAll;

  /// No description provided for @feedSourceExpandAll.
  ///
  /// In en, this message translates to:
  /// **'Expand All'**
  String get feedSourceExpandAll;

  /// No description provided for @feedSourceRestoreAllFolders.
  ///
  /// In en, this message translates to:
  /// **'Restore All Folders'**
  String get feedSourceRestoreAllFolders;

  /// No description provided for @feedOptFavoriteTapToCancel.
  ///
  /// In en, this message translates to:
  /// **'Tap to remove'**
  String get feedOptFavoriteTapToCancel;

  /// No description provided for @feedOptNotFavorited.
  ///
  /// In en, this message translates to:
  /// **'Not saved'**
  String get feedOptNotFavorited;

  /// No description provided for @feedOptAiEnrichTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Analyze / Scrape Tags'**
  String get feedOptAiEnrichTitle;

  /// No description provided for @feedOptCachedDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Cached Locally · Remove Cache'**
  String get feedOptCachedDeleteTitle;

  /// No description provided for @feedOptCacheToLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Cache Locally'**
  String get feedOptCacheToLocalTitle;

  /// No description provided for @feedOptCachedBadge.
  ///
  /// In en, this message translates to:
  /// **'Cached'**
  String get feedOptCachedBadge;

  /// No description provided for @feedOptTempCleanableBadge.
  ///
  /// In en, this message translates to:
  /// **'Temporary'**
  String get feedOptTempCleanableBadge;

  /// No description provided for @feedOptDownloadedTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved to Gallery'**
  String get feedOptDownloadedTitle;

  /// No description provided for @feedOptDownloadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Saving to Gallery…'**
  String get feedOptDownloadingTitle;

  /// No description provided for @feedOptPromoteCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep Cache Permanently'**
  String get feedOptPromoteCacheTitle;

  /// No description provided for @feedOptDownloadPermanentTitle.
  ///
  /// In en, this message translates to:
  /// **'Download to Gallery (Permanent)'**
  String get feedOptDownloadPermanentTitle;

  /// No description provided for @feedOptDownloadedBadge.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get feedOptDownloadedBadge;

  /// No description provided for @feedOptDownloadingBadge.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get feedOptDownloadingBadge;

  /// No description provided for @feedOptQuickPromoteBadge.
  ///
  /// In en, this message translates to:
  /// **'Instant'**
  String get feedOptQuickPromoteBadge;

  /// No description provided for @feedOptExemptCleanBadge.
  ///
  /// In en, this message translates to:
  /// **'Protected'**
  String get feedOptExemptCleanBadge;

  /// No description provided for @feedOptVideoDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Video Details'**
  String get feedOptVideoDetailsTitle;

  /// No description provided for @feedOptVideoDetailsTrailing.
  ///
  /// In en, this message translates to:
  /// **'Codec / Res / Bitrate'**
  String get feedOptVideoDetailsTrailing;

  /// No description provided for @feedOptBrightnessTitle.
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get feedOptBrightnessTitle;

  /// No description provided for @feedOptResetDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get feedOptResetDefault;

  /// No description provided for @feedOptVolumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get feedOptVolumeTitle;

  /// No description provided for @feedOptVolumeBoostBadge.
  ///
  /// In en, this message translates to:
  /// **'{percent}% (Boost)'**
  String feedOptVolumeBoostBadge(String percent);

  /// No description provided for @feedOptVolumeBoostLabel.
  ///
  /// In en, this message translates to:
  /// **'{percent}% boost'**
  String feedOptVolumeBoostLabel(String percent);

  /// No description provided for @feedOptVideoFitTitle.
  ///
  /// In en, this message translates to:
  /// **'Aspect Ratio'**
  String get feedOptVideoFitTitle;

  /// No description provided for @feedOptVideoZoomTitle.
  ///
  /// In en, this message translates to:
  /// **'Video Zoom'**
  String get feedOptVideoZoomTitle;

  /// No description provided for @feedOptPlaybackOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback Order'**
  String get feedOptPlaybackOrderTitle;

  /// No description provided for @feedOptCastTitle.
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get feedOptCastTitle;

  /// No description provided for @feedOptCastTrailing.
  ///
  /// In en, this message translates to:
  /// **'Wireless Display'**
  String get feedOptCastTrailing;

  /// No description provided for @feedOptAudioOnlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Audio Mode'**
  String get feedOptAudioOnlyTitle;

  /// No description provided for @feedOptAudioOnlyOnTrailing.
  ///
  /// In en, this message translates to:
  /// **'On (tap to turn off)'**
  String get feedOptAudioOnlyOnTrailing;

  /// No description provided for @feedOptAudioOnlyOffTrailing.
  ///
  /// In en, this message translates to:
  /// **'Background audio'**
  String get feedOptAudioOnlyOffTrailing;

  /// No description provided for @feedOptClearScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Clean View'**
  String get feedOptClearScreenTitle;

  /// No description provided for @feedOptRotateScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Rotate Screen'**
  String get feedOptRotateScreenTitle;

  /// No description provided for @feedOptClearScreenOffTrailing.
  ///
  /// In en, this message translates to:
  /// **'Hide buttons & text'**
  String get feedOptClearScreenOffTrailing;

  /// No description provided for @feedDetailsSourceLocal.
  ///
  /// In en, this message translates to:
  /// **'Local Library'**
  String get feedDetailsSourceLocal;

  /// No description provided for @feedDetailsSourceSmb.
  ///
  /// In en, this message translates to:
  /// **'SMB Share'**
  String get feedDetailsSourceSmb;

  /// No description provided for @feedDetailsSourceWebdav.
  ///
  /// In en, this message translates to:
  /// **'WebDAV'**
  String get feedDetailsSourceWebdav;

  /// No description provided for @feedDetailsSourceNfs.
  ///
  /// In en, this message translates to:
  /// **'NFS Share'**
  String get feedDetailsSourceNfs;

  /// No description provided for @feedDetailsSourceRemoteFeed.
  ///
  /// In en, this message translates to:
  /// **'Remote Feed / Stream'**
  String get feedDetailsSourceRemoteFeed;

  /// No description provided for @feedDetailsSourceScript.
  ///
  /// In en, this message translates to:
  /// **'Extension Source'**
  String get feedDetailsSourceScript;

  /// No description provided for @feedDetailsVideoBitrate.
  ///
  /// In en, this message translates to:
  /// **'Video {rate}'**
  String feedDetailsVideoBitrate(String rate);

  /// No description provided for @feedDetailsAudioBitrate.
  ///
  /// In en, this message translates to:
  /// **'Audio {rate}'**
  String feedDetailsAudioBitrate(String rate);

  /// No description provided for @feedDetailsFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get feedDetailsFieldTitle;

  /// No description provided for @feedDetailsFieldContainer.
  ///
  /// In en, this message translates to:
  /// **'Container'**
  String get feedDetailsFieldContainer;

  /// No description provided for @feedDetailsFieldVideoCodec.
  ///
  /// In en, this message translates to:
  /// **'Video Codec'**
  String get feedDetailsFieldVideoCodec;

  /// No description provided for @feedDetailsFieldAudioCodec.
  ///
  /// In en, this message translates to:
  /// **'Audio Codec'**
  String get feedDetailsFieldAudioCodec;

  /// No description provided for @feedDetailsFieldResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get feedDetailsFieldResolution;

  /// No description provided for @feedDetailsFieldFps.
  ///
  /// In en, this message translates to:
  /// **'Frame Rate'**
  String get feedDetailsFieldFps;

  /// No description provided for @feedDetailsFieldBitrate.
  ///
  /// In en, this message translates to:
  /// **'Bitrate'**
  String get feedDetailsFieldBitrate;

  /// No description provided for @feedDetailsFieldDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get feedDetailsFieldDuration;

  /// No description provided for @feedDetailsFieldSize.
  ///
  /// In en, this message translates to:
  /// **'File Size'**
  String get feedDetailsFieldSize;

  /// No description provided for @feedDetailsFieldSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get feedDetailsFieldSource;

  /// No description provided for @feedDetailsFieldPath.
  ///
  /// In en, this message translates to:
  /// **'Path / URL'**
  String get feedDetailsFieldPath;

  /// No description provided for @feedSpeedPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback Speed'**
  String get feedSpeedPickerTitle;

  /// No description provided for @feedSpeedNormal1x.
  ///
  /// In en, this message translates to:
  /// **'1.0x Normal'**
  String get feedSpeedNormal1x;

  /// No description provided for @feedZoomRestoredToast.
  ///
  /// In en, this message translates to:
  /// **'Zoom reset'**
  String get feedZoomRestoredToast;

  /// No description provided for @feedZoomPercentToast.
  ///
  /// In en, this message translates to:
  /// **'Zoom {pct}%'**
  String feedZoomPercentToast(String pct);

  /// No description provided for @feedSpeedRestored1xToast.
  ///
  /// In en, this message translates to:
  /// **'Speed reset to 1x'**
  String get feedSpeedRestored1xToast;

  /// No description provided for @feedSpeedLocked2xToast.
  ///
  /// In en, this message translates to:
  /// **'Locked at 2x'**
  String get feedSpeedLocked2xToast;

  /// No description provided for @feedSpeedSwitchedToast.
  ///
  /// In en, this message translates to:
  /// **'Speed set to {speed}'**
  String feedSpeedSwitchedToast(String speed);

  /// No description provided for @feedZoomResetButton.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get feedZoomResetButton;

  /// No description provided for @feedDeleteReleaseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Release to Delete'**
  String get feedDeleteReleaseConfirm;

  /// No description provided for @feedDeleteSlideInHint.
  ///
  /// In en, this message translates to:
  /// **'Slide to Delete'**
  String get feedDeleteSlideInHint;

  /// No description provided for @feedSpeedReleaseRestore1x.
  ///
  /// In en, this message translates to:
  /// **'Release for 1x'**
  String get feedSpeedReleaseRestore1x;

  /// No description provided for @feedSpeedReleaseLock2x.
  ///
  /// In en, this message translates to:
  /// **'Release to lock 2x'**
  String get feedSpeedReleaseLock2x;

  /// No description provided for @feedSpeedSlideDownLock2x.
  ///
  /// In en, this message translates to:
  /// **'Slide down to lock 2x'**
  String get feedSpeedSlideDownLock2x;

  /// No description provided for @feedSpeedSlideSelectHint.
  ///
  /// In en, this message translates to:
  /// **'Slide to select · Release for {speed}'**
  String feedSpeedSlideSelectHint(String speed);

  /// No description provided for @setFavIconTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorite Icon'**
  String get setFavIconTitle;

  /// No description provided for @setFavIconBuiltinSection.
  ///
  /// In en, this message translates to:
  /// **'Built-in Icons'**
  String get setFavIconBuiltinSection;

  /// No description provided for @setFavIconCustomSection.
  ///
  /// In en, this message translates to:
  /// **'Custom Icon'**
  String get setFavIconCustomSection;

  /// No description provided for @setFavIconCustomFeatureName.
  ///
  /// In en, this message translates to:
  /// **'Custom Favorite Icon'**
  String get setFavIconCustomFeatureName;

  /// No description provided for @setFavIconCustomProDesc.
  ///
  /// In en, this message translates to:
  /// **'Importing a custom image as your favorite icon is a Pro feature. Built-in icons remain free.'**
  String get setFavIconCustomProDesc;

  /// No description provided for @setFavIconWebUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Image import is not supported in Web preview'**
  String get setFavIconWebUnsupported;

  /// No description provided for @setFavIconPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick Custom Favorite Icon'**
  String get setFavIconPickerTitle;

  /// No description provided for @setFavIconImportedSnack.
  ///
  /// In en, this message translates to:
  /// **'Custom favorite icon applied'**
  String get setFavIconImportedSnack;

  /// No description provided for @setFavIconImportRowTitle.
  ///
  /// In en, this message translates to:
  /// **'Import from Photos (PNG / JPG)'**
  String get setFavIconImportRowTitle;

  /// No description provided for @setFavIconImportSelectedSub.
  ///
  /// In en, this message translates to:
  /// **'Custom icon active · Tap to replace'**
  String get setFavIconImportSelectedSub;

  /// No description provided for @setFavIconImportEmptySub.
  ///
  /// In en, this message translates to:
  /// **'Transparent PNG recommended'**
  String get setFavIconImportEmptySub;

  /// No description provided for @setFavIconClearRestore.
  ///
  /// In en, this message translates to:
  /// **'Clear Custom Icon'**
  String get setFavIconClearRestore;

  /// No description provided for @setFavIconDisplayModeSection.
  ///
  /// In en, this message translates to:
  /// **'Display Mode'**
  String get setFavIconDisplayModeSection;

  /// No description provided for @setFavIconHiddenSub.
  ///
  /// In en, this message translates to:
  /// **'Hides the button on the player; status remains in the long-press menu and double-tap toast'**
  String get setFavIconHiddenSub;

  /// No description provided for @setGestureTitle.
  ///
  /// In en, this message translates to:
  /// **'Gestures'**
  String get setGestureTitle;

  /// No description provided for @setGesturePortraitSection.
  ///
  /// In en, this message translates to:
  /// **'Portrait Feed'**
  String get setGesturePortraitSection;

  /// No description provided for @setGestureLandscapeSection.
  ///
  /// In en, this message translates to:
  /// **'Landscape Fullscreen'**
  String get setGestureLandscapeSection;

  /// No description provided for @setGestureVerticalSection.
  ///
  /// In en, this message translates to:
  /// **'Vertical Swipes (Left / Right 1/4)'**
  String get setGestureVerticalSection;

  /// No description provided for @setGestureLeftBrightnessTitle.
  ///
  /// In en, this message translates to:
  /// **'Left Swipe for Brightness'**
  String get setGestureLeftBrightnessTitle;

  /// No description provided for @setGestureLeftBrightnessSub.
  ///
  /// In en, this message translates to:
  /// **'Swipe up/down on the left quarter (5%–100%)'**
  String get setGestureLeftBrightnessSub;

  /// No description provided for @setGestureRightVolumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Right Swipe for Volume'**
  String get setGestureRightVolumeTitle;

  /// No description provided for @setGestureRightVolumeSub.
  ///
  /// In en, this message translates to:
  /// **'Swipe up/down on the right quarter (0%–200%)'**
  String get setGestureRightVolumeSub;

  /// No description provided for @setGestureEdgeSection.
  ///
  /// In en, this message translates to:
  /// **'Edge Long-Press (Classic · Left / Right 1/4)'**
  String get setGestureEdgeSection;

  /// No description provided for @setGestureLeftEdgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Left Edge Hold'**
  String get setGestureLeftEdgeTitle;

  /// No description provided for @setGestureLeftEdgeSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Left Edge Hold Action'**
  String get setGestureLeftEdgeSheetTitle;

  /// No description provided for @setGestureRightEdgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Right Edge Hold'**
  String get setGestureRightEdgeTitle;

  /// No description provided for @setGestureRightEdgeSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Right Edge Hold Action'**
  String get setGestureRightEdgeSheetTitle;

  /// No description provided for @setGestureQuickBothVariable.
  ///
  /// In en, this message translates to:
  /// **'Both Multi-speed'**
  String get setGestureQuickBothVariable;

  /// No description provided for @setGestureQuickBothFixed2x.
  ///
  /// In en, this message translates to:
  /// **'Both Fixed 2x'**
  String get setGestureQuickBothFixed2x;

  /// No description provided for @setGestureSpeedBarSection.
  ///
  /// In en, this message translates to:
  /// **'Edge Speed Bar Style'**
  String get setGestureSpeedBarSection;

  /// No description provided for @setGestureClassicTitle.
  ///
  /// In en, this message translates to:
  /// **'Classic Swipe'**
  String get setGestureClassicTitle;

  /// No description provided for @setGestureClassicSub.
  ///
  /// In en, this message translates to:
  /// **'Tap to pause/play · Double-tap to favorite · Hold for menu'**
  String get setGestureClassicSub;

  /// No description provided for @setGestureDouyinTitle.
  ///
  /// In en, this message translates to:
  /// **'Short-Video Mode'**
  String get setGestureDouyinTitle;

  /// No description provided for @setGestureDouyinSub.
  ///
  /// In en, this message translates to:
  /// **'Tap to toggle UI · Double-tap to pause/play · Hold for speed'**
  String get setGestureDouyinSub;

  /// No description provided for @setVideoFitTitle.
  ///
  /// In en, this message translates to:
  /// **'Aspect Ratio & Scaling'**
  String get setVideoFitTitle;

  /// No description provided for @setVideoFitLandscapeSection.
  ///
  /// In en, this message translates to:
  /// **'Landscape Fullscreen (Recommended: Fill)'**
  String get setVideoFitLandscapeSection;

  /// No description provided for @setVideoFitPortraitSection.
  ///
  /// In en, this message translates to:
  /// **'Portrait Feed (Recommended: Fit)'**
  String get setVideoFitPortraitSection;

  /// No description provided for @setVideoFitContainTitle.
  ///
  /// In en, this message translates to:
  /// **'Fit (Original Ratio)'**
  String get setVideoFitContainTitle;

  /// No description provided for @setVideoFitContainSub.
  ///
  /// In en, this message translates to:
  /// **'Shows the whole frame; may add black bars'**
  String get setVideoFitContainSub;

  /// No description provided for @setVideoFitCoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Fill Screen (Crop)'**
  String get setVideoFitCoverTitle;

  /// No description provided for @setVideoFitCoverSub.
  ///
  /// In en, this message translates to:
  /// **'Scales proportionally to eliminate black bars with minor edge cropping'**
  String get setVideoFitCoverSub;

  /// No description provided for @setVideoFitFillTitle.
  ///
  /// In en, this message translates to:
  /// **'Stretch (Exact Fit)'**
  String get setVideoFitFillTitle;

  /// No description provided for @setVideoFitFillSub.
  ///
  /// In en, this message translates to:
  /// **'Fills screen without cropping; may slightly distort ratio'**
  String get setVideoFitFillSub;

  /// No description provided for @setNetFeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Feeds & WebDAV Settings'**
  String get setNetFeedTitle;

  /// No description provided for @setNetFeedSavedSnack.
  ///
  /// In en, this message translates to:
  /// **'Feed & WebDAV settings saved'**
  String get setNetFeedSavedSnack;

  /// No description provided for @setNetFeedIntro.
  ///
  /// In en, this message translates to:
  /// **'Set global default headers and refresh intervals for M3U/JSON feeds and streams. Individual sources can override these.'**
  String get setNetFeedIntro;

  /// No description provided for @setNetFeedUaLabel.
  ///
  /// In en, this message translates to:
  /// **'Default User-Agent (optional)'**
  String get setNetFeedUaLabel;

  /// No description provided for @setNetFeedRefererLabel.
  ///
  /// In en, this message translates to:
  /// **'Default Referer (optional)'**
  String get setNetFeedRefererLabel;

  /// No description provided for @setNetFeedRefreshTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Refresh Interval'**
  String get setNetFeedRefreshTitle;

  /// No description provided for @setNetFeedRefreshSub.
  ///
  /// In en, this message translates to:
  /// **'Check for updates every {hours} hours'**
  String setNetFeedRefreshSub(String hours);

  /// No description provided for @setNetFeedHoursUnit.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String setNetFeedHoursUnit(String hours);

  /// No description provided for @setNetFeedDaysUnit.
  ///
  /// In en, this message translates to:
  /// **'{days}d'**
  String setNetFeedDaysUnit(String days);

  /// No description provided for @setNetCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Network Cache'**
  String get setNetCacheTitle;

  /// No description provided for @setNetCacheThumbClearedSnack.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail cache cleared'**
  String get setNetCacheThumbClearedSnack;

  /// No description provided for @setNetCacheClearedSnack.
  ///
  /// In en, this message translates to:
  /// **'Network video cache cleared'**
  String get setNetCacheClearedSnack;

  /// No description provided for @setNetCacheStrategySheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Cache Trigger Policy'**
  String get setNetCacheStrategySheetTitle;

  /// No description provided for @setNetCacheThumbPolicySheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Network Cover Extraction'**
  String get setNetCacheThumbPolicySheetTitle;

  /// No description provided for @setNetCacheRetentionSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Cache Retention'**
  String get setNetCacheRetentionSheetTitle;

  /// No description provided for @setNetCacheThumbCapSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail Cache Limit'**
  String get setNetCacheThumbCapSheetTitle;

  /// No description provided for @setNetCacheRemoteFolderUpdatedSnack.
  ///
  /// In en, this message translates to:
  /// **'Preview subfolders updated. Rescan network library to apply.'**
  String get setNetCacheRemoteFolderUpdatedSnack;

  /// No description provided for @setNetCacheMaxSizeSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Cache Size Limit'**
  String get setNetCacheMaxSizeSheetTitle;

  /// No description provided for @setNetCacheIosLocTitle.
  ///
  /// In en, this message translates to:
  /// **'iOS Download Location'**
  String get setNetCacheIosLocTitle;

  /// No description provided for @setNetCacheStorageSection.
  ///
  /// In en, this message translates to:
  /// **'Storage & Cleanup'**
  String get setNetCacheStorageSection;

  /// No description provided for @setNetCacheUsageTitle.
  ///
  /// In en, this message translates to:
  /// **'Network Video Cache'**
  String get setNetCacheUsageTitle;

  /// No description provided for @setNetCacheUsageSub.
  ///
  /// In en, this message translates to:
  /// **'Using {size} ({count} videos) · Limit {cap}'**
  String setNetCacheUsageSub(String size, String count, String cap);

  /// No description provided for @setNetCacheTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Cache Tasks & Progress'**
  String get setNetCacheTasksTitle;

  /// No description provided for @setNetCacheTasksActive.
  ///
  /// In en, this message translates to:
  /// **'{count} active'**
  String setNetCacheTasksActive(String count);

  /// No description provided for @setNetCacheTasksViewList.
  ///
  /// In en, this message translates to:
  /// **'View List'**
  String get setNetCacheTasksViewList;

  /// No description provided for @setNetCachePolicySection.
  ///
  /// In en, this message translates to:
  /// **'Auto-Cache & Retention'**
  String get setNetCachePolicySection;

  /// No description provided for @setNetCacheStrategyTitle.
  ///
  /// In en, this message translates to:
  /// **'Cache Trigger'**
  String get setNetCacheStrategyTitle;

  /// No description provided for @setNetCacheRetentionTitle.
  ///
  /// In en, this message translates to:
  /// **'Retention Period'**
  String get setNetCacheRetentionTitle;

  /// No description provided for @setNetCacheMaxSizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Cache Limit'**
  String get setNetCacheMaxSizeTitle;

  /// No description provided for @setNetCacheThumbPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Network Cover Extraction'**
  String get setNetCacheThumbPolicyTitle;

  /// No description provided for @setNetCacheSidecarTitle.
  ///
  /// In en, this message translates to:
  /// **'Prefer NAS Preview Images'**
  String get setNetCacheSidecarTitle;

  /// No description provided for @setNetCacheSidecarSub.
  ///
  /// In en, this message translates to:
  /// **'Matches same-name images in the same folder or preview subfolders before falling back'**
  String get setNetCacheSidecarSub;

  /// No description provided for @setNetCacheRemoteFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Preview Subfolder Names'**
  String get setNetCacheRemoteFolderTitle;

  /// No description provided for @setNetCacheThumbCurrentSize.
  ///
  /// In en, this message translates to:
  /// **'Using {size}'**
  String setNetCacheThumbCurrentSize(String size);

  /// No description provided for @setNetCacheRemoteFolderDesc.
  ///
  /// In en, this message translates to:
  /// **'Comma-separated folder names. Matching JPG/PNG/WebP images in the same folder or these subfolders are used first.'**
  String get setNetCacheRemoteFolderDesc;

  /// No description provided for @setNetCacheRestoreDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset Defaults'**
  String get setNetCacheRestoreDefault;

  /// No description provided for @setPlaybackTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback & Display'**
  String get setPlaybackTitle;

  /// No description provided for @setPlaybackImmersiveSection.
  ///
  /// In en, this message translates to:
  /// **'Immersive Fullscreen'**
  String get setPlaybackImmersiveSection;

  /// No description provided for @setPlaybackImmersiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Hide Status Bar in Video'**
  String get setPlaybackImmersiveTitle;

  /// No description provided for @setPlaybackImmersiveSub.
  ///
  /// In en, this message translates to:
  /// **'Hides clock and battery while watching; swipe from top edge to peek'**
  String get setPlaybackImmersiveSub;

  /// No description provided for @setPlaybackAutoClearSection.
  ///
  /// In en, this message translates to:
  /// **'Auto-Hide UI (Classic Mode)'**
  String get setPlaybackAutoClearSection;

  /// No description provided for @setPlaybackAutoClearDesc.
  ///
  /// In en, this message translates to:
  /// **'Hides overlays and bottom tabs after inactivity in Classic mode. Tap to bring them back.'**
  String get setPlaybackAutoClearDesc;

  /// No description provided for @setPlaybackAutoClearCustomChip.
  ///
  /// In en, this message translates to:
  /// **'Custom Delay'**
  String get setPlaybackAutoClearCustomChip;

  /// No description provided for @setPlaybackAutoClearDelayLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto-hide delay'**
  String get setPlaybackAutoClearDelayLabel;

  /// No description provided for @setPlaybackAutoClearDelayHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3'**
  String get setPlaybackAutoClearDelayHint;

  /// No description provided for @setPlaybackSecondsSuffix.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get setPlaybackSecondsSuffix;

  /// No description provided for @setPlaybackAutoClearDelayHelper.
  ///
  /// In en, this message translates to:
  /// **'Range: 1–600 seconds (default 3s)'**
  String get setPlaybackAutoClearDelayHelper;

  /// No description provided for @setPlaybackHideBottomBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Hide Bottom Tabs in Feed'**
  String get setPlaybackHideBottomBarTitle;

  /// No description provided for @setPlaybackHideBottomBarSub.
  ///
  /// In en, this message translates to:
  /// **'Hides the 4 tabs inside Feed so switching videos stays steady'**
  String get setPlaybackHideBottomBarSub;

  /// No description provided for @setPlaybackBottomBarWakeLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Bottom Tabs On'**
  String get setPlaybackBottomBarWakeLabel;

  /// No description provided for @setPlaybackWakeBackOnly.
  ///
  /// In en, this message translates to:
  /// **'Back Button Only'**
  String get setPlaybackWakeBackOnly;

  /// No description provided for @setPlaybackWakeTapOrBack.
  ///
  /// In en, this message translates to:
  /// **'Tap or Back Button'**
  String get setPlaybackWakeTapOrBack;

  /// No description provided for @setPlaybackWakeBackOnlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Tapping pause/play keeps tabs hidden; press Back to reveal the 4 tabs.'**
  String get setPlaybackWakeBackOnlyDesc;

  /// No description provided for @setPlaybackWakeTapOrBackDesc.
  ///
  /// In en, this message translates to:
  /// **'Tapping to show controls or pressing Back reveals the 4 tabs.'**
  String get setPlaybackWakeTapOrBackDesc;

  /// No description provided for @setPlaybackAutoResumeSection.
  ///
  /// In en, this message translates to:
  /// **'Auto-Resume Playback'**
  String get setPlaybackAutoResumeSection;

  /// No description provided for @setPlaybackAutoResumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Resume Last Position'**
  String get setPlaybackAutoResumeTitle;

  /// No description provided for @setPlaybackAutoResumeSub.
  ///
  /// In en, this message translates to:
  /// **'Automatically jumps to where you left off'**
  String get setPlaybackAutoResumeSub;

  /// No description provided for @setPlaybackResumeMinLabel.
  ///
  /// In en, this message translates to:
  /// **'Minimum video length'**
  String get setPlaybackResumeMinLabel;

  /// No description provided for @setPlaybackMinutesSuffix.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get setPlaybackMinutesSuffix;

  /// No description provided for @setPlaybackResumeMinHelper.
  ///
  /// In en, this message translates to:
  /// **'0 = no minimum (default ≥ 3 min to skip short clips)'**
  String get setPlaybackResumeMinHelper;

  /// No description provided for @setPlaybackResumeToastTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Resume Toast'**
  String get setPlaybackResumeToastTitle;

  /// No description provided for @setPlaybackResumeToastSub.
  ///
  /// In en, this message translates to:
  /// **'Shows a brief \"Resumed at XX:XX\" hint in the bottom-right corner'**
  String get setPlaybackResumeToastSub;

  /// No description provided for @setPlaybackResumeSafeRule.
  ///
  /// In en, this message translates to:
  /// **'Safety rule: resumes only after ≥ 10s played and ≥ 15s remaining (< 95% progress).'**
  String get setPlaybackResumeSafeRule;

  /// No description provided for @setPlaybackInfoSection.
  ///
  /// In en, this message translates to:
  /// **'On-Screen Info'**
  String get setPlaybackInfoSection;

  /// No description provided for @setPlaybackResBadgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Resolution Badge'**
  String get setPlaybackResBadgeTitle;

  /// No description provided for @setPlaybackResBadgeSub.
  ///
  /// In en, this message translates to:
  /// **'Briefly shows resolution (e.g. 1920 x 1080) at the top for 3s when a video starts'**
  String get setPlaybackResBadgeSub;

  /// No description provided for @setPlaybackZoomResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Zoom Reset Button'**
  String get setPlaybackZoomResetTitle;

  /// No description provided for @setPlaybackZoomResetSub.
  ///
  /// In en, this message translates to:
  /// **'Shows a Reset button when zoomed in; two-finger tap also resets'**
  String get setPlaybackZoomResetSub;

  /// No description provided for @setPlaybackVisualSection.
  ///
  /// In en, this message translates to:
  /// **'Display & Icons'**
  String get setPlaybackVisualSection;

  /// No description provided for @setPlaybackVideoFitSub.
  ///
  /// In en, this message translates to:
  /// **'Portrait {portrait} · Landscape {landscape}'**
  String setPlaybackVideoFitSub(String portrait, String landscape);

  /// No description provided for @setUpdateCopiedUrlSnack.
  ///
  /// In en, this message translates to:
  /// **'Download link copied. Open it in your browser.'**
  String get setUpdateCopiedUrlSnack;

  /// No description provided for @setUpdateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'New Version {tag}'**
  String setUpdateAvailableTitle(String tag);

  /// No description provided for @setUpdateCurrentVersion.
  ///
  /// In en, this message translates to:
  /// **'Current: {version}{sizeSuffix}'**
  String setUpdateCurrentVersion(String version, String sizeSuffix);

  /// No description provided for @setUpdateDefaultNotes.
  ///
  /// In en, this message translates to:
  /// **'A new release is available. Install over the current app to keep your library, tags, and bookmarks.'**
  String get setUpdateDefaultNotes;

  /// No description provided for @setUpdateIgnoreBtn.
  ///
  /// In en, this message translates to:
  /// **'Ignore'**
  String get setUpdateIgnoreBtn;

  /// No description provided for @setUpdateLaterBtn.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get setUpdateLaterBtn;

  /// No description provided for @setUpdateNowBtn.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get setUpdateNowBtn;

  /// No description provided for @setUpdateCheckFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Check Failed'**
  String get setUpdateCheckFailedTitle;

  /// No description provided for @setUpdateCheckFailedBody.
  ///
  /// In en, this message translates to:
  /// **'{message}\n\nRetry later, or download from GitHub Releases / the mirror page, or from the QQ group files.'**
  String setUpdateCheckFailedBody(String message);

  /// No description provided for @setUpdateGithubDlBtn.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get setUpdateGithubDlBtn;

  /// No description provided for @setUpdateMirrorDlBtn.
  ///
  /// In en, this message translates to:
  /// **'Mirror'**
  String get setUpdateMirrorDlBtn;

  /// No description provided for @setUpdateInAppBrowserDlBtn.
  ///
  /// In en, this message translates to:
  /// **'Update in App Browser'**
  String get setUpdateInAppBrowserDlBtn;

  /// No description provided for @setUpdateExtBrowserDlBtn.
  ///
  /// In en, this message translates to:
  /// **'Update in External Browser'**
  String get setUpdateExtBrowserDlBtn;

  /// No description provided for @setUpdateMirrorLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'Fast Mirror: '**
  String get setUpdateMirrorLinkLabel;

  /// No description provided for @setUpdateInstallLaunchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not launch the system installer. Please download and install via browser.'**
  String get setUpdateInstallLaunchFailed;

  /// No description provided for @setUpdateDownloadingPct.
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get setUpdateDownloadingPct;

  /// No description provided for @setUpdateDownloadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloading {tag}'**
  String setUpdateDownloadingTitle(String tag);

  /// No description provided for @setUpdateNeedsPermTitle.
  ///
  /// In en, this message translates to:
  /// **'Install Permission Needed'**
  String get setUpdateNeedsPermTitle;

  /// No description provided for @setUpdateDlFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Download Failed'**
  String get setUpdateDlFailedTitle;

  /// No description provided for @setUpdateNeedsPermBody.
  ///
  /// In en, this message translates to:
  /// **'The APK has finished downloading.\n\nAllow AIxPlayer to install unknown apps in system settings, then tap Retry Install.'**
  String get setUpdateNeedsPermBody;

  /// No description provided for @setUpdateDlFailedBody.
  ///
  /// In en, this message translates to:
  /// **'{error}\n\nYou can also open the download page in your browser.'**
  String setUpdateDlFailedBody(String error);

  /// No description provided for @setUpdateNetworkErrorFallback.
  ///
  /// In en, this message translates to:
  /// **'Network error'**
  String get setUpdateNetworkErrorFallback;

  /// No description provided for @setUpdateRetryInstallBtn.
  ///
  /// In en, this message translates to:
  /// **'Retry Install'**
  String get setUpdateRetryInstallBtn;

  /// No description provided for @setStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Viewing Stats & Insights'**
  String get setStatsTitle;

  /// No description provided for @setStatsPeriodDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get setStatsPeriodDay;

  /// No description provided for @setStatsPeriodWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get setStatsPeriodWeek;

  /// No description provided for @setStatsPeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get setStatsPeriodMonth;

  /// No description provided for @setStatsPeriodYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get setStatsPeriodYear;

  /// No description provided for @setStatsPeriodCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get setStatsPeriodCustom;

  /// No description provided for @setStatsWindowAll.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get setStatsWindowAll;

  /// No description provided for @setStatsWindowYear.
  ///
  /// In en, this message translates to:
  /// **'{year}'**
  String setStatsWindowYear(String year);

  /// No description provided for @setStatsWindowCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom Range'**
  String get setStatsWindowCustom;

  /// No description provided for @setStatsAdvFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Advanced Date Filter'**
  String get setStatsAdvFilterTitle;

  /// No description provided for @setStatsQuickRanges.
  ///
  /// In en, this message translates to:
  /// **'Quick Ranges'**
  String get setStatsQuickRanges;

  /// No description provided for @setStatsYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get setStatsYesterday;

  /// No description provided for @setStatsLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 Days'**
  String get setStatsLast7Days;

  /// No description provided for @setStatsLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 Days'**
  String get setStatsLast30Days;

  /// No description provided for @setStatsLastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last Month'**
  String get setStatsLastMonth;

  /// No description provided for @setStatsLastYear.
  ///
  /// In en, this message translates to:
  /// **'Last Year'**
  String get setStatsLastYear;

  /// No description provided for @setStatsDatePickerHelp.
  ///
  /// In en, this message translates to:
  /// **'Select any date range'**
  String get setStatsDatePickerHelp;

  /// No description provided for @setStatsCustomRangeBtn.
  ///
  /// In en, this message translates to:
  /// **'Custom Date Range'**
  String get setStatsCustomRangeBtn;

  /// No description provided for @setStatsDurZeroMin.
  ///
  /// In en, this message translates to:
  /// **'0 min'**
  String get setStatsDurZeroMin;

  /// No description provided for @setStatsDurMin.
  ///
  /// In en, this message translates to:
  /// **'{mins} min'**
  String setStatsDurMin(String mins);

  /// No description provided for @setStatsDurHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} hr'**
  String setStatsDurHours(String hours);

  /// No description provided for @setStatsDurHoursMin.
  ///
  /// In en, this message translates to:
  /// **'{hours} hr {mins} min'**
  String setStatsDurHoursMin(String hours, String mins);

  /// No description provided for @setStatsAdvFilterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Advanced filter (custom date range)'**
  String get setStatsAdvFilterTooltip;

  /// No description provided for @setStatsPeriodHint.
  ///
  /// In en, this message translates to:
  /// **'Grouped by last watched date · Tap date for custom filter'**
  String get setStatsPeriodHint;

  /// No description provided for @setStatsHeroAllLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated Total Watch Time'**
  String get setStatsHeroAllLabel;

  /// No description provided for @setStatsHeroPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Watch Time ({period})'**
  String setStatsHeroPeriodLabel(String period);

  /// No description provided for @setStatsMetricPlays.
  ///
  /// In en, this message translates to:
  /// **'Plays'**
  String get setStatsMetricPlays;

  /// No description provided for @setStatsMetricPlaysVal.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String setStatsMetricPlaysVal(String count);

  /// No description provided for @setStatsMetricCompletion.
  ///
  /// In en, this message translates to:
  /// **'Avg. Completion'**
  String get setStatsMetricCompletion;

  /// No description provided for @setStatsMetricFavRatio.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get setStatsMetricFavRatio;

  /// No description provided for @setStatsRankTitle.
  ///
  /// In en, this message translates to:
  /// **'Top Videos (Tap to Play)'**
  String get setStatsRankTitle;

  /// No description provided for @setStatsRankRewatched.
  ///
  /// In en, this message translates to:
  /// **'Most Rewatched'**
  String get setStatsRankRewatched;

  /// No description provided for @setStatsRankLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest Watch'**
  String get setStatsRankLongest;

  /// No description provided for @setStatsRankRecent.
  ///
  /// In en, this message translates to:
  /// **'Recently Watched'**
  String get setStatsRankRecent;

  /// No description provided for @setStatsRankEmptyAll.
  ///
  /// In en, this message translates to:
  /// **'No watch history yet. Watch a few videos to see stats here.'**
  String get setStatsRankEmptyAll;

  /// No description provided for @setStatsRankEmptyPeriod.
  ///
  /// In en, this message translates to:
  /// **'No watch history in {period}'**
  String setStatsRankEmptyPeriod(String period);

  /// No description provided for @setStatsRankPlayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Top Videos'**
  String get setStatsRankPlayerTitle;

  /// No description provided for @setStatsLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Library Breakdown'**
  String get setStatsLibraryTitle;

  /// No description provided for @setStatsNetworkLibLabel.
  ///
  /// In en, this message translates to:
  /// **'Network (NAS)'**
  String get setStatsNetworkLibLabel;

  /// No description provided for @setStatsStorageVal.
  ///
  /// In en, this message translates to:
  /// **'{count} videos · {size}'**
  String setStatsStorageVal(String count, String size);

  /// No description provided for @setStatsCatRankTitle.
  ///
  /// In en, this message translates to:
  /// **'Top Categories'**
  String get setStatsCatRankTitle;

  /// No description provided for @setStatsCatRankSub.
  ///
  /// In en, this message translates to:
  /// **'Weighted by play count, completion rate, and favorites'**
  String get setStatsCatRankSub;

  /// No description provided for @setStatsCatRankEmpty.
  ///
  /// In en, this message translates to:
  /// **'Not enough watch and category data yet'**
  String get setStatsCatRankEmpty;

  /// No description provided for @setStatsCatMatchPct.
  ///
  /// In en, this message translates to:
  /// **'{pct}% match'**
  String setStatsCatMatchPct(String pct);

  /// No description provided for @setStatsTagRankTitle.
  ///
  /// In en, this message translates to:
  /// **'Top 8 Tags'**
  String get setStatsTagRankTitle;

  /// No description provided for @setStatsTagRankEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tagged watch history yet'**
  String get setStatsTagRankEmpty;

  /// No description provided for @setStatsTagCount.
  ///
  /// In en, this message translates to:
  /// **'#{tag} ({count})'**
  String setStatsTagCount(String tag, String count);

  /// No description provided for @setStatsUngrouped.
  ///
  /// In en, this message translates to:
  /// **'Ungrouped'**
  String get setStatsUngrouped;

  /// No description provided for @setStatsRowMeta.
  ///
  /// In en, this message translates to:
  /// **'{plays} plays · {watch} · {completion}% done · {size}'**
  String setStatsRowMeta(
    String plays,
    String watch,
    String completion,
    String size,
  );

  /// No description provided for @setPinSaveFailedSnack.
  ///
  /// In en, this message translates to:
  /// **'Failed to save PIN. Check secure storage permissions.'**
  String get setPinSaveFailedSnack;

  /// No description provided for @setPinSavedSnack.
  ///
  /// In en, this message translates to:
  /// **'PIN encrypted and App Lock enabled'**
  String get setPinSavedSnack;

  /// No description provided for @setLlmTestingStatus.
  ///
  /// In en, this message translates to:
  /// **'Testing connection…'**
  String get setLlmTestingStatus;

  /// No description provided for @setUpdateUpToDateSnack.
  ///
  /// In en, this message translates to:
  /// **'You\'re up to date ({version})'**
  String setUpdateUpToDateSnack(String version);

  /// No description provided for @setUpdateNetworkRetryFallback.
  ///
  /// In en, this message translates to:
  /// **'Network error. Please retry later.'**
  String get setUpdateNetworkRetryFallback;

  /// No description provided for @setLangSectionTop20.
  ///
  /// In en, this message translates to:
  /// **'Popular Languages (Top 20 · Refined)'**
  String get setLangSectionTop20;

  /// No description provided for @setLangSectionExtended.
  ///
  /// In en, this message translates to:
  /// **'More Languages (Extended)'**
  String get setLangSectionExtended;

  /// No description provided for @setGestureShortClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get setGestureShortClassic;

  /// No description provided for @setGestureShortDouyin.
  ///
  /// In en, this message translates to:
  /// **'Short-Video'**
  String get setGestureShortDouyin;

  /// No description provided for @setStartupTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Startup Tab'**
  String get setStartupTabTitle;

  /// No description provided for @setStartupTabSub.
  ///
  /// In en, this message translates to:
  /// **'Default tab on launch: {tab}'**
  String setStartupTabSub(String tab);

  /// No description provided for @setFeedSourceAllSummary.
  ///
  /// In en, this message translates to:
  /// **'All videos (Local + Network)'**
  String get setFeedSourceAllSummary;

  /// No description provided for @setFeedSourceCustomEmpty.
  ///
  /// In en, this message translates to:
  /// **'Custom (none selected)'**
  String get setFeedSourceCustomEmpty;

  /// No description provided for @setFeedSourceCustomFolders.
  ///
  /// In en, this message translates to:
  /// **'Custom ({sources} sources · {folders} folders)'**
  String setFeedSourceCustomFolders(String sources, String folders);

  /// No description provided for @setFeedSourceCustomCount.
  ///
  /// In en, this message translates to:
  /// **'Custom ({sources} sources)'**
  String setFeedSourceCustomCount(String sources);

  /// No description provided for @setFeedSourceCustomNames.
  ///
  /// In en, this message translates to:
  /// **'Custom: {names}'**
  String setFeedSourceCustomNames(String names);

  /// No description provided for @setFeedSourceCustomNamesMore.
  ///
  /// In en, this message translates to:
  /// **'Custom: {names} +{count} more'**
  String setFeedSourceCustomNamesMore(String names, String count);

  /// No description provided for @setAiHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Supported Protocols & Models'**
  String get setAiHelpTitle;

  /// No description provided for @setAiHelpS1Title.
  ///
  /// In en, this message translates to:
  /// **'1. API Protocol'**
  String get setAiHelpS1Title;

  /// No description provided for @setAiHelpS1Body.
  ///
  /// In en, this message translates to:
  /// **'Uses OpenAI-compatible Chat Completions:\n• Test: GET <Base URL>/models\n• Analyze / Search / Picks: POST <Base URL>/chat/completions\n• Auth: Authorization: Bearer <API Key> (optional for local servers)'**
  String get setAiHelpS1Body;

  /// No description provided for @setAiHelpS2Title.
  ///
  /// In en, this message translates to:
  /// **'2. Model Requirement (Important)'**
  String get setAiHelpS2Title;

  /// No description provided for @setAiHelpS2Body.
  ///
  /// In en, this message translates to:
  /// **'Frame analysis sends image_url (data:image/jpeg;base64,...), so a vision/multimodal model is required. Text-only models work only for semantic search and recommendations.'**
  String get setAiHelpS2Body;

  /// No description provided for @setAiHelpS3Title.
  ///
  /// In en, this message translates to:
  /// **'3. Example Base URLs'**
  String get setAiHelpS3Title;

  /// No description provided for @setAiHelpS3Body.
  ///
  /// In en, this message translates to:
  /// **'• Ollama (local/LAN): http://192.168.1.100:11434/v1\n  Vision models: qwen2.5-vl:7b, gemma3\n• LM Studio: http://192.168.1.100:1234/v1\n• Google AI Studio (Gemini compatible):\n  https://generativelanguage.googleapis.com/v1beta/openai\n• Other compatible APIs (vLLM, OpenAI, OpenRouter, etc.): enter a Base URL ending in /v1, API key, and vision model ID.'**
  String get setAiHelpS3Body;

  /// No description provided for @setAiHelpS4Title.
  ///
  /// In en, this message translates to:
  /// **'4. Privacy'**
  String get setAiHelpS4Title;

  /// No description provided for @setAiHelpS4Body.
  ///
  /// In en, this message translates to:
  /// **'Frames and metadata are sent only when you trigger AI analysis, search, or recommendations. LAN endpoints never send data to the public internet.'**
  String get setAiHelpS4Body;

  /// No description provided for @setThemeLockedFeatureName.
  ///
  /// In en, this message translates to:
  /// **'{name} Theme'**
  String setThemeLockedFeatureName(String name);

  /// No description provided for @setThemeLockedProDesc.
  ///
  /// In en, this message translates to:
  /// **'Free tier includes 3 themes (iOS Dark, iOS Light, Aurora Cyan). The other 7 curated themes are unlocked with Pro.'**
  String get setThemeLockedProDesc;

  /// No description provided for @setSectionAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get setSectionAdvanced;

  /// No description provided for @setAutoPlayEnterFeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Play on Feed Entry'**
  String get setAutoPlayEnterFeedTitle;

  /// No description provided for @setAutoPlayEnterFeedSub.
  ///
  /// In en, this message translates to:
  /// **'When off, Feed stays paused when opened so audio doesn\'t play unexpectedly'**
  String get setAutoPlayEnterFeedSub;

  /// No description provided for @setFeedSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Feed Sources'**
  String get setFeedSourceTitle;

  /// No description provided for @setGestureEntrySub.
  ///
  /// In en, this message translates to:
  /// **'Portrait {portrait} · Landscape {landscape}'**
  String setGestureEntrySub(String portrait, String landscape);

  /// No description provided for @setPlaybackImmersivePrefix.
  ///
  /// In en, this message translates to:
  /// **'Immersive · '**
  String get setPlaybackImmersivePrefix;

  /// No description provided for @setPlaybackClearPrefix.
  ///
  /// In en, this message translates to:
  /// **'Hide {label}'**
  String setPlaybackClearPrefix(String label);

  /// No description provided for @setPlaybackResumeMinShort.
  ///
  /// In en, this message translates to:
  /// **'Resume ≥{min}m'**
  String setPlaybackResumeMinShort(String min);

  /// No description provided for @setPlaybackResumeAnyShort.
  ///
  /// In en, this message translates to:
  /// **'Resume any'**
  String get setPlaybackResumeAnyShort;

  /// No description provided for @setPlaybackResumeOffShort.
  ///
  /// In en, this message translates to:
  /// **'Resume off'**
  String get setPlaybackResumeOffShort;

  /// No description provided for @setNetCacheEntrySub.
  ///
  /// In en, this message translates to:
  /// **'Using {size} · {strategy} · {retention}'**
  String setNetCacheEntrySub(String size, String strategy, String retention);

  /// No description provided for @setSectionNetworkSources.
  ///
  /// In en, this message translates to:
  /// **'Network Sources & Scripts'**
  String get setSectionNetworkSources;

  /// No description provided for @setNetFeedEntrySub.
  ///
  /// In en, this message translates to:
  /// **'M3U/JSON default headers · refresh every {hours}h'**
  String setNetFeedEntrySub(String hours);

  /// No description provided for @setSectionStats.
  ///
  /// In en, this message translates to:
  /// **'Stats & Preferences'**
  String get setSectionStats;

  /// No description provided for @setStatsEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Viewing Stats Report'**
  String get setStatsEntryTitle;

  /// No description provided for @setStatsEntrySub.
  ///
  /// In en, this message translates to:
  /// **'Watch time, completion rate, top categories & tags'**
  String get setStatsEntrySub;

  /// No description provided for @setStatsProFeatureName.
  ///
  /// In en, this message translates to:
  /// **'Viewing Stats Report'**
  String get setStatsProFeatureName;

  /// No description provided for @setStatsProDesc.
  ///
  /// In en, this message translates to:
  /// **'Total watch time, preference rankings, and library analytics are unlocked with Pro.'**
  String get setStatsProDesc;

  /// No description provided for @setAiHelpEntrySub.
  ///
  /// In en, this message translates to:
  /// **'OpenAI-compatible protocols, vision requirements & URL examples'**
  String get setAiHelpEntrySub;

  /// No description provided for @setAiModelLabel.
  ///
  /// In en, this message translates to:
  /// **'Model Name'**
  String get setAiModelLabel;

  /// No description provided for @setAiApiKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'API Key (optional)'**
  String get setAiApiKeyLabel;

  /// No description provided for @setAiTmdbKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'TMDB API Key (optional · posters & tags)'**
  String get setAiTmdbKeyLabel;

  /// No description provided for @setAiTmdbKeyHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to prefer local .nfo, falling back to AI analysis'**
  String get setAiTmdbKeyHint;

  /// No description provided for @setAiStrategyTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Tagging Policy'**
  String get setAiStrategyTitle;

  /// No description provided for @setAiCategoryMgrTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories & Tags'**
  String get setAiCategoryMgrTitle;

  /// No description provided for @setAiCategoryMgrSub.
  ///
  /// In en, this message translates to:
  /// **'{cats} categories · {tags} AI tags (batch create supported)'**
  String setAiCategoryMgrSub(String cats, String tags);

  /// No description provided for @setSectionCommunityPro.
  ///
  /// In en, this message translates to:
  /// **'Community & Pro License'**
  String get setSectionCommunityPro;

  /// No description provided for @setProActivatedTileTitle.
  ///
  /// In en, this message translates to:
  /// **'AIxPlayer Pro · Active'**
  String get setProActivatedTileTitle;

  /// No description provided for @setProActivateTileTitle.
  ///
  /// In en, this message translates to:
  /// **'Activate AIxPlayer Pro'**
  String get setProActivateTileTitle;

  /// No description provided for @setProActivatedTileSub.
  ///
  /// In en, this message translates to:
  /// **'{tier} (ID {id})'**
  String setProActivatedTileSub(String tier, String id);

  /// No description provided for @setProActivateTileSub.
  ///
  /// In en, this message translates to:
  /// **'Enter offline key (AIX-...) to unlock all Pro features'**
  String get setProActivateTileSub;

  /// No description provided for @setQqGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'AIxPlayer QQ Group'**
  String get setQqGroupTitle;

  /// No description provided for @setQqGroupSub.
  ///
  /// In en, this message translates to:
  /// **'Group: {group} (support · chat · feedback · custom requests)'**
  String setQqGroupSub(String group);

  /// No description provided for @setVersionLoading.
  ///
  /// In en, this message translates to:
  /// **'Reading version…'**
  String get setVersionLoading;

  /// No description provided for @setLicenseProLabel.
  ///
  /// In en, this message translates to:
  /// **'Pro ({tier})'**
  String setLicenseProLabel(String tier);

  /// No description provided for @setLicenseProDebug.
  ///
  /// In en, this message translates to:
  /// **'Pro (Debug)'**
  String get setLicenseProDebug;

  /// No description provided for @setLicenseFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get setLicenseFree;

  /// No description provided for @setAppVersionTitle.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get setAppVersionTitle;

  /// No description provided for @setVersionCopiedSnack.
  ///
  /// In en, this message translates to:
  /// **'Copied version and environment info'**
  String get setVersionCopiedSnack;

  /// No description provided for @setCheckUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get setCheckUpdateTitle;

  /// No description provided for @setCheckUpdateChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking for latest release…'**
  String get setCheckUpdateChecking;

  /// No description provided for @setCheckUpdateIdle.
  ///
  /// In en, this message translates to:
  /// **'Background checks stay silent; manual checks notify'**
  String get setCheckUpdateIdle;

  /// No description provided for @setPinDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Privacy PIN'**
  String get setPinDialogTitle;

  /// No description provided for @setPinDialogLabel.
  ///
  /// In en, this message translates to:
  /// **'Enter 4–6 digits'**
  String get setPinDialogLabel;

  /// No description provided for @setPinDialogMinErr.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 4 digits'**
  String get setPinDialogMinErr;

  /// No description provided for @libSizeFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get libSizeFilterLabel;

  /// No description provided for @libSizeUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get libSizeUnlimited;

  /// No description provided for @libSizeFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter by File Size'**
  String get libSizeFilterTitle;

  /// No description provided for @libSizeRangeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid range'**
  String get libSizeRangeInvalid;

  /// No description provided for @libSizeMatchedCount.
  ///
  /// In en, this message translates to:
  /// **'{matched} / {total} matched'**
  String libSizeMatchedCount(String matched, String total);

  /// No description provided for @libSizeQuickRanges.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get libSizeQuickRanges;

  /// No description provided for @libSizeDragToAdjust.
  ///
  /// In en, this message translates to:
  /// **'Drag to adjust'**
  String get libSizeDragToAdjust;

  /// No description provided for @libSizeNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get libSizeNoLimit;

  /// No description provided for @libSizeExactInputHint.
  ///
  /// In en, this message translates to:
  /// **'Exact value (blank = unlimited)'**
  String get libSizeExactInputHint;

  /// No description provided for @libSizeMin.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get libSizeMin;

  /// No description provided for @libSizeMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get libSizeMax;

  /// No description provided for @libSizeMinGreaterThanMax.
  ///
  /// In en, this message translates to:
  /// **'Min cannot exceed Max'**
  String get libSizeMinGreaterThanMax;

  /// No description provided for @libSizeIncludeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Include unknown sizes'**
  String get libSizeIncludeUnknown;

  /// No description provided for @libSizeIncludeUnknownSub.
  ///
  /// In en, this message translates to:
  /// **'Keep items with reported size 0 when filtering'**
  String get libSizeIncludeUnknownSub;

  /// No description provided for @libSizeApplyMatched.
  ///
  /// In en, this message translates to:
  /// **'Apply ({matched})'**
  String libSizeApplyMatched(String matched);

  /// No description provided for @libSizeApplyUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Apply (Any)'**
  String get libSizeApplyUnlimited;

  /// No description provided for @libColdExportLine.
  ///
  /// In en, this message translates to:
  /// **'{path}  # {size} | {count} plays'**
  String libColdExportLine(String path, String size, String count);

  /// No description provided for @libColdExportCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied {count} paths for H.265 transcoding'**
  String libColdExportCopied(String count);

  /// No description provided for @libColdConfirmMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to Trash?'**
  String get libColdConfirmMoveTitle;

  /// No description provided for @libColdConfirmMoveBody.
  ///
  /// In en, this message translates to:
  /// **'{count} videos selected ({size}).\nYou can still restore them from Trash. Continue?'**
  String libColdConfirmMoveBody(String count, String size);

  /// No description provided for @libColdConfirmMoveBtn.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get libColdConfirmMoveBtn;

  /// No description provided for @libColdConfirmEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty Trash?'**
  String get libColdConfirmEmptyTitle;

  /// No description provided for @libColdConfirmEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'All videos in Trash will be permanently deleted. This cannot be undone.'**
  String get libColdConfirmEmptyBody;

  /// No description provided for @libColdEmptyConfirmBtn.
  ///
  /// In en, this message translates to:
  /// **'Empty Forever'**
  String get libColdEmptyConfirmBtn;

  /// No description provided for @libColdSelectedSummary.
  ///
  /// In en, this message translates to:
  /// **'{selected} / {total} selected ({size})'**
  String libColdSelectedSummary(String selected, String total, String size);

  /// No description provided for @libColdEmptyState.
  ///
  /// In en, this message translates to:
  /// **'No large unwatched videos found. Storage looks great!'**
  String get libColdEmptyState;

  /// No description provided for @libColdItemSub.
  ///
  /// In en, this message translates to:
  /// **'{size} · {count} plays · {path}'**
  String libColdItemSub(String size, String count, String path);

  /// No description provided for @libDupNoneFound.
  ///
  /// In en, this message translates to:
  /// **'No duplicates found'**
  String get libDupNoneFound;

  /// No description provided for @libDupSummary.
  ///
  /// In en, this message translates to:
  /// **'{exact} exact groups (save {reclaim}) · {suspected} similar'**
  String libDupSummary(String exact, String reclaim, String suspected);

  /// No description provided for @libDupSelectExtras.
  ///
  /// In en, this message translates to:
  /// **'Select Extras'**
  String get libDupSelectExtras;

  /// No description provided for @libDupEmptyState.
  ///
  /// In en, this message translates to:
  /// **'Nice! No duplicate videos detected.'**
  String get libDupEmptyState;

  /// No description provided for @libDupExactBadge.
  ///
  /// In en, this message translates to:
  /// **'Exact'**
  String get libDupExactBadge;

  /// No description provided for @libDupSuspectedBadge.
  ///
  /// In en, this message translates to:
  /// **'Similar'**
  String get libDupSuspectedBadge;

  /// No description provided for @libDupGroupMeta.
  ///
  /// In en, this message translates to:
  /// **'{reason} · {count} copies'**
  String libDupGroupMeta(String reason, String count);

  /// No description provided for @libDupRecommendedKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get libDupRecommendedKeep;

  /// No description provided for @libDupItemSub.
  ///
  /// In en, this message translates to:
  /// **'{size} · {count} plays · {path}'**
  String libDupItemSub(String size, String count, String path);

  /// No description provided for @libCleanupAssistantTitle.
  ///
  /// In en, this message translates to:
  /// **'Storage Cleanup'**
  String get libCleanupAssistantTitle;

  /// No description provided for @libColdEmptyTrashBtn.
  ///
  /// In en, this message translates to:
  /// **'Empty Trash'**
  String get libColdEmptyTrashBtn;

  /// No description provided for @libCleanupTabCold.
  ///
  /// In en, this message translates to:
  /// **'Cold Large ({count})'**
  String libCleanupTabCold(String count);

  /// No description provided for @libCleanupTabDup.
  ///
  /// In en, this message translates to:
  /// **'Duplicates ({count})'**
  String libCleanupTabDup(String count);

  /// No description provided for @libColdExportBtn.
  ///
  /// In en, this message translates to:
  /// **'Export List'**
  String get libColdExportBtn;

  /// No description provided for @libCleanupMoveToTrashBtn.
  ///
  /// In en, this message translates to:
  /// **'Trash ({count})'**
  String libCleanupMoveToTrashBtn(String count);

  /// No description provided for @libFolderGoUp.
  ///
  /// In en, this message translates to:
  /// **'Up One Level'**
  String get libFolderGoUp;

  /// No description provided for @libFolderSubInfoWithSubs.
  ///
  /// In en, this message translates to:
  /// **'{videos} videos · {subs} folders · {size}'**
  String libFolderSubInfoWithSubs(String videos, String subs, String size);

  /// No description provided for @libFolderSubInfo.
  ///
  /// In en, this message translates to:
  /// **'{videos} videos · {size}'**
  String libFolderSubInfo(String videos, String size);

  /// No description provided for @libFolderAppOnlyBadge.
  ///
  /// In en, this message translates to:
  /// **'App Only'**
  String get libFolderAppOnlyBadge;

  /// No description provided for @libFolderActions.
  ///
  /// In en, this message translates to:
  /// **'Folder Actions'**
  String get libFolderActions;

  /// No description provided for @libFolderOpen.
  ///
  /// In en, this message translates to:
  /// **'Open Folder'**
  String get libFolderOpen;

  /// No description provided for @libFolderPlayAll.
  ///
  /// In en, this message translates to:
  /// **'Play All in Folder'**
  String get libFolderPlayAll;

  /// No description provided for @libFolderUnhideMenu.
  ///
  /// In en, this message translates to:
  /// **'Unhide (Show in Gallery)'**
  String get libFolderUnhideMenu;

  /// No description provided for @libFolderHideMenu.
  ///
  /// In en, this message translates to:
  /// **'Lock & Hide (App Only)'**
  String get libFolderHideMenu;

  /// No description provided for @libAiSearchEx1.
  ///
  /// In en, this message translates to:
  /// **'Favorites I watched recently'**
  String get libAiSearchEx1;

  /// No description provided for @libAiSearchEx2.
  ///
  /// In en, this message translates to:
  /// **'Sci-fi or action over 10 min'**
  String get libAiSearchEx2;

  /// No description provided for @libAiSearchEx3.
  ///
  /// In en, this message translates to:
  /// **'Funny NAS clips for lunch'**
  String get libAiSearchEx3;

  /// No description provided for @libAiSearchEx4.
  ///
  /// In en, this message translates to:
  /// **'HD beach or travel videos'**
  String get libAiSearchEx4;

  /// No description provided for @libAiSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'AI search failed: {error}'**
  String libAiSearchFailed(String error);

  /// No description provided for @libAiSearchAllIndexed.
  ///
  /// In en, this message translates to:
  /// **'All videos in scope are indexed'**
  String get libAiSearchAllIndexed;

  /// No description provided for @libAiSearchBackfillDone.
  ///
  /// In en, this message translates to:
  /// **'Indexed {count} videos'**
  String libAiSearchBackfillDone(String count);

  /// No description provided for @libAiSearchBackfillInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Indexing interrupted: {error}'**
  String libAiSearchBackfillInterrupted(String error);

  /// No description provided for @libAiSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Semantic Search'**
  String get libAiSearchTitle;

  /// No description provided for @libAiSearchPlayAll.
  ///
  /// In en, this message translates to:
  /// **'Play ({count})'**
  String libAiSearchPlayAll(String count);

  /// No description provided for @libAiSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Describe what you want to watch…'**
  String get libAiSearchHint;

  /// No description provided for @libAiSearchSubmit.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get libAiSearchSubmit;

  /// No description provided for @libAiSearchScopeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get libAiSearchScopeAll;

  /// No description provided for @libAiSearchScopeLocal.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get libAiSearchScopeLocal;

  /// No description provided for @libAiSearchScopeNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network (NAS)'**
  String get libAiSearchScopeNetwork;

  /// No description provided for @libAiSearchTryLabel.
  ///
  /// In en, this message translates to:
  /// **'Try asking:'**
  String get libAiSearchTryLabel;

  /// No description provided for @libAiSearchIntentLlm.
  ///
  /// In en, this message translates to:
  /// **'AI intent · {count} matches'**
  String libAiSearchIntentLlm(String count);

  /// No description provided for @libAiSearchIntentOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline intent · {count} matches'**
  String libAiSearchIntentOffline(String count);

  /// No description provided for @libAiSearchBackfilling.
  ///
  /// In en, this message translates to:
  /// **'Indexing silently ({done}/{total})…'**
  String libAiSearchBackfilling(String done, String total);

  /// No description provided for @libAiSearchUnindexedHint.
  ///
  /// In en, this message translates to:
  /// **'{count} videos have no summary/tag index yet'**
  String libAiSearchUnindexedHint(String count);

  /// No description provided for @libAiSearchBackfillBtn.
  ///
  /// In en, this message translates to:
  /// **'Index Next 10'**
  String get libAiSearchBackfillBtn;

  /// No description provided for @libAiSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matches found. Try rephrasing or index more videos.'**
  String get libAiSearchEmpty;

  /// No description provided for @libBadgeLocal.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get libBadgeLocal;

  /// No description provided for @libCachePromoteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved permanently to {dest}'**
  String libCachePromoteSuccess(String dest);

  /// No description provided for @libCachePromoteFailed.
  ///
  /// In en, this message translates to:
  /// **'Save failed. Cached file may be missing.'**
  String get libCachePromoteFailed;

  /// No description provided for @libCacheTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloads & Cache'**
  String get libCacheTasksTitle;

  /// No description provided for @libCacheClearFinished.
  ///
  /// In en, this message translates to:
  /// **'Clear Finished'**
  String get libCacheClearFinished;

  /// No description provided for @libCacheTabDownloadsActive.
  ///
  /// In en, this message translates to:
  /// **'Downloads ({total}) · {active} active'**
  String libCacheTabDownloadsActive(String total, String active);

  /// No description provided for @libCacheTabDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads ({total})'**
  String libCacheTabDownloads(String total);

  /// No description provided for @libCacheTabCachesActive.
  ///
  /// In en, this message translates to:
  /// **'Cache ({total}) · {active} active'**
  String libCacheTabCachesActive(String total, String active);

  /// No description provided for @libCacheTabCaches.
  ///
  /// In en, this message translates to:
  /// **'Cache ({total})'**
  String libCacheTabCaches(String total);

  /// No description provided for @libCountAll.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String libCountAll(String count);

  /// No description provided for @libCacheFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active ({count})'**
  String libCacheFilterActive(String count);

  /// No description provided for @libCacheFilterCompleted.
  ///
  /// In en, this message translates to:
  /// **'Done ({count})'**
  String libCacheFilterCompleted(String count);

  /// No description provided for @libCacheEmptyDownloadsAll.
  ///
  /// In en, this message translates to:
  /// **'No permanent downloads yet\nSaved to Movies/AIxPlayer and exempt from cache cleanup'**
  String get libCacheEmptyDownloadsAll;

  /// No description provided for @libCacheEmptyDownloadsActive.
  ///
  /// In en, this message translates to:
  /// **'No active downloads'**
  String get libCacheEmptyDownloadsActive;

  /// No description provided for @libCacheEmptyDownloadsCompleted.
  ///
  /// In en, this message translates to:
  /// **'No completed downloads'**
  String get libCacheEmptyDownloadsCompleted;

  /// No description provided for @libCacheEmptyCachesAll.
  ///
  /// In en, this message translates to:
  /// **'No temporary caches yet\nPlay a network video or tap Cache Locally to see progress'**
  String get libCacheEmptyCachesAll;

  /// No description provided for @libCacheEmptyCachesActive.
  ///
  /// In en, this message translates to:
  /// **'No active cache tasks'**
  String get libCacheEmptyCachesActive;

  /// No description provided for @libCacheEmptyCachesCompleted.
  ///
  /// In en, this message translates to:
  /// **'No completed cache tasks'**
  String get libCacheEmptyCachesCompleted;

  /// No description provided for @libCacheStatusQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued…'**
  String get libCacheStatusQueued;

  /// No description provided for @libCacheStatusDownloadingUnknown.
  ///
  /// In en, this message translates to:
  /// **'Downloaded {received}…'**
  String libCacheStatusDownloadingUnknown(String received);

  /// No description provided for @libCacheStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused · {received} / {total} · {pct}%'**
  String libCacheStatusPaused(String received, String total, String pct);

  /// No description provided for @libCacheStatusPausedUnknown.
  ///
  /// In en, this message translates to:
  /// **'Paused · {received}'**
  String libCacheStatusPausedUnknown(String received);

  /// No description provided for @libCacheStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Done · {received}'**
  String libCacheStatusCompleted(String received);

  /// No description provided for @libCacheStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get libCacheStatusCancelled;

  /// No description provided for @libCacheStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed: {error}'**
  String libCacheStatusFailed(String error);

  /// No description provided for @libCacheUnknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get libCacheUnknownError;

  /// No description provided for @libCacheTooltipPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get libCacheTooltipPause;

  /// No description provided for @libCacheTooltipResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get libCacheTooltipResume;

  /// No description provided for @libCacheTooltipCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get libCacheTooltipCancel;

  /// No description provided for @libCacheTooltipDeleteTask.
  ///
  /// In en, this message translates to:
  /// **'Remove Task'**
  String get libCacheTooltipDeleteTask;

  /// No description provided for @libCacheTooltipPromote.
  ///
  /// In en, this message translates to:
  /// **'Save Permanently'**
  String get libCacheTooltipPromote;

  /// No description provided for @libCacheTooltipPlayDownload.
  ///
  /// In en, this message translates to:
  /// **'Play Download'**
  String get libCacheTooltipPlayDownload;

  /// No description provided for @libCacheTooltipPlayCache.
  ///
  /// In en, this message translates to:
  /// **'Play Cache'**
  String get libCacheTooltipPlayCache;

  /// No description provided for @libTagBatchCreateCatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Batch Create Categories'**
  String get libTagBatchCreateCatsTitle;

  /// No description provided for @libTagBatchCreateCatsSub.
  ///
  /// In en, this message translates to:
  /// **'Separate with newlines or commas to create multiple categories at once:'**
  String get libTagBatchCreateCatsSub;

  /// No description provided for @libTagBatchCreateCatsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Genre, Style, Cast\nor one per line'**
  String get libTagBatchCreateCatsHint;

  /// No description provided for @libTagCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get libTagCreateAction;

  /// No description provided for @libTagBatchCreatedCatsSnack.
  ///
  /// In en, this message translates to:
  /// **'Created {count} categories'**
  String libTagBatchCreatedCatsSnack(String count);

  /// No description provided for @libTagBatchAddToCatTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Tags to \"{category}\"'**
  String libTagBatchAddToCatTitle(String category);

  /// No description provided for @libTagBatchAddToCatSub.
  ///
  /// In en, this message translates to:
  /// **'Separate with commas, #, or newlines (tags in other categories will move here):'**
  String get libTagBatchAddToCatSub;

  /// No description provided for @libTagBatchAddToCatHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Action, Sci-Fi, Mystery\nor #Drama #HD'**
  String get libTagBatchAddToCatHint;

  /// No description provided for @libTagBatchAddedToCatSnack.
  ///
  /// In en, this message translates to:
  /// **'Added {count} tags to \"{category}\"'**
  String libTagBatchAddedToCatSnack(String count, String category);

  /// No description provided for @libTagRenameCatTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename Category'**
  String get libTagRenameCatTitle;

  /// No description provided for @libTagCatNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get libTagCatNameLabel;

  /// No description provided for @libTagPickColorTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick Color for \"{category}\"'**
  String libTagPickColorTitle(String category);

  /// No description provided for @libTagApplyTplTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply Template'**
  String get libTagApplyTplTitle;

  /// No description provided for @libTagAiGenTplBtn.
  ///
  /// In en, this message translates to:
  /// **'AI Generate'**
  String get libTagAiGenTplBtn;

  /// No description provided for @libTagTplMergeTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge with existing (Recommended)'**
  String get libTagTplMergeTitle;

  /// No description provided for @libTagTplMergeOnSub.
  ///
  /// In en, this message translates to:
  /// **'Keeps current categories and tags; adds only missing ones'**
  String get libTagTplMergeOnSub;

  /// No description provided for @libTagTplMergeOffSub.
  ///
  /// In en, this message translates to:
  /// **'Replaces current custom categories with the selected template'**
  String get libTagTplMergeOffSub;

  /// No description provided for @libTagTplAppliedSnack.
  ///
  /// In en, this message translates to:
  /// **'Applied \"{title}\" template'**
  String libTagTplAppliedSnack(String title);

  /// No description provided for @libTagTplApplyBtn.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get libTagTplApplyBtn;

  /// No description provided for @libTagAiGenTplProName.
  ///
  /// In en, this message translates to:
  /// **'AI Category Template Generator'**
  String get libTagAiGenTplProName;

  /// No description provided for @libTagAiGenTplProDesc.
  ///
  /// In en, this message translates to:
  /// **'Generating category templates from your library with AI is a Pro feature. Built-in templates remain free.'**
  String get libTagAiGenTplProDesc;

  /// No description provided for @libTagAiGenTplDoneSnack.
  ///
  /// In en, this message translates to:
  /// **'Generated and merged {count} categories'**
  String libTagAiGenTplDoneSnack(String count);

  /// No description provided for @libTagNeedAtLeastOneCat.
  ///
  /// In en, this message translates to:
  /// **'Create at least one category first'**
  String get libTagNeedAtLeastOneCat;

  /// No description provided for @libTagMoveSelectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Move {count} Selected Tags To'**
  String libTagMoveSelectedTitle(String count);

  /// No description provided for @libTagCatExistingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} tags'**
  String libTagCatExistingCount(String count);

  /// No description provided for @libTagMovedCountSnack.
  ///
  /// In en, this message translates to:
  /// **'Moved {count} tags'**
  String libTagMovedCountSnack(String count);

  /// No description provided for @libTagNeedTwoToMerge.
  ///
  /// In en, this message translates to:
  /// **'Select at least 2 tags to merge'**
  String get libTagNeedTwoToMerge;

  /// No description provided for @libTagMergedSnack.
  ///
  /// In en, this message translates to:
  /// **'Merged {count} tags into #{target}'**
  String libTagMergedSnack(String count, String target);

  /// No description provided for @libTagBatchDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Selected Tags?'**
  String get libTagBatchDeleteTitle;

  /// No description provided for @libTagBatchDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Removes {count} tags from categories and all videos (video files are not deleted).'**
  String libTagBatchDeleteBody(String count);

  /// No description provided for @libTagRemoveBtn.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get libTagRemoveBtn;

  /// No description provided for @libTagBatchDeletedSnack.
  ///
  /// In en, this message translates to:
  /// **'Removed {count} tags'**
  String libTagBatchDeletedSnack(String count);

  /// No description provided for @libTagUngrouped.
  ///
  /// In en, this message translates to:
  /// **'Ungrouped'**
  String get libTagUngrouped;

  /// No description provided for @libTagSingleActionSub.
  ///
  /// In en, this message translates to:
  /// **'Category: {category} · {count} videos'**
  String libTagSingleActionSub(String category, String count);

  /// No description provided for @libTagMoveToOtherCat.
  ///
  /// In en, this message translates to:
  /// **'Move to Category'**
  String get libTagMoveToOtherCat;

  /// No description provided for @libTagRenameSyncAll.
  ///
  /// In en, this message translates to:
  /// **'Rename (all videos)'**
  String get libTagRenameSyncAll;

  /// No description provided for @libTagRemoveFromCatKeepUngrouped.
  ///
  /// In en, this message translates to:
  /// **'Remove from Category (keep ungrouped)'**
  String get libTagRemoveFromCatKeepUngrouped;

  /// No description provided for @libTagDeleteFromAllVideos.
  ///
  /// In en, this message translates to:
  /// **'Delete from All Videos'**
  String get libTagDeleteFromAllVideos;

  /// No description provided for @libTagRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename Tag'**
  String get libTagRenameTitle;

  /// No description provided for @libTagNewNameLabel.
  ///
  /// In en, this message translates to:
  /// **'New tag name'**
  String get libTagNewNameLabel;

  /// No description provided for @libTagRenamedSnack.
  ///
  /// In en, this message translates to:
  /// **'Renamed #{oldTag} to #{newTag}'**
  String libTagRenamedSnack(String oldTag, String newTag);

  /// No description provided for @libTagUngroupedSnack.
  ///
  /// In en, this message translates to:
  /// **'Removed #{tag} from category'**
  String libTagUngroupedSnack(String tag);

  /// No description provided for @libTagDeletedSnack.
  ///
  /// In en, this message translates to:
  /// **'Deleted #{tag} from all videos'**
  String libTagDeletedSnack(String tag);

  /// No description provided for @libTagAiPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Tagging Policy'**
  String get libTagAiPolicyTitle;

  /// No description provided for @libTagAiBuildTplShort.
  ///
  /// In en, this message translates to:
  /// **'AI Template'**
  String get libTagAiBuildTplShort;

  /// No description provided for @libTagCatGroupHeader.
  ///
  /// In en, this message translates to:
  /// **'Categories ({count})'**
  String libTagCatGroupHeader(String count);

  /// No description provided for @libTagTemplatesBtn.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get libTagTemplatesBtn;

  /// No description provided for @libTagBatchCreateShort.
  ///
  /// In en, this message translates to:
  /// **'Batch Add'**
  String get libTagBatchCreateShort;

  /// No description provided for @libTagCatCardCollapse.
  ///
  /// In en, this message translates to:
  /// **'{count} tags · Tap to collapse'**
  String libTagCatCardCollapse(String count);

  /// No description provided for @libTagCatCardExpand.
  ///
  /// In en, this message translates to:
  /// **'{count} tags · Tap to expand'**
  String libTagCatCardExpand(String count);

  /// No description provided for @libTagCatDeletedSnack.
  ///
  /// In en, this message translates to:
  /// **'Deleted category \"{category}\"'**
  String libTagCatDeletedSnack(String category);

  /// No description provided for @libTagBatchAddTagsMenu.
  ///
  /// In en, this message translates to:
  /// **'Batch Add Tags'**
  String get libTagBatchAddTagsMenu;

  /// No description provided for @libTagDeleteCatMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete Category'**
  String get libTagDeleteCatMenu;

  /// No description provided for @libTagCatEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'No tags yet. Tap below to add in bulk.'**
  String get libTagCatEmptyHint;

  /// No description provided for @libTagBatchAddShort.
  ///
  /// In en, this message translates to:
  /// **'Add Tags'**
  String get libTagBatchAddShort;

  /// No description provided for @libTagSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search tags…'**
  String get libTagSearchHint;

  /// No description provided for @libTagFilterUngrouped.
  ///
  /// In en, this message translates to:
  /// **'Ungrouped ({count})'**
  String libTagFilterUngrouped(String count);

  /// No description provided for @libTagFilterUnused.
  ///
  /// In en, this message translates to:
  /// **'Unused ({count})'**
  String libTagFilterUnused(String count);

  /// No description provided for @libTagSelectAllVisible.
  ///
  /// In en, this message translates to:
  /// **'Select Visible'**
  String get libTagSelectAllVisible;

  /// No description provided for @libTagEmptyFilter.
  ///
  /// In en, this message translates to:
  /// **'No matching tags'**
  String get libTagEmptyFilter;

  /// No description provided for @libTagPoolItemSub.
  ///
  /// In en, this message translates to:
  /// **'{category} · {count} videos'**
  String libTagPoolItemSub(String category, String count);

  /// No description provided for @libTagSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String libTagSelectedCount(String count);

  /// No description provided for @libTagManagerTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories & Tags'**
  String get libTagManagerTitle;

  /// No description provided for @libTagMultiSelectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Multi-Select'**
  String get libTagMultiSelectTooltip;

  /// No description provided for @libTagPoolTab.
  ///
  /// In en, this message translates to:
  /// **'All Tags ({count})'**
  String libTagPoolTab(String count);

  /// No description provided for @libTagMoveCatBtn.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get libTagMoveCatBtn;

  /// No description provided for @libTagMergeBtn.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get libTagMergeBtn;

  /// No description provided for @libTagCleanupBtn.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get libTagCleanupBtn;

  /// No description provided for @libTagParsedCount.
  ///
  /// In en, this message translates to:
  /// **'Detected {count}:'**
  String libTagParsedCount(String count);

  /// No description provided for @libTagMergeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge {count} Tags'**
  String libTagMergeDialogTitle(String count);

  /// No description provided for @libTagMergeDialogSub.
  ///
  /// In en, this message translates to:
  /// **'These tags will merge into one tag across all videos:'**
  String get libTagMergeDialogSub;

  /// No description provided for @libTagMergeTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target tag name'**
  String get libTagMergeTargetLabel;

  /// No description provided for @libTagMergeConfirmBtn.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get libTagMergeConfirmBtn;

  /// No description provided for @libTagAiTplEmptyErr.
  ///
  /// In en, this message translates to:
  /// **'AI returned no valid categories. Add a description and retry.'**
  String get libTagAiTplEmptyErr;

  /// No description provided for @libTagAiTplGenFailed.
  ///
  /// In en, this message translates to:
  /// **'Generation failed: {error}'**
  String libTagAiTplGenFailed(String error);

  /// No description provided for @libTagAiTplDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Category Generator'**
  String get libTagAiTplDialogTitle;

  /// No description provided for @libTagAiTplDialogSub.
  ///
  /// In en, this message translates to:
  /// **'Describe your library type or preferences (optional; AI also checks existing titles and tags):'**
  String get libTagAiTplDialogSub;

  /// No description provided for @libTagAiTplDialogHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Anime & MMD, Camping vlogs, Sci-fi movies…'**
  String get libTagAiTplDialogHint;

  /// No description provided for @libTagAiTplGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating…'**
  String get libTagAiTplGenerating;

  /// No description provided for @libTagAiTplGenAndMerge.
  ///
  /// In en, this message translates to:
  /// **'Generate & Merge'**
  String get libTagAiTplGenAndMerge;

  /// No description provided for @libSrcPasswordSavedKeep.
  ///
  /// In en, this message translates to:
  /// **'Password (saved · blank to keep)'**
  String get libSrcPasswordSavedKeep;

  /// No description provided for @libSrcPasswordKeepOrig.
  ///
  /// In en, this message translates to:
  /// **'Password (blank to keep current)'**
  String get libSrcPasswordKeepOrig;

  /// No description provided for @libSrcPasswordKeep.
  ///
  /// In en, this message translates to:
  /// **'Password (blank to keep)'**
  String get libSrcPasswordKeep;

  /// No description provided for @libSrcPasswordOptional.
  ///
  /// In en, this message translates to:
  /// **'Password (optional)'**
  String get libSrcPasswordOptional;

  /// No description provided for @libSrcNeedHost.
  ///
  /// In en, this message translates to:
  /// **'Enter a host or IP address first'**
  String get libSrcNeedHost;

  /// No description provided for @libSrcFetchingShares.
  ///
  /// In en, this message translates to:
  /// **'Fetching SMB shares…'**
  String get libSrcFetchingShares;

  /// No description provided for @libSrcNoSharesFound.
  ///
  /// In en, this message translates to:
  /// **'Connected, but no visible shares found. Enter manually or check permissions.'**
  String get libSrcNoSharesFound;

  /// No description provided for @libSrcSharesFound.
  ///
  /// In en, this message translates to:
  /// **'Found {count} shares. Select to add.'**
  String libSrcSharesFound(String count);

  /// No description provided for @libSrcHostMultiSharesName.
  ///
  /// In en, this message translates to:
  /// **'{host} ({count} shares)'**
  String libSrcHostMultiSharesName(String host, String count);

  /// No description provided for @libSrcSelectedOneShare.
  ///
  /// In en, this message translates to:
  /// **'Selected share: {share}'**
  String libSrcSelectedOneShare(String share);

  /// No description provided for @libSrcSelectedMultiShares.
  ///
  /// In en, this message translates to:
  /// **'Selected {count} shares: {shares}'**
  String libSrcSelectedMultiShares(String count, String shares);

  /// No description provided for @libSrcFetchSharesFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch shares: {error}'**
  String libSrcFetchSharesFailed(String error);

  /// No description provided for @libSrcFetchingExports.
  ///
  /// In en, this message translates to:
  /// **'Fetching NFS exports…'**
  String get libSrcFetchingExports;

  /// No description provided for @libSrcNoExportsFound.
  ///
  /// In en, this message translates to:
  /// **'Connected, but no visible exports found. Enter manually (e.g. /volume1/video).'**
  String get libSrcNoExportsFound;

  /// No description provided for @libSrcExportsFound.
  ///
  /// In en, this message translates to:
  /// **'Found {count} exports. Choose one.'**
  String libSrcExportsFound(String count);

  /// No description provided for @libSrcPickNfsExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick NFS Export ({host})'**
  String libSrcPickNfsExportTitle(String host);

  /// No description provided for @libSrcSelectedExport.
  ///
  /// In en, this message translates to:
  /// **'Selected export: {exportPath}'**
  String libSrcSelectedExport(String exportPath);

  /// No description provided for @libSrcFetchExportsFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch exports: {error}'**
  String libSrcFetchExportsFailed(String error);

  /// No description provided for @libSrcNeedHostAndExport.
  ///
  /// In en, this message translates to:
  /// **'Enter host and export path first'**
  String get libSrcNeedHostAndExport;

  /// No description provided for @libSrcNeedExportPath.
  ///
  /// In en, this message translates to:
  /// **'Enter or browse an export path first'**
  String get libSrcNeedExportPath;

  /// No description provided for @libSrcTestingNfs.
  ///
  /// In en, this message translates to:
  /// **'Testing NFS connection…'**
  String get libSrcTestingNfs;

  /// No description provided for @libSrcTestNfsOk.
  ///
  /// In en, this message translates to:
  /// **'Connected. NFS export is accessible.'**
  String get libSrcTestNfsOk;

  /// No description provided for @libSrcTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed: {error}'**
  String libSrcTestFailed(String error);

  /// No description provided for @libSrcNeedWebDavUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter WebDAV URL first'**
  String get libSrcNeedWebDavUrl;

  /// No description provided for @libSrcTestingWebDav.
  ///
  /// In en, this message translates to:
  /// **'Testing WebDAV connection…'**
  String get libSrcTestingWebDav;

  /// No description provided for @libSrcDefaultWebDavName.
  ///
  /// In en, this message translates to:
  /// **'WebDAV Drive'**
  String get libSrcDefaultWebDavName;

  /// No description provided for @libSrcTestWebDavOk.
  ///
  /// In en, this message translates to:
  /// **'Connected. WebDAV directory is accessible.'**
  String get libSrcTestWebDavOk;

  /// No description provided for @libSrcCloudGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Mounting Cloud Drives via WebDAV'**
  String get libSrcCloudGuideTitle;

  /// No description provided for @libSrcCloudGuideStep1.
  ///
  /// In en, this message translates to:
  /// **'1. Run OpenList (AList) or CloudDrive2 on your PC, NAS, or router and sign in to your cloud drive account.'**
  String get libSrcCloudGuideStep1;

  /// No description provided for @libSrcCloudGuideStep2.
  ///
  /// In en, this message translates to:
  /// **'2. Enable WebDAV (302 redirect recommended on OpenList for direct CDN streaming).'**
  String get libSrcCloudGuideStep2;

  /// No description provided for @libSrcCloudGuideStep3.
  ///
  /// In en, this message translates to:
  /// **'3. Enter http://<LAN-IP>:<port>/dav and credentials here, tap Test, then save.'**
  String get libSrcCloudGuideStep3;

  /// No description provided for @libSrcCloudGuideNote.
  ///
  /// In en, this message translates to:
  /// **'Note: Mounting via WebDAV is the most stable and account-safe method when official cloud APIs are restricted.'**
  String get libSrcCloudGuideNote;

  /// No description provided for @libSrcNeedHostAndShare.
  ///
  /// In en, this message translates to:
  /// **'Enter host and select a share first'**
  String get libSrcNeedHostAndShare;

  /// No description provided for @libSrcTestingConn.
  ///
  /// In en, this message translates to:
  /// **'Testing connection…'**
  String get libSrcTestingConn;

  /// No description provided for @libSrcTestSmbOk.
  ///
  /// In en, this message translates to:
  /// **'Connected. Share is accessible.'**
  String get libSrcTestSmbOk;

  /// No description provided for @libSrcWebDemoDir.
  ///
  /// In en, this message translates to:
  /// **'Web Demo Folder'**
  String get libSrcWebDemoDir;

  /// No description provided for @libSrcPickLocalDirTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Local Video Folder'**
  String get libSrcPickLocalDirTitle;

  /// No description provided for @libSrcDefaultLocalFolder.
  ///
  /// In en, this message translates to:
  /// **'Local Folder'**
  String get libSrcDefaultLocalFolder;

  /// No description provided for @libSrcDefaultLocalDirName.
  ///
  /// In en, this message translates to:
  /// **'Local Directory'**
  String get libSrcDefaultLocalDirName;

  /// No description provided for @libSrcDefaultFeedName.
  ///
  /// In en, this message translates to:
  /// **'Remote Feed'**
  String get libSrcDefaultFeedName;

  /// No description provided for @libSrcNeedNfsExport.
  ///
  /// In en, this message translates to:
  /// **'Enter or select an NFS export path first'**
  String get libSrcNeedNfsExport;

  /// No description provided for @libSrcNeedSmbShare.
  ///
  /// In en, this message translates to:
  /// **'Enter or select an SMB share first'**
  String get libSrcNeedSmbShare;

  /// No description provided for @libSrcEditLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Local Folder'**
  String get libSrcEditLocalTitle;

  /// No description provided for @libSrcEditNetworkTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Network Source'**
  String get libSrcEditNetworkTitle;

  /// No description provided for @libAddLocalDir.
  ///
  /// In en, this message translates to:
  /// **'Add Local Folder'**
  String get libAddLocalDir;

  /// No description provided for @libAddNetworkResource.
  ///
  /// In en, this message translates to:
  /// **'Add Network Source'**
  String get libAddNetworkResource;

  /// No description provided for @libSrcAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Source'**
  String get libSrcAddTitle;

  /// No description provided for @libSrcLocalFolderSeg.
  ///
  /// In en, this message translates to:
  /// **'Local Folder'**
  String get libSrcLocalFolderSeg;

  /// No description provided for @libSrcProtocolLabel.
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get libSrcProtocolLabel;

  /// No description provided for @libSrcProtoWebDav.
  ///
  /// In en, this message translates to:
  /// **'WebDAV (incl. Cloud Mounts)'**
  String get libSrcProtoWebDav;

  /// No description provided for @libSrcProtoFeed.
  ///
  /// In en, this message translates to:
  /// **'M3U / JSON Feed'**
  String get libSrcProtoFeed;

  /// No description provided for @libSrcDisplayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Display Name (optional)'**
  String get libSrcDisplayNameLabel;

  /// No description provided for @libSrcWebDavUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'WebDAV URL'**
  String get libSrcWebDavUrlLabel;

  /// No description provided for @libSrcUserOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Username (optional)'**
  String get libSrcUserOptionalLabel;

  /// No description provided for @libSrcCloudHintTitle.
  ///
  /// In en, this message translates to:
  /// **'Streaming Cloud Drives?'**
  String get libSrcCloudHintTitle;

  /// No description provided for @libSrcCloudGuideBtn.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get libSrcCloudGuideBtn;

  /// No description provided for @libSrcCloudHintSub.
  ///
  /// In en, this message translates to:
  /// **'Mount via OpenList / AList / CloudDrive2 as WebDAV and enter the URL above (302 redirect supported).'**
  String get libSrcCloudHintSub;

  /// No description provided for @libSrcOpenListName.
  ///
  /// In en, this message translates to:
  /// **'OpenList Drive'**
  String get libSrcOpenListName;

  /// No description provided for @libSrcCloudDrive2Name.
  ///
  /// In en, this message translates to:
  /// **'CloudDrive2 Drive'**
  String get libSrcCloudDrive2Name;

  /// No description provided for @libSrcHostRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Host / IP *'**
  String get libSrcHostRequiredLabel;

  /// No description provided for @libSrcPortLabel.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get libSrcPortLabel;

  /// No description provided for @libSrcExportPathRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Export Path *'**
  String get libSrcExportPathRequiredLabel;

  /// No description provided for @libSrcNfsExportHelper.
  ///
  /// In en, this message translates to:
  /// **'Enable insecure ports on NAS; rw required for delete/trash'**
  String get libSrcNfsExportHelper;

  /// No description provided for @libSrcBrowseBtn.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get libSrcBrowseBtn;

  /// No description provided for @libSrcSubdirOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Subfolder (optional)'**
  String get libSrcSubdirOptionalLabel;

  /// No description provided for @libSrcFeedUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Feed URL'**
  String get libSrcFeedUrlLabel;

  /// No description provided for @libSrcFeedFormatLabel.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get libSrcFeedFormatLabel;

  /// No description provided for @libSrcFeedFormatAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto (M3U/JSON)'**
  String get libSrcFeedFormatAuto;

  /// No description provided for @libSrcFeedFormatM3u.
  ///
  /// In en, this message translates to:
  /// **'M3U / M3U8 Playlist'**
  String get libSrcFeedFormatM3u;

  /// No description provided for @libSrcFeedFormatJson.
  ///
  /// In en, this message translates to:
  /// **'JSON / MacCMS'**
  String get libSrcFeedFormatJson;

  /// No description provided for @libSrcRefererOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Referer (optional)'**
  String get libSrcRefererOptionalLabel;

  /// No description provided for @libSrcAllLocalVideosChip.
  ///
  /// In en, this message translates to:
  /// **'All Device Videos'**
  String get libSrcAllLocalVideosChip;

  /// No description provided for @libSrcLocalLibraryShort.
  ///
  /// In en, this message translates to:
  /// **'Device Library'**
  String get libSrcLocalLibraryShort;

  /// No description provided for @libSrcDirPathLabel.
  ///
  /// In en, this message translates to:
  /// **'Folder Path'**
  String get libSrcDirPathLabel;

  /// No description provided for @libSrcPickBtn.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get libSrcPickBtn;

  /// No description provided for @libSrcSmbUserLabel.
  ///
  /// In en, this message translates to:
  /// **'Username (blank = guest)'**
  String get libSrcSmbUserLabel;

  /// No description provided for @libSrcShareRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Share *'**
  String get libSrcShareRequiredLabel;

  /// No description provided for @libSrcShareHint.
  ///
  /// In en, this message translates to:
  /// **'movies or browse'**
  String get libSrcShareHint;

  /// No description provided for @libSrcShareHelper.
  ///
  /// In en, this message translates to:
  /// **'Tap Browse to pick multiple shares; omit /'**
  String get libSrcShareHelper;

  /// No description provided for @libSrcMultiShareRootHelper.
  ///
  /// In en, this message translates to:
  /// **'Scans root of each selected share'**
  String get libSrcMultiShareRootHelper;

  /// No description provided for @libSrcDomainOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Workgroup / Domain (optional)'**
  String get libSrcDomainOptionalLabel;

  /// No description provided for @libSrcTestConnBtn.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get libSrcTestConnBtn;

  /// No description provided for @libSrcSaveAndScanBtn.
  ///
  /// In en, this message translates to:
  /// **'Save & Scan'**
  String get libSrcSaveAndScanBtn;

  /// No description provided for @libSrcPickSmbSharesTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Shares ({host})'**
  String libSrcPickSmbSharesTitle(String host);

  /// No description provided for @libSrcSelectedSharesCount.
  ///
  /// In en, this message translates to:
  /// **'{selected} / {total} selected'**
  String libSrcSelectedSharesCount(String selected, String total);

  /// No description provided for @libSrcConfirmCountBtn.
  ///
  /// In en, this message translates to:
  /// **'OK ({count})'**
  String libSrcConfirmCountBtn(String count);

  /// No description provided for @libWebDemoLibrary.
  ///
  /// In en, this message translates to:
  /// **'Web Demo Library'**
  String get libWebDemoLibrary;

  /// No description provided for @libOfflineSourcesSuffix.
  ///
  /// In en, this message translates to:
  /// **' ({count} offline)'**
  String libOfflineSourcesSuffix(String count);

  /// No description provided for @libBatchEnrichDone.
  ///
  /// In en, this message translates to:
  /// **'Analyzed {count} videos'**
  String libBatchEnrichDone(String count);

  /// No description provided for @libBatchEnrichFailed.
  ///
  /// In en, this message translates to:
  /// **'Analysis failed: {error}'**
  String libBatchEnrichFailed(String error);

  /// No description provided for @libBatchCacheDone.
  ///
  /// In en, this message translates to:
  /// **'Cached {count} videos locally'**
  String libBatchCacheDone(String count);

  /// No description provided for @libBatchCacheFailed.
  ///
  /// In en, this message translates to:
  /// **'Caching failed: {error}'**
  String libBatchCacheFailed(String error);

  /// No description provided for @libBatchClearCacheDone.
  ///
  /// In en, this message translates to:
  /// **'Cleared {count} local caches'**
  String libBatchClearCacheDone(String count);

  /// No description provided for @libBatchRestoreInterestedDone.
  ///
  /// In en, this message translates to:
  /// **'Restored {count} videos'**
  String libBatchRestoreInterestedDone(String count);

  /// No description provided for @libBatchRestoreTrashDone.
  ///
  /// In en, this message translates to:
  /// **'Restored {count} videos from Trash'**
  String libBatchRestoreTrashDone(String count);

  /// No description provided for @libBatchRestoreTrashPartial.
  ///
  /// In en, this message translates to:
  /// **'Restored {restored}, {failed} failed. Check original folder or filename conflicts.'**
  String libBatchRestoreTrashPartial(String restored, String failed);

  /// No description provided for @libRestoreCancelled.
  ///
  /// In en, this message translates to:
  /// **'Restore canceled'**
  String get libRestoreCancelled;

  /// No description provided for @libRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String libRestoreFailed(String error);

  /// No description provided for @libBatchDeletePermTitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete?'**
  String get libBatchDeletePermTitle;

  /// No description provided for @libBatchDeletePermBody.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete {count} selected videos ({size})? This cannot be undone.'**
  String libBatchDeletePermBody(String count, String size);

  /// No description provided for @libPermDeleteBtn.
  ///
  /// In en, this message translates to:
  /// **'Delete Forever'**
  String get libPermDeleteBtn;

  /// No description provided for @libBatchDeletedPermSnack.
  ///
  /// In en, this message translates to:
  /// **'Permanently deleted {count} videos'**
  String libBatchDeletedPermSnack(String count);

  /// No description provided for @libBatchMovedTrashSnack.
  ///
  /// In en, this message translates to:
  /// **'Moved {count} videos to Trash'**
  String libBatchMovedTrashSnack(String count);

  /// No description provided for @libCleanupCancelled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get libCleanupCancelled;

  /// No description provided for @libDeleteSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Source'**
  String get libDeleteSourceTitle;

  /// No description provided for @libDeleteSourceBody.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\"?\nThis clears its library entries without deleting original files on your device or NAS.'**
  String libDeleteSourceBody(String name);

  /// No description provided for @libSourceRemovedSnack.
  ///
  /// In en, this message translates to:
  /// **'Removed \"{name}\"'**
  String libSourceRemovedSnack(String name);

  /// No description provided for @libSourceEditConfig.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get libSourceEditConfig;

  /// No description provided for @libSourceRescan.
  ///
  /// In en, this message translates to:
  /// **'Rescan'**
  String get libSourceRescan;

  /// No description provided for @libSourceSpeedTest.
  ///
  /// In en, this message translates to:
  /// **'Speed Test'**
  String get libSourceSpeedTest;

  /// No description provided for @libScanCancelledNote.
  ///
  /// In en, this message translates to:
  /// **' (stopped early; scanned items kept)'**
  String get libScanCancelledNote;

  /// No description provided for @libScanLimitNote.
  ///
  /// In en, this message translates to:
  /// **' (scan limit reached; try a subfolder)'**
  String get libScanLimitNote;

  /// No description provided for @libScanSkippedNote.
  ///
  /// In en, this message translates to:
  /// **', {count} failed dirs skipped'**
  String libScanSkippedNote(String count);

  /// No description provided for @libScanRemovedNote.
  ///
  /// In en, this message translates to:
  /// **', {count} stale entries cleaned'**
  String libScanRemovedNote(String count);

  /// No description provided for @libScanDoneRemote.
  ///
  /// In en, this message translates to:
  /// **'Scan done: {count} videos in \"{name}\"{removed}{skipped}{limit}{cancelled}'**
  String libScanDoneRemote(
    String name,
    String count,
    String removed,
    String skipped,
    String limit,
    String cancelled,
  );

  /// No description provided for @libScanDoneLocalRemoved.
  ///
  /// In en, this message translates to:
  /// **'Scan done: {count} videos in \"{name}\", {removed} stale entries cleaned'**
  String libScanDoneLocalRemoved(String name, String count, String removed);

  /// No description provided for @libScanDoneLocal.
  ///
  /// In en, this message translates to:
  /// **'Scan done: {count} videos in \"{name}\"'**
  String libScanDoneLocal(String name, String count);

  /// No description provided for @libScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Scan failed: {error}'**
  String libScanFailed(String error);

  /// No description provided for @libAllFilesAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow All Files Access'**
  String get libAllFilesAccessTitle;

  /// No description provided for @libAllFilesAccessBody.
  ///
  /// In en, this message translates to:
  /// **'Hiding folders requires All Files Access once. After that, hiding and restoring work in one tap.'**
  String get libAllFilesAccessBody;

  /// No description provided for @libAllFilesAccessGrantBtn.
  ///
  /// In en, this message translates to:
  /// **'Grant'**
  String get libAllFilesAccessGrantBtn;

  /// No description provided for @libAllFilesAccessDeniedSnack.
  ///
  /// In en, this message translates to:
  /// **'All Files Access denied. Folder hiding canceled.'**
  String get libAllFilesAccessDeniedSnack;

  /// No description provided for @libMigrateLegacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Migrate Legacy Private Videos?'**
  String get libMigrateLegacyTitle;

  /// No description provided for @libMigrateLegacyBody.
  ///
  /// In en, this message translates to:
  /// **'Migrated videos play directly in Library and Feed under your App Lock, without a separate prompt.'**
  String get libMigrateLegacyBody;

  /// No description provided for @libMigrateLegacyDone.
  ///
  /// In en, this message translates to:
  /// **'Migrated {count} videos to private downloads'**
  String libMigrateLegacyDone(String count);

  /// No description provided for @libMigrateLegacyFailed.
  ///
  /// In en, this message translates to:
  /// **'Migration incomplete: {error}'**
  String libMigrateLegacyFailed(String error);

  /// No description provided for @libContinueBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get libContinueBtn;

  /// No description provided for @libLockHideShort.
  ///
  /// In en, this message translates to:
  /// **'Lock & Hide'**
  String get libLockHideShort;

  /// No description provided for @libIosMoveProDesc.
  ///
  /// In en, this message translates to:
  /// **'Move Photos videos into private app storage.'**
  String get libIosMoveProDesc;

  /// No description provided for @libIosFilesAppName.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get libIosFilesAppName;

  /// No description provided for @libIosRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore {count} videos to {dest}?'**
  String libIosRestoreTitle(String count, String dest);

  /// No description provided for @libIosLockTitle.
  ///
  /// In en, this message translates to:
  /// **'Lock & hide {count} videos?'**
  String libIosLockTitle(String count);

  /// No description provided for @libIosRestoreFilesBody.
  ///
  /// In en, this message translates to:
  /// **'Restored videos will appear in {dest}.'**
  String libIosRestoreFilesBody(String dest);

  /// No description provided for @libIosRestorePhotosBody.
  ///
  /// In en, this message translates to:
  /// **'Restored videos will appear in {dest} as new items.'**
  String libIosRestorePhotosBody(String dest);

  /// No description provided for @libIosLockBody.
  ///
  /// In en, this message translates to:
  /// **'About {size} will be imported; iOS will ask to delete originals after verifying. Affects iCloud & synced devices. Uninstalling AIxPlayer deletes private videos—back up first.'**
  String libIosLockBody(String size);

  /// No description provided for @libIosRestoredSnack.
  ///
  /// In en, this message translates to:
  /// **'Restored to {dest}'**
  String libIosRestoredSnack(String dest);

  /// No description provided for @libIosMovedPrivateSnack.
  ///
  /// In en, this message translates to:
  /// **'Moved to private storage (AIxPlayer only)'**
  String get libIosMovedPrivateSnack;

  /// No description provided for @libIosMoveFailedSnack.
  ///
  /// In en, this message translates to:
  /// **'Incomplete. Refresh Library to check: {error}'**
  String libIosMoveFailedSnack(String error);

  /// No description provided for @libIosLockFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Lock & Hide Entire Folder?'**
  String get libIosLockFolderTitle;

  /// No description provided for @libIosLockFolderBody.
  ///
  /// In en, this message translates to:
  /// **'All files move from Files into AIxPlayer and are removed if the app is uninstalled. Back up first.'**
  String get libIosLockFolderBody;

  /// No description provided for @libToggleFolderVisFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to change folder visibility'**
  String get libToggleFolderVisFailed;

  /// No description provided for @libFolderHiddenSnack.
  ///
  /// In en, this message translates to:
  /// **'Hidden \"{name}\" (App only)'**
  String libFolderHiddenSnack(String name);

  /// No description provided for @libFolderUnhiddenSnack.
  ///
  /// In en, this message translates to:
  /// **'Unhidden \"{name}\" (gallery rescan triggered)'**
  String libFolderUnhiddenSnack(String name);

  /// No description provided for @libLocalRefreshedNew.
  ///
  /// In en, this message translates to:
  /// **'Refreshed: {count} new local videos'**
  String libLocalRefreshedNew(String count);

  /// No description provided for @libLocalRefreshedUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Local library is up to date ({count} videos)'**
  String libLocalRefreshedUpToDate(String count);

  /// No description provided for @libNetRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Network refresh failed. Check your connection.'**
  String get libNetRefreshFailed;

  /// No description provided for @libNetRefreshFailNote.
  ///
  /// In en, this message translates to:
  /// **', {count} sources failed'**
  String libNetRefreshFailNote(String count);

  /// No description provided for @libNetRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Network refreshed ({count} videos{removed}{failed})'**
  String libNetRefreshed(String count, String removed, String failed);

  /// No description provided for @libCleanupProName.
  ///
  /// In en, this message translates to:
  /// **'Duplicates & Storage Cleanup'**
  String get libCleanupProName;

  /// No description provided for @libCleanupProDesc.
  ///
  /// In en, this message translates to:
  /// **'Cold large-file analysis and duplicate fingerprint cleanup are Pro features. Regular delete and Trash remain free.'**
  String get libCleanupProDesc;

  /// No description provided for @libCleanupFailed.
  ///
  /// In en, this message translates to:
  /// **'Cleanup failed: {error}'**
  String libCleanupFailed(String error);

  /// No description provided for @libIosUnknownLocalSource.
  ///
  /// In en, this message translates to:
  /// **'Could not verify local video source'**
  String get libIosUnknownLocalSource;

  /// No description provided for @libIosDeletedCount.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} videos'**
  String libIosDeletedCount(String count);

  /// No description provided for @libIosDeletedPartial.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count}, {failed} failed (records kept)'**
  String libIosDeletedPartial(String count, String failed);

  /// No description provided for @libLocalTrashEmpty.
  ///
  /// In en, this message translates to:
  /// **'Local Trash is empty'**
  String get libLocalTrashEmpty;

  /// No description provided for @libEmptyLocalTrashTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty Local Trash?'**
  String get libEmptyLocalTrashTitle;

  /// No description provided for @libEmptyLocalTrashPhotosBody.
  ///
  /// In en, this message translates to:
  /// **'Deletes all local Trash videos ({count}, {size}), including filtered-out items. In-app files cannot be recovered. Canceling the Photos prompt stops the entire operation.'**
  String libEmptyLocalTrashPhotosBody(String count, String size);

  /// No description provided for @libEmptyLocalTrashBody.
  ///
  /// In en, this message translates to:
  /// **'Deletes all local Trash videos ({count}, {size}), including filtered-out items. In-app files cannot be recovered.'**
  String libEmptyLocalTrashBody(String count, String size);

  /// No description provided for @libConfirmEmptyBtn.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get libConfirmEmptyBtn;

  /// No description provided for @libEmptyTrashCancelled.
  ///
  /// In en, this message translates to:
  /// **'Canceled. All videos kept.'**
  String get libEmptyTrashCancelled;

  /// No description provided for @libEmptyTrashFailed.
  ///
  /// In en, this message translates to:
  /// **'Incomplete: {error}'**
  String libEmptyTrashFailed(String error);

  /// No description provided for @libEmptiedSwipeTrash.
  ///
  /// In en, this message translates to:
  /// **'Emptied .swipe_trash ({count} files freed)'**
  String libEmptiedSwipeTrash(String count);

  /// No description provided for @libRestoredItemSnack.
  ///
  /// In en, this message translates to:
  /// **'Restored: {title}'**
  String libRestoredItemSnack(String title);

  /// No description provided for @libAiSearchProName.
  ///
  /// In en, this message translates to:
  /// **'AI Semantic Search'**
  String get libAiSearchProName;

  /// No description provided for @libAiSearchProDesc.
  ///
  /// In en, this message translates to:
  /// **'Cross-library AI semantic search and reranking are Pro features. Keyword search and tag filters remain free.'**
  String get libAiSearchProDesc;

  /// No description provided for @libViewSwitchedSnack.
  ///
  /// In en, this message translates to:
  /// **'Layout: {mode}'**
  String libViewSwitchedSnack(String mode);

  /// No description provided for @libPickBrowseModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose View Layout'**
  String get libPickBrowseModeTitle;

  /// No description provided for @libSortNewestShort.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get libSortNewestShort;

  /// No description provided for @libSortOldestShort.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get libSortOldestShort;

  /// No description provided for @libSortNameAscShort.
  ///
  /// In en, this message translates to:
  /// **'Name A–Z'**
  String get libSortNameAscShort;

  /// No description provided for @libSortNameDescShort.
  ///
  /// In en, this message translates to:
  /// **'Name Z–A'**
  String get libSortNameDescShort;

  /// No description provided for @libSortSizeDescShort.
  ///
  /// In en, this message translates to:
  /// **'Largest'**
  String get libSortSizeDescShort;

  /// No description provided for @libSortSizeAscShort.
  ///
  /// In en, this message translates to:
  /// **'Smallest'**
  String get libSortSizeAscShort;

  /// No description provided for @libSortDurationDescShort.
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get libSortDurationDescShort;

  /// No description provided for @libSortDurationAscShort.
  ///
  /// In en, this message translates to:
  /// **'Shortest'**
  String get libSortDurationAscShort;

  /// No description provided for @libSortLastPlayed.
  ///
  /// In en, this message translates to:
  /// **'Recently Played'**
  String get libSortLastPlayed;

  /// No description provided for @libSortPlayCountDescShort.
  ///
  /// In en, this message translates to:
  /// **'Most Played'**
  String get libSortPlayCountDescShort;

  /// No description provided for @libSortPlayCountAscShort.
  ///
  /// In en, this message translates to:
  /// **'Least Played'**
  String get libSortPlayCountAscShort;

  /// No description provided for @libSortColdLargeShort.
  ///
  /// In en, this message translates to:
  /// **'Cold & Large'**
  String get libSortColdLargeShort;

  /// No description provided for @libEmptyTrashIos.
  ///
  /// In en, this message translates to:
  /// **'Trash is empty'**
  String get libEmptyTrashIos;

  /// No description provided for @libEmptyTrashSwipe.
  ///
  /// In en, this message translates to:
  /// **'Trash (.swipe_trash) is empty'**
  String get libEmptyTrashSwipe;

  /// No description provided for @libEmptyUnwatched.
  ///
  /// In en, this message translates to:
  /// **'No unwatched videos'**
  String get libEmptyUnwatched;

  /// No description provided for @libEmptyDisliked.
  ///
  /// In en, this message translates to:
  /// **'No disliked videos'**
  String get libEmptyDisliked;

  /// No description provided for @libEmptyCached.
  ///
  /// In en, this message translates to:
  /// **'No cached network videos'**
  String get libEmptyCached;

  /// No description provided for @libEmptySizeFilter.
  ///
  /// In en, this message translates to:
  /// **'No videos match size range ({range})'**
  String libEmptySizeFilter(String range);

  /// No description provided for @libEmptyTagFilter.
  ///
  /// In en, this message translates to:
  /// **'No videos match selected categories/tags'**
  String get libEmptyTagFilter;

  /// No description provided for @libEmptyNetwork.
  ///
  /// In en, this message translates to:
  /// **'No network videos yet. Supports SMB / NFS / WebDAV.'**
  String get libEmptyNetwork;

  /// No description provided for @libEmptyLocal.
  ///
  /// In en, this message translates to:
  /// **'No local videos yet. Scan device or add a folder.'**
  String get libEmptyLocal;

  /// No description provided for @libTagFilterSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter by Category & Tag'**
  String get libTagFilterSheetTitle;

  /// No description provided for @libManageCatsBtn.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get libManageCatsBtn;

  /// No description provided for @libSearchCatOrTagHint.
  ///
  /// In en, this message translates to:
  /// **'Search categories or tags…'**
  String get libSearchCatOrTagHint;

  /// No description provided for @libCatGroupSelected.
  ///
  /// In en, this message translates to:
  /// **'Group selected'**
  String get libCatGroupSelected;

  /// No description provided for @libFilterWholeCat.
  ///
  /// In en, this message translates to:
  /// **'Filter Group'**
  String get libFilterWholeCat;

  /// No description provided for @libCatTagFilterChip.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get libCatTagFilterChip;

  /// No description provided for @libCatTagFilterChipCount.
  ///
  /// In en, this message translates to:
  /// **'Tags ({count})'**
  String libCatTagFilterChipCount(String count);

  /// No description provided for @libSortNewestOpt.
  ///
  /// In en, this message translates to:
  /// **'Newest First'**
  String get libSortNewestOpt;

  /// No description provided for @libSortOldestOpt.
  ///
  /// In en, this message translates to:
  /// **'Oldest First'**
  String get libSortOldestOpt;

  /// No description provided for @libSortSizeDescOpt.
  ///
  /// In en, this message translates to:
  /// **'Size: Largest First'**
  String get libSortSizeDescOpt;

  /// No description provided for @libSortSizeAscOpt.
  ///
  /// In en, this message translates to:
  /// **'Size: Smallest First'**
  String get libSortSizeAscOpt;

  /// No description provided for @libSortNameAscOpt.
  ///
  /// In en, this message translates to:
  /// **'Name: A–Z'**
  String get libSortNameAscOpt;

  /// No description provided for @libSortNameDescOpt.
  ///
  /// In en, this message translates to:
  /// **'Name: Z–A'**
  String get libSortNameDescOpt;

  /// No description provided for @libSortDurationDescOpt.
  ///
  /// In en, this message translates to:
  /// **'Duration: Longest First'**
  String get libSortDurationDescOpt;

  /// No description provided for @libSortDurationAscOpt.
  ///
  /// In en, this message translates to:
  /// **'Duration: Shortest First'**
  String get libSortDurationAscOpt;

  /// No description provided for @libSortPlayCountDescOpt.
  ///
  /// In en, this message translates to:
  /// **'Most Played First'**
  String get libSortPlayCountDescOpt;

  /// No description provided for @libSortPlayCountAscOpt.
  ///
  /// In en, this message translates to:
  /// **'Least Played First'**
  String get libSortPlayCountAscOpt;

  /// No description provided for @libSortColdLargeOpt.
  ///
  /// In en, this message translates to:
  /// **'Cold Large Files First'**
  String get libSortColdLargeOpt;

  /// No description provided for @libCloseSortMenu.
  ///
  /// In en, this message translates to:
  /// **'Close Sort Menu'**
  String get libCloseSortMenu;

  /// No description provided for @libOfflineBannerSummaryMulti.
  ///
  /// In en, this message translates to:
  /// **'{first} ({count} offline)'**
  String libOfflineBannerSummaryMulti(String first, String count);

  /// No description provided for @libOfflineBannerBody.
  ///
  /// In en, this message translates to:
  /// **'{summary}\nShowing cached entries; cached videos remain playable.'**
  String libOfflineBannerBody(String summary);

  /// No description provided for @libCheckingSourcesBtn.
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get libCheckingSourcesBtn;

  /// No description provided for @libSortModeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get libSortModeTooltip;

  /// No description provided for @libClearFiltersBtn.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get libClearFiltersBtn;

  /// No description provided for @libRestoreToPhotosBtn.
  ///
  /// In en, this message translates to:
  /// **'Restore to Photos'**
  String get libRestoreToPhotosBtn;

  /// No description provided for @libRestoreBtn.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get libRestoreBtn;

  /// No description provided for @libBatchClearCacheBtn.
  ///
  /// In en, this message translates to:
  /// **'Clear Cache'**
  String get libBatchClearCacheBtn;

  /// No description provided for @libBatchCacheSelectedBtn.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get libBatchCacheSelectedBtn;

  /// No description provided for @libBatchAiEnrichBtn.
  ///
  /// In en, this message translates to:
  /// **'AI Tag'**
  String get libBatchAiEnrichBtn;

  /// No description provided for @libIosMovingBanner.
  ///
  /// In en, this message translates to:
  /// **'Moving & verifying videos. Keep app open.'**
  String get libIosMovingBanner;

  /// No description provided for @libBrowseModeTooltip.
  ///
  /// In en, this message translates to:
  /// **'{mode} (tap to cycle · hold to pick)'**
  String libBrowseModeTooltip(String mode);

  /// No description provided for @libSearchVideosHint.
  ///
  /// In en, this message translates to:
  /// **'Search videos…'**
  String get libSearchVideosHint;

  /// No description provided for @libClearSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get libClearSearchTooltip;

  /// No description provided for @libMoreActionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get libMoreActionsTooltip;

  /// No description provided for @libScanAllLocalDone.
  ///
  /// In en, this message translates to:
  /// **'Device scan done: {count} videos found'**
  String libScanAllLocalDone(String count);

  /// No description provided for @libMigrateLegacyMenu.
  ///
  /// In en, this message translates to:
  /// **'Migrate Legacy Private Videos'**
  String get libMigrateLegacyMenu;

  /// No description provided for @libScanAllLocalMenu.
  ///
  /// In en, this message translates to:
  /// **'Scan All Device Videos'**
  String get libScanAllLocalMenu;

  /// No description provided for @libCacheTasksMenu.
  ///
  /// In en, this message translates to:
  /// **'Downloads & Cache'**
  String get libCacheTasksMenu;

  /// No description provided for @libManageSourceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Source Options'**
  String get libManageSourceTooltip;

  /// No description provided for @libFilterUnwatched.
  ///
  /// In en, this message translates to:
  /// **'Unwatched'**
  String get libFilterUnwatched;

  /// No description provided for @libFilterCached.
  ///
  /// In en, this message translates to:
  /// **'Cached'**
  String get libFilterCached;

  /// No description provided for @libEmptyLocalTrashTooltip.
  ///
  /// In en, this message translates to:
  /// **'Empty Local Trash'**
  String get libEmptyLocalTrashTooltip;

  /// No description provided for @libScanProgressWebDav.
  ///
  /// In en, this message translates to:
  /// **'Scanning WebDAV: {dirs} dirs · {videos} videos · {concurrency}×'**
  String libScanProgressWebDav(String dirs, String videos, String concurrency);

  /// No description provided for @libScanProgressOther.
  ///
  /// In en, this message translates to:
  /// **'Scanning {protocol}: {dirs} dirs · {videos} videos{skipped}'**
  String libScanProgressOther(
    String protocol,
    String dirs,
    String videos,
    String skipped,
  );

  /// No description provided for @libScanProgressSkippedSuffix.
  ///
  /// In en, this message translates to:
  /// **' · {count} skipped'**
  String libScanProgressSkippedSuffix(String count);

  /// No description provided for @libStopBtn.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get libStopBtn;

  /// No description provided for @libAddNetworkSourceBtn.
  ///
  /// In en, this message translates to:
  /// **'Add Network Source'**
  String get libAddNetworkSourceBtn;

  /// No description provided for @libCurrentFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'No videos in this folder'**
  String get libCurrentFolderEmpty;

  /// No description provided for @libBackToRootBtn.
  ///
  /// In en, this message translates to:
  /// **'Back to Root'**
  String get libBackToRootBtn;

  /// No description provided for @libFolderLockProName.
  ///
  /// In en, this message translates to:
  /// **'Hidden Private Folders'**
  String get libFolderLockProName;

  /// No description provided for @libFolderLockProDesc.
  ///
  /// In en, this message translates to:
  /// **'Locked folders stay visible only inside AIxPlayer and hidden from the system gallery. Upgrade to Pro to unlock.'**
  String get libFolderLockProDesc;

  /// No description provided for @libSpeedTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Speed Test · {name}'**
  String libSpeedTestTitle(String name);

  /// No description provided for @libSpeedTestRunning.
  ///
  /// In en, this message translates to:
  /// **'Testing latency and read speed…'**
  String get libSpeedTestRunning;

  /// No description provided for @libSpeedTestLatency.
  ///
  /// In en, this message translates to:
  /// **'Latency: {ms} ms'**
  String libSpeedTestLatency(String ms);

  /// No description provided for @libSpeedTestReadSpeed.
  ///
  /// In en, this message translates to:
  /// **'Read speed: {mbps} MB/s ({bits} Mbps)'**
  String libSpeedTestReadSpeed(String mbps, String bits);

  /// No description provided for @libSpeedTestSample.
  ///
  /// In en, this message translates to:
  /// **'Sample: {mb} MB / {sec}s'**
  String libSpeedTestSample(String mb, String sec);

  /// No description provided for @libSpeedTestNoVideos.
  ///
  /// In en, this message translates to:
  /// **'No videos in this source to benchmark throughput'**
  String get libSpeedTestNoVideos;

  /// No description provided for @libSpeedTestNoSample.
  ///
  /// In en, this message translates to:
  /// **'Could not measure throughput'**
  String get libSpeedTestNoSample;

  /// No description provided for @libSpeedTestQuality.
  ///
  /// In en, this message translates to:
  /// **'Playback rating: {quality}'**
  String libSpeedTestQuality(String quality);

  /// No description provided for @libSpeedTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Speed test failed'**
  String get libSpeedTestFailed;

  /// No description provided for @libSpeedTestRetestBtn.
  ///
  /// In en, this message translates to:
  /// **'Retest'**
  String get libSpeedTestRetestBtn;

  /// No description provided for @libCardViewsBadge.
  ///
  /// In en, this message translates to:
  /// **'👁 {count}'**
  String libCardViewsBadge(String count);

  /// No description provided for @libListPlaysCount.
  ///
  /// In en, this message translates to:
  /// **'{count} plays'**
  String libListPlaysCount(String count);

  /// No description provided for @proBenefitNasUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload Local Videos to NAS'**
  String get proBenefitNasUploadTitle;

  /// No description provided for @proBenefitNasUploadSub.
  ///
  /// In en, this message translates to:
  /// **'Batch & folder upload to SMB, WebDAV, and NFS with optional local space cleanup.'**
  String get proBenefitNasUploadSub;

  /// No description provided for @nasUploadFeatureName.
  ///
  /// In en, this message translates to:
  /// **'Upload to NAS'**
  String get nasUploadFeatureName;

  /// No description provided for @nasUploadProDesc.
  ///
  /// In en, this message translates to:
  /// **'Upload single videos, multi-selected batches, or whole folders from your device to SMB, WebDAV, or NFS shares with remote folder browsing, conflict handling, and optional local cleanup.'**
  String get nasUploadProDesc;

  /// No description provided for @nasUploadActionLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload to NAS'**
  String get nasUploadActionLabel;

  /// No description provided for @nasUploadFolderActionLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload folder to NAS'**
  String get nasUploadFolderActionLabel;

  /// No description provided for @nasUploadPickLocalBtn.
  ///
  /// In en, this message translates to:
  /// **'Upload local videos'**
  String get nasUploadPickLocalBtn;

  /// No description provided for @nasUploadSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload to NAS'**
  String get nasUploadSheetTitle;

  /// No description provided for @nasUploadSummaryCount.
  ///
  /// In en, this message translates to:
  /// **'{count} video(s) to upload ({size})'**
  String nasUploadSummaryCount(String count, String size);

  /// No description provided for @nasUploadNoSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'No writable NAS sources configured'**
  String get nasUploadNoSourcesTitle;

  /// No description provided for @nasUploadNoSourcesSub.
  ///
  /// In en, this message translates to:
  /// **'Add an SMB, WebDAV, or NFS source in Library → Network first to upload local videos.'**
  String get nasUploadNoSourcesSub;

  /// No description provided for @nasUploadSelectTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target NAS source'**
  String get nasUploadSelectTargetLabel;

  /// No description provided for @nasUploadTargetDirLabel.
  ///
  /// In en, this message translates to:
  /// **'Target folder'**
  String get nasUploadTargetDirLabel;

  /// No description provided for @nasUploadRootDirLabel.
  ///
  /// In en, this message translates to:
  /// **'Root'**
  String get nasUploadRootDirLabel;

  /// No description provided for @nasUploadNewFolderBtn.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get nasUploadNewFolderBtn;

  /// No description provided for @nasUploadNewFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Create remote folder'**
  String get nasUploadNewFolderTitle;

  /// No description provided for @nasUploadNewFolderHint.
  ///
  /// In en, this message translates to:
  /// **'Folder name (e.g. PhoneBackup)'**
  String get nasUploadNewFolderHint;

  /// No description provided for @nasUploadDirEmpty.
  ///
  /// In en, this message translates to:
  /// **'No subfolders here'**
  String get nasUploadDirEmpty;

  /// No description provided for @nasUploadConflictLabel.
  ///
  /// In en, this message translates to:
  /// **'If file exists'**
  String get nasUploadConflictLabel;

  /// No description provided for @nasUploadConflictRename.
  ///
  /// In en, this message translates to:
  /// **'Auto-rename'**
  String get nasUploadConflictRename;

  /// No description provided for @nasUploadConflictSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get nasUploadConflictSkip;

  /// No description provided for @nasUploadConflictOverwrite.
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get nasUploadConflictOverwrite;

  /// No description provided for @nasUploadDeleteLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Clean up local source after upload'**
  String get nasUploadDeleteLocalTitle;

  /// No description provided for @nasUploadDeleteLocalSub.
  ///
  /// In en, this message translates to:
  /// **'Only removes successfully uploaded files per your delete preference to free phone storage'**
  String get nasUploadDeleteLocalSub;

  /// No description provided for @nasUploadStartBtn.
  ///
  /// In en, this message translates to:
  /// **'Start upload'**
  String get nasUploadStartBtn;

  /// No description provided for @nasUploadEnqueuedToast.
  ///
  /// In en, this message translates to:
  /// **'Added {count} video(s) to upload queue'**
  String nasUploadEnqueuedToast(String count);

  /// No description provided for @nasUploadViewProgressBtn.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get nasUploadViewProgressBtn;

  /// No description provided for @libCacheTabUploads.
  ///
  /// In en, this message translates to:
  /// **'Uploads ({count})'**
  String libCacheTabUploads(String count);

  /// No description provided for @libCacheTabUploadsActive.
  ///
  /// In en, this message translates to:
  /// **'Uploads ({count} · {active} active)'**
  String libCacheTabUploadsActive(String count, String active);

  /// No description provided for @proTierYear1.
  ///
  /// In en, this message translates to:
  /// **'1-Year Pro'**
  String get proTierYear1;

  /// No description provided for @proTierYear3.
  ///
  /// In en, this message translates to:
  /// **'3-Year Pro'**
  String get proTierYear3;

  /// No description provided for @proTierYear5.
  ///
  /// In en, this message translates to:
  /// **'5-Year Pro'**
  String get proTierYear5;

  /// No description provided for @proActivatedStatusWithExpiry.
  ///
  /// In en, this message translates to:
  /// **'Active: {tier} (ID {id}) · Valid until {date} ({days}d left)'**
  String proActivatedStatusWithExpiry(
    String tier,
    String id,
    String date,
    int days,
  );

  /// No description provided for @proValidUntilShort.
  ///
  /// In en, this message translates to:
  /// **'Valid until {date}'**
  String proValidUntilShort(String date);

  /// No description provided for @proClockRollbackWarning.
  ///
  /// In en, this message translates to:
  /// **'System clock rollback detected. Term-based Pro access is paused until automatic date & time are restored (lifetime keys are unaffected).'**
  String get proClockRollbackWarning;

  /// No description provided for @proPlanYear1Title.
  ///
  /// In en, this message translates to:
  /// **'1-Year Plan'**
  String get proPlanYear1Title;

  /// No description provided for @proPlanYear1Sub.
  ///
  /// In en, this message translates to:
  /// **'Easy start · 1 full year of Pro'**
  String get proPlanYear1Sub;

  /// No description provided for @proPlanYear3Title.
  ///
  /// In en, this message translates to:
  /// **'3-Year Plan'**
  String get proPlanYear3Title;

  /// No description provided for @proPlanYear3Sub.
  ///
  /// In en, this message translates to:
  /// **'Legacy plan (discontinued)'**
  String get proPlanYear3Sub;

  /// No description provided for @proPlanLifetimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Lifetime Plan'**
  String get proPlanLifetimeTitle;

  /// No description provided for @proPlanLifetimeSub.
  ///
  /// In en, this message translates to:
  /// **'Just ¥5 more · True lifetime · Future updates included'**
  String get proPlanLifetimeSub;

  /// No description provided for @proPlanRecommendedBadge.
  ///
  /// In en, this message translates to:
  /// **'BEST VALUE'**
  String get proPlanRecommendedBadge;

  /// No description provided for @proFreeAlwaysAvailableNote.
  ///
  /// In en, this message translates to:
  /// **'Free tier includes local/NAS playback, manual tags, 4 themes, and 3 sniffed downloads/day. Core free features remain available forever even after a term plan expires.'**
  String get proFreeAlwaysAvailableNote;

  /// No description provided for @proCopiedMallUrl.
  ///
  /// In en, this message translates to:
  /// **'Copied store link: {url}'**
  String proCopiedMallUrl(String url);

  /// No description provided for @proCopiedMallUrlGuide.
  ///
  /// In en, this message translates to:
  /// **'Copied authorized store link. Open in your browser to purchase and receive your key automatically.'**
  String get proCopiedMallUrlGuide;

  /// No description provided for @proCopyMallBuyBtn.
  ///
  /// In en, this message translates to:
  /// **'Copy Authorized Store Link'**
  String get proCopyMallBuyBtn;

  /// No description provided for @proOpenMallBuyBtn.
  ///
  /// In en, this message translates to:
  /// **'Open Authorized Store'**
  String get proOpenMallBuyBtn;

  /// No description provided for @proOpenGithubBtn.
  ///
  /// In en, this message translates to:
  /// **'Open GitHub Repository'**
  String get proOpenGithubBtn;

  /// No description provided for @proSupportQqFooter.
  ///
  /// In en, this message translates to:
  /// **'Support · chat · feedback · custom requests: QQ Group {group} (tap to copy)'**
  String proSupportQqFooter(String group);

  /// No description provided for @welcomeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to AIxPlayer'**
  String get welcomeDialogTitle;

  /// No description provided for @welcomeTagline.
  ///
  /// In en, this message translates to:
  /// **'A local short-video player even better than TikTok'**
  String get welcomeTagline;

  /// No description provided for @welcomePoint1Title.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security Promise'**
  String get welcomePoint1Title;

  /// No description provided for @welcomePoint1Body.
  ///
  /// In en, this message translates to:
  /// **'AIxPlayer never uploads your local files. Zero ads, zero telemetry, zero hidden background malware — open source for full transparency.'**
  String get welcomePoint1Body;

  /// No description provided for @welcomePoint2Title.
  ///
  /// In en, this message translates to:
  /// **'Free Tier Covers Everyday Use'**
  String get welcomePoint2Title;

  /// No description provided for @welcomePoint2Body.
  ///
  /// In en, this message translates to:
  /// **'Local & NAS playback, manual tags, 4 free themes, and 3 sniffed downloads/day stay free — built with passion.'**
  String get welcomePoint2Body;

  /// No description provided for @welcomePoint3Title.
  ///
  /// In en, this message translates to:
  /// **'A Note from the Developer'**
  String get welcomePoint3Title;

  /// No description provided for @welcomePoint3Body.
  ///
  /// In en, this message translates to:
  /// **'Built by a developer with years of mobile experience, spending billions of tokens on top-tier paid AI models over weeks of late nights. If you enjoy it, consider a Pro plan to support ongoing updates — thanks to AI lowering software costs, great tools can stay affordable and keep evolving.'**
  String get welcomePoint3Body;

  /// No description provided for @welcomeViewDetailsBtn.
  ///
  /// In en, this message translates to:
  /// **'Learn More'**
  String get welcomeViewDetailsBtn;

  /// No description provided for @welcomeConfirmBtn.
  ///
  /// In en, this message translates to:
  /// **'Got It, Let\'s Go'**
  String get welcomeConfirmBtn;

  /// No description provided for @aboutAppTitle.
  ///
  /// In en, this message translates to:
  /// **'About App & Author'**
  String get aboutAppTitle;

  /// No description provided for @aboutAppEntrySub.
  ///
  /// In en, this message translates to:
  /// **'Version, updates & developer note'**
  String get aboutAppEntrySub;

  /// No description provided for @aboutTrustBadges.
  ///
  /// In en, this message translates to:
  /// **'No Ads · No Telemetry · Data Stays Local'**
  String get aboutTrustBadges;

  /// No description provided for @aboutPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security Promise'**
  String get aboutPrivacyTitle;

  /// No description provided for @aboutPrivacyPoint1.
  ///
  /// In en, this message translates to:
  /// **'Never uploads your local videos, photos, or private files.'**
  String get aboutPrivacyPoint1;

  /// No description provided for @aboutPrivacyPoint2.
  ///
  /// In en, this message translates to:
  /// **'No background viruses, trojans, stealth tasks, or hidden tracking.'**
  String get aboutPrivacyPoint2;

  /// No description provided for @aboutPrivacyPoint3.
  ///
  /// In en, this message translates to:
  /// **'No splash ads or commercial telemetry — watch history stays strictly on your device.'**
  String get aboutPrivacyPoint3;

  /// No description provided for @aboutPrivacyPoint4.
  ///
  /// In en, this message translates to:
  /// **'Open-source codebase for auditing; Pro keys use offline Ed25519 verification with no account required.'**
  String get aboutPrivacyPoint4;

  /// No description provided for @aboutAuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'About the Author & Story'**
  String get aboutAuthorTitle;

  /// No description provided for @aboutAuthorParagraph1.
  ///
  /// In en, this message translates to:
  /// **'I am an indie developer with years of mobile engineering experience. To build a truly smooth, private, no-nonsense local & NAS short-video player, I spent weeks of late nights in the AI era leveraging top-tier paid models and billions of tokens to polish AIxPlayer.'**
  String get aboutAuthorParagraph1;

  /// No description provided for @aboutAuthorParagraph2.
  ///
  /// In en, this message translates to:
  /// **'The free tier already covers everyday needs for most users — feel free to enjoy it as long as you like.'**
  String get aboutAuthorParagraph2;

  /// No description provided for @aboutAuthorParagraph3.
  ///
  /// In en, this message translates to:
  /// **'If AIxPlayer genuinely helps you, consider supporting with a Pro plan. Pricing is kept modest (1-Year ¥4.9 / Lifetime ¥9.9) — AI has brought software costs down, and I hope fair pricing helps thoughtful indie software survive and keep improving.'**
  String get aboutAuthorParagraph3;

  /// No description provided for @aboutLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'Support & Community'**
  String get aboutLinksTitle;

  /// No description provided for @aboutViewProBtn.
  ///
  /// In en, this message translates to:
  /// **'View Pro Benefits & 2-Tier Pricing'**
  String get aboutViewProBtn;

  /// No description provided for @aboutCopyQqBtn.
  ///
  /// In en, this message translates to:
  /// **'Copy QQ Group {group}'**
  String aboutCopyQqBtn(String group);

  /// No description provided for @aboutCopyQqSub.
  ///
  /// In en, this message translates to:
  /// **'Support · chat · feedback · custom requests'**
  String get aboutCopyQqSub;

  /// No description provided for @aboutCopyGithubBtn.
  ///
  /// In en, this message translates to:
  /// **'Copy GitHub Repository URL'**
  String get aboutCopyGithubBtn;

  /// No description provided for @proPasteKeyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Paste from clipboard'**
  String get proPasteKeyTooltip;

  /// No description provided for @proActivateBuyCardTitle.
  ///
  /// In en, this message translates to:
  /// **'No key yet? View Benefits & Plans'**
  String get proActivateBuyCardTitle;

  /// No description provided for @proActivateBuyCardSubZh.
  ///
  /// In en, this message translates to:
  /// **'1-Year ¥4.9 · Lifetime ¥9.9'**
  String get proActivateBuyCardSubZh;

  /// No description provided for @proActivateBuyCardSubIntl.
  ///
  /// In en, this message translates to:
  /// **'View Pro benefits & get a license key'**
  String get proActivateBuyCardSubIntl;

  /// No description provided for @proActivateSupportQqLine.
  ///
  /// In en, this message translates to:
  /// **'QQ Group {group} (support/custom · tap to copy)'**
  String proActivateSupportQqLine(String group);

  /// No description provided for @proActivateSupportQqBuyLine.
  ///
  /// In en, this message translates to:
  /// **'QQ Group {group} (buy/support/custom · tap to copy)'**
  String proActivateSupportQqBuyLine(String group);

  /// No description provided for @proHowToBuyStepsQqZh.
  ///
  /// In en, this message translates to:
  /// **'1. Copy the official QQ group number below and join\n2. Contact the admin to get your offline key (AIX-...)\n3. Paste it back in the app to unlock all Pro features'**
  String get proHowToBuyStepsQqZh;

  /// No description provided for @proCopyQqGroupBuyBtn.
  ///
  /// In en, this message translates to:
  /// **'Copy QQ Group {group} to Buy'**
  String proCopyQqGroupBuyBtn(String group);

  /// No description provided for @proPlanSelectedDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'{plan} ({price})'**
  String proPlanSelectedDialogTitle(String plan, String price);

  /// No description provided for @proPlanSelectedDialogBodyQq.
  ///
  /// In en, this message translates to:
  /// **'Offline license keys are issued via our community group. Join official QQ group {group} and message the admin for \"{plan}\". Paste your AIX-... key back here to unlock instantly.'**
  String proPlanSelectedDialogBodyQq(String group, String plan);

  /// No description provided for @proPlanSelectedDialogBodyMall.
  ///
  /// In en, this message translates to:
  /// **'Tap below to open the authorized store, choose \"{plan}\", and receive your offline key (AIX-...) automatically.'**
  String proPlanSelectedDialogBodyMall(String plan);

  /// No description provided for @proPlanSelectedDialogBodyIntl.
  ///
  /// In en, this message translates to:
  /// **'Tap below to open the official GitHub repository and open an Issue mentioning \"{plan}\" to request your offline key (AIX-...).'**
  String proPlanSelectedDialogBodyIntl(String plan);

  /// No description provided for @setNetCachePlaybackSection.
  ///
  /// In en, this message translates to:
  /// **'Playback Buffer & Preload'**
  String get setNetCachePlaybackSection;

  /// No description provided for @setNetCacheBufferCapTitle.
  ///
  /// In en, this message translates to:
  /// **'Player Buffer Limit'**
  String get setNetCacheBufferCapTitle;

  /// No description provided for @setNetCacheBufferCapSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Player Buffer Limit'**
  String get setNetCacheBufferCapSheetTitle;

  /// No description provided for @setNetCachePreloadModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Adjacent Video Preload'**
  String get setNetCachePreloadModeTitle;

  /// No description provided for @setNetCachePreloadModeSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Preload Mode'**
  String get setNetCachePreloadModeSheetTitle;

  /// No description provided for @playerBufferAdaptiveAuto.
  ///
  /// In en, this message translates to:
  /// **'Smart Adaptive (Recommended)'**
  String get playerBufferAdaptiveAuto;

  /// No description provided for @playerBufferAdaptiveAutoDesc.
  ///
  /// In en, this message translates to:
  /// **'Dynamically tunes buffer ceiling, HTTP window, and preload budget from live throughput, TTFB, and video bitrate'**
  String get playerBufferAdaptiveAutoDesc;

  /// No description provided for @playerBufferLight8Mb.
  ///
  /// In en, this message translates to:
  /// **'8 MB (Fast Start)'**
  String get playerBufferLight8Mb;

  /// No description provided for @playerBufferLight8MbDesc.
  ///
  /// In en, this message translates to:
  /// **'Minimal memory & instant start, ideal for low-RAM phones or cellular networks'**
  String get playerBufferLight8MbDesc;

  /// No description provided for @playerBufferBalanced32Mb.
  ///
  /// In en, this message translates to:
  /// **'32 MB (Balanced · Recommended)'**
  String get playerBufferBalanced32Mb;

  /// No description provided for @playerBufferBalanced32MbDesc.
  ///
  /// In en, this message translates to:
  /// **'Balanced first-frame speed and smooth seek-back caching (neighbor preloads stay 4 MB)'**
  String get playerBufferBalanced32MbDesc;

  /// No description provided for @playerBufferLarge64Mb.
  ///
  /// In en, this message translates to:
  /// **'64 MB (Large)'**
  String get playerBufferLarge64Mb;

  /// No description provided for @playerBufferLarge64MbDesc.
  ///
  /// In en, this message translates to:
  /// **'Larger read-ahead & seek-back window for high-bitrate 4K NAS streams'**
  String get playerBufferLarge64MbDesc;

  /// No description provided for @playerBufferUltra128Mb.
  ///
  /// In en, this message translates to:
  /// **'128 MB (Ultra)'**
  String get playerBufferUltra128Mb;

  /// No description provided for @playerBufferUltra128MbDesc.
  ///
  /// In en, this message translates to:
  /// **'Maximum demuxer cache for high-RAM devices on fast wired/Wi-Fi LANs'**
  String get playerBufferUltra128MbDesc;

  /// No description provided for @feedPreloadOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get feedPreloadOff;

  /// No description provided for @feedPreloadOffDesc.
  ///
  /// In en, this message translates to:
  /// **'Load only the active video; zero background bandwidth or NAS concurrency'**
  String get feedPreloadOffDesc;

  /// No description provided for @feedPreloadLight.
  ///
  /// In en, this message translates to:
  /// **'Light (Recommended)'**
  String get feedPreloadLight;

  /// No description provided for @feedPreloadLightDesc.
  ///
  /// In en, this message translates to:
  /// **'Preloads 4 MB / 2 s of the next video only after the current video starts rendering'**
  String get feedPreloadLightDesc;

  /// No description provided for @feedPreloadAggressive.
  ///
  /// In en, this message translates to:
  /// **'Aggressive'**
  String get feedPreloadAggressive;

  /// No description provided for @feedPreloadAggressiveDesc.
  ///
  /// In en, this message translates to:
  /// **'Preloads both adjacent directions after playback starts for instant back-and-forth swiping'**
  String get feedPreloadAggressiveDesc;

  /// No description provided for @libBatchMoveBtn.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get libBatchMoveBtn;

  /// No description provided for @moveToFolderSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to Folder'**
  String get moveToFolderSheetTitle;

  /// No description provided for @moveToFolderSummaryCount.
  ///
  /// In en, this message translates to:
  /// **'Move {count} video(s) physically'**
  String moveToFolderSummaryCount(String count);

  /// No description provided for @moveToFolderHintBanner.
  ///
  /// In en, this message translates to:
  /// **'Files will be physically moved to the target folder (visible on other devices via NAS). Favorites, tags, progress, and covers are preserved.'**
  String get moveToFolderHintBanner;

  /// No description provided for @moveToFolderConfirmBtn.
  ///
  /// In en, this message translates to:
  /// **'Move Here'**
  String get moveToFolderConfirmBtn;

  /// No description provided for @moveToFolderLocalRootLabel.
  ///
  /// In en, this message translates to:
  /// **'Storage Root'**
  String get moveToFolderLocalRootLabel;

  /// No description provided for @moveToFolderNewFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'New Folder'**
  String get moveToFolderNewFolderTitle;

  /// No description provided for @moveToFolderNewFolderHint.
  ///
  /// In en, this message translates to:
  /// **'Folder name (e.g. Favorites)'**
  String get moveToFolderNewFolderHint;

  /// No description provided for @moveToFolderMultiSourceError.
  ///
  /// In en, this message translates to:
  /// **'Selected videos belong to multiple sources. Please filter to a single source before moving.'**
  String get moveToFolderMultiSourceError;

  /// No description provided for @moveToFolderUnsupportedSource.
  ///
  /// In en, this message translates to:
  /// **'This source does not support moving files.'**
  String get moveToFolderUnsupportedSource;

  /// No description provided for @moveToFolderCrossShareUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Moving across SMB share roots is not supported yet.'**
  String get moveToFolderCrossShareUnsupported;

  /// No description provided for @moveToFolderWebDavUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This WebDAV server does not support server-side MOVE.'**
  String get moveToFolderWebDavUnsupported;

  /// No description provided for @moveToFolderNeedPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'All Files Access Required'**
  String get moveToFolderNeedPermissionTitle;

  /// No description provided for @moveToFolderNeedPermissionBody.
  ///
  /// In en, this message translates to:
  /// **'On Android 11+, moving local videos to another folder requires All Files Access permission. Open settings now?'**
  String get moveToFolderNeedPermissionBody;

  /// No description provided for @moveToFolderProgress.
  ///
  /// In en, this message translates to:
  /// **'Moving {current}/{total}…'**
  String moveToFolderProgress(String current, String total);

  /// No description provided for @moveToFolderDoneSummary.
  ///
  /// In en, this message translates to:
  /// **'Done: {moved} moved, {skipped} skipped, {failed} failed'**
  String moveToFolderDoneSummary(String moved, String skipped, String failed);

  /// No description provided for @debugLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Debug Logs'**
  String get debugLogTitle;

  /// No description provided for @debugLogEntrySubOff.
  ///
  /// In en, this message translates to:
  /// **'Disabled · Enable only for troubleshooting'**
  String get debugLogEntrySubOff;

  /// No description provided for @debugLogEntrySubOn.
  ///
  /// In en, this message translates to:
  /// **'Enabled · {count} entries'**
  String debugLogEntrySubOn(String count);

  /// No description provided for @debugLogSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search logs…'**
  String get debugLogSearchHint;

  /// No description provided for @debugLogPrevMatch.
  ///
  /// In en, this message translates to:
  /// **'Previous match'**
  String get debugLogPrevMatch;

  /// No description provided for @debugLogNextMatch.
  ///
  /// In en, this message translates to:
  /// **'Next match'**
  String get debugLogNextMatch;

  /// No description provided for @debugLogFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get debugLogFilterAll;

  /// No description provided for @debugLogFilterError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get debugLogFilterError;

  /// No description provided for @debugLogFilterWarn.
  ///
  /// In en, this message translates to:
  /// **'Warn'**
  String get debugLogFilterWarn;

  /// No description provided for @debugLogFilterPerf.
  ///
  /// In en, this message translates to:
  /// **'Perf'**
  String get debugLogFilterPerf;

  /// No description provided for @debugLogFilterInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get debugLogFilterInfo;

  /// No description provided for @debugLogEmptyDisabled.
  ///
  /// In en, this message translates to:
  /// **'Debug logging is off.\nEnable it below and reproduce the issue to collect diagnostic logs.'**
  String get debugLogEmptyDisabled;

  /// No description provided for @debugLogEmptyNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No log entries match your current filter or search.'**
  String get debugLogEmptyNoMatches;

  /// No description provided for @debugLogEmptyWaiting.
  ///
  /// In en, this message translates to:
  /// **'Logging is active. Waiting for new entries…\n(Play or swipe videos to capture timing and status logs)'**
  String get debugLogEmptyWaiting;

  /// No description provided for @debugLogCopyBtn.
  ///
  /// In en, this message translates to:
  /// **'Copy Logs'**
  String get debugLogCopyBtn;

  /// No description provided for @debugLogExportBtn.
  ///
  /// In en, this message translates to:
  /// **'Download / Export'**
  String get debugLogExportBtn;

  /// No description provided for @debugLogFeedbackBtn.
  ///
  /// In en, this message translates to:
  /// **'Copy Bug Report Template'**
  String get debugLogFeedbackBtn;

  /// No description provided for @debugLogCopiedSnack.
  ///
  /// In en, this message translates to:
  /// **'Copied debug logs ({count} entries, secrets redacted)'**
  String debugLogCopiedSnack(String count);

  /// No description provided for @debugLogLineCopiedSnack.
  ///
  /// In en, this message translates to:
  /// **'Log entry copied'**
  String get debugLogLineCopiedSnack;

  /// No description provided for @debugLogFeedbackCopiedSnack.
  ///
  /// In en, this message translates to:
  /// **'Copied report template. Paste it and add issue details.'**
  String get debugLogFeedbackCopiedSnack;

  /// No description provided for @debugLogExportedSnack.
  ///
  /// In en, this message translates to:
  /// **'Debug log exported to file'**
  String get debugLogExportedSnack;

  /// No description provided for @debugLogExportFallbackSnack.
  ///
  /// In en, this message translates to:
  /// **'Save canceled — copied logs to clipboard instead'**
  String get debugLogExportFallbackSnack;

  /// No description provided for @debugLogExportDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Debug Logs'**
  String get debugLogExportDialogTitle;

  /// No description provided for @debugLogSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable Debug Logging'**
  String get debugLogSwitchTitle;

  /// No description provided for @debugLogSwitchSubOn.
  ///
  /// In en, this message translates to:
  /// **'Local only · {count} entries captured'**
  String debugLogSwitchSubOn(String count);

  /// No description provided for @debugLogSwitchSubOff.
  ///
  /// In en, this message translates to:
  /// **'Off by default · Keeps recent errors in memory only'**
  String get debugLogSwitchSubOff;

  /// No description provided for @debugLogMaxLinesTitle.
  ///
  /// In en, this message translates to:
  /// **'Max Log Lines'**
  String get debugLogMaxLinesTitle;

  /// No description provided for @debugLogMaxLinesSub.
  ///
  /// In en, this message translates to:
  /// **'Current {current} lines (default 5000)'**
  String debugLogMaxLinesSub(String current);

  /// No description provided for @debugLogMaskPathsTitle.
  ///
  /// In en, this message translates to:
  /// **'Hide Filenames & Paths on Export'**
  String get debugLogMaskPathsTitle;

  /// No description provided for @debugLogMaskPathsSub.
  ///
  /// In en, this message translates to:
  /// **'Passwords, tokens, and license keys are always redacted'**
  String get debugLogMaskPathsSub;

  /// No description provided for @debugLogClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear All Logs'**
  String get debugLogClearTitle;

  /// No description provided for @debugLogClearSub.
  ///
  /// In en, this message translates to:
  /// **'Deletes both in-memory and local log file'**
  String get debugLogClearSub;

  /// No description provided for @debugLogClearConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear debug logs?'**
  String get debugLogClearConfirmTitle;

  /// No description provided for @debugLogClearConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'All saved log entries will be deleted permanently.'**
  String get debugLogClearConfirmBody;

  /// No description provided for @debugLogClearedSnack.
  ///
  /// In en, this message translates to:
  /// **'All debug logs cleared'**
  String get debugLogClearedSnack;

  /// No description provided for @debugLogPrivacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Stored locally only · Never auto-uploaded · Exported only when you tap Copy or Export'**
  String get debugLogPrivacyNotice;

  /// No description provided for @debugLogJumpBottomTooltip.
  ///
  /// In en, this message translates to:
  /// **'Jump to latest'**
  String get debugLogJumpBottomTooltip;

  /// No description provided for @debugLogClearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear logs'**
  String get debugLogClearTooltip;
}

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();

  @override
  Future<AppStrings> load(Locale locale) {
    return SynchronousFuture<AppStrings>(lookupAppStrings(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'th',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppStringsDelegate old) => false;
}

AppStrings lookupAppStrings(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppStringsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppStringsAr();
    case 'de':
      return AppStringsDe();
    case 'en':
      return AppStringsEn();
    case 'es':
      return AppStringsEs();
    case 'fr':
      return AppStringsFr();
    case 'hi':
      return AppStringsHi();
    case 'id':
      return AppStringsId();
    case 'it':
      return AppStringsIt();
    case 'ja':
      return AppStringsJa();
    case 'ko':
      return AppStringsKo();
    case 'nl':
      return AppStringsNl();
    case 'pl':
      return AppStringsPl();
    case 'pt':
      return AppStringsPt();
    case 'ru':
      return AppStringsRu();
    case 'th':
      return AppStringsTh();
    case 'tr':
      return AppStringsTr();
    case 'uk':
      return AppStringsUk();
    case 'vi':
      return AppStringsVi();
    case 'zh':
      return AppStringsZh();
  }

  throw FlutterError(
    'AppStrings.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
