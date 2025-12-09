import 'dart:math';
import 'package:flame/components.dart';
import '../cosmic_drift_game.dart';
import 'asteroid_component.dart';

class EnemySpawner extends TimerComponent with HasGameRef<CosmicDriftGame> {
  final Random _random = Random();

  EnemySpawner() : super(period: 1.0, repeat: true);

  @override
  void onTick() {
    final gameWidth = gameRef.size.x;
    final x = _random.nextDouble() * gameWidth;
    final multiplier = gameRef.levelManager.difficultyMultiplier;
    
    final size = 30.0 + _random.nextDouble() * 40.0;
    
    // Scale speed with difficulty
    final speed = (150.0 + _random.nextDouble() * 100.0) * multiplier;

    gameRef.add(AsteroidComponent(
      position: Vector2(x, -size),
      speed: speed,
      size: size,
    ));
    
    // Increase spawn rate by reducing timer period? 
    // TimerComponent period changes don't take effect immediately for repeat. 
    // For now we just scale speed.
  }
}
