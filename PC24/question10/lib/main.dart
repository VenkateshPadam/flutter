
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const ProviderScope(child: RiverpodMusicApp()));
}

class RiverpodMusicApp extends ConsumerWidget {
  const RiverpodMusicApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

// Providers
final colorProvider = StateProvider<Color>((ref) => Colors.blue);
final scaffoldColorProvider = StateProvider<Color>((ref) => Colors.white);

// Random music index provider
final musicIndexProvider = StateProvider<int>((ref) => 0);

// List of mock sound asset names
const soundList = [
  'note1.mp3','note2.mp3','note3.mp3','note4.mp3','note5.mp3',
  'note6.mp3','note7.mp3','note8.mp3','note9.mp3','note10.mp3'
];

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appBarColor = ref.watch(colorProvider);
    final scaffoldColor = ref.watch(scaffoldColorProvider);

    return Scaffold(
      backgroundColor: scaffoldColor,
      appBar: AppBar(
        backgroundColor: appBarColor,
        title: const Text("Riverpod Music App"),
      ),
      body: const Center(
        child: Text("Press the button to change color & play a note!",
            style: TextStyle(fontSize: 18)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Change scaffold and appBar color
          ref.read(colorProvider.notifier).state =
              Colors.primaries[(DateTime.now().millisecond % Colors.primaries.length)];
          ref.read(scaffoldColorProvider.notifier).state =
              Colors.accents[(DateTime.now().second % Colors.accents.length)];

          // Pick random note
          final player = AudioPlayer();
          final idx = (DateTime.now().millisecond % 10);
          ref.read(musicIndexProvider.notifier).state = idx;

          // Play asset (needs assets added)
          await player.play(AssetSource(soundList[idx]));
        },
        child: const Icon(Icons.music_note),
      ),
    );
  }
}
