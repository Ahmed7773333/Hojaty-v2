// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get hello => 'Hello';

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get chooseLanguageSubtitle =>
      'You can change the language later in settings';

  @override
  String get arabicLanguage => 'العربية';

  @override
  String get arabicSubtitle => 'Arabic';

  @override
  String get englishLanguage => 'English';

  @override
  String get englishSubtitle => 'English';

  @override
  String get continueButton => 'Continue';

  @override
  String get skip => 'Skip';

  @override
  String get skipAll => 'Skip all';

  @override
  String get next => 'Next';

  @override
  String get deleteDownloadConfirm =>
      'Are you sure you want to delete this book ?';

  @override
  String get getStarted => 'Start now';

  @override
  String get quranFehres => 'Quran Fehres';

  @override
  String get onboardingSlide1Subtitle => 'Accurate times for every prayer';

  @override
  String get onboardingSlide1Title => 'Your prayer on time';

  @override
  String get onboardingSlide1Desc =>
      'We provide accurate prayer times based on your location, with notifications reminding you of every prayer on time.';

  @override
  String get onboardingSlide2Subtitle => 'Read and glorify at any time';

  @override
  String get onboardingSlide2Title => 'Quran and Athkar always with you';

  @override
  String get onboardingSlide2Desc =>
      'Browse the Holy Quran with a peaceful reading experience, and perform morning and evening Athkar with an interactive counter.';

  @override
  String get onboardingSlide3Subtitle => 'Smart believer feature';

  @override
  String get onboardingSlide3Title => 'Hojaty';

  @override
  String get onboardingSlide3Desc =>
      'When someone calls you during prayer, \"I am praying\" is sent to them automatically — because prayer time is sacred.';

  @override
  String get onboardingSlide4Subtitle => 'Hijri calendar and occasions';

  @override
  String get onboardingSlide4Title => 'Stay close to your religious occasions';

  @override
  String get onboardingSlide4Desc =>
      'Follow Islamic occasions, fasting days and Ramadan Imsakiya, with notifications reminding you before each occasion.';

  @override
  String get homeLocation => 'Cairo, Egypt';

  @override
  String get homeGregorianDate => 'Saturday, 16 August 2026';

  @override
  String get homeHijriDate => '18 Muharram 1447 AH';

  @override
  String get nextPrayerTitle => 'Next Prayer';

  @override
  String get nextPrayerRemaining => 'Time Remaining';

  @override
  String upcomingOccasionBanner(Object days, Object title) {
    return 'Upcoming Occasion: $title — $days days left';
  }

  @override
  String get prayerTimesSectionTitle => 'Prayer Times';

  @override
  String get details => 'Details';

  @override
  String get currentPrayerBadge => 'Current Prayer';

  @override
  String get nextPrayerBadge => 'Next Prayer';

  @override
  String get fajr => 'Fajr';

  @override
  String get sunrise => 'Sunrise';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get asr => 'Asr';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isha';

  @override
  String get quickAccess => 'Quick Access';

  @override
  String get quranKareem => 'Holy Quran';

  @override
  String get continueReading => 'Continue Reading';

  @override
  String get quranStatsSubtitle => '114 Surahs - 30 Juz - 60 Hizb';

  @override
  String get searchSurahHint => 'Search for a surah...';

  @override
  String get surahsListTitle => 'Surahs List';

  @override
  String get surahBaqarah => 'Surah Al-Baqarah';

  @override
  String ayahNumber(Object number) {
    return 'Ayah $number';
  }

  @override
  String ayahCountText(Object count) {
    return '$count Ayahs';
  }

  @override
  String get meccanType => 'Meccan';

  @override
  String get medinanType => 'Medinan';

  @override
  String get athkar => 'Athkar';

  @override
  String get morningAthkar => 'Morning Athkar';

  @override
  String get eveningAthkar => 'Evening Athkar';

  @override
  String get sleepAthkar => 'Sleep Athkar';

  @override
  String get afterPrayerAthkar => 'After Prayer Athkar';

  @override
  String get miscAthkar => 'Various Athkar';

  @override
  String get electronicSebha => 'Electronic Sebha';

  @override
  String get sebhaSubtitle => 'Electronic counter for your tasbeeh';

  @override
  String get reset => 'Reset';

  @override
  String get salatAlIstikhara => 'Salat Al-Istikhara';

  @override
  String get athkarSubtitle => 'Daily Athkar for Muslims';

  @override
  String countThikr(Object count) {
    return '$count Athkar';
  }

  @override
  String get requiredLabel => 'Required';

  @override
  String timesUnit(Object count) {
    return '$count Time';
  }

  @override
  String get tapLabel => 'Tap';

  @override
  String get istikharaStepsTitle => 'Prayer Steps';

  @override
  String get istikharaDuaTitle => 'Supplication After Prayer:';

  @override
  String get occasions => 'Occasions';

  @override
  String get occasionsTitle => 'Islamic Occasions';

  @override
  String get occasionsSubtitle => 'Hijri Calendar & Religious Occasions';

  @override
  String get tabOccasions => 'Occasions';

  @override
  String get tabCalendar => 'Calendar';

  @override
  String get tabRamadan => 'Ramadan';

  @override
  String get upcomingOccasion => 'Upcoming Occasion';

  @override
  String get upcomingOccasionsList => 'Upcoming Occasions';

  @override
  String get prophetBirthday => 'Prophet\'s Birthday';

  @override
  String get eidAlAdha => 'Eid Al-Adha';

  @override
  String get hijriNewYear => 'Hijri New Year';

  @override
  String get ashura => 'Ashura';

  @override
  String daysRemainingUnit(Object count) {
    return '$count days';
  }

  @override
  String daysRemainingText(Object count) {
    return '$count days left';
  }

  @override
  String get hijriCalendarTitle => 'Hijri Calendar';

  @override
  String get gregorianCalendarTitle => 'Gregorian Calendar';

  @override
  String get today => 'Today';

  @override
  String get returnToToday => 'Back to Today';

  @override
  String get ramadanKareem => 'Ramadan Kareem';

  @override
  String get ramadanDay1Title => 'Day 1 of Ramadan';

  @override
  String get ramadanDay1Date => '1 Ramadan 1448 AH';

  @override
  String get remainingOnRamadan => 'Remaining until Ramadan';

  @override
  String get ramadanImsakiya => 'Ramadan Imsakiya';

  @override
  String get dayColumn => 'Day';

  @override
  String hijriYearLabel(Object year) {
    return '$year AH';
  }

  @override
  String get occasionDetailsTitle => 'Occasion Details';

  @override
  String get hijriDateLabel => 'Hijri Date';

  @override
  String get gregorianDateLabel => 'Gregorian Date';

  @override
  String get aboutOccasionLabel => 'About Occasion';

  @override
  String get aboutProphetBirthdayDesc =>
      'Prophet\'s Birthday commemorates the birth of the Islamic prophet Muhammad, peace be upon him.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle => 'Customize your experience';

  @override
  String get locationAndGovSection => 'Location & Governorate';

  @override
  String get currentLocationLabel => 'Current Location';

  @override
  String get governorateLabel => 'Governorate';

  @override
  String get cairoLocation => 'Cairo, Egypt';

  @override
  String get cairoGov => 'Cairo';

  @override
  String get prayerTimesAndAdhanSection => 'Prayer Times & Adhan';

  @override
  String get prayerTimesCalcSettings => 'Prayer Times Calculation Settings';

  @override
  String get egyptSurveyAuthority => 'Egyptian General Authority of Survey';

  @override
  String get notificationTypeLabel => 'Notification Type';

  @override
  String get prayerAlertsLabel => 'Prayer Alerts';

  @override
  String get notificationsSection => 'Notifications';

  @override
  String get generalNotificationsLabel => 'General Notifications';

  @override
  String get occasionsNotificationsLabel => 'Occasions Notifications';

  @override
  String get athkarNotificationsLabel => 'Athkar Notifications';

  @override
  String get fontSection => 'Font';

  @override
  String get fontSizeLabel => 'Font Size';

  @override
  String get fontTypeLabel => 'Font Type';

  @override
  String get naskhFont => 'Naskh';

  @override
  String get languageAndThemeSection => 'Language & Appearance';

  @override
  String get themeSettingsTitle => 'Appearance';

  @override
  String get themeSettingsSubtitle => 'Choose your preferred application theme';

  @override
  String get lightThemeTitle => 'Light Mode';

  @override
  String get lightThemeSubtitle => 'Default bright and clear interface';

  @override
  String get darkThemeTitle => 'Dark Mode';

  @override
  String get darkThemeSubtitle =>
      'Calm Islamic dark theme with green and gold tones';

  @override
  String get amoledThemeTitle => 'AMOLED Mode';

  @override
  String get amoledThemeSubtitle =>
      'Pure black theme optimized for battery saving on OLED screens';

  @override
  String get darkModeLabel => 'Dark Mode';

  @override
  String get languageLabel => 'Language';

  @override
  String get aboutAppSection => 'About App';

  @override
  String get privacyPolicyLabel => 'Privacy Policy';

  @override
  String get termsAndConditionsLabel => 'Terms and Conditions';

  @override
  String get languageSettingsTitle => 'Language';

  @override
  String get languageSettingsSubtitle =>
      'Choose application interface language';

  @override
  String get prayerCalcSettingsTitle => 'Prayer & Adhan Settings';

  @override
  String get prayerCalcSettingsSubtitle => 'Select prayer calculation method';

  @override
  String get calcMethodSectionTitle => 'Prayer Times Calculation Method';

  @override
  String get adhanSoundSectionTitle => 'Adhan Sound';

  @override
  String get mwlTitle => 'Muslim World League';

  @override
  String get mwlDesc => 'Most common in Egypt and Arab countries';

  @override
  String get isnaTitle => 'Islamic Society of North America';

  @override
  String get isnaDesc => 'ISNA';

  @override
  String get egyptSurveyTitle => 'Egyptian General Authority of Survey';

  @override
  String get egyptSurveyDesc => 'Recommended in Egypt';

  @override
  String get ummAlQuraTitle => 'Umm Al-Qura, Makkah';

  @override
  String get ummAlQuraDesc => 'Saudi Arabia';

  @override
  String get karachiTitle => 'University of Islamic Sciences, Karachi';

  @override
  String get karachiDesc => 'Pakistan, Afghanistan & India';

  @override
  String get adhanMakkah => 'Adhan Makkah Al-Mukarramah';

  @override
  String get adhanMadinah => 'Adhan Al-Madinah Al-Munawwarah';

  @override
  String get adhanAlafasy => 'Traditional';

  @override
  String get locationSettingsTitle => 'Location & Governorate';

  @override
  String get locationSettingsSubtitle =>
      'Set your location for accurate prayer times';

  @override
  String get fontSettingsTitle => 'Font Settings';

  @override
  String get fontSettingsSubtitle =>
      'Customize font size and style for comfortable reading';

  @override
  String get fontPreviewText =>
      'In the name of Allah, the Entirely Merciful, the Especially Merciful';

  @override
  String get fontTypeSettingsTitle => 'Font Type';

  @override
  String get fontTypeSettingsSubtitle =>
      'Choose font style for Quran and Athkar';

  @override
  String get fontTypeSectionTitle => 'Available Font Types';

  @override
  String get uthmaniFont => 'Uthmani';

  @override
  String get amiriFont => 'Amiri';

  @override
  String get naskhFontDesc => 'Clear and easy to read';

  @override
  String get uthmaniFontDesc => 'Standard Quranic script';

  @override
  String get amiriFontDesc => 'Classical Arabic typography';

  @override
  String get selectedFontLabel => 'Selected Font';

  @override
  String get privacyPolicyContent =>
      'We are committed to protecting your privacy and personal data. The Hojaty app stores all your personal information, settings, and AI Assistant chat history inside the local database on your device only, and does not collect, sell, or share your private data with any third parties.';

  @override
  String get termsAndConditionsContent =>
      'By using the Hojaty application, you agree to comply with all terms and guidelines detailed herein. The app is provided for religious purposes including prayer reminders, Quran reading, and daily Athkar.\n\nAI Assistant Disclaimer: The AI Assistant in this app is not a Mufti and does not issue Fatwas (religious rulings). Its role is solely to help you find evidence and references from authentic Islamic sources such as the Holy Quran, Sahih al-Bukhari, Sahih Muslim, and other trusted books of Sunnah.';

  @override
  String get hijriCalendar => 'Hijri Calendar';

  @override
  String get prayerSchedule => 'Full Schedule';

  @override
  String get exclusiveFeature => 'Exclusive Feature';

  @override
  String get anaOsalyTitle => 'Hojaty';

  @override
  String get anaOsalyPromoDesc =>
      'During prayer time, an automated \"I am praying\" message is sent to callers';

  @override
  String get enableFeature => 'Enable Feature';

  @override
  String get navHome => 'Home';

  @override
  String get navQuran => 'Quran';

  @override
  String get navAthkar => 'Athkar';

  @override
  String get navOccasions => 'Occasions';

  @override
  String get navMore => 'More';

  @override
  String get fullPrayerTimesTitle => 'Prayer Times';

  @override
  String get prayerTimesAddress =>
      '2 Hesham Labib, Makram Ebeid, Nasr City, Cairo, Egypt';

  @override
  String get changeLocation => 'Change Location';

  @override
  String get tabTimes => 'Times';

  @override
  String get tabAdhanSettings => 'Adhan Settings';

  @override
  String get tabAnaOsaly => 'Hojaty';

  @override
  String get enableAllPrayersNotifications =>
      'Enable All Prayers Notifications';

  @override
  String get allPrayersNotificationsDesc =>
      'Receive notifications before each prayer';

  @override
  String get prayerNotificationTypeSection => 'Prayer Notification Type';

  @override
  String get fullAdhanTitle => 'Full Adhan';

  @override
  String get fullAdhanDesc => 'Plays full Adhan at prayer time';

  @override
  String get shortAlertTitle => 'Short Alert';

  @override
  String get shortAlertDesc => '\"Allahu Akbar, Allahu Akbar\" then stops';

  @override
  String get preAdhanReminderTitle => 'Pre-Adhan Reminder';

  @override
  String get preAdhanReminderSubtitle =>
      'Gentle alert to prepare before prayer time';

  @override
  String get preAdhanTimingTitle => 'Alert timing before prayer';

  @override
  String get preAdhanCustomMinutesLabel =>
      'Or custom minutes (counter or input):';

  @override
  String get preAdhanMinutesUnit => 'minutes';

  @override
  String get preAdhanMinutesHint => 'Enter minutes';

  @override
  String preAdhanMinutesChoice(int minutes) {
    return '$minutes minutes';
  }

  @override
  String preAdhanNotificationTitle(String prayerName) {
    return '$prayerName prayer is approaching';
  }

  @override
  String preAdhanNotificationBody(int minutes, String prayerName) {
    return 'Remaining $minutes minutes until $prayerName prayer. Prepare for prayer.';
  }

  @override
  String get preAdhanTestButton => 'Test Pre-Adhan Alert';

  @override
  String get preAdhanTestSent => 'Test pre-adhan alert sent';

  @override
  String get adhanTestButtonTitle => 'Test Adhan Notification';

  @override
  String get adhanTestButtonSubtitle =>
      'Send instant notification to test alert sound';

  @override
  String get adhanTestNotificationSent => 'Test notification sent';

  @override
  String get preAdhanSoundName => 'Sound: Prayer approaching';

  @override
  String get prayerAlertSettingsTitle => 'Prayer Alert Options';

  @override
  String preAdhanBadgeText(int minutes) {
    return '${minutes}m before';
  }

  @override
  String get alertAtPrayerTime => 'Alert at prayer time';

  @override
  String get alertAtPrayerTimeDesc =>
      'Play adhan or alert when prayer time begins';

  @override
  String get notificationPreviewLabel => 'Notification preview';

  @override
  String get anaOsalyHeroSubtitle =>
      'When enabled, callers are automatically informed that you are praying.';

  @override
  String get anaOsalyMessageLang => 'Message Language';

  @override
  String get anaOsalyToggleTitle => 'Enable Hojaty Feature';

  @override
  String get anaOsalyToggleSubtitle =>
      'Activates automatically during prayer times';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String minAgo(Object count) {
    return '$count mins ago';
  }

  @override
  String get hourAgo => '1 hour ago';

  @override
  String hoursAgo(Object count) {
    return '$count hours ago';
  }

  @override
  String get anaOsalyMessageAr => 'حچتي';

  @override
  String get anaOsalyMessageEn => 'I am praying';

  @override
  String get exitAppTitle => 'Exit App';

  @override
  String get exitAppMessage => 'Are you sure you want to exit the app?';

  @override
  String get exitAppConfirm => 'Exit';

  @override
  String get exitAppCancel => 'Cancel';

  @override
  String get surahs => 'Surahs';

  @override
  String get quranSearch => 'Search';

  @override
  String get quranSearchHint => 'Search Quran verses...';

  @override
  String get quranNoResults => 'No results found';

  @override
  String quranSearchMentionCount(int mentions, int verses) {
    String _temp0 = intl.Intl.pluralLogic(
      mentions,
      locale: localeName,
      other: 'Mentioned $mentions times',
      one: 'Mentioned 1 time',
    );
    String _temp1 = intl.Intl.pluralLogic(
      verses,
      locale: localeName,
      other: '$verses verses',
      one: '1 verse',
    );
    return '$_temp0 in $_temp1';
  }

  @override
  String get quranTafseer => 'Tafseer';

  @override
  String get quranJuzs => 'Juzs & Hizbs';

  @override
  String get quranPageLabel => 'Page';

  @override
  String get safha => 'Page';

  @override
  String get qiraat => 'Readings';

  @override
  String get surahs_list => 'Surahs Index';

  @override
  String get firstQuarter => '1st Quarter';

  @override
  String get secondQuarter => '2nd Quarter';

  @override
  String get thirdQuarter => '3rd Quarter';

  @override
  String get fourthQuarter => '4th Quarter';

  @override
  String get itsNumber => 'Number';

  @override
  String get ayat => 'Verses';

  @override
  String get select_qirat => 'Select Reading';

  @override
  String get qirat_hafs => 'Hafs';

  @override
  String get qirat_douri => 'Al-Douri';

  @override
  String get qirat_qalon => 'Qalun';

  @override
  String get qirat_shubah => 'Shu\'bah';

  @override
  String get qirat_warsh => 'Warsh';

  @override
  String get downloadQuranError => 'Download error occurred';

  @override
  String get downloadQuranSuccess => 'Downloaded successfully';

  @override
  String get downloadingQuran => 'Downloading...';

  @override
  String get download_selected => 'Download Selected';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String juzNumber(Object number) {
    return 'Juz $number';
  }

  @override
  String hizbNumber(Object number) {
    return 'Hizb $number';
  }

  @override
  String get allSurahs => 'All Surahs';

  @override
  String get twoPageMode => 'Two Page Mode';

  @override
  String get singlePageMode => 'Single Page Mode';

  @override
  String get quranReaderTitle => 'The Holy Quran';

  @override
  String get anaOsalyCallBlockingActive =>
      'Call cancellation during prayer is active';

  @override
  String get anaOsalyPermissionRequiredTitle =>
      'Call Screening Permission Required';

  @override
  String get anaOsalyPermissionRequiredDesc =>
      'Please grant call screening permission so the app can automatically cancel incoming calls during prayer times';

  @override
  String get grantPermission => 'Grant Permission';

  @override
  String get permissionGranted => 'Permission Granted';

  @override
  String get downloadQuranPages => 'Download Quran Pages';

  @override
  String get downloadQuranPagesDesc =>
      'Quran pages need to be downloaded for offline reading (Size: ~140 MB)';

  @override
  String get downloadQiratConfirmTitle => 'Download Quran Recitation';

  @override
  String downloadQiratConfirmDesc(Object qiratName, Object size) {
    return 'Do you want to download $qiratName ($size MB) for offline reading?';
  }

  @override
  String get deleteQiratConfirmTitle => 'Delete Recitation';

  @override
  String deleteQiratConfirmDesc(Object qiratName) {
    return 'Are you sure you want to delete $qiratName to free up device storage? You can download it again at any time.';
  }

  @override
  String get deleteBookConfirmTitle => 'Delete Book';

  @override
  String deleteBookConfirmDesc(Object bookTitle) {
    return 'Are you sure you want to delete $bookTitle to free up device storage? You can download it again at any time.';
  }

  @override
  String get startDownload => 'Start Download Now';

  @override
  String get retryDownload => 'Retry Download';

  @override
  String downloadProgress(Object downloaded, Object percent, Object total) {
    return '$downloaded MB of $total MB ($percent%)';
  }

  @override
  String get qiratComingSoon => 'Coming Soon';

  @override
  String get radio => 'Quran Radio';

  @override
  String get radioSubtitle => 'Listen to the Holy Quran';

  @override
  String get makkahLive => 'Makkah Live';

  @override
  String get madinahLive => 'Madinah Live';

  @override
  String get playlists => 'Playlists';

  @override
  String get recitersList => 'Reciters List';

  @override
  String get searchReciter => 'Search for a reciter...';

  @override
  String get searchSurah => 'Search for a surah...';

  @override
  String get listenToSurah => 'Listen to Surah';

  @override
  String get addToPlaylist => 'Add to Playlist';

  @override
  String get newPlaylistTitle => 'New Playlist';

  @override
  String get playlistNameHint => 'Playlist Name';

  @override
  String get deletePlaylistTitle => 'Delete Playlist';

  @override
  String get noSurahsInPlaylist => 'No surahs in this playlist';

  @override
  String get noRecitersFound => 'No reciters found';

  @override
  String get noSurahsFound => 'No surahs found';

  @override
  String get nowPlaying => 'Now Playing';

  @override
  String get playbackSpeed => 'Playback Speed';

  @override
  String get speedNormal => 'Normal (1.0x)';

  @override
  String get create => 'Create';

  @override
  String get favorites => 'Favorites';

  @override
  String get download => 'Download';

  @override
  String get downloading => 'Downloading...';

  @override
  String get offlineAvailable => 'Available Offline';

  @override
  String get downloadSuccess => 'Surah downloaded successfully';

  @override
  String get downloadFailed => 'Failed to download surah';

  @override
  String get deleteDownload => 'Delete Download';

  @override
  String get offlinePlayback => 'Playing Offline';

  @override
  String get downloadedAudios => 'Downloaded Audios';

  @override
  String get noDownloadsYet => 'No downloaded audios yet';

  @override
  String get hadithBooksTitle => 'Hadith & Islamic Books';

  @override
  String get hadithBooksSubtitle =>
      'Sahih al-Bukhari, Muslim, Forties & Sunnah';

  @override
  String get searchBooksHint => 'Search for a book or author...';

  @override
  String get allCategory => 'All';

  @override
  String get nineBooksCategory => 'Nine Hadith Books';

  @override
  String get ibnBazCategory => 'Books of Ibn Baz (Rahimahullah)';

  @override
  String get fortiesCategory => 'The Forties';

  @override
  String get otherBooksCategory => 'Other Books';

  @override
  String get viewPdf => 'View PDF';

  @override
  String get readBookText => 'Interactive Reader (Text)';

  @override
  String get openBookOptionsTitle => 'Select Reading Mode';

  @override
  String get pdfNotFound => 'PDF file not available';

  @override
  String get pdfOpenError => 'Could not open PDF file';

  @override
  String get hasPdfBadge => 'PDF Edition';

  @override
  String get noBooksFound => 'No matching books found';

  @override
  String get searchChaptersHint => 'Search in chapters...';

  @override
  String get noChaptersFound => 'No chapters found';

  @override
  String get searchHadithsHint => 'Search in hadiths...';

  @override
  String get noHadithsFound => 'No hadiths found';

  @override
  String get hadithWord => 'Hadiths';

  @override
  String get hadithCopied => 'Hadith copied to clipboard';

  @override
  String get copy => 'Copy';

  @override
  String get delete => 'Delete';

  @override
  String get readFullBook => 'Read Full Book (Book Mode)';

  @override
  String get bookReaderMode => 'Book Reader Mode';

  @override
  String get readChapterInReader => 'Read Chapter as Book';

  @override
  String get pageWord => 'Page';

  @override
  String get jumpToPage => 'Jump to Page';

  @override
  String get tableOfContents => 'Table of Contents';

  @override
  String get readerSettings => 'Reader Settings';

  @override
  String get themeVintage => 'Vintage';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get fontSize => 'Font Size';

  @override
  String get sharePdf => 'Export & Share PDF';

  @override
  String get exportingPdf => 'Generating PDF...';

  @override
  String get shareCurrentPage => 'Share Current Page Text';

  @override
  String get shareCurrentChapterPdf => 'Share Current Chapter as PDF';

  @override
  String get shareBookPdf => 'Share Book as PDF';

  @override
  String get pdfExportSuccess => 'PDF created successfully';

  @override
  String get pdfExportFailed => 'Failed to generate PDF';

  @override
  String get previousPage => 'Previous Page';

  @override
  String get nextPage => 'Next Page';

  @override
  String get englishTranslation => 'English Translation';

  @override
  String get shareApp => 'Share App';

  @override
  String get shareAppMessage =>
      'Hojaty app - Your comprehensive Islamic companion for prayer times, Holy Quran, Athkar, and Islamic occasions.';

  @override
  String get downloadAppPrompt => 'Download the app';

  @override
  String get developedByPrompt => 'Developed by Saddaq';

  @override
  String get shareRecitation => 'Share Recitation';

  @override
  String get downloadAudioPrompt =>
      'The audio file must be downloaded first to share it. Would you like to download it now?';

  @override
  String get downloadAndShare => 'Download & Share';

  @override
  String get downloadingInProgress => 'Download in progress, please wait...';

  @override
  String get searchAthkarHint => 'Search in Athkar & Duas...';

  @override
  String get hisnAlMuslim => 'Hisn Al-Muslim';

  @override
  String get dailyAthkar => 'Daily Athkar';

  @override
  String get noAthkarFound => 'No matching Athkar found';

  @override
  String get searchResults => 'Search Results';

  @override
  String allAthkarCount(Object count) {
    return '$count Categories';
  }

  @override
  String get asmaAllahTitle => 'Names of Allah';

  @override
  String get asmaAllahSubtitle => '99 Beautiful Names with Meanings';

  @override
  String get searchAsmaHint => 'Search Names of Allah...';

  @override
  String get noAsmaFound => 'No matching name found';

  @override
  String asmaCount(Object count) {
    return '$count Names';
  }

  @override
  String get meaningLabel => 'Meaning';

  @override
  String get explanationLabel => 'Explanation';

  @override
  String get hojatyAiTitle => 'Hojaty AI Assistant';

  @override
  String get hojatyAiSubtitle => 'Grounded Islamic Guidance';

  @override
  String get hojatyAiThinking =>
      'Searching Islamic sources and formulating answer...';

  @override
  String get hojatyAiInputHint =>
      'Ask a question, or share what\'s on your mind...';

  @override
  String get hojatyAiSourcesTitle => 'Verified Sources from the App';

  @override
  String get hojatyAiCopyText => 'Copy Text';

  @override
  String get hojatyAiTextCopied => 'Text copied to clipboard';

  @override
  String get hojatyAiEmptyTitle => 'How can I assist you today?';

  @override
  String get hojatyAiEmptySubtitle =>
      'Ask an Islamic question or share a life situation for guidance from Quran and Sunnah';

  @override
  String get hojatyAiClearChat => 'Clear Chat';

  @override
  String get hojatyAiQuickAccessTitle => 'AI Assistant';

  @override
  String get hojatyAiQuickAccessSubtitle => 'Guidance from Quran & Sunnah';

  @override
  String get hojatyAiDownloadTitle => 'Download Islamic Assistant Database';

  @override
  String get hojatyAiDownloadDesc =>
      'The verified Islamic database (over 57,000 authentic verses, Hadiths, and Tafseer) must be downloaded for the AI Assistant to provide grounded answers.';

  @override
  String get hojatyAiDownloadSize => 'Download size: ~127 MB';

  @override
  String get hojatyAiStartDownload => 'Start Download Now';

  @override
  String get hojatyAiRetryDownload => 'Retry Download';

  @override
  String get hojatyAiCancelDownload => 'Cancel Download';

  @override
  String get hojatyAiDownloadError =>
      'Failed to download the database. Please check your internet connection and try again.';

  @override
  String get hojatyAiDownloadReady => 'Database is ready';

  @override
  String hojatyAiDownloadProgress(int downloaded, int total, int percent) {
    return '$downloaded MB of $total MB ($percent%)';
  }

  @override
  String get hojatyAiMicListening => 'Listening... speak now';

  @override
  String get hojatyAiMicPermissionDenied =>
      'Please grant microphone permission to use voice input';

  @override
  String get hojatyAiRequiresDownload => 'Download required (~127MB)';

  @override
  String get hojatyAiHistoryTitle => 'Chat History';

  @override
  String get hojatyAiHistoryEmpty => 'No saved conversations yet';

  @override
  String get hojatyAiNewChat => 'New Chat';

  @override
  String get hojatyAiDeleteChat => 'Delete Chat';

  @override
  String get hojatyAiClearAllHistory => 'Clear History';

  @override
  String get hojatyAiClearAllConfirm =>
      'Are you sure you want to delete all saved conversations?';

  @override
  String hojatyAiMessagesCount(int count) {
    return '$count messages';
  }

  @override
  String get rateAppLabel => 'Rate App';

  @override
  String get rateAppTitle => 'Rate Hojaty';

  @override
  String get rateAppMessage =>
      'If you enjoy using Hojaty, we would greatly appreciate your rating on the store to help us keep improving.';

  @override
  String get rateAppNow => 'Rate Now';

  @override
  String get rateAppLater => 'Later';

  @override
  String get rateAppAlreadyRated => 'I already rated';

  @override
  String get appVersionLabel => 'Version';

  @override
  String get termsAiDisclaimerAddendum =>
      'AI Assistant Disclaimer: The AI Assistant in this app is not a Mufti and does not issue Fatwas (religious rulings). Its role is solely to help you find evidence and references from authentic Islamic sources such as the Holy Quran, Sahih al-Bukhari, Sahih Muslim, and other trusted books of Sunnah.';

  @override
  String get privacyLocalDbAddendum =>
      'Local Data & Chat Storage: Your personal information and AI Assistant chat history are stored locally inside the local database on your device only.';

  @override
  String get qiblaCompassTitle => 'Qibla Compass';

  @override
  String get qiblaCompassSubtitle => 'Accurate direction to the Holy Kaaba';

  @override
  String get qiblaBannerTitle => 'Smart Qibla Compass';

  @override
  String get qiblaBannerSubtitle =>
      'Accurate Qibla direction with smart guidance';

  @override
  String get qiblaFacingKaaba => 'You are facing the Holy Kaaba accurately now';

  @override
  String qiblaTurnRight(int degrees) {
    return 'Turn phone $degrees° to the right';
  }

  @override
  String qiblaTurnLeft(int degrees) {
    return 'Turn phone $degrees° to the left';
  }

  @override
  String get qiblaAlmostThere => 'Almost facing the Qibla';

  @override
  String get qiblaTiltWarning =>
      'Please keep your phone flat and level for accurate compass reading';

  @override
  String get qiblaCalibrateHint =>
      'Wave phone in figure-8 motion in the air to calibrate';

  @override
  String get qiblaInterferenceHint =>
      'Stay away from electronic devices and magnetic objects';

  @override
  String qiblaDistanceToKaaba(String distance) {
    return '$distance km to the Holy Kaaba';
  }

  @override
  String qiblaBearingLabel(int angle) {
    return 'Qibla Angle: $angle°';
  }

  @override
  String qiblaCurrentHeading(int heading) {
    return 'Current Heading: $heading°';
  }

  @override
  String get qiblaAccuracyLow => 'Compass accuracy is low • Please calibrate';

  @override
  String get qiblaAccuracyGood => 'Compass accuracy is high';

  @override
  String get qiblaSensorUnavailable =>
      'Compass sensor is unavailable on this device, showing estimated direction for your location';

  @override
  String get qiblaCalibrationTipsTitle => 'Tips for Accurate Qibla Direction';

  @override
  String get qiblaTipFlat =>
      'Hold your phone flat in your palm parallel to the ground.';

  @override
  String get qiblaTipMagnets =>
      'Remove magnetic cases and stay clear of large metallic objects.';

  @override
  String get qiblaTipFigure8 =>
      'Move the phone in a figure-8 motion to recalibrate the sensor when needed.';

  @override
  String get qiblaTipGps =>
      'Ensure location services (GPS) are enabled for exact city angle.';

  @override
  String get qiblaNorth => 'N';

  @override
  String get qiblaEast => 'E';

  @override
  String get qiblaSouth => 'S';

  @override
  String get qiblaWest => 'W';

  @override
  String get qiblaDegrees => 'Degrees';

  @override
  String get qiblaManualDialHint => 'Drag dial to simulate phone orientation';

  @override
  String get adhanLibraryTitle => 'Adhan Sounds Library';

  @override
  String get adhanLibrarySubtitle =>
      'Listen, download, and customize adhan for each prayer';

  @override
  String get adhanLibrarySearchHint => 'Search adhan, muezzin, or city...';

  @override
  String get adhanFilterAll => 'All Adhans';

  @override
  String get adhanFilterBuiltIn => 'Pre-installed';

  @override
  String get adhanFilterDownloaded => 'Downloaded';

  @override
  String get setAdhanAction => 'Set';

  @override
  String get downloadAdhanAction => 'Download';

  @override
  String get deleteAdhanAction => 'Delete';

  @override
  String get setAdhanForPrayerTitle => 'Set Adhan Sound';

  @override
  String get setAdhanForPrayerSubtitle =>
      'Select which prayers to assign this adhan to';

  @override
  String get setForAllPrayers => 'All Prayers';

  @override
  String get adhanSetSuccessMessage => 'Adhan sound set successfully';

  @override
  String get downloadFirstToSetAdhan => 'Downloading adhan first to set...';

  @override
  String get adhanDownloadSuccess => 'Adhan downloaded successfully';

  @override
  String get adhanDownloadFailed =>
      'Failed to download adhan, please try again';

  @override
  String get adhanDeleteConfirmTitle => 'Delete Adhan Sound';

  @override
  String get adhanDeleteConfirmMessage =>
      'Are you sure you want to delete this downloaded adhan file?';

  @override
  String get noDownloadedAdhans => 'No downloaded adhans yet';

  @override
  String get noAdhansFound => 'No matching adhans found';

  @override
  String get changeAdhanSound => 'Change Adhan';

  @override
  String get openAdhanLibrary => 'Adhan Sounds Library';

  @override
  String get openAdhanLibraryDesc =>
      'Browse and download over 80 adhans and customize for prayers';

  @override
  String get adhanPlayFailed =>
      'Could not play adhan sound, please check internet connection';

  @override
  String get salawatSectionTitle => 'Blessings upon the Prophet ﷺ';

  @override
  String get salawatReminderTitle => 'Prophet\'s Blessings Reminder';

  @override
  String get salawatReminderActiveSubtitle =>
      'Active • Hourly with Salli Ala Muhammad audio';

  @override
  String get salawatReminderDisabledSubtitle => 'Disabled';

  @override
  String get salawatReminderSwitchLabel => 'Hourly Audio Reminder';

  @override
  String get salawatSettingsTitle => 'Blessings upon the Prophet ﷺ';

  @override
  String get salawatSettingsSubtitle =>
      'Periodic audio reminder to send blessings upon the Prophet ﷺ';

  @override
  String get salawatHadithText =>
      '«Whoever sends blessings upon me once, Allah will send blessings upon him tenfold»';

  @override
  String get salawatHadithSource => 'Sahih Muslim';

  @override
  String get salawatHourlyToggleTitle => 'Enable Hourly Reminder';

  @override
  String get salawatHourlyToggleSubtitle =>
      'Send an automatic hourly audio notification reminding you to send blessings upon the Prophet ﷺ';

  @override
  String get salawatSoundCardTitle => 'Reminder Sound';

  @override
  String get salawatSoundName => 'Salli Ala Muhammad';

  @override
  String get salawatSoundDuration => '00:02';

  @override
  String get salawatSoundDesc =>
      'Clear audio recording reminding you every hour';

  @override
  String get salawatListenSound => 'Listen to Audio';

  @override
  String get salawatStopSound => 'Stop Audio';

  @override
  String get salawatNotificationPreviewTitle => 'Notification Preview';

  @override
  String get salawatNotificationPreviewSubtitle =>
      'How the notification appears on your phone screen';

  @override
  String get salawatNotificationContentTitle => 'Blessings upon the Prophet ﷺ';

  @override
  String get salawatNotificationContentBody =>
      'O Allah, bestow peace and blessings upon our Master Muhammad and his family';

  @override
  String get salawatTestButton => 'Test Salawat Notification Now';

  @override
  String get salawatTestNotificationSent =>
      'Test Salawat notification has been sent';

  @override
  String get salawatRepeatInterval => 'Every Hour';

  @override
  String get salawatNotificationDismiss => 'OK';

  @override
  String get salawatNotificationOpen => 'Open App';

  @override
  String get appQrCodeTitle => 'Scan App QR Code';

  @override
  String get appQrCodeSubtitle =>
      'Scan via phone camera to open app directly on Google Play';

  @override
  String get shareVerse => 'Share Ayah';

  @override
  String get shareVerseOnly => 'Share Ayah Only';

  @override
  String get shareVerseWithTafseer => 'Share Ayah with Tafseer';

  @override
  String get saveBookmark => 'Bookmark Ayah';

  @override
  String get removeBookmark => 'Remove Bookmark';

  @override
  String get bookmarkSaved => 'Bookmark saved successfully';

  @override
  String get bookmarkRemoved => 'Bookmark removed';

  @override
  String get quranCheckpoints => 'Bookmarks';

  @override
  String get noQuranCheckpoints => 'No bookmarks saved';

  @override
  String get noQuranCheckpointsDesc =>
      'You can bookmark any ayah by long pressing it in the Quran';

  @override
  String get hojatyAiStageSearchingSources => 'Searching sources...';

  @override
  String get hojatyAiStageExecutingTool => 'Executing action...';

  @override
  String get hojatyAiStageGenerating => 'Generating answer...';

  @override
  String hojatyAiSourcesCount(int count) {
    return 'Sources ($count)';
  }

  @override
  String get hojatyAiActionViewAll => 'View All';

  @override
  String get hojatyAiActionOpen => 'Open';

  @override
  String get hojatyAiActionSebha => 'Sebha';

  @override
  String get hojatyAiActionQibla => 'Qibla';

  @override
  String get hojatyAiActionAthkar => 'Athkar';

  @override
  String get hojatyAiActionSettings => 'Settings';

  @override
  String get hojatyAiActionTheme => 'Theme';

  @override
  String get hojatyAiActionLibrary => 'Library';

  @override
  String get hojatyAiActionBookmarks => 'Bookmarks';

  @override
  String get hojatyAiActionView => 'View';

  @override
  String get hojatyAiActionDone => 'Action completed successfully.';

  @override
  String get hojatyAiActionFailed => 'Could not complete action.';

  @override
  String get hojatyAiPrayerTimesTitle => 'Prayer Times';

  @override
  String get hojatyAiQuranTitle => 'Holy Quran';

  @override
  String hojatyAiRemainingForPrayer(String prayer, String remaining) {
    return 'Remaining until $prayer: $remaining';
  }

  @override
  String get hojatyAiStarterFridayKahf => 'Play Surah Al-Kahf (Friday Sunnah)';

  @override
  String get hojatyAiStarterFridayKahfPrompt => 'Play Surah Al-Kahf';

  @override
  String get hojatyAiStarterMorningAthkar => 'Open Morning Athkar';

  @override
  String get hojatyAiStarterMorningAthkarPrompt => 'Open morning athkar';

  @override
  String get hojatyAiStarterEveningAthkar => 'Open Evening Athkar';

  @override
  String get hojatyAiStarterEveningAthkarPrompt => 'Open evening athkar';

  @override
  String get hojatyAiStarterSleepAthkar => 'Open Sleep Athkar';

  @override
  String get hojatyAiStarterSleepAthkarPrompt => 'Open sleep athkar';

  @override
  String get hojatyAiStarterPrayerTimes => 'Today\'s Prayer Times';

  @override
  String get hojatyAiStarterPrayerTimesPrompt => 'Prayer times today';

  @override
  String get hojatyAiStarterTafsirKursi => 'Tafsir of Ayat Al-Kursi';

  @override
  String get hojatyAiStarterTafsirKursiPrompt =>
      'What is the tafsir of Ayat Al-Kursi?';

  @override
  String get hojatyAiStarterReliefDua =>
      'Dua for relief from anxiety & hardship';

  @override
  String get hojatyAiStarterReliefDuaPrompt =>
      'Dua for relief from anxiety and hardship';

  @override
  String get liquidGlassTitle => 'Liquid Glass';

  @override
  String get liquidGlassSubtitle =>
      'Translucent glass blur for bars, sheets, and floating surfaces';

  @override
  String get visualEffectsSection => 'Visual Effects';

  @override
  String get settingsSearchHint =>
      'Search settings (e.g. muezzin, Fajr, offset...)';

  @override
  String get settingsSearchNoResults => 'No matching settings found';

  @override
  String get adhanSettingsShortcutTitle => 'Prayer & Adhan Settings';

  @override
  String get adhanSettingsShortcutSubtitle =>
      'Muezzin voice, pre-adhan alerts, Madhab & time offsets';

  @override
  String get adhanMadhabSectionTitle => 'Asr Calculation (Madhab)';

  @override
  String get adhanMadhabShafiTitle => 'Standard (Shafi\'i, Maliki, Hanbali)';

  @override
  String get adhanMadhabShafiSubtitle => 'Shadow length equals object height';

  @override
  String get adhanMadhabHanafiTitle => 'Hanafi';

  @override
  String get adhanMadhabHanafiSubtitle =>
      'Shadow length equals twice object height';

  @override
  String get adhanTimeOffsetsTitle => 'Manual Prayer Time Offsets';

  @override
  String get adhanTimeOffsetsSubtitle =>
      'Adjust each prayer time by minutes (-30 to +30)';

  @override
  String get adhanTimeOffsetsReset => 'Reset';

  @override
  String get adhanMinutesUnitShort => 'min';

  @override
  String get adhanPermissionsTitle => 'Notification & Battery Optimization';

  @override
  String get adhanPermissionsSubtitle =>
      'Fix delayed or silent Fajr & Adhan alerts on your device';

  @override
  String get adhanPermissionsAction => 'Check Permissions';

  @override
  String get adhanPermissionsCheckedSuccess =>
      'Notification permissions are active';

  @override
  String get adhanPermissionsCheckedDenied =>
      'Please allow notifications and disable battery restrictions in system settings';

  @override
  String get dailyStoryBannerTitle => 'Daily Story';

  @override
  String get dailyStoryBannerSubtitle =>
      'Ready-to-share Islamic WhatsApp Status card';

  @override
  String get dailyStoryBannerBadge => 'New';

  @override
  String get dailyStoryTitle => 'Daily Story';

  @override
  String get dailyStorySubtitle => 'Design & share your daily faith card';

  @override
  String get dailyStoryCategoryAll => 'All';

  @override
  String get dailyStoryCategoryAyah => 'Verses';

  @override
  String get dailyStoryCategorySalawat => 'Salawat';

  @override
  String get dailyStoryCategoryDhikr => 'Adhkar';

  @override
  String get dailyStoryCategoryDua => 'Duas';

  @override
  String get dailyStoryPaletteEmerald => 'Emerald Dawn';

  @override
  String get dailyStoryPaletteMidnight => 'Midnight Gold';

  @override
  String get dailyStoryPaletteParchment => 'Warm Parchment';

  @override
  String get dailyStoryShuffle => 'Shuffle Card';

  @override
  String get dailyStoryShare => 'Share Status';

  @override
  String get dailyStoryFooterBrand => 'Hojaty App';

  @override
  String get dailyStoryLoadError =>
      'Could not load daily stories, please try again';

  @override
  String get dailyStoryShareError =>
      'Could not share story card, please try again';

  @override
  String get homeWidgetShowcaseTitle => 'Add Prayer Widget to Home Screen';

  @override
  String get homeWidgetShowcaseBody =>
      'Tap here to add the live prayer countdown widget to your phone\'s home screen.';

  @override
  String get homeWidgetShowcaseDismiss => 'Got it';

  @override
  String get homeWidgetGuideTitle => 'Add Prayer Countdown Widget';

  @override
  String get homeWidgetGuideStep1Android =>
      '1. Long-press an empty area on your phone\'s Home Screen.';

  @override
  String get homeWidgetGuideStep2Android =>
      '2. Tap Widgets and search for \"Hojaty\".';

  @override
  String get homeWidgetGuideStep3Android =>
      '3. Drag the Next Prayer widget onto your Home Screen.';

  @override
  String get homeWidgetGuideStep1Ios =>
      '1. Long-press your Home Screen until the icons jiggle.';

  @override
  String get homeWidgetGuideStep2Ios =>
      '2. Tap the (+) button at the top and search for \"Hojaty\".';

  @override
  String get homeWidgetGuideStep3Ios =>
      '3. Choose your preferred size and tap Add Widget.';

  @override
  String get homeWidgetGuideStep1Macos =>
      '1. Right-click on your Mac Desktop and choose Edit Widgets.';

  @override
  String get homeWidgetGuideStep2Macos =>
      '2. Search for \"Hojaty\" in the widget gallery.';

  @override
  String get homeWidgetGuideStep3Macos =>
      '3. Drag the Prayer Times widget onto your Desktop or Notification Center.';

  @override
  String get azanSettingsShowcaseTitle => 'Customize Adhan & Alerts';

  @override
  String get azanSettingsShowcaseBody =>
      'Tap here to change the Muezzin voice, pre-Adhan reminders, and prayer time offsets.';

  @override
  String get navHifz => 'Hifz';

  @override
  String get hifzTitle => 'My Hifz';

  @override
  String hifzStreakDays(int days) {
    return '$days day streak';
  }

  @override
  String hifzDayProgress(int current, int total) {
    return 'Day $current of $total';
  }

  @override
  String hifzAyahRange(int start, int end) {
    return 'Ayah $start – $end';
  }

  @override
  String get hifzStartTodaySession => 'Start Today\'s Session';

  @override
  String get hifzTestMemorization => 'Test Recall';

  @override
  String get hifzReviewRadarTitle => 'Review Radar';

  @override
  String hifzReviewDueCount(int count, int minutes) {
    return '$count ayahs due (~$minutes min)';
  }

  @override
  String get hifzReviewNow => 'Review Now';

  @override
  String get hifzCuratedTracks => 'Memorization Journeys';

  @override
  String get hifzCustomPlan => 'Custom Plan';

  @override
  String get hifzQuickLoopTitle => 'Quick Free Loop';

  @override
  String get hifzQuickLoopSubtitle =>
      'Pick any Surah & Ayah range and start repeating immediately';

  @override
  String get hifzModeCards => 'Cards';

  @override
  String get hifzModeMushaf => 'Mushaf';

  @override
  String get hifzPhaseSingle => 'Single Ayah';

  @override
  String get hifzPhaseChaining => 'Cumulative Link';

  @override
  String get hifzPhaseReview => 'Section Review';

  @override
  String get hifzPhaseBasmalah => 'Basmalah';

  @override
  String hifzRepeatCounter(int current, String total) {
    return 'Repeat $current / $total';
  }

  @override
  String hifzYourTurnToRepeat(int seconds) {
    return 'Your turn to repeat... ${seconds}s left';
  }

  @override
  String get hifzSkipPause => 'Skip';

  @override
  String get hifzChainingChip => 'Cumulative Link';

  @override
  String get hifzPauseChip => 'Pause to Repeat';

  @override
  String get hifzHideToTest => 'Hide to Test';

  @override
  String get hifzShowText => 'Show Text';

  @override
  String get hifzCompleteWird => 'Complete Today\'s Wird';

  @override
  String get hifzMasteredAction => 'Memorized ✓';

  @override
  String get hifzNeedsReviewAction => 'Needs Review';

  @override
  String get hifzFirstWordsHint => 'First Words';

  @override
  String get hifzAudioHint => '2s Audio Hint';

  @override
  String get hifzTapToReveal => 'Tap to reveal ayah';

  @override
  String hifzOfflineBanner(int ayah) {
    return 'Offline — unable to download Ayah $ayah. You can continue in silent reading & testing mode.';
  }

  @override
  String get hifzSwitchToSilentTest => 'Silent Test Mode';

  @override
  String get hifzStorageTitle => 'Offline Audio Manager';

  @override
  String hifzTotalCachedSize(String sizeMb) {
    return 'Total cached: $sizeMb MB';
  }

  @override
  String get hifzClearTempCache => 'Clear Temporary Cache';

  @override
  String get hifzDownloadSurah => 'Download Surah for Offline';

  @override
  String get hifzPauseSettingsTitle => 'Studio & Audio Settings';

  @override
  String get hifzPauseDynamic => 'Dynamic (1.15× ayah)';

  @override
  String hifzPauseFixed(int seconds) {
    return 'Fixed (${seconds}s)';
  }

  @override
  String get hifzAudioQuality => 'Audio Quality';

  @override
  String get hifzQuality64 => '64 kbps (Data Saver)';

  @override
  String get hifzQuality128 => '128 kbps (High)';

  @override
  String get hifzCompletionTitle => 'MashaAllah! Wird Completed';

  @override
  String get hifzCompletionSubtitle =>
      'Your progress is saved and spaced repetition reviews are scheduled.';

  @override
  String get hifzEmptyPlanTitle => 'Start Your Memorization Journey';

  @override
  String get hifzEmptyPlanSubtitle =>
      'Choose a structured track below or create your own custom plan.';

  @override
  String get hifzStartJourney => 'Start Track';

  @override
  String get hifzAyahRepeatLabel => 'Ayah';

  @override
  String get hifzRangeRepeatLabel => 'Range';

  @override
  String get hifzSelectSurah => 'Select Surah';

  @override
  String get hifzFromAyah => 'From Ayah';

  @override
  String get hifzToAyah => 'To Ayah';

  @override
  String get hifzDailyTargetLabel => 'Daily Target (Ayahs)';

  @override
  String get hifzPlanTitleLabel => 'Plan Title';

  @override
  String get hifzCreatePlanAction => 'Create Plan';

  @override
  String get hifzStartQuickLoopAction => 'Start Quick Loop';

  @override
  String get hifzNoCachedSurahs => 'No downloaded surahs yet';

  @override
  String get hifzSearchSurahHint => 'Search surah by name or number...';

  @override
  String get hifzFilterAll => 'All (114)';

  @override
  String get hifzFilterInProgress => 'In Progress';

  @override
  String get hifzFilterCompleted => 'Completed';

  @override
  String get hifzFilterFeatured => 'Featured';

  @override
  String get hifzFilterJuzAmma => 'Juz Amma';

  @override
  String get hifzFilterJuzTabarak => 'Juz Tabarak';

  @override
  String get hifzActiveJourneyBadge => 'Active Journey';

  @override
  String get hifzContinueMemorizing => 'Continue';

  @override
  String get hifzStartSurahAction => 'Start Memorizing Surah';

  @override
  String hifzContinueDayAction(int day) {
    return 'Continue Day $day';
  }

  @override
  String get hifzListenFullSurah => 'Listen to Full Surah';

  @override
  String get hifzStopFullSurah => 'Stop Full Recitation';

  @override
  String hifzReciterPrefix(String name) {
    return 'Reciter: $name';
  }

  @override
  String get hifzPlanProgressLabel => 'Plan Progress';

  @override
  String hifzRetentionLabel(int percent) {
    return 'Retention $percent%';
  }

  @override
  String get hifzCompletedDaysLabel => 'Completed Days';

  @override
  String get hifzPlanDurationLabel => 'Plan Duration';

  @override
  String get hifzStationsLabel => 'Stations';

  @override
  String hifzDaysUnit(int count) {
    return '$count days';
  }

  @override
  String hifzStationsAndDays(int stations, int days) {
    return '$stations stations • $days days';
  }

  @override
  String hifzSurahPlanSubtitle(int days) {
    return 'Complete roadmap in $days days';
  }

  @override
  String get hifzTodayReviewTitle => 'Today\'s Review';

  @override
  String get hifzNoDueReviewsToday => 'No reviews due today 🎉';

  @override
  String get hifzReviewCompletedAction => 'Reviewed';

  @override
  String hifzStationHeaderTitle(int index, String title) {
    return 'Station $index: $title';
  }

  @override
  String hifzStationSubtitle(int start, int end, int dayStart, int dayEnd) {
    return 'Ayahs $start–$end • Days $dayStart–$dayEnd';
  }

  @override
  String hifzStationDaysProgress(int done, int total) {
    return '$done/$total days';
  }

  @override
  String get hifzTabAyahs => 'Ayahs';

  @override
  String get hifzTabMushaf => 'Mushaf';

  @override
  String get hifzTabDays => 'Days';

  @override
  String hifzDayTitle(int day) {
    return 'Day $day';
  }

  @override
  String hifzDayRangeSummary(int start, int end, int count) {
    return 'Ayahs $start–$end ($count ayahs)';
  }

  @override
  String get hifzMarkStationComplete => 'Mark Entire Station Complete';

  @override
  String get hifzUnmarkStationComplete => 'Unmark Entire Station';

  @override
  String get hifzTafsirButton => 'Tafsir';

  @override
  String get hifzTafsirUnavailable =>
      'Tafsir is not available for this ayah yet.';

  @override
  String get hifzMyRecordingsTitle => 'My Recordings';

  @override
  String get hifzMyRecordingsSubtitle =>
      'Record your recitation from memory, then listen and compare with the reciter.';

  @override
  String get hifzStartRecording => 'Start Recording';

  @override
  String get hifzStopRecording => 'Stop Recording';

  @override
  String get hifzRecordingInProgress => 'Recording...';

  @override
  String get hifzNoRecordingsYet => 'No recordings for this day yet';

  @override
  String hifzRecordingClipLabel(int index) {
    return 'Recording $index';
  }

  @override
  String get hifzCompareWithReciter => 'Compare with Reciter';

  @override
  String get hifzMicPermissionDenied =>
      'Please grant microphone permission to record your recitation.';

  @override
  String get hifzSettingsTitle => 'Hifz & Reminder Settings';

  @override
  String get hifzDailyReminderTitle => 'Daily Reminder';

  @override
  String get hifzDailyReminderSubtitle =>
      'We remind you every day at your chosen time';

  @override
  String get hifzReminderTimeLabel => 'Reminder Time';

  @override
  String get hifzReminderAnchorLabel => 'Reminder Schedule';

  @override
  String get hifzAnchorFixed => 'Custom Time';

  @override
  String get hifzAnchorFajr => 'After Fajr';

  @override
  String get hifzAnchorMaghrib => 'After Maghrib';

  @override
  String get hifzAnchorIsha => 'After Isha';

  @override
  String get hifzReviewAlertTitle => 'Spaced Review Alerts';

  @override
  String get hifzReviewAlertSubtitle =>
      'Only notify when reviews are due today';

  @override
  String get hifzStreakSaverTitle => 'Streak Saver';

  @override
  String get hifzStreakSaverSubtitle =>
      'Gentle evening reminder if today\'s wird isn\'t done';

  @override
  String get hifzPaceTitle => 'Memorization Pace';

  @override
  String get hifzPaceSubtitle =>
      'Adjust daily ayah load while keeping thematic stations';

  @override
  String get hifzPaceRelaxed => 'Relaxed';

  @override
  String get hifzPaceBalanced => 'Balanced';

  @override
  String get hifzPaceIntensive => 'Intensive';

  @override
  String get hifzShareProgress => 'Share Progress';

  @override
  String get hifzAudioStorageTitle => 'Offline Audio Storage';

  @override
  String get hifzLoopOff => '1×';

  @override
  String get hifzLoopThree => '3×';

  @override
  String get hifzLoopFive => '5×';

  @override
  String get hifzLoopInfinity => '∞';

  @override
  String hifzMemorizeSurahHeading(String name) {
    return 'Memorize Surah $name';
  }

  @override
  String get ayahReminderSectionTitle => 'Quranic Ayah Reminder';

  @override
  String get ayahReminderSwitchLabel => 'Random Ayah Reminder';

  @override
  String get ayahReminderActiveSubtitle =>
      'Active • Sends a random Quranic verse every 30 minutes';

  @override
  String get ayahReminderDisabledSubtitle => 'Disabled';

  @override
  String get reminderIntervalCardTitle => 'Reminder Frequency';

  @override
  String get reminderIntervalCardSubtitle =>
      'Choose how often you receive a reminder';

  @override
  String get reminderEveryHalfHour => 'Every 30 min';

  @override
  String get reminderEveryOneHour => 'Every 1 hour';

  @override
  String get reminderEveryOneAndHalfHours => 'Every 1.5 hours';

  @override
  String get reminderEveryTwoHours => 'Every 2 hours';

  @override
  String get reminderEveryTwoAndHalfHours => 'Every 2.5 hours';

  @override
  String reminderEveryHours(int hours) {
    return 'Every $hours hours';
  }

  @override
  String reminderEveryHoursAndHalf(int hours) {
    return 'Every $hours.5 hours';
  }

  @override
  String salawatReminderActiveWithInterval(String interval) {
    return 'Active • $interval with Salli Ala Muhammad audio';
  }

  @override
  String ayahReminderActiveWithInterval(String interval) {
    return 'Active • Sends a random Quranic verse $interval';
  }

  @override
  String get ayahReminderSettingsTileTitle => 'Ayah Reminder Settings';

  @override
  String get ayahReminderSettingsTitle => 'Quranic Ayah Reminder';

  @override
  String get ayahReminderSettingsSubtitle =>
      'Periodic random Quranic verses for reflection';

  @override
  String get ayahReminderHeroSource => 'Surah Sad • Ayah 29';

  @override
  String get ayahReminderHeroText =>
      '«This is a blessed Book which We have revealed to you, that they might reflect upon its verses and that those of understanding would be reminded»';

  @override
  String get ayahReminderToggleTitle => 'Enable Ayah Reminder';

  @override
  String get ayahReminderToggleSubtitle =>
      'Send periodic notifications with random Quranic verses for daily reflection';

  @override
  String get ayahReminderPreviewTitle => 'Notification Preview';

  @override
  String get ayahReminderPreviewSubtitle =>
      'How the Ayah notification appears on your phone screen';

  @override
  String get ayahReminderPreviewAppName => 'Hojaty';

  @override
  String get ayahReminderPreviewTimeNow => '• Now';

  @override
  String get ayahReminderPreviewSampleTitle =>
      'Ayah & Reflection • Surah Ar-Ra\'d';

  @override
  String get ayahReminderPreviewSampleBody =>
      '«Unquestionably, by the remembrance of Allah hearts are assured»';

  @override
  String get hifzSmartReciteTitle => 'Smart Recitation';

  @override
  String get hifzSmartReciteTooltip => 'Offline recitation check';

  @override
  String get hifzSmartReciteDownloadTitle =>
      'Download Offline Recitation Assistant';

  @override
  String get hifzSmartReciteDownloadBody =>
      'Downloads ~35 MB once to follow your recitation word by word and detect memorization mistakes completely offline. Audio never leaves your device.';

  @override
  String get hifzSmartReciteDownloadButton => 'Download & Start';

  @override
  String get hifzSmartReciteStageModel => 'Downloading recitation model…';

  @override
  String get hifzSmartReciteStageReference => 'Downloading Quran word index…';

  @override
  String get hifzSmartReciteStageVerifier =>
      'Downloading pronunciation verifier…';

  @override
  String get hifzSmartReciteStageWarmup => 'Preparing engine on device…';

  @override
  String get hifzSmartReciteReady => 'Ready to listen';

  @override
  String get hifzSmartReciteStart => 'Start Recitation';

  @override
  String get hifzSmartReciteStop => 'Stop & View Summary';

  @override
  String get hifzSmartReciteRetry => 'Retry Passage';

  @override
  String get hifzSmartReciteAcquiring => 'Finding your place…';

  @override
  String get hifzSmartReciteListening => 'Listening…';

  @override
  String get hifzSmartReciteAmbiguous => 'Repeated phrase — keep reciting';

  @override
  String get hifzSmartReciteLost => 'Could not lock — repeat from last ayah';

  @override
  String get hifzSmartReciteBlindMode => 'Blind';

  @override
  String get hifzSmartReciteFollowMode => 'Follow';

  @override
  String get hifzSmartRecitePronunciationToggle => 'Pronunciation & Tajweed';

  @override
  String get hifzSmartRecitePronunciationHint =>
      'Checks vowels, shadda, madd, ghunna, and heavy/light letters';

  @override
  String get hifzSmartReciteMistakeWrongWord => 'Wrong word';

  @override
  String get hifzSmartReciteMistakeOmittedWord => 'Omitted word';

  @override
  String get hifzSmartReciteMistakeAddedWord => 'Added word';

  @override
  String get hifzSmartReciteMistakeSkippedPassage => 'Skipped passage';

  @override
  String get hifzSmartReciteMistakePronunciation => 'Pronunciation / Tajweed';

  @override
  String get hifzSmartReciteSummaryTitle => 'Recitation Summary';

  @override
  String get hifzSmartReciteSummaryNoMistakes =>
      'MashaAllah! No memorization mistakes detected.';

  @override
  String hifzSmartReciteSummaryMistakesCount(int count) {
    return '$count mistake(s) detected';
  }

  @override
  String hifzSmartReciteSummaryWordsReached(int count) {
    return '$count word(s) followed';
  }

  @override
  String get hifzSmartReciteMicDenied =>
      'Microphone permission is required for Smart Recitation.';

  @override
  String get hifzSmartReciteUnavailable =>
      'Smart Recitation is not available on this platform yet.';

  @override
  String get hifzSmartReciteOfflineModelTitle => 'Offline Recitation Model';

  @override
  String hifzSmartReciteOfflineModelSize(String size) {
    return '$size MB cached';
  }

  @override
  String get hifzSmartReciteDeleteModel => 'Delete';

  @override
  String get hifzSmartReciteModelNotDownloaded => 'Not downloaded yet (~35 MB)';

  @override
  String get hifzSmartReciteModelDeleted => 'Offline recitation model deleted';

  @override
  String get hifzSmartReciteAccuracyLabel => 'Accuracy';

  @override
  String get hifzSmartReciteCoverageLabel => 'Progress';

  @override
  String get hifzSmartReciteDurationLabel => 'Duration';

  @override
  String hifzSmartReciteSelfCorrected(int count) {
    return '$count self-corrected';
  }

  @override
  String get hifzSmartReciteFilterAll => 'All';

  @override
  String get hifzSmartReciteFilterMemorization => 'Memorization';

  @override
  String get hifzSmartReciteFilterTajweed => 'Tajweed';

  @override
  String get hifzSmartReciteLowConfidence => 'Possible';

  @override
  String get hifzSmartRecitePlayAyahTooltip => 'Listen to this ayah';

  @override
  String get hifzSmartReciteMistakeShortVowel => 'Wrong vowel (harakah)';

  @override
  String get hifzSmartReciteMistakeConsonant => 'Letter pronunciation';

  @override
  String get hifzSmartReciteMistakeMissingShadda => 'Missing shadda';

  @override
  String get hifzSmartReciteMistakeMadd => 'Shortened madd';

  @override
  String get hifzSmartReciteMistakeTafkheem => 'Heavy/light letter';

  @override
  String get hifzSmartReciteMistakeGhunna => 'Short ghunna';

  @override
  String get hifzSmartReciteMistakeQalqalah => 'Missing qalqalah';

  @override
  String get hifzSmartReciteTipWrongWord =>
      'Compare this word carefully with the Mushaf.';

  @override
  String get hifzSmartReciteTipOmittedWord =>
      'This word was skipped during recitation.';

  @override
  String get hifzSmartReciteTipAddedWord => 'An extra word was recited here.';

  @override
  String get hifzSmartReciteTipSkippedPassage =>
      'One or more ayahs were skipped from this point.';

  @override
  String get hifzSmartReciteTipShortVowel =>
      'Check the fathah, kasrah, or dammah on this word.';

  @override
  String get hifzSmartReciteTipConsonant =>
      'Focus on the articulation point (makhraj) of the letter.';

  @override
  String get hifzSmartReciteTipMissingShadda =>
      'Emphasize and hold the doubled letter (shadda).';

  @override
  String get hifzSmartReciteTipMadd => 'Extend this obligatory madd longer.';

  @override
  String get hifzSmartReciteTipTafkheem =>
      'Check whether the letter should be heavy or light.';

  @override
  String get hifzSmartReciteTipGhunna =>
      'Hold the nasal sound (ghunna) for two counts.';

  @override
  String get hifzSmartReciteTipQalqalah =>
      'Give this letter a clear echoing bounce (qalqalah).';

  @override
  String get quranJuzsShort => 'Juzs';

  @override
  String get quranJuzsQuartersTitle => 'Juzs & Quarters';

  @override
  String get quranJuzsSubtitle => '30 Juz • 60 Hizb • 240 Quarters';

  @override
  String get searchJuzsHint => 'Search by juz, surah, or page...';

  @override
  String get allJuzs => 'All';

  @override
  String get currentReadingPosition => 'Current';

  @override
  String pageRangeLabel(int start, int end) {
    return 'Pages $start–$end';
  }

  @override
  String get openJuz => 'Open';

  @override
  String get shareQuranPage => 'Share Page';

  @override
  String get shareQuranPageCaption => 'Read the Holy Quran on Hojaty';

  @override
  String get googlePlayLabel => 'Google Play';

  @override
  String get appStoreLabel => 'App Store';

  @override
  String get shareQuranPageError => 'Could not share page, please try again';

  @override
  String get hifzSmartReciteLaunchSubtitle =>
      'Recite aloud & check mistakes offline';

  @override
  String get mushafSurahOrderLabel => 'ترتيبها';

  @override
  String get mushafSurahAyatLabel => 'آياتها';

  @override
  String get mushafJuzLabel => 'الجزء';

  @override
  String get mushafHizbLabel => 'الحزب';

  @override
  String get mushafQuarterLabel => 'ربع';

  @override
  String get mushafHalfLabel => 'نصف';

  @override
  String get mushafThreeQuartersLabel => 'ثلاثة أرباع';

  @override
  String get zakatQuickAccessTitle => 'Zakat Calculator';

  @override
  String get zakatQuickAccessSubtitle =>
      'Cash, Gold, Business, Stocks, Crops & more';

  @override
  String get zakatQuickAccessAction => 'Calculate';

  @override
  String get zakatScreenTitle => 'Zakat Calculator';

  @override
  String get zakatSettingsTooltip => 'Fiqh & Nisab Settings';

  @override
  String get zakatHistoryTooltip => 'Saved Records';

  @override
  String zakatNisabBannerLabel(
    String amount,
    String currency,
    String standard,
  ) {
    return 'Nisab: $amount $currency ($standard)';
  }

  @override
  String get zakatNisabGoldShort => '85g Gold';

  @override
  String get zakatNisabSilverShort => '595g Silver';

  @override
  String get zakatEdit => 'Edit';

  @override
  String get zakatHijriShort => 'Hijri 2.5%';

  @override
  String get zakatGregorianShort => 'Gregorian 2.5775%';

  @override
  String get zakatCategoryCombined => 'Combined';

  @override
  String get zakatCategoryCash => 'Cash';

  @override
  String get zakatCategoryGoldSilver => 'Gold & Silver';

  @override
  String get zakatCategoryBusiness => 'Business';

  @override
  String get zakatCategoryStocks => 'Stocks';

  @override
  String get zakatCategoryRealEstate => 'Real Estate';

  @override
  String get zakatCategoryCrops => 'Crops';

  @override
  String get zakatCategoryLivestock => 'Livestock';

  @override
  String get zakatCategoryRikaz => 'Rikaz';

  @override
  String get zakatCategoryFitr => 'Fitr';

  @override
  String get zakatBelowNisabTitle => 'Below Nisab — No Zakat Due';

  @override
  String zakatBelowNisabSubtitle(String percent) {
    return '$percent% of Nisab threshold';
  }

  @override
  String get zakatNisabReached => 'Nisab Reached';

  @override
  String get zakatNoNisabRequired => 'No Nisab Required';

  @override
  String get zakatDueLabel => 'Zakat Due';

  @override
  String get zakatViewBreakdown => 'View Breakdown';

  @override
  String zakatOfNisab(String current, String nisab) {
    return '$current / $nisab';
  }

  @override
  String get zakatResetSection => 'Reset';

  @override
  String get zakatSettingsTitle => 'Fiqh & Nisab Settings';

  @override
  String get zakatSettingsCurrencyLabel => 'Currency Code';

  @override
  String get zakatSettingsCurrencyHint => 'e.g. EGP, SAR, USD';

  @override
  String get zakatSettingsGoldPriceLabel => '24K Gold Price / gram';

  @override
  String get zakatSettingsSilverPriceLabel => '999 Silver Price / gram';

  @override
  String get zakatSettingsNisabStandardTitle => 'Nisab Standard';

  @override
  String get zakatSettingsNisabGoldOption => 'Gold (85g)';

  @override
  String get zakatSettingsNisabSilverOption => 'Silver (595g)';

  @override
  String get zakatSettingsCalendarTitle => 'Calendar Year';

  @override
  String get zakatSettingsCalendarHijriOption => 'Hijri (2.5%)';

  @override
  String get zakatSettingsCalendarGregorianOption => 'Gregorian (2.5775%)';

  @override
  String get zakatSettingsJewelryTitle => 'Women\'s Personal Jewelry';

  @override
  String get zakatSettingsJewelryExempt =>
      'Exempt (Majority: Shafi\'i, Maliki, Hanbali)';

  @override
  String get zakatSettingsJewelryIncluded => 'Included (Hanafi opinion)';

  @override
  String get zakatSettingsCdTitle => 'Bank Certificates (CDs)';

  @override
  String get zakatSettingsCdPrincipalPlusProfit =>
      '2.5% on Principal + Remaining Profit';

  @override
  String get zakatSettingsCdPrincipalPlusProfitSub =>
      'Majority & AAOIFI Standard 35';

  @override
  String get zakatSettingsCdProfitOnly => '10% on Profit Only';

  @override
  String get zakatSettingsCdProfitOnlySub =>
      'Egyptian Dar al-Ifta (for living income)';

  @override
  String get zakatSettingsSave => 'Apply Settings';

  @override
  String get zakatSettingsResetDefaults => 'Reset Defaults';

  @override
  String get zakatFieldInfoTitle => 'Fiqh Ruling';

  @override
  String get zakatClose => 'Close';

  @override
  String get zakatDebtsSectionTitle => 'Debts (Receivables & Payables)';

  @override
  String get zakatDebtsSectionSubtitle =>
      'Add money owed to you and current-year debts';

  @override
  String get zakatReceivablesLabel => 'Receivables (Owed to you)';

  @override
  String get zakatReceivablesTip =>
      'Money others owe you. Only strong, collectible debts on solvent debtors are added to your Zakatable pool each year. Doubtful debts are Zakated for one year once actually collected.';

  @override
  String get zakatReceivablesCollectibleTitle =>
      'Likely to be repaid (included)';

  @override
  String get zakatReceivablesDoubtfulSub =>
      'Doubtful debt — excluded until collected';

  @override
  String get zakatPayablesLabel => 'Payables (Due within 12 months)';

  @override
  String get zakatPayablesHelper =>
      'Include only immediate debts and installments due during the current Zakat year, not the full multi-year loan balance.';

  @override
  String get zakatPayablesTip =>
      'Immediate obligations and only the next 12 months of long-term installments (mortgages, car loans) are deducted from your Zakatable pool per contemporary Fiqh councils.';

  @override
  String get zakatCombinedCashSection => 'Cash, Bank & Savings';

  @override
  String get zakatCombinedGoldSilverSection => 'Gold & Silver';

  @override
  String get zakatCombinedBusinessSection => 'Trade & Business Goods';

  @override
  String get zakatCashOnHandLabel => 'Cash on Hand';

  @override
  String get zakatCashOnHandTip =>
      'Physical paper currency kept at home, wallet, or safe.';

  @override
  String get zakatBankBalancesLabel => 'Bank Accounts (Checking / Savings)';

  @override
  String get zakatBankBalancesTip =>
      'Total available balance across all current and savings accounts.';

  @override
  String get zakatEWalletsLabel => 'E-Wallets & Digital Cash';

  @override
  String get zakatEWalletsTip =>
      'Balances stored in mobile wallets, prepaid cards, or payment apps.';

  @override
  String get zakatCdPrincipalAndProfitLabel =>
      'Certificates / CDs (Principal + Profit)';

  @override
  String get zakatCdProfitOnlyLabel => 'Annual CD Profit Received';

  @override
  String get zakatCdBadgePrincipal => 'Active: 2.5% Principal + Profit';

  @override
  String get zakatCdBadgeProfitOnly => 'Active: 10% Profit Only';

  @override
  String get zakatCdTip =>
      'Tap the ruling badge to switch between the majority/AAOIFI ruling (2.5% on principal + remaining profit after Hawl) and the 10% on profit-only ruling.';

  @override
  String zakatPureGoldChip(String grams) {
    return 'Pure 24K Gold: ${grams}g / 85g Nisab';
  }

  @override
  String zakatPureSilverChip(String grams) {
    return 'Pure 999 Silver: ${grams}g / 595g Nisab';
  }

  @override
  String get zakatAddMetalButton => 'Add Gold / Silver';

  @override
  String get zakatNoMetalsYet => 'No gold or silver items added yet';

  @override
  String get zakatNoMetalsSubtitle =>
      'Add bullion, coins, or jewelry and karat conversion is handled automatically.';

  @override
  String zakatMetalItemSummary(String weight, String karat, String pure) {
    return '${weight}g ($karat) → ${pure}g pure';
  }

  @override
  String get zakatMetalGoldLabel => 'Gold';

  @override
  String get zakatMetalSilverLabel => 'Silver';

  @override
  String get zakatMetalPurposeSavings => 'Savings / Bullion';

  @override
  String get zakatMetalPurposeJewelry => 'Personal Jewelry';

  @override
  String get zakatMetalExemptTag => 'Exempt per settings';

  @override
  String get zakatAddMetalTitle => 'Add Gold or Silver Item';

  @override
  String get zakatMetalTypeLabel => 'Metal';

  @override
  String get zakatKaratLabel => 'Karat / Purity';

  @override
  String get zakatWeightGramsLabel => 'Weight (grams)';

  @override
  String get zakatWeightGramsTip =>
      'Enter the net weight of gold or silver excluding stones/gems when calculating Zakat value.';

  @override
  String get zakatPurposeLabel => 'Purpose';

  @override
  String get zakatSaveItem => 'Add Item';

  @override
  String get zakatInvalidWeightError =>
      'Please enter a valid weight greater than zero.';

  @override
  String get zakatDeleteItemTooltip => 'Remove item';

  @override
  String get zakatBusinessFixedAssetsBanner =>
      'Fixed assets (buildings, machinery, work vehicles, furniture) are exempt from Zakat — do not include them.';

  @override
  String get zakatBusinessAssetsTitle => 'Zakatable Business Assets';

  @override
  String get zakatBusinessLiabilitiesTitle => 'Deductible Business Liabilities';

  @override
  String get zakatBusinessCashLabel => 'Business Cash & Bank';

  @override
  String get zakatBusinessCashTip =>
      'Cash register and corporate bank balances available on your Zakat date.';

  @override
  String get zakatBusinessInventoryLabel =>
      'Inventory (at market selling price)';

  @override
  String get zakatBusinessInventoryTip =>
      'Value finished goods held for sale at current wholesale/market selling price on the Zakat date — not original purchase cost.';

  @override
  String get zakatBusinessReceivablesLabel =>
      'Collectible Customer Receivables';

  @override
  String get zakatBusinessReceivablesTip =>
      'Confirmed amounts owed by creditworthy customers.';

  @override
  String get zakatBusinessPayablesLabel => 'Due Debts, Suppliers & Salaries';

  @override
  String get zakatBusinessPayablesTip =>
      'Immediate supplier invoices, accrued wages, taxes due, and loan installments falling due within the current 12 months.';

  @override
  String get zakatStocksTraderMode => 'Trader';

  @override
  String get zakatStocksInvestorMode => 'Investor';

  @override
  String get zakatStocksMarketValueLabel => 'Current Market Value (Hawl Date)';

  @override
  String get zakatStocksMarketValueTip =>
      'Shares bought for short-term trading are treated as trade goods: Zakat is due on their full market value on the Hawl date.';

  @override
  String get zakatStocksInvestorMethodTitle => 'Investor Calculation Method';

  @override
  String get zakatStocksAaoifiOption => 'Exact (AAOIFI Standard)';

  @override
  String get zakatStocksAaoifiSub =>
      'Shares × Zakatable assets per share (2.5%)';

  @override
  String get zakatStocksPrecautionOption => 'Market Value (Precaution)';

  @override
  String get zakatStocksPrecautionSub =>
      '2.5% of total market value when financials are unavailable';

  @override
  String get zakatStocksDividendsOption => 'Dividends Only (10%)';

  @override
  String get zakatStocksDividendsSub =>
      '10% of annual dividends for pure industrial/service firms';

  @override
  String get zakatStocksSharesCountLabel => 'Number of Shares';

  @override
  String get zakatStocksSharesCountTip =>
      'Total shares held for long-term investment.';

  @override
  String get zakatStocksAssetsPerShareLabel => 'Zakatable Assets per Share';

  @override
  String get zakatStocksAssetsPerShareTip =>
      'Company\'s (Cash + Inventory + Receivables - Liabilities) divided by total issued shares, usually published in annual reports.';

  @override
  String get zakatStocksDividendsLabel => 'Annual Dividends Received';

  @override
  String get zakatStocksDividendsTip =>
      'Total cash dividends received during the year.';

  @override
  String get zakatRealEstatePersonalTitle => 'Personal Residence / Use';

  @override
  String get zakatRealEstatePersonalSub => 'Owned for living or private use';

  @override
  String get zakatRealEstatePersonalEmpty =>
      'No Zakat is due on properties owned for personal residence or private use.';

  @override
  String get zakatRealEstateTradeTitle => 'For Trade (Selling / Flipping)';

  @override
  String get zakatRealEstateTradeSub =>
      'Bought with intent to resell for profit';

  @override
  String get zakatRealEstateTradeValueLabel => 'Current Market Value';

  @override
  String get zakatRealEstateTradeValueTip =>
      'Properties held for sale are treated as trade goods and Zakated at their current market selling price on the Hawl date.';

  @override
  String get zakatRealEstateRentTitle => 'For Rent (Investment)';

  @override
  String get zakatRealEstateRentSub =>
      'No Zakat on property value; Zakat is on rent';

  @override
  String get zakatRealEstateRentRulingTitle => 'Rental Income Ruling';

  @override
  String get zakatRealEstateRentMajority =>
      'Majority: 2.5% on saved net rent after Hawl';

  @override
  String get zakatRealEstateRentImmediateNet =>
      '10% on net rent immediately upon receipt';

  @override
  String get zakatRealEstateRentImmediateGross =>
      '5% on gross rent immediately upon receipt';

  @override
  String get zakatRealEstateNetRentLabel => 'Net Rental Income';

  @override
  String get zakatRealEstateGrossRentLabel => 'Gross Rental Income';

  @override
  String get zakatRealEstateRentTip =>
      'No Zakat is due on the value of a rented building itself. Zakat applies only to the rental income according to the selected opinion.';

  @override
  String get zakatCropsNoHawlBadge =>
      'No Hawl required — Zakat is due on harvest day.';

  @override
  String get zakatCropsWeightLabel => 'Harvest Weight (kg)';

  @override
  String get zakatCropsWeightTip =>
      'Applies to storable dry crops and fruits (wheat, rice, dates, raisins, corn). Nisab is 5 Awsuq ≈ 653 kg.';

  @override
  String zakatCropsNisabProgress(String weight) {
    return '$weight kg / 653 kg Nisab';
  }

  @override
  String get zakatCropsIrrigationTitle => 'Irrigation Method';

  @override
  String get zakatCropsNaturalTitle => 'Natural / Rain (10%)';

  @override
  String get zakatCropsNaturalSub =>
      'Rain, rivers, or free-flowing water without cost';

  @override
  String get zakatCropsArtificialTitle => 'Artificial / Paid (5%)';

  @override
  String get zakatCropsArtificialSub =>
      'Pumps, machinery, or purchased irrigation water';

  @override
  String get zakatCropsMixedTitle => 'Mixed Irrigation (7.5%)';

  @override
  String get zakatCropsMixedSub => 'Half natural and half paid irrigation';

  @override
  String get zakatCropsPricePerKgLabel => 'Optional: Price per kg';

  @override
  String get zakatCropsPricePerKgTip =>
      'Enter the local market price per kg to also see the cash equivalent of your crop Zakat.';

  @override
  String zakatCropsCashEquivalent(String amount, String currency) {
    return 'Cash equivalent: $amount $currency';
  }

  @override
  String get zakatLivestockFreeGrazingTitle =>
      'Free-grazing (Sa\'imah) most of the year?';

  @override
  String get zakatLivestockFreeGrazingSub =>
      'And not used for plowing, transport, or farm labor.';

  @override
  String get zakatLivestockNotGrazingNotice =>
      'Fed or commercial livestock held for trade/fattening are calculated as Business Trade Goods (2.5% of market value).';

  @override
  String get zakatLivestockSwitchToBusiness => 'Switch to Business';

  @override
  String get zakatLivestockSheep => 'Sheep & Goats';

  @override
  String get zakatLivestockCows => 'Cows & Buffalo';

  @override
  String get zakatLivestockCamels => 'Camels';

  @override
  String get zakatLivestockHeadcountLabel => 'Total Headcount';

  @override
  String get zakatLivestockReferenceTable => 'Reference Fiqh Table';

  @override
  String get zakatUnitKg => 'kg';

  @override
  String get zakatLivestockUnitSheep => 'Sheep';

  @override
  String get zakatLivestockUnitTabi => 'Tabi\' (1-yr calf)';

  @override
  String get zakatLivestockUnitMusinnah => 'Musinnah (2-yr cow)';

  @override
  String get zakatLivestockUnitBintMakhad => 'Bint Makhad (1-yr)';

  @override
  String get zakatLivestockUnitBintLabun => 'Bint Labun (2-yr)';

  @override
  String get zakatLivestockUnitHiqqah => 'Hiqqah (3-yr)';

  @override
  String get zakatLivestockUnitJadhaah => 'Jadha\'ah (4-yr)';

  @override
  String get zakatNoLivestockDue => 'No Zakat due (below Nisab)';

  @override
  String get zakatRikazInfoPill =>
      'No Nisab and no Hawl required. 20% (One-Fifth) is due immediately.';

  @override
  String get zakatRikazValueLabel => 'Estimated Value of Treasure';

  @override
  String get zakatRikazValueTip =>
      'Rikaz refers to pre-Islamic buried treasure found in the ground. One-fifth (20%) is due immediately without waiting a year.';

  @override
  String get zakatFitrFamilyMembersLabel => 'Family Members';

  @override
  String get zakatFitrFamilyMembersTip =>
      'Include yourself and every dependent whose maintenance is your responsibility.';

  @override
  String get zakatFitrUnitCash => 'Cash';

  @override
  String get zakatFitrUnitFood => 'Food (kg)';

  @override
  String get zakatFitrValuePerPersonCashLabel => 'Cash Value per Person';

  @override
  String get zakatFitrValuePerPersonFoodLabel => 'Food Weight per Person (kg)';

  @override
  String get zakatFitrValueTip =>
      'A Sa\' (~2.5 to 3 kg) of staple food per person. Paying its cash equivalent is permitted by the Hanafi school and Dar al-Ifta.';

  @override
  String get zakatBreakdownTitle => 'Zakat Breakdown';

  @override
  String get zakatBreakdownSettingsHeader => 'Active Fiqh Settings';

  @override
  String get zakatBreakdownSaveButton => 'Save to History';

  @override
  String get zakatBreakdownShareButton => 'Share Summary';

  @override
  String get zakatBreakdownSavedSuccess => 'Saved to Zakat history';

  @override
  String get zakatLineCash => 'Cash, Bank & E-Wallets';

  @override
  String get zakatLineCdsPrincipal => 'Bank Certificates (Principal + Profit)';

  @override
  String get zakatLineCdsProfit => 'Bank Certificates Profit (10%)';

  @override
  String get zakatLineGold => 'Zakatable Gold (pure 24K)';

  @override
  String get zakatLineSilver => 'Zakatable Silver (pure 999)';

  @override
  String get zakatLineBusinessAssets => 'Business Zakatable Assets';

  @override
  String get zakatLineReceivables => 'Collectible Receivables';

  @override
  String get zakatLinePayables => 'Deductible Debts & Liabilities';

  @override
  String get zakatLineZakatablePool => 'Net Zakatable Pool';

  @override
  String get zakatLineRateApplied => 'Rate Applied';

  @override
  String get zakatLineStocksMarket => 'Shares Market Value';

  @override
  String get zakatLineStocksAaoifi => 'Shares × Zakatable Assets/Share';

  @override
  String get zakatLineStocksDividends => 'Annual Dividends (10%)';

  @override
  String get zakatLineRealEstateTrade => 'Property Market Value (Trade)';

  @override
  String get zakatLineRealEstateRent => 'Rental Income';

  @override
  String get zakatLineHarvestWeight => 'Harvest Weight (kg)';

  @override
  String get zakatLineRikazValue => 'Treasure Value';

  @override
  String get zakatLineFitrMembers => 'Family Members × Rate';

  @override
  String get zakatHistoryTitle => 'Saved Zakat Records';

  @override
  String get zakatHistoryEmpty => 'No saved calculations yet';

  @override
  String get zakatHistoryEmptySub =>
      'Tap \'View Breakdown\' and \'Save to History\' to keep a record.';

  @override
  String get zakatHistoryDeleteTooltip => 'Delete record';

  @override
  String get zakatHistoryDeleted => 'Record deleted';

  @override
  String get zakatShareHeader => 'Hojaty — Zakat Calculation Summary';

  @override
  String zakatShareCategory(String category) {
    return 'Category: $category';
  }

  @override
  String zakatShareBase(String base) {
    return 'Zakatable Pool: $base';
  }

  @override
  String zakatShareTotal(String total) {
    return 'Zakat Due: $total';
  }

  @override
  String get zakatSheepTableRow1 => '< 40: No Zakat';

  @override
  String get zakatSheepTableRow2 => '40 – 120: 1 Sheep';

  @override
  String get zakatSheepTableRow3 => '121 – 200: 2 Sheep';

  @override
  String get zakatSheepTableRow4 => '201 – 399: 3 Sheep';

  @override
  String get zakatSheepTableRow5 => '400+: 1 Sheep per 100';

  @override
  String get zakatCowsTableRow1 => '< 30: No Zakat';

  @override
  String get zakatCowsTableRow2 => '30 – 39: 1 Tabi\'';

  @override
  String get zakatCowsTableRow3 => '40 – 59: 1 Musinnah';

  @override
  String get zakatCowsTableRow4 => '60 – 69: 2 Tabi\'';

  @override
  String get zakatCowsTableRow5 => '70+: 1 Tabi\' per 30 & 1 Musinnah per 40';

  @override
  String get zakatCamelsTableRow1 => '< 5: No Zakat';

  @override
  String get zakatCamelsTableRow2 => '5 – 24: 1 Sheep per 5 camels';

  @override
  String get zakatCamelsTableRow3 => '25 – 35: 1 Bint Makhad';

  @override
  String get zakatCamelsTableRow4 => '36 – 45: 1 Bint Labun';

  @override
  String get zakatCamelsTableRow5 => '46 – 60: 1 Hiqqah';

  @override
  String get zakatCamelsTableRow6 => '61 – 75: 1 Jadha\'ah';

  @override
  String get zakatCamelsTableRow7 => '76 – 90: 2 Bint Labun';

  @override
  String get zakatCamelsTableRow8 => '91 – 120: 2 Hiqqah';

  @override
  String get zakatCamelsTableRow9 =>
      '121+: 1 Bint Labun per 40 & 1 Hiqqah per 50';

  @override
  String get zakatCurrencyPickerTitle => 'Select Currency';

  @override
  String get zakatCurrencySearchHint => 'Search by code or name...';

  @override
  String get zakatCurrencyNoResults => 'No matching currencies';

  @override
  String get zakatCurrencyClearSearch => 'Clear search';

  @override
  String get zakatSettingsCurrencySelectTooltip => 'Tap to choose currency';

  @override
  String get zakatGoldLiveTitle => 'Live 24K Gold Price / gram';

  @override
  String get zakatGoldLiveLoading => 'Fetching live 24K gold price...';

  @override
  String get zakatGoldSourceDaleelak => 'Daleelak';

  @override
  String get zakatGoldSourceFrankfurter => 'Frankfurter';

  @override
  String zakatGoldUpdatedLabel(String source, String date) {
    return 'Source: $source · $date';
  }

  @override
  String zakatGoldSourceOnlyLabel(String source) {
    return 'Source: $source';
  }

  @override
  String get zakatGoldRefreshTooltip => 'Refresh gold price';

  @override
  String get zakatGoldEditManually => 'Edit manually';

  @override
  String get zakatGoldUseLivePrice => 'Use live price';

  @override
  String get zakatGoldFetchFailedFallback =>
      'Couldn\'t fetch live gold price — enter it manually below.';

  @override
  String get zakatGoldRetry => 'Retry';

  @override
  String get zakatGoldStaleWarning => 'Showing cached/stale price';

  @override
  String get zakatGoldConflictWarning => 'Sources disagree — verify price';

  @override
  String get zakatDaleelakAttribution =>
      'Prices by Daleelak · Indicative rates, not financial advice';

  @override
  String get zakatSilverManualHelper =>
      'Entered manually (no live silver price API).';

  @override
  String zakatConvertAmountsTitle(String currency) {
    return 'Convert entered amounts to $currency';
  }

  @override
  String zakatConvertAmountsRate(String from, String rate, String to) {
    return 'Rate: 1 $from = $rate $to';
  }

  @override
  String get zakatConvertAmountsLoading => 'Fetching exchange rate...';

  @override
  String get zakatConvertAmountsFailed =>
      'Couldn\'t fetch exchange rate — amounts will stay as entered.';
}
