import 'dart:async';
import 'dart:io';

import 'package:hojaty/features/hifz/engine/hifz_platform_channel.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Result returned after stopping a voice self-recording clip.
class RecordedClipResult {
  final String filePath;
  final int durationMs;

  const RecordedClipResult({
    required this.filePath,
    required this.durationMs,
  });
}

/// Manages native M4A voice self-recording ("تسجيلاتي") and local playback.
class HifzRecorderService {
  final AudioPlayer _playbackPlayer = AudioPlayer();

  bool _isRecording = false;
  DateTime? _recordingStartedAt;
  String? _activeRecordingPath;
  String? _playingFilePath;
  Timer? _meterTimer;

  final StreamController<double> _amplitudeController =
      StreamController<double>.broadcast();
  final StreamController<Duration> _elapsedController =
      StreamController<Duration>.broadcast();

  bool get isRecording => _isRecording;
  String? get playingFilePath => _playingFilePath;
  Stream<double> get amplitudeStream => _amplitudeController.stream;
  Stream<Duration> get elapsedStream => _elapsedController.stream;
  Stream<PlayerState> get playerStateStream =>
      _playbackPlayer.playerStateStream;

  Future<bool> startRecording({
    required int surahId,
    required int dayNumber,
  }) async {
    await stopPlayback();
    final granted = await HifzPlatformChannel.requestMicPermission();
    if (!granted) return false;

    final docsDir = await getApplicationDocumentsDirectory();
    final recDir = Directory(p.join(docsDir.path, 'hifz_recordings'));
    if (!recDir.existsSync()) {
      recDir.createSync(recursive: true);
    }

    final ts = DateTime.now().millisecondsSinceEpoch;
    final outputPath = p.join(
      recDir.path,
      's${surahId}_d${dayNumber}_$ts.m4a',
    );

    final started = await HifzPlatformChannel.startRecording(outputPath);
    if (!started) return false;

    _isRecording = true;
    _recordingStartedAt = DateTime.now();
    _activeRecordingPath = outputPath;

    _meterTimer?.cancel();
    _meterTimer = Timer.periodic(const Duration(milliseconds: 120), (_) async {
      if (!_isRecording) return;
      final amp = await HifzPlatformChannel.getAmplitude();
      if (!_amplitudeController.isClosed) {
        _amplitudeController.add(amp);
      }
      if (_recordingStartedAt != null && !_elapsedController.isClosed) {
        _elapsedController.add(
          DateTime.now().difference(_recordingStartedAt!),
        );
      }
    });

    return true;
  }

  Future<RecordedClipResult?> stopRecording() async {
    if (!_isRecording) return null;
    _meterTimer?.cancel();
    _meterTimer = null;
    _isRecording = false;

    final elapsedMs = _recordingStartedAt != null
        ? DateTime.now().difference(_recordingStartedAt!).inMilliseconds
        : 0;
    final path = await HifzPlatformChannel.stopRecording() ?? _activeRecordingPath;
    _recordingStartedAt = null;
    _activeRecordingPath = null;

    if (path == null || path.isEmpty) return null;
    final file = File(path);
    if (!file.existsSync() || file.lengthSync() < 256) {
      if (file.existsSync()) {
        try {
          file.deleteSync();
        } catch (_) {}
      }
      return null;
    }

    return RecordedClipResult(
      filePath: path,
      durationMs: elapsedMs.clamp(500, 3600000),
    );
  }

  Future<void> togglePlayback(String filePath) async {
    if (_playingFilePath == filePath && _playbackPlayer.playing) {
      await _playbackPlayer.pause();
      return;
    }
    if (_playingFilePath == filePath &&
        _playbackPlayer.processingState != ProcessingState.completed) {
      await _playbackPlayer.play();
      return;
    }
    _playingFilePath = filePath;
    await _playbackPlayer.setFilePath(filePath);
    await _playbackPlayer.play();
  }

  Future<void> stopPlayback() async {
    _playingFilePath = null;
    if (_playbackPlayer.playing) {
      await _playbackPlayer.stop();
    }
  }

  Future<void> deleteLocalFile(String filePath) async {
    if (_playingFilePath == filePath) {
      await stopPlayback();
    }
    final file = File(filePath);
    if (file.existsSync()) {
      try {
        await file.delete();
      } catch (_) {}
    }
  }

  Future<void> dispose() async {
    _meterTimer?.cancel();
    if (_isRecording) {
      await HifzPlatformChannel.stopRecording();
    }
    await _playbackPlayer.dispose();
    await _amplitudeController.close();
    await _elapsedController.close();
  }
}

