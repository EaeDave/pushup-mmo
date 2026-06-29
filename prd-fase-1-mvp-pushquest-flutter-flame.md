# PRD — MVP do App de Flexões Gamificado RPG/MMORPG

## 1. Visão geral

### Nome provisório
**PushQuest**

### Descrição
Aplicativo mobile gamificado de flexões no estilo RPG, onde o usuário enfrenta monstros realizando flexões. Cada flexão causa dano ao inimigo. Ao derrotar monstros, o usuário ganha XP, sobe de nível, aumenta seus atributos e desbloqueia inimigos mais fortes.

O MVP deve focar no ciclo principal de jogo:

```text
fazer flexão → causar dano → derrotar monstro → ganhar XP → subir de nível → enfrentar monstro mais forte
```

A primeira versão não precisa ter detecção real por câmera. O contador de flexões pode ser manual para validar o loop de gameplay. A arquitetura, porém, deve ser preparada para substituir o contador manual por câmera/pose detection no futuro.

---

## 2. Objetivo do MVP

Criar um app Android funcional, gamificado e viciante o suficiente para validar se o usuário se sente motivado a fazer flexões enfrentando monstros.

O MVP deve responder às perguntas:

1. O loop de batalha é divertido?
2. O usuário entende claramente que flexões causam dano?
3. A progressão de XP, nível e monstros mais fortes gera motivação?
4. O app consegue salvar o progresso localmente?
5. A arquitetura permite adicionar câmera e pose detection depois sem reescrever o jogo inteiro?

---

## 3. Stack técnica decidida

### Mobile
- **Flutter**
- **Dart**
- **Android primeiro**
- iOS fora do escopo do MVP

### Game engine
- **Flame**
  - Usar para tela de batalha, animações simples, sprites, feedback visual de dano e monstro.

### Estado
Escolher uma das opções abaixo e manter consistência no projeto inteiro:

- Preferência: **Riverpod**
- Alternativa aceitável: **Bloc/Cubit**

Para o MVP, preferir **Riverpod** por simplicidade e produtividade.

### Banco local
- **SQLite**
- Preferência: `drift` ou `sqflite`
- O progresso do usuário deve funcionar offline.

### Backend
Fora do escopo do MVP.

Preparar a arquitetura para sync futuro, mas não implementar backend agora.

### Câmera / pose detection
Fora do escopo funcional do MVP.

Preparar interface/contrato para que o contador manual possa ser substituído depois por:

- câmera;
- ML Kit Pose Detection;
- MediaPipe;
- módulo nativo Android, se necessário.

---

## 4. Plataforma alvo

### MVP
- Android

### Requisitos mínimos sugeridos
- Android 8+
- Layout responsivo para telas comuns de celular
- Modo retrato obrigatório no MVP

---

## 5. Público-alvo

Usuários que querem fazer flexões, mas precisam de motivação extra através de progressão, RPG, combate, monstros e metas diárias.

Perfil esperado:

- iniciantes em treino;
- pessoas que gostam de RPG, anime, jogos mobile ou MMORPG;
- usuários que querem transformar treino em jogo;
- pessoas que treinam em casa.

---

## 6. Escopo do MVP

### Incluso no MVP

1. Tela inicial
2. Criação/localização de perfil local simples
3. Sistema de jogador
4. Sistema de monstros
5. Tela de batalha
6. Botão manual de flexão
7. Dano por flexão
8. HP do monstro
9. Vitória ao zerar HP do monstro
10. XP ao vencer
11. Level up
12. Aumento de atributo de força
13. Desbloqueio simples de monstros mais fortes
14. Histórico básico de sessões
15. Persistência local
16. Interface com visual RPG simples
17. Arquitetura preparada para câmera no futuro

### Fora do MVP

1. Multiplayer em tempo real
2. Guildas
3. Boss global online
4. Ranking online
5. Login
6. Backend
7. Loja
8. Inventário completo
9. Equipamentos complexos
10. Detecção real de flexão por câmera
11. Pose detection
12. WebSocket
13. Notificações push
14. iOS
15. Monetização

