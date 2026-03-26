import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class SeverityPieChart extends StatelessWidget {
  final double severity;

  const SeverityPieChart({super.key, required this.severity});

  @override
  Widget build(BuildContext context) {
    final safeSeverity = severity < 0.01 ? 0.01 : severity;

    return PieChart(
      PieChartData(
        centerSpaceRadius: 60,
        sections: [
          PieChartSectionData(
            value: safeSeverity,
            color: _getColor(severity),
            title: "${(severity * 100).toInt()}%",
          ),
          PieChartSectionData(
            value: 1 - safeSeverity,
            color: Colors.grey.shade300,
            title: "",
          ),
        ],
      ),
      swapAnimationDuration: const Duration(milliseconds: 800),
    );
  }

  Color _getColor(double v) {
    if (v < 0.4) return Colors.green;
    if (v < 0.7) return Colors.orange;
    return Colors.red;
  }
}
