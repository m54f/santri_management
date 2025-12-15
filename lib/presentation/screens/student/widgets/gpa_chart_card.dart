import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../../data/models/grade_model.dart';

class GPAChartCard extends StatelessWidget {
  final List<Grade> grades;

  const GPAChartCard({super.key, required this.grades});

  @override
  Widget build(BuildContext context) {
    final gpaData = _calculateGPABySemester(grades);

    // If no data or only 1 semester, don't show chart yet or show empty state
    if (gpaData.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Academic Performance History',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.70,
            child: LineChart(
              _mainData(gpaData),
            ),
          ),
        ],
      ),
    );
  }

  // Logic to calculate GPA per semester
  List<FlSpot> _calculateGPABySemester(List<Grade> grades) {
    Map<int, List<double>> semesterGrades = {};

    for (var grade in grades) {
      // Parse semester string to int, default to 0 if fails
      int sem = int.tryParse(grade.semester) ?? 0;
      if (sem == 0) continue;

      if (!semesterGrades.containsKey(sem)) {
        semesterGrades[sem] = [];
      }

      if (grade.predicate != null) {
        semesterGrades[sem]!.add(_getPointsFromPredicate(grade.predicate!));
      }
    }

    List<FlSpot> spots = [];
    final sortedSemesters = semesterGrades.keys.toList()..sort();

    for (var sem in sortedSemesters) {
      final points = semesterGrades[sem]!;
      if (points.isNotEmpty) {
        final gpa = points.reduce((a, b) => a + b) / points.length;
        spots.add(FlSpot(sem.toDouble(), double.parse(gpa.toStringAsFixed(2))));
      }
    }

    return spots;
  }

  double _getPointsFromPredicate(String predicate) {
    switch (predicate) {
      case 'A': return 4.0;
      case 'B': return 3.0;
      case 'C': return 2.0;
      case 'D': return 1.0;
      default: return 0.0;
    }
  }

  LineChartData _mainData(List<FlSpot> spots) {
    // Determine X axis range (Semesters)
    double minX = 1;
    double maxX = 6; // Default to 6 semesters (3 years)
    if (spots.isNotEmpty) {
      maxX = spots.last.x > 6 ? spots.last.x : 6;
    }

    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: true,
        horizontalInterval: 1,
        verticalInterval: 1,
        getDrawingHorizontalLine: (value) {
          return const FlLine(
            color: Color(0xffe7e8ec),
            strokeWidth: 1,
          );
        },
        getDrawingVerticalLine: (value) {
          return const FlLine(
            color: Color(0xffe7e8ec),
            strokeWidth: 1,
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            getTitlesWidget: (value, meta) {
              return Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  'Sem ${value.toInt()}',
                  style: const TextStyle(
                    color: Color(0xff68737d),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              );
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 1,
            getTitlesWidget: (value, meta) {
              return Text(
                value.toInt().toString(),
                style: const TextStyle(
                  color: Color(0xff67727d),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
                textAlign: TextAlign.left,
              );
            },
            reservedSize: 30,
          ),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border.all(color: const Color(0xff37434d).withOpacity(0.1)),
      ),
      minX: minX,
      maxX: maxX,
      minY: 0,
      maxY: 4,
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          gradient: const LinearGradient(
            colors: [
              Color(0xFF23b6e6),
              Color(0xFF02d39a),
            ],
          ),
          barWidth: 5,
          isStrokeCapRound: true,
          dotData: const FlDotData(
            show: true,
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                const Color(0xFF23b6e6).withOpacity(0.3),
                const Color(0xFF02d39a).withOpacity(0.3),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
