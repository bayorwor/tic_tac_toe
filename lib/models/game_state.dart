import '../logic/game_logic.dart';
import 'enums.dart';

class GameState {
  final List<Player?> board;
  final Player currentTurn;
  final GameStatus status;
  final GameMode gameMode;
  final AIDifficulty difficulty;
  final int xWins;
  final int oWins;
  final int draws;

  const GameState({
    required this.board,
    required this.currentTurn,
    required this.status,
    required this.gameMode,
    required this.difficulty,
    required this.xWins,
    required this.oWins,
    required this.draws,
  });

  factory GameState.initial({
    required GameMode gameMode,
    required AIDifficulty difficulty,
  }) {
    return GameState(
      board: List.filled(9, null),
      currentTurn: Player.x,
      status: GameStatus.playing,
      gameMode: gameMode,
      difficulty: difficulty,
      xWins: 0,
      oWins: 0,
      draws: 0,
    );
  }

  GameState copyWith({
    List<Player?>? board,
    Player? currentTurn,
    GameStatus? status,
    GameMode? gameMode,
    AIDifficulty? difficulty,
    int? xWins,
    int? oWins,
    int? draws,
  }) {
    return GameState(
      board: board ?? List.from(this.board),
      currentTurn: currentTurn ?? this.currentTurn,
      status: status ?? this.status,
      gameMode: gameMode ?? this.gameMode,
      difficulty: difficulty ?? this.difficulty,
      xWins: xWins ?? this.xWins,
      oWins: oWins ?? this.oWins,
      draws: draws ?? this.draws,
    );
  }

  List<int> get winningIndices => GameLogic.getWinningLine(board);

  bool get isAITurn =>
      gameMode == GameMode.playerVsAI && currentTurn == Player.o;
}
