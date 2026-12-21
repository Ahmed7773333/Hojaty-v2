import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_checker_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_download_progress.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_exception.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_mistake.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_passage.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_policy.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_position_event.dart';
import 'package:hojaty/features/hifz/engine/hifz_audio_handler.dart';
import 'package:hojaty/features/hifz/engine/hifz_platform_channel.dart';
import 'package:hojaty/features/hifz/engine/hifz_recorder_service.dart';
import 'package:hojaty/features/hifz/engine/tilawa_engine.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_recitation_state.dart';
import 'package:hojaty/features/radio/services/radio_audio_player_service.dart';

/// Coordinates Tilawa model download, audio-session handoff, live tracking,
/// progressive blind reveal, and mistake lifecycle for a single day slice.
class HifzRecitationCubit extends Cubit<HifzRecitationState> {
  final TilawaEngine engine;
  final HifzAudioHandler audioHandler;
  final HifzRecorderService recorderService;
  final RadioAudioPlayerService radioPlayerService;

  StreamSubscription<TilawaEvent>? _eventsSub;
  StreamSubscription<TilawaDownloadProgress>? _progressSub;

  HifzRecitationCubit({
    required this.engine,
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

    emit(
      state.copyWith(
        status: HifzRecitationStatus.listening,
        trackerState: 'acquiring',
        clearCurrentWord: true,
        reachedWords: const {},
        activeMistakes: const {},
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
    await engine.stopSession();
    await HifzPlatformChannel.setWakelock(false);
    if (isClosed) return;
    emit(
      state.copyWith(
        status: showSummary
            ? HifzRecitationStatus.summary
            : HifzRecitationStatus.ready,
        clearError: true,
      ),
    );
  }

  void toggleBlindMode() {
    emit(state.copyWith(isBlindMode: !state.isBlindMode));
  }

  void togglePronunciationMode() {
    if (state.status == HifzRecitationStatus.listening) return;
    emit(state.copyWith(pronunciationEnabled: !state.pronunciationEnabled));
  }

  void resetForRetry() {
    emit(
      state.copyWith(
        status: HifzRecitationStatus.ready,
        trackerState: 'acquiring',
        clearCurrentWord: true,
        reachedWords: const {},
        activeMistakes: const {},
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
      } else if (event.shouldDismiss && nextMistakes.containsKey(event.id)) {
        nextMistakes.remove(event.id);
        emit(state.copyWith(activeMistakes: nextMistakes));
      }
    }
  }

  void _onEngineError(Object error) {
    if (isClosed) return;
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
    await engine.stopSession();
    await HifzPlatformChannel.setWakelock(false);
    return super.close();
  }
}

