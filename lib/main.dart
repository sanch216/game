import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:game/game.dart';
import 'package:game/overlays/game_over.dart';
import 'package:game/overlays/hud.dart';
import 'package:game/overlays/main_menu.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  final game = VegzGame();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        textTheme: GoogleFonts.pressStart2pTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
      home: Scaffold(
        body: GameWidget(
          game: game,
          overlayBuilderMap: {
            'MainMenu': (context, game) =>
                MainMenuOverlay(game: game as VegzGame),
            'Hud': (context, game) => HudOverlay(game: game as VegzGame),
            'GameOver': (context, game) =>
                GameOverOverlay(game: game as VegzGame),
          },
          initialActiveOverlays: const ['MainMenu'],
        ),
      ),
    ),
  );
}
