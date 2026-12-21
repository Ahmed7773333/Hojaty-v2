import 'package:dio/dio.dart';
import 'package:hojaty/core/di/injector.dart';
import 'package:hojaty/features/hifz/data/datasources/audio_cache_manager.dart';
import 'package:hojaty/features/hifz/data/datasources/hifz_local_dao.dart';
import 'package:hojaty/features/hifz/data/datasources/hifz_quran_text_resolver.dart';
import 'package:hojaty/features/hifz/data/datasources/hifz_surah_roads_loader.dart';
import 'package:hojaty/features/hifz/data/repositories/hifz_repository_impl.dart';
import 'package:hojaty/features/hifz/domain/repositories/hifz_repository.dart';
import 'package:hojaty/features/hifz/domain/usecases/calculate_spaced_review.dart';
import 'package:hojaty/features/hifz/engine/hifz_audio_handler.dart';
import 'package:hojaty/features/hifz/engine/hifz_notification_scheduler.dart';
import 'package:hojaty/features/hifz/engine/hifz_recorder_service.dart';
import 'package:hojaty/features/hifz/engine/tilawa_engine.dart';
import 'package:hojaty/features/hifz/engine/tilawa_platform_channel.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_cubit.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_recitation_cubit.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_station_cubit.dart';
import 'package:hojaty/features/quran/data/datasources/quran_local_data_source.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_bloc.dart';
import 'package:hojaty/features/radio/services/radio_audio_player_service.dart';

Future<void> initHifzInjector() async {
  // Data Sources
  injector.registerLazySingleton<HifzLocalDao>(() => HifzLocalDao());
  injector.registerLazySingleton<HifzSurahRoadsLoader>(
    () => HifzSurahRoadsLoader(),
  );
  injector.registerLazySingleton<HifzQuranTextResolver>(
    () => HifzQuranTextResolver(
      quranBloc: injector<QuranBloc>(),
      quranLocalDataSource: injector<QuranLocalDataSource>(),
    ),
  );
  injector.registerLazySingleton<AudioCacheManager>(
    () => AudioCacheManager(
      dio: injector<Dio>(),
      localDao: injector<HifzLocalDao>(),
    ),
  );

  // Repository
  injector.registerLazySingleton<HifzRepository>(
    () => HifzRepositoryImpl(
      localDao: injector<HifzLocalDao>(),
      roadsLoader: injector<HifzSurahRoadsLoader>(),
    ),
  );

  // UseCases & Engines
  injector.registerLazySingleton<CalculateSpacedReview>(
    () => const CalculateSpacedReview(),
  );
  injector.registerLazySingleton<HifzNotificationScheduler>(
    () => const HifzNotificationScheduler(),
  );
  injector.registerLazySingleton<HifzAudioHandler>(
    () => HifzAudioHandler(
      radioPlayerService: injector<RadioAudioPlayerService>(),
    ),
  );
  injector.registerLazySingleton<HifzRecorderService>(
    () => HifzRecorderService(),
  );
  injector.registerLazySingleton<TilawaEngine>(
    () => TilawaPlatformChannel(),
  );

  // Cubits
  injector.registerLazySingleton<HifzHubCubit>(
    () => HifzHubCubit(
      repository: injector<HifzRepository>(),
      cacheManager: injector<AudioCacheManager>(),
      notificationScheduler: injector<HifzNotificationScheduler>(),
      radioPlayerService: injector<RadioAudioPlayerService>(),
    ),
  );
  injector.registerFactory<HifzStationCubit>(
    () => HifzStationCubit(
      repository: injector<HifzRepository>(),
      textResolver: injector<HifzQuranTextResolver>(),
      cacheManager: injector<AudioCacheManager>(),
      audioHandler: injector<HifzAudioHandler>(),
      recorderService: injector<HifzRecorderService>(),
    ),
  );
  injector.registerFactory<HifzRecitationCubit>(
    () => HifzRecitationCubit(
      engine: injector<TilawaEngine>(),
      repository: injector<HifzRepository>(),
      cacheManager: injector<AudioCacheManager>(),
      audioHandler: injector<HifzAudioHandler>(),
      recorderService: injector<HifzRecorderService>(),
      radioPlayerService: injector<RadioAudioPlayerService>(),
    ),
  );
}
