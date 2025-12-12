import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab - Question 6',
      home: const SimpleTextFieldPage(),
    );
  }
}

class SimpleTextFieldPage extends StatefulWidget {
  const SimpleTextFieldPage({super.key});

  @override
  State<SimpleTextFieldPage> createState() => _SimpleTextFieldPageState();
}

class _SimpleTextFieldPageState extends State<SimpleTextFieldPage> {
  final TextEditingController _controller = TextEditingController();
  String savedValue = "";

  void _saveInput() {
    setState(() {
      savedValue = _controller.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Question 6 - TextFormField")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Enter something",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveInput,
              child: const Text("Save"),
            ),
            const SizedBox(height: 20),
            Text(
              "Saved Value: $savedValue",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
