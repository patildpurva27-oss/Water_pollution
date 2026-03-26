import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MultiParameterLineChart extends StatelessWidget {
  final Map<String, double> values;

  const MultiParameterLineChart({super.key, required this.values});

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
              getTitlesWidget: (value, _) {
                switch (value.toInt()) {
                  case 0:
                    return const Text("pH");
                  case 1:
                    return const Text("Turb");
                  case 2:
                    return const Text("BOD");
                  case 3:
                    return const Text("COD");
                  default:
                    return const Text("");
                }
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, interval: 20),
          ),
        ),
        borderData: FlBorderData(show: true),
        lineBarsData: [
          LineChartBarData(
            spots: [
              FlSpot(0, values["ph"] ?? 0),
              FlSpot(1, values["turbidity"] ?? 0),
              FlSpot(2, values["bod"] ?? 0),
              FlSpot(3, values["cod"] ?? 0),
            ],
            isCurved: true,
            barWidth: 4,
            dotData: FlDotData(show: true),
            color: Colors.blue,
          ),
        ],
      ),
    );
  }
}
