import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                "مطعم البراق لأشهى الأكلات وأرقى الأذواق",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "نقدم لكم أشهى الأكلات العربية والعالمية بأفضل جودة وأسعار منافسة. لدينا فريق محترف يهتم بأدق التفاصيل لنقدم لكم تجربة لا تُنسى.",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  height: 1.5,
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
                icon: const Icon(Icons.arrow_back),
                label: const Text("العودة إلى الرئيسية"),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
