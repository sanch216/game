import 'dart:ui' as ui;

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import 'package:game/game.dart';

class Ground extends Component with HasGameReference<VegzGame> {
  static const double _tileSize = 64;
  static const int _tilesX = 40;
  static const int _tilesY = 40;
  static const double worldWidth = _tileSize * _tilesX;
  static const double worldHeight = _tileSize * _tilesY;

  late ui.Image _grassTile;

  @override
  Future<void> onLoad() async {
    super.onLoad();

    final fullImage = await game.images.load(
      'assets/Tiny Swords (Free Pack)/Tiny Swords (Free Pack)/'
      'Terrain/Tileset/Tilemap_color1.png',
    );

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.drawImageRect(
      fullImage,
      const Rect.fromLTWH(64, 0, 64, 64),
      const Rect.fromLTWH(0, 0, 64, 64),
      Paint(),
    );
    final picture = recorder.endRecording();
    _grassTile = await picture.toImage(64, 64);
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint();

    final offsetX = -worldWidth / 2;
    final offsetY = -worldHeight / 2;

    for (int y = 0; y < _tilesY; y++) {
      for (int x = 0; x < _tilesX; x++) {
        canvas.drawImage(
          _grassTile,
          Offset(offsetX + x * _tileSize, offsetY + y * _tileSize),
          paint,
        );
      }
    }
  }
}
