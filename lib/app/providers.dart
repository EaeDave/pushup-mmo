import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/battle/battle_controller.dart';

export 'repository_providers.dart';

final gameControllerProvider = NotifierProvider<GameController, GameAppState>(
  GameController.new,
);
