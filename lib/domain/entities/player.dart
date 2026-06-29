class Player {
  const Player({
    required this.id,
    required this.name,
    required this.level,
    required this.xp,
    required this.xpToNextLevel,
    required this.strength,
    required this.totalPushUps,
    required this.monstersDefeated,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Player.initial({
    required String id,
    required String name,
    DateTime? now,
  }) {
    final timestamp = now ?? DateTime.now();
    return Player(
      id: id,
      name: name,
      level: 1,
      xp: 0,
      xpToNextLevel: 100,
      strength: 1,
      totalPushUps: 0,
      monstersDefeated: 0,
      createdAt: timestamp,
      updatedAt: timestamp,
    );
  }

  final String id;
  final String name;
  final int level;
  final int xp;
  final int xpToNextLevel;
  final int strength;
  final int totalPushUps;
  final int monstersDefeated;
  final DateTime createdAt;
  final DateTime updatedAt;

  Player copyWith({
    String? id,
    String? name,
    int? level,
    int? xp,
    int? xpToNextLevel,
    int? strength,
    int? totalPushUps,
    int? monstersDefeated,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Player(
      id: id ?? this.id,
      name: name ?? this.name,
      level: level ?? this.level,
      xp: xp ?? this.xp,
      xpToNextLevel: xpToNextLevel ?? this.xpToNextLevel,
      strength: strength ?? this.strength,
      totalPushUps: totalPushUps ?? this.totalPushUps,
      monstersDefeated: monstersDefeated ?? this.monstersDefeated,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
