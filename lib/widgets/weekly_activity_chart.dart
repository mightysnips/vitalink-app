import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:vitalink/theme/app_theme.dart';

class WeeklyActivityChart extends StatelessWidget {
  const WeeklyActivityChart({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.7,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: 12, // Max appointments in a day
              barTouchData: BarTouchData(enabled: false),
              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: getWeekDayTitles,
                    reservedSize: 38,
                  ),
                ),
                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              gridData: FlGridData(show: false),
              borderData: FlBorderData(show: false),
              barGroups: getBarGroups(),
            ),
          ),
        ),
      ),
    );
  }

  // Helper to create the bars with fake data
  List<BarChartGroupData> getBarGroups() {
    return [
      makeGroupData(0, 5), // Monday
      makeGroupData(1, 8), // Tuesday
      makeGroupData(2, 6), // Wednesday
      makeGroupData(3, 7), // Thursday
      makeGroupData(4, 9), // Friday
      makeGroupData(5, 3), // Saturday
      makeGroupData(6, 2), // Sunday
    ];
  }

  // Helper to style each bar
  BarChartGroupData makeGroupData(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          gradient: const LinearGradient(
            colors: [AppTheme.primaryBlue, AppTheme.secondaryGreen],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
          width: 20,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(6),
            topRight: Radius.circular(6),
          ),
        ),
      ],
    );
  }

  // Helper to create the labels for the bottom axis
  Widget getWeekDayTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Colors.grey,
      fontWeight: FontWeight.bold,
      fontSize: 14,
    );
    String text;
    switch (value.toInt()) {
      case 0:
        text = 'Mon';
        break;
      case 1:
        text = 'Tue';
        break;
      case 2:
        text = 'Wed';
        break;
      case 3:
        text = 'Thu';
        break;
      case 4:
        text = 'Fri';
        break;
      case 5:
        text = 'Sat';
        break;
      case 6:
        text = 'Sun';
        break;
      default:
        text = '';
        break;
    }
    
    // --- THIS IS THE FINAL CORRECTED LINE ---
    // We now return the Text widget directly.
    return Text(text, style: style);
  }
}