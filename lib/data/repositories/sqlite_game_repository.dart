import 'package:sqflite/sqflite.dart';

import '../../domain/entities/player.dart';
import '../../domain/entities/workout_session.dart';
import '../../domain/repositories/game_repository.dart';
import '../local/app_database.dart';

class SqliteGameRepository implements GameRepository {
  const SqliteGameRepository(this._appDatabase);

  final AppDatabase _appDatabase;

  @override
  Future<Player?> loadPlayer() async {
    final db = await _appDatabase.database;
    final rows = await db.query('players', limit: 1);
    if (rows.isEmpty) {
      return null;
    }
    return _playerFromRow(rows.first);
  }

  @override
  Future<List<WorkoutSession>> loadSessions() async {
    final db = await _appDatabase.database;
    final rows = await db.query('workout_sessions', orderBy: 'ended_at DESC');
    return rows.map(_sessionFromRow).toList(growable: false);
  }

  @override
  Future<void> savePlayer(Player player) async {
    final db = await _appDatabase.database;
    await db.insert(
      'players',
      _playerToRow(player),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> saveSession(WorkoutSession session) async {
    final db = await _appDatabase.database;
    await db.insert(
      'workout_sessions',
      _sessionToRow(session),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Map<String, Object?> _playerToRow(Player player) {
    return {
      'id': player.id,
      'name': player.name,
      'level': player.level,
      'xp': player.xp,
      'xp_to_next_level': player.xpToNextLevel,
      'strength': player.strength,
      'total_push_ups': player.totalPushUps,
      'monsters_defeated': player.monstersDefeated,
      'created_at': player.createdAt.toIso8601String(),
      'updated_at': player.updatedAt.toIso8601String(),
    };
  }

  Player _playerFromRow(Map<String, Object?> row) {
    return Player(
      id: row['id']! as String,
      name: row['name']! as String,
      level: row['level']! as int,
      xp: row['xp']! as int,
      xpToNextLevel: row['xp_to_next_level']! as int,
      strength: row['strength']! as int,
      totalPushUps: row['total_push_ups']! as int,
      monstersDefeated: row['monsters_defeated']! as int,
      createdAt: DateTime.parse(row['created_at']! as String),
      updatedAt: DateTime.parse(row['updated_at']! as String),
    );
  }

  Map<String, Object?> _sessionToRow(WorkoutSession session) {
    return {
      'id': session.id,
      'started_at': session.startedAt.toIso8601String(),
      'ended_at': session.endedAt.toIso8601String(),
      'monster_id': session.monsterId,
      'push_ups': session.pushUps,
      'damage_dealt': session.damageDealt,
      'xp_gained': session.xpGained,
      'victory': session.victory ? 1 : 0,
    };
  }

  WorkoutSession _sessionFromRow(Map<String, Object?> row) {
    return WorkoutSession(
      id: row['id']! as String,
      startedAt: DateTime.parse(row['started_at']! as String),
      endedAt: DateTime.parse(row['ended_at']! as String),
      monsterId: row['monster_id']! as String,
      pushUps: row['push_ups']! as int,
      damageDealt: row['damage_dealt']! as int,
      xpGained: row['xp_gained']! as int,
      victory: (row['victory']! as int) == 1,
    );
  }
}
