
import 'package:flutter/material.dart';

void main() {
  runApp(const SlideApp());
}

class SlideApp extends StatelessWidget {
  const SlideApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Slide Animation',
      debugShowCheckedModeBanner: false,
      home: const SlideImagePage(),
    );
  }
}

class SlideImagePage extends StatefulWidget {
  const SlideImagePage({super.key});

  @override
  State<SlideImagePage> createState() => _SlideImagePageState();
}

class _SlideImagePageState extends State<SlideImagePage>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<Offset> slide;
  bool forward = true;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    slide = Tween(begin: const Offset(-1.2, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));
    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void toggle() {
    if (controller.isAnimating) return;
    if (forward) {
      controller.reverse();
    } else {
      controller.forward();
    }
    forward = !forward;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Slide Animation")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 300,
              height: 200,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SlideTransition(
                  position: slide,
                  child: Image.network(
                    "https://images.pexels.com/photos/414171/pexels-photo-414171.jpeg",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: toggle,
              child: const Text("Toggle Slide"),
            ),
          ],
        ),
      ),
    );
  }
}
