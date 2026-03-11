import 'dart:ui' as ui;

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

enum VignetteFlash { hit, heal }

class VignetteEffect extends PositionComponent {
  double _opacity = 0.0;
  Color _color = Colors.red;
  bool _active = false;

  VignetteEffect() : super(priority: 100);

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    this.size = size;
    position = Vector2.zero();
  }

  void flash(VignetteFlash type) {
    _color = type == VignetteFlash.hit ? Colors.red : Colors.green;
    _opacity = 0.8;
    _active = true;
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_active) {
      _opacity -= dt * 2.5;
      if (_opacity <= 0) {
        _opacity = 0;
        _active = false;
      }
    }
  }

  @override
  void render(Canvas canvas) {
    if (!_active || _opacity <= 0) return;
    final rect = size.toRect();
    final gradient = ui.Gradient.radial(
      Offset(rect.width / 2, rect.height / 2),
      rect.longestSide * 0.75,
      [Colors.transparent, _color.withValues(alpha: _opacity)],
      [0.45, 1.0],
    );
    canvas.drawRect(rect, Paint()..shader = gradient);
  }
}
