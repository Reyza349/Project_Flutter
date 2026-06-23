/// Result of the what-if scenario comparison.
class ScenarioResult {
  final double monthlySaving;
  final double totalWasted;
  final double totalInvested;
  final double difference;
  final List<double> yearlyWasted;
  final List<double> yearlyInvested;

  const ScenarioResult({
    required this.monthlySaving,
    required this.totalWasted,
    required this.totalInvested,
    required this.difference,
    required this.yearlyWasted,
    required this.yearlyInvested,
  });

  static const initial = ScenarioResult(
    monthlySaving: 0,
    totalWasted: 0,
    totalInvested: 0,
    difference: 0,
    yearlyWasted: [],
    yearlyInvested: [],
  );
}
