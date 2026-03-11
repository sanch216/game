import 'dart:math';

import 'package:flame/components.dart';

import 'package:game/game.dart';

class MapDecoration extends SpriteComponent with HasGameReference<VegzGame> {
  final String spritePath;

  MapDecoration({
    required Vector2 position,
    required this.spritePath,
    required Vector2 size,
  }) : super(position: position, size: size, anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    sprite = await game.loadSprite(spritePath);
  }

  static List<MapDecoration> spawnRandom({
    required int count,
    required double worldSize,
  }) {
    final rn = Random();
    final half = worldSize / 2;
    final decorations = <MapDecoration>[];

    const basePath = 'assets/Tiny Swords (Free Pack)/Tiny Swords (Free Pack)/';

    final smallTemplates = [
      (
        path: '${basePath}Terrain/Decorations/Bushes/Bushe1.png',
        size: Vector2(55, 55),
      ),
      (
        path: '${basePath}Terrain/Decorations/Bushes/Bushe2.png',
        size: Vector2(50, 50),
      ),
      (
        path: '${basePath}Terrain/Decorations/Bushes/Bushe3.png',
        size: Vector2(60, 60),
      ),
      (
        path: '${basePath}Terrain/Decorations/Bushes/Bushe4.png',
        size: Vector2(55, 55),
      ),
      (
        path: '${basePath}Terrain/Decorations/Rocks/Rock1.png',
        size: Vector2(45, 45),
      ),
      (
        path: '${basePath}Terrain/Decorations/Rocks/Rock2.png',
        size: Vector2(50, 50),
      ),
      (
        path: '${basePath}Terrain/Decorations/Rocks/Rock3.png',
        size: Vector2(40, 40),
      ),
      (
        path: '${basePath}Terrain/Decorations/Rocks/Rock4.png',
        size: Vector2(45, 45),
      ),
    ];

    final buildingTemplates = [
      (
        path: '${basePath}Buildings/Blue Buildings/House1.png',
        size: Vector2(100, 150),
      ),
      (
        path: '${basePath}Buildings/Blue Buildings/House2.png',
        size: Vector2(100, 150),
      ),
      (
        path: '${basePath}Buildings/Blue Buildings/Tower.png',
        size: Vector2(100, 200),
      ),
      (
        path: '${basePath}Buildings/Red Buildings/House1.png',
        size: Vector2(100, 150),
      ),
      (
        path: '${basePath}Buildings/Red Buildings/House2.png',
        size: Vector2(100, 150),
      ),
      (
        path: '${basePath}Buildings/Red Buildings/Barracks.png',
        size: Vector2(100, 150),
      ),
      (
        path: '${basePath}Buildings/Black Buildings/House1.png',
        size: Vector2(100, 150),
      ),
      (
        path: '${basePath}Buildings/Black Buildings/House2.png',
        size: Vector2(100, 150),
      ),
      (
        path: '${basePath}Buildings/Black Buildings/Tower.png',
        size: Vector2(100, 200),
      ),
    ];

    final smallCount = (count * 0.7).round();
    for (int i = 0; i < smallCount; i++) {
      final t = smallTemplates[rn.nextInt(smallTemplates.length)];
      decorations.add(
        MapDecoration(
          position: Vector2(
            rn.nextDouble() * worldSize - half,
            rn.nextDouble() * worldSize - half,
          ),
          spritePath: t.path,
          size: t.size,
        ),
      );
    }

    final buildingCount = count - smallCount;
    for (int i = 0; i < buildingCount; i++) {
      final t = buildingTemplates[rn.nextInt(buildingTemplates.length)];
      double x, y;
      do {
        x = rn.nextDouble() * worldSize - half;
        y = rn.nextDouble() * worldSize - half;
      } while (x.abs() < 300 && y.abs() < 300);

      decorations.add(
        MapDecoration(
          position: Vector2(x, y),
          spritePath: t.path,
          size: t.size,
        ),
      );
    }

    return decorations;
  }
}
