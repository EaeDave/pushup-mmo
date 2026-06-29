import '../entities/player.dart';
import 'xp_calculator.dart';

class LevelUpResult {
  const LevelUpResult({required this.player, required this.levelsGained});

  final Player player;
  final int levelsGained;
}

class LevelService {
  const LevelService._();

  static LevelUpResult addXp(Player player, int xpGained) {
    if (xpGained < 0) {
      throw ArgumentError.value(
        xpGained,
        'xpGained',
        'XP ganho não pode ser negativo.',
      );
    }

    var level = player.level;
    var xp = player.xp + xpGained;
    var xpToNextLevel = XpCalculator.xpToNextLevel(level);
    var levelsGained = 0;

    while (xp >= xpToNextLevel) {
      xp -= xpToNextLevel;
      level += 1;
      levelsGained += 1;
      xpToNextLevel = XpCalculator.xpToNextLevel(level);
    }

    return LevelUpResult(
      player: player.copyWith(
        level: level,
        xp: xp,
        xpToNextLevel: xpToNextLevel,
        strength: player.strength + levelsGained,
      ),
      levelsGained: levelsGained,
    );
  }
}
