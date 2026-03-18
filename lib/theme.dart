import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFFFAFAF8);
  static const card = Color(0xFFFFFFFF);
  static const black = Color(0xFF1A1A1A);
  static const grey = Color(0xFF8C8C8C);
  static const lightGrey = Color(0xFFF0F0EC);
  static const border = Color(0xFFE8E8E4);
  static const dangerBg = Color(0xFFFFF0F0);
  static const dangerText = Color(0xFFCC4444);
  static const safeBg = Color(0xFFF0FFF6);
  static const safeText = Color(0xFF2A8C5A);
}

class AppTheme {
  static final light = ThemeData(
    scaffoldBackgroundColor: AppColors.bg,
    fontFamily: 'SF Pro Display',
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.black,
      surface: AppColors.bg,
    ),
  );
}
