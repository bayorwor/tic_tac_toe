import 'dart:math';

import '../models/enums.dart';
import 'game_logic.dart';

class AIPlayer {
  AIPlayer._();

  static int getEasyMove(List<Player?> board) {
    final empty = GameLogic.getEmptyCells(board);
    return empty[Random().nextInt(empty.length)];
  }

  static int getHardMove(List<Player?> board) {
    final empty = GameLogic.getEmptyCells(board);
    int bestScore = -100;
    int bestIndex = empty.first;

    for (final index in empty) {
      final newBoard = List<Player?>.from(board);
      newBoard[index] = Player.o;
      final score = _minimax(newBoard, false, 1);
      if (score > bestScore) {
        bestScore = score;
        bestIndex = index;
      }
    }
    return bestIndex;
  }

  static int _minimax(List<Player?> board, bool isMaximizing, int depth) {
    final status = GameLogic.checkWinner(board);

    if (status == GameStatus.oWins) return 10 - depth;
    if (status == GameStatus.xWins) return -10 + depth;
    if (status == GameStatus.draw) return 0;

    final empty = GameLogic.getEmptyCells(board);

    if (isMaximizing) {
      int best = -100;
      for (final index in empty) {
        final newBoard = List<Player?>.from(board);
        newBoard[index] = Player.o;
        final score = _minimax(newBoard, false, depth + 1);
        if (score > best) best = score;
      }
      return best;
    } else {
      int best = 100;
      for (final index in empty) {
        final newBoard = List<Player?>.from(board);
        newBoard[index] = Player.x;
        final score = _minimax(newBoard, true, depth + 1);
        if (score < best) best = score;
      }
      return best;
    }
  }
}
