
import 'package:flutter/material.dart';

class AboutScreenResult {
  final Color scaffoldColor;
  final Color appBarColor;
  AboutScreenResult({required this.scaffoldColor, required this.appBarColor});
}

class AboutScreen extends StatefulWidget {
  final Color scaffoldColor;
  final Color appBarColor;

  const AboutScreen({super.key, required this.scaffoldColor, required this.appBarColor});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  late Color _scaffoldColor;
  late Color _appBarColor;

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

  @override
  void initState() {
    super.initState();
    _scaffoldColor = widget.scaffoldColor;
    _appBarColor = widget.appBarColor;
  }

  Future<void> _pickScaffoldColor() async {
    final result = await showDialog<Color>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pick scaffold color'),
          content: SingleChildScrollView(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _palette.map((c) {
                return GestureDetector(
                  onTap: () => Navigator.of(context).pop(c),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: c, border: Border.all(), borderRadius: BorderRadius.circular(6)),
                  ),
                );
              }).toList(),
            ),
          ),
          actions: [TextButton(onPressed: () => Navigator.of(context).pop(null), child: const Text('Cancel'))],
        );
      },
    );
    if (result != null) setState(() => _scaffoldColor = result);
  }

  Future<void> _pickAppBarColor() async {
    final result = await showDialog<Color>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pick AppBar color'),
          content: SingleChildScrollView(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _palette.map((c) {
                return GestureDetector(
                  onTap: () => Navigator.of(context).pop(c),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: c, border: Border.all(), borderRadius: BorderRadius.circular(6)),
                  ),
                );
              }).toList(),
            ),
          ),
          actions: [TextButton(onPressed: () => Navigator.of(context).pop(null), child: const Text('Cancel'))],
        );
      },
    );
    if (result != null) setState(() => _appBarColor = result);
  }

  void _saveAndReturn() {
    Navigator.of(context).pop(AboutScreenResult(scaffoldColor: _scaffoldColor, appBarColor: _appBarColor));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scaffoldColor,
      appBar: AppBar(
        title: const Text('About'),
        backgroundColor: _appBarColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text('About Screen - edit colors and Save & Return', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton(onPressed: _pickScaffoldColor, child: const Text('Pick Scaffold Color')),
                const SizedBox(width: 12),
                Container(width: 28, height: 28, decoration: BoxDecoration(color: _scaffoldColor, border: Border.all())),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton(onPressed: _pickAppBarColor, child: const Text('Pick AppBar Color')),
                const SizedBox(width: 12),
                Container(width: 28, height: 28, decoration: BoxDecoration(color: _appBarColor, border: Border.all())),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _saveAndReturn, child: const Text('Save & Return')),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          ],
        ),
      ),
    );
  }
}
