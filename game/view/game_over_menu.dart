import 'package:flutter/material.dart';
import '../cosmic_drift_game.dart';

class GameOverMenu extends StatelessWidget {
  final CosmicDriftGame game;

  const GameOverMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.8),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.redAccent, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'GAME OVER',
              style: TextStyle(fontSize: 40, color: Colors.redAccent, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'Final Score: ${game.scoreNotifier.value}',
              style: const TextStyle(fontSize: 24, color: Colors.white),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                game.overlays.remove('GameOverMenu');
                game.reset(); // Need to implement reset
                game.resumeEngine();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              child: const Text('TRY AGAIN', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Go back to main menu
              },
              child: const Text('MAIN MENU', style: TextStyle(color: Colors.white54)),
            ),
          ],
        ),
      ),
    );
  }
}
