import 'package:equatable/equatable.dart';

/// User-recorded recitation clip saved locally for a specific Surah and Day.
class DayRecording extends Equatable {
  final int? id;
  final int surahId;
  final int dayNumber;
  final String filePath;
  final int durationMs;
  final DateTime createdAt;

  const DayRecording({
    this.id,
    required this.surahId,
    required this.dayNumber,
    required this.filePath,
    required this.durationMs,
    required this.createdAt,
  });

  String get formattedDuration {
    final totalSeconds = (durationMs / 1000).round().clamp(0, 3599);
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  List<Object?> get props => [
        id,
        surahId,
        dayNumber,
        filePath,
        durationMs,
        createdAt,
      ];
}

