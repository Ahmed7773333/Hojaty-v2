import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/local/user_hive_helper.dart';
import 'package:hojaty/features/hifz/data/datasources/audio_cache_manager.dart';
import 'package:hojaty/features/hifz/data/models/reciter_registry.dart';
import 'package:hojaty/features/hifz/domain/entities/completed_day_entry.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_pace_mode.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_reminder_settings.dart';
import 'package:hojaty/features/hifz/domain/entities/reciter.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_cache_summary.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_journey_summary.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_road.dart';
import 'package:hojaty/features/hifz/domain/repositories/hifz_repository.dart';
import 'package:hojaty/features/hifz/engine/hifz_notification_scheduler.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_state.dart';
import 'package:hojaty/features/quran/constants/quran_constants.dart';
import 'package:hojaty/features/radio/data/models/surah_audio_args.dart';
import 'package:hojaty/features/radio/services/radio_audio_player_service.dart';

class HifzHubCubit extends Cubit<HifzHubState> {
  final HifzRepository repository;
  final AudioCacheManager cacheManager;
  final HifzNotificationScheduler notificationScheduler;
  final RadioAudioPlayerService radioPlayerService;

  StreamSubscription<void>? _dataChangedSub;
  StreamSubscription<dynamic>? _radioStateSub;
  CancelToken? _surahDownloadCancel;

  HifzHubCubit({
    required this.repository,
    required this.cacheManager,
    required this.notificationScheduler,
    required this.radioPlayerService,
  }) : super(const HifzHubState()) {
    _dataChangedSub = repository.onDataChanged.listen((_) {
      unawaited(refresh());
    });
    _radioStateSub = radioPlayerService.playerStateStream.listen((playerState) {
      if (isClosed) return;
      final playingId =
          playerState.playing ? radioPlayerService.currentSurahId : null;
      if (playingId != state.playingFullSurahId || state.isLoadingFullSurah) {
        emit(
          state.copyWith(
            playingFullSurahId: playingId,
            clearPlayingFullSurah: playingId == null,
            isLoadingFullSurah: false,
          ),
        );
      }
    });
  }

  Future<void> load() async {
    emit(state.copyWith(status: HifzHubStatus.loading, clearError: true));
    await refresh();
  }

