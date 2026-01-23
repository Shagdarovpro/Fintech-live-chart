import 'package:fpdart/fpdart.dart';
import '../entities/price_point.dart';
import '../repositories/chart_repository.dart';
import '../../../../core/error/failures.dart';

class WatchPriceUpdates {
  final ChartRepository repository;

  WatchPriceUpdates(this.repository);

  Stream<Either<Failure, PricePoint>> call(String symbol) {
    return repository.watchPriceUpdates(symbol);
  }
}