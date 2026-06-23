import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/simulation_input.dart';
import '../../domain/models/simulation_result.dart';
import '../../domain/services/wealth_simulator_service.dart';

final _service = WealthSimulatorService();

/// Notifier bridging slider input to the simulator service.
class SimulatorNotifier extends Notifier<SimulationResult> {
  SimulationInput _input = SimulationInput.defaults;

  SimulationInput get input => _input;

  @override
  SimulationResult build() => _service.simulate(SimulationInput.defaults);

  void updateInput({
    double? principal,
    double? monthlyContribution,
    int? years,
    double? annualReturnPercent,
  }) {
    _input = _input.copyWith(
      principal: principal,
      monthlyContribution: monthlyContribution,
      years: years,
      annualReturnPercent: annualReturnPercent,
    );
    state = _service.simulate(_input);
  }
}

final simulatorProvider = NotifierProvider<SimulatorNotifier, SimulationResult>(
  SimulatorNotifier.new,
);
