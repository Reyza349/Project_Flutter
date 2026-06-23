import '../models/health_check_input.dart';
import '../models/health_check_result.dart';
import '../../core/constants/financial_constants.dart';

/// Pure function service for health score calculation.
/// No Flutter dependency — fully unit-testable.
class FinancialHealthService {
  HealthCheckResult calculate(HealthCheckInput input) {
    if (input.income <= 0) return HealthCheckResult.initial;

    final savingRate = (input.saving / input.income) * 100;
    final debtRatio = (input.debt / input.income) * 100;
    final leftover = input.income - input.expense - input.debt;

    int score = FinancialConstants.scoreBase;
    score += _scoreSavingRate(savingRate);
    score += _scoreDebtRatio(debtRatio);
    score += leftover > 0
        ? FinancialConstants.leftoverPositivePoints
        : FinancialConstants.leftoverNegativePoints;
    score = score.clamp(0, 100);

    return HealthCheckResult(
      score: score,
      savingRate: savingRate,
      debtRatio: debtRatio,
      leftover: leftover,
      status: _statusFromScore(score),
      tips: _generateTips(savingRate, debtRatio),
    );
  }

  int _scoreSavingRate(double rate) {
    if (rate >= FinancialConstants.srExcellent) {
      return FinancialConstants.srExcellentPoints;
    }
    if (rate >= FinancialConstants.srGood) {
      return FinancialConstants.srGoodPoints;
    }
    if (rate >= FinancialConstants.srLow) {
      return FinancialConstants.srLowPoints;
    }
    return FinancialConstants.srFailPoints;
  }

  int _scoreDebtRatio(double ratio) {
    if (ratio < FinancialConstants.drExcellent) {
      return FinancialConstants.drExcellentPoints;
    }
    if (ratio < FinancialConstants.drGood) {
      return FinancialConstants.drGoodPoints;
    }
    if (ratio < FinancialConstants.drModerate) {
      return FinancialConstants.drModeratePoints;
    }
    return FinancialConstants.drFailPoints;
  }

  HealthStatus _statusFromScore(int score) {
    if (score >= FinancialConstants.scoreHealthy) return HealthStatus.healthy;
    if (score >= FinancialConstants.scoreWarning) return HealthStatus.warning;
    return HealthStatus.danger;
  }

  List<String> _generateTips(double savingRate, double debtRatio) {
    final tips = <String>[];

    if (savingRate < FinancialConstants.idealSavingRate) {
      tips.add(
        'Saving Rate kamu masih di bawah 10%. '
        'Coba alokasikan minimal 10% dari pendapatan '
        'untuk tabungan atau investasi.',
      );
    } else {
      tips.add(
        'Saving Rate kamu sudah bagus! '
        'Pertahankan atau tingkatkan untuk mencapai '
        'tujuan finansial lebih cepat.',
      );
    }

    if (debtRatio >= FinancialConstants.idealDebtRatio) {
      tips.add(
        'Rasio Utang kamu melebihi 30%. '
        'Ini zona berbahaya. Pertimbangkan untuk '
        'melunasi cicilan terlebih dahulu.',
      );
    } else {
      tips.add('Rasio Utang kamu masih aman di bawah batas 30%.');
    }

    return tips;
  }
}