---

## 7. Loop principal do jogo

### Core loop

```text
Usuário inicia batalha
↓
Monstro aparece com HP
↓
Usuário registra uma flexão
↓
Flexão causa dano
↓
Monstro perde HP
↓
Se HP > 0, batalha continua
↓
Se HP <= 0, monstro morre
↓
Usuário ganha XP
↓
Usuário pode subir de nível
↓
Novos monstros ficam disponíveis
↓
Usuário inicia próxima batalha
```

### Regra base do MVP

```text
1 flexão = dano baseado na força do jogador
```

No início:

```text
força = 1
dano por flexão = 1
```

Depois:

```text
dano = força do jogador
```

---

## 8. Sistemas do MVP

## 8.1. Sistema de jogador

### Dados do jogador

```dart
class Player {
  final String id;
  final String name;
  final int level;
  final int xp;
  final int xpToNextLevel;
  final int strength;
  final int totalPushUps;
  final int monstersDefeated;
  final DateTime createdAt;
  final DateTime updatedAt;
}
```

### Estado inicial

```text
level: 1
xp: 0
xpToNextLevel: 100
strength: 1
totalPushUps: 0
monstersDefeated: 0
```

### Level up

Quando o XP atual for maior ou igual ao XP necessário:

```text
level += 1
xp -= xpToNextLevel
xpToNextLevel = calcular novo requisito
strength += 1 a cada nível
```

### Fórmula simples de XP para próximo nível

```text
xpToNextLevel = 100 + ((level - 1) * 50)
```

Exemplos:

```text
Level 1 → 100 XP
Level 2 → 150 XP
Level 3 → 200 XP
Level 4 → 250 XP
```

---

## 8.2. Sistema de monstros

### Dados do monstro

```dart
class Monster {
  final String id;
  final String name;
  final int level;
  final int maxHp;
  final int xpReward;
  final String spritePath;
  final String description;
}
```

### Monstros iniciais

```text
Slime Fraco
Level: 1
HP: 10
XP: 25

Goblin Pequeno
Level: 2
HP: 20
XP: 45

Lobo Sombrio
Level: 3
HP: 35
XP: 70

Orc Iniciante
Level: 5
HP: 60
XP: 120

Mini Boss: Golem de Pedra
Level: 8
HP: 120
XP: 250
```

### Desbloqueio de monstros

No MVP, o desbloqueio pode ser baseado no nível do jogador.

```text
Jogador level 1: Slime Fraco
Jogador level 2: Goblin Pequeno
Jogador level 3: Lobo Sombrio
Jogador level 5: Orc Iniciante
Jogador level 8: Golem de Pedra
```

---

## 8.3. Sistema de batalha

### Dados da batalha

```dart
class BattleState {
  final Player player;
  final Monster monster;
  final int monsterCurrentHp;
  final int pushUpsInBattle;
  final int totalDamageDealt;
  final bool isVictory;
  final bool isBattleActive;
}
```

### Ações da batalha

#### Iniciar batalha

Entrada:

```text
monsterId
```

Resultado:

```text
carrega monstro
define HP atual = maxHp
reseta contadores da batalha
marca batalha como ativa
```

#### Registrar flexão

No MVP, isso acontece ao apertar um botão.

Regra:

```text
damage = player.strength
monsterCurrentHp -= damage
pushUpsInBattle += 1
totalDamageDealt += damage
player.totalPushUps += 1
```

Se o HP do monstro chegar a zero:

```text
encerrar batalha com vitória
dar XP ao jogador
incrementar monstersDefeated
salvar sessão
```

### Dano mínimo

```text
damage mínimo = 1
```

### HP mínimo exibido

Nunca exibir HP negativo.

```text
displayHp = max(monsterCurrentHp, 0)
```

---

## 8.4. Sistema de sessões

Cada batalha vencida deve gerar uma sessão simples.

