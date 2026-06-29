class XpCalculator {
  const XpCalculator._();

  static int xpToNextLevel(int level) {
    if (level < 1) {
      throw ArgumentError.value(
        level,
        'level',
        'Level deve ser maior ou igual a 1.',
      );
    }
    return 100 + ((level - 1) * 50);
  }
}
