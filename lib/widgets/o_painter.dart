import 'dart:math' as math;

import 'package:flutter/material.dart';

class OPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1E88E5)
      ..strokeWidth = size.width * 0.09
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.36;
    final rect = Rect.fromCircle(center: center, radius: radius);

    const dashCount = 12;
    const totalAngle = 2 * math.pi;
    const segmentAngle = totalAngle / dashCount;
    const dashSweep = segmentAngle * 0.55;

    for (int i = 0; i < dashCount; i++) {
      final startAngle = i * segmentAngle - math.pi / 2;
      canvas.drawArc(rect, startAngle, dashSweep, false, paint);
    }
  }

  @override
  bool shouldRepaint(OPainter oldDelegate) => false;
}
