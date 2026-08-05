import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/constants/app_text_style.dart';

/// Row of biometric alternative login options (Fingerprint + Face ID).
class BiometricOptions extends StatelessWidget {
  final Animation<double> pulseAnimation;

  const BiometricOptions({super.key, required this.pulseAnimation});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _BiometricButton(
          icon: Icons.fingerprint_rounded,
          label: 'BIOMETRIC',
          color: AppColor.kCyan,
          pulseAnimation: pulseAnimation,
          onTap: () {
            // TODO: trigger fingerprint auth
          },
        ),
        const SizedBox(width: 20),
        _BiometricButton(
          icon: Icons.face_retouching_natural_rounded,
          label: 'FACE ID',
          color: AppColor.kPurple,
          pulseAnimation: pulseAnimation,
          onTap: () {
            // TODO: trigger face ID auth
          },
        ),
      ],
    );
  }
}

class _BiometricButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Animation<double> pulseAnimation;
  final VoidCallback? onTap;

  const _BiometricButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.pulseAnimation,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedBuilder(
        animation: pulseAnimation,
        builder: (_, __) => Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            color: AppColor.kBgMid,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.35), width: 1),
            boxShadow: [
              BoxShadow(
                color: color
                    .withOpacity(0.08 + pulseAnimation.value * 0.06),
                blurRadius: 12,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyles.biometricLabel.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}