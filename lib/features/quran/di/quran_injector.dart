import 'package:hojaty/core/di/injector.dart';
import 'package:hojaty/features/quran/data/datasources/quran_checkpoint_local_data_source.dart';
import 'package:hojaty/features/quran/data/datasources/quran_local_data_source.dart';
import 'package:hojaty/features/quran/data/repositories/quran_repository_impl.dart';
import 'package:hojaty/features/quran/data/services/quran_page_share_service.dart';
import 'package:hojaty/features/quran/domain/repositories/quran_repository.dart';
import 'package:hojaty/features/quran/domain/usecases/get_all_last_pages_usecase.dart';
import 'package:hojaty/features/quran/domain/usecases/get_last_read_page_usecase.dart';
import 'package:hojaty/features/quran/domain/usecases/get_quran_pages_usecase.dart';
import 'package:hojaty/features/quran/domain/usecases/get_selected_qirat_usecase.dart';
import 'package:hojaty/features/quran/domain/usecases/save_last_read_page_usecase.dart';
import 'package:hojaty/features/quran/domain/usecases/save_selected_qirat_usecase.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_bloc.dart';

Future<void> initQuranInjector() async {
  // Data Source
  injector.registerLazySingleton<QuranLocalDataSource>(
    () => const QuranLocalDataSource(),
  );
  injector.registerLazySingleton<QuranCheckpointLocalDataSource>(
    () => const QuranCheckpointLocalDataSource(),
  );

  // Repository
  injector.registerLazySingleton<QuranRepository>(
    () => QuranRepositoryImpl(localDataSource: injector()),
  );

  // UseCases
  injector.registerLazySingleton(
    () => GetQuranPagesUseCase(injector()),
  );
  injector.registerLazySingleton(
    () => GetLastReadPageUseCase(injector()),
  );
  injector.registerLazySingleton(
    () => GetAllLastPagesUseCase(injector()),
  );
  injector.registerLazySingleton(
    () => SaveLastReadPageUseCase(injector()),
  );
  injector.registerLazySingleton(
    () => GetSelectedQiratUseCase(injector()),
  );
  injector.registerLazySingleton(
    () => SaveSelectedQiratUseCase(injector()),
  );

  // Services
  injector.registerLazySingleton<QuranPageShareService>(
    () => const QuranPageShareService(),
  );

  // BLoC
  injector.registerLazySingleton(
    () => QuranBloc(
      getQuranPagesUseCase: injector(),
      getLastReadPageUseCase: injector(),
      getAllLastPagesUseCase: injector(),
      saveLastReadPageUseCase: injector(),
      getSelectedQiratUseCase: injector(),
      saveSelectedQiratUseCase: injector(),
    ),
  );
}
