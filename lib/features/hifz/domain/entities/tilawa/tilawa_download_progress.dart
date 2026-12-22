import 'package:equatable/equatable.dart';

enum TilawaDownloadStage { model, reference, verifier, warmup }

class TilawaDownloadProgress extends Equatable {
  final TilawaDownloadStage stage;
  final int loadedBytes;
  final int totalBytes;
  final double fraction;
  final bool isReady;

  const TilawaDownloadProgress({
    required this.stage,
    required this.loadedBytes,
    required this.totalBytes,
    required this.fraction,
    this.isReady = false,
  });

  factory TilawaDownloadProgress.fromJson(Map<String, dynamic> json) {
    final key = (json['key']?.toString() ?? '').toLowerCase();
    final loaded = (json['loaded'] as num?)?.toInt() ?? 0;
    final total = (json['total'] as num?)?.toInt() ?? 0;
    final fraction = total > 0
        ? (loaded / total).clamp(0.0, 1.0)
        : ((json['fraction'] as num?)?.toDouble() ?? 0.0).clamp(0.0, 1.0);
    return TilawaDownloadProgress(
      stage: _parseStage(key, json['stage']?.toString()),
      loadedBytes: loaded,
      totalBytes: total,
      fraction: fraction,
      isReady: json['isReady'] as bool? ?? false,
    );
  }

  static TilawaDownloadStage _parseStage(String key, String? explicitStage) {
    if (explicitStage == 'warmup') return TilawaDownloadStage.warmup;
    if (explicitStage == 'reference' || key.contains('ref')) {
      return TilawaDownloadStage.reference;
    }
    if (explicitStage == 'verifier' ||
        key.contains('verifier') ||
        key.contains('v5')) {
      return TilawaDownloadStage.verifier;
    }
    return TilawaDownloadStage.model;
  }

  @override
  List<Object?> get props => [stage, loadedBytes, totalBytes, fraction, isReady];
}

