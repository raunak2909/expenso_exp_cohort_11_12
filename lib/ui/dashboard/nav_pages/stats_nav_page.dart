import 'package:expenso_exp_cohort_11_12/data/local/models/filtered_exp_model.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class StatsNavPage extends StatelessWidget {
  List<FilteredExpModel> mFilterData = [
    FilteredExpModel(title: "Jan", bal: 40000, allExp: []),
    FilteredExpModel(title: "Feb", bal: 50000, allExp: []),
    FilteredExpModel(title: "Mar", bal: 60000, allExp: []),
    FilteredExpModel(title: "Apr", bal: 30000, allExp: []),
    FilteredExpModel(title: "May", bal: 70000, allExp: []),
    FilteredExpModel(title: "Jun", bal: 20000, allExp: []),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Center(
        child: Container(
          padding: EdgeInsets.all(11),
          decoration: BoxDecoration(color: Colors.pink.shade100),
          width: double.infinity,
          height: 250,
          child: BarChart(
            BarChartData(
              maxY: 100000,
              barGroups: List.generate(mFilterData.length, (index) {
                return BarChartGroupData(
                  x: index,
                  barRods: [
                    BarChartRodData(toY: mFilterData[index].bal.toDouble(), color: Colors.white,
                    borderRadius: BorderRadius.circular(5), width: 20),
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

/// Login
/// Session
/// Stats page with filter
/// Different Charts implementation - Line, Pie, HorizontalBar
