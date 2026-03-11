import 'package:flame/components.dart';

import 'package:game/game.dart';

class MeatDrop extends SpriteComponent with HasGameReference<VegzGame> {
  static const double _pickupRange = 40;
  double _lifetime = 30;

  MeatDrop({required Vector2 position})
    : super(position: position, size: Vector2(32, 32), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    sprite = await game.loadSprite(
      'assets/Tiny Swords/Tiny Swords (Update 010)/'
      'Resources/Resources/M_Idle.png',
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    _lifetime -= dt;
    if (_lifetime <= 0) {
      removeFromParent();
      return;
    }

    if (_lifetime < 5) {
      opacity = (_lifetime * 4 % 2 < 1) ? 0.3 : 1.0;
    }

    final dist = position.distanceTo(game.player.position);
    if (dist < _pickupRange) {
      game.collectMeat();
      removeFromParent();
    }
  }
}
