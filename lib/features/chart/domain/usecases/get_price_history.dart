import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/price_point.dart';
import '../repositories/chart_repository.dart';

class GetPriceHistory {
  final ChartRepository repository;

  GetPriceHistory(this.repository);

  Future<Either<Failure, List<PricePoint>>> call(String symbol) async {
    return await repository.getPriceHistory(symbol);
  }
}