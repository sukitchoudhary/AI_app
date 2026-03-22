import 'package:flutter/material.dart';
import 'recording_page.dart';

class SetupPage extends StatefulWidget {
  const SetupPage({super.key});

  @override
  State<SetupPage> createState() => _SetupPageState();
}

class _SetupPageState extends State<SetupPage> {
  // Variables to hold user choices
  String selectedType = 'Behavioral';
  String selectedIndustry = 'Software Engineering';
  double difficulty = 1.0;

  // List of options for the dropdowns
  final List<String> interviewTypes = ['Behavioral', 'Technical', 'HR', 'Custom'];
  final List<String> industries = ['Software Engineering', 'Finance', 'Healthcare', 'Marketing'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Interview Setup"),
        backgroundColor: Colors.deepPurple.shade50,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Step 1: Select Type", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            DropdownButton<String>(
              value: selectedType,
              isExpanded: true,
              items: interviewTypes.map((String value) {
                return DropdownMenuItem<String>(value: value, child: Text(value));
              }).toList(),
              onChanged: (newValue) => setState(() => selectedType = newValue!),
            ),

            const SizedBox(height: 25),

            const Text("Step 2: Industry", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            DropdownButton<String>(
              value: selectedIndustry,
              isExpanded: true,
              items: industries.map((String value) {
                return DropdownMenuItem<String>(value: value, child: Text(value));
              }).toList(),
              onChanged: (newValue) => setState(() => selectedIndustry = newValue!),
            ),

            const SizedBox(height: 25),

            Text("Step 3: Difficulty Level (${_getDifficultyText()})",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Slider(
              value: difficulty,
              min: 1,
              max: 3,
              divisions: 2,
              activeColor: Colors.deepPurple,
              onChanged: (double value) => setState(() => difficulty = value),
            ),

            const Spacer(), // Pushes the button to the bottom

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RecordingPage(interviewType: selectedType),
                    ),
                  );
                  // This will eventually navigate to Page 3: Recording [cite: 17]
                  debugPrint("Setup Complete: $selectedType at level $difficulty");
                },
                child: const Text("CONFIRM & START", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getDifficultyText() {
    if (difficulty == 1) return "Junior";
    if (difficulty == 2) return "Mid-Level";
    return "Senior/Expert";
  }
}