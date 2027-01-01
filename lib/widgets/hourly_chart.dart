import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';

class HourlyChart extends StatelessWidget {
  const HourlyChart({Key? key, required this.hours}) : super(key: key);
  final List<HourModel> hours;

  // Hide the first/last label when it's not on a regular step.
  Widget _label(double value, TitleMeta meta, String text) {
    final isEdge = value == meta.min || value == meta.max;
    if (isEdge && value % meta.appliedInterval != 0) {
      return const SizedBox.shrink();
    }
    return Text(text, style: const TextStyle(fontSize: 11));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 4,
                getTitlesWidget: (value, meta) =>
                    _label(value, meta, '${value.toInt()}:00'),
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 34,
                getTitlesWidget: (value, meta) =>
                    _label(value, meta, '${value.toInt()}°'),
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              barWidth: 3,
              dotData: const FlDotData(show: false),
              spots: [
                for (var i = 0; i < hours.length; i++)
                  FlSpot(i.toDouble(), hours[i].temp),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
