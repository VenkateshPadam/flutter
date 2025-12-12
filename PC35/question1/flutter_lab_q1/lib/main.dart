import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PC 35 | Practice Hands‑on Coding',
      debugShowCheckedModeBanner: false,
      home: const StyledContainerPage(),
    );
  }
}

class StyledContainerPage extends StatelessWidget {
  const StyledContainerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: StyledGlowContainer()),
      backgroundColor: Colors.white,
    );
  }
}

class StyledGlowContainer extends StatelessWidget {
  const StyledGlowContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.pinkAccent.withOpacity(0.9),
            blurRadius: 30,
            spreadRadius: 10,
          ),
        ],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF8CFEE1), Color(0xFF2DE4C7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Text(
          "Hello I'm",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
