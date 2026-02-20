import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/constants/app_text_style.dart';

/// Top brand section: logo box + app name + version tag.
class LoginBrandHeader extends StatelessWidget {
  final Animation<double> pulseAnimation;

  const LoginBrandHeader({super.key, required this.pulseAnimation});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _LogoBox(pulseAnimation: pulseAnimation),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('BY KEDAI CELINA', style: AppTextStyles.brandName),
            Text('SECURE ACCESS SYSTEM v1.0', style: AppTextStyles.brandSubtitle),
          ],
        ),
      ],
    );
  }
}

class _LogoBox extends StatelessWidget {
  final Animation<double> pulseAnimation;
  const _LogoBox({required this.pulseAnimation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulseAnimation,
      builder: (_, __) => Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          border: Border.all(color: AppColor.kCyan, width: 1.5),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: AppColor.kCyan
                  .withOpacity(0.3 + pulseAnimation.value * 0.2),
              blurRadius: 16,
              spreadRadius: 2,
            ),
          ],
        ),
        child: const Center(
          child: Text(
            'NX',
            style: TextStyle(
              color: AppColor.kCyan,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              fontFamily: 'monospace',
            ),
          ),
        ),
      ),
    );
  }
}