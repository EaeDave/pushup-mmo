import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pushquest/app/providers.dart';
import 'package:pushquest/domain/entities/player.dart';
import 'package:pushquest/domain/entities/workout_session.dart';
import 'package:pushquest/domain/repositories/game_repository.dart';
import 'package:pushquest/features/monsters/monster_catalog.dart';

class InMemoryGameRepository implements GameRepository {
  Player? savedPlayer;
  final List<WorkoutSession> savedSessions = [];

  @override
  Future<Player?> loadPlayer() async => savedPlayer;

  @override
  Future<List<WorkoutSession>> loadSessions() async => List.of(savedSessions);

  @override
  Future<void> savePlayer(Player player) async {
    savedPlayer = player;
  }

  @override
  Future<void> saveSession(WorkoutSession session) async {
    savedSessions.add(session);
  }
}

ProviderContainer buildContainer(InMemoryGameRepository repository) {
  final container = ProviderContainer(
    overrides: [gameRepositoryProvider.overrideWith((ref) => repository)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  group('BattleController', () {
    test('registrar flexão reduz HP e incrementa contador', () async {
      final repository = InMemoryGameRepository();
      final container = buildContainer(repository);
      final controller = container.read(gameControllerProvider.notifier);
      await controller.createPlayer('Ari');
      controller.startBattle(initialMonsters.first);

      await controller.recordManualPushUp();

      final state = container.read(gameControllerProvider);
      expect(state.currentBattle?.monsterCurrentHp, 9);
      expect(state.currentBattle?.pushUpsInBattle, 1);
      expect(state.player?.totalPushUps, 1);
    });

    test('monstro morre ao HP chegar a zero e vitória concede XP', () async {
      final repository = InMemoryGameRepository();
      final container = buildContainer(repository);
      final controller = container.read(gameControllerProvider.notifier);
      await controller.createPlayer('Ari');
      controller.startBattle(initialMonsters.first);

      for (var i = 0; i < 10; i++) {
        await controller.recordManualPushUp();
      }

      final state = container.read(gameControllerProvider);
      expect(state.currentBattle?.isVictory, isTrue);
      expect(state.currentBattle?.displayHp, 0);
      expect(state.player?.xp, 25);
      expect(state.player?.monstersDefeated, 1);
      expect(state.sessions, hasLength(1));
      expect(repository.savedSessions, hasLength(1));
    });

    test('desistência encerra batalha sem conceder XP', () async {
      final repository = InMemoryGameRepository();
      final container = buildContainer(repository);
      final controller = container.read(gameControllerProvider.notifier);
      await controller.createPlayer('Ari');
      controller.startBattle(initialMonsters.first);

      await controller.recordManualPushUp();
      await controller.quitBattle();

      final state = container.read(gameControllerProvider);
      expect(state.currentBattle, isNull);
      expect(state.player?.xp, 0);
      expect(state.sessions, isEmpty);
      expect(repository.savedSessions, isEmpty);
    });
  });
}