```dart
class WorkoutSession {
  final String id;
  final DateTime startedAt;
  final DateTime endedAt;
  final String monsterId;
  final int pushUps;
  final int damageDealt;
  final int xpGained;
  final bool victory;
}
```

### Histórico básico

A tela de histórico deve mostrar:

```text
data
monstro derrotado
flexões feitas
XP ganho
```

---

## 8.5. Sistema de progressão

### Regras do MVP

- Cada monstro dá XP fixo.
- Cada level up aumenta força.
- Força aumenta dano.
- Dano maior permite derrotar monstros fortes com menos flexões.
- Monstros mais fortes têm mais HP e dão mais XP.

### Exemplo

```text
Jogador level 1
Força 1
Slime tem 10 HP
Precisa de 10 flexões

Jogador level 3
Força 3
Goblin tem 20 HP
Precisa de aproximadamente 7 flexões
```

---

## 9. Telas do MVP

## 9.1. Splash / carregamento

### Objetivo
Carregar dados locais e verificar se já existe jogador salvo.

### Comportamento

```text
se não existe jogador → ir para onboarding
se existe jogador → ir para home
```

---

## 9.2. Onboarding simples

### Campos

```text
Nome do jogador
```

### Ação

```text
Criar personagem
```

### Resultado

Cria jogador local com status inicial.

---

## 9.3. Home

### Deve exibir

```text
nome do jogador
level
XP atual / XP próximo nível
força
total de flexões
monstros derrotados
botão "Batalhar"
botão "Histórico"
```

### Ações

```text
Batalhar → tela de seleção de monstro
Histórico → tela de histórico
```

---

## 9.4. Seleção de monstro

### Deve exibir

Lista de monstros disponíveis e bloqueados.

Para cada monstro:

```text
nome
level
HP
XP reward
status: disponível ou bloqueado
```

### Regra

Usuário só pode iniciar batalha contra monstros desbloqueados.

---

## 9.5. Tela de batalha

### Deve conter

```text
sprite/animação do monstro
nome do monstro
barra de HP
HP atual / HP máximo
level do jogador
força do jogador
flexões feitas na batalha
botão "Registrar flexão"
botão "Desistir"
feedback visual de dano
```

### Feedback ao registrar flexão

Quando o usuário apertar o botão:

```text
monstro pisca ou sofre impacto
aparece texto flutuante: "-X"
barra de HP diminui
contador de flexões aumenta
```

### Vitória

Ao derrotar o monstro:

```text
mostrar modal/tela de vitória
mostrar XP ganho
mostrar flexões feitas
mostrar se subiu de nível
botão "Continuar"
```

---

## 9.6. Histórico

### Deve mostrar

Lista de sessões recentes:

```text
Data
Monstro
Flexões
XP
Vitória
```

### MVP
Não precisa de filtros avançados.

---

## 10. Requisitos funcionais

### RF-001 — Criar jogador local
O app deve permitir criar um jogador local informando um nome.

### RF-002 — Persistir jogador
O app deve salvar o jogador localmente e carregar automaticamente ao abrir o app.

### RF-003 — Exibir status do jogador
O app deve exibir level, XP, força, total de flexões e monstros derrotados.

### RF-004 — Listar monstros
O app deve listar os monstros disponíveis e bloqueados.

### RF-005 — Iniciar batalha
O usuário deve conseguir iniciar batalha contra um monstro desbloqueado.

### RF-006 — Registrar flexão manual
O usuário deve conseguir apertar um botão para registrar uma flexão.

### RF-007 — Causar dano
Cada flexão registrada deve causar dano ao monstro com base na força do jogador.

### RF-008 — Atualizar HP
A barra e o valor de HP do monstro devem atualizar imediatamente após cada flexão.

### RF-009 — Detectar vitória
Quando o HP do monstro chegar a zero, o app deve encerrar a batalha com vitória.

### RF-010 — Conceder XP
Ao vencer, o jogador deve receber o XP do monstro.

