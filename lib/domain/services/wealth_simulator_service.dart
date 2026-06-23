import '../models/simulation_input.dart';
import '../models/simulation_result.dart';

/// Compound interest + monthly contribution simulator.
/// Pure function — no Flutter dependency.
class WealthSimulatorService {
  SimulationResult simulate(SimulationInput input) {
    final monthlyRate = (input.annualReturnPercent / 100) / 12;
    final totalMonths = input.years * 12;

    final yearlyValues = <double>[];
    final yearlyDeposits = <double>[];

    double value = input.principal;
    double deposited = input.principal;

    // Record year 0 first
    yearlyValues.add(value);
    yearlyDeposits.add(deposited);

    for (int month = 1; month <= totalMonths; month++) {
      value = value * (1 + monthlyRate) + input.monthlyContribution;
      deposited += input.monthlyContribution;

      if (month % 12 == 0) {
        yearlyValues.add(value);
        yearlyDeposits.add(deposited);
      }
    }

    final totalDeposit =
        input.principal + (input.monthlyContribution * totalMonths);
    final finalValue = yearlyValues.isNotEmpty
        ? yearlyValues.last
        : input.principal;

    return SimulationResult(
      yearlyValues: yearlyValues,
      yearlyDeposits: yearlyDeposits,
      totalDeposit: totalDeposit,
      totalReturn: finalValue - totalDeposit,
      finalValue: finalValue,
    );
  }
}
