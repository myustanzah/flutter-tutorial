import 'package:flutter/material.dart';

/// Manages login form state and authentication logic.
/// Kept separate from UI so screens stay lightweight and testable.
class LoginController extends ChangeNotifier {
  final TextEditingController emailController    = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading       = false;

  bool get obscurePassword => _obscurePassword;
  bool get isLoading       => _isLoading;

  VoidCallback? onLoginSuccess;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  /// Simulates an authentication call.
  /// Replace this with your actual auth service / repository call.
  Future<void> login() async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 2));
      onLoginSuccess?.call();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}