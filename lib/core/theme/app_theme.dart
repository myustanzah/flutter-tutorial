import 'package:flutter/material.dart';
import '../constants/app_color.dart';

/// App-wide ThemeData configuration.
abstract class AppTheme {
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'monospace',
        scaffoldBackgroundColor: AppColor.kBgDeep,
        colorScheme: const ColorScheme.dark(
          primary: AppColor.kCyan,
          secondary: AppColor.kPurple,
          surface: AppColor.kBgMid,
        ),
      );
}