import 'package:flame/components.dart';

import 'package:game/game.dart';

class DustEffect extends SpriteAnimationComponent
    with HasGameReference<VegzGame> {
  DustEffect({required Vector2 position})
    : super(
        position: position,
        size: Vector2(64, 64),
        anchor: Anchor.center,
        removeOnFinish: true,
      );

  @override
  Future<void> onLoad() async {
    super.onLoad();
    animation = await game.loadSpriteAnimation(
      'assets/Tiny Swords (Free Pack)/Tiny Swords (Free Pack)/'
      'Particle FX/Dust_01.png',
      SpriteAnimationData.sequenced(
        amount: 8,
        stepTime: 0.06,
        textureSize: Vector2.all(64),
        loop: false,
      ),
    );
  }
}
