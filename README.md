# PushQuest

<!-- business-readme:business-rules:start -->
## Regras de negócio

PushQuest é um app Android de flexões gamificado como RPG. O usuário cria um personagem local, enfrenta monstros e registra flexões manualmente. Cada flexão causa dano igual à força atual do jogador, com dano mínimo de 1.

O loop do MVP é: registrar flexão → reduzir HP do monstro → vencer batalha → ganhar XP → subir de nível quando houver XP suficiente → aumentar força → desbloquear monstros mais fortes.

### Jogador

- Novo jogador começa no level 1, 0 XP, 100 XP para próximo nível, força 1, 0 flexões totais e 0 monstros derrotados.
- O nome do jogador é obrigatório no onboarding local.
- Ao vencer uma batalha, o jogador recebe o XP fixo do monstro derrotado.
- Ao subir de nível, a força aumenta em 1 por nível ganho.
- O sistema permite múltiplos level ups em uma única recompensa de XP.
- Fórmula de XP para próximo nível: `100 + ((level - 1) * 50)`.

### Monstros

- Monstros iniciais ficam seedados em código.
- Desbloqueio depende do level do jogador.
- Monstros bloqueados aparecem na lista, mas não podem iniciar batalha.

### Batalha

- A batalha começa com HP atual igual ao HP máximo do monstro.
- O botão `Registrar flexão` representa a origem manual de flexões no MVP.
- Ao registrar flexão, o app incrementa flexões da batalha, dano total e flexões totais do jogador.
- HP exibido nunca fica negativo.
- Vitória acontece quando HP chega a 0.
- Vitória salva sessão no histórico.
- Desistência encerra batalha sem XP e sem sessão de vitória.

### Persistência

- O app é offline-first.
- Jogador e histórico são salvos localmente em SQLite via `sqflite`.
- Não há login, backend, sync, câmera real, multiplayer ou monetização no MVP inicial.
<!-- business-readme:business-rules:end -->

<!-- business-readme:technical:start -->
## Guia técnico

### Stack

- Flutter/Dart para app Android.
- Linux desktop habilitado apenas para teste local rápido no PC.
- Riverpod para estado de app.
- Flame para feedback visual da batalha.
- SQLite local com `sqflite`; no desktop, `sqflite_common_ffi` fornece o factory SQLite.
- `flutter_test` para testes de comportamento.

### Comandos

Comando único recomendado para testar no PC Linux:

```bash
./run-linux.sh
```

Comandos principais quando Flutter local existir:

```bash
flutter pub get
flutter test
flutter analyze
dart format --set-exit-if-changed .
flutter run -d linux
flutter build linux --debug
flutter build apk --debug
```

### Estrutura

```text
lib/
  app/                app, tema e providers
  data/               SQLite e repositórios concretos
  domain/             entidades, contratos e regras puras
  features/           telas e controllers por fluxo
  game/               camada Flame da batalha
  workout/            contrato de input de flexões

test/
  domain/             regras de cálculo/progressão
  features/battle/    comportamento do loop de batalha
```

### Teste local no PC

Para evitar instalar APK no celular a cada alteração, use o runner Linux:

```bash
flutter run -d linux
```

Esse modo é para desenvolvimento local. O script instala dependências Arch/pacman quando faltarem, baixa Flutter em `.tooling/flutter`, executa `flutter pub get` e abre o app. A validação final do produto continua sendo Android Emulator ou aparelho Android real.

### Variáveis de ambiente

Nenhuma variável obrigatória no MVP. Secrets e chaves de assinatura de produção devem ficar fora do repositório.
<!-- business-readme:technical:end -->
