import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/repository_providers.dart';
import '../../domain/entities/battle_state.dart';
import '../../domain/entities/monster.dart';
import '../../domain/entities/player.dart';
import '../../domain/entities/workout_session.dart';
import '../../domain/repositories/game_repository.dart';
import '../../domain/services/damage_calculator.dart';
import '../../domain/services/level_service.dart';
import '../../domain/services/monster_unlock_service.dart';

class GameAppState {
  const GameAppState({
    required this.player,
    required this.sessions,
    required this.currentBattle,
    required this.isLoading,
    required this.errorMessage,
  });

  factory GameAppState.initial() {
    return const GameAppState(
      player: null,
      sessions: <WorkoutSession>[],
      currentBattle: null,
      isLoading: true,
      errorMessage: null,
    );
  }

  final Player? player;
  final List<WorkoutSession> sessions;
  final BattleState? currentBattle;
  final bool isLoading;
  final String? errorMessage;

  GameAppState copyWith({
    Player? player,
    List<WorkoutSession>? sessions,
    BattleState? currentBattle,
    bool clearBattle = false,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return GameAppState(
      player: player ?? this.player,
      sessions: sessions ?? this.sessions,
      currentBattle: clearBattle ? null : (currentBattle ?? this.currentBattle),
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class GameController extends Notifier<GameAppState> {
  late GameRepository _repository;

  @override
  GameAppState build() {
    _repository = ref.watch(gameRepositoryProvider);
    return GameAppState.initial();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final player = await _repository.loadPlayer();
      final sessions = await _repository.loadSessions();
      state = GameAppState(
        player: player,
        sessions: sessions,
        currentBattle: null,
        isLoading: false,
        errorMessage: null,
      );
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Não foi possível carregar o progresso local.',
      );
    }
  }

  Future<void> createPlayer(String name) async {
    final cleanName = name.trim();
    if (cleanName.isEmpty) {
      state = state.copyWith(
        errorMessage: 'Informe um nome para criar seu personagem.',
      );
      return;
    }

    final now = DateTime.now();
    final player = Player.initial(
      id: 'player_${now.microsecondsSinceEpoch}',
      name: cleanName,
      now: now,
    );

    try {
      await _repository.savePlayer(player);
      state = state.copyWith(
        player: player,
        isLoading: false,
        clearError: true,
      );
    } catch (_) {
      state = state.copyWith(
        errorMessage: 'Não foi possível salvar o personagem.',
      );
    }
  }

  void startBattle(Monster monster) {
    final player = state.player;
    if (player == null) {
      state = state.copyWith(
        errorMessage: 'Crie um personagem antes de batalhar.',
      );
      return;
    }

    if (!MonsterUnlockService.isUnlocked(player, monster)) {
      state = state.copyWith(
        errorMessage: 'Monstro bloqueado para seu nível atual.',
      );
      return;
    }

    state = state.copyWith(
      currentBattle: BattleState.initial(player: player, monster: monster),
      clearError: true,
    );
  }

  Future<void> recordManualPushUp() async {
    final battle = state.currentBattle;
    final player = state.player;
    if (battle == null || player == null || !battle.isBattleActive) {
      return;
    }

    final damage = DamageCalculator.calculateFor(player);
    final updatedHp = battle.monsterCurrentHp - damage;
    final now = DateTime.now();
    final playerAfterPushUp = player.copyWith(
      totalPushUps: player.totalPushUps + 1,
      updatedAt: now,
    );

    var updatedBattle = battle.copyWith(
      player: playerAfterPushUp,
      monsterCurrentHp: updatedHp < 0 ? 0 : updatedHp,
      pushUpsInBattle: battle.pushUpsInBattle + 1,
      totalDamageDealt: battle.totalDamageDealt + damage,
    );

    if (updatedBattle.displayHp == 0) {
      final progression = LevelService.addXp(
        playerAfterPushUp,
        battle.monster.xpReward,
      );
      final playerAfterVictory = progression.player.copyWith(
        monstersDefeated: progression.player.monstersDefeated + 1,
        updatedAt: now,
      );
      final session = WorkoutSession(
        id: 'session_${now.microsecondsSinceEpoch}',
        startedAt: battle.startedAt,
        endedAt: now,
        monsterId: battle.monster.id,
        pushUps: updatedBattle.pushUpsInBattle,
        damageDealt: updatedBattle.totalDamageDealt,
        xpGained: battle.monster.xpReward,
        victory: true,
      );

      updatedBattle = updatedBattle.copyWith(
        player: playerAfterVictory,
        isVictory: true,
        isBattleActive: false,
        xpGained: battle.monster.xpReward,
        levelsGained: progression.levelsGained,
      );

      state = state.copyWith(
        player: playerAfterVictory,
        currentBattle: updatedBattle,
        sessions: [session, ...state.sessions],
        clearError: true,
      );

      await _repository.savePlayer(playerAfterVictory);
      await _repository.saveSession(session);
      return;
    }

    state = state.copyWith(
      player: playerAfterPushUp,
      currentBattle: updatedBattle,
      clearError: true,
    );
    await _repository.savePlayer(playerAfterPushUp);
  }

  Future<void> quitBattle() async {
    final player = state.player;
    state = state.copyWith(clearBattle: true, clearError: true);
    if (player != null) {
      await _repository.savePlayer(player);
    }
  }

  void continueAfterVictory() {
    state = state.copyWith(clearBattle: true, clearError: true);
  }
}
