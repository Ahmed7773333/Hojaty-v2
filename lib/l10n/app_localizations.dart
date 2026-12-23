import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
    Locale('en'),
  ];

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguage;

  /// No description provided for @chooseLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can change the language later in settings'**
  String get chooseLanguageSubtitle;

  /// No description provided for @arabicLanguage.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabicLanguage;

  /// No description provided for @arabicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabicSubtitle;

  /// No description provided for @englishLanguage.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishLanguage;

  /// No description provided for @englishSubtitle.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishSubtitle;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @skipAll.
  ///
  /// In en, this message translates to:
  /// **'Skip all'**
  String get skipAll;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @deleteDownloadConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this book ?'**
  String get deleteDownloadConfirm;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Start now'**
  String get getStarted;

  /// No description provided for @quranFehres.
  ///
  /// In en, this message translates to:
  /// **'Quran Fehres'**
  String get quranFehres;

  /// No description provided for @onboardingSlide1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Accurate times for every prayer'**
  String get onboardingSlide1Subtitle;

  /// No description provided for @onboardingSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'Your prayer on time'**
  String get onboardingSlide1Title;

  /// No description provided for @onboardingSlide1Desc.
  ///
  /// In en, this message translates to:
  /// **'We provide accurate prayer times based on your location, with notifications reminding you of every prayer on time.'**
  String get onboardingSlide1Desc;

  /// No description provided for @onboardingSlide2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Read and glorify at any time'**
  String get onboardingSlide2Subtitle;

  /// No description provided for @onboardingSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Quran and Athkar always with you'**
  String get onboardingSlide2Title;

  /// No description provided for @onboardingSlide2Desc.
  ///
  /// In en, this message translates to:
  /// **'Browse the Holy Quran with a peaceful reading experience, and perform morning and evening Athkar with an interactive counter.'**
  String get onboardingSlide2Desc;

  /// No description provided for @onboardingSlide3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Smart believer feature'**
  String get onboardingSlide3Subtitle;

  /// No description provided for @onboardingSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Hojaty'**
  String get onboardingSlide3Title;

  /// No description provided for @onboardingSlide3Desc.
  ///
  /// In en, this message translates to:
  /// **'When someone calls you during prayer, \"I am praying\" is sent to them automatically — because prayer time is sacred.'**
  String get onboardingSlide3Desc;

  /// No description provided for @onboardingSlide4Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Hijri calendar and occasions'**
  String get onboardingSlide4Subtitle;

  /// No description provided for @onboardingSlide4Title.
  ///
  /// In en, this message translates to:
  /// **'Stay close to your religious occasions'**
  String get onboardingSlide4Title;

  /// No description provided for @onboardingSlide4Desc.
  ///
  /// In en, this message translates to:
  /// **'Follow Islamic occasions, fasting days and Ramadan Imsakiya, with notifications reminding you before each occasion.'**
  String get onboardingSlide4Desc;

  /// No description provided for @homeLocation.
  ///
  /// In en, this message translates to:
  /// **'Cairo, Egypt'**
  String get homeLocation;

  /// No description provided for @homeGregorianDate.
  ///
  /// In en, this message translates to:
  /// **'Saturday, 16 August 2026'**
  String get homeGregorianDate;

  /// No description provided for @homeHijriDate.
  ///
  /// In en, this message translates to:
  /// **'18 Muharram 1447 AH'**
  String get homeHijriDate;

  /// No description provided for @nextPrayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Next Prayer'**
  String get nextPrayerTitle;

  /// No description provided for @nextPrayerRemaining.
  ///
  /// In en, this message translates to:
  /// **'Time Remaining'**
  String get nextPrayerRemaining;

  /// No description provided for @upcomingOccasionBanner.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Occasion: {title} — {days} days left'**
  String upcomingOccasionBanner(Object days, Object title);

  /// No description provided for @prayerTimesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get prayerTimesSectionTitle;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @currentPrayerBadge.
  ///
  /// In en, this message translates to:
  /// **'Current Prayer'**
  String get currentPrayerBadge;

  /// No description provided for @nextPrayerBadge.
  ///
  /// In en, this message translates to:
  /// **'Next Prayer'**
  String get nextPrayerBadge;

  /// No description provided for @fajr.
  ///
  /// In en, this message translates to:
  /// **'Fajr'**
  String get fajr;

  /// No description provided for @sunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get sunrise;

  /// No description provided for @dhuhr.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr'**
  String get dhuhr;

  /// No description provided for @asr.
  ///
  /// In en, this message translates to:
  /// **'Asr'**
  String get asr;

  /// No description provided for @maghrib.
  ///
  /// In en, this message translates to:
  /// **'Maghrib'**
  String get maghrib;

  /// No description provided for @isha.
  ///
  /// In en, this message translates to:
  /// **'Isha'**
  String get isha;

  /// No description provided for @quickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick Access'**
  String get quickAccess;

  /// No description provided for @quranKareem.
  ///
  /// In en, this message translates to:
  /// **'Holy Quran'**
  String get quranKareem;

  /// No description provided for @continueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReading;

  /// No description provided for @quranStatsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'114 Surahs - 30 Juz - 60 Hizb'**
  String get quranStatsSubtitle;

  /// No description provided for @searchSurahHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a surah...'**
  String get searchSurahHint;

  /// No description provided for @surahsListTitle.
  ///
  /// In en, this message translates to:
  /// **'Surahs List'**
  String get surahsListTitle;

  /// No description provided for @surahBaqarah.
  ///
  /// In en, this message translates to:
  /// **'Surah Al-Baqarah'**
  String get surahBaqarah;

  /// No description provided for @ayahNumber.
  ///
  /// In en, this message translates to:
  /// **'Ayah {number}'**
  String ayahNumber(Object number);

  /// No description provided for @ayahCountText.
  ///
  /// In en, this message translates to:
  /// **'{count} Ayahs'**
  String ayahCountText(Object count);

  /// No description provided for @meccanType.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get meccanType;

  /// No description provided for @medinanType.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get medinanType;

  /// No description provided for @athkar.
  ///
  /// In en, this message translates to:
  /// **'Athkar'**
  String get athkar;

  /// No description provided for @morningAthkar.
  ///
  /// In en, this message translates to:
  /// **'Morning Athkar'**
  String get morningAthkar;

  /// No description provided for @eveningAthkar.
  ///
  /// In en, this message translates to:
  /// **'Evening Athkar'**
  String get eveningAthkar;

  /// No description provided for @sleepAthkar.
  ///
  /// In en, this message translates to:
  /// **'Sleep Athkar'**
  String get sleepAthkar;

  /// No description provided for @afterPrayerAthkar.
  ///
  /// In en, this message translates to:
  /// **'After Prayer Athkar'**
  String get afterPrayerAthkar;

  /// No description provided for @miscAthkar.
  ///
  /// In en, this message translates to:
  /// **'Various Athkar'**
  String get miscAthkar;

  /// No description provided for @electronicSebha.
  ///
  /// In en, this message translates to:
  /// **'Electronic Sebha'**
  String get electronicSebha;

  /// No description provided for @sebhaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Electronic counter for your tasbeeh'**
  String get sebhaSubtitle;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @salatAlIstikhara.
  ///
  /// In en, this message translates to:
  /// **'Salat Al-Istikhara'**
  String get salatAlIstikhara;

  /// No description provided for @athkarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Athkar for Muslims'**
  String get athkarSubtitle;

  /// No description provided for @countThikr.
  ///
  /// In en, this message translates to:
  /// **'{count} Athkar'**
  String countThikr(Object count);

  /// No description provided for @requiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredLabel;

  /// No description provided for @timesUnit.
  ///
  /// In en, this message translates to:
  /// **'{count} Time'**
  String timesUnit(Object count);

  /// No description provided for @tapLabel.
  ///
  /// In en, this message translates to:
  /// **'Tap'**
  String get tapLabel;

  /// No description provided for @istikharaStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Steps'**
  String get istikharaStepsTitle;

  /// No description provided for @istikharaDuaTitle.
  ///
  /// In en, this message translates to:
  /// **'Supplication After Prayer:'**
  String get istikharaDuaTitle;

  /// No description provided for @occasions.
  ///
  /// In en, this message translates to:
  /// **'Occasions'**
  String get occasions;

  /// No description provided for @occasionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Islamic Occasions'**
  String get occasionsTitle;

  /// No description provided for @occasionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hijri Calendar & Religious Occasions'**
  String get occasionsSubtitle;

  /// No description provided for @tabOccasions.
  ///
  /// In en, this message translates to:
  /// **'Occasions'**
  String get tabOccasions;

  /// No description provided for @tabCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get tabCalendar;

  /// No description provided for @tabRamadan.
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get tabRamadan;

  /// No description provided for @upcomingOccasion.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Occasion'**
  String get upcomingOccasion;

  /// No description provided for @upcomingOccasionsList.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Occasions'**
  String get upcomingOccasionsList;

  /// No description provided for @prophetBirthday.
  ///
  /// In en, this message translates to:
  /// **'Prophet\'s Birthday'**
  String get prophetBirthday;

  /// No description provided for @eidAlAdha.
  ///
  /// In en, this message translates to:
  /// **'Eid Al-Adha'**
  String get eidAlAdha;

  /// No description provided for @hijriNewYear.
  ///
  /// In en, this message translates to:
  /// **'Hijri New Year'**
  String get hijriNewYear;

  /// No description provided for @ashura.
  ///
  /// In en, this message translates to:
  /// **'Ashura'**
  String get ashura;

  /// No description provided for @daysRemainingUnit.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String daysRemainingUnit(Object count);

  /// No description provided for @daysRemainingText.
  ///
  /// In en, this message translates to:
  /// **'{count} days left'**
  String daysRemainingText(Object count);

  /// No description provided for @hijriCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Hijri Calendar'**
  String get hijriCalendarTitle;

  /// No description provided for @gregorianCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Gregorian Calendar'**
  String get gregorianCalendarTitle;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @returnToToday.
  ///
  /// In en, this message translates to:
  /// **'Back to Today'**
  String get returnToToday;

  /// No description provided for @ramadanKareem.
  ///
  /// In en, this message translates to:
  /// **'Ramadan Kareem'**
  String get ramadanKareem;

  /// No description provided for @ramadanDay1Title.
  ///
  /// In en, this message translates to:
  /// **'Day 1 of Ramadan'**
  String get ramadanDay1Title;

  /// No description provided for @ramadanDay1Date.
  ///
  /// In en, this message translates to:
  /// **'1 Ramadan 1448 AH'**
  String get ramadanDay1Date;

  /// No description provided for @remainingOnRamadan.
  ///
  /// In en, this message translates to:
  /// **'Remaining until Ramadan'**
  String get remainingOnRamadan;

  /// No description provided for @ramadanImsakiya.
  ///
  /// In en, this message translates to:
  /// **'Ramadan Imsakiya'**
  String get ramadanImsakiya;

  /// No description provided for @dayColumn.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get dayColumn;

  /// No description provided for @hijriYearLabel.
  ///
  /// In en, this message translates to:
  /// **'{year} AH'**
  String hijriYearLabel(Object year);

  /// No description provided for @occasionDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Occasion Details'**
  String get occasionDetailsTitle;

  /// No description provided for @hijriDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Hijri Date'**
  String get hijriDateLabel;

  /// No description provided for @gregorianDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Gregorian Date'**
  String get gregorianDateLabel;

  /// No description provided for @aboutOccasionLabel.
  ///
  /// In en, this message translates to:
  /// **'About Occasion'**
  String get aboutOccasionLabel;

  /// No description provided for @aboutProphetBirthdayDesc.
  ///
  /// In en, this message translates to:
  /// **'Prophet\'s Birthday commemorates the birth of the Islamic prophet Muhammad, peace be upon him.'**
  String get aboutProphetBirthdayDesc;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Customize your experience'**
  String get settingsSubtitle;

  /// No description provided for @locationAndGovSection.
  ///
  /// In en, this message translates to:
  /// **'Location & Governorate'**
  String get locationAndGovSection;

  /// No description provided for @currentLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Location'**
  String get currentLocationLabel;

  /// No description provided for @governorateLabel.
  ///
  /// In en, this message translates to:
  /// **'Governorate'**
  String get governorateLabel;

  /// No description provided for @cairoLocation.
  ///
  /// In en, this message translates to:
  /// **'Cairo, Egypt'**
  String get cairoLocation;

  /// No description provided for @cairoGov.
  ///
  /// In en, this message translates to:
  /// **'Cairo'**
  String get cairoGov;

  /// No description provided for @prayerTimesAndAdhanSection.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times & Adhan'**
  String get prayerTimesAndAdhanSection;

  /// No description provided for @prayerTimesCalcSettings.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times Calculation Settings'**
  String get prayerTimesCalcSettings;

  /// No description provided for @egyptSurveyAuthority.
  ///
  /// In en, this message translates to:
  /// **'Egyptian General Authority of Survey'**
  String get egyptSurveyAuthority;

  /// No description provided for @notificationTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Notification Type'**
  String get notificationTypeLabel;

  /// No description provided for @prayerAlertsLabel.
  ///
  /// In en, this message translates to:
  /// **'Prayer Alerts'**
  String get prayerAlertsLabel;

  /// No description provided for @notificationsSection.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsSection;

  /// No description provided for @generalNotificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'General Notifications'**
  String get generalNotificationsLabel;

  /// No description provided for @occasionsNotificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Occasions Notifications'**
  String get occasionsNotificationsLabel;

  /// No description provided for @athkarNotificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Athkar Notifications'**
  String get athkarNotificationsLabel;

  /// No description provided for @fontSection.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get fontSection;

  /// No description provided for @fontSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get fontSizeLabel;

  /// No description provided for @fontTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Font Type'**
  String get fontTypeLabel;

  /// No description provided for @naskhFont.
  ///
  /// In en, this message translates to:
  /// **'Naskh'**
  String get naskhFont;

  /// No description provided for @languageAndThemeSection.
  ///
  /// In en, this message translates to:
  /// **'Language & Appearance'**
  String get languageAndThemeSection;

  /// No description provided for @themeSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeSettingsTitle;

  /// No description provided for @themeSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred application theme'**
  String get themeSettingsSubtitle;

  /// No description provided for @lightThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightThemeTitle;

  /// No description provided for @lightThemeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Default bright and clear interface'**
  String get lightThemeSubtitle;

  /// No description provided for @darkThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkThemeTitle;

  /// No description provided for @darkThemeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Calm Islamic dark theme with green and gold tones'**
  String get darkThemeSubtitle;

  /// No description provided for @amoledThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'AMOLED Mode'**
  String get amoledThemeTitle;

  /// No description provided for @amoledThemeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pure black theme optimized for battery saving on OLED screens'**
  String get amoledThemeSubtitle;

  /// No description provided for @darkModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkModeLabel;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @aboutAppSection.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get aboutAppSection;

  /// No description provided for @privacyPolicyLabel.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyLabel;

  /// No description provided for @termsAndConditionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsAndConditionsLabel;

  /// No description provided for @languageSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSettingsTitle;

  /// No description provided for @languageSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose application interface language'**
  String get languageSettingsSubtitle;

  /// No description provided for @prayerCalcSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer & Adhan Settings'**
  String get prayerCalcSettingsTitle;

  /// No description provided for @prayerCalcSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select prayer calculation method'**
  String get prayerCalcSettingsSubtitle;

  /// No description provided for @calcMethodSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times Calculation Method'**
  String get calcMethodSectionTitle;

  /// No description provided for @adhanSoundSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Adhan Sound'**
  String get adhanSoundSectionTitle;

  /// No description provided for @mwlTitle.
  ///
  /// In en, this message translates to:
  /// **'Muslim World League'**
  String get mwlTitle;

  /// No description provided for @mwlDesc.
  ///
  /// In en, this message translates to:
  /// **'Most common in Egypt and Arab countries'**
  String get mwlDesc;

  /// No description provided for @isnaTitle.
  ///
  /// In en, this message translates to:
  /// **'Islamic Society of North America'**
  String get isnaTitle;

  /// No description provided for @isnaDesc.
  ///
  /// In en, this message translates to:
  /// **'ISNA'**
  String get isnaDesc;

  /// No description provided for @egyptSurveyTitle.
  ///
  /// In en, this message translates to:
  /// **'Egyptian General Authority of Survey'**
  String get egyptSurveyTitle;

  /// No description provided for @egyptSurveyDesc.
  ///
  /// In en, this message translates to:
  /// **'Recommended in Egypt'**
  String get egyptSurveyDesc;

  /// No description provided for @ummAlQuraTitle.
  ///
  /// In en, this message translates to:
  /// **'Umm Al-Qura, Makkah'**
  String get ummAlQuraTitle;

  /// No description provided for @ummAlQuraDesc.
  ///
  /// In en, this message translates to:
  /// **'Saudi Arabia'**
  String get ummAlQuraDesc;

  /// No description provided for @karachiTitle.
  ///
  /// In en, this message translates to:
  /// **'University of Islamic Sciences, Karachi'**
  String get karachiTitle;

  /// No description provided for @karachiDesc.
  ///
  /// In en, this message translates to:
  /// **'Pakistan, Afghanistan & India'**
  String get karachiDesc;

  /// No description provided for @adhanMakkah.
  ///
  /// In en, this message translates to:
  /// **'Adhan Makkah Al-Mukarramah'**
  String get adhanMakkah;

  /// No description provided for @adhanMadinah.
  ///
  /// In en, this message translates to:
  /// **'Adhan Al-Madinah Al-Munawwarah'**
  String get adhanMadinah;

  /// No description provided for @adhanAlafasy.
  ///
  /// In en, this message translates to:
  /// **'Traditional'**
  String get adhanAlafasy;

  /// No description provided for @locationSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Location & Governorate'**
  String get locationSettingsTitle;

  /// No description provided for @locationSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set your location for accurate prayer times'**
  String get locationSettingsSubtitle;

  /// No description provided for @fontSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Font Settings'**
  String get fontSettingsTitle;

  /// No description provided for @fontSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Customize font size and style for comfortable reading'**
  String get fontSettingsSubtitle;

  /// No description provided for @fontPreviewText.
  ///
  /// In en, this message translates to:
  /// **'In the name of Allah, the Entirely Merciful, the Especially Merciful'**
  String get fontPreviewText;

  /// No description provided for @fontTypeSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Font Type'**
  String get fontTypeSettingsTitle;

  /// No description provided for @fontTypeSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose font style for Quran and Athkar'**
  String get fontTypeSettingsSubtitle;

  /// No description provided for @fontTypeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Available Font Types'**
  String get fontTypeSectionTitle;

  /// No description provided for @uthmaniFont.
  ///
  /// In en, this message translates to:
  /// **'Uthmani'**
  String get uthmaniFont;

  /// No description provided for @amiriFont.
  ///
  /// In en, this message translates to:
  /// **'Amiri'**
  String get amiriFont;

  /// No description provided for @naskhFontDesc.
  ///
  /// In en, this message translates to:
  /// **'Clear and easy to read'**
  String get naskhFontDesc;

  /// No description provided for @uthmaniFontDesc.
  ///
  /// In en, this message translates to:
  /// **'Standard Quranic script'**
  String get uthmaniFontDesc;

  /// No description provided for @amiriFontDesc.
  ///
  /// In en, this message translates to:
  /// **'Classical Arabic typography'**
  String get amiriFontDesc;

  /// No description provided for @selectedFontLabel.
  ///
  /// In en, this message translates to:
  /// **'Selected Font'**
  String get selectedFontLabel;

  /// No description provided for @privacyPolicyContent.
  ///
  /// In en, this message translates to:
  /// **'We are committed to protecting your privacy and personal data. The Hojaty app stores all your personal information, settings, and AI Assistant chat history inside the local database on your device only, and does not collect, sell, or share your private data with any third parties.'**
  String get privacyPolicyContent;

  /// No description provided for @termsAndConditionsContent.
  ///
  /// In en, this message translates to:
  /// **'By using the Hojaty application, you agree to comply with all terms and guidelines detailed herein. The app is provided for religious purposes including prayer reminders, Quran reading, and daily Athkar.\n\nAI Assistant Disclaimer: The AI Assistant in this app is not a Mufti and does not issue Fatwas (religious rulings). Its role is solely to help you find evidence and references from authentic Islamic sources such as the Holy Quran, Sahih al-Bukhari, Sahih Muslim, and other trusted books of Sunnah.'**
  String get termsAndConditionsContent;

  /// No description provided for @hijriCalendar.
  ///
  /// In en, this message translates to:
  /// **'Hijri Calendar'**
  String get hijriCalendar;

  /// No description provided for @prayerSchedule.
  ///
  /// In en, this message translates to:
  /// **'Full Schedule'**
  String get prayerSchedule;

  /// No description provided for @exclusiveFeature.
  ///
  /// In en, this message translates to:
  /// **'Exclusive Feature'**
  String get exclusiveFeature;

  /// No description provided for @anaOsalyTitle.
  ///
  /// In en, this message translates to:
  /// **'Hojaty'**
  String get anaOsalyTitle;

  /// No description provided for @anaOsalyPromoDesc.
  ///
  /// In en, this message translates to:
  /// **'During prayer time, an automated \"I am praying\" message is sent to callers'**
  String get anaOsalyPromoDesc;

  /// No description provided for @enableFeature.
  ///
  /// In en, this message translates to:
  /// **'Enable Feature'**
  String get enableFeature;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navQuran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get navQuran;

  /// No description provided for @navAthkar.
  ///
  /// In en, this message translates to:
  /// **'Athkar'**
  String get navAthkar;

  /// No description provided for @navOccasions.
  ///
  /// In en, this message translates to:
  /// **'Occasions'**
  String get navOccasions;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @fullPrayerTimesTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get fullPrayerTimesTitle;

  /// No description provided for @prayerTimesAddress.
  ///
  /// In en, this message translates to:
  /// **'2 Hesham Labib, Makram Ebeid, Nasr City, Cairo, Egypt'**
  String get prayerTimesAddress;

  /// No description provided for @changeLocation.
  ///
  /// In en, this message translates to:
  /// **'Change Location'**
  String get changeLocation;

  /// No description provided for @tabTimes.
  ///
  /// In en, this message translates to:
  /// **'Times'**
  String get tabTimes;

  /// No description provided for @tabAdhanSettings.
  ///
  /// In en, this message translates to:
  /// **'Adhan Settings'**
  String get tabAdhanSettings;

  /// No description provided for @tabAnaOsaly.
  ///
  /// In en, this message translates to:
  /// **'Hojaty'**
  String get tabAnaOsaly;

  /// No description provided for @enableAllPrayersNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable All Prayers Notifications'**
  String get enableAllPrayersNotifications;

  /// No description provided for @allPrayersNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Receive notifications before each prayer'**
  String get allPrayersNotificationsDesc;

  /// No description provided for @prayerNotificationTypeSection.
  ///
  /// In en, this message translates to:
  /// **'Prayer Notification Type'**
  String get prayerNotificationTypeSection;

  /// No description provided for @fullAdhanTitle.
  ///
  /// In en, this message translates to:
  /// **'Full Adhan'**
  String get fullAdhanTitle;

  /// No description provided for @fullAdhanDesc.
  ///
  /// In en, this message translates to:
  /// **'Plays full Adhan at prayer time'**
  String get fullAdhanDesc;

  /// No description provided for @shortAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Short Alert'**
  String get shortAlertTitle;

  /// No description provided for @shortAlertDesc.
  ///
  /// In en, this message translates to:
  /// **'\"Allahu Akbar, Allahu Akbar\" then stops'**
  String get shortAlertDesc;

  /// No description provided for @preAdhanReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Pre-Adhan Reminder'**
  String get preAdhanReminderTitle;

  /// No description provided for @preAdhanReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gentle alert to prepare before prayer time'**
  String get preAdhanReminderSubtitle;

  /// No description provided for @preAdhanTimingTitle.
  ///
  /// In en, this message translates to:
  /// **'Alert timing before prayer'**
  String get preAdhanTimingTitle;

  /// No description provided for @preAdhanCustomMinutesLabel.
  ///
  /// In en, this message translates to:
  /// **'Or custom minutes (counter or input):'**
  String get preAdhanCustomMinutesLabel;

  /// No description provided for @preAdhanMinutesUnit.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get preAdhanMinutesUnit;

  /// No description provided for @preAdhanMinutesHint.
  ///
  /// In en, this message translates to:
  /// **'Enter minutes'**
  String get preAdhanMinutesHint;

  /// No description provided for @preAdhanMinutesChoice.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String preAdhanMinutesChoice(int minutes);

  /// No description provided for @preAdhanNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'{prayerName} prayer is approaching'**
  String preAdhanNotificationTitle(String prayerName);

  /// No description provided for @preAdhanNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Remaining {minutes} minutes until {prayerName} prayer. Prepare for prayer.'**
  String preAdhanNotificationBody(int minutes, String prayerName);

  /// No description provided for @preAdhanTestButton.
  ///
  /// In en, this message translates to:
  /// **'Test Pre-Adhan Alert'**
  String get preAdhanTestButton;

  /// No description provided for @preAdhanTestSent.
  ///
  /// In en, this message translates to:
  /// **'Test pre-adhan alert sent'**
  String get preAdhanTestSent;

  /// No description provided for @adhanTestButtonTitle.
  ///
  /// In en, this message translates to:
  /// **'Test Adhan Notification'**
  String get adhanTestButtonTitle;

  /// No description provided for @adhanTestButtonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send instant notification to test alert sound'**
  String get adhanTestButtonSubtitle;

  /// No description provided for @adhanTestNotificationSent.
  ///
  /// In en, this message translates to:
  /// **'Test notification sent'**
  String get adhanTestNotificationSent;

  /// No description provided for @preAdhanSoundName.
  ///
  /// In en, this message translates to:
  /// **'Sound: Prayer approaching'**
  String get preAdhanSoundName;

  /// No description provided for @prayerAlertSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Alert Options'**
  String get prayerAlertSettingsTitle;

  /// No description provided for @preAdhanBadgeText.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m before'**
  String preAdhanBadgeText(int minutes);

  /// No description provided for @alertAtPrayerTime.
  ///
  /// In en, this message translates to:
  /// **'Alert at prayer time'**
  String get alertAtPrayerTime;

  /// No description provided for @alertAtPrayerTimeDesc.
  ///
  /// In en, this message translates to:
  /// **'Play adhan or alert when prayer time begins'**
  String get alertAtPrayerTimeDesc;

  /// No description provided for @notificationPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Notification preview'**
  String get notificationPreviewLabel;

  /// No description provided for @anaOsalyHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When enabled, callers are automatically informed that you are praying.'**
  String get anaOsalyHeroSubtitle;

  /// No description provided for @anaOsalyMessageLang.
  ///
  /// In en, this message translates to:
  /// **'Message Language'**
  String get anaOsalyMessageLang;

  /// No description provided for @anaOsalyToggleTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable Hojaty Feature'**
  String get anaOsalyToggleTitle;

  /// No description provided for @anaOsalyToggleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Activates automatically during prayer times'**
  String get anaOsalyToggleSubtitle;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @minAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} mins ago'**
  String minAgo(Object count);

  /// No description provided for @hourAgo.
  ///
  /// In en, this message translates to:
  /// **'1 hour ago'**
  String get hourAgo;

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} hours ago'**
  String hoursAgo(Object count);

  /// No description provided for @anaOsalyMessageAr.
  ///
  /// In en, this message translates to:
  /// **'حچتي'**
  String get anaOsalyMessageAr;

  /// No description provided for @anaOsalyMessageEn.
  ///
  /// In en, this message translates to:
  /// **'I am praying'**
  String get anaOsalyMessageEn;

  /// No description provided for @exitAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit App'**
  String get exitAppTitle;

  /// No description provided for @exitAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit the app?'**
  String get exitAppMessage;

  /// No description provided for @exitAppConfirm.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exitAppConfirm;

  /// No description provided for @exitAppCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get exitAppCancel;

  /// No description provided for @surahs.
  ///
  /// In en, this message translates to:
  /// **'Surahs'**
  String get surahs;

  /// No description provided for @quranSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get quranSearch;

  /// No description provided for @quranSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search Quran verses...'**
  String get quranSearchHint;

  /// No description provided for @quranNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get quranNoResults;

  /// No description provided for @quranSearchMentionCount.
  ///
  /// In en, this message translates to:
  /// **'{mentions, plural, =1{Mentioned 1 time} other{Mentioned {mentions} times}} in {verses, plural, =1{1 verse} other{{verses} verses}}'**
  String quranSearchMentionCount(int mentions, int verses);

  /// No description provided for @quranTafseer.
  ///
  /// In en, this message translates to:
  /// **'Tafseer'**
  String get quranTafseer;

  /// No description provided for @quranJuzs.
  ///
  /// In en, this message translates to:
  /// **'Juzs & Hizbs'**
  String get quranJuzs;

  /// No description provided for @quranPageLabel.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get quranPageLabel;

  /// No description provided for @safha.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get safha;

  /// No description provided for @qiraat.
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get qiraat;

  /// No description provided for @surahs_list.
  ///
  /// In en, this message translates to:
  /// **'Surahs Index'**
  String get surahs_list;

  /// No description provided for @firstQuarter.
  ///
  /// In en, this message translates to:
  /// **'1st Quarter'**
  String get firstQuarter;

  /// No description provided for @secondQuarter.
  ///
  /// In en, this message translates to:
  /// **'2nd Quarter'**
  String get secondQuarter;

  /// No description provided for @thirdQuarter.
  ///
  /// In en, this message translates to:
  /// **'3rd Quarter'**
  String get thirdQuarter;

  /// No description provided for @fourthQuarter.
  ///
  /// In en, this message translates to:
  /// **'4th Quarter'**
  String get fourthQuarter;

  /// No description provided for @itsNumber.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get itsNumber;

  /// No description provided for @ayat.
  ///
  /// In en, this message translates to:
  /// **'Verses'**
  String get ayat;

  /// No description provided for @select_qirat.
  ///
  /// In en, this message translates to:
  /// **'Select Reading'**
  String get select_qirat;

  /// No description provided for @qirat_hafs.
  ///
  /// In en, this message translates to:
  /// **'Hafs'**
  String get qirat_hafs;

  /// No description provided for @qirat_douri.
  ///
  /// In en, this message translates to:
  /// **'Al-Douri'**
  String get qirat_douri;

  /// No description provided for @qirat_qalon.
  ///
  /// In en, this message translates to:
  /// **'Qalun'**
  String get qirat_qalon;

  /// No description provided for @qirat_shubah.
  ///
  /// In en, this message translates to:
  /// **'Shu\'bah'**
  String get qirat_shubah;

  /// No description provided for @qirat_warsh.
  ///
  /// In en, this message translates to:
  /// **'Warsh'**
  String get qirat_warsh;

  /// No description provided for @downloadQuranError.
  ///
  /// In en, this message translates to:
  /// **'Download error occurred'**
  String get downloadQuranError;

  /// No description provided for @downloadQuranSuccess.
  ///
  /// In en, this message translates to:
  /// **'Downloaded successfully'**
  String get downloadQuranSuccess;

  /// No description provided for @downloadingQuran.
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get downloadingQuran;

  /// No description provided for @download_selected.
  ///
  /// In en, this message translates to:
  /// **'Download Selected'**
  String get download_selected;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @juzNumber.
  ///
  /// In en, this message translates to:
  /// **'Juz {number}'**
  String juzNumber(Object number);

  /// No description provided for @hizbNumber.
  ///
  /// In en, this message translates to:
  /// **'Hizb {number}'**
  String hizbNumber(Object number);

  /// No description provided for @allSurahs.
  ///
  /// In en, this message translates to:
  /// **'All Surahs'**
  String get allSurahs;

  /// No description provided for @twoPageMode.
  ///
  /// In en, this message translates to:
  /// **'Two Page Mode'**
  String get twoPageMode;

  /// No description provided for @singlePageMode.
  ///
  /// In en, this message translates to:
  /// **'Single Page Mode'**
  String get singlePageMode;

  /// No description provided for @quranReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'The Holy Quran'**
  String get quranReaderTitle;

  /// No description provided for @anaOsalyCallBlockingActive.
  ///
  /// In en, this message translates to:
  /// **'Call cancellation during prayer is active'**
  String get anaOsalyCallBlockingActive;

  /// No description provided for @anaOsalyPermissionRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Call Screening Permission Required'**
  String get anaOsalyPermissionRequiredTitle;

  /// No description provided for @anaOsalyPermissionRequiredDesc.
  ///
  /// In en, this message translates to:
  /// **'Please grant call screening permission so the app can automatically cancel incoming calls during prayer times'**
  String get anaOsalyPermissionRequiredDesc;

  /// No description provided for @grantPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant Permission'**
  String get grantPermission;

  /// No description provided for @permissionGranted.
  ///
  /// In en, this message translates to:
  /// **'Permission Granted'**
  String get permissionGranted;

  /// No description provided for @downloadQuranPages.
  ///
  /// In en, this message translates to:
  /// **'Download Quran Pages'**
  String get downloadQuranPages;

  /// No description provided for @downloadQuranPagesDesc.
  ///
  /// In en, this message translates to:
  /// **'Quran pages need to be downloaded for offline reading (Size: ~140 MB)'**
  String get downloadQuranPagesDesc;

  /// No description provided for @downloadQiratConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Download Quran Recitation'**
  String get downloadQiratConfirmTitle;

  /// No description provided for @downloadQiratConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'Do you want to download {qiratName} ({size} MB) for offline reading?'**
  String downloadQiratConfirmDesc(Object qiratName, Object size);

  /// No description provided for @deleteQiratConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Recitation'**
  String get deleteQiratConfirmTitle;

  /// No description provided for @deleteQiratConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {qiratName} to free up device storage? You can download it again at any time.'**
  String deleteQiratConfirmDesc(Object qiratName);

  /// No description provided for @deleteBookConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Book'**
  String get deleteBookConfirmTitle;

  /// No description provided for @deleteBookConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {bookTitle} to free up device storage? You can download it again at any time.'**
  String deleteBookConfirmDesc(Object bookTitle);

  /// No description provided for @startDownload.
  ///
  /// In en, this message translates to:
  /// **'Start Download Now'**
  String get startDownload;

  /// No description provided for @retryDownload.
  ///
  /// In en, this message translates to:
  /// **'Retry Download'**
  String get retryDownload;

  /// No description provided for @downloadProgress.
  ///
  /// In en, this message translates to:
  /// **'{downloaded} MB of {total} MB ({percent}%)'**
  String downloadProgress(Object downloaded, Object percent, Object total);

  /// No description provided for @qiratComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get qiratComingSoon;

  /// No description provided for @radio.
  ///
  /// In en, this message translates to:
  /// **'Quran Radio'**
  String get radio;

  /// No description provided for @radioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Listen to the Holy Quran'**
  String get radioSubtitle;

  /// No description provided for @makkahLive.
  ///
  /// In en, this message translates to:
  /// **'Makkah Live'**
  String get makkahLive;

  /// No description provided for @madinahLive.
  ///
  /// In en, this message translates to:
  /// **'Madinah Live'**
  String get madinahLive;

  /// No description provided for @playlists.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get playlists;

  /// No description provided for @recitersList.
  ///
  /// In en, this message translates to:
  /// **'Reciters List'**
  String get recitersList;

  /// No description provided for @searchReciter.
  ///
  /// In en, this message translates to:
  /// **'Search for a reciter...'**
  String get searchReciter;

  /// No description provided for @searchSurah.
  ///
  /// In en, this message translates to:
  /// **'Search for a surah...'**
  String get searchSurah;

  /// No description provided for @listenToSurah.
  ///
  /// In en, this message translates to:
  /// **'Listen to Surah'**
  String get listenToSurah;

  /// No description provided for @addToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to Playlist'**
  String get addToPlaylist;

  /// No description provided for @newPlaylistTitle.
  ///
  /// In en, this message translates to:
  /// **'New Playlist'**
  String get newPlaylistTitle;

  /// No description provided for @playlistNameHint.
  ///
  /// In en, this message translates to:
  /// **'Playlist Name'**
  String get playlistNameHint;

  /// No description provided for @deletePlaylistTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Playlist'**
  String get deletePlaylistTitle;

  /// No description provided for @noSurahsInPlaylist.
  ///
  /// In en, this message translates to:
  /// **'No surahs in this playlist'**
  String get noSurahsInPlaylist;

  /// No description provided for @noRecitersFound.
  ///
  /// In en, this message translates to:
  /// **'No reciters found'**
  String get noRecitersFound;

  /// No description provided for @noSurahsFound.
  ///
  /// In en, this message translates to:
  /// **'No surahs found'**
  String get noSurahsFound;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get nowPlaying;

  /// No description provided for @playbackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback Speed'**
  String get playbackSpeed;

  /// No description provided for @speedNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal (1.0x)'**
  String get speedNormal;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get downloading;

  /// No description provided for @offlineAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available Offline'**
  String get offlineAvailable;

  /// No description provided for @downloadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Surah downloaded successfully'**
  String get downloadSuccess;

  /// No description provided for @downloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to download surah'**
  String get downloadFailed;

  /// No description provided for @deleteDownload.
  ///
  /// In en, this message translates to:
  /// **'Delete Download'**
  String get deleteDownload;

  /// No description provided for @offlinePlayback.
  ///
  /// In en, this message translates to:
  /// **'Playing Offline'**
  String get offlinePlayback;

  /// No description provided for @downloadedAudios.
  ///
  /// In en, this message translates to:
  /// **'Downloaded Audios'**
  String get downloadedAudios;

  /// No description provided for @noDownloadsYet.
  ///
  /// In en, this message translates to:
  /// **'No downloaded audios yet'**
  String get noDownloadsYet;

  /// No description provided for @hadithBooksTitle.
  ///
  /// In en, this message translates to:
  /// **'Hadith & Islamic Books'**
  String get hadithBooksTitle;

  /// No description provided for @hadithBooksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sahih al-Bukhari, Muslim, Forties & Sunnah'**
  String get hadithBooksSubtitle;

  /// No description provided for @searchBooksHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a book or author...'**
  String get searchBooksHint;

  /// No description provided for @allCategory.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allCategory;

  /// No description provided for @nineBooksCategory.
  ///
  /// In en, this message translates to:
  /// **'Nine Hadith Books'**
  String get nineBooksCategory;

  /// No description provided for @ibnBazCategory.
  ///
  /// In en, this message translates to:
  /// **'Books of Ibn Baz (Rahimahullah)'**
  String get ibnBazCategory;

  /// No description provided for @fortiesCategory.
  ///
  /// In en, this message translates to:
  /// **'The Forties'**
  String get fortiesCategory;

  /// No description provided for @otherBooksCategory.
  ///
  /// In en, this message translates to:
  /// **'Other Books'**
  String get otherBooksCategory;

  /// No description provided for @viewPdf.
  ///
  /// In en, this message translates to:
  /// **'View PDF'**
  String get viewPdf;

  /// No description provided for @readBookText.
  ///
  /// In en, this message translates to:
  /// **'Interactive Reader (Text)'**
  String get readBookText;

  /// No description provided for @openBookOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Reading Mode'**
  String get openBookOptionsTitle;

  /// No description provided for @pdfNotFound.
  ///
  /// In en, this message translates to:
  /// **'PDF file not available'**
  String get pdfNotFound;

  /// No description provided for @pdfOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open PDF file'**
  String get pdfOpenError;

  /// No description provided for @hasPdfBadge.
  ///
  /// In en, this message translates to:
  /// **'PDF Edition'**
  String get hasPdfBadge;

  /// No description provided for @noBooksFound.
  ///
  /// In en, this message translates to:
  /// **'No matching books found'**
  String get noBooksFound;

  /// No description provided for @searchChaptersHint.
  ///
  /// In en, this message translates to:
  /// **'Search in chapters...'**
  String get searchChaptersHint;

  /// No description provided for @noChaptersFound.
  ///
  /// In en, this message translates to:
  /// **'No chapters found'**
  String get noChaptersFound;

  /// No description provided for @searchHadithsHint.
  ///
  /// In en, this message translates to:
  /// **'Search in hadiths...'**
  String get searchHadithsHint;

  /// No description provided for @noHadithsFound.
  ///
  /// In en, this message translates to:
  /// **'No hadiths found'**
  String get noHadithsFound;

  /// No description provided for @hadithWord.
  ///
  /// In en, this message translates to:
  /// **'Hadiths'**
  String get hadithWord;

  /// No description provided for @hadithCopied.
  ///
  /// In en, this message translates to:
  /// **'Hadith copied to clipboard'**
  String get hadithCopied;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @readFullBook.
  ///
  /// In en, this message translates to:
  /// **'Read Full Book (Book Mode)'**
  String get readFullBook;

  /// No description provided for @bookReaderMode.
  ///
  /// In en, this message translates to:
  /// **'Book Reader Mode'**
  String get bookReaderMode;

  /// No description provided for @readChapterInReader.
  ///
  /// In en, this message translates to:
  /// **'Read Chapter as Book'**
  String get readChapterInReader;

  /// No description provided for @pageWord.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get pageWord;

  /// No description provided for @jumpToPage.
  ///
  /// In en, this message translates to:
  /// **'Jump to Page'**
  String get jumpToPage;

  /// No description provided for @tableOfContents.
  ///
  /// In en, this message translates to:
  /// **'Table of Contents'**
  String get tableOfContents;

  /// No description provided for @readerSettings.
  ///
  /// In en, this message translates to:
  /// **'Reader Settings'**
  String get readerSettings;

  /// No description provided for @themeVintage.
  ///
  /// In en, this message translates to:
  /// **'Vintage'**
  String get themeVintage;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get fontSize;

  /// No description provided for @sharePdf.
  ///
  /// In en, this message translates to:
  /// **'Export & Share PDF'**
  String get sharePdf;

  /// No description provided for @exportingPdf.
  ///
  /// In en, this message translates to:
  /// **'Generating PDF...'**
  String get exportingPdf;

  /// No description provided for @shareCurrentPage.
  ///
  /// In en, this message translates to:
  /// **'Share Current Page Text'**
  String get shareCurrentPage;

  /// No description provided for @shareCurrentChapterPdf.
  ///
  /// In en, this message translates to:
  /// **'Share Current Chapter as PDF'**
  String get shareCurrentChapterPdf;

  /// No description provided for @shareBookPdf.
  ///
  /// In en, this message translates to:
  /// **'Share Book as PDF'**
  String get shareBookPdf;

  /// No description provided for @pdfExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'PDF created successfully'**
  String get pdfExportSuccess;

  /// No description provided for @pdfExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to generate PDF'**
  String get pdfExportFailed;

  /// No description provided for @previousPage.
  ///
  /// In en, this message translates to:
  /// **'Previous Page'**
  String get previousPage;

  /// No description provided for @nextPage.
  ///
  /// In en, this message translates to:
  /// **'Next Page'**
  String get nextPage;

  /// No description provided for @englishTranslation.
  ///
  /// In en, this message translates to:
  /// **'English Translation'**
  String get englishTranslation;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get shareApp;

  /// No description provided for @shareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Hojaty app - Your comprehensive Islamic companion for prayer times, Holy Quran, Athkar, and Islamic occasions.'**
  String get shareAppMessage;

  /// No description provided for @downloadAppPrompt.
  ///
  /// In en, this message translates to:
  /// **'Download the app'**
  String get downloadAppPrompt;

  /// No description provided for @developedByPrompt.
  ///
  /// In en, this message translates to:
  /// **'Developed by Saddaq'**
  String get developedByPrompt;

  /// No description provided for @shareRecitation.
  ///
  /// In en, this message translates to:
  /// **'Share Recitation'**
  String get shareRecitation;

  /// No description provided for @downloadAudioPrompt.
  ///
  /// In en, this message translates to:
  /// **'The audio file must be downloaded first to share it. Would you like to download it now?'**
  String get downloadAudioPrompt;

  /// No description provided for @downloadAndShare.
  ///
  /// In en, this message translates to:
  /// **'Download & Share'**
  String get downloadAndShare;

  /// No description provided for @downloadingInProgress.
  ///
  /// In en, this message translates to:
  /// **'Download in progress, please wait...'**
  String get downloadingInProgress;

  /// No description provided for @searchAthkarHint.
  ///
  /// In en, this message translates to:
  /// **'Search in Athkar & Duas...'**
  String get searchAthkarHint;

  /// No description provided for @hisnAlMuslim.
  ///
  /// In en, this message translates to:
  /// **'Hisn Al-Muslim'**
  String get hisnAlMuslim;

  /// No description provided for @dailyAthkar.
  ///
  /// In en, this message translates to:
  /// **'Daily Athkar'**
  String get dailyAthkar;

  /// No description provided for @noAthkarFound.
  ///
  /// In en, this message translates to:
  /// **'No matching Athkar found'**
  String get noAthkarFound;

  /// No description provided for @searchResults.
  ///
  /// In en, this message translates to:
  /// **'Search Results'**
  String get searchResults;

  /// No description provided for @allAthkarCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Categories'**
  String allAthkarCount(Object count);

  /// No description provided for @asmaAllahTitle.
  ///
  /// In en, this message translates to:
  /// **'Names of Allah'**
  String get asmaAllahTitle;

  /// No description provided for @asmaAllahSubtitle.
  ///
  /// In en, this message translates to:
  /// **'99 Beautiful Names with Meanings'**
  String get asmaAllahSubtitle;

  /// No description provided for @searchAsmaHint.
  ///
  /// In en, this message translates to:
  /// **'Search Names of Allah...'**
  String get searchAsmaHint;

  /// No description provided for @noAsmaFound.
  ///
  /// In en, this message translates to:
  /// **'No matching name found'**
  String get noAsmaFound;

  /// No description provided for @asmaCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Names'**
  String asmaCount(Object count);

  /// No description provided for @meaningLabel.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get meaningLabel;

  /// No description provided for @explanationLabel.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get explanationLabel;

  /// No description provided for @hojatyAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Hojaty AI Assistant'**
  String get hojatyAiTitle;

  /// No description provided for @hojatyAiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Grounded Islamic Guidance'**
  String get hojatyAiSubtitle;

  /// No description provided for @hojatyAiThinking.
  ///
  /// In en, this message translates to:
  /// **'Searching Islamic sources and formulating answer...'**
  String get hojatyAiThinking;

  /// No description provided for @hojatyAiInputHint.
  ///
  /// In en, this message translates to:
  /// **'Ask a question, or share what\'s on your mind...'**
  String get hojatyAiInputHint;

  /// No description provided for @hojatyAiSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Verified Sources from the App'**
  String get hojatyAiSourcesTitle;

  /// No description provided for @hojatyAiCopyText.
  ///
  /// In en, this message translates to:
  /// **'Copy Text'**
  String get hojatyAiCopyText;

  /// No description provided for @hojatyAiTextCopied.
  ///
  /// In en, this message translates to:
  /// **'Text copied to clipboard'**
  String get hojatyAiTextCopied;

  /// No description provided for @hojatyAiEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'How can I assist you today?'**
  String get hojatyAiEmptyTitle;

  /// No description provided for @hojatyAiEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask an Islamic question or share a life situation for guidance from Quran and Sunnah'**
  String get hojatyAiEmptySubtitle;

  /// No description provided for @hojatyAiClearChat.
  ///
  /// In en, this message translates to:
  /// **'Clear Chat'**
  String get hojatyAiClearChat;

  /// No description provided for @hojatyAiQuickAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get hojatyAiQuickAccessTitle;

  /// No description provided for @hojatyAiQuickAccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Guidance from Quran & Sunnah'**
  String get hojatyAiQuickAccessSubtitle;

  /// No description provided for @hojatyAiDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Download Islamic Assistant Database'**
  String get hojatyAiDownloadTitle;

  /// No description provided for @hojatyAiDownloadDesc.
  ///
  /// In en, this message translates to:
  /// **'The verified Islamic database (over 57,000 authentic verses, Hadiths, and Tafseer) must be downloaded for the AI Assistant to provide grounded answers.'**
  String get hojatyAiDownloadDesc;

  /// No description provided for @hojatyAiDownloadSize.
  ///
  /// In en, this message translates to:
  /// **'Download size: ~127 MB'**
  String get hojatyAiDownloadSize;

  /// No description provided for @hojatyAiStartDownload.
  ///
  /// In en, this message translates to:
  /// **'Start Download Now'**
  String get hojatyAiStartDownload;

  /// No description provided for @hojatyAiRetryDownload.
  ///
  /// In en, this message translates to:
  /// **'Retry Download'**
  String get hojatyAiRetryDownload;

  /// No description provided for @hojatyAiCancelDownload.
  ///
  /// In en, this message translates to:
  /// **'Cancel Download'**
  String get hojatyAiCancelDownload;

  /// No description provided for @hojatyAiDownloadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to download the database. Please check your internet connection and try again.'**
  String get hojatyAiDownloadError;

  /// No description provided for @hojatyAiDownloadReady.
  ///
  /// In en, this message translates to:
  /// **'Database is ready'**
  String get hojatyAiDownloadReady;

  /// No description provided for @hojatyAiDownloadProgress.
  ///
  /// In en, this message translates to:
  /// **'{downloaded} MB of {total} MB ({percent}%)'**
  String hojatyAiDownloadProgress(int downloaded, int total, int percent);

  /// No description provided for @hojatyAiMicListening.
  ///
  /// In en, this message translates to:
  /// **'Listening... speak now'**
  String get hojatyAiMicListening;

  /// No description provided for @hojatyAiMicPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Please grant microphone permission to use voice input'**
  String get hojatyAiMicPermissionDenied;

  /// No description provided for @hojatyAiRequiresDownload.
  ///
  /// In en, this message translates to:
  /// **'Download required (~127MB)'**
  String get hojatyAiRequiresDownload;

  /// No description provided for @hojatyAiHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Chat History'**
  String get hojatyAiHistoryTitle;

  /// No description provided for @hojatyAiHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved conversations yet'**
  String get hojatyAiHistoryEmpty;

  /// No description provided for @hojatyAiNewChat.
  ///
  /// In en, this message translates to:
  /// **'New Chat'**
  String get hojatyAiNewChat;

  /// No description provided for @hojatyAiDeleteChat.
  ///
  /// In en, this message translates to:
  /// **'Delete Chat'**
  String get hojatyAiDeleteChat;

  /// No description provided for @hojatyAiClearAllHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get hojatyAiClearAllHistory;

  /// No description provided for @hojatyAiClearAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all saved conversations?'**
  String get hojatyAiClearAllConfirm;

  /// No description provided for @hojatyAiMessagesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} messages'**
  String hojatyAiMessagesCount(int count);

  /// No description provided for @rateAppLabel.
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get rateAppLabel;

  /// No description provided for @rateAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate Hojaty'**
  String get rateAppTitle;

  /// No description provided for @rateAppMessage.
  ///
  /// In en, this message translates to:
  /// **'If you enjoy using Hojaty, we would greatly appreciate your rating on the store to help us keep improving.'**
  String get rateAppMessage;

  /// No description provided for @rateAppNow.
  ///
  /// In en, this message translates to:
  /// **'Rate Now'**
  String get rateAppNow;

  /// No description provided for @rateAppLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get rateAppLater;

  /// No description provided for @rateAppAlreadyRated.
  ///
  /// In en, this message translates to:
  /// **'I already rated'**
  String get rateAppAlreadyRated;

  /// No description provided for @appVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get appVersionLabel;

  /// No description provided for @termsAiDisclaimerAddendum.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant Disclaimer: The AI Assistant in this app is not a Mufti and does not issue Fatwas (religious rulings). Its role is solely to help you find evidence and references from authentic Islamic sources such as the Holy Quran, Sahih al-Bukhari, Sahih Muslim, and other trusted books of Sunnah.'**
  String get termsAiDisclaimerAddendum;

  /// No description provided for @privacyLocalDbAddendum.
  ///
  /// In en, this message translates to:
  /// **'Local Data & Chat Storage: Your personal information and AI Assistant chat history are stored locally inside the local database on your device only.'**
  String get privacyLocalDbAddendum;

  /// No description provided for @qiblaCompassTitle.
  ///
  /// In en, this message translates to:
  /// **'Qibla Compass'**
  String get qiblaCompassTitle;

  /// No description provided for @qiblaCompassSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Accurate direction to the Holy Kaaba'**
  String get qiblaCompassSubtitle;

  /// No description provided for @qiblaBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Qibla Compass'**
  String get qiblaBannerTitle;

  /// No description provided for @qiblaBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Accurate Qibla direction with smart guidance'**
  String get qiblaBannerSubtitle;

  /// No description provided for @qiblaFacingKaaba.
  ///
  /// In en, this message translates to:
  /// **'You are facing the Holy Kaaba accurately now'**
  String get qiblaFacingKaaba;

  /// No description provided for @qiblaTurnRight.
  ///
  /// In en, this message translates to:
  /// **'Turn phone {degrees}° to the right'**
  String qiblaTurnRight(int degrees);

  /// No description provided for @qiblaTurnLeft.
  ///
  /// In en, this message translates to:
  /// **'Turn phone {degrees}° to the left'**
  String qiblaTurnLeft(int degrees);

  /// No description provided for @qiblaAlmostThere.
  ///
  /// In en, this message translates to:
  /// **'Almost facing the Qibla'**
  String get qiblaAlmostThere;

  /// No description provided for @qiblaTiltWarning.
  ///
  /// In en, this message translates to:
  /// **'Please keep your phone flat and level for accurate compass reading'**
  String get qiblaTiltWarning;

  /// No description provided for @qiblaCalibrateHint.
  ///
  /// In en, this message translates to:
  /// **'Wave phone in figure-8 motion in the air to calibrate'**
  String get qiblaCalibrateHint;

  /// No description provided for @qiblaInterferenceHint.
  ///
  /// In en, this message translates to:
  /// **'Stay away from electronic devices and magnetic objects'**
  String get qiblaInterferenceHint;

  /// No description provided for @qiblaDistanceToKaaba.
  ///
  /// In en, this message translates to:
  /// **'{distance} km to the Holy Kaaba'**
  String qiblaDistanceToKaaba(String distance);

  /// No description provided for @qiblaBearingLabel.
  ///
  /// In en, this message translates to:
  /// **'Qibla Angle: {angle}°'**
  String qiblaBearingLabel(int angle);

  /// No description provided for @qiblaCurrentHeading.
  ///
  /// In en, this message translates to:
  /// **'Current Heading: {heading}°'**
  String qiblaCurrentHeading(int heading);

  /// No description provided for @qiblaAccuracyLow.
  ///
  /// In en, this message translates to:
  /// **'Compass accuracy is low • Please calibrate'**
  String get qiblaAccuracyLow;

  /// No description provided for @qiblaAccuracyGood.
  ///
  /// In en, this message translates to:
  /// **'Compass accuracy is high'**
  String get qiblaAccuracyGood;

  /// No description provided for @qiblaSensorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Compass sensor is unavailable on this device, showing estimated direction for your location'**
  String get qiblaSensorUnavailable;

  /// No description provided for @qiblaCalibrationTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tips for Accurate Qibla Direction'**
  String get qiblaCalibrationTipsTitle;

  /// No description provided for @qiblaTipFlat.
  ///
  /// In en, this message translates to:
  /// **'Hold your phone flat in your palm parallel to the ground.'**
  String get qiblaTipFlat;

  /// No description provided for @qiblaTipMagnets.
  ///
  /// In en, this message translates to:
  /// **'Remove magnetic cases and stay clear of large metallic objects.'**
  String get qiblaTipMagnets;

  /// No description provided for @qiblaTipFigure8.
  ///
  /// In en, this message translates to:
  /// **'Move the phone in a figure-8 motion to recalibrate the sensor when needed.'**
  String get qiblaTipFigure8;

  /// No description provided for @qiblaTipGps.
  ///
  /// In en, this message translates to:
  /// **'Ensure location services (GPS) are enabled for exact city angle.'**
  String get qiblaTipGps;

  /// No description provided for @qiblaNorth.
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get qiblaNorth;

  /// No description provided for @qiblaEast.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get qiblaEast;

  /// No description provided for @qiblaSouth.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get qiblaSouth;

  /// No description provided for @qiblaWest.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get qiblaWest;

  /// No description provided for @qiblaDegrees.
  ///
  /// In en, this message translates to:
  /// **'Degrees'**
  String get qiblaDegrees;

  /// No description provided for @qiblaManualDialHint.
  ///
  /// In en, this message translates to:
  /// **'Drag dial to simulate phone orientation'**
  String get qiblaManualDialHint;

  /// No description provided for @adhanLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Adhan Sounds Library'**
  String get adhanLibraryTitle;

  /// No description provided for @adhanLibrarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Listen, download, and customize adhan for each prayer'**
  String get adhanLibrarySubtitle;

  /// No description provided for @adhanLibrarySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search adhan, muezzin, or city...'**
  String get adhanLibrarySearchHint;

  /// No description provided for @adhanFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All Adhans'**
  String get adhanFilterAll;

  /// No description provided for @adhanFilterBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Pre-installed'**
  String get adhanFilterBuiltIn;

  /// No description provided for @adhanFilterDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get adhanFilterDownloaded;

  /// No description provided for @setAdhanAction.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get setAdhanAction;

  /// No description provided for @downloadAdhanAction.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get downloadAdhanAction;

  /// No description provided for @deleteAdhanAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAdhanAction;

  /// No description provided for @setAdhanForPrayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Adhan Sound'**
  String get setAdhanForPrayerTitle;

  /// No description provided for @setAdhanForPrayerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select which prayers to assign this adhan to'**
  String get setAdhanForPrayerSubtitle;

  /// No description provided for @setForAllPrayers.
  ///
  /// In en, this message translates to:
  /// **'All Prayers'**
  String get setForAllPrayers;

  /// No description provided for @adhanSetSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Adhan sound set successfully'**
  String get adhanSetSuccessMessage;

  /// No description provided for @downloadFirstToSetAdhan.
  ///
  /// In en, this message translates to:
  /// **'Downloading adhan first to set...'**
  String get downloadFirstToSetAdhan;

  /// No description provided for @adhanDownloadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Adhan downloaded successfully'**
  String get adhanDownloadSuccess;

  /// No description provided for @adhanDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to download adhan, please try again'**
  String get adhanDownloadFailed;

  /// No description provided for @adhanDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Adhan Sound'**
  String get adhanDeleteConfirmTitle;

  /// No description provided for @adhanDeleteConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this downloaded adhan file?'**
  String get adhanDeleteConfirmMessage;

  /// No description provided for @noDownloadedAdhans.
  ///
  /// In en, this message translates to:
  /// **'No downloaded adhans yet'**
  String get noDownloadedAdhans;

  /// No description provided for @noAdhansFound.
  ///
  /// In en, this message translates to:
  /// **'No matching adhans found'**
  String get noAdhansFound;

  /// No description provided for @changeAdhanSound.
  ///
  /// In en, this message translates to:
  /// **'Change Adhan'**
  String get changeAdhanSound;

  /// No description provided for @openAdhanLibrary.
  ///
  /// In en, this message translates to:
  /// **'Adhan Sounds Library'**
  String get openAdhanLibrary;

  /// No description provided for @openAdhanLibraryDesc.
  ///
  /// In en, this message translates to:
  /// **'Browse and download over 80 adhans and customize for prayers'**
  String get openAdhanLibraryDesc;

  /// No description provided for @adhanPlayFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not play adhan sound, please check internet connection'**
  String get adhanPlayFailed;

  /// No description provided for @salawatSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Blessings upon the Prophet ﷺ'**
  String get salawatSectionTitle;

  /// No description provided for @salawatReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Prophet\'s Blessings Reminder'**
  String get salawatReminderTitle;

  /// No description provided for @salawatReminderActiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Active • Hourly with Salli Ala Muhammad audio'**
  String get salawatReminderActiveSubtitle;

  /// No description provided for @salawatReminderDisabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get salawatReminderDisabledSubtitle;

  /// No description provided for @salawatReminderSwitchLabel.
  ///
  /// In en, this message translates to:
  /// **'Hourly Audio Reminder'**
  String get salawatReminderSwitchLabel;

  /// No description provided for @salawatSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Blessings upon the Prophet ﷺ'**
  String get salawatSettingsTitle;

  /// No description provided for @salawatSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Periodic audio reminder to send blessings upon the Prophet ﷺ'**
  String get salawatSettingsSubtitle;

  /// No description provided for @salawatHadithText.
  ///
  /// In en, this message translates to:
  /// **'«Whoever sends blessings upon me once, Allah will send blessings upon him tenfold»'**
  String get salawatHadithText;

  /// No description provided for @salawatHadithSource.
  ///
  /// In en, this message translates to:
  /// **'Sahih Muslim'**
  String get salawatHadithSource;

  /// No description provided for @salawatHourlyToggleTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable Hourly Reminder'**
  String get salawatHourlyToggleTitle;

  /// No description provided for @salawatHourlyToggleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send an automatic hourly audio notification reminding you to send blessings upon the Prophet ﷺ'**
  String get salawatHourlyToggleSubtitle;

  /// No description provided for @salawatSoundCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder Sound'**
  String get salawatSoundCardTitle;

  /// No description provided for @salawatSoundName.
  ///
  /// In en, this message translates to:
  /// **'Salli Ala Muhammad'**
  String get salawatSoundName;

  /// No description provided for @salawatSoundDuration.
  ///
  /// In en, this message translates to:
  /// **'00:02'**
  String get salawatSoundDuration;

  /// No description provided for @salawatSoundDesc.
  ///
  /// In en, this message translates to:
  /// **'Clear audio recording reminding you every hour'**
  String get salawatSoundDesc;

  /// No description provided for @salawatListenSound.
  ///
  /// In en, this message translates to:
  /// **'Listen to Audio'**
  String get salawatListenSound;

  /// No description provided for @salawatStopSound.
  ///
  /// In en, this message translates to:
  /// **'Stop Audio'**
  String get salawatStopSound;

  /// No description provided for @salawatNotificationPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Preview'**
  String get salawatNotificationPreviewTitle;

  /// No description provided for @salawatNotificationPreviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How the notification appears on your phone screen'**
  String get salawatNotificationPreviewSubtitle;

  /// No description provided for @salawatNotificationContentTitle.
  ///
  /// In en, this message translates to:
  /// **'Blessings upon the Prophet ﷺ'**
  String get salawatNotificationContentTitle;

  /// No description provided for @salawatNotificationContentBody.
  ///
  /// In en, this message translates to:
  /// **'O Allah, bestow peace and blessings upon our Master Muhammad and his family'**
  String get salawatNotificationContentBody;

  /// No description provided for @salawatTestButton.
  ///
  /// In en, this message translates to:
  /// **'Test Salawat Notification Now'**
  String get salawatTestButton;

  /// No description provided for @salawatTestNotificationSent.
  ///
  /// In en, this message translates to:
  /// **'Test Salawat notification has been sent'**
  String get salawatTestNotificationSent;

  /// No description provided for @salawatRepeatInterval.
  ///
  /// In en, this message translates to:
  /// **'Every Hour'**
  String get salawatRepeatInterval;

  /// No description provided for @salawatNotificationDismiss.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get salawatNotificationDismiss;

  /// No description provided for @salawatNotificationOpen.
  ///
  /// In en, this message translates to:
  /// **'Open App'**
  String get salawatNotificationOpen;

  /// No description provided for @appQrCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan App QR Code'**
  String get appQrCodeTitle;

  /// No description provided for @appQrCodeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan via phone camera to open app directly on Google Play'**
  String get appQrCodeSubtitle;

  /// No description provided for @shareVerse.
  ///
  /// In en, this message translates to:
  /// **'Share Ayah'**
  String get shareVerse;

  /// No description provided for @shareVerseOnly.
  ///
  /// In en, this message translates to:
  /// **'Share Ayah Only'**
  String get shareVerseOnly;

  /// No description provided for @shareVerseWithTafseer.
  ///
  /// In en, this message translates to:
  /// **'Share Ayah with Tafseer'**
  String get shareVerseWithTafseer;

  /// No description provided for @saveBookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark Ayah'**
  String get saveBookmark;

  /// No description provided for @removeBookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove Bookmark'**
  String get removeBookmark;

  /// No description provided for @bookmarkSaved.
  ///
  /// In en, this message translates to:
  /// **'Bookmark saved successfully'**
  String get bookmarkSaved;

  /// No description provided for @bookmarkRemoved.
  ///
  /// In en, this message translates to:
  /// **'Bookmark removed'**
  String get bookmarkRemoved;

  /// No description provided for @quranCheckpoints.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get quranCheckpoints;

  /// No description provided for @noQuranCheckpoints.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks saved'**
  String get noQuranCheckpoints;

  /// No description provided for @noQuranCheckpointsDesc.
  ///
  /// In en, this message translates to:
  /// **'You can bookmark any ayah by long pressing it in the Quran'**
  String get noQuranCheckpointsDesc;

  /// No description provided for @hojatyAiStageSearchingSources.
  ///
  /// In en, this message translates to:
  /// **'Searching sources...'**
  String get hojatyAiStageSearchingSources;

  /// No description provided for @hojatyAiStageExecutingTool.
  ///
  /// In en, this message translates to:
  /// **'Executing action...'**
  String get hojatyAiStageExecutingTool;

  /// No description provided for @hojatyAiStageGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating answer...'**
  String get hojatyAiStageGenerating;

  /// No description provided for @hojatyAiSourcesCount.
  ///
  /// In en, this message translates to:
  /// **'Sources ({count})'**
  String hojatyAiSourcesCount(int count);

  /// No description provided for @hojatyAiActionViewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get hojatyAiActionViewAll;

  /// No description provided for @hojatyAiActionOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get hojatyAiActionOpen;

  /// No description provided for @hojatyAiActionSebha.
  ///
  /// In en, this message translates to:
  /// **'Sebha'**
  String get hojatyAiActionSebha;

  /// No description provided for @hojatyAiActionQibla.
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get hojatyAiActionQibla;

  /// No description provided for @hojatyAiActionAthkar.
  ///
  /// In en, this message translates to:
  /// **'Athkar'**
  String get hojatyAiActionAthkar;

  /// No description provided for @hojatyAiActionSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get hojatyAiActionSettings;

  /// No description provided for @hojatyAiActionTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get hojatyAiActionTheme;

  /// No description provided for @hojatyAiActionLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get hojatyAiActionLibrary;

  /// No description provided for @hojatyAiActionBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get hojatyAiActionBookmarks;

  /// No description provided for @hojatyAiActionView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get hojatyAiActionView;

  /// No description provided for @hojatyAiActionDone.
  ///
  /// In en, this message translates to:
  /// **'Action completed successfully.'**
  String get hojatyAiActionDone;

  /// No description provided for @hojatyAiActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete action.'**
  String get hojatyAiActionFailed;

  /// No description provided for @hojatyAiPrayerTimesTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get hojatyAiPrayerTimesTitle;

  /// No description provided for @hojatyAiQuranTitle.
  ///
  /// In en, this message translates to:
  /// **'Holy Quran'**
  String get hojatyAiQuranTitle;

  /// No description provided for @hojatyAiRemainingForPrayer.
  ///
  /// In en, this message translates to:
  /// **'Remaining until {prayer}: {remaining}'**
  String hojatyAiRemainingForPrayer(String prayer, String remaining);

  /// No description provided for @hojatyAiStarterFridayKahf.
  ///
  /// In en, this message translates to:
  /// **'Play Surah Al-Kahf (Friday Sunnah)'**
  String get hojatyAiStarterFridayKahf;

  /// No description provided for @hojatyAiStarterFridayKahfPrompt.
  ///
  /// In en, this message translates to:
  /// **'Play Surah Al-Kahf'**
  String get hojatyAiStarterFridayKahfPrompt;

  /// No description provided for @hojatyAiStarterMorningAthkar.
  ///
  /// In en, this message translates to:
  /// **'Open Morning Athkar'**
  String get hojatyAiStarterMorningAthkar;

  /// No description provided for @hojatyAiStarterMorningAthkarPrompt.
  ///
  /// In en, this message translates to:
  /// **'Open morning athkar'**
  String get hojatyAiStarterMorningAthkarPrompt;

  /// No description provided for @hojatyAiStarterEveningAthkar.
  ///
  /// In en, this message translates to:
  /// **'Open Evening Athkar'**
  String get hojatyAiStarterEveningAthkar;

  /// No description provided for @hojatyAiStarterEveningAthkarPrompt.
  ///
  /// In en, this message translates to:
  /// **'Open evening athkar'**
  String get hojatyAiStarterEveningAthkarPrompt;

  /// No description provided for @hojatyAiStarterSleepAthkar.
  ///
  /// In en, this message translates to:
  /// **'Open Sleep Athkar'**
  String get hojatyAiStarterSleepAthkar;

  /// No description provided for @hojatyAiStarterSleepAthkarPrompt.
  ///
  /// In en, this message translates to:
  /// **'Open sleep athkar'**
  String get hojatyAiStarterSleepAthkarPrompt;

  /// No description provided for @hojatyAiStarterPrayerTimes.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Prayer Times'**
  String get hojatyAiStarterPrayerTimes;

  /// No description provided for @hojatyAiStarterPrayerTimesPrompt.
  ///
  /// In en, this message translates to:
  /// **'Prayer times today'**
  String get hojatyAiStarterPrayerTimesPrompt;

  /// No description provided for @hojatyAiStarterTafsirKursi.
  ///
  /// In en, this message translates to:
  /// **'Tafsir of Ayat Al-Kursi'**
  String get hojatyAiStarterTafsirKursi;

  /// No description provided for @hojatyAiStarterTafsirKursiPrompt.
  ///
  /// In en, this message translates to:
  /// **'What is the tafsir of Ayat Al-Kursi?'**
  String get hojatyAiStarterTafsirKursiPrompt;

  /// No description provided for @hojatyAiStarterReliefDua.
  ///
  /// In en, this message translates to:
  /// **'Dua for relief from anxiety & hardship'**
  String get hojatyAiStarterReliefDua;

  /// No description provided for @hojatyAiStarterReliefDuaPrompt.
  ///
  /// In en, this message translates to:
  /// **'Dua for relief from anxiety and hardship'**
  String get hojatyAiStarterReliefDuaPrompt;

  /// No description provided for @liquidGlassTitle.
  ///
  /// In en, this message translates to:
  /// **'Liquid Glass'**
  String get liquidGlassTitle;

  /// No description provided for @liquidGlassSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Translucent glass blur for bars, sheets, and floating surfaces'**
  String get liquidGlassSubtitle;

  /// No description provided for @visualEffectsSection.
  ///
  /// In en, this message translates to:
  /// **'Visual Effects'**
  String get visualEffectsSection;

  /// No description provided for @settingsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search settings (e.g. muezzin, Fajr, offset...)'**
  String get settingsSearchHint;

  /// No description provided for @settingsSearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching settings found'**
  String get settingsSearchNoResults;

  /// No description provided for @adhanSettingsShortcutTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer & Adhan Settings'**
  String get adhanSettingsShortcutTitle;

  /// No description provided for @adhanSettingsShortcutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Muezzin voice, pre-adhan alerts, Madhab & time offsets'**
  String get adhanSettingsShortcutSubtitle;

  /// No description provided for @adhanMadhabSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Asr Calculation (Madhab)'**
  String get adhanMadhabSectionTitle;

  /// No description provided for @adhanMadhabShafiTitle.
  ///
  /// In en, this message translates to:
  /// **'Standard (Shafi\'i, Maliki, Hanbali)'**
  String get adhanMadhabShafiTitle;

  /// No description provided for @adhanMadhabShafiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shadow length equals object height'**
  String get adhanMadhabShafiSubtitle;

  /// No description provided for @adhanMadhabHanafiTitle.
  ///
  /// In en, this message translates to:
  /// **'Hanafi'**
  String get adhanMadhabHanafiTitle;

  /// No description provided for @adhanMadhabHanafiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shadow length equals twice object height'**
  String get adhanMadhabHanafiSubtitle;

  /// No description provided for @adhanTimeOffsetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manual Prayer Time Offsets'**
  String get adhanTimeOffsetsTitle;

  /// No description provided for @adhanTimeOffsetsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust each prayer time by minutes (-30 to +30)'**
  String get adhanTimeOffsetsSubtitle;

  /// No description provided for @adhanTimeOffsetsReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get adhanTimeOffsetsReset;

  /// No description provided for @adhanMinutesUnitShort.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get adhanMinutesUnitShort;

  /// No description provided for @adhanPermissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification & Battery Optimization'**
  String get adhanPermissionsTitle;

  /// No description provided for @adhanPermissionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fix delayed or silent Fajr & Adhan alerts on your device'**
  String get adhanPermissionsSubtitle;

  /// No description provided for @adhanPermissionsAction.
  ///
  /// In en, this message translates to:
  /// **'Check Permissions'**
  String get adhanPermissionsAction;

  /// No description provided for @adhanPermissionsCheckedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Notification permissions are active'**
  String get adhanPermissionsCheckedSuccess;

  /// No description provided for @adhanPermissionsCheckedDenied.
  ///
  /// In en, this message translates to:
  /// **'Please allow notifications and disable battery restrictions in system settings'**
  String get adhanPermissionsCheckedDenied;

  /// No description provided for @dailyStoryBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Story'**
  String get dailyStoryBannerTitle;

  /// No description provided for @dailyStoryBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ready-to-share Islamic WhatsApp Status card'**
  String get dailyStoryBannerSubtitle;

  /// No description provided for @dailyStoryBannerBadge.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get dailyStoryBannerBadge;

  /// No description provided for @dailyStoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Story'**
  String get dailyStoryTitle;

  /// No description provided for @dailyStorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Design & share your daily faith card'**
  String get dailyStorySubtitle;

  /// No description provided for @dailyStoryCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get dailyStoryCategoryAll;

  /// No description provided for @dailyStoryCategoryAyah.
  ///
  /// In en, this message translates to:
  /// **'Verses'**
  String get dailyStoryCategoryAyah;

  /// No description provided for @dailyStoryCategorySalawat.
  ///
  /// In en, this message translates to:
  /// **'Salawat'**
  String get dailyStoryCategorySalawat;

  /// No description provided for @dailyStoryCategoryDhikr.
  ///
  /// In en, this message translates to:
  /// **'Adhkar'**
  String get dailyStoryCategoryDhikr;

  /// No description provided for @dailyStoryCategoryDua.
  ///
  /// In en, this message translates to:
  /// **'Duas'**
  String get dailyStoryCategoryDua;

  /// No description provided for @dailyStoryPaletteEmerald.
  ///
  /// In en, this message translates to:
  /// **'Emerald Dawn'**
  String get dailyStoryPaletteEmerald;

  /// No description provided for @dailyStoryPaletteMidnight.
  ///
  /// In en, this message translates to:
  /// **'Midnight Gold'**
  String get dailyStoryPaletteMidnight;

  /// No description provided for @dailyStoryPaletteParchment.
  ///
  /// In en, this message translates to:
  /// **'Warm Parchment'**
  String get dailyStoryPaletteParchment;

  /// No description provided for @dailyStoryShuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle Card'**
  String get dailyStoryShuffle;

  /// No description provided for @dailyStoryShare.
  ///
  /// In en, this message translates to:
  /// **'Share Status'**
  String get dailyStoryShare;

  /// No description provided for @dailyStoryFooterBrand.
  ///
  /// In en, this message translates to:
  /// **'Hojaty App'**
  String get dailyStoryFooterBrand;

  /// No description provided for @dailyStoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load daily stories, please try again'**
  String get dailyStoryLoadError;

  /// No description provided for @dailyStoryShareError.
  ///
  /// In en, this message translates to:
  /// **'Could not share story card, please try again'**
  String get dailyStoryShareError;

  /// No description provided for @homeWidgetShowcaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Prayer Widget to Home Screen'**
  String get homeWidgetShowcaseTitle;

  /// No description provided for @homeWidgetShowcaseBody.
  ///
  /// In en, this message translates to:
  /// **'Tap here to add the live prayer countdown widget to your phone\'s home screen.'**
  String get homeWidgetShowcaseBody;

  /// No description provided for @homeWidgetShowcaseDismiss.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get homeWidgetShowcaseDismiss;

  /// No description provided for @homeWidgetGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Prayer Countdown Widget'**
  String get homeWidgetGuideTitle;

  /// No description provided for @homeWidgetGuideStep1Android.
  ///
  /// In en, this message translates to:
  /// **'1. Long-press an empty area on your phone\'s Home Screen.'**
  String get homeWidgetGuideStep1Android;

  /// No description provided for @homeWidgetGuideStep2Android.
  ///
  /// In en, this message translates to:
  /// **'2. Tap Widgets and search for \"Hojaty\".'**
  String get homeWidgetGuideStep2Android;

  /// No description provided for @homeWidgetGuideStep3Android.
  ///
  /// In en, this message translates to:
  /// **'3. Drag the Next Prayer widget onto your Home Screen.'**
  String get homeWidgetGuideStep3Android;

  /// No description provided for @homeWidgetGuideStep1Ios.
  ///
  /// In en, this message translates to:
  /// **'1. Long-press your Home Screen until the icons jiggle.'**
  String get homeWidgetGuideStep1Ios;

  /// No description provided for @homeWidgetGuideStep2Ios.
  ///
  /// In en, this message translates to:
  /// **'2. Tap the (+) button at the top and search for \"Hojaty\".'**
  String get homeWidgetGuideStep2Ios;

  /// No description provided for @homeWidgetGuideStep3Ios.
  ///
  /// In en, this message translates to:
  /// **'3. Choose your preferred size and tap Add Widget.'**
  String get homeWidgetGuideStep3Ios;

  /// No description provided for @homeWidgetGuideStep1Macos.
  ///
  /// In en, this message translates to:
  /// **'1. Right-click on your Mac Desktop and choose Edit Widgets.'**
  String get homeWidgetGuideStep1Macos;

  /// No description provided for @homeWidgetGuideStep2Macos.
  ///
  /// In en, this message translates to:
  /// **'2. Search for \"Hojaty\" in the widget gallery.'**
  String get homeWidgetGuideStep2Macos;

  /// No description provided for @homeWidgetGuideStep3Macos.
  ///
  /// In en, this message translates to:
  /// **'3. Drag the Prayer Times widget onto your Desktop or Notification Center.'**
  String get homeWidgetGuideStep3Macos;

  /// No description provided for @azanSettingsShowcaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Customize Adhan & Alerts'**
  String get azanSettingsShowcaseTitle;

  /// No description provided for @azanSettingsShowcaseBody.
  ///
  /// In en, this message translates to:
  /// **'Tap here to change the Muezzin voice, pre-Adhan reminders, and prayer time offsets.'**
  String get azanSettingsShowcaseBody;

  /// No description provided for @navHifz.
  ///
  /// In en, this message translates to:
  /// **'Hifz'**
  String get navHifz;

  /// No description provided for @hifzTitle.
  ///
  /// In en, this message translates to:
  /// **'My Hifz'**
  String get hifzTitle;

  /// No description provided for @hifzStreakDays.
  ///
  /// In en, this message translates to:
  /// **'{days} day streak'**
  String hifzStreakDays(int days);

  /// No description provided for @hifzDayProgress.
  ///
  /// In en, this message translates to:
  /// **'Day {current} of {total}'**
  String hifzDayProgress(int current, int total);

  /// No description provided for @hifzAyahRange.
  ///
  /// In en, this message translates to:
  /// **'Ayah {start} – {end}'**
  String hifzAyahRange(int start, int end);

  /// No description provided for @hifzStartTodaySession.
  ///
  /// In en, this message translates to:
  /// **'Start Today\'s Session'**
  String get hifzStartTodaySession;

  /// No description provided for @hifzTestMemorization.
  ///
  /// In en, this message translates to:
  /// **'Test Recall'**
  String get hifzTestMemorization;

  /// No description provided for @hifzReviewRadarTitle.
  ///
  /// In en, this message translates to:
  /// **'Review Radar'**
  String get hifzReviewRadarTitle;

  /// No description provided for @hifzReviewDueCount.
  ///
  /// In en, this message translates to:
  /// **'{count} ayahs due (~{minutes} min)'**
  String hifzReviewDueCount(int count, int minutes);

  /// No description provided for @hifzReviewNow.
  ///
  /// In en, this message translates to:
  /// **'Review Now'**
  String get hifzReviewNow;

  /// No description provided for @hifzCuratedTracks.
  ///
  /// In en, this message translates to:
  /// **'Memorization Journeys'**
  String get hifzCuratedTracks;

  /// No description provided for @hifzCustomPlan.
  ///
  /// In en, this message translates to:
  /// **'Custom Plan'**
  String get hifzCustomPlan;

  /// No description provided for @hifzQuickLoopTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Free Loop'**
  String get hifzQuickLoopTitle;

  /// No description provided for @hifzQuickLoopSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick any Surah & Ayah range and start repeating immediately'**
  String get hifzQuickLoopSubtitle;

  /// No description provided for @hifzModeCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get hifzModeCards;

  /// No description provided for @hifzModeMushaf.
  ///
  /// In en, this message translates to:
  /// **'Mushaf'**
  String get hifzModeMushaf;

  /// No description provided for @hifzPhaseSingle.
  ///
  /// In en, this message translates to:
  /// **'Single Ayah'**
  String get hifzPhaseSingle;

  /// No description provided for @hifzPhaseChaining.
  ///
  /// In en, this message translates to:
  /// **'Cumulative Link'**
  String get hifzPhaseChaining;

  /// No description provided for @hifzPhaseReview.
  ///
  /// In en, this message translates to:
  /// **'Section Review'**
  String get hifzPhaseReview;

  /// No description provided for @hifzPhaseBasmalah.
  ///
  /// In en, this message translates to:
  /// **'Basmalah'**
  String get hifzPhaseBasmalah;

  /// No description provided for @hifzRepeatCounter.
  ///
  /// In en, this message translates to:
  /// **'Repeat {current} / {total}'**
  String hifzRepeatCounter(int current, String total);

  /// No description provided for @hifzYourTurnToRepeat.
  ///
  /// In en, this message translates to:
  /// **'Your turn to repeat... {seconds}s left'**
  String hifzYourTurnToRepeat(int seconds);

  /// No description provided for @hifzSkipPause.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get hifzSkipPause;

  /// No description provided for @hifzChainingChip.
  ///
  /// In en, this message translates to:
  /// **'Cumulative Link'**
  String get hifzChainingChip;

  /// No description provided for @hifzPauseChip.
  ///
  /// In en, this message translates to:
  /// **'Pause to Repeat'**
  String get hifzPauseChip;

  /// No description provided for @hifzHideToTest.
  ///
  /// In en, this message translates to:
  /// **'Hide to Test'**
  String get hifzHideToTest;

  /// No description provided for @hifzShowText.
  ///
  /// In en, this message translates to:
  /// **'Show Text'**
  String get hifzShowText;

  /// No description provided for @hifzCompleteWird.
  ///
  /// In en, this message translates to:
  /// **'Complete Today\'s Wird'**
  String get hifzCompleteWird;

  /// No description provided for @hifzMasteredAction.
  ///
  /// In en, this message translates to:
  /// **'Memorized ✓'**
  String get hifzMasteredAction;

  /// No description provided for @hifzNeedsReviewAction.
  ///
  /// In en, this message translates to:
  /// **'Needs Review'**
  String get hifzNeedsReviewAction;

  /// No description provided for @hifzFirstWordsHint.
  ///
  /// In en, this message translates to:
  /// **'First Words'**
  String get hifzFirstWordsHint;

  /// No description provided for @hifzAudioHint.
  ///
  /// In en, this message translates to:
  /// **'2s Audio Hint'**
  String get hifzAudioHint;

  /// No description provided for @hifzTapToReveal.
  ///
  /// In en, this message translates to:
  /// **'Tap to reveal ayah'**
  String get hifzTapToReveal;

  /// No description provided for @hifzOfflineBanner.
  ///
  /// In en, this message translates to:
  /// **'Offline — unable to download Ayah {ayah}. You can continue in silent reading & testing mode.'**
  String hifzOfflineBanner(int ayah);

  /// No description provided for @hifzSwitchToSilentTest.
  ///
  /// In en, this message translates to:
  /// **'Silent Test Mode'**
  String get hifzSwitchToSilentTest;

  /// No description provided for @hifzStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline Audio Manager'**
  String get hifzStorageTitle;

  /// No description provided for @hifzTotalCachedSize.
  ///
  /// In en, this message translates to:
  /// **'Total cached: {sizeMb} MB'**
  String hifzTotalCachedSize(String sizeMb);

  /// No description provided for @hifzClearTempCache.
  ///
  /// In en, this message translates to:
  /// **'Clear Temporary Cache'**
  String get hifzClearTempCache;

  /// No description provided for @hifzDownloadSurah.
  ///
  /// In en, this message translates to:
  /// **'Download Surah for Offline'**
  String get hifzDownloadSurah;

  /// No description provided for @hifzPauseSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Studio & Audio Settings'**
  String get hifzPauseSettingsTitle;

  /// No description provided for @hifzPauseDynamic.
  ///
  /// In en, this message translates to:
  /// **'Dynamic (1.15× ayah)'**
  String get hifzPauseDynamic;

  /// No description provided for @hifzPauseFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed ({seconds}s)'**
  String hifzPauseFixed(int seconds);

  /// No description provided for @hifzAudioQuality.
  ///
  /// In en, this message translates to:
  /// **'Audio Quality'**
  String get hifzAudioQuality;

  /// No description provided for @hifzQuality64.
  ///
  /// In en, this message translates to:
  /// **'64 kbps (Data Saver)'**
  String get hifzQuality64;

  /// No description provided for @hifzQuality128.
  ///
  /// In en, this message translates to:
  /// **'128 kbps (High)'**
  String get hifzQuality128;

  /// No description provided for @hifzCompletionTitle.
  ///
  /// In en, this message translates to:
  /// **'MashaAllah! Wird Completed'**
  String get hifzCompletionTitle;

  /// No description provided for @hifzCompletionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your progress is saved and spaced repetition reviews are scheduled.'**
  String get hifzCompletionSubtitle;

  /// No description provided for @hifzEmptyPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Start Your Memorization Journey'**
  String get hifzEmptyPlanTitle;

  /// No description provided for @hifzEmptyPlanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a structured track below or create your own custom plan.'**
  String get hifzEmptyPlanSubtitle;

  /// No description provided for @hifzStartJourney.
  ///
  /// In en, this message translates to:
  /// **'Start Track'**
  String get hifzStartJourney;

  /// No description provided for @hifzAyahRepeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Ayah'**
  String get hifzAyahRepeatLabel;

  /// No description provided for @hifzRangeRepeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Range'**
  String get hifzRangeRepeatLabel;

  /// No description provided for @hifzSelectSurah.
  ///
  /// In en, this message translates to:
  /// **'Select Surah'**
  String get hifzSelectSurah;

  /// No description provided for @hifzFromAyah.
  ///
  /// In en, this message translates to:
  /// **'From Ayah'**
  String get hifzFromAyah;

  /// No description provided for @hifzToAyah.
  ///
  /// In en, this message translates to:
  /// **'To Ayah'**
  String get hifzToAyah;

  /// No description provided for @hifzDailyTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily Target (Ayahs)'**
  String get hifzDailyTargetLabel;

  /// No description provided for @hifzPlanTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan Title'**
  String get hifzPlanTitleLabel;

  /// No description provided for @hifzCreatePlanAction.
  ///
  /// In en, this message translates to:
  /// **'Create Plan'**
  String get hifzCreatePlanAction;

  /// No description provided for @hifzStartQuickLoopAction.
  ///
  /// In en, this message translates to:
  /// **'Start Quick Loop'**
  String get hifzStartQuickLoopAction;

  /// No description provided for @hifzNoCachedSurahs.
  ///
  /// In en, this message translates to:
  /// **'No downloaded surahs yet'**
  String get hifzNoCachedSurahs;

  /// No description provided for @hifzSearchSurahHint.
  ///
  /// In en, this message translates to:
  /// **'Search surah by name or number...'**
  String get hifzSearchSurahHint;

  /// No description provided for @hifzFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All (114)'**
  String get hifzFilterAll;

  /// No description provided for @hifzFilterInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get hifzFilterInProgress;

  /// No description provided for @hifzFilterCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get hifzFilterCompleted;

  /// No description provided for @hifzFilterFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get hifzFilterFeatured;

  /// No description provided for @hifzFilterJuzAmma.
  ///
  /// In en, this message translates to:
  /// **'Juz Amma'**
  String get hifzFilterJuzAmma;

  /// No description provided for @hifzFilterJuzTabarak.
  ///
  /// In en, this message translates to:
  /// **'Juz Tabarak'**
  String get hifzFilterJuzTabarak;

  /// No description provided for @hifzActiveJourneyBadge.
  ///
  /// In en, this message translates to:
  /// **'Active Journey'**
  String get hifzActiveJourneyBadge;

  /// No description provided for @hifzContinueMemorizing.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get hifzContinueMemorizing;

  /// No description provided for @hifzStartSurahAction.
  ///
  /// In en, this message translates to:
  /// **'Start Memorizing Surah'**
  String get hifzStartSurahAction;

  /// No description provided for @hifzContinueDayAction.
  ///
  /// In en, this message translates to:
  /// **'Continue Day {day}'**
  String hifzContinueDayAction(int day);

  /// No description provided for @hifzListenFullSurah.
  ///
  /// In en, this message translates to:
  /// **'Listen to Full Surah'**
  String get hifzListenFullSurah;

  /// No description provided for @hifzStopFullSurah.
  ///
  /// In en, this message translates to:
  /// **'Stop Full Recitation'**
  String get hifzStopFullSurah;

  /// No description provided for @hifzReciterPrefix.
  ///
  /// In en, this message translates to:
  /// **'Reciter: {name}'**
  String hifzReciterPrefix(String name);

  /// No description provided for @hifzPlanProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan Progress'**
  String get hifzPlanProgressLabel;

  /// No description provided for @hifzRetentionLabel.
  ///
  /// In en, this message translates to:
  /// **'Retention {percent}%'**
  String hifzRetentionLabel(int percent);

  /// No description provided for @hifzCompletedDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Completed Days'**
  String get hifzCompletedDaysLabel;

  /// No description provided for @hifzPlanDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan Duration'**
  String get hifzPlanDurationLabel;

  /// No description provided for @hifzStationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Stations'**
  String get hifzStationsLabel;

  /// No description provided for @hifzDaysUnit.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String hifzDaysUnit(int count);

  /// No description provided for @hifzStationsAndDays.
  ///
  /// In en, this message translates to:
  /// **'{stations} stations • {days} days'**
  String hifzStationsAndDays(int stations, int days);

  /// No description provided for @hifzSurahPlanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Complete roadmap in {days} days'**
  String hifzSurahPlanSubtitle(int days);

  /// No description provided for @hifzTodayReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Review'**
  String get hifzTodayReviewTitle;

  /// No description provided for @hifzNoDueReviewsToday.
  ///
  /// In en, this message translates to:
  /// **'No reviews due today 🎉'**
  String get hifzNoDueReviewsToday;

  /// No description provided for @hifzReviewCompletedAction.
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get hifzReviewCompletedAction;

  /// No description provided for @hifzStationHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Station {index}: {title}'**
  String hifzStationHeaderTitle(int index, String title);

  /// No description provided for @hifzStationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ayahs {start}–{end} • Days {dayStart}–{dayEnd}'**
  String hifzStationSubtitle(int start, int end, int dayStart, int dayEnd);

  /// No description provided for @hifzStationDaysProgress.
  ///
  /// In en, this message translates to:
  /// **'{done}/{total} days'**
  String hifzStationDaysProgress(int done, int total);

  /// No description provided for @hifzTabAyahs.
  ///
  /// In en, this message translates to:
  /// **'Ayahs'**
  String get hifzTabAyahs;

  /// No description provided for @hifzTabMushaf.
  ///
  /// In en, this message translates to:
  /// **'Mushaf'**
  String get hifzTabMushaf;

  /// No description provided for @hifzTabDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get hifzTabDays;

  /// No description provided for @hifzDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String hifzDayTitle(int day);

  /// No description provided for @hifzDayRangeSummary.
  ///
  /// In en, this message translates to:
  /// **'Ayahs {start}–{end} ({count} ayahs)'**
  String hifzDayRangeSummary(int start, int end, int count);

  /// No description provided for @hifzMarkStationComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark Entire Station Complete'**
  String get hifzMarkStationComplete;

  /// No description provided for @hifzUnmarkStationComplete.
  ///
  /// In en, this message translates to:
  /// **'Unmark Entire Station'**
  String get hifzUnmarkStationComplete;

  /// No description provided for @hifzTafsirButton.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get hifzTafsirButton;

  /// No description provided for @hifzTafsirUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Tafsir is not available for this ayah yet.'**
  String get hifzTafsirUnavailable;

  /// No description provided for @hifzMyRecordingsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Recordings'**
  String get hifzMyRecordingsTitle;

  /// No description provided for @hifzMyRecordingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record your recitation from memory, then listen and compare with the reciter.'**
  String get hifzMyRecordingsSubtitle;

  /// No description provided for @hifzStartRecording.
  ///
  /// In en, this message translates to:
  /// **'Start Recording'**
  String get hifzStartRecording;

  /// No description provided for @hifzStopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop Recording'**
  String get hifzStopRecording;

  /// No description provided for @hifzRecordingInProgress.
  ///
  /// In en, this message translates to:
  /// **'Recording...'**
  String get hifzRecordingInProgress;

  /// No description provided for @hifzNoRecordingsYet.
  ///
  /// In en, this message translates to:
  /// **'No recordings for this day yet'**
  String get hifzNoRecordingsYet;

  /// No description provided for @hifzRecordingClipLabel.
  ///
  /// In en, this message translates to:
  /// **'Recording {index}'**
  String hifzRecordingClipLabel(int index);

  /// No description provided for @hifzCompareWithReciter.
  ///
  /// In en, this message translates to:
  /// **'Compare with Reciter'**
  String get hifzCompareWithReciter;

  /// No description provided for @hifzMicPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Please grant microphone permission to record your recitation.'**
  String get hifzMicPermissionDenied;

  /// No description provided for @hifzSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Hifz & Reminder Settings'**
  String get hifzSettingsTitle;

  /// No description provided for @hifzDailyReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminder'**
  String get hifzDailyReminderTitle;

  /// No description provided for @hifzDailyReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We remind you every day at your chosen time'**
  String get hifzDailyReminderSubtitle;

  /// No description provided for @hifzReminderTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Reminder Time'**
  String get hifzReminderTimeLabel;

  /// No description provided for @hifzReminderAnchorLabel.
  ///
  /// In en, this message translates to:
  /// **'Reminder Schedule'**
  String get hifzReminderAnchorLabel;

  /// No description provided for @hifzAnchorFixed.
  ///
  /// In en, this message translates to:
  /// **'Custom Time'**
  String get hifzAnchorFixed;

  /// No description provided for @hifzAnchorFajr.
  ///
  /// In en, this message translates to:
  /// **'After Fajr'**
  String get hifzAnchorFajr;

  /// No description provided for @hifzAnchorMaghrib.
  ///
  /// In en, this message translates to:
  /// **'After Maghrib'**
  String get hifzAnchorMaghrib;

  /// No description provided for @hifzAnchorIsha.
  ///
  /// In en, this message translates to:
  /// **'After Isha'**
  String get hifzAnchorIsha;

  /// No description provided for @hifzReviewAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Spaced Review Alerts'**
  String get hifzReviewAlertTitle;

  /// No description provided for @hifzReviewAlertSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Only notify when reviews are due today'**
  String get hifzReviewAlertSubtitle;

  /// No description provided for @hifzStreakSaverTitle.
  ///
  /// In en, this message translates to:
  /// **'Streak Saver'**
  String get hifzStreakSaverTitle;

  /// No description provided for @hifzStreakSaverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gentle evening reminder if today\'s wird isn\'t done'**
  String get hifzStreakSaverSubtitle;

  /// No description provided for @hifzPaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Memorization Pace'**
  String get hifzPaceTitle;

  /// No description provided for @hifzPaceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust daily ayah load while keeping thematic stations'**
  String get hifzPaceSubtitle;

  /// No description provided for @hifzPaceRelaxed.
  ///
  /// In en, this message translates to:
  /// **'Relaxed'**
  String get hifzPaceRelaxed;

  /// No description provided for @hifzPaceBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get hifzPaceBalanced;

  /// No description provided for @hifzPaceIntensive.
  ///
  /// In en, this message translates to:
  /// **'Intensive'**
  String get hifzPaceIntensive;

  /// No description provided for @hifzShareProgress.
  ///
  /// In en, this message translates to:
  /// **'Share Progress'**
  String get hifzShareProgress;

  /// No description provided for @hifzAudioStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline Audio Storage'**
  String get hifzAudioStorageTitle;

  /// No description provided for @hifzLoopOff.
  ///
  /// In en, this message translates to:
  /// **'1×'**
  String get hifzLoopOff;

  /// No description provided for @hifzLoopThree.
  ///
  /// In en, this message translates to:
  /// **'3×'**
  String get hifzLoopThree;

  /// No description provided for @hifzLoopFive.
  ///
  /// In en, this message translates to:
  /// **'5×'**
  String get hifzLoopFive;

  /// No description provided for @hifzLoopInfinity.
  ///
  /// In en, this message translates to:
  /// **'∞'**
  String get hifzLoopInfinity;

  /// No description provided for @hifzMemorizeSurahHeading.
  ///
  /// In en, this message translates to:
  /// **'Memorize Surah {name}'**
  String hifzMemorizeSurahHeading(String name);

  /// No description provided for @ayahReminderSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Quranic Ayah Reminder'**
  String get ayahReminderSectionTitle;

  /// No description provided for @ayahReminderSwitchLabel.
  ///
  /// In en, this message translates to:
  /// **'Random Ayah Reminder'**
  String get ayahReminderSwitchLabel;

  /// No description provided for @ayahReminderActiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Active • Sends a random Quranic verse every 30 minutes'**
  String get ayahReminderActiveSubtitle;

  /// No description provided for @ayahReminderDisabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get ayahReminderDisabledSubtitle;

  /// No description provided for @reminderIntervalCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder Frequency'**
  String get reminderIntervalCardTitle;

  /// No description provided for @reminderIntervalCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how often you receive a reminder'**
  String get reminderIntervalCardSubtitle;

  /// No description provided for @reminderEveryHalfHour.
  ///
  /// In en, this message translates to:
  /// **'Every 30 min'**
  String get reminderEveryHalfHour;

  /// No description provided for @reminderEveryOneHour.
  ///
  /// In en, this message translates to:
  /// **'Every 1 hour'**
  String get reminderEveryOneHour;

  /// No description provided for @reminderEveryOneAndHalfHours.
  ///
  /// In en, this message translates to:
  /// **'Every 1.5 hours'**
  String get reminderEveryOneAndHalfHours;

  /// No description provided for @reminderEveryTwoHours.
  ///
  /// In en, this message translates to:
  /// **'Every 2 hours'**
  String get reminderEveryTwoHours;

  /// No description provided for @reminderEveryTwoAndHalfHours.
  ///
  /// In en, this message translates to:
  /// **'Every 2.5 hours'**
  String get reminderEveryTwoAndHalfHours;

  /// No description provided for @reminderEveryHours.
  ///
  /// In en, this message translates to:
  /// **'Every {hours} hours'**
  String reminderEveryHours(int hours);

  /// No description provided for @reminderEveryHoursAndHalf.
  ///
  /// In en, this message translates to:
  /// **'Every {hours}.5 hours'**
  String reminderEveryHoursAndHalf(int hours);

  /// No description provided for @salawatReminderActiveWithInterval.
  ///
  /// In en, this message translates to:
  /// **'Active • {interval} with Salli Ala Muhammad audio'**
  String salawatReminderActiveWithInterval(String interval);

  /// No description provided for @ayahReminderActiveWithInterval.
  ///
  /// In en, this message translates to:
  /// **'Active • Sends a random Quranic verse {interval}'**
  String ayahReminderActiveWithInterval(String interval);

  /// No description provided for @ayahReminderSettingsTileTitle.
  ///
  /// In en, this message translates to:
  /// **'Ayah Reminder Settings'**
  String get ayahReminderSettingsTileTitle;

  /// No description provided for @ayahReminderSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quranic Ayah Reminder'**
  String get ayahReminderSettingsTitle;

  /// No description provided for @ayahReminderSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Periodic random Quranic verses for reflection'**
  String get ayahReminderSettingsSubtitle;

  /// No description provided for @ayahReminderHeroSource.
  ///
  /// In en, this message translates to:
  /// **'Surah Sad • Ayah 29'**
  String get ayahReminderHeroSource;

  /// No description provided for @ayahReminderHeroText.
  ///
  /// In en, this message translates to:
  /// **'«This is a blessed Book which We have revealed to you, that they might reflect upon its verses and that those of understanding would be reminded»'**
  String get ayahReminderHeroText;

  /// No description provided for @ayahReminderToggleTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable Ayah Reminder'**
  String get ayahReminderToggleTitle;

  /// No description provided for @ayahReminderToggleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send periodic notifications with random Quranic verses for daily reflection'**
  String get ayahReminderToggleSubtitle;

  /// No description provided for @ayahReminderPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Preview'**
  String get ayahReminderPreviewTitle;

  /// No description provided for @ayahReminderPreviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How the Ayah notification appears on your phone screen'**
  String get ayahReminderPreviewSubtitle;

  /// No description provided for @ayahReminderPreviewAppName.
  ///
  /// In en, this message translates to:
  /// **'Hojaty'**
  String get ayahReminderPreviewAppName;

  /// No description provided for @ayahReminderPreviewTimeNow.
  ///
  /// In en, this message translates to:
  /// **'• Now'**
  String get ayahReminderPreviewTimeNow;

  /// No description provided for @ayahReminderPreviewSampleTitle.
  ///
  /// In en, this message translates to:
  /// **'Ayah & Reflection • Surah Ar-Ra\'d'**
  String get ayahReminderPreviewSampleTitle;

  /// No description provided for @ayahReminderPreviewSampleBody.
  ///
  /// In en, this message translates to:
  /// **'«Unquestionably, by the remembrance of Allah hearts are assured»'**
  String get ayahReminderPreviewSampleBody;

  /// No description provided for @hifzSmartReciteTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Recitation'**
  String get hifzSmartReciteTitle;

  /// No description provided for @hifzSmartReciteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Offline recitation check'**
  String get hifzSmartReciteTooltip;

  /// No description provided for @hifzSmartReciteDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Download Offline Recitation Assistant'**
  String get hifzSmartReciteDownloadTitle;

  /// No description provided for @hifzSmartReciteDownloadBody.
  ///
  /// In en, this message translates to:
  /// **'Downloads ~35 MB once to follow your recitation word by word and detect memorization mistakes completely offline. Audio never leaves your device.'**
  String get hifzSmartReciteDownloadBody;

  /// No description provided for @hifzSmartReciteDownloadButton.
  ///
  /// In en, this message translates to:
  /// **'Download & Start'**
  String get hifzSmartReciteDownloadButton;

  /// No description provided for @hifzSmartReciteStageModel.
  ///
  /// In en, this message translates to:
  /// **'Downloading recitation model…'**
  String get hifzSmartReciteStageModel;

  /// No description provided for @hifzSmartReciteStageReference.
  ///
  /// In en, this message translates to:
  /// **'Downloading Quran word index…'**
  String get hifzSmartReciteStageReference;

  /// No description provided for @hifzSmartReciteStageVerifier.
  ///
  /// In en, this message translates to:
  /// **'Downloading pronunciation verifier…'**
  String get hifzSmartReciteStageVerifier;

  /// No description provided for @hifzSmartReciteStageWarmup.
  ///
  /// In en, this message translates to:
  /// **'Preparing engine on device…'**
  String get hifzSmartReciteStageWarmup;

  /// No description provided for @hifzSmartReciteReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to listen'**
  String get hifzSmartReciteReady;

  /// No description provided for @hifzSmartReciteStart.
  ///
  /// In en, this message translates to:
  /// **'Start Recitation'**
  String get hifzSmartReciteStart;

  /// No description provided for @hifzSmartReciteStop.
  ///
  /// In en, this message translates to:
  /// **'Stop & View Summary'**
  String get hifzSmartReciteStop;

  /// No description provided for @hifzSmartReciteRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry Passage'**
  String get hifzSmartReciteRetry;

  /// No description provided for @hifzSmartReciteAcquiring.
  ///
  /// In en, this message translates to:
  /// **'Finding your place…'**
  String get hifzSmartReciteAcquiring;

  /// No description provided for @hifzSmartReciteListening.
  ///
  /// In en, this message translates to:
  /// **'Listening…'**
  String get hifzSmartReciteListening;

  /// No description provided for @hifzSmartReciteAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Repeated phrase — keep reciting'**
  String get hifzSmartReciteAmbiguous;

  /// No description provided for @hifzSmartReciteLost.
  ///
  /// In en, this message translates to:
  /// **'Could not lock — repeat from last ayah'**
  String get hifzSmartReciteLost;

  /// No description provided for @hifzSmartReciteBlindMode.
  ///
  /// In en, this message translates to:
  /// **'Blind'**
  String get hifzSmartReciteBlindMode;

  /// No description provided for @hifzSmartReciteFollowMode.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get hifzSmartReciteFollowMode;

  /// No description provided for @hifzSmartRecitePronunciationToggle.
  ///
  /// In en, this message translates to:
  /// **'Pronunciation & Tajweed'**
  String get hifzSmartRecitePronunciationToggle;

  /// No description provided for @hifzSmartRecitePronunciationHint.
  ///
  /// In en, this message translates to:
  /// **'Checks vowels, shadda, madd, ghunna, and heavy/light letters'**
  String get hifzSmartRecitePronunciationHint;

  /// No description provided for @hifzSmartReciteMistakeWrongWord.
  ///
  /// In en, this message translates to:
  /// **'Wrong word'**
  String get hifzSmartReciteMistakeWrongWord;

  /// No description provided for @hifzSmartReciteMistakeOmittedWord.
  ///
  /// In en, this message translates to:
  /// **'Omitted word'**
  String get hifzSmartReciteMistakeOmittedWord;

  /// No description provided for @hifzSmartReciteMistakeAddedWord.
  ///
  /// In en, this message translates to:
  /// **'Added word'**
  String get hifzSmartReciteMistakeAddedWord;

  /// No description provided for @hifzSmartReciteMistakeSkippedPassage.
  ///
  /// In en, this message translates to:
  /// **'Skipped passage'**
  String get hifzSmartReciteMistakeSkippedPassage;

  /// No description provided for @hifzSmartReciteMistakePronunciation.
  ///
  /// In en, this message translates to:
  /// **'Pronunciation / Tajweed'**
  String get hifzSmartReciteMistakePronunciation;

  /// No description provided for @hifzSmartReciteSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Recitation Summary'**
  String get hifzSmartReciteSummaryTitle;

  /// No description provided for @hifzSmartReciteSummaryNoMistakes.
  ///
  /// In en, this message translates to:
  /// **'MashaAllah! No memorization mistakes detected.'**
  String get hifzSmartReciteSummaryNoMistakes;

  /// No description provided for @hifzSmartReciteSummaryMistakesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} mistake(s) detected'**
  String hifzSmartReciteSummaryMistakesCount(int count);

  /// No description provided for @hifzSmartReciteSummaryWordsReached.
  ///
  /// In en, this message translates to:
  /// **'{count} word(s) followed'**
  String hifzSmartReciteSummaryWordsReached(int count);

  /// No description provided for @hifzSmartReciteMicDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is required for Smart Recitation.'**
  String get hifzSmartReciteMicDenied;

  /// No description provided for @hifzSmartReciteUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Smart Recitation is not available on this platform yet.'**
  String get hifzSmartReciteUnavailable;

  /// No description provided for @hifzSmartReciteOfflineModelTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline Recitation Model'**
  String get hifzSmartReciteOfflineModelTitle;

  /// No description provided for @hifzSmartReciteOfflineModelSize.
  ///
  /// In en, this message translates to:
  /// **'{size} MB cached'**
  String hifzSmartReciteOfflineModelSize(String size);

  /// No description provided for @hifzSmartReciteDeleteModel.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get hifzSmartReciteDeleteModel;

  /// No description provided for @hifzSmartReciteModelNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded yet (~35 MB)'**
  String get hifzSmartReciteModelNotDownloaded;

  /// No description provided for @hifzSmartReciteModelDeleted.
  ///
  /// In en, this message translates to:
  /// **'Offline recitation model deleted'**
  String get hifzSmartReciteModelDeleted;

  /// No description provided for @hifzSmartReciteAccuracyLabel.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get hifzSmartReciteAccuracyLabel;

  /// No description provided for @hifzSmartReciteCoverageLabel.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get hifzSmartReciteCoverageLabel;

  /// No description provided for @hifzSmartReciteDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get hifzSmartReciteDurationLabel;

  /// No description provided for @hifzSmartReciteSelfCorrected.
  ///
  /// In en, this message translates to:
  /// **'{count} self-corrected'**
  String hifzSmartReciteSelfCorrected(int count);

  /// No description provided for @hifzSmartReciteFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get hifzSmartReciteFilterAll;

  /// No description provided for @hifzSmartReciteFilterMemorization.
  ///
  /// In en, this message translates to:
  /// **'Memorization'**
  String get hifzSmartReciteFilterMemorization;

  /// No description provided for @hifzSmartReciteFilterTajweed.
  ///
  /// In en, this message translates to:
  /// **'Tajweed'**
  String get hifzSmartReciteFilterTajweed;

  /// No description provided for @hifzSmartReciteLowConfidence.
  ///
  /// In en, this message translates to:
  /// **'Possible'**
  String get hifzSmartReciteLowConfidence;

  /// No description provided for @hifzSmartRecitePlayAyahTooltip.
  ///
  /// In en, this message translates to:
  /// **'Listen to this ayah'**
  String get hifzSmartRecitePlayAyahTooltip;

  /// No description provided for @hifzSmartReciteMistakeShortVowel.
  ///
  /// In en, this message translates to:
  /// **'Wrong vowel (harakah)'**
  String get hifzSmartReciteMistakeShortVowel;

  /// No description provided for @hifzSmartReciteMistakeConsonant.
  ///
  /// In en, this message translates to:
  /// **'Letter pronunciation'**
  String get hifzSmartReciteMistakeConsonant;

  /// No description provided for @hifzSmartReciteMistakeMissingShadda.
  ///
  /// In en, this message translates to:
  /// **'Missing shadda'**
  String get hifzSmartReciteMistakeMissingShadda;

  /// No description provided for @hifzSmartReciteMistakeMadd.
  ///
  /// In en, this message translates to:
  /// **'Shortened madd'**
  String get hifzSmartReciteMistakeMadd;

  /// No description provided for @hifzSmartReciteMistakeTafkheem.
  ///
  /// In en, this message translates to:
  /// **'Heavy/light letter'**
  String get hifzSmartReciteMistakeTafkheem;

  /// No description provided for @hifzSmartReciteMistakeGhunna.
  ///
  /// In en, this message translates to:
  /// **'Short ghunna'**
  String get hifzSmartReciteMistakeGhunna;

  /// No description provided for @hifzSmartReciteMistakeQalqalah.
  ///
  /// In en, this message translates to:
  /// **'Missing qalqalah'**
  String get hifzSmartReciteMistakeQalqalah;

  /// No description provided for @hifzSmartReciteTipWrongWord.
  ///
  /// In en, this message translates to:
  /// **'Compare this word carefully with the Mushaf.'**
  String get hifzSmartReciteTipWrongWord;

  /// No description provided for @hifzSmartReciteTipOmittedWord.
  ///
  /// In en, this message translates to:
  /// **'This word was skipped during recitation.'**
  String get hifzSmartReciteTipOmittedWord;

  /// No description provided for @hifzSmartReciteTipAddedWord.
  ///
  /// In en, this message translates to:
  /// **'An extra word was recited here.'**
  String get hifzSmartReciteTipAddedWord;

  /// No description provided for @hifzSmartReciteTipSkippedPassage.
  ///
  /// In en, this message translates to:
  /// **'One or more ayahs were skipped from this point.'**
  String get hifzSmartReciteTipSkippedPassage;

  /// No description provided for @hifzSmartReciteTipShortVowel.
  ///
  /// In en, this message translates to:
  /// **'Check the fathah, kasrah, or dammah on this word.'**
  String get hifzSmartReciteTipShortVowel;

  /// No description provided for @hifzSmartReciteTipConsonant.
  ///
  /// In en, this message translates to:
  /// **'Focus on the articulation point (makhraj) of the letter.'**
  String get hifzSmartReciteTipConsonant;

  /// No description provided for @hifzSmartReciteTipMissingShadda.
  ///
  /// In en, this message translates to:
  /// **'Emphasize and hold the doubled letter (shadda).'**
  String get hifzSmartReciteTipMissingShadda;

  /// No description provided for @hifzSmartReciteTipMadd.
  ///
  /// In en, this message translates to:
  /// **'Extend this obligatory madd longer.'**
  String get hifzSmartReciteTipMadd;

  /// No description provided for @hifzSmartReciteTipTafkheem.
  ///
  /// In en, this message translates to:
  /// **'Check whether the letter should be heavy or light.'**
  String get hifzSmartReciteTipTafkheem;

  /// No description provided for @hifzSmartReciteTipGhunna.
  ///
  /// In en, this message translates to:
  /// **'Hold the nasal sound (ghunna) for two counts.'**
  String get hifzSmartReciteTipGhunna;

  /// No description provided for @hifzSmartReciteTipQalqalah.
  ///
  /// In en, this message translates to:
  /// **'Give this letter a clear echoing bounce (qalqalah).'**
  String get hifzSmartReciteTipQalqalah;

  /// No description provided for @quranJuzsShort.
  ///
  /// In en, this message translates to:
  /// **'Juzs'**
  String get quranJuzsShort;

  /// No description provided for @quranJuzsQuartersTitle.
  ///
  /// In en, this message translates to:
  /// **'Juzs & Quarters'**
  String get quranJuzsQuartersTitle;

  /// No description provided for @quranJuzsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'30 Juz • 60 Hizb • 240 Quarters'**
  String get quranJuzsSubtitle;

  /// No description provided for @searchJuzsHint.
  ///
  /// In en, this message translates to:
  /// **'Search by juz, surah, or page...'**
  String get searchJuzsHint;

  /// No description provided for @allJuzs.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allJuzs;

  /// No description provided for @currentReadingPosition.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get currentReadingPosition;

  /// No description provided for @pageRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Pages {start}–{end}'**
  String pageRangeLabel(int start, int end);

  /// No description provided for @openJuz.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openJuz;

  /// No description provided for @shareQuranPage.
  ///
  /// In en, this message translates to:
  /// **'Share Page'**
  String get shareQuranPage;

  /// No description provided for @shareQuranPageCaption.
  ///
  /// In en, this message translates to:
  /// **'Read the Holy Quran on Hojaty'**
  String get shareQuranPageCaption;

  /// No description provided for @googlePlayLabel.
  ///
  /// In en, this message translates to:
  /// **'Google Play'**
  String get googlePlayLabel;

  /// No description provided for @appStoreLabel.
  ///
  /// In en, this message translates to:
  /// **'App Store'**
  String get appStoreLabel;

  /// No description provided for @shareQuranPageError.
  ///
  /// In en, this message translates to:
  /// **'Could not share page, please try again'**
  String get shareQuranPageError;

  /// No description provided for @hifzSmartReciteLaunchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Recite aloud & check mistakes offline'**
  String get hifzSmartReciteLaunchSubtitle;

  /// No description provided for @mushafSurahOrderLabel.
  ///
  /// In en, this message translates to:
  /// **'ترتيبها'**
  String get mushafSurahOrderLabel;

  /// No description provided for @mushafSurahAyatLabel.
  ///
  /// In en, this message translates to:
  /// **'آياتها'**
  String get mushafSurahAyatLabel;

  /// No description provided for @mushafJuzLabel.
  ///
  /// In en, this message translates to:
  /// **'الجزء'**
  String get mushafJuzLabel;

  /// No description provided for @mushafHizbLabel.
  ///
  /// In en, this message translates to:
  /// **'الحزب'**
  String get mushafHizbLabel;

  /// No description provided for @mushafQuarterLabel.
  ///
  /// In en, this message translates to:
  /// **'ربع'**
  String get mushafQuarterLabel;

  /// No description provided for @mushafHalfLabel.
  ///
  /// In en, this message translates to:
  /// **'نصف'**
  String get mushafHalfLabel;

  /// No description provided for @mushafThreeQuartersLabel.
  ///
  /// In en, this message translates to:
  /// **'ثلاثة أرباع'**
  String get mushafThreeQuartersLabel;

  /// No description provided for @zakatQuickAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Zakat Calculator'**
  String get zakatQuickAccessTitle;

  /// No description provided for @zakatQuickAccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Cash, Gold, Business, Stocks, Crops & more'**
  String get zakatQuickAccessSubtitle;

  /// No description provided for @zakatQuickAccessAction.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get zakatQuickAccessAction;

  /// No description provided for @zakatScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Zakat Calculator'**
  String get zakatScreenTitle;

  /// No description provided for @zakatSettingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Fiqh & Nisab Settings'**
  String get zakatSettingsTooltip;

  /// No description provided for @zakatHistoryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Saved Records'**
  String get zakatHistoryTooltip;

  /// No description provided for @zakatNisabBannerLabel.
  ///
  /// In en, this message translates to:
  /// **'Nisab: {amount} {currency} ({standard})'**
  String zakatNisabBannerLabel(String amount, String currency, String standard);

  /// No description provided for @zakatNisabGoldShort.
  ///
  /// In en, this message translates to:
  /// **'85g Gold'**
  String get zakatNisabGoldShort;

  /// No description provided for @zakatNisabSilverShort.
  ///
  /// In en, this message translates to:
  /// **'595g Silver'**
  String get zakatNisabSilverShort;

  /// No description provided for @zakatEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get zakatEdit;

  /// No description provided for @zakatHijriShort.
  ///
  /// In en, this message translates to:
  /// **'Hijri 2.5%'**
  String get zakatHijriShort;

  /// No description provided for @zakatGregorianShort.
  ///
  /// In en, this message translates to:
  /// **'Gregorian 2.5775%'**
  String get zakatGregorianShort;

  /// No description provided for @zakatCategoryCombined.
  ///
  /// In en, this message translates to:
  /// **'Combined'**
  String get zakatCategoryCombined;

  /// No description provided for @zakatCategoryCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get zakatCategoryCash;

  /// No description provided for @zakatCategoryGoldSilver.
  ///
  /// In en, this message translates to:
  /// **'Gold & Silver'**
  String get zakatCategoryGoldSilver;

  /// No description provided for @zakatCategoryBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get zakatCategoryBusiness;

  /// No description provided for @zakatCategoryStocks.
  ///
  /// In en, this message translates to:
  /// **'Stocks'**
  String get zakatCategoryStocks;

  /// No description provided for @zakatCategoryRealEstate.
  ///
  /// In en, this message translates to:
  /// **'Real Estate'**
  String get zakatCategoryRealEstate;

  /// No description provided for @zakatCategoryCrops.
  ///
  /// In en, this message translates to:
  /// **'Crops'**
  String get zakatCategoryCrops;

  /// No description provided for @zakatCategoryLivestock.
  ///
  /// In en, this message translates to:
  /// **'Livestock'**
  String get zakatCategoryLivestock;

  /// No description provided for @zakatCategoryRikaz.
  ///
  /// In en, this message translates to:
  /// **'Rikaz'**
  String get zakatCategoryRikaz;

  /// No description provided for @zakatCategoryFitr.
  ///
  /// In en, this message translates to:
  /// **'Fitr'**
  String get zakatCategoryFitr;

  /// No description provided for @zakatBelowNisabTitle.
  ///
  /// In en, this message translates to:
  /// **'Below Nisab — No Zakat Due'**
  String get zakatBelowNisabTitle;

  /// No description provided for @zakatBelowNisabSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of Nisab threshold'**
  String zakatBelowNisabSubtitle(String percent);

  /// No description provided for @zakatNisabReached.
  ///
  /// In en, this message translates to:
  /// **'Nisab Reached'**
  String get zakatNisabReached;

  /// No description provided for @zakatNoNisabRequired.
  ///
  /// In en, this message translates to:
  /// **'No Nisab Required'**
  String get zakatNoNisabRequired;

  /// No description provided for @zakatDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Zakat Due'**
  String get zakatDueLabel;

  /// No description provided for @zakatViewBreakdown.
  ///
  /// In en, this message translates to:
  /// **'View Breakdown'**
  String get zakatViewBreakdown;

  /// No description provided for @zakatOfNisab.
  ///
  /// In en, this message translates to:
  /// **'{current} / {nisab}'**
  String zakatOfNisab(String current, String nisab);

  /// No description provided for @zakatResetSection.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get zakatResetSection;

  /// No description provided for @zakatSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Fiqh & Nisab Settings'**
  String get zakatSettingsTitle;

  /// No description provided for @zakatSettingsCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency Code'**
  String get zakatSettingsCurrencyLabel;

  /// No description provided for @zakatSettingsCurrencyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. EGP, SAR, USD'**
  String get zakatSettingsCurrencyHint;

  /// No description provided for @zakatSettingsGoldPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'24K Gold Price / gram'**
  String get zakatSettingsGoldPriceLabel;

  /// No description provided for @zakatSettingsSilverPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'999 Silver Price / gram'**
  String get zakatSettingsSilverPriceLabel;

  /// No description provided for @zakatSettingsNisabStandardTitle.
  ///
  /// In en, this message translates to:
  /// **'Nisab Standard'**
  String get zakatSettingsNisabStandardTitle;

  /// No description provided for @zakatSettingsNisabGoldOption.
  ///
  /// In en, this message translates to:
  /// **'Gold (85g)'**
  String get zakatSettingsNisabGoldOption;

  /// No description provided for @zakatSettingsNisabSilverOption.
  ///
  /// In en, this message translates to:
  /// **'Silver (595g)'**
  String get zakatSettingsNisabSilverOption;

  /// No description provided for @zakatSettingsCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendar Year'**
  String get zakatSettingsCalendarTitle;

  /// No description provided for @zakatSettingsCalendarHijriOption.
  ///
  /// In en, this message translates to:
  /// **'Hijri (2.5%)'**
  String get zakatSettingsCalendarHijriOption;

  /// No description provided for @zakatSettingsCalendarGregorianOption.
  ///
  /// In en, this message translates to:
  /// **'Gregorian (2.5775%)'**
  String get zakatSettingsCalendarGregorianOption;

  /// No description provided for @zakatSettingsJewelryTitle.
  ///
  /// In en, this message translates to:
  /// **'Women\'s Personal Jewelry'**
  String get zakatSettingsJewelryTitle;

  /// No description provided for @zakatSettingsJewelryExempt.
  ///
  /// In en, this message translates to:
  /// **'Exempt (Majority: Shafi\'i, Maliki, Hanbali)'**
  String get zakatSettingsJewelryExempt;

  /// No description provided for @zakatSettingsJewelryIncluded.
  ///
  /// In en, this message translates to:
  /// **'Included (Hanafi opinion)'**
  String get zakatSettingsJewelryIncluded;

  /// No description provided for @zakatSettingsCdTitle.
  ///
  /// In en, this message translates to:
  /// **'Bank Certificates (CDs)'**
  String get zakatSettingsCdTitle;

  /// No description provided for @zakatSettingsCdPrincipalPlusProfit.
  ///
  /// In en, this message translates to:
  /// **'2.5% on Principal + Remaining Profit'**
  String get zakatSettingsCdPrincipalPlusProfit;

  /// No description provided for @zakatSettingsCdPrincipalPlusProfitSub.
  ///
  /// In en, this message translates to:
  /// **'Majority & AAOIFI Standard 35'**
  String get zakatSettingsCdPrincipalPlusProfitSub;

  /// No description provided for @zakatSettingsCdProfitOnly.
  ///
  /// In en, this message translates to:
  /// **'10% on Profit Only'**
  String get zakatSettingsCdProfitOnly;

  /// No description provided for @zakatSettingsCdProfitOnlySub.
  ///
  /// In en, this message translates to:
  /// **'Egyptian Dar al-Ifta (for living income)'**
  String get zakatSettingsCdProfitOnlySub;

  /// No description provided for @zakatSettingsSave.
  ///
  /// In en, this message translates to:
  /// **'Apply Settings'**
  String get zakatSettingsSave;

  /// No description provided for @zakatSettingsResetDefaults.
  ///
  /// In en, this message translates to:
  /// **'Reset Defaults'**
  String get zakatSettingsResetDefaults;

  /// No description provided for @zakatFieldInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Fiqh Ruling'**
  String get zakatFieldInfoTitle;

  /// No description provided for @zakatClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get zakatClose;

  /// No description provided for @zakatDebtsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Debts (Receivables & Payables)'**
  String get zakatDebtsSectionTitle;

  /// No description provided for @zakatDebtsSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add money owed to you and current-year debts'**
  String get zakatDebtsSectionSubtitle;

  /// No description provided for @zakatReceivablesLabel.
  ///
  /// In en, this message translates to:
  /// **'Receivables (Owed to you)'**
  String get zakatReceivablesLabel;

  /// No description provided for @zakatReceivablesTip.
  ///
  /// In en, this message translates to:
  /// **'Money others owe you. Only strong, collectible debts on solvent debtors are added to your Zakatable pool each year. Doubtful debts are Zakated for one year once actually collected.'**
  String get zakatReceivablesTip;

  /// No description provided for @zakatReceivablesCollectibleTitle.
  ///
  /// In en, this message translates to:
  /// **'Likely to be repaid (included)'**
  String get zakatReceivablesCollectibleTitle;

  /// No description provided for @zakatReceivablesDoubtfulSub.
  ///
  /// In en, this message translates to:
  /// **'Doubtful debt — excluded until collected'**
  String get zakatReceivablesDoubtfulSub;

  /// No description provided for @zakatPayablesLabel.
  ///
  /// In en, this message translates to:
  /// **'Payables (Due within 12 months)'**
  String get zakatPayablesLabel;

  /// No description provided for @zakatPayablesHelper.
  ///
  /// In en, this message translates to:
  /// **'Include only immediate debts and installments due during the current Zakat year, not the full multi-year loan balance.'**
  String get zakatPayablesHelper;

  /// No description provided for @zakatPayablesTip.
  ///
  /// In en, this message translates to:
  /// **'Immediate obligations and only the next 12 months of long-term installments (mortgages, car loans) are deducted from your Zakatable pool per contemporary Fiqh councils.'**
  String get zakatPayablesTip;

  /// No description provided for @zakatCombinedCashSection.
  ///
  /// In en, this message translates to:
  /// **'Cash, Bank & Savings'**
  String get zakatCombinedCashSection;

  /// No description provided for @zakatCombinedGoldSilverSection.
  ///
  /// In en, this message translates to:
  /// **'Gold & Silver'**
  String get zakatCombinedGoldSilverSection;

  /// No description provided for @zakatCombinedBusinessSection.
  ///
  /// In en, this message translates to:
  /// **'Trade & Business Goods'**
  String get zakatCombinedBusinessSection;

  /// No description provided for @zakatCashOnHandLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash on Hand'**
  String get zakatCashOnHandLabel;

  /// No description provided for @zakatCashOnHandTip.
  ///
  /// In en, this message translates to:
  /// **'Physical paper currency kept at home, wallet, or safe.'**
  String get zakatCashOnHandTip;

  /// No description provided for @zakatBankBalancesLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank Accounts (Checking / Savings)'**
  String get zakatBankBalancesLabel;

  /// No description provided for @zakatBankBalancesTip.
  ///
  /// In en, this message translates to:
  /// **'Total available balance across all current and savings accounts.'**
  String get zakatBankBalancesTip;

  /// No description provided for @zakatEWalletsLabel.
  ///
  /// In en, this message translates to:
  /// **'E-Wallets & Digital Cash'**
  String get zakatEWalletsLabel;

  /// No description provided for @zakatEWalletsTip.
  ///
  /// In en, this message translates to:
  /// **'Balances stored in mobile wallets, prepaid cards, or payment apps.'**
  String get zakatEWalletsTip;

  /// No description provided for @zakatCdPrincipalAndProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Certificates / CDs (Principal + Profit)'**
  String get zakatCdPrincipalAndProfitLabel;

  /// No description provided for @zakatCdProfitOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Annual CD Profit Received'**
  String get zakatCdProfitOnlyLabel;

  /// No description provided for @zakatCdBadgePrincipal.
  ///
  /// In en, this message translates to:
  /// **'Active: 2.5% Principal + Profit'**
  String get zakatCdBadgePrincipal;

  /// No description provided for @zakatCdBadgeProfitOnly.
  ///
  /// In en, this message translates to:
  /// **'Active: 10% Profit Only'**
  String get zakatCdBadgeProfitOnly;

  /// No description provided for @zakatCdTip.
  ///
  /// In en, this message translates to:
  /// **'Tap the ruling badge to switch between the majority/AAOIFI ruling (2.5% on principal + remaining profit after Hawl) and the 10% on profit-only ruling.'**
  String get zakatCdTip;

  /// No description provided for @zakatPureGoldChip.
  ///
  /// In en, this message translates to:
  /// **'Pure 24K Gold: {grams}g / 85g Nisab'**
  String zakatPureGoldChip(String grams);

  /// No description provided for @zakatPureSilverChip.
  ///
  /// In en, this message translates to:
  /// **'Pure 999 Silver: {grams}g / 595g Nisab'**
  String zakatPureSilverChip(String grams);

  /// No description provided for @zakatAddMetalButton.
  ///
  /// In en, this message translates to:
  /// **'Add Gold / Silver'**
  String get zakatAddMetalButton;

  /// No description provided for @zakatNoMetalsYet.
  ///
  /// In en, this message translates to:
  /// **'No gold or silver items added yet'**
  String get zakatNoMetalsYet;

  /// No description provided for @zakatNoMetalsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add bullion, coins, or jewelry and karat conversion is handled automatically.'**
  String get zakatNoMetalsSubtitle;

  /// No description provided for @zakatMetalItemSummary.
  ///
  /// In en, this message translates to:
  /// **'{weight}g ({karat}) → {pure}g pure'**
  String zakatMetalItemSummary(String weight, String karat, String pure);

  /// No description provided for @zakatMetalGoldLabel.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get zakatMetalGoldLabel;

  /// No description provided for @zakatMetalSilverLabel.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get zakatMetalSilverLabel;

  /// No description provided for @zakatMetalPurposeSavings.
  ///
  /// In en, this message translates to:
  /// **'Savings / Bullion'**
  String get zakatMetalPurposeSavings;

  /// No description provided for @zakatMetalPurposeJewelry.
  ///
  /// In en, this message translates to:
  /// **'Personal Jewelry'**
  String get zakatMetalPurposeJewelry;

  /// No description provided for @zakatMetalExemptTag.
  ///
  /// In en, this message translates to:
  /// **'Exempt per settings'**
  String get zakatMetalExemptTag;

  /// No description provided for @zakatAddMetalTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Gold or Silver Item'**
  String get zakatAddMetalTitle;

  /// No description provided for @zakatMetalTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Metal'**
  String get zakatMetalTypeLabel;

  /// No description provided for @zakatKaratLabel.
  ///
  /// In en, this message translates to:
  /// **'Karat / Purity'**
  String get zakatKaratLabel;

  /// No description provided for @zakatWeightGramsLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight (grams)'**
  String get zakatWeightGramsLabel;

  /// No description provided for @zakatWeightGramsTip.
  ///
  /// In en, this message translates to:
  /// **'Enter the net weight of gold or silver excluding stones/gems when calculating Zakat value.'**
  String get zakatWeightGramsTip;

  /// No description provided for @zakatPurposeLabel.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get zakatPurposeLabel;

  /// No description provided for @zakatSaveItem.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get zakatSaveItem;

  /// No description provided for @zakatInvalidWeightError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid weight greater than zero.'**
  String get zakatInvalidWeightError;

  /// No description provided for @zakatDeleteItemTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get zakatDeleteItemTooltip;

  /// No description provided for @zakatBusinessFixedAssetsBanner.
  ///
  /// In en, this message translates to:
  /// **'Fixed assets (buildings, machinery, work vehicles, furniture) are exempt from Zakat — do not include them.'**
  String get zakatBusinessFixedAssetsBanner;

  /// No description provided for @zakatBusinessAssetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Zakatable Business Assets'**
  String get zakatBusinessAssetsTitle;

  /// No description provided for @zakatBusinessLiabilitiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Deductible Business Liabilities'**
  String get zakatBusinessLiabilitiesTitle;

  /// No description provided for @zakatBusinessCashLabel.
  ///
  /// In en, this message translates to:
  /// **'Business Cash & Bank'**
  String get zakatBusinessCashLabel;

  /// No description provided for @zakatBusinessCashTip.
  ///
  /// In en, this message translates to:
  /// **'Cash register and corporate bank balances available on your Zakat date.'**
  String get zakatBusinessCashTip;

  /// No description provided for @zakatBusinessInventoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Inventory (at market selling price)'**
  String get zakatBusinessInventoryLabel;

  /// No description provided for @zakatBusinessInventoryTip.
  ///
  /// In en, this message translates to:
  /// **'Value finished goods held for sale at current wholesale/market selling price on the Zakat date — not original purchase cost.'**
  String get zakatBusinessInventoryTip;

  /// No description provided for @zakatBusinessReceivablesLabel.
  ///
  /// In en, this message translates to:
  /// **'Collectible Customer Receivables'**
  String get zakatBusinessReceivablesLabel;

  /// No description provided for @zakatBusinessReceivablesTip.
  ///
  /// In en, this message translates to:
  /// **'Confirmed amounts owed by creditworthy customers.'**
  String get zakatBusinessReceivablesTip;

  /// No description provided for @zakatBusinessPayablesLabel.
  ///
  /// In en, this message translates to:
  /// **'Due Debts, Suppliers & Salaries'**
  String get zakatBusinessPayablesLabel;

  /// No description provided for @zakatBusinessPayablesTip.
  ///
  /// In en, this message translates to:
  /// **'Immediate supplier invoices, accrued wages, taxes due, and loan installments falling due within the current 12 months.'**
  String get zakatBusinessPayablesTip;

  /// No description provided for @zakatStocksTraderMode.
  ///
  /// In en, this message translates to:
  /// **'Trader'**
  String get zakatStocksTraderMode;

  /// No description provided for @zakatStocksInvestorMode.
  ///
  /// In en, this message translates to:
  /// **'Investor'**
  String get zakatStocksInvestorMode;

  /// No description provided for @zakatStocksMarketValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Market Value (Hawl Date)'**
  String get zakatStocksMarketValueLabel;

  /// No description provided for @zakatStocksMarketValueTip.
  ///
  /// In en, this message translates to:
  /// **'Shares bought for short-term trading are treated as trade goods: Zakat is due on their full market value on the Hawl date.'**
  String get zakatStocksMarketValueTip;

  /// No description provided for @zakatStocksInvestorMethodTitle.
  ///
  /// In en, this message translates to:
  /// **'Investor Calculation Method'**
  String get zakatStocksInvestorMethodTitle;

  /// No description provided for @zakatStocksAaoifiOption.
  ///
  /// In en, this message translates to:
  /// **'Exact (AAOIFI Standard)'**
  String get zakatStocksAaoifiOption;

  /// No description provided for @zakatStocksAaoifiSub.
  ///
  /// In en, this message translates to:
  /// **'Shares × Zakatable assets per share (2.5%)'**
  String get zakatStocksAaoifiSub;

  /// No description provided for @zakatStocksPrecautionOption.
  ///
  /// In en, this message translates to:
  /// **'Market Value (Precaution)'**
  String get zakatStocksPrecautionOption;

  /// No description provided for @zakatStocksPrecautionSub.
  ///
  /// In en, this message translates to:
  /// **'2.5% of total market value when financials are unavailable'**
  String get zakatStocksPrecautionSub;

  /// No description provided for @zakatStocksDividendsOption.
  ///
  /// In en, this message translates to:
  /// **'Dividends Only (10%)'**
  String get zakatStocksDividendsOption;

  /// No description provided for @zakatStocksDividendsSub.
  ///
  /// In en, this message translates to:
  /// **'10% of annual dividends for pure industrial/service firms'**
  String get zakatStocksDividendsSub;

  /// No description provided for @zakatStocksSharesCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Number of Shares'**
  String get zakatStocksSharesCountLabel;

  /// No description provided for @zakatStocksSharesCountTip.
  ///
  /// In en, this message translates to:
  /// **'Total shares held for long-term investment.'**
  String get zakatStocksSharesCountTip;

  /// No description provided for @zakatStocksAssetsPerShareLabel.
  ///
  /// In en, this message translates to:
  /// **'Zakatable Assets per Share'**
  String get zakatStocksAssetsPerShareLabel;

  /// No description provided for @zakatStocksAssetsPerShareTip.
  ///
  /// In en, this message translates to:
  /// **'Company\'s (Cash + Inventory + Receivables - Liabilities) divided by total issued shares, usually published in annual reports.'**
  String get zakatStocksAssetsPerShareTip;

  /// No description provided for @zakatStocksDividendsLabel.
  ///
  /// In en, this message translates to:
  /// **'Annual Dividends Received'**
  String get zakatStocksDividendsLabel;

  /// No description provided for @zakatStocksDividendsTip.
  ///
  /// In en, this message translates to:
  /// **'Total cash dividends received during the year.'**
  String get zakatStocksDividendsTip;

  /// No description provided for @zakatRealEstatePersonalTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal Residence / Use'**
  String get zakatRealEstatePersonalTitle;

  /// No description provided for @zakatRealEstatePersonalSub.
  ///
  /// In en, this message translates to:
  /// **'Owned for living or private use'**
  String get zakatRealEstatePersonalSub;

  /// No description provided for @zakatRealEstatePersonalEmpty.
  ///
  /// In en, this message translates to:
  /// **'No Zakat is due on properties owned for personal residence or private use.'**
  String get zakatRealEstatePersonalEmpty;

  /// No description provided for @zakatRealEstateTradeTitle.
  ///
  /// In en, this message translates to:
  /// **'For Trade (Selling / Flipping)'**
  String get zakatRealEstateTradeTitle;

  /// No description provided for @zakatRealEstateTradeSub.
  ///
  /// In en, this message translates to:
  /// **'Bought with intent to resell for profit'**
  String get zakatRealEstateTradeSub;

  /// No description provided for @zakatRealEstateTradeValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Market Value'**
  String get zakatRealEstateTradeValueLabel;

  /// No description provided for @zakatRealEstateTradeValueTip.
  ///
  /// In en, this message translates to:
  /// **'Properties held for sale are treated as trade goods and Zakated at their current market selling price on the Hawl date.'**
  String get zakatRealEstateTradeValueTip;

  /// No description provided for @zakatRealEstateRentTitle.
  ///
  /// In en, this message translates to:
  /// **'For Rent (Investment)'**
  String get zakatRealEstateRentTitle;

  /// No description provided for @zakatRealEstateRentSub.
  ///
  /// In en, this message translates to:
  /// **'No Zakat on property value; Zakat is on rent'**
  String get zakatRealEstateRentSub;

  /// No description provided for @zakatRealEstateRentRulingTitle.
  ///
  /// In en, this message translates to:
  /// **'Rental Income Ruling'**
  String get zakatRealEstateRentRulingTitle;

  /// No description provided for @zakatRealEstateRentMajority.
  ///
  /// In en, this message translates to:
  /// **'Majority: 2.5% on saved net rent after Hawl'**
  String get zakatRealEstateRentMajority;

  /// No description provided for @zakatRealEstateRentImmediateNet.
  ///
  /// In en, this message translates to:
  /// **'10% on net rent immediately upon receipt'**
  String get zakatRealEstateRentImmediateNet;

  /// No description provided for @zakatRealEstateRentImmediateGross.
  ///
  /// In en, this message translates to:
  /// **'5% on gross rent immediately upon receipt'**
  String get zakatRealEstateRentImmediateGross;

  /// No description provided for @zakatRealEstateNetRentLabel.
  ///
  /// In en, this message translates to:
  /// **'Net Rental Income'**
  String get zakatRealEstateNetRentLabel;

  /// No description provided for @zakatRealEstateGrossRentLabel.
  ///
  /// In en, this message translates to:
  /// **'Gross Rental Income'**
  String get zakatRealEstateGrossRentLabel;

  /// No description provided for @zakatRealEstateRentTip.
  ///
  /// In en, this message translates to:
  /// **'No Zakat is due on the value of a rented building itself. Zakat applies only to the rental income according to the selected opinion.'**
  String get zakatRealEstateRentTip;

  /// No description provided for @zakatCropsNoHawlBadge.
  ///
  /// In en, this message translates to:
  /// **'No Hawl required — Zakat is due on harvest day.'**
  String get zakatCropsNoHawlBadge;

  /// No description provided for @zakatCropsWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Harvest Weight (kg)'**
  String get zakatCropsWeightLabel;

  /// No description provided for @zakatCropsWeightTip.
  ///
  /// In en, this message translates to:
  /// **'Applies to storable dry crops and fruits (wheat, rice, dates, raisins, corn). Nisab is 5 Awsuq ≈ 653 kg.'**
  String get zakatCropsWeightTip;

  /// No description provided for @zakatCropsNisabProgress.
  ///
  /// In en, this message translates to:
  /// **'{weight} kg / 653 kg Nisab'**
  String zakatCropsNisabProgress(String weight);

  /// No description provided for @zakatCropsIrrigationTitle.
  ///
  /// In en, this message translates to:
  /// **'Irrigation Method'**
  String get zakatCropsIrrigationTitle;

  /// No description provided for @zakatCropsNaturalTitle.
  ///
  /// In en, this message translates to:
  /// **'Natural / Rain (10%)'**
  String get zakatCropsNaturalTitle;

  /// No description provided for @zakatCropsNaturalSub.
  ///
  /// In en, this message translates to:
  /// **'Rain, rivers, or free-flowing water without cost'**
  String get zakatCropsNaturalSub;

  /// No description provided for @zakatCropsArtificialTitle.
  ///
  /// In en, this message translates to:
  /// **'Artificial / Paid (5%)'**
  String get zakatCropsArtificialTitle;

  /// No description provided for @zakatCropsArtificialSub.
  ///
  /// In en, this message translates to:
  /// **'Pumps, machinery, or purchased irrigation water'**
  String get zakatCropsArtificialSub;

  /// No description provided for @zakatCropsMixedTitle.
  ///
  /// In en, this message translates to:
  /// **'Mixed Irrigation (7.5%)'**
  String get zakatCropsMixedTitle;

  /// No description provided for @zakatCropsMixedSub.
  ///
  /// In en, this message translates to:
  /// **'Half natural and half paid irrigation'**
  String get zakatCropsMixedSub;

  /// No description provided for @zakatCropsPricePerKgLabel.
  ///
  /// In en, this message translates to:
  /// **'Optional: Price per kg'**
  String get zakatCropsPricePerKgLabel;

  /// No description provided for @zakatCropsPricePerKgTip.
  ///
  /// In en, this message translates to:
  /// **'Enter the local market price per kg to also see the cash equivalent of your crop Zakat.'**
  String get zakatCropsPricePerKgTip;

  /// No description provided for @zakatCropsCashEquivalent.
  ///
  /// In en, this message translates to:
  /// **'Cash equivalent: {amount} {currency}'**
  String zakatCropsCashEquivalent(String amount, String currency);

  /// No description provided for @zakatLivestockFreeGrazingTitle.
  ///
  /// In en, this message translates to:
  /// **'Free-grazing (Sa\'imah) most of the year?'**
  String get zakatLivestockFreeGrazingTitle;

  /// No description provided for @zakatLivestockFreeGrazingSub.
  ///
  /// In en, this message translates to:
  /// **'And not used for plowing, transport, or farm labor.'**
  String get zakatLivestockFreeGrazingSub;

  /// No description provided for @zakatLivestockNotGrazingNotice.
  ///
  /// In en, this message translates to:
  /// **'Fed or commercial livestock held for trade/fattening are calculated as Business Trade Goods (2.5% of market value).'**
  String get zakatLivestockNotGrazingNotice;

  /// No description provided for @zakatLivestockSwitchToBusiness.
  ///
  /// In en, this message translates to:
  /// **'Switch to Business'**
  String get zakatLivestockSwitchToBusiness;

  /// No description provided for @zakatLivestockSheep.
  ///
  /// In en, this message translates to:
  /// **'Sheep & Goats'**
  String get zakatLivestockSheep;

  /// No description provided for @zakatLivestockCows.
  ///
  /// In en, this message translates to:
  /// **'Cows & Buffalo'**
  String get zakatLivestockCows;

  /// No description provided for @zakatLivestockCamels.
  ///
  /// In en, this message translates to:
  /// **'Camels'**
  String get zakatLivestockCamels;

  /// No description provided for @zakatLivestockHeadcountLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Headcount'**
  String get zakatLivestockHeadcountLabel;

  /// No description provided for @zakatLivestockReferenceTable.
  ///
  /// In en, this message translates to:
  /// **'Reference Fiqh Table'**
  String get zakatLivestockReferenceTable;

  /// No description provided for @zakatUnitKg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get zakatUnitKg;

  /// No description provided for @zakatLivestockUnitSheep.
  ///
  /// In en, this message translates to:
  /// **'Sheep'**
  String get zakatLivestockUnitSheep;

  /// No description provided for @zakatLivestockUnitTabi.
  ///
  /// In en, this message translates to:
  /// **'Tabi\' (1-yr calf)'**
  String get zakatLivestockUnitTabi;

  /// No description provided for @zakatLivestockUnitMusinnah.
  ///
  /// In en, this message translates to:
  /// **'Musinnah (2-yr cow)'**
  String get zakatLivestockUnitMusinnah;

  /// No description provided for @zakatLivestockUnitBintMakhad.
  ///
  /// In en, this message translates to:
  /// **'Bint Makhad (1-yr)'**
  String get zakatLivestockUnitBintMakhad;

  /// No description provided for @zakatLivestockUnitBintLabun.
  ///
  /// In en, this message translates to:
  /// **'Bint Labun (2-yr)'**
  String get zakatLivestockUnitBintLabun;

  /// No description provided for @zakatLivestockUnitHiqqah.
  ///
  /// In en, this message translates to:
  /// **'Hiqqah (3-yr)'**
  String get zakatLivestockUnitHiqqah;

  /// No description provided for @zakatLivestockUnitJadhaah.
  ///
  /// In en, this message translates to:
  /// **'Jadha\'ah (4-yr)'**
  String get zakatLivestockUnitJadhaah;

  /// No description provided for @zakatNoLivestockDue.
  ///
  /// In en, this message translates to:
  /// **'No Zakat due (below Nisab)'**
  String get zakatNoLivestockDue;

  /// No description provided for @zakatRikazInfoPill.
  ///
  /// In en, this message translates to:
  /// **'No Nisab and no Hawl required. 20% (One-Fifth) is due immediately.'**
  String get zakatRikazInfoPill;

  /// No description provided for @zakatRikazValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated Value of Treasure'**
  String get zakatRikazValueLabel;

  /// No description provided for @zakatRikazValueTip.
  ///
  /// In en, this message translates to:
  /// **'Rikaz refers to pre-Islamic buried treasure found in the ground. One-fifth (20%) is due immediately without waiting a year.'**
  String get zakatRikazValueTip;

  /// No description provided for @zakatFitrFamilyMembersLabel.
  ///
  /// In en, this message translates to:
  /// **'Family Members'**
  String get zakatFitrFamilyMembersLabel;

  /// No description provided for @zakatFitrFamilyMembersTip.
  ///
  /// In en, this message translates to:
  /// **'Include yourself and every dependent whose maintenance is your responsibility.'**
  String get zakatFitrFamilyMembersTip;

  /// No description provided for @zakatFitrUnitCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get zakatFitrUnitCash;

  /// No description provided for @zakatFitrUnitFood.
  ///
  /// In en, this message translates to:
  /// **'Food (kg)'**
  String get zakatFitrUnitFood;

  /// No description provided for @zakatFitrValuePerPersonCashLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash Value per Person'**
  String get zakatFitrValuePerPersonCashLabel;

  /// No description provided for @zakatFitrValuePerPersonFoodLabel.
  ///
  /// In en, this message translates to:
  /// **'Food Weight per Person (kg)'**
  String get zakatFitrValuePerPersonFoodLabel;

  /// No description provided for @zakatFitrValueTip.
  ///
  /// In en, this message translates to:
  /// **'A Sa\' (~2.5 to 3 kg) of staple food per person. Paying its cash equivalent is permitted by the Hanafi school and Dar al-Ifta.'**
  String get zakatFitrValueTip;

  /// No description provided for @zakatBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Zakat Breakdown'**
  String get zakatBreakdownTitle;

  /// No description provided for @zakatBreakdownSettingsHeader.
  ///
  /// In en, this message translates to:
  /// **'Active Fiqh Settings'**
  String get zakatBreakdownSettingsHeader;

  /// No description provided for @zakatBreakdownSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save to History'**
  String get zakatBreakdownSaveButton;

  /// No description provided for @zakatBreakdownShareButton.
  ///
  /// In en, this message translates to:
  /// **'Share Summary'**
  String get zakatBreakdownShareButton;

  /// No description provided for @zakatBreakdownSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved to Zakat history'**
  String get zakatBreakdownSavedSuccess;

  /// No description provided for @zakatLineCash.
  ///
  /// In en, this message translates to:
  /// **'Cash, Bank & E-Wallets'**
  String get zakatLineCash;

  /// No description provided for @zakatLineCdsPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Bank Certificates (Principal + Profit)'**
  String get zakatLineCdsPrincipal;

  /// No description provided for @zakatLineCdsProfit.
  ///
  /// In en, this message translates to:
  /// **'Bank Certificates Profit (10%)'**
  String get zakatLineCdsProfit;

  /// No description provided for @zakatLineGold.
  ///
  /// In en, this message translates to:
  /// **'Zakatable Gold (pure 24K)'**
  String get zakatLineGold;

  /// No description provided for @zakatLineSilver.
  ///
  /// In en, this message translates to:
  /// **'Zakatable Silver (pure 999)'**
  String get zakatLineSilver;

  /// No description provided for @zakatLineBusinessAssets.
  ///
  /// In en, this message translates to:
  /// **'Business Zakatable Assets'**
  String get zakatLineBusinessAssets;

  /// No description provided for @zakatLineReceivables.
  ///
  /// In en, this message translates to:
  /// **'Collectible Receivables'**
  String get zakatLineReceivables;

  /// No description provided for @zakatLinePayables.
  ///
  /// In en, this message translates to:
  /// **'Deductible Debts & Liabilities'**
  String get zakatLinePayables;

  /// No description provided for @zakatLineZakatablePool.
  ///
  /// In en, this message translates to:
  /// **'Net Zakatable Pool'**
  String get zakatLineZakatablePool;

  /// No description provided for @zakatLineRateApplied.
  ///
  /// In en, this message translates to:
  /// **'Rate Applied'**
  String get zakatLineRateApplied;

  /// No description provided for @zakatLineStocksMarket.
  ///
  /// In en, this message translates to:
  /// **'Shares Market Value'**
  String get zakatLineStocksMarket;

  /// No description provided for @zakatLineStocksAaoifi.
  ///
  /// In en, this message translates to:
  /// **'Shares × Zakatable Assets/Share'**
  String get zakatLineStocksAaoifi;

  /// No description provided for @zakatLineStocksDividends.
  ///
  /// In en, this message translates to:
  /// **'Annual Dividends (10%)'**
  String get zakatLineStocksDividends;

  /// No description provided for @zakatLineRealEstateTrade.
  ///
  /// In en, this message translates to:
  /// **'Property Market Value (Trade)'**
  String get zakatLineRealEstateTrade;

  /// No description provided for @zakatLineRealEstateRent.
  ///
  /// In en, this message translates to:
  /// **'Rental Income'**
  String get zakatLineRealEstateRent;

  /// No description provided for @zakatLineHarvestWeight.
  ///
  /// In en, this message translates to:
  /// **'Harvest Weight (kg)'**
  String get zakatLineHarvestWeight;

  /// No description provided for @zakatLineRikazValue.
  ///
  /// In en, this message translates to:
  /// **'Treasure Value'**
  String get zakatLineRikazValue;

  /// No description provided for @zakatLineFitrMembers.
  ///
  /// In en, this message translates to:
  /// **'Family Members × Rate'**
  String get zakatLineFitrMembers;

  /// No description provided for @zakatHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Zakat Records'**
  String get zakatHistoryTitle;

  /// No description provided for @zakatHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved calculations yet'**
  String get zakatHistoryEmpty;

  /// No description provided for @zakatHistoryEmptySub.
  ///
  /// In en, this message translates to:
  /// **'Tap \'View Breakdown\' and \'Save to History\' to keep a record.'**
  String get zakatHistoryEmptySub;

  /// No description provided for @zakatHistoryDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete record'**
  String get zakatHistoryDeleteTooltip;

  /// No description provided for @zakatHistoryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Record deleted'**
  String get zakatHistoryDeleted;

  /// No description provided for @zakatShareHeader.
  ///
  /// In en, this message translates to:
  /// **'Hojaty — Zakat Calculation Summary'**
  String get zakatShareHeader;

  /// No description provided for @zakatShareCategory.
  ///
  /// In en, this message translates to:
  /// **'Category: {category}'**
  String zakatShareCategory(String category);

  /// No description provided for @zakatShareBase.
  ///
  /// In en, this message translates to:
  /// **'Zakatable Pool: {base}'**
  String zakatShareBase(String base);

  /// No description provided for @zakatShareTotal.
  ///
  /// In en, this message translates to:
  /// **'Zakat Due: {total}'**
  String zakatShareTotal(String total);

  /// No description provided for @zakatSheepTableRow1.
  ///
  /// In en, this message translates to:
  /// **'< 40: No Zakat'**
  String get zakatSheepTableRow1;

  /// No description provided for @zakatSheepTableRow2.
  ///
  /// In en, this message translates to:
  /// **'40 – 120: 1 Sheep'**
  String get zakatSheepTableRow2;

  /// No description provided for @zakatSheepTableRow3.
  ///
  /// In en, this message translates to:
  /// **'121 – 200: 2 Sheep'**
  String get zakatSheepTableRow3;

  /// No description provided for @zakatSheepTableRow4.
  ///
  /// In en, this message translates to:
  /// **'201 – 399: 3 Sheep'**
  String get zakatSheepTableRow4;

  /// No description provided for @zakatSheepTableRow5.
  ///
  /// In en, this message translates to:
  /// **'400+: 1 Sheep per 100'**
  String get zakatSheepTableRow5;

  /// No description provided for @zakatCowsTableRow1.
  ///
  /// In en, this message translates to:
  /// **'< 30: No Zakat'**
  String get zakatCowsTableRow1;

  /// No description provided for @zakatCowsTableRow2.
  ///
  /// In en, this message translates to:
  /// **'30 – 39: 1 Tabi\''**
  String get zakatCowsTableRow2;

  /// No description provided for @zakatCowsTableRow3.
  ///
  /// In en, this message translates to:
  /// **'40 – 59: 1 Musinnah'**
  String get zakatCowsTableRow3;

  /// No description provided for @zakatCowsTableRow4.
  ///
  /// In en, this message translates to:
  /// **'60 – 69: 2 Tabi\''**
  String get zakatCowsTableRow4;

  /// No description provided for @zakatCowsTableRow5.
  ///
  /// In en, this message translates to:
  /// **'70+: 1 Tabi\' per 30 & 1 Musinnah per 40'**
  String get zakatCowsTableRow5;

  /// No description provided for @zakatCamelsTableRow1.
  ///
  /// In en, this message translates to:
  /// **'< 5: No Zakat'**
  String get zakatCamelsTableRow1;

  /// No description provided for @zakatCamelsTableRow2.
  ///
  /// In en, this message translates to:
  /// **'5 – 24: 1 Sheep per 5 camels'**
  String get zakatCamelsTableRow2;

  /// No description provided for @zakatCamelsTableRow3.
  ///
  /// In en, this message translates to:
  /// **'25 – 35: 1 Bint Makhad'**
  String get zakatCamelsTableRow3;

  /// No description provided for @zakatCamelsTableRow4.
  ///
  /// In en, this message translates to:
  /// **'36 – 45: 1 Bint Labun'**
  String get zakatCamelsTableRow4;

  /// No description provided for @zakatCamelsTableRow5.
  ///
  /// In en, this message translates to:
  /// **'46 – 60: 1 Hiqqah'**
  String get zakatCamelsTableRow5;

  /// No description provided for @zakatCamelsTableRow6.
  ///
  /// In en, this message translates to:
  /// **'61 – 75: 1 Jadha\'ah'**
  String get zakatCamelsTableRow6;

  /// No description provided for @zakatCamelsTableRow7.
  ///
  /// In en, this message translates to:
  /// **'76 – 90: 2 Bint Labun'**
  String get zakatCamelsTableRow7;

  /// No description provided for @zakatCamelsTableRow8.
  ///
  /// In en, this message translates to:
  /// **'91 – 120: 2 Hiqqah'**
  String get zakatCamelsTableRow8;

  /// No description provided for @zakatCamelsTableRow9.
  ///
  /// In en, this message translates to:
  /// **'121+: 1 Bint Labun per 40 & 1 Hiqqah per 50'**
  String get zakatCamelsTableRow9;

  /// No description provided for @zakatCurrencyPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Currency'**
  String get zakatCurrencyPickerTitle;

  /// No description provided for @zakatCurrencySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by code or name...'**
  String get zakatCurrencySearchHint;

  /// No description provided for @zakatCurrencyNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching currencies'**
  String get zakatCurrencyNoResults;

  /// No description provided for @zakatCurrencyClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get zakatCurrencyClearSearch;

  /// No description provided for @zakatSettingsCurrencySelectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose currency'**
  String get zakatSettingsCurrencySelectTooltip;

  /// No description provided for @zakatGoldLiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Live 24K Gold Price / gram'**
  String get zakatGoldLiveTitle;

  /// No description provided for @zakatGoldLiveLoading.
  ///
  /// In en, this message translates to:
  /// **'Fetching live 24K gold price...'**
  String get zakatGoldLiveLoading;

  /// No description provided for @zakatGoldSourceDaleelak.
  ///
  /// In en, this message translates to:
  /// **'Daleelak'**
  String get zakatGoldSourceDaleelak;

  /// No description provided for @zakatGoldSourceFrankfurter.
  ///
  /// In en, this message translates to:
  /// **'Frankfurter'**
  String get zakatGoldSourceFrankfurter;

  /// No description provided for @zakatGoldUpdatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Source: {source} · {date}'**
  String zakatGoldUpdatedLabel(String source, String date);

  /// No description provided for @zakatGoldSourceOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String zakatGoldSourceOnlyLabel(String source);

  /// No description provided for @zakatGoldRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh gold price'**
  String get zakatGoldRefreshTooltip;

  /// No description provided for @zakatGoldEditManually.
  ///
  /// In en, this message translates to:
  /// **'Edit manually'**
  String get zakatGoldEditManually;

  /// No description provided for @zakatGoldUseLivePrice.
  ///
  /// In en, this message translates to:
  /// **'Use live price'**
  String get zakatGoldUseLivePrice;

  /// No description provided for @zakatGoldFetchFailedFallback.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t fetch live gold price — enter it manually below.'**
  String get zakatGoldFetchFailedFallback;

  /// No description provided for @zakatGoldRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get zakatGoldRetry;

  /// No description provided for @zakatGoldStaleWarning.
  ///
  /// In en, this message translates to:
  /// **'Showing cached/stale price'**
  String get zakatGoldStaleWarning;

  /// No description provided for @zakatGoldConflictWarning.
  ///
  /// In en, this message translates to:
  /// **'Sources disagree — verify price'**
  String get zakatGoldConflictWarning;

  /// No description provided for @zakatDaleelakAttribution.
  ///
  /// In en, this message translates to:
  /// **'Prices by Daleelak · Indicative rates, not financial advice'**
  String get zakatDaleelakAttribution;

  /// No description provided for @zakatSilverManualHelper.
  ///
  /// In en, this message translates to:
  /// **'Entered manually (no live silver price API).'**
  String get zakatSilverManualHelper;

  /// No description provided for @zakatConvertAmountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Convert entered amounts to {currency}'**
  String zakatConvertAmountsTitle(String currency);

  /// No description provided for @zakatConvertAmountsRate.
  ///
  /// In en, this message translates to:
  /// **'Rate: 1 {from} = {rate} {to}'**
  String zakatConvertAmountsRate(String from, String rate, String to);

  /// No description provided for @zakatConvertAmountsLoading.
  ///
  /// In en, this message translates to:
  /// **'Fetching exchange rate...'**
  String get zakatConvertAmountsLoading;

  /// No description provided for @zakatConvertAmountsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t fetch exchange rate — amounts will stay as entered.'**
  String get zakatConvertAmountsFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
