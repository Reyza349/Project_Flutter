/// Named constants for all financial thresholds.
/// No magic numbers in the codebase.
class FinancialConstants {
  FinancialConstants._();

  // Health Score base & thresholds
  static const int scoreBase = 50;
  static const int scoreHealthy = 70;
  static const int scoreWarning = 40;

  // Saving rate tiers (percent)
  static const double idealSavingRate = 10.0;
  static const double srExcellent = 20.0;
  static const double srGood = 10.0;
  static const double srLow = 5.0;

  // Saving rate score weights
  static const int srExcellentPoints = 25;
  static const int srGoodPoints = 15;
  static const int srLowPoints = 5;
  static const int srFailPoints = -15;

  // Debt ratio tiers (percent)
  static const double idealDebtRatio = 30.0;
  static const double drExcellent = 10.0;
  static const double drGood = 20.0;
  static const double drModerate = 30.0;

  // Debt ratio score weights
  static const int drExcellentPoints = 25;
  static const int drGoodPoints = 15;
  static const int drModeratePoints = 5;
  static const int drFailPoints = -20;

  // Leftover score weights
  static const int leftoverPositivePoints = 5;
  static const int leftoverNegativePoints = -10;
}
