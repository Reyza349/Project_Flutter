import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/scenario_input.dart';
import '../../domain/models/scenario_result.dart';
import '../../domain/services/scenario_service.dart';

final _service = ScenarioService();

/// Notifier bridging UI input to the scenario service.
class ScenarioNotifier extends Notifier<ScenarioResult> {
  ScenarioInput _input = ScenarioInput.defaults;

  ScenarioInput get input => _input;

  @override
  ScenarioResult build() => _service.compare(ScenarioInput.defaults);

  void updateInput({
    double? dailyAmount,
    int? years,
    double? annualReturnPercent,
  }) {
    _input = _input.copyWith(
      dailyAmount: dailyAmount,
      years: years,
      annualReturnPercent: annualReturnPercent,
    );
    state = _service.compare(_input);
  }
}

final scenarioProvider = NotifierProvider<ScenarioNotifier, ScenarioResult>(
  ScenarioNotifier.new,
);
