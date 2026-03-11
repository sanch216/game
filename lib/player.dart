import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

import 'package:game/game.dart';

class VegPlayer extends SpriteAnimationComponent
    with HasGameReference<VegzGame>, CollisionCallbacks {
  final JoystickComponent joystick;
  final VegzGame vegGame;

  static const double _speed = 180;
  static const double _frameSize = 192;

  late SpriteAnimation _idle;
  late SpriteAnimation _run;
  late SpriteAnimation _attack1;

  bool _isAttacking = false;
  double _attackTimer = 0;
  static const double _attackDuration = 0.4;
  static const double _attackCooldown = 0.6;
  double _cooldownTimer = 0;

  Vector2 facingDirection = Vector2(1, 0);

  VegPlayer({required this.joystick, required this.vegGame})
    : super(
        size: Vector2(100, 100),
        anchor: Anchor.center,
        position: Vector2(0, 0),
      );

  static const String _basePath =
      'assets/Tiny Swords (Free Pack)/Tiny Swords (Free Pack)/'
      'Units/Blue Units/Warrior/';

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
        stepTime: 0.1,
        textureSize: Vector2.all(_frameSize),
        loop: false,
      ),
    );

    animation = _idle;

    add(
      CircleHitbox(
        radius: 25,
        position: Vector2(50, 50),
        anchor: Anchor.center,
      ),
    );
  }

  void attack() {
    if (_isAttacking || _cooldownTimer > 0 || vegGame.isPlayerDead) return;

    _isAttacking = true;
    _attackTimer = _attackDuration;
    _cooldownTimer = _attackCooldown;
    animation = _attack1;
    animationTicker?.reset();
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (vegGame.isPlayerDead) return;

    if (_cooldownTimer > 0) _cooldownTimer -= dt;

    if (_isAttacking) {
      _attackTimer -= dt;
      if (_attackTimer <= 0) {
        _isAttacking = false;
      }
      return;
    }

    if (!joystick.delta.isZero()) {
      final move = joystick.relativeDelta * _speed * dt;
      position.add(move);

      facingDirection = joystick.relativeDelta.normalized();

      if (joystick.delta.x < 0) {
        scale.x = -1;
      } else if (joystick.delta.x > 0) {
        scale.x = 1;
      }

      animation = _run;
    } else {
      animation = _idle;
    }
  }

  bool isInAttackRange(Vector2 enemyPos) {
    if (!_isAttacking) return false;
    final dist = position.distanceTo(enemyPos);
    return dist < 90;
  }

  bool get isAttacking => _isAttacking;
}
