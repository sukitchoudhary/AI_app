import 'package:flutter/material.dart';

class FeedbackPage extends StatelessWidget {
  const FeedbackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Performance Analysis")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Overall Score: 72%",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
            const SizedBox(height: 20),

            // Score Breakdown (Requirement: Page 4 Metrics)
            _buildScoreBar("Relevance", 0.60, Colors.blue),
            _buildScoreBar("Confidence", 0.20, Colors.green),
            _buildScoreBar("Conciseness", 0.10, Colors.orange),
            _buildScoreBar("Structure", 0.10, Colors.purple),

            const Divider(height: 40),

            const Text("AI Insights", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // Filler Word Detection (Requirement: Page 4 AI Insights)
            const Card(
              color: Color(0xFFFFF3E0),
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.warning, color: Colors.orange),
                      title: Text("Filler Word Detected"),
                      subtitle: Text("You used 'um' and 'like' 5 times. Try to pause instead."),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Suggested Improvements
            const Text("Suggested Rewrite:", style: TextStyle(fontWeight: FontWeight.bold)),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
              child: const Text(
                "Instead of 'I did stuff with Java', try 'I architected scalable solutions using Java to improve system efficiency by 15%.'",
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBar(String label, double percent, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$label (${(percent * 100).toInt()}%)"),
          const SizedBox(height: 5),
          LinearProgressIndicator(
            value: percent,
            backgroundColor: Colors.grey.shade200,
            color: color,
            minHeight: 10,
          ),
        ],
      ),
    );
  }
}