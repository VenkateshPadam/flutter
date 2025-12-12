import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab - Question 4',
      home: const TimerGifPage(),
    );
  }
}

class TimerGifPage extends StatefulWidget {
  const TimerGifPage({super.key});

  @override
  State<TimerGifPage> createState() => _TimerGifPageState();
}

class _TimerGifPageState extends State<TimerGifPage> {
  bool showGif = true;

  @override
  void initState() {
    super.initState();

    // Hide GIF after 15 seconds
    Future.delayed(const Duration(seconds: 15), () {
      setState(() {
        showGif = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Question 4 - Timer GIF')),
      body: Center(
        child: showGif
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Running...",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Image.network(
                    'https://media.tenor.com/2roX3uxz_68AAAAM/running.gif',
                    height: 250,
                    width: 250,
                    fit: BoxFit.contain,
                  ),
                ],
              )
            : const Text(
                "Running time has been over!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red),
              ),
      ),
    );
  }
}
