import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import 'package:game/game.dart';
import 'package:game/meat_drop.dart';

class Goblin extends SpriteAnimationComponent with HasGameReference<VegzGame> {
  static const double _speed = 65;
  static const double _frameSize = 192;
  static const double _attackRange = 45;
  static const double _attackCooldown = 1.0;
  static final Random _rng = Random();

  int hp = 5;
  final int maxHp = 5;
  double _attackTimer = 0;
  bool _isDead = false;

  late SpriteAnimation _idle;
  late SpriteAnimation _run;
  late SpriteAnimation _attack;

  static const String _basePath =
      'assets/Tiny Swords (Free Pack)/Tiny Swords (Free Pack)/'
      'Units/Red Units/Pawn/';

  Goblin({required Vector2 position})
    : super(position: position, size: Vector2(85, 85), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    super.onLoad();

    _idle = await game.loadSpriteAnimation(
      '${_basePath}Pawn_Idle.png',
      SpriteAnimationData.sequenced(
        amount: 8,
        stepTime: 0.12,
        textureSize: Vector2.all(_frameSize),
      ),
    );

    _run = await game.loadSpriteAnimation(
      '${_basePath}Pawn_Run.png',
      SpriteAnimationData.sequenced(
        amount: 6,
        stepTime: 0.1,
        textureSize: Vector2.all(_frameSize),
      ),
    );

    _attack = await game.loadSpriteAnimation(
      '${_basePath}Pawn_Interact Knife.png',
      SpriteAnimationData.sequenced(
        amount: 4,
        stepTime: 0.12,
        textureSize: Vector2.all(_frameSize),
        loop: false,
      ),
    );

    animation = _idle;
  }

  void takeDamage(int dmg) {
    if (_isDead) return;
    hp -= dmg;
    if (hp <= 0) _die();
  }

  void _die() {
    _isDead = true;
    if (_rng.nextDouble() < 0.15) {
      parent?.add(MeatDrop(position: position.clone()));
    }
    removeFromParent();
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_isDead) return;

    final player = game.player;
    if (game.isPlayerDead) {
      animation = _idle;
      return;
    }

    if (player.isInAttackRange(position)) {
      takeDamage(2);
      if (_isDead) return;
    }

    final toPlayer = player.position - position;
    final dist = toPlayer.length;

    if (_attackTimer > 0) _attackTimer -= dt;

    if (dist < _attackRange) {
      animation = _attack;
      if (_attackTimer <= 0) {
        game.damagePlayer();
        _attackTimer = _attackCooldown;
      }
    } else {
      animation = _run;
      if (!toPlayer.isZero()) {
        final dir = toPlayer.normalized();
        position.add(dir * _speed * dt);
        scale.x = dir.x < 0 ? -1 : 1;
      }
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (_isDead) return;

    final barWidth = 30.0;
    final barHeight = 4.0;
    final barX = (size.x - barWidth) / 2;
    final barY = -6.0;

    canvas.drawRect(
      Rect.fromLTWH(barX - 1, barY - 1, barWidth + 2, barHeight + 2),
      Paint()..color = const Color(0xFF000000),
    );

    canvas.drawRect(
      Rect.fromLTWH(barX, barY, barWidth, barHeight),
      Paint()..color = const Color(0xFF333333),
    );

    final fill = (hp / maxHp).clamp(0.0, 1.0);
    canvas.drawRect(
      Rect.fromLTWH(barX, barY, barWidth * fill, barHeight),
      Paint()..color = const Color(0xFFE53935),
    );
  }
}
