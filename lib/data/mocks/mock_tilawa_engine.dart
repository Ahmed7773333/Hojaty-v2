import 'dart:async';

import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_capabilities_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_download_progress.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_model_status.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_passage.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_policy.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_position_candidate.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_position_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_word_ref.dart';
import 'package:hojaty/features/hifz/engine/tilawa_engine.dart';

/// Deterministic mock engine for tests and unsupported platforms.
class MockTilawaEngine implements TilawaEngine {
  final StreamController<TilawaEvent> _eventsController =
      StreamController<TilawaEvent>.broadcast();
  final StreamController<TilawaDownloadProgress> _progressController =
      StreamController<TilawaDownloadProgress>.broadcast();

  bool _isDownloaded = false;
  bool _isInitialized = false;
  Timer? _mockTimer;

  @override
  Stream<TilawaEvent> get events => _eventsController.stream;

  @override
  Stream<TilawaDownloadProgress> get progressStream =>
      _progressController.stream;

  @override
  Future<TilawaModelStatus> checkModelStatus() async {
    return TilawaModelStatus(
      isAvailable: true,
      isDownloaded: _isDownloaded,
      cachedBytes: _isDownloaded ? 35 * 1024 * 1024 : 0,
      isInitialized: _isInitialized,
    );
  }

  @override
  Future<void> initialize({bool enablePronunciation = true}) async {
    if (!_isDownloaded) {
      for (int i = 1; i <= 4; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        _progressController.add(
          TilawaDownloadProgress(
            stage: TilawaDownloadStage.model,
            loadedBytes: i * 8 * 1024 * 1024,
            totalBytes: 32 * 1024 * 1024,
            fraction: i / 4,
          ),
        );
      }
      _isDownloaded = true;
    }
    _progressController.add(
      const TilawaDownloadProgress(
        stage: TilawaDownloadStage.warmup,
        loadedBytes: 1,
        totalBytes: 1,
        fraction: 1.0,
        isReady: true,
      ),
    );
    _isInitialized = true;
  }

  @override
  Future<void> startMemorization({
    required TilawaPassage passage,
    required TilawaPolicy policy,
  }) async {
    _mockTimer?.cancel();
    _eventsController.add(
      const TilawaCapabilitiesEvent(
        modelVersion: 'mock-tilawa-v3-lite',
        referenceVersion: 'ref-v3',
        supported: [
          'wrong_word',
          'omitted_word',
          'added_word',
          'skipped_passage',
        ],
        unsupported: [],
        tier: 'lite',
        backend: 'mock',
        rawJson: {'type': 'capabilities'},
      ),
    );

    int wordIndex = 1;
    _mockTimer = Timer.periodic(const Duration(milliseconds: 650), (timer) {
      if (_eventsController.isClosed) {
        timer.cancel();
        return;
      }
      final ref = TilawaWordRef(
        surah: passage.surah,
        ayah: passage.fromAyah,
        word: wordIndex,
      );
      _eventsController.add(
        TilawaPositionEvent(
          timeMs: wordIndex * 650,
          referenceVersion: 'ref-v3',
          state: 'locked',
          expected: ref,
          observed: [
            TilawaPositionCandidate(
              word: ref,
              spanStart: TilawaWordRef(
                surah: passage.surah,
                ayah: passage.fromAyah,
                word: 1,
              ),
              spanEnd: ref,
              confidence: 0.96,
              cost: 0.02,
              per: 0.0,
            ),
          ],
          rawJson: const {'type': 'position'},
        ),
      );
      wordIndex++;
      if (wordIndex > 6) {
        timer.cancel();
      }
    });
  }

  void emitEvent(TilawaEvent event) {
    if (!_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }

  @override
  Future<void> stopSession() async {
    _mockTimer?.cancel();
    _mockTimer = null;
  }

  @override
  Future<void> clearModelCache() async {
    _mockTimer?.cancel();
    _isDownloaded = false;
    _isInitialized = false;
  }

  @override
  Future<void> dispose() async {
    _mockTimer?.cancel();
    if (!_eventsController.isClosed) await _eventsController.close();
    if (!_progressController.isClosed) await _progressController.close();
  }
}

