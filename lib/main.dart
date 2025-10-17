import 'package:flutter/material.dart';
import 'package:first_app/screens/player_setup_screen.dart';

void main() {
  runApp(
    const MaterialApp(
      title: 'Multiplayer Dice Game',
      debugShowCheckedModeBanner: false,
      home: PlayerSetupScreen(),
    ),
  );
}
