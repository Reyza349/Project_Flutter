import 'package:flutter/material.dart';

/// Design tokens for the Cyber Economy dark theme.
/// All hex values sourced from Design.md — no hardcoded colors in widgets.
class AppColors {
  AppColors._();

  // Backgrounds
  static const bg = Color(0xFF080F1A);
  static const surface = Color(0xFF0D1829);
  static const surface2 = Color(0xFF121F33);
  static const border = Color(0xFF1A2D46);

  // Accents
  static const green = Color(0xFF00E676);
  static const greenDim = Color(0xFF00A854);
  static const cyan = Color(0xFF29B6F6);
  static const cyanDim = Color(0xFF0277A8);
  static const yellow = Color(0xFFFFD740);
  static const red = Color(0xFFFF5252);

  // Text
  static const textPrimary = Color(0xFFE8F4F8);
  static const textDim = Color(0xFF7A9BB8);

  /// Returns the status color based on financial health score.
  static Color scoreColor(int score) {
    if (score >= 70) return green;
    if (score >= 40) return yellow;
    return red;
  }
}
