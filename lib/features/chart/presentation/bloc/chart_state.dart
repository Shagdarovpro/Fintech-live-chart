part of 'chart_bloc.dart';

abstract class ChartState extends Equatable {
  const ChartState();
  
  @override
  List<Object?> get props => [];
}

class ChartInitial extends ChartState {}

class ChartLoading extends ChartState {}

// Вот этот класс, который "не видит" твой ChartPage
class ChartLoaded extends ChartState {
  final List<PricePoint> points;

  const ChartLoaded(this.points);

  @override
  List<Object?> get props => [points];
}

class ChartError extends ChartState {
  final String message;

  const ChartError(this.message);

  @override
  List<Object?> get props => [message];
}