import 'package:flutter/material.dart';

import '../models/game_state.dart';
import 'game_cell.dart';

class GameBoard extends StatelessWidget {
  final GameState state;
  final void Function(int index) onCellTapped;

  const GameBoard({
    super.key,
    required this.state,
    required this.onCellTapped,
  });

  @override
  Widget build(BuildContext context) {
    final winningIndices = state.winningIndices;

    return AspectRatio(
      aspectRatio: 1,
      child: Stack(
        children: [
          CustomPaint(
            painter: _GridPainter(),
            child: const SizedBox.expand(),
          ),
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
            itemCount: 9,
            itemBuilder: (context, index) {
              return GameCell(
                player: state.board[index],
                isWinningCell: winningIndices.contains(index),
                onTap: () => onCellTapped(index),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final colW = size.width / 3;
    final rowH = size.height / 3;

    // Two vertical lines
    canvas.drawLine(Offset(colW, 0), Offset(colW, size.height), paint);
    canvas.drawLine(Offset(colW * 2, 0), Offset(colW * 2, size.height), paint);

    // Two horizontal lines
    canvas.drawLine(Offset(0, rowH), Offset(size.width, rowH), paint);
    canvas.drawLine(Offset(0, rowH * 2), Offset(size.width, rowH * 2), paint);
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}
