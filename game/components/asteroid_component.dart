import 'package:flame/components.dart';
import 'package:flame/geometry.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import '../cosmic_drift_game.dart';
import 'player_component.dart';

class AsteroidComponent extends PositionComponent with HasGameRef<CosmicDriftGame>, CollisionCallbacks {
  final double speed;
  
  AsteroidComponent({required Vector2 position, required this.speed, required double size}) 
      : super(position: position, size: Vector2.all(size), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    add(CircleComponent(
      radius: size.x / 2,
      paint: Paint()..color = Colors.redAccent..style = PaintingStyle.fill,
    ));
    add(CircleHitbox(radius: size.x / 2, isSolid: true));
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.y += speed * dt;

    // Destroy if off screen
    if (position.y > gameRef.size.y + size.y) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is PlayerComponent) {
      gameRef.onGameOver();
    }
  }
}