### RF-011 — Subir de nível
Se o XP acumulado for suficiente, o jogador deve subir de nível.

### RF-012 — Aumentar força
Ao subir de nível, a força do jogador deve aumentar.

### RF-013 — Salvar sessão
Cada batalha finalizada com vitória deve salvar uma sessão no histórico.

### RF-014 — Exibir histórico
O app deve exibir o histórico básico de batalhas vencidas.

### RF-015 — Desistir da batalha
O usuário deve poder desistir da batalha sem ganhar XP.

---

## 11. Requisitos não funcionais

### RNF-001 — Offline first
O MVP deve funcionar sem internet.

### RNF-002 — Persistência local
Dados do jogador e histórico devem ser armazenados localmente.

### RNF-003 — Responsividade
A UI deve funcionar bem em celulares Android comuns.

### RNF-004 — Performance
A tela de batalha deve responder imediatamente ao clique de flexão.

### RNF-005 — Arquitetura modular
A lógica de jogo deve ser separada da UI.

### RNF-006 — Preparado para câmera
O sistema de input de flexão deve ser abstrato para permitir trocar o botão manual por pose detection depois.

### RNF-007 — Testabilidade
As regras de dano, XP, level up e batalha devem ter testes unitários.

---

## 12. Arquitetura esperada

## 12.1. Estrutura de pastas sugerida

```text
lib/
  main.dart

  app/
    app.dart
    router.dart
    theme.dart

  core/
    constants/
    errors/
    utils/

  data/
    local/
      app_database.dart
      player_dao.dart
      session_dao.dart
    repositories/
      player_repository_impl.dart
      session_repository_impl.dart

  domain/
    entities/
      player.dart
      monster.dart
      battle.dart
      workout_session.dart
    repositories/
      player_repository.dart
      session_repository.dart
    services/
      damage_calculator.dart
      xp_calculator.dart
      level_service.dart
      monster_unlock_service.dart

  features/
    onboarding/
      onboarding_screen.dart
      onboarding_controller.dart

    home/
      home_screen.dart
      home_controller.dart

    monsters/
      monster_selection_screen.dart
      monster_catalog.dart

    battle/
      battle_screen.dart
      battle_controller.dart
      battle_state.dart

    history/
      history_screen.dart
      history_controller.dart

  game/
    push_quest_game.dart
    components/
      monster_component.dart
      damage_text_component.dart
      hp_bar_component.dart

  workout/
    pushup_input.dart
    manual_pushup_input.dart
    pose_pushup_input_stub.dart
```

---

## 12.2. Separação obrigatória

O agente deve manter estas responsabilidades separadas:

```text
UI Flutter
Game/Flame
Estado
Regras de RPG
Persistência local
Input de flexão
```

A UI não deve calcular XP diretamente.

A tela de batalha não deve conter regra de level up diretamente.

O botão de flexão não deve saber como o dano é calculado.

---

## 13. Abstração para input de flexão

Criar uma interface para a origem das flexões:

```dart
abstract class PushUpInput {
  Stream<PushUpEvent> get events;
  Future<void> start();
  Future<void> stop();
}
```

Evento:

```dart
class PushUpEvent {
  final DateTime timestamp;
  final PushUpInputSource source;
}

enum PushUpInputSource {
  manual,
  camera,
}
```

Implementação do MVP:

```dart
class ManualPushUpInput implements PushUpInput {
  // usado pelo botão "Registrar flexão"
}
```

Stub futuro:

```dart
class PosePushUpInputStub implements PushUpInput {
  // placeholder para futura integração com câmera/pose detection
}
```

---

## 14. Regras de cálculo

## 14.1. Dano

```dart
damage = max(player.strength, 1)
```

## 14.2. XP para próximo nível

```dart
xpToNextLevel = 100 + ((level - 1) * 50)
```

## 14.3. Level up

O sistema deve permitir múltiplos level ups se o XP ganho for alto.

Exemplo:

