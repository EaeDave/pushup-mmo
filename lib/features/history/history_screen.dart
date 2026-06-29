import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../monsters/monster_catalog.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessions = ref.watch(gameControllerProvider).sessions;

    return Scaffold(
      appBar: AppBar(title: const Text('Histórico')),
      body: SafeArea(
        child: sessions.isEmpty
            ? const Center(child: Text('Nenhuma batalha vencida ainda.'))
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: sessions.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final session = sessions[index];
                  return Card(
                    child: ListTile(
                      title: Text(monsterNameById(session.monsterId)),
                      subtitle: Text(_formatDate(session.endedAt)),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('${session.pushUps} flexões'),
                          Text('${session.xpGained} XP'),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  String _formatDate(DateTime value) {
    String twoDigits(int number) => number.toString().padLeft(2, '0');
    final day = twoDigits(value.day);
    final month = twoDigits(value.month);
    final hour = twoDigits(value.hour);
    final minute = twoDigits(value.minute);
    return '$day/$month/${value.year} $hour:$minute';
  }
}
