import 'package:flutter/material.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Spacer(),
            Text(
              "القائمة الرئيسية",
            ),
          ],
        ),
        backgroundColor: const Color.fromARGB(255, 163, 119, 22),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 201, 156, 23),
              Color.fromARGB(255, 81, 1, 1)
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "مرحباً بك في مطعم البراق",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 163, 119, 22),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: const Text("الذهاب إلى التفاصيل"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DetailScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
