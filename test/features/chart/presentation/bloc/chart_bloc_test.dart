import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fintech_live_chart/core/error/failures.dart';
import 'package:fintech_live_chart/features/chart/domain/entities/price_point.dart';
import 'package:fintech_live_chart/features/chart/domain/usecases/get_price_history.dart';
import 'package:fintech_live_chart/features/chart/domain/usecases/watch_price_updates.dart';
import 'package:fintech_live_chart/features/chart/presentation/bloc/chart_bloc.dart';

// Моки для зависимостей
class MockWatchPriceUpdates extends Mock implements WatchPriceUpdates {}
class MockGetPriceHistory extends Mock implements GetPriceHistory {}

void main() {
  late ChartBloc bloc;
  late MockWatchPriceUpdates mockWatchPriceUpdates;
  late MockGetPriceHistory mockGetPriceHistory;

  setUp(() {
    mockWatchPriceUpdates = MockWatchPriceUpdates();
    mockGetPriceHistory = MockGetPriceHistory();
    bloc = ChartBloc(
      watchPriceUpdates: mockWatchPriceUpdates,
      getPriceHistory: mockGetPriceHistory,
    );
  });

  tearDown(() {
    bloc.close();
  });

  const tSymbol = 'BTCUSDT';
  const tErrorText = "Не удалось загрузить историю";

  final tPricePointHistory = [
    PricePoint(timestamp: DateTime(2023, 1, 1, 10, 0), price: 20000.0),
    PricePoint(timestamp: DateTime(2023, 1, 1, 10, 1), price: 20100.0),
  ];
  
  final tPricePointSocket = PricePoint(
    timestamp: DateTime(2023, 1, 1, 10, 2), 
    price: 20200.0,
  );

  group('ChartBloc Tests', () {
    
    blocTest<ChartBloc, ChartState>(
      'должен эмитить [Loading, Loaded, Loaded] при успешном получении данных',
      build: () {
        when(() => mockGetPriceHistory(any()))
            .thenAnswer((_) async => Right(tPricePointHistory));
        when(() => mockWatchPriceUpdates(any()))
            .thenAnswer((_) => Stream.value(Right(tPricePointSocket)));
        return bloc;
      },
      act: (bloc) => bloc.add(const StartWatchPrice(tSymbol)),
      expect: () => [
        ChartLoading(),
        ChartLoaded(tPricePointHistory),
        ChartLoaded([...tPricePointHistory, tPricePointSocket]),
      ],
    );

    blocTest<ChartBloc, ChartState>(
      'должен эмитить [Loading, Error] если загрузка истории провалилась',
      build: () {
        when(() => mockGetPriceHistory(any()))
            .thenAnswer((_) async => const Left(ServerFailure('Server Error')));
        when(() => mockWatchPriceUpdates(any()))
            .thenAnswer((_) => const Stream.empty());
        return bloc;
      },
      act: (bloc) => bloc.add(const StartWatchPrice(tSymbol)),
      expect: () => [
        ChartLoading(),
        // Теперь ожидаем именно ту строку, которую мы пропишем в BLoC
        const ChartError(tErrorText),
      ],
      verify: (_) {
        verify(() => mockGetPriceHistory(tSymbol)).called(1);
        verifyNever(() => mockWatchPriceUpdates(tSymbol));
      },
    );
  });
}