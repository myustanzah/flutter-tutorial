import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';

enum CornerPosition { topRight, bottomLeft }

class CornerDecor extends StatelessWidget {
  final CornerPosition position;

  const CornerDecor({super.key, required this.position});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top:    position == CornerPosition.topRight   ? 0 : null,
      bottom: position == CornerPosition.bottomLeft ? 0 : null,
      right:  position == CornerPosition.topRight   ? 0 : null,
      left:   position == CornerPosition.bottomLeft ? 0 : null,
      child: CustomPaint(
        size: const Size(80, 80),
        painter: _CornerPainter(position),
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final CornerPosition position;
  _CornerPainter(this.position);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColor.kCyan.withOpacity(0.5)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const len = 28.0;
    if (position == CornerPosition.topRight) {
      canvas.drawLine(Offset(size.width, 0), Offset(size.width - len, 0), paint);
      canvas.drawLine(Offset(size.width, 0), Offset(size.width, len), paint);
    } else {
      canvas.drawLine(Offset(0, size.height), Offset(len, size.height), paint);
      canvas.drawLine(Offset(0, size.height), Offset(0, size.height - len), paint);
    }
  }

  @override
  bool shouldRepaint(_CornerPainter old) => false;
}