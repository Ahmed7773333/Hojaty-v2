import 'package:dio/dio.dart';
import 'package:hojaty/core/di/injector.dart';
import 'package:hojaty/features/zakat/data/datasources/zakat_local_data_source.dart';
import 'package:hojaty/features/zakat/data/datasources/zakat_market_remote_data_source.dart';
import 'package:hojaty/features/zakat/data/repositories/zakat_repository_impl.dart';
import 'package:hojaty/features/zakat/domain/repositories/zakat_repository.dart';
import 'package:hojaty/features/zakat/domain/services/zakat_calculator.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';

const String zakatPublicDioInstanceName = 'zakatPublicDio';

Future<void> initZakatInjector() async {
  // Dedicated unauthenticated Dio for public third-party APIs (never leaks
  // app Bearer tokens or triggers login redirects on 401/403).
  if (!injector.isRegistered<Dio>(instanceName: zakatPublicDioInstanceName)) {
    injector.registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 12),
          receiveTimeout: const Duration(seconds: 12),
          headers: const {'accept': 'application/json'},
        ),
      ),
      instanceName: zakatPublicDioInstanceName,
    );
  }
  injector.registerLazySingleton<ZakatLocalDataSource>(
    () => ZakatLocalDataSource(),
  );
  injector.registerLazySingleton<ZakatMarketRemoteDataSource>(
    () => ZakatMarketRemoteDataSource(
      dio: injector<Dio>(instanceName: zakatPublicDioInstanceName),
    ),
  );
  injector.registerLazySingleton<ZakatRepository>(
    () => ZakatRepositoryImpl(
      localDataSource: injector(),
      remoteDataSource: injector(),
    ),
  );
  injector.registerLazySingleton<ZakatCalculator>(() => const ZakatCalculator());
  injector.registerFactory<ZakatBloc>(
    () => ZakatBloc(repository: injector(), calculator: injector()),
  );
}
