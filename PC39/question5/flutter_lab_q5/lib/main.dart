import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // Replace with options if using firebase_options.dart
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firestore Cards with Slide Animation',
      debugShowCheckedModeBanner: false,
      home: const CardsPage(),
    );
  }
}

class CardsPage extends StatefulWidget {
  const CardsPage({super.key});

  @override
  State<CardsPage> createState() => _CardsPageState();
}

class _CardsPageState extends State<CardsPage> {
  List<Timer> _timers = [];
  List<bool> _visible = [];

  @override
  void dispose() {
    for (var t in _timers) {
      t.cancel();
    }
    super.dispose();
  }

  void _staggerShow(int count) {
    // cancel previous timers
    for (var t in _timers) t.cancel();
    _timers.clear();
    _visible = List<bool>.filled(count, false);
    for (int i = 0; i < count; i++) {
      final timer = Timer(Duration(milliseconds: 120 * i + 80), () {
        if (!mounted) return;
        setState(() {
          _visible[i] = true;
        });
      });
      _timers.add(timer);
    }
  }

  @override
  Widget build(BuildContext context) {
    final collection = FirebaseFirestore.instance.collection('cards'); // expects docs with 'imageUrl' and 'text'
    return Scaffold(
      appBar: AppBar(title: const Text('Cards (Firestore)')),
      body: StreamBuilder<QuerySnapshot>(
        stream: collection.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No cards found in "cards" collection.'));
          }

          final docs = snapshot.data!.docs;
          // ensure _visible length matches
          if (_visible.length != docs.length) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _staggerShow(docs.length);
            });
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              final imageUrl = data['imageUrl'] as String? ?? '';
              final text = data['text'] as String? ?? '';
              final isVisible = (index < _visible.length) ? _visible[index] : false;

              return AnimatedSlide(
                offset: isVisible ? Offset.zero : const Offset(-0.4, 0),
                duration: const Duration(milliseconds: 450),
                curve: Curves.easeOut,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 400),
                  opacity: isVisible ? 1.0 : 0.0,
                  child: Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: SizedBox(
                      height: 160,
                      child: Row(
                        children: [
                          // Image on the left
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
                            child: imageUrl.isNotEmpty
                                ? Image.network(
                                    imageUrl,
                                    width: 160,
                                    height: 160,
                                    fit: BoxFit.cover,
                                    loadingBuilder: (context, child, progress) {
                                      if (progress == null) return child;
                                      return const SizedBox(
                                          width: 160,
                                          height: 160,
                                          child: Center(child: CircularProgressIndicator()));
                                    },
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 160,
                                        height: 160,
                                        color: Colors.grey[200],
                                        child: const Icon(Icons.broken_image, size: 48),
                                      );
                                    },
                                  )
                                : Container(
                                    width: 160,
                                    height: 160,
                                    color: Colors.grey[200],
                                    child: const Icon(Icons.image, size: 48),
                                  ),
                          ),
                          // Text on the right
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Text(
                                text,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
