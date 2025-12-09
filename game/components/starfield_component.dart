import 'package:flame/components.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/material.dart';

class BackgroundComponent extends ParallaxComponent {
  @override
  Future<void> onLoad() async {
    // Since we don't have actual images, we will generate a procedural background
    // or just use a simple starry background if we had assets.
    // STARTING WITH A BASIC STARFIELD IMPLEMENTATION USING CUSTOM PAINTER 
    // BUT FLAME PARALLAX REQUIRES IMAGES USUALLY.
    // We will try to load a generated image or just use a helper to create one.
    
    // For simplicity in this text-based environment without assets, 
    // we will stick to a static dark background with moving customized stars components
    // instead of ParallaxComponent which needs explicit Image assets.
  }
}

// Alternative: Starfield Component
class StarfieldComponent extends Component with HasGameRef {
  static final _paint = Paint()..color = Colors.white;
  final List<Vector2> _stars = [];
  final List<double> _speeds = [];
  
  @override
  Future<void> onLoad() async {
    for (int i = 0; i < 100; i++) {
      resetStar(i, randomY: true);
    }
  }
  
  void resetStar(int i, {bool randomY = false}) {
    if (_stars.length <= i) {
      _stars.add(Vector2.zero());
      _speeds.add(0);
    }
    
    double x = gameRef.size.x * (DateTime.now().microsecondsSinceEpoch % 100) / 100;
    if (randomY) {
      x = gameRef.size.x * (i / 100); // Distribute initially
    } else {
       x = (DateTime.now().microsecondsSinceEpoch % gameRef.size.x.toInt()).toDouble(); 
       // Just Random X
    }
    
    // Better Random
    x = (i * 1327) % gameRef.size.x;
    
    _stars[i] = Vector2(x, randomY ? (i * 723) % gameRef.size.y : -2);
    _speeds[i] = 10 + (i % 50) * 2.0; 
  }

  @override
  void render(Canvas canvas) {
    for (var star in _stars) {
      canvas.drawCircle(star.toOffset(), 1.5, _paint);
    }
  }

  @override
  void update(double dt) {
    for (int i = 0; i < _stars.length; i++) {
      _stars[i].y += _speeds[i] * dt;
      if (_stars[i].y > gameRef.size.y) {
        resetStar(i);
      }
    }
  }
}
