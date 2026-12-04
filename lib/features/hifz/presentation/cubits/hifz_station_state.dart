import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/domain/entities/day_recording.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';
import 'package:hojaty/features/hifz/domain/entities/station_road.dart';

enum HifzStationStatus { initial, loading, success, failure }

/// Clean unified immutable state for the 3-tab Station screen (`الآيات | المصحف | الأيام`).
class HifzStationState extends Equatable {
  final HifzStationStatus status;
  final int surahId;
  final StationRoad? station;
  final Map<int, List<HifzAyahContent>> ayahsByDay;
  final int selectedTabIndex;
  final int selectedMushafDayIndex;
  final int? playingDayNumber;
  final int? activeGlobalAyahId;
  final bool isAudioLoading;
  final bool isAudioPlaying;
  final int repeatCount;
  final Set<int> hiddenDays;
  final Set<int> revealedGlobalAyahs;
  final Map<int, List<DayRecording>> recordingsByDay;
  final bool isRecording;
  final int? recordingDayNumber;
  final String? playingRecordingPath;
  final String? errorMessage;

  const HifzStationState({
    this.status = HifzStationStatus.initial,
    this.surahId = 2,
    this.station,
    this.ayahsByDay = const {},
    this.selectedTabIndex = 0,
    this.selectedMushafDayIndex = 0,
    this.playingDayNumber,
    this.activeGlobalAyahId,
    this.isAudioLoading = false,
    this.isAudioPlaying = false,
    this.repeatCount = 1,
    this.hiddenDays = const {},
    this.revealedGlobalAyahs = const {},
    this.recordingsByDay = const {},
    this.isRecording = false,
    this.recordingDayNumber,
    this.playingRecordingPath,
    this.errorMessage,
  });

  int recordingCountForDay(int dayNumber) =>
      recordingsByDay[dayNumber]?.length ?? 0;

  HifzStationState copyWith({
    HifzStationStatus? status,
    int? surahId,
    StationRoad? station,
    Map<int, List<HifzAyahContent>>? ayahsByDay,
    int? selectedTabIndex,
    int? selectedMushafDayIndex,
    int? playingDayNumber,
    bool clearPlayingDay = false,
    int? activeGlobalAyahId,
    bool clearActiveAyah = false,
    bool? isAudioLoading,
    bool? isAudioPlaying,
    int? repeatCount,
    Set<int>? hiddenDays,
    Set<int>? revealedGlobalAyahs,
    Map<int, List<DayRecording>>? recordingsByDay,
    bool? isRecording,
    int? recordingDayNumber,
    bool clearRecordingDay = false,
    String? playingRecordingPath,
    bool clearPlayingRecording = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HifzStationState(
      status: status ?? this.status,
      surahId: surahId ?? this.surahId,
      station: station ?? this.station,
      ayahsByDay: ayahsByDay ?? this.ayahsByDay,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      selectedMushafDayIndex:
          selectedMushafDayIndex ?? this.selectedMushafDayIndex,
      playingDayNumber: clearPlayingDay
          ? null
          : (playingDayNumber ?? this.playingDayNumber),
      activeGlobalAyahId: clearActiveAyah
          ? null
          : (activeGlobalAyahId ?? this.activeGlobalAyahId),
      isAudioLoading: isAudioLoading ?? this.isAudioLoading,
      isAudioPlaying: isAudioPlaying ?? this.isAudioPlaying,
      repeatCount: repeatCount ?? this.repeatCount,
      hiddenDays: hiddenDays ?? this.hiddenDays,
      revealedGlobalAyahs: revealedGlobalAyahs ?? this.revealedGlobalAyahs,
      recordingsByDay: recordingsByDay ?? this.recordingsByDay,
      isRecording: isRecording ?? this.isRecording,
      recordingDayNumber: clearRecordingDay
          ? null
          : (recordingDayNumber ?? this.recordingDayNumber),
      playingRecordingPath: clearPlayingRecording
          ? null
          : (playingRecordingPath ?? this.playingRecordingPath),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        surahId,
        station,
        ayahsByDay,
        selectedTabIndex,
        selectedMushafDayIndex,
        playingDayNumber,
        activeGlobalAyahId,
        isAudioLoading,
        isAudioPlaying,
        repeatCount,
        hiddenDays,
        revealedGlobalAyahs,
        recordingsByDay,
        isRecording,
        recordingDayNumber,
        playingRecordingPath,
        errorMessage,
      ];
}

