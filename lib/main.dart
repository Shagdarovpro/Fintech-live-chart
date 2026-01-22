import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'injection_container.dart' as di;
import 'features/chart/presentation/bloc/chart_bloc.dart';
import 'features/chart/presentation/bloc/chart_event.dart';
import 'features/chart/presentation/bloc/chart_state.dart';
import 'features/chart/presentation/widgets/live_chart_widget.dart';

void main() async {
  // Гарантируем, что все фреймворк-связи инициализированы перед запуском
  WidgetsFlutterBinding.ensureInitialized();
  
  // Инициализация Service Locator (GetIt)
  await di.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fintech Live Chart 2026',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorSchemeSeed: Colors.greenAccent,
      ),
      home: const ChartPage(),
    );
  }
}

class ChartPage extends StatelessWidget {
  const ChartPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Предоставляем BLoC всему экрану и сразу запускаем поток для BTC
    return BlocProvider(
      create: (context) => di.sl<ChartBloc>()..add(const StartWatchPrice('BTCUSDT')),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Live Market'),
          centerTitle: true,
          elevation: 0,
        ),
        body: const ChartView(),
      ),
    );
  }
}

class ChartView extends StatelessWidget {
  const ChartView({super.key});

  @override
  Widget build(BuildContext context) {
    // Список валютных пар для выбора
    final List<String> symbols = ['BTCUSDT', 'ETHUSDT', 'SOLUSDT', 'BNBUSDT'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          const Text(
            "Select Asset",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          
          // Горизонтальный список выбора валют
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: symbols.map((symbol) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ActionChip(
                    label: Text(symbol.replaceAll('USDT', '')),
                    backgroundColor: Colors.grey[900],
                    onPressed: () {
                      // Отправляем событие смены символа в BLoC
                      context.read<ChartBloc>().add(ChangeSymbol(symbol));
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Основная карточка с графиком
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: BlocBuilder<ChartBloc, ChartState>(
                  builder: (context, state) {
                    if (state is ChartLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is ChartDataUpdated) {
                      return LiveChartWidget(points: state.points);
                    } else if (state is ChartError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: const TextStyle(color: Colors.redAccent),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }
                    return const Center(child: Text('Select an asset to start'));
                  },
                ),
              ),
            ),
          ),
          
          const Expanded(
            flex: 1,
            child: Center(
              child: Text(
                "Real-time data provided by Binance WebSocket API\nThrottled at 50ms for performance.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white38, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}