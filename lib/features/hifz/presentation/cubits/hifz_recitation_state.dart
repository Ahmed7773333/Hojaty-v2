import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_download_progress.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_mistake.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_passage.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_word_ref.dart';

enum HifzRecitationStatus {
  initial,
  checkingModel,
  needsDownload,
  downloading,
  initializing,
  ready,
  listening,
  summary,
  failure,
}

/// Unified immutable state for Smart Recitation (`HifzRecitationSessionScreen`).
class HifzRecitationState extends Equatable {
  final HifzRecitationStatus status;
  final TilawaPassage? activePassage;
  final String trackerState;
  final TilawaWordRef? currentWord;
  final Set<String> reachedWords;
  final Map<String, TilawaMistake> activeMistakes;
  final bool isBlindMode;
  final bool pronunciationEnabled;
  final TilawaDownloadProgress? downloadProgress;
  final int cachedModelBytes;
  final bool isPermissionDenied;
  final String? errorMessage;

  const HifzRecitationState({
    this.status = HifzRecitationStatus.initial,
    this.activePassage,
    this.trackerState = 'acquiring',
    this.currentWord,
    this.reachedWords = const {},
    this.activeMistakes = const {},
    this.isBlindMode = true,
    this.pronunciationEnabled = false,
    this.downloadProgress,
    this.cachedModelBytes = 0,
    this.isPermissionDenied = false,
    this.errorMessage,
  });

  TilawaMistake? get latestMistake {
    if (activeMistakes.isEmpty) return null;
    return activeMistakes.values.last;
  }

  Map<String, int> get mistakeCountsByClass {
    final counts = <String, int>{};
    for (final mistake in activeMistakes.values) {
      counts[mistake.errorClass] = (counts[mistake.errorClass] ?? 0) + 1;
    }
    return counts;
  }

  bool isWordFlagged(TilawaWordRef ref) {
    for (final mistake in activeMistakes.values) {
      if (mistake.location == ref) return true;
    }
    return false;
  }

  HifzRecitationState copyWith({
    HifzRecitationStatus? status,
    TilawaPassage? activePassage,
    String? trackerState,
    TilawaWordRef? currentWord,
    bool clearCurrentWord = false,
    Set<String>? reachedWords,
    Map<String, TilawaMistake>? activeMistakes,
    bool? isBlindMode,
    bool? pronunciationEnabled,
    TilawaDownloadProgress? downloadProgress,
    bool clearDownloadProgress = false,
    int? cachedModelBytes,
    bool? isPermissionDenied,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HifzRecitationState(
      status: status ?? this.status,
      activePassage: activePassage ?? this.activePassage,
      trackerState: trackerState ?? this.trackerState,
      currentWord: clearCurrentWord ? null : (currentWord ?? this.currentWord),
      reachedWords: reachedWords ?? this.reachedWords,
      activeMistakes: activeMistakes ?? this.activeMistakes,
      isBlindMode: isBlindMode ?? this.isBlindMode,
      pronunciationEnabled: pronunciationEnabled ?? this.pronunciationEnabled,
      downloadProgress: clearDownloadProgress
          ? null
          : (downloadProgress ?? this.downloadProgress),
      cachedModelBytes: cachedModelBytes ?? this.cachedModelBytes,
      isPermissionDenied: isPermissionDenied ?? this.isPermissionDenied,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    activePassage,
    trackerState,
    currentWord,
    reachedWords,
    activeMistakes,
    isBlindMode,
    pronunciationEnabled,
    downloadProgress,
    cachedModelBytes,
    isPermissionDenied,
    errorMessage,
  ];
}

