import 'package:flutter/material.dart';
import 'main_menu_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation Exercises',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainMenuScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
