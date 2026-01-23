import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:web_socket_channel/io.dart';
// Импорты должны быть чистыми:
import 'features/chart/data/datasources/chart_remote_data_source.dart';
import 'features/chart/data/repositories/chart_repository_impl.dart';
import 'features/chart/domain/repositories/chart_repository.dart'; // ПРОВЕРЬ ПУТЬ
import 'features/chart/domain/usecases/get_price_history.dart';
import 'features/chart/domain/usecases/watch_price_updates.dart';
import 'features/chart/presentation/bloc/chart_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Use cases
  sl.registerLazySingleton(() => WatchPriceUpdates(sl()));
  sl.registerLazySingleton(() => GetPriceHistory(sl()));

  // Repository
  // Регистрируем реализацию Impl ЧЕРЕЗ абстракцию ChartRepository
  sl.registerLazySingleton<ChartRepository>(
    () => ChartRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<ChartRemoteDataSource>(
    () => ChartRemoteDataSourceImpl(
      dio: sl(),
      channelFactory: (url) => IOWebSocketChannel.connect(Uri.parse(url)),
    ),
  );

  // Остальное (Bloc, External) остается как было...
  sl.registerFactory(() => ChartBloc(watchPriceUpdates: sl(), getPriceHistory: sl()));
  sl.registerLazySingleton(() => Dio());
}