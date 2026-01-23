import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/price_point.dart';

abstract class ChartRepository {
  Future<Either<Failure, List<PricePoint>>> getPriceHistory(String symbol);
  Stream<Either<Failure, PricePoint>> watchPriceUpdates(String symbol);
}