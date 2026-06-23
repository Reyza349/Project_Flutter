/// Immutable input model for the Financial Health Check tab.
class HealthCheckInput {
  final double income;
  final double expense;
  final double debt;
  final double saving;

  const HealthCheckInput({
    required this.income,
    required this.expense,
    required this.debt,
    required this.saving,
  });

  HealthCheckInput copyWith({
    double? income,
    double? expense,
    double? debt,
    double? saving,
  }) => HealthCheckInput(
    income: income ?? this.income,
    expense: expense ?? this.expense,
    debt: debt ?? this.debt,
    saving: saving ?? this.saving,
  );

  static const empty = HealthCheckInput(
    income: 0,
    expense: 0,
    debt: 0,
    saving: 0,
  );
}
