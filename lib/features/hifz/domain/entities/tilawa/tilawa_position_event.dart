import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_position_candidate.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_word_ref.dart';

class TilawaPositionEvent extends TilawaEvent {
  final int timeMs;
  final String referenceVersion;
  final String state;
  final TilawaWordRef? expected;
  final List<TilawaPositionCandidate> observed;
  final String? hold;
  final bool spanHold;
  final List<TilawaPositionCandidate> hypotheses;

  const TilawaPositionEvent({
    required this.timeMs,
    required this.referenceVersion,
    required this.state,
    required this.observed,
    required super.rawJson,
    this.expected,
    this.hold,
    this.spanHold = false,
    this.hypotheses = const [],
  }) : super(type: 'position');

  TilawaWordRef? get bestObservedWord =>
      observed.isNotEmpty ? observed.first.word : null;

  factory TilawaPositionEvent.fromJson(Map<String, dynamic> json) {
    final expectedJson = json['expected'];
    final observedJson = json['observed'] as List<dynamic>? ?? const [];
    final hypothesesJson = json['hypotheses'] as List<dynamic>? ?? const [];
    return TilawaPositionEvent(
      timeMs: (json['timeMs'] as num).toInt(),
      referenceVersion: json['referenceVersion']?.toString() ?? '',
      state: json['state']?.toString() ?? 'acquiring',
      expected: expectedJson is Map<String, dynamic>
          ? TilawaWordRef.fromJson(expectedJson)
          : null,
      observed: observedJson
          .whereType<Map<String, dynamic>>()
          .map(TilawaPositionCandidate.fromJson)
          .toList(growable: false),
      hold: json['hold'] as String?,
      spanHold: json['spanHold'] as bool? ?? false,
      hypotheses: hypothesesJson
          .whereType<Map<String, dynamic>>()
          .map(TilawaPositionCandidate.fromJson)
          .toList(growable: false),
      rawJson: json,
    );
  }

  @override
  List<Object?> get props => [
    type,
    timeMs,
    referenceVersion,
    state,
    expected,
    observed,
    hold,
    spanHold,
    hypotheses,
  ];
}

