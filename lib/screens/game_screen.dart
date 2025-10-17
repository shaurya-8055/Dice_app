import 'dart:math';
import 'package:flutter/material.dart';
import 'package:first_app/models/game_model.dart';
import 'package:first_app/screens/game_over_screen.dart';

class GameScreen extends StatefulWidget {
  final DiceGame game;

  const GameScreen({super.key, required this.game});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {
  final Random _random = Random();
  int _currentDiceValue = 1;
  bool _isRolling = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _rollDice() {
    if (_isRolling || widget.game.isGameOver) return;

    setState(() {
      _isRolling = true;
    });

    _animationController.forward(from: 0);

    // Simulate rolling animation
    Future.delayed(const Duration(milliseconds: 500), () {
      final diceValue = _random.nextInt(6) + 1;
      setState(() {
        _currentDiceValue = diceValue;
        widget.game.rollDice(diceValue);
        _isRolling = false;
      });

      // Check if game is over
      if (widget.game.isGameOver) {
        Future.delayed(const Duration(milliseconds: 1000), () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => GameOverScreen(game: widget.game),
            ),
          );
        });
      } else {
        // Auto-switch to next player after 1.5 seconds
        Future.delayed(const Duration(milliseconds: 1500), () {
          if (mounted && !widget.game.isGameOver) {
            setState(() {
              widget.game.nextPlayer();
              _currentDiceValue = 1;
            });
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 223, 115, 233),
              Color.fromARGB(255, 94, 34, 151),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
              ),
              child: Column(
                children: [
                  // Header with target score
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.emoji_events,
                              color: Colors.amber, size: 22),
                          const SizedBox(width: 8),
                          Text(
                            'Target Score: ${widget.game.targetScore}',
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

                  // Player scores
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: widget.game.players.length,
                      itemBuilder: (context, index) {
                        final player = widget.game.players[index];
                        final isCurrentPlayer =
                            index == widget.game.currentPlayerIndex;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isCurrentPlayer
                                ? Colors.white.withOpacity(0.9)
                                : Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: isCurrentPlayer
                                  ? Colors.amber
                                  : Colors.transparent,
                              width: 3,
                            ),
                            boxShadow: isCurrentPlayer
                                ? [
                                    BoxShadow(
                                      color: Colors.amber.withOpacity(0.5),
                                      blurRadius: 10,
                                      spreadRadius: 2,
                                    ),
                                  ]
                                : [],
                          ),
                          child: Row(
                            children: [
                              if (isCurrentPlayer)
                                const Icon(
                                  Icons.play_arrow,
                                  color: Colors.purple,
                                  size: 24,
                                ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      player.name,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: isCurrentPlayer
                                            ? Colors.purple
                                            : Colors.white,
                                      ),
                                    ),
                                    if (isCurrentPlayer)
                                      const Text(
                                        'Your Turn!',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.purple,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Text(
                                '${player.score}',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: isCurrentPlayer
                                      ? Colors.purple
                                      : Colors.white,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Dice display
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${widget.game.currentPlayer.name}\'s Turn',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      RotationTransition(
                        turns: _animationController,
                        child: Image.asset(
                          'assets/dice-$_currentDiceValue.png',
                          width: 180,
                          height: 180,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _isRolling ? null : _rollDice,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.purple,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 18,
                          ),
                          textStyle: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                          disabledBackgroundColor: Colors.grey,
                        ),
                        child: Text(_isRolling ? 'Rolling...' : 'Roll Dice 🎲'),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
