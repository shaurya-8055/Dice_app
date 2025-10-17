# 🎲 Multiplayer Dice Game

A fun and interactive multiplayer dice rolling game built with Flutter!

## 🎮 Game Features

### Player Setup

- **2-6 Players**: Support for up to 6 players
- **Custom Names**: Each player can set their own name
- **Adjustable Target Score**: Set the winning score from 20 to 200 points (default: 50)

### Gameplay

- **Turn-Based System**: Players take turns rolling the dice
- **Automatic Turn Switching**: After each roll, the game automatically switches to the next player after 1.5 seconds
- **Live Score Tracking**: See all players' scores in real-time
- **Visual Indicators**: Current player is highlighted with a glowing border
- **Animated Dice Roll**: Smooth rotation animation when rolling the dice

### Scoring System

- Each player rolls a 6-sided dice on their turn
- The dice value (1-6) is added to the player's total score
- First player to reach or exceed the target score wins!

### Game Over

- **Winner Announcement**: Big celebration screen with trophy icon
- **Final Scores**: See all players' final scores ranked
- **Play Again**: Rematch with same players and settings
- **New Game**: Start fresh with new players

## 🎯 How to Play

1. **Setup Phase**

   - Enter player names (minimum 2 players)
   - Set the target score
   - Click "Start Game"

2. **Playing**

   - Current player is highlighted with a gold border
   - Click "Roll Dice" to roll
   - Score is automatically added
   - Game switches to next player

3. **Winning**
   - First to reach target score wins
   - View final scores
   - Choose to play again or start new game

## 🎨 Features

- Beautiful gradient purple background
- Smooth animations
- Responsive UI
- Visual feedback for current player
- Trophy and celebration on win

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   └── game_model.dart               # Game logic and player data
└── screens/
    ├── player_setup_screen.dart      # Player setup UI
    ├── game_screen.dart              # Main game UI
    └── game_over_screen.dart         # Winner screen
```

## 🚀 Running the Game

Make sure you have the dice images in your `assets/` folder:

- dice-1.png
- dice-2.png
- dice-3.png
- dice-4.png
- dice-5.png
- dice-6.png

Then run:

```bash
flutter run
```

Enjoy playing! 🎲🎉
