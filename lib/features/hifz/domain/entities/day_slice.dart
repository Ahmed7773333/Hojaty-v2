import 'package:equatable/equatable.dart';

/// A single daily memorization portion within a Surah station.
class DaySlice extends Equatable {
  final int dayNumber;
  final int startAyah;
  final int endAyah;

  const DaySlice({
    required this.dayNumber,
    required this.startAyah,
    required this.endAyah,
  });

  int get ayahCount => (endAyah - startAyah + 1).clamp(1, 286);

  factory DaySlice.fromJson(Map<String, dynamic> json) {
    return DaySlice(
      dayNumber: (json['day'] as num).toInt(),
      startAyah: (json['start_ayah'] as num).toInt(),
      endAyah: (json['end_ayah'] as num).toInt(),
    );
  }

  @override
  List<Object?> get props => [dayNumber, startAyah, endAyah];
}

