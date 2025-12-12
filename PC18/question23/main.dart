
import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const LuckyNumberApp());

class LuckyNumberApp extends StatelessWidget {
  const LuckyNumberApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Lucky Number Generator",
      debugShowCheckedModeBanner: false,
      home: const LuckyNumberPage(),
    );
  }
}

class LuckyNumberPage extends StatefulWidget {
  const LuckyNumberPage({super.key});

  @override
  State<LuckyNumberPage> createState() => _LuckyNumberPageState();
}

class _LuckyNumberPageState extends State<LuckyNumberPage> {
  int? luckyNumber;
  final Random _random = Random();

  void generateLuckyNumber() {
    setState(() {
      luckyNumber = _random.nextInt(350) + 1; // 1 to 350
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lucky Number Generator")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              luckyNumber == null
                  ? "Click the button to get your lucky number!"
                  : "Your Lucky Number: $luckyNumber",
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: generateLuckyNumber,
              child: const Text("Generate Lucky Number"),
            ),
          ],
        ),
      ),
    );
  }
}
