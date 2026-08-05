import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';

/// A horizontal glowing line that sweeps down the screen repeatedly.
class ScanLineEffect extends StatelessWidget {
  final Animation<double> animation;

  const ScanLineEffect({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return AnimatedBuilder(
      animation: animation,
      builder: (_, __) => Positioned(
        top: animation.value * screenHeight,
        left: 0,
        right: 0,
        child: Container(
          height: 2,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              Colors.transparent,
              AppColor.kCyan.withOpacity(0.15),
              AppColor.kCyan.withOpacity(0.4),
              AppColor.kCyan.withOpacity(0.15),
              Colors.transparent,
            ]),
          ),
        ),
      ),
    );
  }
}