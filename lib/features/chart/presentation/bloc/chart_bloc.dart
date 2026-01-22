import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart'; // Для обработки Either

import '../../../../core/error/failures.dart';
import '../../domain/entities/price_point.dart';
import '../../domain/usecases/watch_price_updates.dart';
import 'chart_event.dart';
import 'chart_state.dart';

class ChartBloc extends Bloc<ChartEvent, ChartState> {
  final WatchPriceUpdates watchPriceUpdates;
  
  // Храним подписку, чтобы иметь возможность вручную остановить её при смене символа
  StreamSubscription? _priceSubscription;

  ChartBloc({required this.watchPriceUpdates}) : super(ChartInitial()) {
    on<StartWatchPrice>(_onStartWatch);
    on<ChangeSymbol>(_onChangeSymbol);
  }

  /// Обработка события смены валютной пары
  Future<void> _onChangeSymbol(
    ChangeSymbol event, 
    Emitter<ChartState> emit,
  ) async {
    // 1. Принудительно закрываем текущий стрим
    await _priceSubscription?.cancel();
    _priceSubscription = null;

    // 2. Сбрасываем состояние в Loading и очищаем точки
    emit(ChartLoading());

    // 3. Запускаем новый стрим через добавление события StartWatchPrice
    add(StartWatchPrice(event.symbol));
  }

  /// Основной метод запуска прослушивания цен
  Future<void> _onStartWatch(
    StartWatchPrice event, 
    Emitter<ChartState> emit,
  ) async {
    // Если мы только начали, показываем загрузку
    if (state.points.isEmpty) {
      emit(ChartLoading());
    }

    // emit.forEach — лучший способ работы со стримами в Bloc 2026.
    // Он автоматически закроет стрим, если придет новое событие того же типа.
    await emit.forEach<Either<Failure, PricePoint>>(
      // Мы можем добавить .throttleTime здесь, если хотим ограничить поток данных на уровне источника
      watchPriceUpdates(event.symbol),
      onData: (eitherResult) {
        return eitherResult.fold(
          (failure) => ChartError(failure.message),
          (newPoint) {
            // Берем текущий список, создаем новый и добавляем точку (Immutability)
            final currentPoints = List<PricePoint>.from(state.points);
            
            currentPoints.add(newPoint);
            
            // Ограничиваем список для оптимизации рендеринга (график скользит влево)
            if (currentPoints.length > 50) {
              currentPoints.removeAt(0);
            }
            
            return ChartDataUpdated(currentPoints);
          },
        );
      },
      onError: (error, stackTrace) => ChartError("Connection lost: $error"),
    );
  }

  // Обязательно очищаем ресурсы, чтобы не было утечек памяти
  @override
  Future<void> close() {
    _priceSubscription?.cancel();
    return super.close();
  }
}