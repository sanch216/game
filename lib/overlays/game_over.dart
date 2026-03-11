import 'package:flutter/material.dart';

import 'package:game/game.dart';

class GameOverOverlay extends StatelessWidget {
  final VegzGame game;
  const GameOverOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xAA000000),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: const Color(0xEE1a1a2e),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFe53935), width: 2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFe53935).withValues(alpha: 0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '💀 ТЫ ПОГИБ 💀',
                style: TextStyle(
                  color: Color(0xFFe53935),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),
              ValueListenableBuilder<int>(
                valueListenable: game.meatCount,
                builder: (_, meat, _) => Text(
                  'Потеряно мяса: 🍖 ${(meat * 2).clamp(0, 999)}',
                  style: const TextStyle(
                    color: Color(0xFFFF9800),
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '(-50% мяса из инвентаря)',
                style: TextStyle(
                  color: Color(0xFF888888),
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: 200,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2196f3),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 4,
                  ),
                  onPressed: () => game.restartGame(),
                  child: const Text(
                    '🔄 Заново',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
