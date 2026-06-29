import 'dart:ui' show Color, Paint;

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/text.dart';
import 'package:flutter/material.dart' show Colors, FontWeight, TextStyle;

import '../domain/entities/monster.dart';

class PushQuestGame extends FlameGame {
  PushQuestGame({
    required this.monster,
    required this.currentHp,
    required this.maxHp,
    required this.lastDamage,
  });

  final Monster monster;
  final int currentHp;
  final int maxHp;
  final int lastDamage;

  @override
  Color backgroundColor() => const Color(0xFF111827);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    final titlePaint = TextPaint(
      style: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w800,
      ),
    );
    final smallPaint = TextPaint(
      style: const TextStyle(color: Colors.white70, fontSize: 14),
    );
    final damagePaint = TextPaint(
      style: const TextStyle(
        color: Colors.orangeAccent,
        fontSize: 28,
        fontWeight: FontWeight.w900,
      ),
    );

    add(
      TextComponent(
        text: monster.name,
        position: Vector2(18, 18),
        textRenderer: titlePaint,
      ),
    );
    add(
      TextComponent(
        text: 'HP $currentHp / $maxHp',
        position: Vector2(18, 48),
        textRenderer: smallPaint,
      ),
    );

    add(
      RectangleComponent(
        position: Vector2(18, 76),
        size: Vector2(280, 16),
        paint: Paint()..color = const Color(0xFF374151),
      ),
    );
    add(
      RectangleComponent(
        position: Vector2(18, 76),
        size: Vector2(280 * _hpRatio(), 16),
        paint: Paint()..color = const Color(0xFFEF4444),
      ),
    );

    add(
      CircleComponent(
        radius: 52,
        position: Vector2(160, 160),
        anchor: Anchor.center,
        paint: Paint()..color = const Color(0xFF7C3AED),
      ),
    );
    add(
      TextComponent(
        text: monster.name.split(' ').first,
        position: Vector2(160, 154),
        anchor: Anchor.center,
        textRenderer: smallPaint,
      ),
    );

    if (lastDamage > 0 && currentHp < maxHp) {
      add(
        TextComponent(
          text: '-$lastDamage',
          position: Vector2(224, 118),
          textRenderer: damagePaint,
        ),
      );
    }
  }

  double _hpRatio() {
    if (maxHp <= 0) {
      return 0;
    }
    final ratio = currentHp / maxHp;
    return ratio.clamp(0, 1).toDouble();
  }
}
