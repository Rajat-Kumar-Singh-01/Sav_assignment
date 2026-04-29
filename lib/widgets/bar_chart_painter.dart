import 'package:flutter/material.dart';

class BarChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final List<double> heights = [
      0.40,
      0.55,
      0.45,
      0.75,
      0.65,
      0.50,
      0.85,
      0.60,
      0.70,
      0.50,
      0.80,
      0.60,
      0.70,
      0.50,
      0.60,
      0.80,
      0.70,
      0.50,
      0.55,
      0.90,
      0.70,
      0.80,
      0.60,
      0.50,
    ];

    final barW = size.width / (heights.length * 1.7);
    final gap = barW * 0.7;

    for (int i = 0; i < heights.length; i++) {
      final x = i * (barW + gap);
      final bh = heights[i] * size.height;
      final y = size.height - bh;
      final isHighlight = (i == heights.length - 5);

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, barW, bh),
          const Radius.circular(2),
        ),
        Paint()
          ..color =
          isHighlight ? const Color(0xFF1B5E3B) : const Color(0xFFCFD8DC),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}