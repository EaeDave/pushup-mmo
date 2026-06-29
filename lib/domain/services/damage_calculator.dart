import '../entities/player.dart';

class DamageCalculator {
  const DamageCalculator._();

  static int calculateFor(Player player) {
    if (player.strength < 1) {
      return 1;
    }
    return player.strength;
  }
}
