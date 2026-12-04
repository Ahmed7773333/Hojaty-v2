import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/features/hifz/data/datasources/audio_cache_manager.dart';
import 'package:hojaty/features/hifz/data/datasources/hifz_quran_text_resolver.dart';
import 'package:hojaty/features/hifz/data/models/reciter_registry.dart';
import 'package:hojaty/features/hifz/domain/entities/day_recording.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';
import 'package:hojaty/features/hifz/domain/entities/station_road.dart';
import 'package:hojaty/features/hifz/domain/repositories/hifz_repository.dart';
import 'package:hojaty/features/hifz/engine/hifz_audio_handler.dart';
import 'package:hojaty/features/hifz/engine/hifz_platform_channel.dart';
import 'package:hojaty/features/hifz/engine/hifz_recorder_service.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_station_state.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

/// Manages live playback, loop repetition, self-test masking, and voice recordings
/// inside a single Station (`HifzStationScreen`).
class HifzStationCubit extends Cubit<HifzStationState> {
  static const List<int> repeatCycle = <int>[1, 3, 5, -1];

  final HifzRepository repository;
  final HifzQuranTextResolver textResolver;
  final AudioCacheManager cacheManager;
  final HifzAudioHandler audioHandler;
  final HifzRecorderService recorderService;

  StreamSubscription<ProcessingState>? _audioCompleteSub;
  StreamSubscription<PlayerState>? _recPlayerSub;
  List<HifzAyahContent> _activeQueue = const [];
  int _queueIndex = 0;
  int _currentRepeat = 1;
  bool _isAdvancing = false;

  HifzStationCubit({
    required this.repository,
    required this.textResolver,
    required this.cacheManager,
    required this.audioHandler,
    required this.recorderService,
  }) : super(const HifzStationState()) {
    _audioCompleteSub = audioHandler.processingStateStream.listen((procState) {
      if (procState == ProcessingState.completed && state.isAudioPlaying) {
        unawaited(_advancePlayback());
      }
    });
    _recPlayerSub = recorderService.playerStateStream.listen((playerState) {
      if (isClosed) return;
      if (!playerState.playing ||
          playerState.processingState == ProcessingState.completed) {
        if (state.playingRecordingPath != null) {
          emit(state.copyWith(clearPlayingRecording: true));
        }
      }
    });
  }

  Stream<double> get amplitudeStream => recorderService.amplitudeStream;
  Stream<Duration> get elapsedStream => recorderService.elapsedStream;

