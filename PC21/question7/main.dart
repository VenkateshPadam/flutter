
import 'package:flutter/material.dart';

void main() => runApp(const ColorChangeApp());

class ColorChangeApp extends StatefulWidget {
  const ColorChangeApp({super.key});

  @override
  State<ColorChangeApp> createState() => _ColorChangeAppState();
}

class _ColorChangeAppState extends State<ColorChangeApp> {
  Color textColor = Colors.black;

  void changeColor() {
    setState(() {
      textColor = textColor == Colors.black ? Colors.blue : Colors.black;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Change All Text Color",
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Text Color Changer")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Hello!", style: TextStyle(fontSize: 24, color: textColor)),
              Text("Welcome to Flutter", style: TextStyle(fontSize: 24, color: textColor)),
              Text("Change my color!", style: TextStyle(fontSize: 24, color: textColor)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: changeColor,
                child: const Text("Change Text Color"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
