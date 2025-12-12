import 'package:flutter/material.dart';

void main() => runApp(const ResultApp());

class ResultApp extends StatelessWidget {
  const ResultApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const ResultPage(trueAnswers: 6, wrongAnswers: 0, totalQuestions: 6),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ResultPage extends StatelessWidget {
  final int trueAnswers;
  final int wrongAnswers;
  final int totalQuestions;

  const ResultPage({
    super.key,
    required this.trueAnswers,
    required this.wrongAnswers,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    double percentage = (trueAnswers / totalQuestions) * 100;

    return Scaffold(
      appBar: AppBar(title: const Text("Result")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(children:[
                  Container(width:20,height:20,color:Colors.blue),
                  const SizedBox(height:4),
                  const Text("Total Question")
                ]),
                const SizedBox(width:8),
                Text("$totalQuestions"),
              ],
            ),
            const SizedBox(height:12),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(children:[
                  Container(width:20,height:20,color:Colors.green),
                  const SizedBox(height:4),
                  const Text("True Question")
                ]),
                const SizedBox(width:8),
                Text("$trueAnswers"),
              ],
            ),
            const SizedBox(height:12),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(children:[
                  Container(width:20,height:20,color:Colors.red),
                  const SizedBox(height:4),
                  const Text("Wrong answer")
                ]),
                const SizedBox(width:8),
                Text("$wrongAnswers"),
              ],
            ),

            const SizedBox(height:20),

            // Circular percentage indicator
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.green, width: 12),
              ),
              child: Center(
                child: Text(
                  "${percentage.toStringAsFixed(2)}%",
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height:10),
            Text(
              percentage == 100 ? "Passed" : "Failed",
              style: TextStyle(
                color: percentage == 100 ? Colors.green : Colors.red,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height:30),

            const Text(
              "Congratulations! You are passed.",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height:20),

            Image.network(
              "https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg",
              height: 180,
            ),
          ],
        ),
      ),
    );
  }
}
