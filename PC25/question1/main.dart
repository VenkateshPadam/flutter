
import 'package:flutter/material.dart';

void main() => runApp(const NumberListApp());

class NumberListApp extends StatelessWidget {
  const NumberListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Even & Odd Number Highlighter',
      debugShowCheckedModeBanner: false,
      home: const NumbersPage(),
    );
  }
}

class NumbersPage extends StatelessWidget {
  const NumbersPage({super.key});

  // Hint 1: Declare the list inside the dart file
  final List<int> numberList = const [10, 12, 13, 56, 27, 29, 30];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Even & Odd Numbers')),
      body: ListView.builder(
        itemCount: numberList.length,
        itemBuilder: (context, index) {
          final num = numberList[index];
          // Hint 2: Use num % 2 == 0 to check even
          final isEven = num % 2 == 0;
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: isEven ? Colors.green : Colors.red,
              child: Text(num.toString(), style: const TextStyle(color: Colors.white)),
            ),
            title: Text(
              'Number: \$num',
              style: TextStyle(
                fontSize: 18,
                color: isEven ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(isEven ? 'Even (divisible by 2)' : 'Odd (not divisible by 2)'),
          );
        },
      ),
    );
  }
}
