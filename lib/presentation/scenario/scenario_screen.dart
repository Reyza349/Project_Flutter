import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/scenario_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/currency_formatter.dart';
import '../widgets/bento_grid.dart';
import '../widgets/cyber_slider.dart';
import '../widgets/glass_card.dart';
import '../widgets/scenario_chart.dart';
import '../widgets/scroll_reveal.dart';
import '../widgets/tip_box.dart';

class ScenarioScreen extends ConsumerWidget {
  const ScenarioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(scenarioProvider);
    final notifier = ref.read(scenarioProvider.notifier);
    final input = notifier.input;

    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 800;

    final inputSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('DENGAN MENGURANGI...', style: AppTextStyles.cardLabel),
        const SizedBox(height: 20),
        CyberSlider(
          label: 'Pengeluaran Harian (Kopi, Rokok, Boba, dll)',
          displayValue: CurrencyFormatter.format(input.dailyAmount),
          value: input.dailyAmount,
          min: 0,
          max: 500000, // Rp 500 Ribu per hari
          divisions: 100,
          onChanged: (val) {
            notifier.updateInput(dailyAmount: val);
          },
        ),
        CyberSlider(
          label: 'Jangka Waktu Simulasi',
          displayValue: '${input.years} Tahun',
          value: input.years.toDouble(),
          min: 1,
          max: 30,
          divisions: 29,
          onChanged: (val) {
            notifier.updateInput(years: val.round());
          },
        ),
        CyberSlider(
          label: 'Target Return Investasi Tahunan',
          displayValue: '${input.annualReturnPercent.toStringAsFixed(0)}%',
          value: input.annualReturnPercent,
          min: 1,
          max: 30,
          divisions: 29,
          onChanged: (val) {
            notifier.updateInput(annualReturnPercent: val);
          },
        ),
      ],
    );

    final resultSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('ANALISIS OPPORTUNITY COST', style: AppTextStyles.cardLabel),
        const SizedBox(height: 20),
        ScenarioChart(
          yearlyWasted: state.yearlyWasted,
          yearlyInvested: state.yearlyInvested,
        ),
        const SizedBox(height: 20),
        BentoGrid(
          cells: [
            BentoCell(
              label: 'Tabungan Bulanan Setara',
              value: CurrencyFormatter.format(state.monthlySaving),
              valueColor: AppColors.cyan,
              detail: 'Dana bulanan yang terkumpul',
            ),
            BentoCell(
              label: 'Total Hangus (Wasted)',
              value: CurrencyFormatter.format(state.totalWasted),
              valueColor: AppColors.red,
              detail: 'Jika dibelanjakan habis',
            ),
            BentoCell(
              label: 'Total Investasi (Invested)',
              value: CurrencyFormatter.format(state.totalInvested),
              valueColor: AppColors.green,
              detail: 'Jika dialihkan ke aset produktif',
            ),
            BentoCell(
              label: 'Opportunity Gain',
              value: '+${CurrencyFormatter.format(state.difference)}',
              valueColor: AppColors.green,
              detail: 'Selisih keuntungan bersih',
            ),
          ],
        ),
        const SizedBox(height: 20),
        const ScrollReveal(
          delay: Duration(milliseconds: 200),
          child: TipBox(
            text:
                '⚡ Kopi Rp 50rb/hari terdengar sepele. Namun, jika nominal ini dialihkan ke investasi rutin selama 10 tahun dengan imbal hasil 10%, kamu bisa menghasilkan lebih dari Rp 300 juta! Itulah kekuatan menabung rutin dan bunga berbunga.',
            accentColor: AppColors.red,
          ),
        ),
      ],
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('WHAT-IF SCENARIO', style: AppTextStyles.screenTitle),
              const SizedBox(height: 4),
              const Text(
                'Bandingkan uang yang hangus untuk kebiasaan harian dengan potensi investasinya di masa depan.',
                style: AppTextStyles.screenSub,
              ),
              const SizedBox(height: 24),
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 4, child: GlassCard(child: inputSection)),
                    const SizedBox(width: 20),
                    Expanded(flex: 5, child: GlassCard(child: resultSection)),
                  ],
                )
              else
                Column(
                  children: [
                    GlassCard(child: inputSection),
                    const SizedBox(height: 20),
                    GlassCard(child: resultSection),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
