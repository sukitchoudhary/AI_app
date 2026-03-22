import 'package:flutter/material.dart';

class LibraryPage extends StatelessWidget {
  final List<Map<String, String>> questions = [
    {"q": "Tell me about yourself.", "type": "Behavioral"},
    {"q": "What is your greatest strength?", "type": "Behavioral"},
    {"q": "Explain Polmorphism in OOP.", "type": "Technical"},
    {"q": "How do you handle conflict with a coworker?", "type": "HR"},
    {"q": "Tell me about yourself.", "type": "Behavioral"},
    {"q": "What is your greatest strength?", "type": "Behavioral"},
    {"q": "Explain Polymorphism in OOP.", "type": "Technical"},
    {"q": "How do you handle conflict with a coworker?", "type": "HR"},
    {"q": "Describe a difficult project you managed.", "type": "Behavioral"},
    {"q": "What is a 'deadlock' in OS?", "type": "Technical"},
    {"q": "Why do you want to work for this company?", "type": "HR"},
    {"q": "Explain the concept of Dependency Injection.", "type": "Technical"},
    {"q": "Where do you see yourself in 5 years?", "type": "HR"},
    {"q": "How do you stay updated with new technology?", "type": "Behavioral"},
    // You can add more questions here to reach the requirement
  ];

  LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Question Library")),
      body: ListView.builder(
        itemCount: questions.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(child: Text("${index + 1}")),
            title: Text(questions[index]["q"]!),
            subtitle: Text(questions[index]["type"]!),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            onTap: () {
              // Logic to show sample answers
            },
          );
        },
      ),
    );
  }
}