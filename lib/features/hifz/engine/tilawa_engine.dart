import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_download_progress.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_model_status.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_passage.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_policy.dart';

/// Abstraction over the native Tilawa recitation engine so UI/Cubits stay
/// testable and independent of platform channels.
abstract class TilawaEngine {
  Stream<TilawaEvent> get events;
  Stream<TilawaDownloadProgress> get progressStream;

  Future<TilawaModelStatus> checkModelStatus();

  Future<void> initialize({bool enablePronunciation = true});

  Future<void> startMemorization({
    required TilawaPassage passage,
    required TilawaPolicy policy,
  });

  Future<void> stopSession();

  Future<void> clearModelCache();

  Future<void> dispose();
}

