import '../../domain/entities/price_point.dart';

abstract class ChartState {
  final List<PricePoint> points;
  
  const ChartState(this.points);
}

// Начальное состояние
class ChartInitial extends ChartState {
  ChartInitial() : super([]);
}

// Состояние загрузки (первое подключение к сокету)
class ChartLoading extends ChartState {
  ChartLoading() : super([]);
}

// Состояние с данными (основное для графика)
class ChartDataUpdated extends ChartState {
  const ChartDataUpdated(super.points);
}

// Состояние ошибки
class ChartError extends ChartState {
  final String message;
  
  ChartError(this.message) : super([]);
}