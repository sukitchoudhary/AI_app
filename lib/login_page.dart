import 'package:flutter/material.dart';
import 'navigation_holder.dart'; // To go to the app after login

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.psychology, size: 80, color: Colors.deepPurple),
            const SizedBox(height: 20),
            const Text("Interview Mastery AI",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text("Login to start practicing", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 40),
            const TextField(
              decoration: InputDecoration(labelText: "Email", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(labelText: "Password", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
                onPressed: () {
                  // For now, this bypasses actual auth and goes to the app
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const NavigationHolder()),
                  );
                },
                child: const Text("LOGIN"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}