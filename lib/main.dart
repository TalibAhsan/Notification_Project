import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const TestSoundApp());
}

class TestSoundApp extends StatelessWidget {
  const TestSoundApp({super.key});

  @override
  Widget build(BuildContext context) {
    final player = AudioPlayer();

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Sound Test')),
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              await player.play(AssetSource('sounds/info.mp3'));
            },
            child: const Text('Play Test Sound'),
          ),
        ),
      ),
    );
  }
}
