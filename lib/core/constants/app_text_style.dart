import 'package:flutter/material.dart';
import 'app_color.dart';

/// Reusable text styles used throughout the app.
abstract class AppTextStyles {
  static const TextStyle brandName = TextStyle(
    color: AppColor.kCyan,
    fontSize: 18,
    fontWeight: FontWeight.bold,
    letterSpacing: 4,
    fontFamily: 'monospace',
  );

  static const TextStyle brandSubtitle = TextStyle(
    color: AppColor.kTextSec,
    fontSize: 9,
    letterSpacing: 2,
    fontFamily: 'monospace',
  );

  static const TextStyle headlineLabel = TextStyle(
    color: AppColor.kTextSec,
    fontSize: 13,
    letterSpacing: 6,
    fontWeight: FontWeight.w300,
    fontFamily: 'monospace',
  );

  static const TextStyle headlineTitle = TextStyle(
    color: AppColor.kTextPrim,
    fontSize: 32,
    fontWeight: FontWeight.w800,
    letterSpacing: 1.5,
    height: 1.1,
    fontFamily: 'monospace',
  );

  static const TextStyle fieldLabel = TextStyle(
    color: AppColor.kCyanDim,
    fontSize: 10,
    letterSpacing: 2.5,
    fontWeight: FontWeight.w600,
    fontFamily: 'monospace',
  );

  static const TextStyle fieldInput = TextStyle(
    color: AppColor.kTextPrim,
    fontSize: 14,
    letterSpacing: 1,
    fontFamily: 'monospace',
  );

  static const TextStyle buttonLabel = TextStyle(
    color: Colors.white,
    fontSize: 13,
    fontWeight: FontWeight.bold,
    letterSpacing: 3,
    fontFamily: 'monospace',
  );

  static const TextStyle forgotPassword = TextStyle(
    color: AppColor.kCyan,
    fontSize: 10,
    letterSpacing: 1.5,
    fontWeight: FontWeight.w600,
    fontFamily: 'monospace',
  );

  static const TextStyle biometricLabel = TextStyle(
    fontSize: 10,
    letterSpacing: 2,
    fontWeight: FontWeight.w600,
    fontFamily: 'monospace',
  );

  static const TextStyle registerPrompt = TextStyle(
    color: AppColor.kTextSec,
    fontSize: 11,
    letterSpacing: 1,
    fontFamily: 'monospace',
  );

  static const TextStyle registerAction = TextStyle(
    color: AppColor.kGreen,
    fontSize: 11,
    letterSpacing: 2,
    fontWeight: FontWeight.bold,
    fontFamily: 'monospace',
  );

  static const TextStyle dividerLabel = TextStyle(
    color: AppColor.kTextSec,
    fontSize: 10,
    letterSpacing: 3,
    fontFamily: 'monospace',
  );
}