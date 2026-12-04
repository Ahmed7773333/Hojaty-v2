import 'package:flutter/services.dart';

/// Native bridge for screen wakelock, iOS iCloud backup exclusion, and M4A voice recording.
class HifzPlatformChannel {
  const HifzPlatformChannel._();

  static const MethodChannel _channel = MethodChannel(
    'com.wolfdev.hojaty/hifz_platform',
  );

  static Future<void> setWakelock(bool enabled) async {
    try {
      await _channel.invokeMethod<bool>('setWakelock', {'enabled': enabled});
    } catch (_) {
      // Safe no-op on unsupported platforms / unit tests.
    }
  }

  static Future<void> excludeFromBackup(String path) async {
    try {
      await _channel.invokeMethod<bool>('excludeFromBackup', {'path': path});
    } catch (_) {
      // Safe no-op on unsupported platforms / unit tests.
    }
  }

  static Future<bool> requestMicPermission() async {
    try {
      final granted = await _channel.invokeMethod<bool>('requestMicPermission');
      return granted ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> startRecording(String outputPath) async {
    try {
      final started = await _channel.invokeMethod<bool>(
        'startRecording',
        {'outputPath': outputPath},
      );
      return started ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<String?> stopRecording() async {
    try {
      return await _channel.invokeMethod<String>('stopRecording');
    } catch (_) {
      return null;
    }
  }

  static Future<double> getAmplitude() async {
    try {
      final value = await _channel.invokeMethod<num>('getAmplitude');
      return (value?.toDouble() ?? 0.0).clamp(0.0, 1.0);
    } catch (_) {
      return 0.0;
    }
  }
}
