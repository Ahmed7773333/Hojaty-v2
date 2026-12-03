import 'package:equatable/equatable.dart';

/// Persisted completion & Leitner spaced-repetition state for one Day of a Surah.
class CompletedDayEntry extends Equatable {
  final int surahId;
  final int dayNumber;
  final int stationIndex;
  final DateTime completedAt;
  final int masteryBox;
  final DateTime lastReviewedAt;
  final DateTime nextReviewAt;

  const CompletedDayEntry({
    required this.surahId,
    required this.dayNumber,
    required this.stationIndex,
    required this.completedAt,
    required this.masteryBox,
    required this.lastReviewedAt,
    required this.nextReviewAt,
  });

  bool isDueAsOf(DateTime now) => !nextReviewAt.isAfter(now);

  /// Weighted retention stability (0..100) for this day based on Leitner box & review timeliness.
  int retentionScoreAsOf(DateTime now) {
    const weights = <int>[40, 60, 75, 90, 100];
    final base = weights[(masteryBox - 1).clamp(0, 4)];
    if (isDueAsOf(now)) {
      return (base - 15).clamp(20, 100);
    }
    return base;
  }

  CompletedDayEntry copyWith({
    int? surahId,
    int? dayNumber,
    int? stationIndex,
    DateTime? completedAt,
    int? masteryBox,
    DateTime? lastReviewedAt,
    DateTime? nextReviewAt,
  }) {
    return CompletedDayEntry(
      surahId: surahId ?? this.surahId,
      dayNumber: dayNumber ?? this.dayNumber,
      stationIndex: stationIndex ?? this.stationIndex,
      completedAt: completedAt ?? this.completedAt,
      masteryBox: masteryBox ?? this.masteryBox,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
    );
  }

  @override
  List<Object?> get props => [
        surahId,
        dayNumber,
        stationIndex,
        completedAt,
        masteryBox,
        lastReviewedAt,
        nextReviewAt,
      ];
}