```text
XP atual: 90
XP ganho: 300
XP necessário: 100
Deve subir mais de um nível se sobrar XP suficiente.
```

---

## 15. Dados seedados

O MVP pode iniciar com monstros fixos em código.

Arquivo sugerido:

```text
lib/features/monsters/monster_catalog.dart
```

Conteúdo:

```dart
final initialMonsters = [
  Monster(
    id: 'slime_weak',
    name: 'Slime Fraco',
    level: 1,
    maxHp: 10,
    xpReward: 25,
    spritePath: 'assets/monsters/slime.png',
    description: 'Um slime fraco para começar sua jornada.',
  ),
  Monster(
    id: 'small_goblin',
    name: 'Goblin Pequeno',
    level: 2,
    maxHp: 20,
    xpReward: 45,
    spritePath: 'assets/monsters/goblin.png',
    description: 'Pequeno, irritante e um pouco mais resistente.',
  ),
  Monster(
    id: 'shadow_wolf',
    name: 'Lobo Sombrio',
    level: 3,
    maxHp: 35,
    xpReward: 70,
    spritePath: 'assets/monsters/shadow_wolf.png',
    description: 'Um lobo das sombras que testa sua consistência.',
  ),
  Monster(
    id: 'rookie_orc',
    name: 'Orc Iniciante',
    level: 5,
    maxHp: 60,
    xpReward: 120,
    spritePath: 'assets/monsters/orc.png',
    description: 'Um inimigo pesado que exige mais volume.',
  ),
  Monster(
    id: 'stone_golem',
    name: 'Golem de Pedra',
    level: 8,
    maxHp: 120,
    xpReward: 250,
    spritePath: 'assets/monsters/golem.png',
    description: 'Mini boss resistente para testar sua força.',
  ),
];
```

---

## 16. Design visual do MVP

### Direção visual
RPG mobile simples, escuro, com sensação de batalha.

### Estilo
- Tema dark
- Cards com bordas arredondadas
- Botões grandes
- Barra de HP vermelha
- Barra de XP azul ou roxa
- Feedback de dano com texto flutuante
- Tela de batalha com monstro centralizado

### Importante
Não gastar tempo excessivo com arte final no MVP.

Usar placeholders/sprites simples inicialmente.

---

## 17. Assets

### MVP
Pode usar placeholders locais.

Estrutura:

```text
assets/
  monsters/
    slime.png
    goblin.png
    shadow_wolf.png
    orc.png
    golem.png
  ui/
    background_battle.png
```

### Regra
Se os assets não existirem, criar fallback visual com formas simples no Flame:

```text
círculo/retângulo representando monstro
texto com nome do monstro
barra de HP
```

---

## 18. Testes obrigatórios

Criar testes unitários para:

### DamageCalculator
- força 1 causa 1 de dano
- força 5 causa 5 de dano
- força menor que 1 ainda causa pelo menos 1

### XpCalculator
- XP necessário do level 1 é 100
- XP necessário do level 2 é 150
- XP necessário do level 3 é 200

### LevelService
- jogador sobe de nível quando XP suficiente
- jogador não sobe se XP insuficiente
- múltiplos level ups funcionam

### BattleController
- registrar flexão reduz HP
- registrar flexão incrementa contador
- monstro morre ao HP chegar a zero
- vitória concede XP
- desistência não concede XP

---

## 19. Critérios de aceite

O MVP será considerado pronto quando:

1. O app abrir no Android.
2. O usuário conseguir criar um personagem local.
3. O usuário conseguir ver seu status.
4. O usuário conseguir escolher um monstro desbloqueado.
5. O usuário conseguir iniciar uma batalha.
6. O usuário conseguir registrar flexões manualmente.
7. Cada flexão causar dano no monstro.
8. O HP do monstro atualizar visualmente.
9. O monstro morrer quando HP chegar a zero.
10. O usuário ganhar XP.
11. O usuário subir de nível quando tiver XP suficiente.
12. A força do usuário aumentar ao subir de nível.
13. Monstros mais fortes desbloquearem conforme o nível.
14. O histórico salvar batalhas vencidas.
15. O app manter os dados após fechar e abrir novamente.
16. A lógica principal ter testes unitários.
17. O código estar organizado por features/domínio.
18. Existir uma abstração clara para substituir input manual por câmera futuramente.

