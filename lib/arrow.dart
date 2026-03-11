import 'dart:math' as math;

import 'package:flame/components.dart';

import 'package:game/game.dart';
import 'package:game/goblin.dart';

class Arrow extends SpriteComponent with HasGameReference<VegzGame> {
  final Vector2 direction;
  static const double _speed = 500.0;
  static const double _maxDistance = 700.0;
  double _traveled = 0;

  Arrow({required Vector2 position, required this.direction})
    : super(position: position, size: Vector2(48, 48), anchor: Anchor.center) {
    angle = math.atan2(direction.y, direction.x);
  }

  @override
  Future<void> onLoad() async {
    super.onLoad();
    sprite = await game.loadSprite(
      'assets/Tiny Swords (Free Pack)/Tiny Swords (Free Pack)/'
      'Units/Blue Units/Archer/Arrow.png',
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.add(direction * _speed * dt);
    _traveled += _speed * dt;

    if (_traveled >= _maxDistance) {
      removeFromParent();
      return;
    }

    final goblins = parent?.children.query<Goblin>() ?? [];
    for (final goblin in goblins) {
      if (position.distanceTo(goblin.position) < 40) {
        goblin.takeDamage(2);
        removeFromParent();
        return;
      }
    }
  }
}
