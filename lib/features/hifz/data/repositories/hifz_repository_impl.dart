import 'package:hojaty/features/hifz/data/datasources/hifz_local_dao.dart';
import 'package:hojaty/features/hifz/data/datasources/hifz_surah_roads_loader.dart';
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
import 'package:hojaty/features/hifz/domain/repositories/hifz_repository.dart';

class HifzRepositoryImpl implements HifzRepository {
  final HifzLocalDao localDao;
  final HifzSurahRoadsLoader roadsLoader;

  const HifzRepositoryImpl({
    required this.localDao,
    required this.roadsLoader,
  });

  @override
  Stream<void> get onDataChanged => localDao.onDataChanged;

  @override
  Future<List<SurahRoad>> getAllSurahRoads({
    HifzPaceMode pace = HifzPaceMode.balanced,
  }) =>
      roadsLoader.loadAllRoads(pace: pace);

  @override
  Future<SurahRoad?> getSurahRoad(
    int surahId, {
    HifzPaceMode pace = HifzPaceMode.balanced,
  }) =>
      roadsLoader.loadSurahRoad(surahId, pace: pace);

  @override
  Future<void> setActiveSurahJourney(int surahId) =>
      localDao.setActiveSurahJourney(surahId);

  @override
  Future<int?> getActiveSurahId() => localDao.getActiveSurahId();

  @override
  Future<Map<int, DateTime>> getLastOpenedSurahs() =>
      localDao.getLastOpenedSurahs();

  @override
  Future<List<CompletedDayEntry>> getAllCompletedDays() =>
      localDao.getAllCompletedDays();

  @override
  Future<Map<int, CompletedDayEntry>> getCompletedDaysForSurah(int surahId) =>
      localDao.getCompletedDaysForSurah(surahId);

  @override
  Future<void> markDayCompleted({
    required int surahId,
    required int stationIndex,
    required int dayNumber,
    required int ayahCount,
    DateTime? now,
  }) =>
      localDao.markDayCompleted(
        surahId: surahId,
        stationIndex: stationIndex,
        dayNumber: dayNumber,
        ayahCount: ayahCount,
        now: now,
      );

  @override
  Future<void> unmarkDayCompleted({
    required int surahId,
    required int dayNumber,
  }) =>
      localDao.unmarkDayCompleted(surahId: surahId, dayNumber: dayNumber);

  @override
  Future<void> markStationCompleted({
    required int surahId,
    required int stationIndex,
    required List<int> dayNumbers,
    required int totalAyahCount,
    required bool markComplete,
    DateTime? now,
  }) =>
      localDao.markStationCompleted(
        surahId: surahId,
        stationIndex: stationIndex,
        dayNumbers: dayNumbers,
        totalAyahCount: totalAyahCount,
        markComplete: markComplete,
        now: now,
      );

  @override
  Future<void> recordDayReviewResult({
    required int surahId,
    required int dayNumber,
    required bool recalled,
    int ayahCount = 5,
    DateTime? now,
  }) =>
      localDao.recordDayReviewResult(
        surahId: surahId,
        dayNumber: dayNumber,
        recalled: recalled,
        ayahCount: ayahCount,
        now: now,
      );

  @override
  Future<List<DayRecording>> getRecordingsForDay({
    required int surahId,
    required int dayNumber,
  }) =>
      localDao.getRecordingsForDay(surahId: surahId, dayNumber: dayNumber);

  @override
  Future<Map<int, int>> getRecordingCountsForSurah(int surahId) =>
      localDao.getRecordingCountsForSurah(surahId);

  @override
  Future<DayRecording> insertRecording(DayRecording recording) =>
      localDao.insertRecording(recording);

  @override
  Future<void> deleteRecording(int id) => localDao.deleteRecording(id);

  @override
  Future<HifzReminderSettings> loadReminderSettings() =>
      localDao.loadReminderSettings();

  @override
  Future<void> saveReminderSettings(HifzReminderSettings settings) =>
      localDao.saveReminderSettings(settings);

  @override
  Future<void> logActivity({
    int? planId,
    required String dateYmd,
    int ayahsMemorizedDelta = 0,
    int ayahsReviewedDelta = 0,
    int listeningSecondsDelta = 0,
  }) =>
      localDao.logActivity(
        planId: planId,
        dateYmd: dateYmd,
        ayahsMemorizedDelta: ayahsMemorizedDelta,
        ayahsReviewedDelta: ayahsReviewedDelta,
        listeningSecondsDelta: listeningSecondsDelta,
      );

  @override
  Future<bool> hasActivityOnDate(DateTime date) =>
      localDao.hasActivityOnDate(date);

  @override
  Future<int> getStreakDays({DateTime? asOf}) =>
      localDao.getStreakDays(asOf: asOf);

  @override
  Future<int> getTotalCachedBytes() => localDao.getTotalCachedBytes();

  @override
  Future<List<SurahCacheSummary>> getCachedSurahSummaries() =>
      localDao.getCachedSurahSummaries();

  @override
  Future<HifzSessionConfig> loadSessionConfig() => localDao.loadSessionConfig();

  @override
  Future<void> saveSessionConfig(HifzSessionConfig config) =>
      localDao.saveSessionConfig(config);

  // Legacy Contracts
  @override
  Future<List<CuratedTrack>> getCuratedTracks() async => const <CuratedTrack>[];

  @override
  Future<HifzPlan?> getActivePlan() => localDao.getActivePlan();

  @override
  Future<List<HifzPlan>> getAllPlans() => localDao.getAllPlans();

  @override
  Future<HifzPlan> createPlan(HifzPlan plan, {bool setAsActive = true}) =>
      localDao.createPlan(plan, setAsActive: setAsActive);

  @override
  Future<void> setActivePlan(int planId) => localDao.setActivePlan(planId);

  @override
  Future<void> updatePlanProgress(int planId, int newCurrentGlobalAyah) =>
      localDao.updatePlanProgress(planId, newCurrentGlobalAyah);

  @override
  Future<void> deletePlan(int planId) => localDao.deletePlan(planId);

  @override
  Future<List<AyahMastery>> getDueReviews({DateTime? asOf}) =>
      localDao.getDueReviews(asOf: asOf);

  @override
  Future<AyahMastery?> getMastery(int globalAyahId) =>
      localDao.getMastery(globalAyahId);

  @override
  Future<void> upsertMastery(AyahMastery mastery) =>
      localDao.upsertMastery(mastery);

  @override
  Future<void> upsertMasteryBatch(List<AyahMastery> entries) =>
      localDao.upsertMasteryBatch(entries);
}
