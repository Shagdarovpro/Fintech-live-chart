import 'dart:async';
import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/price_point.dart';
import '../../domain/repositories/i_chart_repository.dart';
import '../datasources/chart_remote_data_source.dart';
import '../models/price_model.dart';

class ChartRepositoryImpl implements IChartRepository {
  final IChartRemoteDataSource remoteDataSource;

  ChartRepositoryImpl(this.remoteDataSource);

  @override
  Stream<Either<Failure, PricePoint>> watchPriceUpdates(String symbol) async* {
    try {
      final stream = remoteDataSource.watchPriceRaw(symbol);
      
      await for (final rawData in stream) {
        final model = PriceModel.fromJson(rawData);
        yield Right(model.toEntity());
      }
    } catch (e) {
      yield Left(ServerFailure('Ошибка подключения к бирже: $e'));
    }
  }
}