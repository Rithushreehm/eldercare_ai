import 'package:flutter/material.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const ElderCareAI());
}

class ElderCareAI extends StatelessWidget {
  const ElderCareAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ElderCare AI',
      home: const SplashScreen(),
    );
  }
}