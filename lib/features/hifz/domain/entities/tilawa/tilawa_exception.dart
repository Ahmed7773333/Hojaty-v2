class TilawaException implements Exception {
  final String name;
  final String message;
  final String? detail;

  const TilawaException({
    required this.name,
    required this.message,
    this.detail,
  });

  bool get isPermissionDenied =>
      name == 'MicrophoneError' && detail == 'denied';

  bool get isMicrophoneUnavailable =>
      name == 'MicrophoneError' && detail == 'unavailable';

  @override
  String toString() =>
      detail == null ? '$name: $message' : '$name ($detail): $message';
}

