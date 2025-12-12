import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Simple ChangeNotifier that holds a counter
class CounterProvider extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab - Question 8',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterHomePage(),
    );
  }
}

class CounterHomePage extends StatelessWidget {
  const CounterHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final counterProv = Provider.of<CounterProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: const Text('Provider Counter Example')),
      body: const Center(child: CounterDisplay()),
      floatingActionButton: FloatingActionButton(
        onPressed: () => counterProv.increment(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Separate widget that listens to provider and displays the counter
class CounterDisplay extends StatelessWidget {
  const CounterDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.select<CounterProvider, int>((p) => p.count);
    return Text(
      'Counter: $count',
      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }
}
