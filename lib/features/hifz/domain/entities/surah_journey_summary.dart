import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/domain/entities/completed_day_entry.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_road.dart';

/// Aggregated progress snapshot for one Surah across the 114-Surah Hifz Hub.
class SurahJourneySummary extends Equatable {
  final int surahId;
  final SurahRoad road;
  final Map<int, CompletedDayEntry> completedDaysByNumber;
  final bool isActive;
  final DateTime? lastOpenedAt;

  const SurahJourneySummary({
    required this.surahId,
    required this.road,
    required this.completedDaysByNumber,
    this.isActive = false,
    this.lastOpenedAt,
  });

  int get totalDays => road.totalDays;

  int get completedDaysCount {
    int count = 0;
    for (final day in road.allDays) {
      if (completedDaysByNumber.containsKey(day.dayNumber)) {
        count++;
      }
    }
    return count;
  }

  double get progressFraction =>
      totalDays <= 0 ? 0.0 : (completedDaysCount / totalDays).clamp(0.0, 1.0);

  int get progressPercent => (progressFraction * 100).round();

  bool get isStarted => completedDaysCount > 0 || isActive;

  bool get isCompleted => totalDays > 0 && completedDaysCount >= totalDays;

  /// Next uncompleted day number (1..totalDays), or null if Surah is 100% completed.
  int? get nextUncompletedDay {
    for (final day in road.allDays) {
      if (!completedDaysByNumber.containsKey(day.dayNumber)) {
        return day.dayNumber;
      }
    }
    return null;
  }

  /// Retention stability percentage ("ثبات الحفظ %") across completed days.
  int retentionPercentAsOf(DateTime now) {
    final entries = [
      for (final day in road.allDays)
        if (completedDaysByNumber[day.dayNumber] != null)
          completedDaysByNumber[day.dayNumber]!,
    ];
    if (entries.isEmpty) return 0;
    final sum = entries.fold<int>(
      0,
      (acc, e) => acc + e.retentionScoreAsOf(now),
    );
    return (sum / entries.length).round().clamp(0, 100);
  }

  List<CompletedDayEntry> dueReviewsAsOf(DateTime now) {
    final due = <CompletedDayEntry>[];
    for (final day in road.allDays) {
      final entry = completedDaysByNumber[day.dayNumber];
      if (entry != null && entry.isDueAsOf(now)) {
        due.add(entry);
      }
    }
    due.sort((a, b) => a.nextReviewAt.compareTo(b.nextReviewAt));
    return due;
  }

  int completedDaysInStation(int stationIndex) {
    final station = road.stationByIndex(stationIndex);
    if (station == null) return 0;
    int count = 0;
    for (final day in station.days) {
      if (completedDaysByNumber.containsKey(day.dayNumber)) {
        count++;
      }
    }
    return count;
  }

  @override
  List<Object?> get props => [
        surahId,
        road,
        completedDaysByNumber,
        isActive,
        lastOpenedAt,
      ];
}

