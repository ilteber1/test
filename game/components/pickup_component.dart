import 'package:flame/components.dart';
import 'package:flame/geometry.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import '../cosmic_drift_game.dart';
import 'player_component.dart';

enum PickupType { stardust, gem }

class PickupComponent extends PositionComponent with HasGameRef<CosmicDriftGame>, CollisionCallbacks {
  final PickupType type;
  final double speed = 100.0;
  
  PickupComponent({required Vector2 position, required this.type}) 
      : super(position: position, size: Vector2.all(30), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    Color color = type == PickupType.stardust ? Colors.yellowAccent : Colors.purpleAccent;
    add(CircleComponent(
      radius: size.x / 2,
      paint: Paint()..color = color..style = PaintingStyle.fill,
    ));
    add(CircleHitbox(radius: size.x / 2, isSolid: true));
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.y += speed * dt;

    if (position.y > gameRef.size.y + size.y) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is PlayerComponent) {
      int score = type == PickupType.stardust ? 10 : 50;
      gameRef.increaseScore(score);
      removeFromParent();
    }
  }
}
