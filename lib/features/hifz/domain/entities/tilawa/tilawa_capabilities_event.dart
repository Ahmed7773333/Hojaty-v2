import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_event.dart';

class TilawaCapabilitiesEvent extends TilawaEvent {
  final String modelVersion;
  final String? modelRelease;
  final String referenceVersion;
  final List<String> supported;
  final List<String> unsupported;
  final String? sdkVersion;
  final String? modelSha256;
  final String? tier;
  final String? backend;

  const TilawaCapabilitiesEvent({
    required this.modelVersion,
    required this.referenceVersion,
    required this.supported,
    required this.unsupported,
    required super.rawJson,
    this.modelRelease,
    this.sdkVersion,
    this.modelSha256,
    this.tier,
    this.backend,
  }) : super(type: 'capabilities');

  factory TilawaCapabilitiesEvent.fromJson(Map<String, dynamic> json) {
    return TilawaCapabilitiesEvent(
      modelVersion: json['modelVersion']?.toString() ?? '',
      modelRelease: json['modelRelease'] as String?,
      referenceVersion: json['referenceVersion']?.toString() ?? '',
      supported: (json['supported'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(growable: false),
      unsupported: (json['unsupported'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(growable: false),
      sdkVersion: json['sdkVersion'] as String?,
      modelSha256: json['modelSha256'] as String?,
      tier: json['tier'] as String?,
      backend: json['backend'] as String?,
      rawJson: json,
    );
  }

  @override
  List<Object?> get props => [
    type,
    modelVersion,
    modelRelease,
    referenceVersion,
    supported,
    unsupported,
    sdkVersion,
    modelSha256,
    tier,
    backend,
  ];
}

