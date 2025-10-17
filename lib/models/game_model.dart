class Player {
  final String name;
  int score;
  int currentRoll;

  Player({
    required this.name,
    this.score = 0,
    this.currentRoll = 1,
  });
}

class DiceGame {
  List<Player> players;
  int currentPlayerIndex;
  int targetScore;
  bool isGameOver;
  Player? winner;

  DiceGame({
    required this.players,
    this.currentPlayerIndex = 0,
    this.targetScore = 50,
    this.isGameOver = false,
    this.winner,
  });

  Player get currentPlayer => players[currentPlayerIndex];

  void rollDice(int diceValue) {
    currentPlayer.currentRoll = diceValue;
    currentPlayer.score += diceValue;

    if (currentPlayer.score >= targetScore) {
      isGameOver = true;
      winner = currentPlayer;
    }
  }

  void nextPlayer() {
    if (!isGameOver) {
      currentPlayerIndex = (currentPlayerIndex + 1) % players.length;
    }
  }

  void reset() {
    for (var player in players) {
      player.score = 0;
      player.currentRoll = 1;
    }
    currentPlayerIndex = 0;
    isGameOver = false;
    winner = null;
  }
}
