import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'package:hojaty/core/utils/local_notification_service.dart';
import 'package:hojaty/config/theme/app_theme_mode.dart';
import 'package:hojaty/features/homelayout/data/models/prayers_helper.dart';
import 'package:hojaty/core/local/user_data.dart';
import 'package:hojaty/features/quran/data/models/quran_checkpoint_model.dart';

class UserHiveHelper {
  // Box names
  static const String _userBoxName = 'userBox';
  static const String _userId = 'currentUser';

  /// Emits only when the active user's language code actually changes.
  static final ValueNotifier<String> localeNotifier =
      ValueNotifier<String>('ar');
  static bool _localeListenerAttached = false;

  static void _syncLocaleNotifier() {
    if (!Hive.isBoxOpen(_userBoxName)) return;
    final nextLocale = getUser()?.language ?? 'ar';
    if (localeNotifier.value != nextLocale) {
      localeNotifier.value = nextLocale;
    }
  }

  static Future<void> initNotifications() async {
    await LocalNotificationService.init();
  }

  // Initialize Hive and register adapters
  static Future<void> init() async {
    try {
      final appDocumentDir = await getApplicationDocumentsDirectory();
      Hive.init(appDocumentDir.path);
    } catch (e, st) {
      log('Error initializing Hive: $e\n$st');
    }

    try {
      Hive.registerAdapter(UserDataAdapter());
      if (!Hive.isAdapterRegistered(6)) {
        Hive.registerAdapter(QuranCheckpointModelAdapter());
      }
    } catch (e, st) {
      log('Error registering Hive adapters: $e\n$st');
    }

    try {
      await Hive.openBox<UserData>(_userBoxName);
      await Hive.openBox('occasionsBox');
      await Hive.openBox('prayersBox');
      await Hive.openBox<QuranCheckpointModel>('quran_checkpoints_box');
    } catch (e, st) {
      log('Error opening Hive box: $e\n$st');
    }

    try {
      if (UserHiveHelper.getUser() == null) {
        UserHiveHelper.saveUser(
          UserData(
            createdAt: DateTime.now().toIso8601String(),
            onBoardingCompleted: false,
          ),
        );
      }
    } catch (e, st) {
      log('Error setting default user: $e\n$st');
    }

    if (!_localeListenerAttached && Hive.isBoxOpen(_userBoxName)) {
      Hive.box<UserData>(_userBoxName)
          .listenable(keys: const [_userId])
          .addListener(_syncLocaleNotifier);
      _localeListenerAttached = true;
    }
    _syncLocaleNotifier();
  }

  // --------------------- User CRUD Operations ---------------------

  /// Creates or updates a user
  static void saveUser(UserData user) {
    final box = Hive.box<UserData>(_userBoxName);
    box.put(_userId, user);
  }

  /// Gets a user by email
  static UserData? getUser() {
    final box = Hive.box<UserData>(_userBoxName);
    return box.get(_userId);
  }

  /// Gets all users
  static List<UserData> getAllUsers() {
    final box = Hive.box<UserData>(_userBoxName);
    return box.values.toList();
  }

  /// Updates specific fields of a user
  static void updateUser(UserData user) {
    final box = Hive.box<UserData>(_userBoxName);
    box.put(_userId, user);
  }

  /// Deletes a user by email
  static void deleteUser() {
    final box = Hive.box<UserData>(_userBoxName);
    box.delete(_userId);
  }

  /// Clears all users
  static void clearAllUsers() {
    final box = Hive.box<UserData>(_userBoxName);
    box.clear();
  }

  // --------------------- Helper Methods ---------------------

  /// Closes all boxes
  static void closeBoxes() {
    Hive.close();
  }

  /// Deletes all boxes (for testing/logout)
  static void deleteAllBoxes() {
    Hive.deleteBoxFromDisk(_userBoxName);
  }

  /// Get listenable box for UI bindings
  static ValueListenable<Box<UserData>> getBoxListenable() {
    return Hive.box<UserData>(_userBoxName).listenable();
  }

  // --------------------- Prayers Box Helpers ---------------------

  static Box get prayersBox => Hive.box('prayersBox');

