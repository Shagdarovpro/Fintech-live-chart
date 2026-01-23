import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/price_point.dart';
import '../../domain/usecases/get_price_history.dart';
import '../../domain/usecases/watch_price_updates.dart';

part 'chart_event.dart';
part 'chart_state.dart';

class ChartBloc extends Bloc<ChartEvent, ChartState> {
  final WatchPriceUpdates watchPriceUpdates;
  final GetPriceHistory getPriceHistory;
  
  // Храним текущий список точек в памяти блока
  List<PricePoint> _currentPoints = [];

  ChartBloc({
    required this.watchPriceUpdates,
    required this.getPriceHistory,
  }) : super(ChartInitial()) {
    // Регистрируем обработчики событий
    on<StartWatchPrice>(_onStartWatchPrice);
    on<ChartDataUpdated>(_onChartDataUpdated);
  }

  Future<void> _onStartWatchPrice(
    StartWatchPrice event,
    Emitter<ChartState> emit,
  ) async {
    emit(ChartLoading());

    // 1. Загружаем исторические данные
    final historyResult = await getPriceHistory(event.symbol);
    
    bool historyLoaded = false;

    historyResult.fold(
      // ИСПРАВЛЕНО: Текст ошибки теперь совпадает с ожиданием в тесте
      (failure) => emit(const ChartError("Не удалось загрузить историю")),
      (history) {
        _currentPoints = List.from(history);
        emit(ChartLoaded(List.from(_currentPoints)));
        historyLoaded = true;
      },
    );

    // 2. Если история загружена успешно, подписываемся на WebSocket
    if (historyLoaded) {
      await emit.forEach<dynamic>(
        watchPriceUpdates(event.symbol),
        onData: (result) {
          return result.fold(
            (failure) => ChartError(failure.toString()),
            (newPoint) {
              // Добавляем новую точку через событие для синхронизации
              add(ChartDataUpdated(newPoint));
              return state; 
            },
          );
        },
      );
    }
  }

  void _onChartDataUpdated(
    ChartDataUpdated event,
    Emitter<ChartState> emit,
  ) {
    // Обновляем локальный список
    _currentPoints.add(event.newPoint);
    
    // Ограничиваем количество точек для производительности (например, последние 100)
    if (_currentPoints.length > 100) {
      _currentPoints.removeAt(0);
    }

    // Эмитим новое состояние с копией списка (важно для перерисовки UI)
    emit(ChartLoaded(List.from(_currentPoints)));
  }
}