import 'dart:math';
import 'package:flame/components.dart';
import '../cosmic_drift_game.dart';
import 'pickup_component.dart';

class PickupSpawner extends TimerComponent with HasGameRef<CosmicDriftGame> {
  final Random _random = Random();

  PickupSpawner() : super(period: 3.0, repeat: true);

  @override
  void onTick() {
    final gameWidth = gameRef.size.x;
    final x = _random.nextDouble() * gameWidth;
    
    // 20% chance for Gem, 80% for Stardust
    final type = _random.nextDouble() < 0.2 ? PickupType.gem : PickupType.stardust;

    gameRef.add(PickupComponent(
      position: Vector2(x, -30),
      type: type,
    ));
  }
}
