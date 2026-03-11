import 'package:flutter/material.dart';

import 'package:game/game.dart';

class HudOverlay extends StatelessWidget {
  final VegzGame game;
  const HudOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 16,
          left: 16,
          child: ValueListenableBuilder<int>(
            valueListenable: game.hearts,
            builder: (_, hearts, _) => Row(
              children: List.generate(5, (i) {
                return Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Icon(
                    i < hearts ? Icons.favorite : Icons.favorite_border,
                    color: i < hearts
                        ? const Color(0xFFe53935)
                        : const Color(0xFF666666),
                    size: 32,
                    shadows: const [Shadow(blurRadius: 4, color: Colors.black)],
                  ),
                );
              }),
            ),
          ),
        ),

        Positioned(
          top: 16,
          right: 16,
          child: ValueListenableBuilder<int>(
            valueListenable: game.meatCount,
            builder: (_, count, _) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xCC1a1a2e),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF8a6d3b)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🍖', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 6),
                  Text(
                    '$count',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        Positioned(
          bottom: 30,
          right: 30,
          child: GestureDetector(
            onTap: () => game.player.attack(),
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFef5350), Color(0xFFc62828)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFe53935).withValues(alpha: 0.5),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Center(
                child: Text('⚔️', style: TextStyle(fontSize: 28)),
              ),
            ),
          ),
        ),

        Positioned(
          bottom: 120,
          right: 40,
          child: GestureDetector(
            onTap: () => game.useMeat(),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF66BB6A), Color(0xFF2E7D32)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF4CAF50).withValues(alpha: 0.5),
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text('🍖', style: TextStyle(fontSize: 22)),
                  ),
                ),
                Positioned(
                  top: -4,
                  right: -4,
                  child: ValueListenableBuilder<int>(
                    valueListenable: game.meatCount,
                    builder: (_, count, _) {
                      if (count == 0) return const SizedBox.shrink();
                      return Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF9800),
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Text(
                          '$count',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
