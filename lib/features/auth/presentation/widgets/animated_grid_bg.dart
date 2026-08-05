import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../../../core/constants/app_color.dart';

class AnimatedGridBackground extends StatelessWidget {
  final Animation<double> animation;

  const AnimatedGridBackground({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (_, __) => CustomPaint(
        size: MediaQuery.of(context).size,
        painter: _GridPainter(animation.value),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final double progress;
  _GridPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColor.kCyan.withOpacity(0.035)
      ..strokeWidth = 0.5;

    const spacing = 36.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final dotPaint = Paint()..color = AppColor.kCyan.withOpacity(0.12);
    final rng = math.Random(42);
    for (int i = 0; i < 18; i++) {
      final x = rng.nextDouble() * size.width;
      final baseY = rng.nextDouble() * size.height;
      final offset = math.sin((progress * math.pi * 2) + i * 0.8) * 12;
      canvas.drawCircle(Offset(x, baseY + offset), 1.5, dotPaint);
    }

    final accentPaint = Paint()
      ..color = AppColor.kPurple.withOpacity(0.06)
      ..strokeWidth = 0.5;
    for (double d = -size.height; d < size.width + size.height; d += 80) {
      canvas.drawLine(Offset(d, 0), Offset(d + size.height, size.height), accentPaint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => old.progress != progress;
}