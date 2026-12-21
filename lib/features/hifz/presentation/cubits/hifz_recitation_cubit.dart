import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/features/hifz/data/datasources/audio_cache_manager.dart';
import 'package:hojaty/features/hifz/data/models/reciter_registry.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_checker_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_download_progress.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_exception.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_mistake.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_passage.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_policy.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_position_event.dart';
import 'package:hojaty/features/hifz/domain/repositories/hifz_repository.dart';
import 'package:hojaty/features/hifz/engine/hifz_audio_handler.dart';
import 'package:hojaty/features/hifz/engine/hifz_platform_channel.dart';
import 'package:hojaty/features/hifz/engine/hifz_recorder_service.dart';
import 'package:hojaty/features/hifz/engine/tilawa_engine.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_recitation_state.dart';
import 'package:hojaty/features/radio/services/radio_audio_player_service.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

/// Coordinates Tilawa model download, audio-session handoff, live tracking,
/// progressive blind reveal, mistake lifecycle, self-corrections, and ayah
/// playback from the summary report.
class HifzRecitationCubit extends Cubit<HifzRecitationState> {
  final TilawaEngine engine;
  final HifzRepository repository;
  final AudioCacheManager cacheManager;
  final HifzAudioHandler audioHandler;
  final HifzRecorderService recorderService;
  final RadioAudioPlayerService radioPlayerService;

  StreamSubscription<TilawaEvent>? _eventsSub;
  StreamSubscription<TilawaDownloadProgress>? _progressSub;
  StreamSubscription<ProcessingState>? _audioCompleteSub;
  DateTime? _sessionStartedAt;

  HifzRecitationCubit({
    required this.engine,
    required this.repository,
    required this.cacheManager,
    required this.audioHandler,
    required this.recorderService,
    required this.radioPlayerService,
  }) : super(const HifzRecitationState()) {
    _eventsSub = engine.events.listen(
      _onEngineEvent,
      onError: _onEngineError,
    );
    _progressSub = engine.progressStream.listen(
      _onDownloadProgress,
      onError: _onEngineError,
    );
    _audioCompleteSub = audioHandler.processingStateStream.listen((procState) {
      if (isClosed) return;
      if (procState == ProcessingState.completed &&
          state.playingAyahNumber != null) {
        emit(
          state.copyWith(clearPlayingAyah: true, isPlayingAyahLoading: false),
        );
      }
    });
  }

