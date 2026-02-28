import 'package:flutter/material.dart';
import 'home_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5FF),
      body: PageView(
        children: [
          buildPage(
            icon: Icons.edit_note,
            iconColor: Colors.indigo,
            title: "Catat Tugas",
            desc: "Tulis semua tugas kuliahmu di satu tempat",
          ),
          buildPage(
            icon: Icons.check_circle_outline,
            iconColor: Colors.green,
            title: "Checklist",
            desc: "Centang tugas yang sudah selesai",
          ),
          buildLastPage(context),
        ],
      ),
    );
  }

  Widget buildPage({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String desc,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 120, color: iconColor),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(desc, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget buildLastPage(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.rocket_launch,
              size: 120,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 20),
            const Text(
              "Siap Mulai?",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
              child: const Text("Mulai"),
            ),
          ],
        ),
      ),
    );
  }
}
