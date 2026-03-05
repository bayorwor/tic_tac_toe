import '../models/enums.dart';

const List<List<int>> _lines = [
  [0, 1, 2], [3, 4, 5], [6, 7, 8], // rows
  [0, 3, 6], [1, 4, 7], [2, 5, 8], // columns
  [0, 4, 8], [2, 4, 6],            // diagonals
];

class GameLogic {
  GameLogic._();

  static GameStatus checkWinner(List<Player?> board) {
    final line = getWinningLine(board);
    if (line.isNotEmpty) {
      return board[line[0]] == Player.x ? GameStatus.xWins : GameStatus.oWins;
    }
    if (isBoardFull(board)) return GameStatus.draw;
    return GameStatus.playing;
  }

  static List<int> getWinningLine(List<Player?> board) {
    for (final line in _lines) {
      final a = board[line[0]];
      final b = board[line[1]];
      final c = board[line[2]];
      if (a != null && a == b && b == c) return line;
    }
    return [];
  }

  static bool isBoardFull(List<Player?> board) =>
      board.every((cell) => cell != null);

  static List<int> getEmptyCells(List<Player?> board) {
    return [
      for (int i = 0; i < board.length; i++)
        if (board[i] == null) i,
    ];
  }
}
