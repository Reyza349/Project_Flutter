import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Typography tokens — Space Grotesk for UI, JetBrains Mono for data.
class AppTextStyles {
  AppTextStyles._();

  static const _uiFont = 'Space Grotesk';
  static const _monoFont = 'JetBrains Mono';

  // Display
  static const screenTitle = TextStyle(
    fontFamily: _uiFont,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  static const screenSub = TextStyle(
    fontFamily: _uiFont,
    fontSize: 13,
    color: AppColors.textDim,
    height: 1.5,
  );

  // Card labels
  static const cardLabel = TextStyle(
    fontFamily: _uiFont,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.textDim,
    letterSpacing: 1.2,
  );

  // Mono numeric — large
  static const monoValueLarge = TextStyle(
    fontFamily: _monoFont,
    fontSize: 26,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Mono numeric — medium
  static const monoValueMedium = TextStyle(
    fontFamily: _monoFont,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Mono numeric — small
  static const monoValueSmall = TextStyle(
    fontFamily: _monoFont,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Body
  static const body = TextStyle(
    fontFamily: _uiFont,
    fontSize: 13,
    color: AppColors.textDim,
    height: 1.6,
  );

  // Button
  static const button = TextStyle(
    fontFamily: _uiFont,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.bg,
    letterSpacing: 0.5,
  );

  // Nav label
  static const navLabel = TextStyle(
    fontFamily: _uiFont,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.4,
  );

  // Slider value
  static const sliderValue = TextStyle(
    fontFamily: _monoFont,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.cyan,
  );

  // Tip text
  static const tip = TextStyle(
    fontFamily: _uiFont,
    fontSize: 13,
    color: AppColors.textDim,
    height: 1.6,
  );

  // Small detail
  static const detail = TextStyle(
    fontFamily: _uiFont,
    fontSize: 10,
    color: AppColors.textDim,
  );
}
