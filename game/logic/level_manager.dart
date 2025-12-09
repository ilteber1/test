import 'package:flame/components.dart';
import '../cosmic_drift_game.dart';

class LevelManager extends TimerComponent with HasGameRef<CosmicDriftGame> {
  int level = 1;
  double difficultyMultiplier = 1.0;

  // Level up every 30 seconds
  LevelManager() : super(period: 30.0, repeat: true);

  @override
  void onTick() {
    level++;
    difficultyMultiplier += 0.2; // Increase difficulty by 20%
    // In a real app we would show a "Level Up!" text
    print('Level Up! Now Level $level');
  }
}
