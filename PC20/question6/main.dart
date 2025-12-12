
import 'package:flutter/material.dart';

void main() => runApp(const TwoColumnTextApp());

class TwoColumnTextApp extends StatelessWidget {
  const TwoColumnTextApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Two Column Text",
      debugShowCheckedModeBanner: false,
      home: const TwoColumnPage(),
    );
  }
}

class TwoColumnPage extends StatelessWidget {
  const TwoColumnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Two Column Text Example")),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            // First Column
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    "First Name",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),

            // Second Column
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    "Last Name",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
