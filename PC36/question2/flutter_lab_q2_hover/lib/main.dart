import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

///
/// Animated hover text example:
/// - On hover (MouseRegion) the text changes style: color, size, weight, letter spacing.
/// - A subtle background pill scales and shadow changes using AnimatedContainer.
/// - Works on web & desktop where hover events are supported. On mobile it will not respond to hover.
///
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animated Hover Text',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const AnimatedHoverTextPage(),
    );
  }
}

class AnimatedHoverTextPage extends StatefulWidget {
  const AnimatedHoverTextPage({super.key});

  @override
  State<AnimatedHoverTextPage> createState() => _AnimatedHoverTextPageState();
}

class _AnimatedHoverTextPageState extends State<AnimatedHoverTextPage> {
  bool _isHovering = false;

  void _setHover(bool hover) {
    setState(() {
      _isHovering = hover;
    });
  }

  @override
  Widget build(BuildContext context) {
    final normalStyle = const TextStyle(
      fontSize: 20,
      color: Colors.black87,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
    );

    final hoverStyle = const TextStyle(
      fontSize: 28,
      color: Colors.white,
      fontWeight: FontWeight.bold,
      letterSpacing: 2.0,
      shadows: [
        Shadow(blurRadius: 6, color: Colors.black26, offset: Offset(0,2))
      ],
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Question 2 - Animated Hover Text')),
      body: Center(
        child: MouseRegion(
          onEnter: (_) => _setHover(true),
          onExit: (_) => _setHover(false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            padding: EdgeInsets.symmetric(
              horizontal: _isHovering ? 28 : 18,
              vertical: _isHovering ? 18 : 12,
            ),
            decoration: BoxDecoration(
              color: _isHovering ? Colors.deepPurple : Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: _isHovering ? Colors.deepPurple.withOpacity(0.35) : Colors.black12,
                  blurRadius: _isHovering ? 20 : 6,
                  spreadRadius: _isHovering ? 6 : 1,
                  offset: const Offset(0, 6),
                ),
              ],
              border: Border.all(
                color: _isHovering ? Colors.deepPurpleAccent : Colors.grey.shade200,
                width: 1.0,
              ),
            ),
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              style: _isHovering ? hoverStyle : normalStyle,
              child: Transform.scale(
                scale: _isHovering ? 1.05 : 1.0,
                child: const Text('Hover me — Animated Text'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