  static bool getPrayerNotification(
    String prayerName, {
    bool defaultValue = true,
  }) {
    try {
      final box = prayersBox;
      return box.get('notif_$prayerName', defaultValue: defaultValue) as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setPrayerNotification(String prayerName, bool enabled) {
    try {
      prayersBox.put('notif_$prayerName', enabled);
    } catch (_) {}
  }

  static Map<String, String>? getPrayerWindow(String prayerName) {
    try {
      final data = prayersBox.get('window_$prayerName');
      if (data != null && data is Map) {
        return Map<String, String>.from(data);
      }
    } catch (_) {}
    return null;
  }

  static void setPrayerWindow(String prayerName, {String? start, String? end}) {
    try {
      final current = getPrayerWindow(prayerName) ?? {};
      if (start != null) current['start'] = start;
      if (end != null) current['end'] = end;
      prayersBox.put('window_$prayerName', current);
    } catch (_) {}
  }

  static bool getPrayerAlertsEnabled({bool defaultValue = true}) {
    try {
      return prayersBox.get('prayer_alerts_enabled', defaultValue: defaultValue)
          as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setPrayerAlertsEnabled(bool enabled) {
    try {
      prayersBox.put('prayer_alerts_enabled', enabled);
    } catch (_) {}
  }

  // --------------------- Pre-Adhan Reminder ---------------------
  static bool getPreAdhanReminderEnabled({bool defaultValue = true}) {
    try {
      return prayersBox.get(
            'pre_adhan_reminder_enabled',
            defaultValue: defaultValue,
          ) as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setPreAdhanReminderEnabled(bool enabled) {
    try {
      prayersBox.put('pre_adhan_reminder_enabled', enabled);
    } catch (_) {}
  }

  static int getPreAdhanReminderMinutes({int defaultValue = 5}) {
    try {
      return prayersBox.get(
            'pre_adhan_reminder_minutes',
            defaultValue: defaultValue,
          ) as int;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setPreAdhanReminderMinutes(int minutes) {
    try {
      prayersBox.put('pre_adhan_reminder_minutes', minutes);
    } catch (_) {}
  }

  static int getPrayerPreAdhanReminderMinutes(
    String prayerName, {
    int? defaultValue,
  }) {
    try {
      final fallback = defaultValue ?? getPreAdhanReminderMinutes();
      return prayersBox.get(
            'pre_adhan_reminder_minutes_$prayerName',
            defaultValue: fallback,
          ) as int;
    } catch (_) {
      return defaultValue ?? getPreAdhanReminderMinutes();
    }
  }

  static void setPrayerPreAdhanReminderMinutes(String prayerName, int minutes) {
    try {
      prayersBox.put('pre_adhan_reminder_minutes_$prayerName', minutes);
    } catch (_) {}
  }

  static Map<String, int> getAllPrayerPreAdhanReminderMinutes({
    int defaultMinutes = 5,
  }) {
    const prayers = ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'];
    final result = <String, int>{};
    final globalDefault =
        getPreAdhanReminderMinutes(defaultValue: defaultMinutes);
    for (final p in prayers) {
      result[p] =
          getPrayerPreAdhanReminderMinutes(p, defaultValue: globalDefault);
    }
    return result;
  }

  static bool getAnaOsalyEnabled({bool defaultValue = true}) {
    try {
      return prayersBox.get('hojaty_enabled', defaultValue: defaultValue)
          as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setAnaOsalyEnabled(bool enabled) {
    try {
      prayersBox.put('hojaty_enabled', enabled);
    } catch (_) {}
  }

  static String getAnaOsalyLanguage({String defaultValue = 'ar'}) {
    try {
      return prayersBox.get('hojaty_language', defaultValue: defaultValue)
          as String;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setAnaOsalyLanguage(String language) {
    try {
      prayersBox.put('hojaty_language', language);
    } catch (_) {}
  }

  static String getAnaOsalyCustomMessageAr({String defaultValue = 'حچتي'}) {
    try {
      final val = prayersBox.get('hojaty_msg_ar') as String?;
      if (val != null && val.trim().isNotEmpty) return val;
    } catch (_) {}
    return defaultValue;
  }

  static void setAnaOsalyCustomMessageAr(String message) {
    try {
      prayersBox.put('hojaty_msg_ar', message);
    } catch (_) {}
  }

  static String getAnaOsalyCustomMessageEn({
    String defaultValue = 'I am praying',
  }) {
    try {
      final val = prayersBox.get('hojaty_msg_en') as String?;
      if (val != null && val.trim().isNotEmpty) return val;
    } catch (_) {}
    return defaultValue;
  }

  static void setAnaOsalyCustomMessageEn(String message) {
    try {
      prayersBox.put('hojaty_msg_en', message);
    } catch (_) {}
  }

  static String getAnaOsalyActiveMessage(String language) {
    if (language == 'en') {
      return getAnaOsalyCustomMessageEn();
    }
    return getAnaOsalyCustomMessageAr();
  }

  static bool getOccasionsNotificationsEnabled({bool defaultValue = true}) {
    try {
      return prayersBox.get(
            'occasions_notif_enabled',
            defaultValue: defaultValue,
          )
          as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setOccasionsNotificationsEnabled(bool enabled) {
    try {
      prayersBox.put('occasions_notif_enabled', enabled);
    } catch (_) {}
  }

  static bool getGeneralNotificationsEnabled({bool defaultValue = true}) {
    try {
      return prayersBox.get('general_notif_enabled', defaultValue: defaultValue)
          as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setGeneralNotificationsEnabled(bool enabled) {
    try {
      prayersBox.put('general_notif_enabled', enabled);
    } catch (_) {}
  }

  static bool getAthkarNotificationsEnabled({bool defaultValue = true}) {
    try {
      return prayersBox.get('athkar_notif_enabled', defaultValue: defaultValue)
          as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setAthkarNotificationsEnabled(bool enabled) {
    try {
      prayersBox.put('athkar_notif_enabled', enabled);
    } catch (_) {}
  }

  // --------------------- Salawat on the Prophet Reminder ---------------------
  static bool getSalawatReminderEnabled({bool defaultValue = true}) {
    try {
      return prayersBox.get(
            'salawat_reminder_enabled',
            defaultValue: defaultValue,
          ) as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setSalawatReminderEnabled(bool enabled) {
    try {
      prayersBox.put('salawat_reminder_enabled', enabled);
    } catch (_) {}
  }

  static int getSalawatReminderIntervalMinutes({int defaultValue = 60}) {
    try {
      final raw = prayersBox.get(
        'salawat_reminder_interval_minutes',
        defaultValue: defaultValue,
      );
      if (raw is int && raw >= 60 && raw <= 360 && raw % 60 == 0) {
        return raw;
      }
      return defaultValue;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setSalawatReminderIntervalMinutes(int minutes) {
    try {
      prayersBox.put('salawat_reminder_interval_minutes', minutes);
    } catch (_) {}
  }

  // --------------------- Periodic Ayah Reminder (default 30 min) ---------------------
  static bool getAyahReminderEnabled({bool defaultValue = true}) {
    try {
      return prayersBox.get(
            'ayah_reminder_enabled',
            defaultValue: defaultValue,
          ) as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setAyahReminderEnabled(bool enabled) {
    try {
      prayersBox.put('ayah_reminder_enabled', enabled);
    } catch (_) {}
  }

  static int getAyahReminderIntervalMinutes({int defaultValue = 30}) {
    try {
      final raw = prayersBox.get(
        'ayah_reminder_interval_minutes',
        defaultValue: defaultValue,
      );
      if (raw is int && raw >= 30 && raw <= 360 && raw % 30 == 0) {
        return raw;
      }
      return defaultValue;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setAyahReminderIntervalMinutes(int minutes) {
    try {
      prayersBox.put('ayah_reminder_interval_minutes', minutes);
    } catch (_) {}
  }

  static bool getIsFullAdhan({bool defaultValue = true}) {
    try {
      return prayersBox.get('is_full_adhan', defaultValue: defaultValue)
          as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setIsFullAdhan(bool isFullAdhan) {
    try {
      prayersBox.put('is_full_adhan', isFullAdhan);
    } catch (_) {}
  }

  static String getSelectedAdhanSound({String defaultValue = 'makkah'}) {
    try {
      return prayersBox.get('selected_adhan_sound', defaultValue: defaultValue)
          as String;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setSelectedAdhanSound(String soundId) {
    try {
      prayersBox.put('selected_adhan_sound', soundId);
    } catch (_) {}
  }

  static String getPrayerAdhanSound(String prayerName, {String? defaultValue}) {
    try {
      final sound = prayersBox.get('prayer_adhan_sound_$prayerName') as String?;
      if (sound != null && sound.isNotEmpty) {
        return sound;
      }
      return getSelectedAdhanSound(defaultValue: defaultValue ?? 'makkah');
    } catch (_) {
      return getSelectedAdhanSound(defaultValue: defaultValue ?? 'makkah');
    }
  }

  static void setPrayerAdhanSound(String prayerName, String soundId) {
    try {
      prayersBox.put('prayer_adhan_sound_$prayerName', soundId);
    } catch (_) {}
  }

  static void setAllPrayersAdhanSound(String soundId) {
    try {
      setSelectedAdhanSound(soundId);
      const prayerNames = ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'];
      for (final p in prayerNames) {
        prayersBox.put('prayer_adhan_sound_$p', soundId);
      }
    } catch (_) {}
  }

  static Map<String, String> getAllPrayerAdhanSounds() {
    final Map<String, String> sounds = {};
    const prayerNames = ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'];
    for (final p in prayerNames) {
      sounds[p] = getPrayerAdhanSound(p);
    }
    return sounds;
  }

  // --------------------- Cached Location ---------------------
  static double? getCachedLatitude() {
    try {
      return prayersBox.get('cached_prayer_latitude') as double?;
    } catch (_) {
      return null;
    }
  }

  static double? getCachedLongitude() {
    try {
      return prayersBox.get('cached_prayer_longitude') as double?;
    } catch (_) {
      return null;
    }
  }

  static GeoCoordinates getCachedCoordinates({
    GeoCoordinates defaultValue = GeoCoordinates.cairo,
  }) {
    final lat = getCachedLatitude();
    final lng = getCachedLongitude();
    if (lat != null && lng != null) {
      return GeoCoordinates(lat, lng);
    }
    return defaultValue;
  }

  static void setCachedCoordinates(double latitude, double longitude) {
    try {
      prayersBox.put('cached_prayer_latitude', latitude);
      prayersBox.put('cached_prayer_longitude', longitude);
      prayersBox.put(
        'cached_location_timestamp',
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (_) {}
  }

  static int? getCachedLocationTimestamp() {
    try {
      return prayersBox.get('cached_location_timestamp') as int?;
    } catch (_) {
      return null;
    }
  }

  static void setCachedLocationTimestamp(int millis) {
    try {
      prayersBox.put('cached_location_timestamp', millis);
    } catch (_) {}
  }

  static String getCachedPrayerCityName({String defaultValue = ''}) {
    try {
      return prayersBox.get('cached_prayer_city_name', defaultValue: defaultValue) as String? ?? defaultValue;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setCachedPrayerCityName(String cityName) {
    try {
      prayersBox.put('cached_prayer_city_name', cityName);
    } catch (_) {}
  }

  // --------------------- Free Sebha Counter ---------------------
  static int getSebhaCounter({int defaultValue = 0}) {
    try {
      return prayersBox.get('free_sebha_counter', defaultValue: defaultValue)
              as int? ??
          defaultValue;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setSebhaCounter(int count) {
    try {
      prayersBox.put('free_sebha_counter', count);
    } catch (_) {}
  }

  // --------------------- Theme Mode ---------------------
  static AppThemeMode getThemeMode() {
    try {
      final saved = prayersBox.get('app_theme_mode') as String?;
      if (saved != null) {
        if (saved == AppThemeMode.dark.name) return AppThemeMode.dark;
        if (saved == AppThemeMode.amoled.name) return AppThemeMode.amoled;
        return AppThemeMode.light;
      }
      final isDark = prayersBox.get('is_dark_mode') as bool?;
      if (isDark == true) {
        return AppThemeMode.dark;
      }
      return AppThemeMode.light;
    } catch (_) {
      return AppThemeMode.light;
    }
  }

  static void setThemeMode(AppThemeMode mode) {
    try {
      prayersBox.put('app_theme_mode', mode.name);
      prayersBox.put('is_dark_mode', mode != AppThemeMode.light);
    } catch (_) {}
  }

  static bool getIsDarkMode({bool defaultValue = false}) {
    return getThemeMode() != AppThemeMode.light;
  }

  static void setIsDarkMode(bool isDark) {
    setThemeMode(isDark ? AppThemeMode.dark : AppThemeMode.light);
  }

  // --------------------- Liquid Glass ---------------------
  static const String _liquidGlassEnabledKey = 'liquid_glass_enabled';

  static bool resolveDefaultLiquidGlassEnabled({
    required bool isIOS,
    bool isMacOS = false,
    bool isWeb = false,
  }) => !isWeb && (isIOS || isMacOS);

  static bool getLiquidGlassEnabled() {
    final platformDefault = resolveDefaultLiquidGlassEnabled(
      isIOS: !kIsWeb && Platform.isIOS,
      isMacOS: !kIsWeb && Platform.isMacOS,
      isWeb: kIsWeb,
    );
    try {
      final saved = prayersBox.get(_liquidGlassEnabledKey);
      if (saved is bool) {
        return saved;
      }
      return platformDefault;
    } catch (_) {
      return platformDefault;
    }
  }

  static void setLiquidGlassEnabled(bool enabled) {
    try {
      prayersBox.put(_liquidGlassEnabledKey, enabled);
    } catch (_) {}
  }

  // --------------------- App Rating ---------------------
  static bool getHasRatedApp({bool defaultValue = false}) {
    try {
      return prayersBox.get('has_rated_app', defaultValue: defaultValue)
          as bool;
    } catch (_) {
      return defaultValue;
    }
  }

  static void setHasRatedApp(bool rated) {
    try {
      prayersBox.put('has_rated_app', rated);
    } catch (_) {}
  }

  static String? getLastRatePromptDate() {
    try {
      return prayersBox.get('last_rate_prompt_date') as String?;
    } catch (_) {
      return null;
    }
  }

  static void setLastRatePromptDate(String dateKey) {
    try {
      prayersBox.put('last_rate_prompt_date', dateKey);
    } catch (_) {}
  }

  // --------------------- Asr Madhab & Time Offsets ---------------------
  static AsrMadhab getAsrMadhab() {
    try {
      final saved = prayersBox.get('asr_madhab') as String?;
      if (saved == AsrMadhab.hanafi.name) return AsrMadhab.hanafi;
      return AsrMadhab.shafi;
    } catch (_) {
      return AsrMadhab.shafi;
    }
  }

  static void setAsrMadhab(AsrMadhab madhab) {
    try {
      prayersBox.put('asr_madhab', madhab.name);
    } catch (_) {}
  }

  static int getPrayerTimeOffset(String prayerName) {
    try {
      return (prayersBox.get('prayer_offset_$prayerName', defaultValue: 0)
              as int?) ??
          0;
    } catch (_) {
      return 0;
    }
  }

  static void setPrayerTimeOffset(String prayerName, int minutes) {
    try {
      prayersBox.put('prayer_offset_$prayerName', minutes.clamp(-30, 30));
    } catch (_) {}
  }

  static Map<String, int> getAllPrayerTimeOffsets() {
    const prayerNames = ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'];
    return {for (final p in prayerNames) p: getPrayerTimeOffset(p)};
  }

  static void resetAllPrayerTimeOffsets() {
    const prayerNames = ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha'];
    try {
      for (final p in prayerNames) {
        prayersBox.put('prayer_offset_$p', 0);
      }
    } catch (_) {}
  }

  static CalculationParameters getPrayerCalculationParameters(
    GeoCoordinates coords,
  ) {
    final offsets = getAllPrayerTimeOffsets();
    return CalculationParameters.forCoordinates(
      coords,
      madhab: getAsrMadhab(),
      adjustments: PrayerAdjustments(
        fajr: offsets['fajr'] ?? 0,
        dhuhr: offsets['dhuhr'] ?? 0,
        asr: offsets['asr'] ?? 0,
        maghrib: offsets['maghrib'] ?? 0,
        isha: offsets['isha'] ?? 0,
      ),
    );
  }

  // --------------------- Home Widget Showcase ---------------------
  static bool hasSeenHomeWidgetShowcase() {
    try {
      return prayersBox.get('has_seen_home_widget_showcase', defaultValue: false)
          as bool;
    } catch (_) {
      return false;
    }
  }

  static void setHasSeenHomeWidgetShowcase(bool seen) {
    try {
      prayersBox.put('has_seen_home_widget_showcase', seen);
    } catch (_) {}
  }

  static bool hasSeenAzanSettingsShowcase() {
    try {
      return prayersBox.get(
            'has_seen_azan_settings_showcase',
            defaultValue: false,
          )
          as bool;
    } catch (_) {
      return false;
    }
  }

  static void setHasSeenAzanSettingsShowcase(bool seen) {
    try {
      prayersBox.put('has_seen_azan_settings_showcase', seen);
    } catch (_) {}
  }
}
