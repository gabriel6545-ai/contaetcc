import 'dart:math';
import 'package:flutter/material.dart';
import '../core/theme/pallet.dart';

class PieChartWidget extends StatelessWidget {
  const PieChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 180,
      child: CustomPaint(
        painter: PieChartPainter(),
      ),
    );
  }
}

class PieChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(
      0,
      0,
      size.width,
      size.height,
    );

    final paint = Paint()
      ..style = PaintingStyle.fill;

    final values = [
      40.0,
      25.0,
      20.0,
      15.0,
    ];

    final colors = [
      AppColors.primary,
      Colors.black,
      Colors.grey,
      Colors.grey.shade400,
    ];

    double startAngle = -pi / 2;

    for (int i = 0; i < values.length; i++) {
      final sweepAngle =
          (values[i] / 100) * 2 * pi;

      paint.color = colors[i];

      canvas.drawArc(
        rect,
        startAngle,
        sweepAngle,
        true,
        paint,
      );

      startAngle += sweepAngle;
    }

    // Furo central
    canvas.drawCircle(
      Offset(
        size.width / 2,
        size.height / 2,
      ),
      45,
      Paint()
        ..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(
    CustomPainter oldDelegate,
  ) {
    return false;
  }
}