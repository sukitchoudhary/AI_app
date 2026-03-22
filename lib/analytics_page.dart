import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // Ensure 'pub get' was run

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Performance Analytics")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Score Progression", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Line Chart for Score Trends
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: true),
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        const FlSpot(0, 60),
                        const FlSpot(1, 65),
                        const FlSpot(2, 72),
                        const FlSpot(3, 78),
                      ],
                      isCurved: true,
                      color: Colors.deepPurple,
                      barWidth: 4,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),
            const Text("Weak Areas (Pie Chart)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Pie Chart for Weakness Detection
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(color: Colors.red, value: 40, title: 'HR', radius: 50),
                    PieChartSectionData(color: Colors.blue, value: 30, title: 'Tech', radius: 50),
                    PieChartSectionData(color: Colors.orange, value: 30, title: 'Logic', radius: 50),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Personalized Recommendations
            const Card(
              child: ListTile(
                leading: Icon(Icons.star, color: Colors.amber),
                title: Text("Recommendation"),
                subtitle: Text("Focus on 'Conciseness' in your Technical interviews. You tend to ramble when explaining code."),
              ),
            ),
          ],
        ),
      ),
    );
  }
}