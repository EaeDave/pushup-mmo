import '../entities/monster.dart';
import '../entities/player.dart';

class MonsterUnlockService {
  const MonsterUnlockService._();

  static bool isUnlocked(Player player, Monster monster) {
    return player.level >= monster.level;
  }
}
