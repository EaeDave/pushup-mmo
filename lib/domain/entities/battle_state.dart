import 'monster.dart';
import 'player.dart';

class BattleState {
  const BattleState({
    required this.player,
    required this.monster,
    required this.monsterCurrentHp,
    required this.pushUpsInBattle,
    required this.totalDamageDealt,
    required this.isVictory,
    required this.isBattleActive,
    required this.startedAt,
    required this.xpGained,
    required this.levelsGained,
  });

  factory BattleState.initial({
    required Player player,
    required Monster monster,
    DateTime? startedAt,
  }) {
    return BattleState(
      player: player,
      monster: monster,
      monsterCurrentHp: monster.maxHp,
      pushUpsInBattle: 0,
      totalDamageDealt: 0,
      isVictory: false,
      isBattleActive: true,
      startedAt: startedAt ?? DateTime.now(),
      xpGained: 0,
      levelsGained: 0,
    );
  }

  final Player player;
  final Monster monster;
  final int monsterCurrentHp;
  final int pushUpsInBattle;
  final int totalDamageDealt;
  final bool isVictory;
  final bool isBattleActive;
  final DateTime startedAt;
  final int xpGained;
  final int levelsGained;

  int get displayHp => monsterCurrentHp < 0 ? 0 : monsterCurrentHp;

  double get hpRatio {
    if (monster.maxHp <= 0) {
      return 0;
    }
    return displayHp / monster.maxHp;
  }

  BattleState copyWith({
    Player? player,
    Monster? monster,
    int? monsterCurrentHp,
    int? pushUpsInBattle,
    int? totalDamageDealt,
    bool? isVictory,
    bool? isBattleActive,
    DateTime? startedAt,
    int? xpGained,
    int? levelsGained,
  }) {
    return BattleState(
      player: player ?? this.player,
      monster: monster ?? this.monster,
      monsterCurrentHp: monsterCurrentHp ?? this.monsterCurrentHp,
      pushUpsInBattle: pushUpsInBattle ?? this.pushUpsInBattle,
      totalDamageDealt: totalDamageDealt ?? this.totalDamageDealt,
      isVictory: isVictory ?? this.isVictory,
      isBattleActive: isBattleActive ?? this.isBattleActive,
      startedAt: startedAt ?? this.startedAt,
      xpGained: xpGained ?? this.xpGained,
      levelsGained: levelsGained ?? this.levelsGained,
    );
  }
}
