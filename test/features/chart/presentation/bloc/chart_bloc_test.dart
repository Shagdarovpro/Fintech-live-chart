import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fintech_live_chart/features/chart/domain/entities/price_point.dart';
import 'package:fintech_live_chart/features/chart/domain/usecases/watch_price_updates.dart';
import 'package:fintech_live_chart/features/chart/presentation/bloc/chart_bloc.dart';
import 'package:fintech_live_chart/features/chart/presentation/bloc/chart_event.dart';
import 'package:fintech_live_chart/features/chart/presentation/bloc/chart_state.dart';

// Создаем заглушку для нашего юзкейса
class MockWatchPriceUpdates extends Mock implements WatchPriceUpdates {}

void main() {
  late ChartBloc chartBloc;
  late MockWatchPriceUpdates mockWatchPriceUpdates;

  setUp(() {
    mockWatchPriceUpdates = MockWatchPriceUpdates();
    chartBloc = ChartBloc(watchPriceUpdates: mockWatchPriceUpdates);
  });

  tearDown(() {
    chartBloc.close();
  });

  final tPricePoint = PricePoint(timestamp: DateTime(2026), price: 50000.0);
  const tSymbol = 'BTCUSDT';

  test('Initial state should be ChartInitial', () {
    expect(chartBloc.state, isA<ChartInitial>());
  });

  blocTest<ChartBloc, ChartState>(
    'should emit [ChartLoading, ChartDataUpdated] when data is received successfully',
    build: () {
      // Настраиваем мок: когда вызывается юзкейс, возвращаем стрим с одной точкой
      when(() => mockWatchPriceUpdates(any()))
          .thenAnswer((_) => Stream.value(Right(tPricePoint)));
      return chartBloc;
    },
    act: (bloc) => bloc.add(const StartWatchPrice(tSymbol)),
    expect: () => [
      isA<ChartLoading>(),
      isA<ChartDataUpdated>().having((s) => s.points.first.price, 'price', 50000.0),
    ],
  );
}