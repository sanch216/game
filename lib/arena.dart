import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import 'package:game/boss.dart';
import 'package:game/dust_effect.dart';
import 'package:game/game.dart';
import 'package:game/goblin.dart';

class WaveData {
  final int goblinCount;
  final double spawnDelay;
  WaveData({required this.goblinCount, this.spawnDelay = 0.5});
}

class Arena extends PositionComponent with HasGameReference<VegzGame> {
  final List<WaveData> waves;
  final bool spawnBoss;

  int _currentWave = -1;
  int _alive = 0;
  int _toSpawn = 0;
  double _spawnTimer = 0;
  double _currentDelay = 0.5;
  bool _triggered = false;
  bool _cleared = false;
  bool _bossSpawned = false;

  Arena({
    required Vector2 position,
    required Vector2 size,
    required this.waves,
    this.spawnBoss = false,
  }) : super(position: position, size: size, anchor: Anchor.center);

  @override
  void update(double dt) {
    super.update(dt);
    if (_cleared) return;

    final player = game.player;

    if (!_triggered) {
      final rel = player.position - position;
      if (rel.x.abs() < size.x / 2 && rel.y.abs() < size.y / 2) {
        _triggered = true;
        _startNextWave();
      }
      return;
    }

    if (_toSpawn > 0) {
      _spawnTimer -= dt;
      if (_spawnTimer <= 0) {
        _spawnGoblin();
        _toSpawn--;
        _spawnTimer = _currentDelay;
      }
    }

    _alive =
        (parent?.children.whereType<Goblin>().length ?? 0) +
        (parent?.children.whereType<Boss>().length ?? 0);

    if (_toSpawn <= 0 && _alive <= 0 && _triggered) {
      if (_currentWave < waves.length - 1) {
        _startNextWave();
      } else if (spawnBoss && !_bossSpawned) {
        _bossSpawned = true;
        parent?.add(DustEffect(position: position.clone()));
        parent?.add(Boss(position: position.clone()));
      } else if (!spawnBoss || _bossSpawned) {
        _cleared = true;
      }
    }
  }

  void _startNextWave() {
    _currentWave++;
    final wave = waves[_currentWave];
    _toSpawn = wave.goblinCount;
    _currentDelay = wave.spawnDelay;
    _spawnTimer = 0.5;
  }

  void _spawnGoblin() {
    final rn = Random();
    final side = rn.nextInt(4);
    late Vector2 spawnPos;
    switch (side) {
      case 0:
        spawnPos = Vector2(
          position.x + rn.nextDouble() * size.x - size.x / 2,
          position.y - size.y / 2,
        );
      case 1:
        spawnPos = Vector2(
          position.x + rn.nextDouble() * size.x - size.x / 2,
          position.y + size.y / 2,
        );
      case 2:
        spawnPos = Vector2(
          position.x - size.x / 2,
          position.y + rn.nextDouble() * size.y - size.y / 2,
        );
      default:
        spawnPos = Vector2(
          position.x + size.x / 2,
          position.y + rn.nextDouble() * size.y - size.y / 2,
        );
    }

    parent?.add(DustEffect(position: spawnPos.clone()));
    parent?.add(Goblin(position: spawnPos));
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (_triggered && !_cleared) {
      final paint = Paint()
        ..color = spawnBoss ? const Color(0x44FF6F00) : const Color(0x44FF0000)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawRect(size.toRect(), paint);
    }
  }
}
