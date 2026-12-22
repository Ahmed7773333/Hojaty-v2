import 'package:equatable/equatable.dart';

enum TilawaConfirmMode { afterDelay, afterNextWord }

/// Policy forwarded to Tilawa's native `SessionPolicy`.
class TilawaPolicy extends Equatable {
  final TilawaConfirmMode confirmMode;
  final int confirmDelayMs;
  final double minConfidence;
  final bool countSelfCorrections;
  final bool pronunciationEnabled;

  const TilawaPolicy({
    this.confirmMode = TilawaConfirmMode.afterNextWord,
    this.confirmDelayMs = 2500,
    this.minConfidence = 0.6,
    this.countSelfCorrections = false,
    this.pronunciationEnabled = false,
  });

  TilawaPolicy copyWith({
    TilawaConfirmMode? confirmMode,
    int? confirmDelayMs,
    double? minConfidence,
    bool? countSelfCorrections,
    bool? pronunciationEnabled,
  }) {
    return TilawaPolicy(
      confirmMode: confirmMode ?? this.confirmMode,
      confirmDelayMs: confirmDelayMs ?? this.confirmDelayMs,
      minConfidence: minConfidence ?? this.minConfidence,
      countSelfCorrections: countSelfCorrections ?? this.countSelfCorrections,
      pronunciationEnabled: pronunciationEnabled ?? this.pronunciationEnabled,
    );
  }

  Map<String, dynamic> toJson() => {
    'confirm': confirmMode == TilawaConfirmMode.afterNextWord
        ? 'next-word'
        : 'delay',
    'confirmDelayMs': confirmDelayMs,
    'minConfidence': minConfidence,
    'countSelfCorrections': countSelfCorrections,
    'pronunciation': pronunciationEnabled,
  };

  @override
  List<Object?> get props => [
    confirmMode,
    confirmDelayMs,
    minConfidence,
    countSelfCorrections,
    pronunciationEnabled,
  ];
}

