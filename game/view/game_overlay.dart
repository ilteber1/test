import 'package:flutter/material.dart';
import '../cosmic_drift_game.dart';

class GameOverlay extends StatelessWidget {
  final CosmicDriftGame game;

  const GameOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Score Display
            ValueListenableBuilder<int>(
              valueListenable: game.scoreNotifier,
              builder: (context, score, child) {
                return Text(
                  'Score: $score',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    shadows: [Shadow(blurRadius: 4, color: Colors.blueAccent)],
                  ),
                );
              },
            ),
            // Pause Button
            IconButton(
              icon: const Icon(Icons.pause, color: Colors.white, size: 32),
              onPressed: () {
                game.pauseEngine();
                game.overlays.add('PauseMenu');
              },
            ),
          ],
        ),
      ),
    );
  }
}
