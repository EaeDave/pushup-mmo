import '../../domain/entities/monster.dart';

const initialMonsters = <Monster>[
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

Monster? monsterById(String id) {
  for (final monster in initialMonsters) {
    if (monster.id == id) {
      return monster;
    }
  }
  return null;
}

String monsterNameById(String id) {
  return monsterById(id)?.name ?? 'Monstro desconhecido';
}
