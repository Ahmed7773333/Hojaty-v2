import 'package:equatable/equatable.dart';

class TilawaModelStatus extends Equatable {
  final bool isAvailable;
  final bool isDownloaded;
  final int cachedBytes;
  final bool isInitialized;

  const TilawaModelStatus({
    required this.isAvailable,
    required this.isDownloaded,
    required this.cachedBytes,
    this.isInitialized = false,
  });

  double get cachedMegabytes => cachedBytes / (1024 * 1024);

  factory TilawaModelStatus.fromMap(Map<dynamic, dynamic> map) {
    return TilawaModelStatus(
      isAvailable: map['isAvailable'] as bool? ?? false,
      isDownloaded: map['isDownloaded'] as bool? ?? false,
      cachedBytes: (map['cachedBytes'] as num?)?.toInt() ?? 0,
      isInitialized: map['isInitialized'] as bool? ?? false,
    );
  }

  @override
  List<Object?> get props => [
    isAvailable,
    isDownloaded,
    cachedBytes,
    isInitialized,
  ];
}

