class WorkoutSession {
  const WorkoutSession({
    required this.id,
    required this.startedAt,
    required this.endedAt,
    required this.monsterId,
    required this.pushUps,
    required this.damageDealt,
    required this.xpGained,
    required this.victory,
  });

  final String id;
  final DateTime startedAt;
  final DateTime endedAt;
  final String monsterId;
  final int pushUps;
  final int damageDealt;
  final int xpGained;
  final bool victory;
}
