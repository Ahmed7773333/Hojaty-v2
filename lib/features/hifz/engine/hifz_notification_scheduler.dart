import 'package:hojaty/core/local/user_hive_helper.dart';
import 'package:hojaty/core/utils/local_notification_service.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_pace_mode.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_reminder_settings.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_journey_summary.dart';
import 'package:hojaty/features/homelayout/data/models/prayer_time_model.dart';
import 'package:hojaty/features/homelayout/data/models/prayers_helper.dart';
import 'package:hojaty/features/quran/constants/quran_constants.dart';

/// Coordinates Hifz daily wird, spaced review, and streak-saver notifications
/// over Hojaty's native [LocalNotificationService].
class HifzNotificationScheduler {
  const HifzNotificationScheduler();

  static const int dailyWirdAlarmId = 401;
  static const int dueReviewAlarmId = 402;
  static const int streakSaverAlarmId = 403;

  Future<void> syncSchedules({
    required HifzReminderSettings settings,
    required SurahJourneySummary? activeSummary,
    required int totalDueReviewsCount,
    required bool completedToday,
    required int streakDays,
    required bool isArabic,
  }) async {
    await LocalNotificationService.cancelHifzNotifications();
    final now = DateTime.now();

    if (settings.dailyReminderEnabled) {
      final nextTrigger = _resolveNextTriggerTime(
        now: now,
        settings: settings,
        skipToday: completedToday,
      );
      final surahId = activeSummary?.surahId ?? 2;
      final surahInfo = QuranConstants.surahMap[surahId];
      final surahName = isArabic
          ? (surahInfo?.name ?? 'البقرة')
          : (surahInfo?.englishName ?? 'Al-Baqarah');

      final nextDayNum = activeSummary?.nextUncompletedDay;
      final station = nextDayNum != null
          ? activeSummary?.road.stationForDay(nextDayNum)
          : null;
      final daySlice = nextDayNum != null
          ? activeSummary?.road.dayByNumber(nextDayNum)
          : null;

      final title = isArabic
          ? 'موعد وردك في سورة $surahName 📖'
          : 'Time for Surah $surahName Wird 📖';

      final String body;
      if (station != null && daySlice != null) {
        body = isArabic
            ? 'المحطة ${station.index} (${station.titleAr}) • اليوم ${daySlice.dayNumber}: الآيات ${daySlice.startAyah}–${daySlice.endAyah}'
            : 'Station ${station.index} (${station.titleEn}) • Day ${daySlice.dayNumber}: Ayahs ${daySlice.startAyah}–${daySlice.endAyah}';
      } else {
        body = isArabic
            ? 'حافظ على وردك اليومي لتثبيت حفظك ورفع نسبة الثبات.'
            : 'Keep up your daily memorization wird to strengthen retention.';
      }

      await LocalNotificationService.scheduleHifzNotification(
        id: dailyWirdAlarmId,
        triggerTime: nextTrigger,
        title: title,
        body: body,
        surahId: surahId,
      );
    }

    if (settings.reviewAlertEnabled && totalDueReviewsCount > 0) {
      final reviewTime = _resolveReviewAlertTime(now: now, settings: settings);
      final title = isArabic
          ? 'مراجعة اليوم جاهزة 🎯'
          : 'Today\'s Review is Ready 🎯';
      final body = isArabic
          ? 'لديك $totalDueReviewsCount ورد مستحق للمراجعة اليوم لتثبيت الحفظ.'
          : 'You have $totalDueReviewsCount due memorization review(s) today.';

      await LocalNotificationService.scheduleHifzNotification(
        id: dueReviewAlarmId,
        triggerTime: reviewTime,
        title: title,
        body: body,
        surahId: activeSummary?.surahId ?? 0,
      );
    }

    if (settings.streakSaverEnabled && !completedToday && streakDays > 0) {
      final evening = DateTime(now.year, now.month, now.day, 21, 30);
      if (evening.isAfter(now)) {
        final title = isArabic
            ? 'حافظ على سلسلتك 🔥'
            : 'Keep Your Streak Alive 🔥';
        final body = isArabic
            ? 'سلسلتك وصلت إلى $streakDays أيام — دقائق قليلة تكفي لإتمام ورد اليوم!'
            : 'You are on a $streakDays-day streak — a few minutes completes today\'s wird!';

        await LocalNotificationService.scheduleHifzNotification(
          id: streakSaverAlarmId,
          triggerTime: evening,
          title: title,
          body: body,
          surahId: activeSummary?.surahId ?? 0,
        );
      }
    }
  }

  DateTime _resolveNextTriggerTime({
    required DateTime now,
    required HifzReminderSettings settings,
    required bool skipToday,
  }) {
    final todayBase = DateTime(now.year, now.month, now.day);
    final tomorrowBase = todayBase.add(const Duration(days: 1));
    final candidateToday = _timeForDate(todayBase, settings);
    if (!skipToday && candidateToday.isAfter(now)) {
      return candidateToday;
    }
    return _timeForDate(tomorrowBase, settings);
  }

  DateTime _resolveReviewAlertTime({
    required DateTime now,
    required HifzReminderSettings settings,
  }) {
    final todayNoon = DateTime(now.year, now.month, now.day, 13, 30);
    if (todayNoon.isAfter(now)) return todayNoon;
    final evening = DateTime(
      now.year,
      now.month,
      now.day,
      settings.reminderHour,
      settings.reminderMinute,
    );
    if (evening.isAfter(now)) return evening;
    return DateTime(now.year, now.month, now.day + 1, 10);
  }

  DateTime _timeForDate(DateTime date, HifzReminderSettings settings) {
    if (settings.reminderMode == HifzReminderMode.fixedTime) {
      return DateTime(
        date.year,
        date.month,
        date.day,
        settings.reminderHour,
        settings.reminderMinute,
      );
    }

    try {
      final coords = UserHiveHelper.getCachedCoordinates();
      final helper = PrayersHelper(
        coordinates: coords,
        parameters: UserHiveHelper.getPrayerCalculationParameters(coords),
      );
      final times = helper.getPrayerDateTimes(date);
      switch (settings.reminderMode) {
        case HifzReminderMode.afterFajr:
          return times[PrayerType.fajr]!.add(const Duration(minutes: 20));
        case HifzReminderMode.afterMaghrib:
          return times[PrayerType.maghrib]!.add(const Duration(minutes: 20));
        case HifzReminderMode.afterIsha:
          return times[PrayerType.isha]!.add(const Duration(minutes: 20));
        case HifzReminderMode.fixedTime:
          break;
      }
    } catch (_) {
      // Fall back to configured clock time if coordinates are unavailable.
    }

    return DateTime(
      date.year,
      date.month,
      date.day,
      settings.reminderHour,
      settings.reminderMinute,
    );
  }
}

