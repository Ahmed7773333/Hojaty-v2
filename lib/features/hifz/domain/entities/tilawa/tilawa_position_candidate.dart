import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_word_ref.dart';

/// A single candidate position returned inside a Tilawa `position` event.
class TilawaPositionCandidate extends Equatable {
  final TilawaWordRef word;
  final TilawaWordRef spanStart;
  final TilawaWordRef spanEnd;
  final double confidence;
  final double cost;
  final double per;
  final String? prefix;

  const TilawaPositionCandidate({
    required this.word,
    required this.spanStart,
    required this.spanEnd,
    required this.confidence,
    required this.cost,
    required this.per,
    this.prefix,
  });

  factory TilawaPositionCandidate.fromJson(Map<String, dynamic> json) {
    final span = json['span'] as Map<String, dynamic>;
    return TilawaPositionCandidate(
      word: TilawaWordRef.fromJson(json['word'] as Map<String, dynamic>),
      spanStart: TilawaWordRef.fromJson(span['start'] as Map<String, dynamic>),
      spanEnd: TilawaWordRef.fromJson(span['end'] as Map<String, dynamic>),
      confidence: (json['confidence'] as num).toDouble(),
      cost: (json['cost'] as num).toDouble(),
      per: (json['per'] as num).toDouble(),
      prefix: json['prefix'] as String?,
    );
  }

  @override
  List<Object?> get props => [
    word,
    spanStart,
    spanEnd,
    confidence,
    cost,
    per,
    prefix,
  ];
}

