// ignore_for_file: deprecated_member_use

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class SeverityBarChart extends StatelessWidget {
  final double severity;

  const SeverityBarChart({super.key, required this.severity});

  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        maxY: 100,
        barGroups: [
          BarChartGroupData(
            x: 0,
            barRods: [
              BarChartRodData(
                toY: severity * 100,
                width: 25,
                color: _getColor(severity),
              ),
            ],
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
