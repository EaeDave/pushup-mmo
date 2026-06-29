import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Database? _database;

  Future<Database> get database async {
    final current = _database;
    if (current != null) {
      return current;
    }

    final opened = await _open();
    _database = opened;
    return opened;
  }

  Future<void> close() async {
    final current = _database;
    if (current == null) {
      return;
    }
    await current.close();
    _database = null;
  }

  Future<Database> _open() async {
    final databasesPath = await getDatabasesPath();
    final databasePath = path.join(databasesPath, 'pushquest.db');

    return openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE players (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            level INTEGER NOT NULL,
            xp INTEGER NOT NULL,
            xp_to_next_level INTEGER NOT NULL,
            strength INTEGER NOT NULL,
            total_push_ups INTEGER NOT NULL,
            monsters_defeated INTEGER NOT NULL,
            created_at TEXT NOT NULL,
            updated_at TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE workout_sessions (
            id TEXT PRIMARY KEY,
            started_at TEXT NOT NULL,
            ended_at TEXT NOT NULL,
            monster_id TEXT NOT NULL,
            push_ups INTEGER NOT NULL,
            damage_dealt INTEGER NOT NULL,
            xp_gained INTEGER NOT NULL,
            victory INTEGER NOT NULL
          )
        ''');
      },
    );
  }
}
