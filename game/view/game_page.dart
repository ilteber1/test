import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../cosmic_drift_game.dart';

import 'game_overlay.dart';
import 'game_over_menu.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../score/presentation/score_provider.dart';

class GamePage extends ConsumerWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: GameWidget(
        game: CosmicDriftGame(
          onScoreUpdate: (amount) {
            ref.read(scoreNotifierProvider.notifier).increment(amount);
          },
          onGameOverCallback: (finalScore) {
            ref.read(highScoreNotifierProvider.notifier).updateHighScore(finalScore);
          },
        ),
        initialActiveOverlays: const ['HUD'],
        overlayBuilderMap: {
          'HUD': (BuildContext context, CosmicDriftGame game) {
            return GameOverlay(game: game);
          },
          'GameOverMenu': (BuildContext context, CosmicDriftGame game) {
            return GameOverMenu(game: game);
          },
          'PauseMenu': (BuildContext context, CosmicDriftGame game) {
            return Center(child: Text("PAUSED", style: TextStyle(color: Colors.white, fontSize: 30)));
          },
        },
      ),
    );
  }
}
