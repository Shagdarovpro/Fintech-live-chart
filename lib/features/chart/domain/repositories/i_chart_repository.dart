import 'package:fpdart/fpdart.dart';
import '../entities/price_point.dart';
import '../../../../core/error/failures.dart';

abstract class IChartRepository {
  /// Стрим, который поставляет новые точки цены.
  /// Используем Either для обработки ошибок в функциональном стиле.
  Stream<Either<Failure, PricePoint>> watchPriceUpdates(String symbol);
}