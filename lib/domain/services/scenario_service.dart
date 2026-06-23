import '../models/scenario_input.dart';
import '../models/scenario_result.dart';

/// Compares "money wasted" vs "money invested" over time.
/// Pure function — no Flutter dependency.
class ScenarioService {
  ScenarioResult compare(ScenarioInput input) {
    final monthlySaving = input.dailyAmount * 30;
    final monthlyRate = (input.annualReturnPercent / 100) / 12;
    final totalMonths = input.years * 12;

    // Calculate total future value
    double futureValue = 0;
    for (int i = 0; i < totalMonths; i++) {
      futureValue = futureValue * (1 + monthlyRate) + monthlySaving;
    }
    final wasted = monthlySaving * totalMonths;

    // Breakdown per year for bar chart
    final yearlyWasted = <double>[];
    final yearlyInvested = <double>[];
    double cumWasted = 0;

    for (int year = 1; year <= input.years; year++) {
      cumWasted += monthlySaving * 12;

      double fvYear = 0;
      for (int i = 0; i < year * 12; i++) {
        fvYear = fvYear * (1 + monthlyRate) + monthlySaving;
      }

      yearlyWasted.add(cumWasted);
      yearlyInvested.add(fvYear);
    }

    return ScenarioResult(
      monthlySaving: monthlySaving,
      totalWasted: wasted,
      totalInvested: futureValue,
      difference: futureValue - wasted,
      yearlyWasted: yearlyWasted,
      yearlyInvested: yearlyInvested,
    );
  }
}
