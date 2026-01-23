import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/price_point.dart';
import '../../domain/repositories/chart_repository.dart';
import '../datasources/chart_remote_data_source.dart';

class ChartRepositoryImpl implements ChartRepository {
  final ChartRemoteDataSource remoteDataSource;

  ChartRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<PricePoint>>> getPriceHistory(String symbol) async {
    try {
      final history = await remoteDataSource.getPriceHistory(symbol);
      return Right(history);
    } catch (e) {
      // ИСПРАВЛЕНО: Убрали 'message:'
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, PricePoint>> watchPriceUpdates(String symbol) {
    try {
      return remoteDataSource.watchPriceUpdates(symbol).map(
        (pricePoint) => Right<Failure, PricePoint>(pricePoint),
      ).handleError((error) {
        // ИСПРАВЛЕНО: Убрали 'message:' здесь тоже
        return Left<Failure, PricePoint>(ServerFailure(error.toString()));
      });
    } catch (e) {
      return Stream.value(Left(ServerFailure(e.toString())));
    }
  }
}