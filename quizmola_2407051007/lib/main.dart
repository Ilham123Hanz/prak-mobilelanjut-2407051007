import 'package:flutter/material.dart';

import 'home_screen.dart';

void main() {
  runApp(const QuizMolaApp());
}

class QuizMolaApp extends StatelessWidget {
  const QuizMolaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QuizMola',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF080B12),
      ),
      home: const HomeScreen(),
    );
  }
}