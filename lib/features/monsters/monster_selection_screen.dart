import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../domain/entities/monster.dart';
import '../../domain/services/monster_unlock_service.dart';
import '../battle/battle_screen.dart';
import 'monster_catalog.dart';

class MonsterSelectionScreen extends ConsumerWidget {
  const MonsterSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameControllerProvider);
    final player = state.player;

    return Scaffold(
      appBar: AppBar(title: const Text('Escolha um monstro')),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: initialMonsters.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final monster = initialMonsters[index];
            final unlocked =
                player != null &&
                MonsterUnlockService.isUnlocked(player, monster);
            return _MonsterCard(
              monster: monster,
              unlocked: unlocked,
              onStart: unlocked
                  ? () {
                      final controller = ref.read(
                        gameControllerProvider.notifier,
                      );
                      controller.startBattle(monster);
                      final currentBattle = ref
                          .read(gameControllerProvider)
                          .currentBattle;
                      if (currentBattle != null && context.mounted) {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const BattleScreen(),
                          ),
                        );
                      }
                    }
                  : null,
            );
          },
        ),
      ),
    );
  }
}

class _MonsterCard extends StatelessWidget {
  const _MonsterCard({
    required this.monster,
    required this.unlocked,
    required this.onStart,
  });

  final Monster monster;
  final bool unlocked;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    monster.name,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Chip(label: Text(unlocked ? 'Disponível' : 'Bloqueado')),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Level ${monster.level} • HP ${monster.maxHp} • ${monster.xpReward} XP',
            ),
            const SizedBox(height: 8),
            Text(monster.description),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: onStart,
              child: const Text('Iniciar batalha'),
            ),
          ],
        ),
      ),
    );
  }
}
