import '../entities/player.dart';
import '../entities/workout_session.dart';

abstract interface class GameRepository {
  Future<Player?> loadPlayer();

  Future<void> savePlayer(Player player);

  Future<List<WorkoutSession>> loadSessions();

  Future<void> saveSession(WorkoutSession session);
}
