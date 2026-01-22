import 'package:get_it/get_it.dart';
import 'features/chart/data/datasources/chart_remote_data_source.dart';
import 'features/chart/data/repositories/chart_repository_impl.dart';
import 'features/chart/domain/repositories/i_chart_repository.dart';
import 'features/chart/domain/usecases/watch_price_updates.dart';
import 'features/chart/presentation/bloc/chart_bloc.dart';

final sl = GetIt.instance; // sl - Service Locator

Future<void> init() async {
  // BLoC
  sl.registerFactory(() => ChartBloc(watchPriceUpdates: sl()));

  // Use cases
  sl.registerLazySingleton(() => WatchPriceUpdates(sl()));

  // Repository
  sl.registerLazySingleton<IChartRepository>(
    () => ChartRepositoryImpl(sl()),
  );

  // Data sources
  sl.registerLazySingleton<IChartRemoteDataSource>(
    () => ChartRemoteDataSourceImpl(),
  );
}