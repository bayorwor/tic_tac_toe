import 'package:flutter/material.dart';

import '../logic/ai_player.dart';
import '../logic/game_logic.dart';
import '../models/enums.dart';
import '../models/game_state.dart';
import '../widgets/device_frame.dart';
import '../widgets/game_board.dart';
import '../widgets/score_display.dart';

class GameScreen extends StatefulWidget {
  final GameMode gameMode;
  final AIDifficulty difficulty;

  const GameScreen({
    super.key,
    required this.gameMode,
    required this.difficulty,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late GameState _state;

  @override
  void initState() {
    super.initState();
    _state = GameState.initial(
      gameMode: widget.gameMode,
      difficulty: widget.difficulty,
    );
  }

  void _onCellTapped(int index) {
    if (_state.status != GameStatus.playing) return;
    if (_state.board[index] != null) return;
    if (_state.isAITurn) return;

    final newBoard = List<Player?>.from(_state.board)..[index] = _state.currentTurn;
    final newStatus = GameLogic.checkWinner(newBoard);
    final nextTurn = _state.currentTurn == Player.x ? Player.o : Player.x;

    setState(() {
      _state = _state.copyWith(
        board: newBoard,
        currentTurn: newStatus == GameStatus.playing ? nextTurn : _state.currentTurn,
        status: newStatus,
        xWins: newStatus == GameStatus.xWins ? _state.xWins + 1 : _state.xWins,
        oWins: newStatus == GameStatus.oWins ? _state.oWins + 1 : _state.oWins,
        draws: newStatus == GameStatus.draw ? _state.draws + 1 : _state.draws,
      );
    });

    if (newStatus == GameStatus.playing &&
        widget.gameMode == GameMode.playerVsAI) {
      Future.delayed(const Duration(milliseconds: 350), _aiMove);
    }
  }

  void _aiMove() {
    if (!mounted || _state.status != GameStatus.playing) return;

    final index = _state.difficulty == AIDifficulty.hard
        ? AIPlayer.getHardMove(_state.board)
        : AIPlayer.getEasyMove(_state.board);

    final newBoard = List<Player?>.from(_state.board)..[index] = Player.o;
    final newStatus = GameLogic.checkWinner(newBoard);

    setState(() {
      _state = _state.copyWith(
        board: newBoard,
        currentTurn: newStatus == GameStatus.playing ? Player.x : Player.o,
        status: newStatus,
        xWins: newStatus == GameStatus.xWins ? _state.xWins + 1 : _state.xWins,
        oWins: newStatus == GameStatus.oWins ? _state.oWins + 1 : _state.oWins,
        draws: newStatus == GameStatus.draw ? _state.draws + 1 : _state.draws,
      );
    });
  }

  void _resetGame() {
    setState(() {
      _state = _state.copyWith(
        board: List.filled(9, null),
        currentTurn: Player.x,
        status: GameStatus.playing,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: DeviceFrame(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ScoreDisplay(state: _state),
              GameBoard(state: _state, onCellTapped: _onCellTapped),
              _StatusBar(state: _state),
              _ActionRow(onReset: _resetGame, onHome: () => Navigator.pop(context)),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  final GameState state;

  const _StatusBar({required this.state});

  @override
  Widget build(BuildContext context) {
    final text = switch (state.status) {
      GameStatus.xWins => 'X Wins!',
      GameStatus.oWins => 'O Wins!',
      GameStatus.draw => 'Draw!',
      GameStatus.playing => state.isAITurn
          ? 'AI is thinking...'
          : "${state.currentTurn == Player.x ? 'X' : 'O'}'s Turn",
    };

    final color = switch (state.status) {
      GameStatus.xWins => const Color(0xFFE53935),
      GameStatus.oWins => const Color(0xFF1E88E5),
      GameStatus.draw => Colors.white70,
      GameStatus.playing => Colors.white,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final VoidCallback onReset;
  final VoidCallback onHome;

  const _ActionRow({required this.onReset, required this.onHome});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ActionButton(
            icon: Icons.refresh_rounded,
            label: 'Reset',
            onTap: onReset,
          ),
          _ActionButton(
            icon: Icons.home_rounded,
            label: 'Home',
            onTap: onHome,
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white70, size: 26),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
