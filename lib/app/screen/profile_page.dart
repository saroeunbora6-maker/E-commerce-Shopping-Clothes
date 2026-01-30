import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/model/user_sesion.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserSession.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              child: Text(
                user?.name[0].toUpperCase() ?? "U",
                style: const TextStyle(fontSize: 24),
              ),
            ),
            const SizedBox(height: 20),
            Text(user?.name ?? "No Name",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(user?.email ?? "No Email",
                style: const TextStyle(fontSize: 16, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
