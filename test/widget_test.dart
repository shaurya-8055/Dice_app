// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:first_app/screens/player_setup_screen.dart';

void main() {
  testWidgets('Player setup screen test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const MaterialApp(
        home: PlayerSetupScreen(),
      ),
    );

    // Verify that the setup screen appears
    expect(find.text('🎲 Dice Game Setup'), findsOneWidget);
    expect(find.text('Start Game'), findsOneWidget);
  });
}