---

## 20. Roadmap pós-MVP

### Versão 0.2 — Câmera
- Preview da câmera
- Detecção de pose
- Contador automático de flexões
- Validação de flexão completa
- Anti-cheat básico

### Versão 0.3 — RPG melhorado
- Equipamentos
- Skills
- Elementos
- Classes
- Boss diário
- Missões diárias

### Versão 0.4 — Social/MMO assíncrono
- Ranking
- Perfil público
- Boss global
- Guildas
- Eventos semanais

### Versão 0.5 — Backend
- Login
- Sync entre dispositivos
- Leaderboard global
- Temporadas
- Analytics

---

## 21. Instruções para o agente de código

O agente deve implementar o MVP em etapas pequenas e testáveis.

### Ordem recomendada

1. Criar projeto Flutter.
2. Configurar estrutura de pastas.
3. Configurar tema e rotas.
4. Criar entidades de domínio.
5. Criar serviços puros de cálculo.
6. Criar testes unitários dos serviços.
7. Criar persistência local.
8. Criar onboarding.
9. Criar home.
10. Criar catálogo de monstros.
11. Criar seleção de monstro.
12. Criar BattleController.
13. Criar tela de batalha.
14. Integrar Flame na batalha.
15. Criar tela de vitória.
16. Criar histórico.
17. Polir UI.
18. Rodar testes.
19. Rodar no Android.
20. Corrigir bugs.

### Restrições para o agente

- Não implementar backend.
- Não implementar login.
- Não implementar câmera real no MVP.
- Não misturar regra de negócio dentro da UI.
- Não deixar código morto.
- Não criar abstrações excessivas.
- Não usar assets externos pagos.
- Não bloquear o MVP por arte final.

### Prioridade máxima

Entregar o core loop jogável:

```text
flexão manual → dano → vitória → XP → level up → novo monstro
```

---

## 22. Prompt sugerido para iniciar o agente

```text
Você é um agente de código responsável por implementar um MVP Flutter/Dart de um app de flexões gamificado estilo RPG chamado PushQuest.

Leia o PRD completo antes de codar. Implemente em etapas pequenas, mantendo arquitetura limpa, separação entre domínio, UI, persistência e game layer.

Stack obrigatória:
- Flutter
- Dart
- Flame para batalha/animações
- Riverpod para estado
- SQLite local, preferencialmente Drift
- Android primeiro

O MVP NÃO deve implementar backend, login, multiplayer, câmera real ou pose detection. Porém, deve criar uma abstração para input de flexões que permita trocar o contador manual por câmera futuramente.

Prioridade:
1. Core loop jogável
2. Persistência local
3. Testes unitários das regras
4. UI simples e funcional
5. Arquitetura preparada para evolução

Implemente primeiro:
- entidades Player, Monster, BattleState e WorkoutSession
- DamageCalculator
- XpCalculator
- LevelService
- catálogo inicial de monstros
- BattleController
- testes unitários dessas regras

Depois avance para telas:
- onboarding
- home
- seleção de monstro
- batalha
- vitória
- histórico

A cada etapa:
- rode testes
- remova código morto
- mantenha nomes claros
- evite complexidade desnecessária
- documente decisões importantes em comentários curtos apenas quando necessário
```

---

## 23. Observações finais

Este MVP deve provar a diversão do sistema antes de investir em câmera, pose detection e multiplayer.

A câmera será importante no futuro, mas o risco principal agora é validar se a progressão RPG realmente motiva o usuário a fazer flexões.

O app deve ser construído como se a câmera fosse apenas mais uma fonte de eventos de flexão, não como o centro da arquitetura.
