# GitHub Setup Instructions

## Step 1: Initialize Git Repository

Open a terminal in your project directory and run:

```bash
# Initialize git repository
git init

# Add all files to staging
git add .

# Create first commit
git commit -m "Initial commit: Multiplayer Dice Game with scoring system"
```

## Step 2: Create GitHub Repository

1. Go to [GitHub](https://github.com)
2. Click the **+** icon in the top right corner
3. Select **New repository**
4. Fill in the details:
   - **Repository name**: `flutter-multiplayer-dice-game`
   - **Description**: A fun multiplayer dice rolling game with scoring built with Flutter
   - **Visibility**: Choose Public or Private
   - **DO NOT** initialize with README, .gitignore, or license (we already have these)
5. Click **Create repository**

## Step 3: Connect Local Repository to GitHub

After creating the repository, GitHub will show you commands. Run these in your terminal:

```bash
# Add remote repository
git remote add origin https://github.com/YOUR_USERNAME/flutter-multiplayer-dice-game.git

# Rename branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main
```

**Replace `YOUR_USERNAME` with your actual GitHub username!**

## Step 4: Create .gitignore (if not exists)

Create a `.gitignore` file in your project root with Flutter-specific ignores:

```
# Miscellaneous
*.class
*.log
*.pyc
*.swp
.DS_Store
.atom/
.buildlog/
.history
.svn/
migrate_working_dir/

# IntelliJ related
*.iml
*.ipr
*.iws
.idea/

# VS Code related
.vscode/

# Flutter/Dart/Pub related
**/doc/api/
**/ios/Flutter/.last_build_id
.dart_tool/
.flutter-plugins
.flutter-plugins-dependencies
.packages
.pub-cache/
.pub/
/build/

# Android related
**/android/**/gradle-wrapper.jar
**/android/.gradle
**/android/captures/
**/android/gradlew
**/android/gradlew.bat
**/android/local.properties
**/android/**/GeneratedPluginRegistrant.java

# iOS/XCode related
**/ios/**/*.mode1v3
**/ios/**/*.mode2v3
**/ios/**/*.moved-aside
**/ios/**/*.pbxuser
**/ios/**/*.perspectivev3
**/ios/**/*sync/
**/ios/**/.sconsign.dblite
**/ios/**/.tags*
**/ios/**/.vagrant/
**/ios/**/DerivedData/
**/ios/**/Icon?
**/ios/**/Pods/
**/ios/**/.symlinks/
**/ios/**/profile
**/ios/**/xcuserdata
**/ios/.generated/
**/ios/Flutter/App.framework
**/ios/Flutter/Flutter.framework
**/ios/Flutter/Flutter.podspec
**/ios/Flutter/Generated.xcconfig
**/ios/Flutter/ephemeral/
**/ios/Flutter/app.flx
**/ios/Flutter/app.zip
**/ios/Flutter/flutter_assets/
**/ios/Flutter/flutter_export_environment.sh
**/ios/ServiceDefinitions.json
**/ios/Runner/GeneratedPluginRegistrant.*

# Web related
lib/generated_plugin_registrant.dart

# Symbolication related
app.*.symbols

# Obfuscation related
app.*.map.json

# Windows related
windows/flutter/ephemeral/

# macOS related
macos/Flutter/ephemeral/
macos/Flutter/Flutter-Generated.xcconfig
```

## Step 5: Create a README.md

Update your `README.md` with project information:

```markdown
# 🎲 Multiplayer Dice Game

A fun and interactive multiplayer dice rolling game built with Flutter!

## 📱 Screenshots

[Add screenshots of your game here]

## ✨ Features

- 2-6 player support
- Customizable player names
- Adjustable target score (20-200)
- Animated dice rolls
- Real-time score tracking
- Visual turn indicators
- Winner celebration screen
- Play again functionality

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. Clone the repository:
```bash
git clone https://github.com/YOUR_USERNAME/flutter-multiplayer-dice-game.git
cd flutter-multiplayer-dice-game
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 🎮 How to Play

1. Enter player names (2-6 players)
2. Set target score
3. Take turns rolling the dice
4. First to reach target score wins!

## 📦 Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── game_model.dart         # Game logic
└── screens/
    ├── player_setup_screen.dart # Player setup UI
    ├── game_screen.dart         # Main game UI
    └── game_over_screen.dart    # Winner screen
```

## 🛠️ Built With

- [Flutter](https://flutter.dev/) - UI framework
- [Dart](https://dart.dev/) - Programming language

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 👤 Author

Your Name - [Your GitHub](https://github.com/YOUR_USERNAME)

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

## ⭐ Show your support

Give a ⭐️ if you like this project!
```

## Step 6: Push Changes

After creating .gitignore and updating README:

```bash
git add .
git commit -m "Add .gitignore and update README"
git push
```

## Alternative: Using GitHub CLI

If you have [GitHub CLI](https://cli.github.com/) installed:

```bash
# Create repository directly from terminal
gh repo create flutter-multiplayer-dice-game --public --source=. --remote=origin

# Push code
git push -u origin main
```

## Useful Git Commands

```bash
# Check status
git status

# View commit history
git log --oneline

# Create a new branch
git checkout -b feature-name

# Push to GitHub
git push origin main

# Pull latest changes
git pull origin main
```

## 📝 Notes

- Make sure dice images are in the `assets/` folder
- Update `pubspec.yaml` to include assets
- Don't commit large files or sensitive data
- Use meaningful commit messages

## 🎯 Next Steps

After uploading to GitHub:

1. Add screenshots to README
2. Create releases for different versions
3. Set up GitHub Actions for CI/CD (optional)
4. Add issues and project boards for tracking
5. Enable GitHub Pages for documentation

---

**Happy Coding! 🎲🎉**
