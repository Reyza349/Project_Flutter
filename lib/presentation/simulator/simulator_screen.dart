import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/simulator_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/currency_formatter.dart';
import '../widgets/bento_grid.dart';
import '../widgets/cyber_slider.dart';
import '../widgets/glass_card.dart';
import '../widgets/scroll_reveal.dart';
import '../widgets/tip_box.dart';
import '../widgets/wealth_chart.dart';

class SimulatorScreen extends ConsumerWidget {
  const SimulatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(simulatorProvider);
    final notifier = ref.read(simulatorProvider.notifier);
    final input = notifier.input;

    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 800;

    final inputSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('SIMULASI PARAMETER', style: AppTextStyles.cardLabel),
        const SizedBox(height: 20),
        CyberSlider(
          label: 'Investasi Awal (Principal)',
          displayValue: CurrencyFormatter.format(input.principal),
          value: input.principal,
          min: 0,
          max: 200000000, // Rp 200 Juta
          divisions: 200,
          onChanged: (val) {
            notifier.updateInput(principal: val);
          },
        ),
        CyberSlider(
          label: 'Setoran Bulanan',
          displayValue: CurrencyFormatter.format(input.monthlyContribution),
          value: input.monthlyContribution,
          min: 0,
          max: 20000000, // Rp 20 Juta
          divisions: 200,
          onChanged: (val) {
            notifier.updateInput(monthlyContribution: val);
          },
        ),
        CyberSlider(
          label: 'Durasi Investasi (Waktu)',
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
          label: 'Target Return Tahunan',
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
        Text('PROYEKSI AKUMULASI KEKAYAAN', style: AppTextStyles.cardLabel),
        const SizedBox(height: 20),
        WealthChart(
          yearlyValues: state.yearlyValues,
          yearlyDeposits: state.yearlyDeposits,
        ),
        const SizedBox(height: 20),
        BentoGrid(
          cells: [
            BentoCell(
              label: 'Total Saldo Akhir',
              value: CurrencyFormatter.format(state.finalValue),
              valueColor: AppColors.cyan,
              detail: 'Hasil pokok + imbal hasil',
            ),
            BentoCell(
              label: 'Total Setoran Pokok',
              value: CurrencyFormatter.format(state.totalDeposit),
              valueColor: AppColors.textPrimary,
              detail: 'Akumulasi dana mandiri',
            ),
            BentoCell(
              label: 'Akumulasi Imbal Hasil',
              value: CurrencyFormatter.format(state.totalReturn),
              valueColor: AppColors.green,
              detail: 'Bunga berbunga (Compound)',
            ),
            BentoCell(
              label: 'Efisiensi Pertumbuhan',
              value:
                  '+${((state.totalReturn / (state.totalDeposit > 0 ? state.totalDeposit : 1)) * 100).toStringAsFixed(1)}%',
              valueColor: AppColors.green,
              detail: 'Rasio profit terhadap pokok',
            ),
          ],
        ),
        const SizedBox(height: 20),
        const ScrollReveal(
          delay: Duration(milliseconds: 200),
          child: TipBox(
            text:
                '💡 Efek bunga-berbunga (Compound Interest) akan bekerja secara eksponensial. Semakin lama jangka waktu investasimu, semakin besar porsi imbal hasil dibanding setoran pokokmu.',
            accentColor: AppColors.cyan,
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
              const Text('WEALTH SIMULATOR', style: AppTextStyles.screenTitle),
              const SizedBox(height: 4),
              const Text(
                'Simulasikan pertumbuhan dana masa depan dengan kekuatan compound interest.',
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
