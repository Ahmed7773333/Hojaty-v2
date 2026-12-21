import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_checker_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_word_ref.dart';

class TilawaMistake extends Equatable {
  final String id;
  final String errorClass;
  final String state;
  final bool due;
  final TilawaWordRef location;
  final String? expected;
  final String? observed;
  final double confidence;

  const TilawaMistake({
    required this.id,
    required this.errorClass,
    required this.state,
    required this.due,
    required this.location,
    required this.confidence,
    this.expected,
    this.observed,
  });

  factory TilawaMistake.fromCheckerEvent(TilawaCheckerEvent event) {
    return TilawaMistake(
      id: event.id,
      errorClass: event.errorClass,
      state: event.state,
      due: event.due,
      location: event.location,
      expected: event.expected,
      observed: event.observed,
      confidence: event.confidence,
    );
  }

  @override
  List<Object?> get props => [
    id,
    errorClass,
    state,
    due,
    location,
    expected,
    observed,
    confidence,
  ];
}

