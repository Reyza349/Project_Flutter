/// Input model for the Future Wealth Simulator.
class SimulationInput {
  final double principal;
  final double monthlyContribution;
  final int years;
  final double annualReturnPercent;

  const SimulationInput({
    required this.principal,
    required this.monthlyContribution,
    required this.years,
    required this.annualReturnPercent,
  });

  SimulationInput copyWith({
    double? principal,
    double? monthlyContribution,
    int? years,
    double? annualReturnPercent,
  }) => SimulationInput(
    principal: principal ?? this.principal,
    monthlyContribution: monthlyContribution ?? this.monthlyContribution,
    years: years ?? this.years,
    annualReturnPercent: annualReturnPercent ?? this.annualReturnPercent,
  );

  static const defaults = SimulationInput(
    principal: 5000000,
    monthlyContribution: 500000,
    years: 10,
    annualReturnPercent: 12,
  );
}
