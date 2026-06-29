class Monster {
  const Monster({
    required this.id,
    required this.name,
    required this.level,
    required this.maxHp,
    required this.xpReward,
    required this.spritePath,
    required this.description,
  });

  final String id;
  final String name;
  final int level;
  final int maxHp;
  final int xpReward;
  final String spritePath;
  final String description;
}
