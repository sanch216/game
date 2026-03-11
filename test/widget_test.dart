// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:game/game.dart';
import 'package:flame/game.dart';

void main() {
  testWidgets('Game widget loads', (WidgetTester tester) async {
    final game = VegzGame();
    await tester.pumpWidget(GameWidget(game: game));

    expect(find.byType(GameWidget<VegzGame>), findsOneWidget);
  });
}