  Future<void> prepareForPassage(TilawaPassage passage) async {
    emit(
      state.copyWith(
        status: HifzRecitationStatus.checkingModel,
        activePassage: passage,
        isPermissionDenied: false,
        clearError: true,
      ),
    );
    try {
      final status = await engine.checkModelStatus();
      if (isClosed) return;
      if (!status.isAvailable) {
        emit(
          state.copyWith(
            status: HifzRecitationStatus.failure,
            errorMessage: 'unavailable',
          ),
        );
        return;
      }
      if (status.isInitialized) {
        emit(
          state.copyWith(
            status: HifzRecitationStatus.ready,
            cachedModelBytes: status.cachedBytes,
            clearDownloadProgress: true,
          ),
        );
        return;
      }
      if (status.isDownloaded) {
        emit(
          state.copyWith(
            status: HifzRecitationStatus.initializing,
            cachedModelBytes: status.cachedBytes,
            clearError: true,
          ),
        );
        await engine.initialize(enablePronunciation: true);
        if (isClosed) return;
        emit(state.copyWith(status: HifzRecitationStatus.ready));
        return;
      }
      emit(
        state.copyWith(
          status: HifzRecitationStatus.needsDownload,
          cachedModelBytes: 0,
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: HifzRecitationStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> downloadAndStart() async {
    final passage = state.activePassage;
    if (passage == null) return;
    emit(
      state.copyWith(
        status: HifzRecitationStatus.downloading,
        clearError: true,
      ),
    );
    try {
      await engine.initialize(enablePronunciation: true);
      if (isClosed) return;
      final modelStatus = await engine.checkModelStatus();
      if (isClosed) return;
      emit(
        state.copyWith(
          status: HifzRecitationStatus.ready,
          cachedModelBytes: modelStatus.cachedBytes,
          clearDownloadProgress: true,
        ),
      );
      await startSession();
    } catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: HifzRecitationStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> startSession() async {
    final passage = state.activePassage;
    if (passage == null) return;

    await _releaseCompetingAudio();
    await HifzPlatformChannel.setWakelock(true);
    _sessionStartedAt = DateTime.now();

    emit(
      state.copyWith(
        status: HifzRecitationStatus.listening,
        trackerState: 'acquiring',
        clearCurrentWord: true,
        reachedWords: const {},
        activeMistakes: const {},
        selfCorrectedMistakes: const [],
        sessionDurationSeconds: 0,
        clearPlayingAyah: true,
        isPlayingAyahLoading: false,
        isPermissionDenied: false,
        clearError: true,
      ),
    );

    try {
      await engine.startMemorization(
        passage: passage,
        policy: TilawaPolicy(
          pronunciationEnabled: state.pronunciationEnabled,
        ),
      );
    } on TilawaException catch (e) {
      _sessionStartedAt = null;
      await HifzPlatformChannel.setWakelock(false);
      if (isClosed) return;
      emit(
        state.copyWith(
          status: HifzRecitationStatus.failure,
          isPermissionDenied: e.isPermissionDenied,
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      _sessionStartedAt = null;
      await HifzPlatformChannel.setWakelock(false);
      if (isClosed) return;
      emit(
        state.copyWith(
          status: HifzRecitationStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> stopSession({bool showSummary = true}) async {
    final elapsedSeconds = _sessionStartedAt != null
        ? DateTime.now().difference(_sessionStartedAt!).inSeconds
        : state.sessionDurationSeconds;
    _sessionStartedAt = null;

    await engine.stopSession();
    await HifzPlatformChannel.setWakelock(false);
    if (isClosed) return;
    emit(
      state.copyWith(
        status: showSummary
            ? HifzRecitationStatus.summary
            : HifzRecitationStatus.ready,
        sessionDurationSeconds: elapsedSeconds,
        clearError: true,
      ),
    );
  }

  Future<void> togglePlayAyah(
    HifzAyahContent ayah, {
    required bool isArabic,
  }) async {
    if (state.playingAyahNumber == ayah.ayahNumber) {
      await stopAyahPlayback();
      return;
    }

    emit(
      state.copyWith(
        playingAyahNumber: ayah.ayahNumber,
        isPlayingAyahLoading: true,
      ),
    );

    try {
      final config = await repository.loadSessionConfig();
      final reciter = ReciterRegistry.byId(config.reciterId);
      await audioHandler.ensureInitialized();
      final localPath = await cacheManager.getOrDownload(
        reciter: reciter,
        surah: ayah.surahId,
        ayah: ayah.ayahNumber,
        quality: config.audioQuality,
      );
      if (isClosed || state.playingAyahNumber != ayah.ayahNumber) return;

      emit(state.copyWith(isPlayingAyahLoading: false));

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
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(clearPlayingAyah: true, isPlayingAyahLoading: false),
      );
    }
  }

  Future<void> stopAyahPlayback() async {
    try {
      await audioHandler.stop();
    } catch (_) {}
    if (!isClosed) {
      emit(
        state.copyWith(clearPlayingAyah: true, isPlayingAyahLoading: false),
      );
    }
  }

  void toggleBlindMode() {
    emit(state.copyWith(isBlindMode: !state.isBlindMode));
  }

  void togglePronunciationMode() {
    if (state.status == HifzRecitationStatus.listening) return;
    emit(state.copyWith(pronunciationEnabled: !state.pronunciationEnabled));
  }

  void resetForRetry() {
    unawaited(stopAyahPlayback());
    _sessionStartedAt = null;
    emit(
      state.copyWith(
        status: HifzRecitationStatus.ready,
        trackerState: 'acquiring',
        clearCurrentWord: true,
        reachedWords: const {},
        activeMistakes: const {},
        selfCorrectedMistakes: const [],
        sessionDurationSeconds: 0,
        clearError: true,
      ),
    );
  }

  void _onDownloadProgress(TilawaDownloadProgress progress) {
    if (isClosed) return;
    final nextStatus = progress.stage == TilawaDownloadStage.warmup
        ? HifzRecitationStatus.initializing
        : HifzRecitationStatus.downloading;
    emit(
      state.copyWith(
        status: state.status == HifzRecitationStatus.ready
            ? state.status
            : nextStatus,
        downloadProgress: progress,
      ),
    );
  }

  void _onEngineEvent(TilawaEvent event) {
    if (isClosed) return;
    if (event is TilawaPositionEvent) {
      final observed = event.bestObservedWord;
      final nextReached = Set<String>.from(state.reachedWords);
      if (observed != null) {
        nextReached.add(observed.key);
      }
      emit(
        state.copyWith(
          trackerState: event.state,
          currentWord: observed,
          reachedWords: nextReached,
        ),
      );
      return;
    }

    if (event is TilawaCheckerEvent) {
      final nextMistakes = Map<String, TilawaMistake>.from(state.activeMistakes);
      if (event.shouldDisplay) {
        nextMistakes[event.id] = TilawaMistake.fromCheckerEvent(event);
        emit(state.copyWith(activeMistakes: nextMistakes));
      } else if (event.shouldDismiss) {
        final removed = nextMistakes.remove(event.id);
        final nextCorrected = List<TilawaMistake>.from(
          state.selfCorrectedMistakes,
        );
        if (event.state == 'resolved' &&
            removed != null &&
            !nextCorrected.any((m) => m.id == event.id)) {
          nextCorrected.add(removed);
        }
        emit(
          state.copyWith(
            activeMistakes: nextMistakes,
            selfCorrectedMistakes: nextCorrected,
          ),
        );
      }
    }
  }

  void _onEngineError(Object error) {
    if (isClosed) return;
    _sessionStartedAt = null;
    unawaited(HifzPlatformChannel.setWakelock(false));
    final isDenied = error is TilawaException && error.isPermissionDenied;
    emit(
      state.copyWith(
        status: HifzRecitationStatus.failure,
        isPermissionDenied: isDenied,
        errorMessage: error.toString(),
      ),
    );
  }

  Future<void> _releaseCompetingAudio() async {
    try {
      await audioHandler.stop();
    } catch (_) {}
    try {
      await recorderService.stopPlayback();
      if (recorderService.isRecording) {
        await recorderService.stopRecording();
      }
    } catch (_) {}
    try {
      if (radioPlayerService.isPlaying) {
        await radioPlayerService.pause();
      }
    } catch (_) {}
  }

  @override
  Future<void> close() async {
    await _eventsSub?.cancel();
    await _progressSub?.cancel();
    await _audioCompleteSub?.cancel();
    await engine.stopSession();
    try {
      await audioHandler.stop();
    } catch (_) {}
    await HifzPlatformChannel.setWakelock(false);
    return super.close();
  }
}
