# Tic Tac Toe — Flutter Mobile App

A hands-on teaching project for students learning mobile app development with Flutter. We build a fully functional Tic Tac Toe game from scratch, covering core Flutter concepts in a fun and visual way.

## What Students Learn

- Structuring a Flutter project into screens, widgets, models, and logic layers
- Building custom UI with `CustomPainter` (drawing the X cross and O dashed circle)
- Managing state with `StatefulWidget` and the `setState` / `copyWith` pattern
- Writing game logic in pure Dart (win detection, draw detection)
- Implementing an AI opponent using the Minimax algorithm
- Using `Navigator` to move between screens
- Laying out UIs with `Column`, `Row`, `Stack`, `GridView`, and `AspectRatio`
- Animating UI changes with `AnimatedSwitcher` and `AnimatedContainer`

## Game Features

- **Player vs Player** — two people take turns on the same device
- **Player vs AI** — single player against a computer opponent
  - Easy mode: AI makes random moves
  - Hard mode: AI uses Minimax (unbeatable)
- **Session scoreboard** — tracks X wins, O wins, and draws across rounds
- **Winning highlight** — winning cells are highlighted at the end of each game
- **Custom visual design** — yellow toy-device frame, red X marks, blue dashed O circles

## Project Structure

```
lib/
├── main.dart                  # App entry point
├── models/
│   ├── enums.dart             # Shared enums (Player, GameMode, etc.)
│   └── game_state.dart        # Immutable game data model
├── logic/
│   ├── game_logic.dart        # Win/draw detection
│   └── ai_player.dart         # Easy and Hard AI (Minimax)
├── screens/
│   ├── home_screen.dart       # Mode and difficulty selection
│   └── game_screen.dart       # Main gameplay screen
└── widgets/
    ├── device_frame.dart      # Yellow shell UI frame
    ├── game_board.dart        # 3x3 game grid
    ├── game_cell.dart         # Individual board cell
    ├── x_painter.dart         # Draws the red X
    ├── o_painter.dart         # Draws the blue dashed O
    └── score_display.dart     # Scoreboard widget
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed
- An emulator or physical device connected

### Run the app

```bash
flutter pub get
flutter run
```

## Helpful Flutter Resources

- [Flutter documentation](https://docs.flutter.dev/)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter widget catalog](https://docs.flutter.dev/ui/widgets)
- [Dart language tour](https://dart.dev/language)
