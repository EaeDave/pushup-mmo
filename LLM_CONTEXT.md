<!-- business-readme:context:start -->
# LLM Context

## Current business rule map

- Jogador inicial, XP, força e level up: `lib/domain/entities/player.dart`, `lib/domain/services/level_service.dart`, `test/domain/level_service_test.dart`.
- Dano por flexão: `lib/domain/services/damage_calculator.dart`, `test/domain/damage_calculator_test.dart`.
- XP necessário: `lib/domain/services/xp_calculator.dart`, `test/domain/xp_calculator_test.dart`.
- Monstros e desbloqueio: `lib/features/monsters/monster_catalog.dart`, `lib/domain/services/monster_unlock_service.dart`.
- Loop de batalha, vitória, desistência e sessão: `lib/features/battle/battle_controller.dart`, `test/features/battle/battle_controller_test.dart`.
- Persistência local: `lib/data/local/app_database.dart`, `lib/data/repositories/sqlite_game_repository.dart`.

## Technical map for future LLMs

Entrypoint: `lib/main.dart` → `PushQuestApp` → `BootstrapScreen`. Estado global: `gameControllerProvider`. Repositório: `GameRepository`, implementação SQLite com `sqflite`; desktop inicializa `sqflite_common_ffi` em `lib/main.dart`. Flame fica isolado em `PushQuestGame` e não deve conter regra de RPG. `linux/` é runner dev-only para testar no PC sem instalar APK. `run-linux.sh` é o comando único de bootstrap/teste local: instala dependências Arch via pacman, clona Flutter stable em `.tooling/flutter`, roda `pub get` e executa `flutter run -d linux`.

Validações neste ambiente devem usar Docker porque `flutter` e `dart` não existem no host. Montar `/tmp/pushquest-pub-cache` evita perda do cache entre containers.

## Conflicts and unknowns

- PRD prefere Drift ou sqflite; MVP escolheu sqflite por simplicidade e menor setup.
- Release Android usa debug signing para permitir build local; assinatura real de produção ainda precisa ser configurada fora do repo.
- Câmera/pose detection fora do MVP; contrato existe, implementação real não.
- Linux desktop não muda escopo produto; serve só para ciclo local de QA.

## History

- 2026-06-29: Projeto Flutter criado do zero a partir do PRD `prd-fase-1-mvp-pushquest-flutter-flame.md`. Regras iniciais, stack, docs de agente, domínio, batalha, persistência local SQLite e testes de comportamento adicionados.
- 2026-06-29: Runner Linux desktop adicionado para teste local no PC. `sqflite_common_ffi` movido para dependência runtime e `lib/main.dart` configura `databaseFactoryFfi` em Linux/macOS/Windows.
- 2026-06-29: `run-linux.sh` adicionado para deixar o teste local em um único comando, sem exigir instalação manual prévia de Flutter.
<!-- business-readme:context:end -->
