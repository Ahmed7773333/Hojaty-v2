import 'package:equatable/equatable.dart';

/// 1-based Quran word reference matching Tilawa's `ref-v3.json` indexing.
class TilawaWordRef extends Equatable {
  final int surah;
  final int ayah;
  final int word;

  const TilawaWordRef({
    required this.surah,
    required this.ayah,
    required this.word,
  });

  /// Stable map/set key for progressive reveal and mistake lookup.
  String get key => '$surah:$ayah:$word';

  factory TilawaWordRef.fromJson(Map<String, dynamic> json) {
    return TilawaWordRef(
      surah: (json['surah'] as num).toInt(),
      ayah: (json['ayah'] as num).toInt(),
      word: (json['word'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() => {
    'surah': surah,
    'ayah': ayah,
    'word': word,
  };

  @override
  List<Object?> get props => [surah, ayah, word];
}

