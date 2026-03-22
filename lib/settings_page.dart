import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings & Profile")),
      body: ListView(
        children: [
          const UserAccountsDrawerHeader(
            currentAccountPicture: CircleAvatar(child: Icon(Icons.person, size: 40)),
            accountName: Text("Candidate Name"),
            accountEmail: Text("candidate@example.com"),
            decoration: BoxDecoration(color: Colors.deepPurple),
          ),
          ListTile(
            leading: const Icon(Icons.picture_as_pdf),
            title: const Text("Export Progress Report (PDF)"),
            onTap: () { /* Add PDF logic later */ },
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text("Feedback History"),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}