  Future<void> loadStation({
    required int surahId,
    required StationRoad station,
    int? initialDayNumber,
  }) async {
    emit(
      state.copyWith(
        status: HifzStationStatus.loading,
        surahId: surahId,
        station: station,
        clearError: true,
      ),
    );
    try {
      final ayahsByDay = <int, List<HifzAyahContent>>{};
      final recordingsByDay = <int, List<DayRecording>>{};
      int initialDayIdx = 0;

      for (int i = 0; i < station.days.length; i++) {
        final day = station.days[i];
        if (initialDayNumber != null && day.dayNumber == initialDayNumber) {
          initialDayIdx = i;
        }
        ayahsByDay[day.dayNumber] = await textResolver.resolveSurahRange(
          surahId: surahId,
          startAyah: day.startAyah,
          endAyah: day.endAyah,
        );
        recordingsByDay[day.dayNumber] = await repository.getRecordingsForDay(
          surahId: surahId,
          dayNumber: day.dayNumber,
        );
      }

      if (isClosed) return;
      emit(
        state.copyWith(
          status: HifzStationStatus.success,
          ayahsByDay: ayahsByDay,
          recordingsByDay: recordingsByDay,
          selectedMushafDayIndex: initialDayIdx,
          clearError: true,
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: HifzStationStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void setTabIndex(int index) {
    emit(state.copyWith(selectedTabIndex: index));
  }

  void setMushafDayIndex(int index) {
    final total = state.station?.days.length ?? 0;
    if (total == 0) return;
    emit(state.copyWith(selectedMushafDayIndex: index.clamp(0, total - 1)));
  }

  void cycleRepeatMode() {
    final idx = repeatCycle.indexOf(state.repeatCount);
    final next = repeatCycle[(idx + 1) % repeatCycle.length];
    emit(state.copyWith(repeatCount: next));
  }

  void toggleHideDay(int dayNumber) {
    final nextHidden = Set<int>.from(state.hiddenDays);
    if (nextHidden.contains(dayNumber)) {
      nextHidden.remove(dayNumber);
    } else {
      nextHidden.add(dayNumber);
    }
    emit(state.copyWith(hiddenDays: nextHidden, revealedGlobalAyahs: const {}));
  }

  void toggleRevealAyah(int globalAyahId) {
    final next = Set<int>.from(state.revealedGlobalAyahs);
    if (next.contains(globalAyahId)) {
      next.remove(globalAyahId);
    } else {
      next.add(globalAyahId);
    }
    emit(state.copyWith(revealedGlobalAyahs: next));
  }

  Future<void> togglePlayDay(int dayNumber, {required bool isArabic}) async {
    if (state.playingDayNumber == dayNumber && state.isAudioPlaying) {
      await stopAudio();
      return;
    }

    final ayahs = state.ayahsByDay[dayNumber] ?? const <HifzAyahContent>[];
    if (ayahs.isEmpty) return;

    await recorderService.stopPlayback();
    _activeQueue = ayahs;
    _queueIndex = 0;
    _currentRepeat = 1;

    emit(
      state.copyWith(
        playingDayNumber: dayNumber,
        activeGlobalAyahId: ayahs.first.globalAyahId,
        isAudioLoading: true,
        isAudioPlaying: true,
        clearPlayingRecording: true,
        clearError: true,
      ),
    );
    await HifzPlatformChannel.setWakelock(true);
    await _playCurrentQueueItem(isArabic: isArabic);
  }

  Future<void> playSingleAyah(
    HifzAyahContent ayah, {
    required int dayNumber,
    required bool isArabic,
  }) async {
    await recorderService.stopPlayback();
    _activeQueue = <HifzAyahContent>[ayah];
    _queueIndex = 0;
    _currentRepeat = 1;

    emit(
      state.copyWith(
        playingDayNumber: dayNumber,
        activeGlobalAyahId: ayah.globalAyahId,
        isAudioLoading: true,
        isAudioPlaying: true,
        clearPlayingRecording: true,
        clearError: true,
      ),
    );
    await HifzPlatformChannel.setWakelock(true);
    await _playCurrentQueueItem(isArabic: isArabic);
  }

  Future<void> stopAudio() async {
    _activeQueue = const [];
    _queueIndex = 0;
    await audioHandler.stop();
    await HifzPlatformChannel.setWakelock(false);
    if (!isClosed) {
      emit(
        state.copyWith(
          clearPlayingDay: true,
          clearActiveAyah: true,
          isAudioLoading: false,
          isAudioPlaying: false,
        ),
      );
    }
  }

  Future<void> _playCurrentQueueItem({required bool isArabic}) async {
    if (_queueIndex < 0 || _queueIndex >= _activeQueue.length) {
      await stopAudio();
      return;
    }

    final ayah = _activeQueue[_queueIndex];
    final config = await repository.loadSessionConfig();
    final reciter = ReciterRegistry.byId(config.reciterId);

    try {
      await audioHandler.ensureInitialized();
      final localPath = await cacheManager.getOrDownload(
        reciter: reciter,
        surah: ayah.surahId,
        ayah: ayah.ayahNumber,
        quality: config.audioQuality,
      );

      if (isClosed || !state.isAudioPlaying) return;

      emit(
        state.copyWith(
          activeGlobalAyahId: ayah.globalAyahId,
          isAudioLoading: false,
        ),
      );

      final title = isArabic
          ? 'سورة ${ayah.surahNameAr} — آية ${ayah.ayahNumber}'
          : 'Surah ${ayah.surahNameEn} — Ayah ${ayah.ayahNumber}';
      final artist = '${reciter.localizedName(isArabic)} • حجتي';

      await audioHandler.playLocalAyah(
        filePath: localPath,
        mediaItem: MediaItem(
          id: '${reciter.id}_${ayah.surahId}_${ayah.ayahNumber}',
          title: title,
          artist: artist,
        ),
        speed: config.playbackSpeed,
      );

      // Sliding prefetch of next ayah in queue
      if (_queueIndex + 1 < _activeQueue.length) {
        final next = _activeQueue[_queueIndex + 1];
        unawaited(
          cacheManager.prefetchWindow(
            reciter: reciter,
            quality: config.audioQuality,
            globalAyahIds: [next.globalAyahId],
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            isAudioLoading: false,
            isAudioPlaying: false,
            errorMessage: e.toString(),
          ),
        );
      }
    }
  }

  Future<void> _advancePlayback() async {
    if (_isAdvancing || _activeQueue.isEmpty) return;
    _isAdvancing = true;
    try {
      final repeatTarget = state.repeatCount;
      if (_queueIndex + 1 < _activeQueue.length) {
        _queueIndex++;
        await _playCurrentQueueItem(isArabic: true);
      } else if (repeatTarget == -1 || _currentRepeat < repeatTarget) {
        _currentRepeat++;
        _queueIndex = 0;
        await _playCurrentQueueItem(isArabic: true);
      } else {
        await stopAudio();
      }
    } finally {
      _isAdvancing = false;
    }
  }

  // ---------------------------------------------------------------------------
  // Voice Self-Recordings ("تسجيلاتي")
  // ---------------------------------------------------------------------------

  Future<bool> startRecordingForDay(int dayNumber) async {
    await stopAudio();
    final started = await recorderService.startRecording(
      surahId: state.surahId,
      dayNumber: dayNumber,
    );
    if (!started) return false;
    if (!isClosed) {
      emit(
        state.copyWith(
          isRecording: true,
          recordingDayNumber: dayNumber,
          clearPlayingRecording: true,
        ),
      );
    }
    return true;
  }

  Future<void> stopRecordingForDay() async {
    final dayNumber = state.recordingDayNumber;
    final clip = await recorderService.stopRecording();
    if (clip != null && dayNumber != null) {
      await repository.insertRecording(
        DayRecording(
          surahId: state.surahId,
          dayNumber: dayNumber,
          filePath: clip.filePath,
          durationMs: clip.durationMs,
          createdAt: DateTime.now(),
        ),
      );
      final updated = await repository.getRecordingsForDay(
        surahId: state.surahId,
        dayNumber: dayNumber,
      );
      final nextMap = Map<int, List<DayRecording>>.from(state.recordingsByDay)
        ..[dayNumber] = updated;
      if (!isClosed) {
        emit(
          state.copyWith(
            isRecording: false,
            clearRecordingDay: true,
            recordingsByDay: nextMap,
          ),
        );
      }
      return;
    }
    if (!isClosed) {
      emit(state.copyWith(isRecording: false, clearRecordingDay: true));
    }
  }

  Future<void> toggleRecordingPlayback(String filePath) async {
    await stopAudio();
    if (state.playingRecordingPath == filePath) {
      await recorderService.stopPlayback();
      emit(state.copyWith(clearPlayingRecording: true));
      return;
    }
    emit(state.copyWith(playingRecordingPath: filePath));
    await recorderService.togglePlayback(filePath);
  }

  Future<void> deleteRecording(DayRecording recording) async {
    if (recording.id == null) return;
    await recorderService.deleteLocalFile(recording.filePath);
    await repository.deleteRecording(recording.id!);
    final updated = await repository.getRecordingsForDay(
      surahId: state.surahId,
      dayNumber: recording.dayNumber,
    );
    final nextMap = Map<int, List<DayRecording>>.from(state.recordingsByDay)
      ..[recording.dayNumber] = updated;
    if (!isClosed) {
      emit(
        state.copyWith(
          recordingsByDay: nextMap,
          clearPlayingRecording:
              state.playingRecordingPath == recording.filePath,
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _audioCompleteSub?.cancel();
    await _recPlayerSub?.cancel();
    await audioHandler.stop();
    await recorderService.stopPlayback();
    await HifzPlatformChannel.setWakelock(false);
    return super.close();
  }
}

