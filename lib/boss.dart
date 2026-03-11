import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:game/dust_effect.dart';
import 'package:game/game.dart';
import 'package:game/goblin.dart';

class Boss extends SpriteAnimationComponent with HasGameReference<VegzGame> {
  static const double _frameSize = 192;
  static const double _attackRange = 70;
  static const double _attackCooldown = 1.5;

  int hp = 30;
  final int maxHp = 30;
  double _speed = 40;
  double _attackTimer = 0;
  bool _isDead = false;
  bool _phase2Triggered = false;
  bool _phase3Triggered = false;

  late SpriteAnimation _idle;
  late SpriteAnimation _run;
  late SpriteAnimation _attack1;
  late SpriteAnimation _attack2;

  static const String _basePath =
      'assets/Tiny Swords (Free Pack)/Tiny Swords (Free Pack)/'
      'Units/Red Units/Warrior/';

  Boss({required Vector2 position})
    : super(position: position, size: Vector2(140, 140), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    super.onLoad();

    _idle = await game.loadSpriteAnimation(
      '${_basePath}Warrior_Idle.png',
      SpriteAnimationData.sequenced(
        amount: 8,
        stepTime: 0.12,
        textureSize: Vector2.all(_frameSize),
      ),
    );

    _run = await game.loadSpriteAnimation(
      '${_basePath}Warrior_Run.png',
      SpriteAnimationData.sequenced(
        amount: 6,
        stepTime: 0.1,
        textureSize: Vector2.all(_frameSize),
      ),
    );

    _attack1 = await game.loadSpriteAnimation(
      '${_basePath}Warrior_Attack1.png',
      SpriteAnimationData.sequenced(
        amount: 4,
        stepTime: 0.15,
        textureSize: Vector2.all(_frameSize),
        loop: false,
      ),
    );

    _attack2 = await game.loadSpriteAnimation(
      '${_basePath}Warrior_Attack2.png',
      SpriteAnimationData.sequenced(
        amount: 4,
        stepTime: 0.15,
        textureSize: Vector2.all(_frameSize),
        loop: false,
      ),
    );

    animation = _idle;
  }

  void takeDamage(int dmg) {
    if (_isDead) return;
    hp -= dmg;

    if (!_phase2Triggered && hp <= maxHp * 0.5) {
      _phase2Triggered = true;
      _spawnMinions(3);
    }

    if (!_phase3Triggered && hp <= maxHp * 0.25) {
      _phase3Triggered = true;
      _spawnMinions(5);
      _speed = 65;
    }

    if (hp <= 0) _die();
  }

  void _spawnMinions(int count) {
    final rn = Random();
    for (int i = 0; i < count; i++) {
      final offset = Vector2(
        rn.nextDouble() * 200 - 100,
        rn.nextDouble() * 200 - 100,
      );
      final spawnPos = position + offset;
      parent?.add(DustEffect(position: spawnPos.clone()));
      parent?.add(Goblin(position: spawnPos));
    }
  }

  void _die() {
    _isDead = true;
    removeFromParent();
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_isDead || game.isPlayerDead) return;

    final player = game.player;

    if (player.isInAttackRange(position)) {
      takeDamage(1);
      if (_isDead) return;
    }

    final toPlayer = player.position - position;
    final dist = toPlayer.length;

    if (_attackTimer > 0) _attackTimer -= dt;

    if (dist < _attackRange) {
      animation = (_attackTimer > 0.5) ? _attack2 : _attack1;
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

    final barWidth = 80.0;
    final barHeight = 8.0;
    final barX = (size.x - barWidth) / 2;
    final barY = -12.0;

    canvas.drawRect(
      Rect.fromLTWH(barX - 1, barY - 1, barWidth + 2, barHeight + 2),
      Paint()..color = const Color(0xFF000000),
    );

    canvas.drawRect(
      Rect.fromLTWH(barX, barY, barWidth, barHeight),
      Paint()..color = const Color(0xFF333333),
    );

    final fill = (hp / maxHp).clamp(0.0, 1.0);
    final barColor = fill > 0.5
        ? const Color(0xFFFF6F00)
        : const Color(0xFFD50000);
    canvas.drawRect(
      Rect.fromLTWH(barX, barY, barWidth * fill, barHeight),
      Paint()..color = barColor,
    );

    final tp = TextPainter(
      text: TextSpan(
        text: 'BOSS',
        style: GoogleFonts.pressStart2p(
          fontSize: 8,
          color: Colors.white,
          letterSpacing: 1.5,
          shadows: const [
            Shadow(blurRadius: 0, offset: Offset(1, 1), color: Colors.black),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset((size.x - tp.width) / 2, barY - 12));
  }
}
