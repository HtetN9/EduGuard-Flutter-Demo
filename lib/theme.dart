import 'package:flutter/material.dart';

class AppColors {
  // Base
  static const bg = Color(0xFFF7F7F5);
  static const card = Color(0xFFFFFFFF);
  static const black = Color(0xFF1A1A1A);
  static const grey = Color(0xFF8C8C8C);
  static const lightGrey = Color(0xFFF0F0EC);
  static const border = Color(0xFFE8E8E4);

  // Risk levels
  static const dangerBg = Color(0xFFFFF0F0);
  static const dangerText = Color(0xFFCC3333);
  static const danger = Color(0xFFCC3333);
  static const warningBg = Color(0xFFFFF8E8);
  static const warningText = Color(0xFFCC8800);
  static const warning = Color(0xFFCC8800);
  static const safeBg = Color(0xFFEEF8F2);
  static const safeText = Color(0xFF1E8C52);
  static const safe = Color(0xFF1E8C52);

  // Accent
  static const accent = Color(0xFF2C5F8A);
  static const accentLight = Color(0xFFE8F0F8);
  static const shield = Color(0xFF1B6B3A);
  static const shieldLight = Color(0xFFE5F5EC);
}

class AppTheme {
  static final light = ThemeData(
    scaffoldBackgroundColor: AppColors.bg,
    fontFamily: 'SF Pro Display',
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.accent,
      surface: AppColors.bg,
    ),
  );
}
