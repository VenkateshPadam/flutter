
import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const ClockApp());

class ClockApp extends StatelessWidget {
  const ClockApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const ClockPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ClockPage extends StatefulWidget {
  const ClockPage({super.key});

  @override
  State<ClockPage> createState() => _ClockPageState();
}

class _ClockPageState extends State<ClockPage> {
  late Timer _timer;
  late DateTime _currentTime;

  @override
  void initState() {
    super.initState();
    _currentTime = DateTime.now();

    // Timer that runs every 1 second
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("1-Second Clock")),
      body: Center(
        child: Text(
          "${_currentTime.hour.toString().padLeft(2, '0')}:"
          "${_currentTime.minute.toString().padLeft(2, '0')}:"
          "${_currentTime.second.toString().padLeft(2, '0')}",
          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
