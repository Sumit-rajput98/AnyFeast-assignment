import 'package:flutter/material.dart';

class HealthColors {
  HealthColors._();

  // Background Colors
  static const Color backgroundColor = Color(0xFFF8F9FA);
  static const Color cardBackground = Colors.white;

  // Primary/Accent Colors (Logo Red)
  static const Color primaryRed = Color(0xFFB52024);
  static const Color primaryRedLight = Color(0xFFd13030);
  static const Color primaryRedDark = Color(0xFF8c1a1d);

  // Text Colors
  static const Color textPrimary = Color(0xFF1F1F1F);
  static Color textSecondary = const Color(0xFF1F1F1F).withOpacity(0.6);
  static Color textTertiary = const Color(0xFF1F1F1F).withOpacity(0.7);
  static Color textDisabled = const Color(0xFF1F1F1F).withOpacity(0.3);

  // Border Colors
  static const Color borderTransparent = Colors.transparent;
  static Color borderLight = const Color(0xFF1F1F1F).withOpacity(0.2);

  // Shadow Colors
  static Color shadowLight = Colors.black.withOpacity(0.05);
  static Color shadowRed = const Color(0xFFb32024).withOpacity(0.15);

  // State Colors
  static Color disabledButton = const Color(0xFFb32024).withOpacity(0.3);
  static Color disabledText = Colors.white.withOpacity(0.5);
}
