
import 'package:flutter/material.dart';

void main() => runApp(const TwoScreenCounterApp());

class TwoScreenCounterApp extends StatelessWidget {
  const TwoScreenCounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Shared ValueNotifier that both screens will listen to
    final ValueNotifier<int> counter = ValueNotifier<int>(0);

    return MaterialApp(
      title: 'Two Screen Counter',
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => HomePage(counter: counter),
        '/screen2': (context) => ScreenTwo(counter: counter),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  final ValueNotifier<int> counter;
  const HomePage({super.key, required this.counter});

  void _increment() {
    counter.value = counter.value + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home - Screen 1')),
      body: Center(
        child: ValueListenableBuilder<int>(
          valueListenable: counter,
          builder: (context, value, child) {
            return Text('Value: \$value', style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold));
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        child: const Icon(Icons.add),
      ),
      persistentFooterButtons: [
        ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/screen2'),
          child: const Text('Go to Screen 2'),
        )
      ],
    );
  }
}

class ScreenTwo extends StatelessWidget {
  final ValueNotifier<int> counter;
  const ScreenTwo({super.key, required this.counter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen 2')),
      body: Center(
        child: ValueListenableBuilder<int>(
          valueListenable: counter,
          builder: (context, value, child) {
            return Text('Value: \$value', style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold));
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => counter.value = counter.value + 1,
        child: const Icon(Icons.add),
      ),
      persistentFooterButtons: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Back to Home'),
        )
      ],
    );
  }
}
