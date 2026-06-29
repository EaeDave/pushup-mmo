import 'package:flutter_test/flutter_test.dart';
import 'package:pushquest/domain/services/xp_calculator.dart';

void main() {
  group('XpCalculator', () {
    test('XP necessário do level 1 é 100', () {
      expect(XpCalculator.xpToNextLevel(1), 100);
    });

    test('XP necessário do level 2 é 150', () {
      expect(XpCalculator.xpToNextLevel(2), 150);
    });

    test('XP necessário do level 3 é 200', () {
      expect(XpCalculator.xpToNextLevel(3), 200);
    });
  });
}
