import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/constants/app_text_style.dart';

/// "SYSTEM / ACCESS AUTHENTICATION" headline with gradient accent line.
class LoginHeadline extends StatelessWidget {
  const LoginHeadline({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('SYSTEM', style: AppTextStyles.headlineLabel),
        const SizedBox(height: 4),
        const Text('HOME SWEET TEA\nAUTHENTICATION', style: AppTextStyles.headlineTitle),
        const SizedBox(height: 12),
        Container(
          height: 2,
          width: 60,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColor.kCyan, AppColor.kPurple],
            ),
          ),
        ),
      ],
    );
  }
}