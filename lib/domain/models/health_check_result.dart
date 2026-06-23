/// Status categories for financial health scoring.
enum HealthStatus { healthy, warning, danger }

/// Result of the health check calculation.
class HealthCheckResult {
  final int score;
  final double savingRate;
  final double debtRatio;
  final double leftover;
  final HealthStatus status;
  final List<String> tips;

  const HealthCheckResult({
    required this.score,
    required this.savingRate,
    required this.debtRatio,
    required this.leftover,
    required this.status,
    required this.tips,
  });

  static const initial = HealthCheckResult(
    score: 0,
    savingRate: 0,
    debtRatio: 0,
    leftover: 0,
    status: HealthStatus.warning,
    tips: [],
  );
}
