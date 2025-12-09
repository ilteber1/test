import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'components/player_component.dart';
import 'components/enemy_spawner.dart';
import 'components/pickup_spawner.dart';
class CosmicDriftGame extends FlameGame with HasCollisionDetection {
  final void Function(int amount) onScoreUpdate;
  final void Function(int finalScore) onGameOverCallback;
  
  CosmicDriftGame({required this.onScoreUpdate, required this.onGameOverCallback});

  late final PlayerComponent player;
  late final LevelManager levelManager;
  final ValueNotifier<int> scoreNotifier = ValueNotifier(0);

  @override
  Future<void> onLoad() async {
    // Debug mode for hitboxes
    debugMode = true;

    levelManager = LevelManager();
    add(levelManager);
    
    add(StarfieldComponent());

    player = PlayerComponent();
    player.position = size / 2;
    add(player);
    
    add(EnemySpawner());
    add(PickupSpawner());
  }
  
  void increaseScore(int amount) {
    scoreNotifier.value += amount;
    onScoreUpdate(amount);
  }
  
  void reset() {
    scoreNotifier.value = 0;
    levelManager.difficultyMultiplier = 1.0;
    levelManager.level = 1;
    // Remove all asteroids and pickups
    children.whereType<PositionComponent>().forEach((c) {
      if (c is! PlayerComponent) c.removeFromParent();
    });
    // Reset player position
    player.position = size / 2;
  }
  
  void onGameOver() {
    pauseEngine();
    onGameOverCallback(scoreNotifier.value);
    overlays.add('GameOverMenu');
    print('GAME OVER');
  }

  @override
  Color backgroundColor() => const Color(0xFF000000);
}
