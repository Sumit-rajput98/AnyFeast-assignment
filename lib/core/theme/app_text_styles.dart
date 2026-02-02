import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Health Profile Setup Text Style Constants using Google Fonts Lato
class HealthTextStyles {
  HealthTextStyles._();

  // Page Titles
  static TextStyle pageTitle = GoogleFonts.lato(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: HealthColors.textPrimary,
    letterSpacing: -0.5,
  );

  static TextStyle headerTitle = GoogleFonts.lato(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: HealthColors.textPrimary,
  );

  // Subtitles
  static TextStyle pageSubtitle = GoogleFonts.lato(
    fontSize: 16,
    color: HealthColors.textSecondary,
    height: 1.5,
  );

  static TextStyle stepIndicator = GoogleFonts.lato(
    fontSize: 14,
    color: HealthColors.textSecondary,
    fontWeight: FontWeight.w500,
  );

  // Buttons
  static TextStyle buttonText = GoogleFonts.lato(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static TextStyle buttonTextDisabled = GoogleFonts.lato(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: HealthColors.disabledText,
  );

  // Card Labels
  static TextStyle cardLabelSelected = GoogleFonts.lato(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: HealthColors.primaryRed,
  );

  static TextStyle cardLabelUnselected = GoogleFonts.lato(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: HealthColors.textTertiary,
  );

  // Body Text
  static TextStyle bodyText = GoogleFonts.lato(
    fontSize: 16,
    color: HealthColors.textPrimary,
  );

  static TextStyle bodyTextSecondary = GoogleFonts.lato(
    fontSize: 14,
    color: HealthColors.textSecondary,
  );
}
