
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;

void main() => runApp(const PlatformTextApp());

class PlatformTextApp extends StatelessWidget {
  const PlatformTextApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Platform Text Renderer",
      debugShowCheckedModeBanner: false,
      home: const PlatformTextPage(),
    );
  }
}

class PlatformTextPage extends StatelessWidget {
  const PlatformTextPage({super.key});

  String getPlatformText() {
    if (kIsWeb) {
      return "This is for the web!!";
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      return "This is for android!!";
    } 
    return "Unsupported Platform";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Platform Based Text")),
      body: Center(
        child: Text(
          getPlatformText(),
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
