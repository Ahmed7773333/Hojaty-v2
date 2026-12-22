import 'package:equatable/equatable.dart';

/// Declared ayah range for a Tilawa memorization session (1-based, inclusive).
class TilawaPassage extends Equatable {
  final int surah;
  final int fromAyah;
  final int toAyah;

  const TilawaPassage({
    required this.surah,
    required this.fromAyah,
    required this.toAyah,
  });

  bool get isValid => surah >= 1 && surah <= 114 && fromAyah >= 1 && toAyah >= fromAyah;

  Map<String, dynamic> toJson() => {
    'surah': surah,
    'fromAyah': fromAyah,
    'toAyah': toAyah,
  };

  @override
  List<Object?> get props => [surah, fromAyah, toAyah];
}

