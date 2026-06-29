# PushQuest — guia para agentes

## Objetivo

Construir MVP Android de flexões gamificado RPG. Core loop obrigatório: flexão manual → dano → vitória → XP → level up → força maior → monstro mais forte.

## Stack

- Flutter 3 / Dart 3.
- Riverpod para estado.
- Flame para camada visual da batalha.
- SQLite local via `sqflite`; desktop usa `sqflite_common_ffi` em runtime.
- Testes com `flutter_test`.

## Comandos principais

Para testar no PC Linux com um comando:

```bash
./run-linux.sh
```

O script usa `.tooling/flutter` local ao projeto e instala dependências via `pacman` quando necessário. Para validações automatizadas sem Flutter local, ainda é possível usar Docker:

```bash
docker run --rm -v /tmp/pushquest-pub-cache:/root/.pub-cache -v "$PWD":/app -w /app ghcr.io/cirruslabs/flutter:stable flutter test
docker run --rm -v /tmp/pushquest-pub-cache:/root/.pub-cache -v "$PWD":/app -w /app ghcr.io/cirruslabs/flutter:stable flutter analyze
docker run --rm -v /tmp/pushquest-pub-cache:/root/.pub-cache -v "$PWD":/app -w /app ghcr.io/cirruslabs/flutter:stable dart format --set-exit-if-changed .
docker run --rm -v /tmp/pushquest-pub-cache:/root/.pub-cache -v "$PWD":/app -w /app ghcr.io/cirruslabs/flutter:stable flutter build linux --debug
docker run --rm -v /tmp/pushquest-pub-cache:/root/.pub-cache -v "$PWD":/app -w /app ghcr.io/cirruslabs/flutter:stable flutter build apk --debug
```

Com Flutter local:

```bash
flutter pub get
flutter test
flutter analyze
dart format --set-exit-if-changed .
flutter run -d linux
flutter build linux --debug
flutter build apk --debug
```

## Estrutura

- `lib/domain/`: entidades e regras puras. UI não calcula XP/dano.
- `lib/data/`: SQLite e implementação de repositório.
- `lib/features/`: telas e controllers por fluxo.
- `lib/game/`: Flame; só feedback visual da batalha.
- `lib/workout/`: abstração de origem de flexões.
- `linux/`: runner desktop só para teste local rápido.
- `test/`: testes de comportamento, sem mocks frágeis.

## Padrões arquitetura

- UI chama `GameController`; regra fica em services/domain.
- Persistência passa por `GameRepository`.
- `PushUpInput` separa input manual de futura câmera.
- Monstros ficam seedados em `monster_catalog.dart` até surgir necessidade real de DB remoto/local editável.

## Convenções nome

- Entidades: substantivos (`Player`, `Monster`, `WorkoutSession`).
- Services puros: regra explícita (`DamageCalculator`, `LevelService`).
- Features: pasta por fluxo (`onboarding`, `home`, `monsters`, `battle`, `history`).
- Texto visível ao usuário em PT-BR.

## Variáveis ambiente

Nenhuma obrigatória no MVP. Não versionar secrets. Assinatura Android real deve ser configurada fora do repo.

## Decisões técnicas

- `sqflite` escolhido em vez de Drift para reduzir geração de código no MVP.
- Flame usa formas simples; sem bloquear por assets.
- Android minSdk 26 para cumprir Android 8+.
- Release local usa debug signing só para build; produção exige chave externa.
- Linux desktop existe para QA local, não como plataforma produto do MVP.

## Cuidados conhecidos

- Host atual não tem Flutter/Dart; validações rodam via Docker.
- `./run-linux.sh` faz bootstrap de Flutter local em `.tooling/flutter` e abre o app Linux.
- Não adicionar câmera/pose detection ainda. `PosePushUpInputStub` lança erro explícito.
- Não criar regra de negócio na UI.
- Não adicionar dependência sem justificar no README/AGENTS.

## Checklist antes de finalizar tarefa

1. Teste novo/alterado cobrindo comportamento.
2. `flutter test` verde.
3. `flutter analyze` verde.
4. `dart format --set-exit-if-changed .` verde.
5. Build Linux dev validado quando mudança afetar teste desktop.
6. Build Android debug validado quando mudança afetar app.
7. README/AGENTS/LLM_CONTEXT atualizados se regra/decisão mudar.
8. Sem pendência marcada, código morto, mock fake ou secret versionado.
