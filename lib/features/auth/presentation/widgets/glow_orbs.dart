import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';

/// Two radial glow orbs (purple top-left, cyan bottom-right) that pulse.
class GlowOrbs extends StatelessWidget {
  final Animation<double> pulseAnimation;

  const GlowOrbs({super.key, required this.pulseAnimation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulseAnimation,
      builder: (_, __) => Stack(
        children: [
          Positioned(
            top: -120,
            left: -80,
            child: _Orb(
              size: 320,
              color: AppColor.kPurple,
              baseOpacity: 0.18,
              pulseValue: pulseAnimation.value,
              pulseIntensity: 0.08,
            ),
          ),
          Positioned(
            bottom: -100,
            right: -60,
            child: _Orb(
              size: 280,
              color: AppColor.kCyan,
              baseOpacity: 0.12,
              pulseValue: pulseAnimation.value,
              pulseIntensity: 0.06,
            ),
          ),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  final double size;
  final Color color;
  final double baseOpacity;
  final double pulseValue;
  final double pulseIntensity;

  const _Orb({
    required this.size,
    required this.color,
    required this.baseOpacity,
    required this.pulseValue,
    required this.pulseIntensity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [
          color.withOpacity(baseOpacity + pulseValue * pulseIntensity),
          Colors.transparent,
        ]),
      ),
    );
  }
}