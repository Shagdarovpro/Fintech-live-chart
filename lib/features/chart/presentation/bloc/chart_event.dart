part of 'chart_bloc.dart';

abstract class ChartEvent extends Equatable {
  const ChartEvent();
  @override
  List<Object?> get props => [];
}

class StartWatchPrice extends ChartEvent {
  final String symbol;
  const StartWatchPrice(this.symbol);
  @override
  List<Object?> get props => [symbol];
}

// СОБЫТИЕ ДЛЯ ОДНОЙ НОВОЙ ТОЧКИ
class ChartDataUpdated extends ChartEvent {
  final PricePoint newPoint; // Именно PricePoint, не List
  const ChartDataUpdated(this.newPoint);

  @override
  List<Object?> get props => [newPoint];
}