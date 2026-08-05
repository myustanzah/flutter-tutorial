import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/constants/app_text_style.dart';
import '../controllers/login_controller.dart';
import 'cyber_text_field.dart';

/// Card containing email + password fields and forgot password link.
class LoginFormCard extends StatelessWidget {
  final LoginController controller;

  const LoginFormCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColor.kBgMid,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColor.kCyanDim.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.kCyan.withOpacity(0.06),
            blurRadius: 30,
          ),
        ],
      ),
      child: Column(
        children: [
          CyberTextField(
            label: 'USER IDENTIFIER',
            hint: 'Enter your email',
            controller: controller.emailController,
            prefixIcon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 20),
          ListenableBuilder(
            listenable: controller,
            builder: (_, __) => CyberTextField(
              label: 'SECURE KEY',
              hint: 'Enter your password',
              controller: controller.passwordController,
              prefixIcon: Icons.lock_outline_rounded,
              isPassword: true,
              obscureText: controller.obscurePassword,
              onToggleVisibility: controller.togglePasswordVisibility,
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                // TODO: navigate to forgot password screen
              },
              child: Text('FORGOT ACCESS CODE?', style: AppTextStyles.forgotPassword),
            ),
          ),
        ],
      ),
    );
  }
}