
import 'package:flutter/material.dart';

void main() => runApp(const ToggleContentApp());

class ToggleContentApp extends StatelessWidget {
  const ToggleContentApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Toggle Content App",
      debugShowCheckedModeBanner: false,
      home: const TogglePage(),
    );
  }
}

class TogglePage extends StatefulWidget {
  const TogglePage({super.key});
  @override
  State<TogglePage> createState() => _TogglePageState();
}

class _TogglePageState extends State<TogglePage> {
  bool showImage = true; // flag for switching UI

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Button A & B Toggle")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ----- CONTENT -----
            showImage
                ? Image.asset(
                    "assets/sample.png",
                    width: 200,
                    height: 200,
                  )
                : Column(
                    children: const [
                      Text("Name: John Doe", style: TextStyle(fontSize: 20)),
                      Text("Phone: 9876543210", style: TextStyle(fontSize: 20)),
                      Text("Email: johndoe@example.com",
                          style: TextStyle(fontSize: 20)),
                    ],
                  ),

            const SizedBox(height: 30),

            // ----- BUTTONS -----
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => showImage = true),
                  child: const Text("Button A (Show Image)"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () => setState(() => showImage = false),
                  child: const Text("Button B (Show Details)"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
