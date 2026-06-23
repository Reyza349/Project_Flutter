import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/health_check_input.dart';
import '../../domain/models/health_check_result.dart';
import '../../domain/services/financial_health_service.dart';

final _service = FinancialHealthService();

/// Notifier bridging UI input to the health service.
class HealthCheckNotifier extends Notifier<HealthCheckResult> {
  HealthCheckInput _input = HealthCheckInput.empty;

  HealthCheckInput get input => _input;

  @override
  HealthCheckResult build() => HealthCheckResult.initial;

  void updateInput({
    double? income,
    double? expense,
    double? debt,
    double? saving,
  }) {
    _input = _input.copyWith(
      income: income,
      expense: expense,
      debt: debt,
      saving: saving,
    );
    state = _service.calculate(_input);
  }

  void calculateFromInput(HealthCheckInput input) {
    _input = input;
    state = _service.calculate(_input);
  }
}

final healthCheckProvider =
    NotifierProvider<HealthCheckNotifier, HealthCheckResult>(
      HealthCheckNotifier.new,
    );
