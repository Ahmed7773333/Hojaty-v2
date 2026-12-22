import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_word_ref.dart';

class TilawaCheckerEvent extends TilawaEvent {
  final String id;
  final int timeMs;
  final String state;
  final String errorClass;
  final TilawaWordRef location;
  final String? expected;
  final String? observed;
  final double confidence;
  final int? occurrence;
  final bool due;

  const TilawaCheckerEvent({
    required this.id,
    required this.timeMs,
    required this.state,
    required this.errorClass,
    required this.location,
    required this.confidence,
    required super.rawJson,
    this.expected,
    this.observed,
    this.occurrence,
    this.due = false,
  }) : super(type: 'checker');

  /// Whether this event should be shown to the user as an active mistake.
  bool get shouldDisplay => state == 'confirmed' || (state == 'suspected' && due);

  /// Whether a previously displayed mistake with this [id] should be dismissed.
  bool get shouldDismiss => state == 'resolved' || state == 'uncertain';

  factory TilawaCheckerEvent.fromJson(Map<String, dynamic> json) {
    return TilawaCheckerEvent(
      id: json['id']?.toString() ?? '',
      timeMs: (json['timeMs'] as num).toInt(),
      state: json['state']?.toString() ?? '',
      errorClass: json['errorClass']?.toString() ?? '',
      location: TilawaWordRef.fromJson(
        json['location'] as Map<String, dynamic>,
      ),
      expected: json['expected'] as String?,
      observed: json['observed'] as String?,
      confidence: (json['confidence'] as num).toDouble(),
      occurrence: (json['occurrence'] as num?)?.toInt(),
      due: json['due'] as bool? ?? false,
      rawJson: json,
    );
  }

  @override
  List<Object?> get props => [
    type,
    id,
    timeMs,
    state,
    errorClass,
    location,
    expected,
    observed,
    confidence,
    occurrence,
    due,
  ];
}

