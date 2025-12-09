import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/geometry.dart';
import 'package:flutter/material.dart';
import '../cosmic_drift_game.dart';

class PlayerComponent extends PositionComponent with HasGameRef<CosmicDriftGame>, DragCallbacks, CollisionCallbacks {
  static const double shipSize = 50.0;
  static const double speed = 200.0;
  
  PlayerComponent() : super(size: Vector2.all(shipSize), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    // Visual: A simple neon triangle/shape for now
    add(RectangleComponent(
      size: size,
      paint: Paint()..color = Colors.cyanAccent..style = PaintingStyle.stroke..strokeWidth = 2,
    ));
    
    // Hitbox
    add(CircleHitbox(radius: shipSize / 2.5, anchor: Anchor.center, position: size / 2));
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    // Simple direct movement
    position += event.localDelta;
    
    // Clamp to screen bounds logic will be in update or here. 
    // Implementing "Death on Edge" means we check bounds in update loop.
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    // Check screen bounds
    final gameSize = gameRef.size;
    
    if (position.x < 0 || position.x > gameSize.x || 
        position.y < 0 || position.y > gameSize.y) {
       // Trigger Game Over
       gameRef.onGameOver();
    }
  }
}
