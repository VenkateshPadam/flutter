
import 'package:flutter/material.dart';
import '../routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color _scaffoldColor = Colors.white;
  Color _appBarColor = Colors.blue;

  // Simple built-in color palette for the in-app color picker dialog
  final List<Color> _palette = [
    Colors.white,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.yellow,
    Colors.pink,
    Colors.grey,
    Colors.brown,
  ];

  Future<Color?> _pickColor(Color initial) async {
    Color selected = initial;
    final result = await showDialog<Color>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pick a color'),
          content: SingleChildScrollView(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _palette.map((c) {
                return GestureDetector(
                  onTap: () { Navigator.of(context).pop(c); },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: c,
                      border: Border.all(color: Colors.black12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(null), child: const Text('Cancel')),
          ],
        );
      },
    );
    if (result != null) selected = result;
    return result;
  }

  Future<void> _openAbout() async {
    // Navigate to About and await returned colors (if user saved changes there)
    final args = AboutScreenArgs(scaffoldColor: _scaffoldColor, appBarColor: _appBarColor);
    final returned = await Navigator.of(context).pushNamed(Routes.about, arguments: args) as AboutScreenResult?;
    if (returned != null) {
      setState(() {
        _scaffoldColor = returned.scaffoldColor;
        _appBarColor = returned.appBarColor;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scaffoldColor,
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: _appBarColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Scaffold Color:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    final c = await _pickColor(_scaffoldColor);
                    if (c != null) setState(() => _scaffoldColor = c);
                  },
                  child: const Text('Pick Scaffold Color'),
                ),
                const SizedBox(width: 8),
                Container(width: 28, height: 28, decoration: BoxDecoration(color: _scaffoldColor, border: Border.all())),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Select AppBar Color:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    final c = await _pickColor(_appBarColor);
                    if (c != null) setState(() => _appBarColor = c);
                  },
                  child: const Text('Pick AppBar Color'),
                ),
                const SizedBox(width: 8),
                Container(width: 28, height: 28, decoration: BoxDecoration(color: _appBarColor, border: Border.all())),
              ],
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _openAbout,
              child: const Text('Go to About (and allow editing there)'),
            ),
            const SizedBox(height: 12),
            const Text('Tip: When you modify colors in About and tap "Save & Return", the Home screen will receive updated colors.'),
          ],
        ),
      ),
    );
  }
}
