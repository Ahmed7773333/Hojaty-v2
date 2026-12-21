import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_capabilities_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_checker_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_position_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_unknown_event.dart';

/// Base class for Tilawa schema v1 events.
abstract class TilawaEvent extends Equatable {
  final String type;
  final Map<String, dynamic> rawJson;

  const TilawaEvent({
    required this.type,
    required this.rawJson,
  });

  static TilawaEvent fromJson(Map<String, dynamic> json) {
    final type = json['type']?.toString() ?? '';
    try {
      switch (type) {
        case 'capabilities':
          return TilawaCapabilitiesEvent.fromJson(json);
        case 'position':
          return TilawaPositionEvent.fromJson(json);
        case 'checker':
          return TilawaCheckerEvent.fromJson(json);
        default:
          return TilawaUnknownEvent(type: type, rawJson: json);
      }
    } catch (_) {
      return TilawaUnknownEvent(type: type, rawJson: json);
    }
  }

  @override
  List<Object?> get props => [type];
}

