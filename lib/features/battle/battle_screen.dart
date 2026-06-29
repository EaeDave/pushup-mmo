import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../game/push_quest_game.dart';

class BattleScreen extends ConsumerWidget {
  const BattleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameControllerProvider);
    final battle = state.currentBattle;

    if (battle == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Batalha')),
        body: Center(
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Voltar'),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(battle.monster.name)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SizedBox(
              height: 260,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: GameWidget(
                  key: ValueKey(
                    '${battle.monster.id}-${battle.displayHp}-${battle.totalDamageDealt}',
                  ),
                  game: PushQuestGame(
                    monster: battle.monster,
                    currentHp: battle.displayHp,
                    maxHp: battle.monster.maxHp,
                    lastDamage: battle.player.strength,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('HP ${battle.displayHp} / ${battle.monster.maxHp}'),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: battle.hpRatio.clamp(0, 1).toDouble(),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Jogador level ${battle.player.level} • Força ${battle.player.strength}',
                    ),
                    Text('Flexões nesta batalha: ${battle.pushUpsInBattle}'),
                    Text('Dano total: ${battle.totalDamageDealt}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (battle.isVictory)
              _VictoryPanel(
                xpGained: battle.xpGained,
                pushUps: battle.pushUpsInBattle,
                levelsGained: battle.levelsGained,
              )
            else ...[
              FilledButton.icon(
                onPressed: () => ref
                    .read(gameControllerProvider.notifier)
                    .recordManualPushUp(),
                icon: const Icon(Icons.fitness_center),
                label: const Text('Registrar flexão'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () async {
                  await ref.read(gameControllerProvider.notifier).quitBattle();
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                },
                icon: const Icon(Icons.flag),
                label: const Text('Desistir'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _VictoryPanel extends ConsumerWidget {
  const _VictoryPanel({
    required this.xpGained,
    required this.pushUps,
    required this.levelsGained,
  });

  final int xpGained;
  final int pushUps;
  final int levelsGained;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Vitória!',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 12),
            Text('XP ganho: $xpGained'),
            Text('Flexões feitas: $pushUps'),
            if (levelsGained > 0) Text('Subiu $levelsGained nível(is)!'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                ref
                    .read(gameControllerProvider.notifier)
                    .continueAfterVictory();
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('Continuar'),
            ),
          ],
        ),
      ),
    );
  }
}
