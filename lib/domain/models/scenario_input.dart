/// Input model for the What-If Scenario tab.
class ScenarioInput {
  final double dailyAmount;
  final int years;
  final double annualReturnPercent;

  const ScenarioInput({
    required this.dailyAmount,
    required this.years,
    required this.annualReturnPercent,
  });

  ScenarioInput copyWith({
    double? dailyAmount,
    int? years,
    double? annualReturnPercent,
  }) => ScenarioInput(
    dailyAmount: dailyAmount ?? this.dailyAmount,
    years: years ?? this.years,
    annualReturnPercent: annualReturnPercent ?? this.annualReturnPercent,
  );

  static const defaults = ScenarioInput(
    dailyAmount: 50000,
    years: 10,
    annualReturnPercent: 10,
  );
}
