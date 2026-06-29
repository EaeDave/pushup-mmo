import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/local/app_database.dart';
import '../data/repositories/sqlite_game_repository.dart';
import '../domain/repositories/game_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(() {
    database.close();
  });
  return database;
});

final gameRepositoryProvider = Provider<GameRepository>((ref) {
  return SqliteGameRepository(ref.watch(appDatabaseProvider));
});
