import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_download_progress.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_exception.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_model_status.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_passage.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_policy.dart';
import 'package:hojaty/features/hifz/engine/tilawa_engine.dart';

/// Native platform-channel bridge for Tilawa (`dev.tilawa:tilawa-android` / SwiftPM `Tilawa`).
class TilawaPlatformChannel implements TilawaEngine {
  static const MethodChannel _methodChannel = MethodChannel(
    'com.wolfdev.hojaty/tilawa_methods',
  );
  static const EventChannel _eventsChannel = EventChannel(
    'com.wolfdev.hojaty/tilawa_events',
  );
  static const EventChannel _progressChannel = EventChannel(
    'com.wolfdev.hojaty/tilawa_progress',
  );

  final StreamController<TilawaEvent> _eventsController =
      StreamController<TilawaEvent>.broadcast();
  final StreamController<TilawaDownloadProgress> _progressController =
      StreamController<TilawaDownloadProgress>.broadcast();

  StreamSubscription<dynamic>? _eventsSub;
  StreamSubscription<dynamic>? _progressSub;

  TilawaPlatformChannel() {
    _eventsSub = _eventsChannel.receiveBroadcastStream().listen(
      (dynamic raw) {
        if (_eventsController.isClosed) return;
        final parsed = _decodeEvent(raw);
        if (parsed != null) {
          _eventsController.add(parsed);
        }
      },
      onError: (Object error) {
        if (_eventsController.isClosed) return;
        _eventsController.addError(_mapPlatformError(error));
      },
    );

    _progressSub = _progressChannel.receiveBroadcastStream().listen(
      (dynamic raw) {
        if (_progressController.isClosed || raw is! Map) return;
        _progressController.add(
          TilawaDownloadProgress.fromJson(
            Map<String, dynamic>.from(raw),
          ),
        );
      },
      onError: (Object error) {
        if (_progressController.isClosed) return;
        _progressController.addError(_mapPlatformError(error));
      },
    );
  }

  @override
  Stream<TilawaEvent> get events => _eventsController.stream;

  @override
  Stream<TilawaDownloadProgress> get progressStream =>
      _progressController.stream;

  @override
  Future<TilawaModelStatus> checkModelStatus() async {
    try {
      final result = await _methodChannel.invokeMapMethod<dynamic, dynamic>(
        'checkModelStatus',
      );
      if (result == null) {
        return const TilawaModelStatus(
          isAvailable: false,
          isDownloaded: false,
          cachedBytes: 0,
        );
      }
      return TilawaModelStatus.fromMap(result);
    } on MissingPluginException {
      return const TilawaModelStatus(
        isAvailable: false,
        isDownloaded: false,
        cachedBytes: 0,
      );
    } on PlatformException catch (e) {
      throw _mapPlatformError(e);
    }
  }

  @override
  Future<void> initialize({bool enablePronunciation = true}) async {
    try {
      await _methodChannel.invokeMethod<bool>('initialize', {
        'enablePronunciation': enablePronunciation,
      });
    } on PlatformException catch (e) {
      throw _mapPlatformError(e);
    } on MissingPluginException catch (e) {
      throw TilawaException(
        name: 'UnavailableError',
        message: e.message ?? 'Tilawa native bridge is unavailable',
      );
    }
  }

  @override
  Future<void> startMemorization({
    required TilawaPassage passage,
    required TilawaPolicy policy,
  }) async {
    if (!passage.isValid) {
      throw const TilawaException(
        name: 'RangeError',
        message: 'Passage range is invalid',
      );
    }
    try {
      await _methodChannel.invokeMethod<bool>('startMemorization', {
        ...passage.toJson(),
        ...policy.toJson(),
      });
    } on PlatformException catch (e) {
      throw _mapPlatformError(e);
    }
  }

  @override
  Future<void> stopSession() async {
    try {
      await _methodChannel.invokeMethod<bool>('stopSession');
    } on PlatformException catch (e) {
      throw _mapPlatformError(e);
    } on MissingPluginException {
      // Safe no-op when stopping on unsupported platforms.
    }
  }

  @override
  Future<void> clearModelCache() async {
    try {
      await _methodChannel.invokeMethod<bool>('clearModelCache');
    } on PlatformException catch (e) {
      throw _mapPlatformError(e);
    } on MissingPluginException {
      // Safe no-op on unsupported platforms.
    }
  }

  @override
  Future<void> dispose() async {
    try {
      await _methodChannel.invokeMethod<bool>('dispose');
    } catch (_) {
      // Safe no-op during teardown.
    }
    await _eventsSub?.cancel();
    await _progressSub?.cancel();
    if (!_eventsController.isClosed) {
      await _eventsController.close();
    }
    if (!_progressController.isClosed) {
      await _progressController.close();
    }
  }

  static TilawaEvent? _decodeEvent(dynamic raw) {
    if (raw is String) {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return TilawaEvent.fromJson(decoded);
      }
      return null;
    }
    if (raw is Map) {
      return TilawaEvent.fromJson(Map<String, dynamic>.from(raw));
    }
    return null;
  }

  static TilawaException _mapPlatformError(Object error) {
    if (error is TilawaException) return error;
    if (error is PlatformException) {
      return TilawaException(
        name: error.code,
        message: error.message ?? error.code,
        detail: error.details?.toString(),
      );
    }
    return TilawaException(
      name: 'TilawaError',
      message: error.toString(),
    );
  }
}

