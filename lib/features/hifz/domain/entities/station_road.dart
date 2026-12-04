import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/domain/entities/day_slice.dart';

/// A thematic milestone ("المحطة") along a Surah's memorization road.
class StationRoad extends Equatable {
  final int index;
  final String titleAr;
  final String titleEn;
  final int startAyah;
  final int endAyah;
  final List<DaySlice> days;

  const StationRoad({
    required this.index,
    required this.titleAr,
    required this.titleEn,
    required this.startAyah,
    required this.endAyah,
    required this.days,
  });

  int get firstDayNumber => days.isEmpty ? 1 : days.first.dayNumber;
  int get lastDayNumber => days.isEmpty ? 1 : days.last.dayNumber;
  int get totalDays => days.length;

  String localizedTitle(bool isArabic) => isArabic ? titleAr : titleEn;

  factory StationRoad.fromJson(Map<String, dynamic> json) {
    final rawDays = json['days'] as List<dynamic>? ?? const <dynamic>[];
    return StationRoad(
      index: (json['index'] as num).toInt(),
      titleAr: json['title_ar'] as String? ?? '',
      titleEn: json['title_en'] as String? ?? '',
      startAyah: (json['start_ayah'] as num).toInt(),
      endAyah: (json['end_ayah'] as num).toInt(),
      days: rawDays
          .whereType<Map<String, dynamic>>()
          .map(DaySlice.fromJson)
          .toList(growable: false),
    );
  }

  @override
  List<Object?> get props => [
        index,
        titleAr,
        titleEn,
        startAyah,
        endAyah,
        days,
      ];
}

