import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/data/models/reciter_registry.dart';
import 'package:hojaty/features/hifz/domain/entities/completed_day_entry.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_reminder_settings.dart';
import 'package:hojaty/features/hifz/domain/entities/reciter.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_cache_summary.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_journey_summary.dart';

enum HifzHubStatus { initial, loading, success, failure }

enum HifzSurahFilter {
  all,
  inProgress,
  completed,
  featured,
  juzAmma,
  juzTabarak,
}

class HifzHubState extends Equatable {
  static const Set<int> featuredSurahIds = <int>{2, 18, 36, 55, 56, 67};

  final HifzHubStatus status;
  final List<SurahJourneySummary> surahs;
  final int? activeSurahId;
  final String searchQuery;
  final HifzSurahFilter filter;
  final int streakDays;
  final HifzReminderSettings reminderSettings;
  final Reciter selectedReciter;
  final AudioQuality audioQuality;
  final int totalCachedBytes;
  final List<SurahCacheSummary> cachedSurahSummaries;
  final int? downloadingSurahId;
  final String? downloadingReciterId;
  final double surahDownloadProgress;
  final int? playingFullSurahId;
  final bool isLoadingFullSurah;
  final String? errorMessage;

  const HifzHubState({
    this.status = HifzHubStatus.initial,
    this.surahs = const [],
    this.activeSurahId,
    this.searchQuery = '',
    this.filter = HifzSurahFilter.all,
    this.streakDays = 0,
    this.reminderSettings = const HifzReminderSettings(),
    this.selectedReciter = ReciterRegistry.maherAlMuaiqly,
    this.audioQuality = AudioQuality.kbps128,
    this.totalCachedBytes = 0,
    this.cachedSurahSummaries = const [],
    this.downloadingSurahId,
    this.downloadingReciterId,
    this.surahDownloadProgress = 0.0,
    this.playingFullSurahId,
    this.isLoadingFullSurah = false,
    this.errorMessage,
  });

  SurahJourneySummary? summaryForSurah(int surahId) {
    for (final s in surahs) {
      if (s.surahId == surahId) return s;
    }
    return null;
  }

  /// Active Surah pinned at top of Hub (falls back to most recently opened or Al-Baqarah).
  SurahJourneySummary? get activeSummary {
    if (activeSurahId != null) {
      final found = summaryForSurah(activeSurahId!);
      if (found != null) return found;
    }
    for (final s in surahs) {
      if (s.isStarted) return s;
    }
    return summaryForSurah(2);
  }

  List<CompletedDayEntry> allDueReviewsAsOf(DateTime now) {
    final all = <CompletedDayEntry>[];
    for (final s in surahs) {
      all.addAll(s.dueReviewsAsOf(now));
    }
    all.sort((a, b) => a.nextReviewAt.compareTo(b.nextReviewAt));
    return all;
  }

  HifzHubState copyWith({
    HifzHubStatus? status,
    List<SurahJourneySummary>? surahs,
    int? activeSurahId,
    bool clearActiveSurah = false,
    String? searchQuery,
    HifzSurahFilter? filter,
    int? streakDays,
    HifzReminderSettings? reminderSettings,
    Reciter? selectedReciter,
    AudioQuality? audioQuality,
    int? totalCachedBytes,
    List<SurahCacheSummary>? cachedSurahSummaries,
    int? downloadingSurahId,
    String? downloadingReciterId,
    bool clearDownloadingSurah = false,
    double? surahDownloadProgress,
    int? playingFullSurahId,
    bool clearPlayingFullSurah = false,
    bool? isLoadingFullSurah,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HifzHubState(
      status: status ?? this.status,
      surahs: surahs ?? this.surahs,
      activeSurahId:
          clearActiveSurah ? null : (activeSurahId ?? this.activeSurahId),
      searchQuery: searchQuery ?? this.searchQuery,
      filter: filter ?? this.filter,
      streakDays: streakDays ?? this.streakDays,
      reminderSettings: reminderSettings ?? this.reminderSettings,
      selectedReciter: selectedReciter ?? this.selectedReciter,
      audioQuality: audioQuality ?? this.audioQuality,
      totalCachedBytes: totalCachedBytes ?? this.totalCachedBytes,
      cachedSurahSummaries: cachedSurahSummaries ?? this.cachedSurahSummaries,
      downloadingSurahId: clearDownloadingSurah
          ? null
          : (downloadingSurahId ?? this.downloadingSurahId),
      downloadingReciterId: clearDownloadingSurah
          ? null
          : (downloadingReciterId ?? this.downloadingReciterId),
      surahDownloadProgress:
          surahDownloadProgress ?? this.surahDownloadProgress,
      playingFullSurahId: clearPlayingFullSurah
          ? null
          : (playingFullSurahId ?? this.playingFullSurahId),
      isLoadingFullSurah: isLoadingFullSurah ?? this.isLoadingFullSurah,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        surahs,
        activeSurahId,
        searchQuery,
        filter,
        streakDays,
        reminderSettings,
        selectedReciter,
        audioQuality,
        totalCachedBytes,
        cachedSurahSummaries,
        downloadingSurahId,
        downloadingReciterId,
        surahDownloadProgress,
        playingFullSurahId,
        isLoadingFullSurah,
        errorMessage,
      ];
}
