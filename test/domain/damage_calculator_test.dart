import 'package:flutter_test/flutter_test.dart';
import 'package:pushquest/domain/entities/player.dart';
import 'package:pushquest/domain/services/damage_calculator.dart';

void main() {
  group('DamageCalculator', () {
    test('força 1 causa 1 de dano', () {
      final player = Player.initial(id: 'p1', name: 'Ari');

      expect(DamageCalculator.calculateFor(player), 1);
    });

    test('força 5 causa 5 de dano', () {
      final player = Player.initial(
        id: 'p1',
        name: 'Ari',
      ).copyWith(strength: 5);

      expect(DamageCalculator.calculateFor(player), 5);
    });

    test('força menor que 1 ainda causa pelo menos 1', () {
      final player = Player.initial(
        id: 'p1',
        name: 'Ari',
      ).copyWith(strength: 0);

      expect(DamageCalculator.calculateFor(player), 1);
    });
  });
}
