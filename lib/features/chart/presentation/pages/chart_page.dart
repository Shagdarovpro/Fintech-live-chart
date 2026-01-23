import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/chart_bloc.dart';
import '../widgets/price_chart.dart';

class ChartPage extends StatelessWidget {
  const ChartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E11),
      appBar: AppBar(
        title: const Text('BTC/USDT Live'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: BlocBuilder<ChartBloc, ChartState>(
        builder: (context, state) {
          if (state is ChartInitial || state is ChartLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFF0B90B)),
            );
          } else if (state is ChartLoaded) {
            final latestPrice = state.points.last.price;
            
            return Column(
              children: [
                const SizedBox(height: 20),
                Text(
                  '${latestPrice.toStringAsFixed(2)} USDT',
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'Live Price',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    // УБРАНО const ПЕРЕД PriceChart
                    child: PriceChart(points: state.points), 
                  ),
                ),
                const SizedBox(height: 40),
              ],
            );
          } else if (state is ChartError) {
            return Center(
              child: Text(
                'Ошибка: ${state.message}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}