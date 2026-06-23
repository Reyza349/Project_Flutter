/// Result of the wealth simulation calculation.
class SimulationResult {
  final List<double> yearlyValues;
  final List<double> yearlyDeposits;
  final double totalDeposit;
  final double totalReturn;
  final double finalValue;

  const SimulationResult({
    required this.yearlyValues,
    required this.yearlyDeposits,
    required this.totalDeposit,
    required this.totalReturn,
    required this.finalValue,
  });

  static const initial = SimulationResult(
    yearlyValues: [],
    yearlyDeposits: [],
    totalDeposit: 0,
    totalReturn: 0,
    finalValue: 0,
  );
}
