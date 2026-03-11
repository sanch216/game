import 'package:flame/components.dart';

import 'package:game/arrow.dart';
import 'package:game/boss.dart';
import 'package:game/game.dart';
import 'package:game/goblin.dart';

class ArcherCompanion extends SpriteAnimationComponent
    with HasGameReference<VegzGame> {
  static const double _frameSize = 192;
  static const double _speed = 140;
  static const double _followDist = 120;
  static const double _kiteRange = 180;
  static const double _shootCooldown = 4.0;

  double _shootTimer = 0;

  late SpriteAnimation _idle;
  late SpriteAnimation _run;
  late SpriteAnimation _shoot;

  static const String _basePath =
      'assets/Tiny Swords (Free Pack)/Tiny Swords (Free Pack)/'
      'Units/Blue Units/Archer/';

  ArcherCompanion({required Vector2 position})
    : super(position: position, size: Vector2(90, 90), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    super.onLoad();

    _idle = await game.loadSpriteAnimation(
      '${_basePath}Archer_Idle.png',
      SpriteAnimationData.sequenced(
        amount: 6,
        stepTime: 0.12,
        textureSize: Vector2.all(_frameSize),
      ),
    );

    _run = await game.loadSpriteAnimation(
      '${_basePath}Archer_Run.png',
      SpriteAnimationData.sequenced(
        amount: 4,
        stepTime: 0.1,
        textureSize: Vector2.all(_frameSize),
      ),
    );

    _shoot = await game.loadSpriteAnimation(
      '${_basePath}Archer_Shoot.png',
      SpriteAnimationData.sequenced(
        amount: 8,
        stepTime: 0.08,
        textureSize: Vector2.all(_frameSize),
        loop: false,
      ),
    );

    animation = _idle;
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (game.isPlayerDead) {
      animation = _idle;
      return;
    }

    _shootTimer -= dt;

    final target = _findTarget();

    _move(dt, target);

    if (target != null && _shootTimer <= 0) {
      _shootAt(target);
      _shootTimer = _shootCooldown;
      animation = _shoot;
      animationTicker?.reset();
    } else if (_shootTimer < _shootCooldown - 0.4) {
      final toPlayer = game.player.position - position;
      animation = toPlayer.length > _followDist + 20 ? _run : _idle;
    }
  }

  PositionComponent? _findTarget() {
    final goblins = parent?.children.whereType<Goblin>().toList() ?? [];
    final bosses = parent?.children.whereType<Boss>().toList() ?? [];

    if (goblins.isNotEmpty) {
      goblins.sort(
        (a, b) => position
            .distanceTo(a.position)
            .compareTo(position.distanceTo(b.position)),
      );
      return goblins.first;
    }

    if (bosses.isNotEmpty) return bosses.first;
    return null;
  }

  void _move(double dt, PositionComponent? target) {
    final toPlayer = game.player.position - position;
    final distToPlayer = toPlayer.length;
    var moveDir = Vector2.zero();

    if (distToPlayer > _followDist) {
      moveDir = toPlayer.normalized();
    }

    if (target != null) {
      final toEnemy = target.position - position;
      final distToEnemy = toEnemy.length;
      if (distToEnemy < _kiteRange * 0.6) {
        moveDir = -toEnemy.normalized();
      }
    }

    if (!moveDir.isZero()) {
      position.add(moveDir.normalized() * _speed * dt);
      scale.x = moveDir.x < 0 ? -1 : 1;
      if (_shootTimer < _shootCooldown - 0.5) animation = _run;
    }
  }

  void _shootAt(PositionComponent target) {
    final dir = (target.position - position).normalized();
    parent?.add(Arrow(position: position.clone(), direction: dir));

    scale.x = dir.x < 0 ? -1 : 1;
  }
}
