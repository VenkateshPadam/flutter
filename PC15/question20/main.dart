
import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() => runApp(const RotationDemoApp());

class RotationDemoApp extends StatelessWidget {
  const RotationDemoApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RotationTransition Demo',
      debugShowCheckedModeBanner: false,
      home: const RotationPage(),
    );
  }
}

class RotationPage extends StatefulWidget {
  const RotationPage({super.key});

  @override
  State<RotationPage> createState() => _RotationPageState();
}

class _RotationPageState extends State<RotationPage> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _animation;
  bool _clockwise = true;
  bool _isRotating = false;

  @override
  void initState() {
    super.initState();
    // controller with duration for one full rotation
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _setAnimation();
  }

  void _setAnimation() {
    // Tween from 0.0 to 1.0 represents a full turn (360 degrees).
    // For anticlockwise rotation we drive a tween from 0.0 to -1.0.
    final end = _clockwise ? 1.0 : -1.0;
    _animation = Tween<double>(begin: 0.0, end: end).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    ));
  }

  void _toggleRotation() {
    setState(() {
      // Toggle direction
      _clockwise = !_clockwise;
      _setAnimation();
      // Restart rotation in new direction
      if (_isRotating) {
        _controller.stop();
      }
      _controller.reset();
      _controller.repeat();
      _isRotating = true;
    });
  }

  void _startStop() {
    setState(() {
      if (_isRotating) {
        _controller.stop();
        _isRotating = false;
      } else {
        _controller.repeat();
        _isRotating = true;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildControlButtons() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton.icon(
          onPressed: _toggleRotation,
          icon: const Icon(Icons.sync),
          label: const Text('Toggle Direction'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton.icon(
          onPressed: _startStop,
          icon: Icon(_isRotating ? Icons.pause : Icons.play_arrow),
          label: Text(_isRotating ? 'Stop' : 'Start'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rotate Image Clock')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RotationTransition(
              turns: _animation,
              child: SizedBox(
                width: 220,
                height: 220,
                child: Image.network(
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Direction: ${_clockwise ? "Clockwise" : "Anticlockwise"}'),
            const SizedBox(height: 12),
            _buildControlButtons(),
            const SizedBox(height: 8),
            const Text(
              'Use "Toggle Direction" to switch between clockwise and anticlockwise rotation.
Use "Start/Stop" to control rotation.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
