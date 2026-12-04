import 'package:hojaty/features/hifz/domain/entities/ayah_mastery.dart';
import 'package:hojaty/features/hifz/domain/entities/completed_day_entry.dart';
import 'package:hojaty/features/hifz/domain/entities/curated_track.dart';
import 'package:hojaty/features/hifz/domain/entities/day_recording.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_pace_mode.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_plan.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_reminder_settings.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_session_config.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_cache_summary.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_road.dart';

/// Persistence and data contract for the Hifz 114-Surah memorization journey.
abstract class HifzRepository {
  Stream<void> get onDataChanged;

  // 114-Surah Roads
  Future<List<SurahRoad>> getAllSurahRoads({
    HifzPaceMode pace = HifzPaceMode.balanced,
  });
  Future<SurahRoad?> getSurahRoad(
    int surahId, {
    HifzPaceMode pace = HifzPaceMode.balanced,
  });

  // Surah Journeys & Day Progress
  Future<void> setActiveSurahJourney(int surahId);
  Future<int?> getActiveSurahId();
  Future<Map<int, DateTime>> getLastOpenedSurahs();
  Future<List<CompletedDayEntry>> getAllCompletedDays();
  Future<Map<int, CompletedDayEntry>> getCompletedDaysForSurah(int surahId);
  Future<void> markDayCompleted({
    required int surahId,
    required int stationIndex,
    required int dayNumber,
    required int ayahCount,
    DateTime? now,
  });
  Future<void> unmarkDayCompleted({
    required int surahId,
    required int dayNumber,
  });
  Future<void> markStationCompleted({
    required int surahId,
    required int stationIndex,
    required List<int> dayNumbers,
    required int totalAyahCount,
    required bool markComplete,
    DateTime? now,
  });
  Future<void> recordDayReviewResult({
    required int surahId,
    required int dayNumber,
    required bool recalled,
    int ayahCount = 5,
    DateTime? now,
  });

  // Voice Recordings ("تسجيلاتي")
  Future<List<DayRecording>> getRecordingsForDay({
    required int surahId,
    required int dayNumber,
  });
  Future<Map<int, int>> getRecordingCountsForSurah(int surahId);
  Future<DayRecording> insertRecording(DayRecording recording);
  Future<void> deleteRecording(int id);

  // Reminder & Pace Settings
  Future<HifzReminderSettings> loadReminderSettings();
  Future<void> saveReminderSettings(HifzReminderSettings settings);

  // Activity & Streaks
  Future<void> logActivity({
    int? planId,
    required String dateYmd,
    int ayahsMemorizedDelta = 0,
    int ayahsReviewedDelta = 0,
    int listeningSecondsDelta = 0,
  });
  Future<bool> hasActivityOnDate(DateTime date);
  Future<int> getStreakDays({DateTime? asOf});

  // Audio Cache Index
  Future<int> getTotalCachedBytes();
  Future<List<SurahCacheSummary>> getCachedSurahSummaries();

  // Session Config Preferences
  Future<HifzSessionConfig> loadSessionConfig();
  Future<void> saveSessionConfig(HifzSessionConfig config);

  // Legacy Contracts (maintained cleanly until deprecated studio removal)
  Future<List<CuratedTrack>> getCuratedTracks();
  Future<HifzPlan?> getActivePlan();
  Future<List<HifzPlan>> getAllPlans();
  Future<HifzPlan> createPlan(HifzPlan plan, {bool setAsActive = true});
  Future<void> setActivePlan(int planId);
  Future<void> updatePlanProgress(int planId, int newCurrentGlobalAyah);
  Future<void> deletePlan(int planId);
  Future<List<AyahMastery>> getDueReviews({DateTime? asOf});
  Future<void> upsertMastery(AyahMastery mastery);
  Future<void> upsertMasteryBatch(List<AyahMastery> entries);
  Future<AyahMastery?> getMastery(int globalAyahId);
}
