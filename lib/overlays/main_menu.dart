import 'package:flutter/material.dart';

import 'package:game/game.dart';

class MainMenuOverlay extends StatelessWidget {
  final VegzGame game;
  const MainMenuOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: const Color(0xDD1a1a2e),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFc9a227), width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '⚔️ TINY SWORDS ⚔️',
              style: TextStyle(
                color: Color(0xFFc9a227),
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Roguelite Adventure',
              style: TextStyle(
                color: Color(0xFF8a8a8a),
                fontSize: 14,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 32),
            _MenuButton(
              label: '🏰 Начать игру',
              color: const Color(0xFF2196f3),
              onTap: () {
                game.overlays.remove('MainMenu');
                game.overlays.add('Hud');
              },
            ),
            const SizedBox(height: 12),
            _MenuButton(
              label: '❌ Выйти',
              color: const Color(0xFFe53935),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MenuButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 4,
        ),
        onPressed: onTap,
        child: Text(
          label,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
