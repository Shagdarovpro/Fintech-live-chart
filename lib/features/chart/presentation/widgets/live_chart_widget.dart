import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/price_point.dart';

class LiveChartWidget extends StatelessWidget {
  final List<PricePoint> points;

  const LiveChartWidget({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) return const Center(child: CircularProgressIndicator());

    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false), // Для пет-проекта пока скроем оси
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: points.asMap().entries.map((e) {
              return FlSpot(e.key.toDouble(), e.value.price);
            }).toList(),
            isCurved: true,
            color: Colors.greenAccent,
            barWidth: 3,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: Colors.greenAccent.withValues(alpha: 0.1),
            ),
          ),
        ],
      ),
    );
  }
}