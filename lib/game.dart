import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'package:game/archer_companion.dart';
import 'package:game/arena.dart';
import 'package:game/decoration.dart';
import 'package:game/ground.dart';
import 'package:game/player.dart';

class VegzGame extends FlameGame with HasCollisionDetection {
  final ValueNotifier<int> hearts = ValueNotifier(5);
  final ValueNotifier<int> meatCount = ValueNotifier(0);
  final ValueNotifier<int> currentLevel = ValueNotifier(1);

  late VegPlayer player;
  late JoystickComponent joystick;

  bool get isPlayerDead => hearts.value <= 0;

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();
    images.prefix = '';

    world.add(Ground());

    final decorations = MapDecoration.spawnRandom(
      count: 35,
      worldSize: Ground.worldWidth,
    );
    world.addAll(decorations);

    joystick = JoystickComponent(
      knob: CircleComponent(
        radius: 22,
        paint: Paint()..color = const Color(0xCC000000),
      ),
      background: CircleComponent(
        radius: 55,
        paint: Paint()..color = const Color(0x66888888),
      ),
      margin: const EdgeInsets.only(left: 40, bottom: 40),
    );

    player = VegPlayer(joystick: joystick, vegGame: this);
    world.add(player);

    world.add(
      Arena(
        position: Vector2(400, 0),
        size: Vector2(800, 800),
        waves: [
          WaveData(goblinCount: 3, spawnDelay: 0.8),
          WaveData(goblinCount: 5, spawnDelay: 0.6),
          WaveData(goblinCount: 7, spawnDelay: 0.4),
        ],
      ),
    );

    world.add(
      Arena(
        position: Vector2(-500, -500),
        size: Vector2(600, 600),
        waves: [WaveData(goblinCount: 3, spawnDelay: 0.5)],
        spawnBoss: true,
      ),
    );

    world.add(ArcherCompanion(position: Vector2(60, 60)));

    camera.follow(player);
    camera.viewfinder.zoom = 1.2;
    camera.viewport.add(joystick);

    overlays.add('Hud');
  }

  void damagePlayer() {
    if (isPlayerDead) return;
    hearts.value = (hearts.value - 1).clamp(0, 5);
    if (hearts.value <= 0) {
      _onPlayerDeath();
    }
  }

  void healPlayer() {
    if (hearts.value < 5) {
      hearts.value = (hearts.value + 1).clamp(0, 5);
    }
  }

  void collectMeat() {
    if (hearts.value < 5) {
      healPlayer();
    } else {
      meatCount.value++;
    }
  }

  void useMeat() {
    if (meatCount.value > 0 && hearts.value < 5) {
      meatCount.value--;
      healPlayer();
    }
  }

  void _onPlayerDeath() {
    meatCount.value = (meatCount.value / 2).floor();
    overlays.add('GameOver');
    pauseEngine();
  }

  void restartGame() {
    resumeEngine();
    overlays.remove('GameOver');
    hearts.value = 5;
    currentLevel.value = 1;

    world.removeAll(world.children);
    camera.viewport.removeAll(
      camera.viewport.children.where((c) => c is! JoystickComponent).toList(),
    );
    onLoad();
  }

  @override
  Color backgroundColor() => const Color(0xFF3a6b35);
}