  Future<void> refresh() async {
    try {
      final reminderSettings = await repository.loadReminderSettings();
      final sessionConfig = await repository.loadSessionConfig();
      final results = await Future.wait<dynamic>([
        repository.getAllSurahRoads(pace: reminderSettings.paceMode),
        repository.getAllCompletedDays(),
        repository.getActiveSurahId(),
        repository.getLastOpenedSurahs(),
        repository.getStreakDays(),
        repository.getTotalCachedBytes(),
        repository.getCachedSurahSummaries(),
        repository.hasActivityOnDate(DateTime.now()),
      ]);

      if (isClosed) return;

      final roads = results[0] as List<SurahRoad>;
      final allCompleted = results[1] as List<CompletedDayEntry>;
      final activeSurahId = results[2] as int?;
      final lastOpenedMap = results[3] as Map<int, DateTime>;
      final streakDays = results[4] as int;
      final totalCachedBytes = results[5] as int;
      final cachedSummaries = results[6] as List<SurahCacheSummary>;
      final completedToday = results[7] as bool;

      final completedBySurah = <int, Map<int, CompletedDayEntry>>{};
      for (final entry in allCompleted) {
        completedBySurah.putIfAbsent(entry.surahId, () => {})[entry.dayNumber] =
            entry;
      }

      final summaries = <SurahJourneySummary>[
        for (final road in roads)
          SurahJourneySummary(
            surahId: road.surahId,
            road: road,
            completedDaysByNumber:
                completedBySurah[road.surahId] ?? const <int, CompletedDayEntry>{},
            isActive: road.surahId == activeSurahId,
            lastOpenedAt: lastOpenedMap[road.surahId],
          ),
      ];

      final nextState = state.copyWith(
        status: HifzHubStatus.success,
        surahs: summaries,
        activeSurahId: activeSurahId,
        clearActiveSurah: activeSurahId == null,
        streakDays: streakDays,
        reminderSettings: reminderSettings,
        selectedReciter: ReciterRegistry.byId(sessionConfig.reciterId),
        audioQuality: sessionConfig.audioQuality,
        totalCachedBytes: totalCachedBytes,
        cachedSurahSummaries: cachedSummaries,
        clearError: true,
      );
      emit(nextState);

      final isArabic = (UserHiveHelper.getUser()?.language ?? 'ar') == 'ar';
      final dueCount = nextState.allDueReviewsAsOf(DateTime.now()).length;
      unawaited(
        notificationScheduler.syncSchedules(
          settings: reminderSettings,
          activeSummary: nextState.activeSummary,
          totalDueReviewsCount: dueCount,
          completedToday: completedToday,
          streakDays: streakDays,
          isArabic: isArabic,
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: HifzHubStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void setSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void setFilter(HifzSurahFilter filter) {
    emit(state.copyWith(filter: filter));
  }

  Future<void> openSurahJourney(int surahId) async {
    await repository.setActiveSurahJourney(surahId);
  }

  Future<void> toggleDayCompleted({
    required int surahId,
    required int stationIndex,
    required int dayNumber,
    required int ayahCount,
  }) async {
    final summary = state.summaryForSurah(surahId);
    final alreadyDone =
        summary?.completedDaysByNumber.containsKey(dayNumber) ?? false;
    if (alreadyDone) {
      await repository.unmarkDayCompleted(
        surahId: surahId,
        dayNumber: dayNumber,
      );
    } else {
      await repository.markDayCompleted(
        surahId: surahId,
        stationIndex: stationIndex,
        dayNumber: dayNumber,
        ayahCount: ayahCount,
      );
    }
  }

  Future<void> toggleStationCompleted({
    required int surahId,
    required int stationIndex,
  }) async {
    final summary = state.summaryForSurah(surahId);
    final station = summary?.road.stationByIndex(stationIndex);
    if (summary == null || station == null) return;

    final completedInStation = summary.completedDaysInStation(stationIndex);
    final markComplete = completedInStation < station.totalDays;
    final dayNumbers = [for (final d in station.days) d.dayNumber];
    final totalAyahs = station.endAyah - station.startAyah + 1;

    await repository.markStationCompleted(
      surahId: surahId,
      stationIndex: stationIndex,
      dayNumbers: dayNumbers,
      totalAyahCount: totalAyahs,
      markComplete: markComplete,
    );
  }

  Future<void> markDayReviewed({
    required int surahId,
    required int dayNumber,
    required bool recalled,
  }) async {
    final day = state.summaryForSurah(surahId)?.road.dayByNumber(dayNumber);
    await repository.recordDayReviewResult(
      surahId: surahId,
      dayNumber: dayNumber,
      recalled: recalled,
      ayahCount: day?.ayahCount ?? 5,
    );
  }

  Future<void> updateReminderSettings(HifzReminderSettings settings) async {
    await repository.saveReminderSettings(settings);
  }

  Future<void> updatePaceMode(HifzPaceMode paceMode) async {
    final updated = state.reminderSettings.copyWith(paceMode: paceMode);
    await repository.saveReminderSettings(updated);
  }

  Future<void> setReciter(Reciter reciter) async {
    final current = await repository.loadSessionConfig();
    await repository.saveSessionConfig(current.copyWith(reciterId: reciter.id));
  }

  Future<void> toggleFullSurahPlayback(int surahId) async {
    final isCurrentlyPlaying =
        state.playingFullSurahId == surahId && radioPlayerService.isPlaying;
    if (isCurrentlyPlaying) {
      await radioPlayerService.pause();
      emit(state.copyWith(clearPlayingFullSurah: true, isLoadingFullSurah: false));
      return;
    }

    final surahInfo = QuranConstants.surahMap[surahId];
    if (surahInfo == null) return;
    final reciter = state.selectedReciter;
    final isArabic = (UserHiveHelper.getUser()?.language ?? 'ar') == 'ar';
    final reciterName = reciter.localizedName(isArabic);

    emit(state.copyWith(isLoadingFullSurah: true, clearError: true));
    try {
      await radioPlayerService.playSurahSequence(
        args: SurahAudioArgs(
          surahNumber: surahId,
          surahNameAr: surahInfo.name,
          surahNameEn: surahInfo.englishName,
          reciterName: reciterName,
          reciterLetter: reciterName.isNotEmpty ? reciterName[0] : 'ق',
          serverUrl: ReciterRegistry.fullSurahServerUrl(reciter),
          reciterId: reciter.id,
        ),
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            playingFullSurahId: surahId,
            isLoadingFullSurah: false,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoadingFullSurah: false,
            errorMessage: e.toString(),
          ),
        );
      }
    }
  }

  Future<void> downloadSurahForOffline({
    required Reciter reciter,
    required int surahId,
    required AudioQuality quality,
  }) async {
    _surahDownloadCancel?.cancel();
    final cancelToken = CancelToken();
    _surahDownloadCancel = cancelToken;

    emit(
      state.copyWith(
        downloadingSurahId: surahId,
        downloadingReciterId: reciter.id,
        surahDownloadProgress: 0.0,
        clearError: true,
      ),
    );

    try {
      await cacheManager.downloadSurah(
        reciter: reciter,
        surahId: surahId,
        quality: quality,
        cancelToken: cancelToken,
        onProgress: (completed, total) {
          if (isClosed) return;
          final progress = total > 0 ? (completed / total).clamp(0.0, 1.0) : 0.0;
          emit(state.copyWith(surahDownloadProgress: progress));
        },
      );
    } on DioException catch (e) {
      if (!CancelToken.isCancel(e) && !isClosed) {
        emit(state.copyWith(errorMessage: e.message ?? 'Download failed'));
      }
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(errorMessage: e.toString()));
      }
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            clearDownloadingSurah: true,
            surahDownloadProgress: 0.0,
          ),
        );
        await refresh();
      }
    }
  }

  void cancelSurahDownload() {
    _surahDownloadCancel?.cancel();
    _surahDownloadCancel = null;
    emit(
      state.copyWith(
        clearDownloadingSurah: true,
        surahDownloadProgress: 0.0,
      ),
    );
  }

  Future<void> clearTemporaryCache() async {
    await cacheManager.clearUnpinnedCache();
    await refresh();
  }

  Future<void> deleteSurahCache(String reciterId, int surahId) async {
    await cacheManager.deleteSurahCache(reciterId, surahId);
    await refresh();
  }

  @override
  Future<void> close() {
    _dataChangedSub?.cancel();
    _radioStateSub?.cancel();
    _surahDownloadCancel?.cancel();
    return super.close();
  }
}
