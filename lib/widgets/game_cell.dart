import 'package:flutter/material.dart';

import '../models/enums.dart';
import 'o_painter.dart';
import 'x_painter.dart';

class GameCell extends StatelessWidget {
  final Player? player;
  final bool isWinningCell;
  final VoidCallback onTap;

  const GameCell({
    super.key,
    required this.player,
    required this.isWinningCell,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: isWinningCell
            ? Colors.yellow.withAlpha(40)
            : Colors.transparent,
        padding: const EdgeInsets.all(10),
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    if (player == null) return const SizedBox.shrink();
    return CustomPaint(
      painter: player == Player.x ? XPainter() : OPainter(),
    );
  }
}
