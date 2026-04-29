import 'package:flutter/material.dart';

class LineChartPainter extends CustomPainter {
  final String period;

  LineChartPainter({required this.period});

  List<double> getData() {
    switch (period) {
      case '1D':
        return [0.5, 0.55, 0.52, 0.6, 0.58, 0.62, 0.6];

      case '1M':
        return [0.4, 0.45, 0.5, 0.48, 0.52, 0.6, 0.55, 0.58, 0.6];

      case '1Y':
        return [0.3, 0.4, 0.35, 0.5, 0.55, 0.6, 0.58, 0.65, 0.7];

      case '3Y':
        return [0.2, 0.3, 0.4, 0.5, 0.6, 0.55, 0.65, 0.7];

      case '5Y':
        return [0.1, 0.2, 0.3, 0.45, 0.55, 0.7, 0.75];

      case 'All':
        return [0.05, 0.1, 0.2, 0.35, 0.5, 0.65, 0.8, 0.9];

      default:
        return [0.5, 0.6, 0.55];
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final data = getData();

    final linePaint = Paint()
      ..color = const Color(0xFF1B5E3B)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF1B5E3B).withOpacity(0.18),
          const Color(0xFF1B5E3B).withOpacity(0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    final fillPath = Path();

    for (int i = 0; i < data.length; i++) {
      final x = (i / (data.length - 1)) * size.width;
      final y = (1 - data[i]) * size.height;

      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, y);
      } else {
        final prevX = ((i - 1) / (data.length - 1)) * size.width;
        final prevY = (1 - data[i - 1]) * size.height;

        final cpX = (prevX + x) / 2;

        path.cubicTo(cpX, prevY, cpX, y, x, y);
        fillPath.cubicTo(cpX, prevY, cpX, y, x, y);
      }
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, linePaint);

    final endX = size.width;
    final endY = (1 - data.last) * size.height;

    final dashPaint = Paint()
      ..color = Colors.grey.withOpacity(0.4)
      ..strokeWidth = 1;

    const dashH = 5.0;
    const dashGap = 4.0;
    double sy = 0;

    while (sy < size.height) {
      canvas.drawLine(
        Offset(endX, sy),
        Offset(endX, sy + dashH),
        dashPaint,
      );
      sy += dashH + dashGap;
    }

    canvas.drawCircle(
      Offset(endX, endY),
      6,
      Paint()..color = const Color(0xFF1B5E3B),
    );

    canvas.drawCircle(
      Offset(endX, endY),
      3.5,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant LineChartPainter oldDelegate) {
    return oldDelegate.period != period;
  }
}