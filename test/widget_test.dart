import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pushquest/app/app.dart';
import 'package:pushquest/app/providers.dart';
import 'package:pushquest/domain/entities/player.dart';
import 'package:pushquest/domain/entities/workout_session.dart';
import 'package:pushquest/domain/repositories/game_repository.dart';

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

void main() {
  testWidgets('exibe onboarding quando ainda não existe jogador local', (
    tester,
  ) async {
    final repository = InMemoryGameRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [gameRepositoryProvider.overrideWith((ref) => repository)],
        child: const PushQuestApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PushQuest'), findsOneWidget);
    expect(find.text('Criar personagem'), findsOneWidget);
  });
}
