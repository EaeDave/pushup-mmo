import 'package:flutter_test/flutter_test.dart';
import 'package:pushquest/domain/entities/player.dart';
import 'package:pushquest/domain/services/level_service.dart';

void main() {
  group('LevelService', () {
    test('jogador sobe de nível quando XP suficiente', () {
      final player = Player.initial(id: 'p1', name: 'Ari').copyWith(xp: 90);

      final result = LevelService.addXp(player, 10);

      expect(result.levelsGained, 1);
      expect(result.player.level, 2);
      expect(result.player.xp, 0);
      expect(result.player.xpToNextLevel, 150);
      expect(result.player.strength, 2);
    });

    test('jogador não sobe se XP insuficiente', () {
      final player = Player.initial(id: 'p1', name: 'Ari').copyWith(xp: 20);

      final result = LevelService.addXp(player, 25);

      expect(result.levelsGained, 0);
      expect(result.player.level, 1);
      expect(result.player.xp, 45);
      expect(result.player.strength, 1);
    });

    test('múltiplos level ups funcionam', () {
      final player = Player.initial(id: 'p1', name: 'Ari').copyWith(xp: 90);

      final result = LevelService.addXp(player, 300);

      expect(result.levelsGained, 2);
      expect(result.player.level, 3);
      expect(result.player.xp, 140);
      expect(result.player.xpToNextLevel, 200);
      expect(result.player.strength, 3);
    });
  });
}
