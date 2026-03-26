import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class HistoryGraph extends StatelessWidget {
  final List<double> history;

  const HistoryGraph({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 100,
        gridData: FlGridData(show: true),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, _) => Text("Day ${value.toInt() + 1}"),
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, interval: 20),
          ),
        ),
        borderData: FlBorderData(show: true),
        lineBarsData: [
          LineChartBarData(
            spots: history
                .asMap()
                .entries
                .map((e) => FlSpot(e.key.toDouble(), e.value))
                .toList(),
            isCurved: true,
            barWidth: 4,
            dotData: FlDotData(show: true),
            color: Colors.green,
          ),
        ],
      ),
    );
  }
}
