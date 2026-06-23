import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/health_check_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/currency_formatter.dart';
import '../widgets/bento_grid.dart';
import '../widgets/cyber_text_field.dart';
import '../widgets/glass_card.dart';
import '../widgets/health_gauge.dart';
import '../widgets/scroll_reveal.dart';
import '../widgets/tip_box.dart';

class HealthCheckScreen extends ConsumerStatefulWidget {
  const HealthCheckScreen({super.key});

  @override
  ConsumerState<HealthCheckScreen> createState() => _HealthCheckScreenState();
}

class _HealthCheckScreenState extends ConsumerState<HealthCheckScreen> {
  late final TextEditingController _incomeController;
  late final TextEditingController _expenseController;
  late final TextEditingController _debtController;
  late final TextEditingController _savingController;

  @override
  void initState() {
    super.initState();
    // Pre-populate with realistic defaults (Rp 10Jt Income, Rp 6Jt Expense, Rp 2Jt Debt, Rp 2Jt Saving)
    _incomeController = TextEditingController(text: '10000000');
    _expenseController = TextEditingController(text: '6000000');
    _debtController = TextEditingController(text: '2000000');
    _savingController = TextEditingController(text: '2000000');

    // Trigger initial calculation on post-frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(healthCheckProvider.notifier)
          .updateInput(
            income: 10000000,
            expense: 6000000,
            debt: 2000000,
            saving: 2000000,
          );
    });
  }

  @override
  void dispose() {
    _incomeController.dispose();
    _expenseController.dispose();
    _debtController.dispose();
    _savingController.dispose();
    super.dispose();
  }

  void _onChanged() {
    final income = double.tryParse(_incomeController.text) ?? 0;
    final expense = double.tryParse(_expenseController.text) ?? 0;
    final debt = double.tryParse(_debtController.text) ?? 0;
    final saving = double.tryParse(_savingController.text) ?? 0;

    ref
        .read(healthCheckProvider.notifier)
        .updateInput(
          income: income,
          expense: expense,
          debt: debt,
          saving: saving,
        );
  }

  @override
  Widget build(BuildContext context) {
    final result = ref.watch(healthCheckProvider);
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 800;

    final inputSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('INPUT DATA KEUANGAN', style: AppTextStyles.cardLabel),
        const SizedBox(height: 16),
        CyberTextField(
          label: 'Pendapatan Bulanan (Rupiah)',
          emoji: '💼',
          controller: _incomeController,
          onChanged: (_) => _onChanged(),
        ),
        CyberTextField(
          label: 'Pengeluaran Bulanan (Rupiah)',
          emoji: '💸',
          controller: _expenseController,
          onChanged: (_) => _onChanged(),
        ),
        CyberTextField(
          label: 'Cicilan / Utang Bulanan (Rupiah)',
          emoji: '💳',
          controller: _debtController,
          onChanged: (_) => _onChanged(),
        ),
        CyberTextField(
          label: 'Tabungan / Investasi Bulanan (Rupiah)',
          emoji: '📈',
          controller: _savingController,
          onChanged: (_) => _onChanged(),
        ),
      ],
    );

    final resultSection = Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ScrollReveal(
          child: Text(
            'SKOR KESEHATAN FINANSIAL',
            style: AppTextStyles.cardLabel,
          ),
        ),
        const SizedBox(height: 16),
        ScrollReveal(
          delay: const Duration(milliseconds: 100),
          child: HealthGauge(score: result.score),
        ),
        const SizedBox(height: 24),
        ScrollReveal(
          delay: const Duration(milliseconds: 200),
          child: BentoGrid(
            cells: [
              BentoCell(
                label: 'Saving Rate',
                value: '${result.savingRate.toStringAsFixed(1)}%',
                valueColor: result.savingRate >= 10.0
                    ? AppColors.green
                    : result.savingRate >= 5.0
                    ? AppColors.yellow
                    : AppColors.red,
                detail: 'Ideal: >= 10.0%',
              ),
              BentoCell(
                label: 'Debt Ratio',
                value: '${result.debtRatio.toStringAsFixed(1)}%',
                valueColor: result.debtRatio <= 30.0
                    ? AppColors.green
                    : AppColors.red,
                detail: 'Ideal: <= 30.0%',
              ),
              BentoCell(
                label: 'Sisa Uang (Leftover)',
                value: CurrencyFormatter.format(result.leftover),
                valueColor: result.leftover >= 0
                    ? AppColors.cyan
                    : AppColors.red,
                detail: 'Sisa setelah belanja & cicilan',
              ),
              BentoCell(
                label: 'Status Finansial',
                value: result.status.name.toUpperCase(),
                valueColor: AppColors.scoreColor(result.score),
                detail: 'Berdasarkan akumulasi skor',
              ),
            ],
          ),
        ),
        if (result.tips.isNotEmpty) ...[
          const SizedBox(height: 24),
          ScrollReveal(
            delay: const Duration(milliseconds: 300),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'REKOMENDASI Cyber-Advisor',
                style: AppTextStyles.cardLabel,
              ),
            ),
          ),
          const SizedBox(height: 10),
          ...List.generate(result.tips.length, (index) {
            final tip = result.tips[index];
            final tipColor = index == 0
                ? (result.savingRate >= 10.0
                      ? AppColors.green
                      : AppColors.yellow)
                : (result.debtRatio <= 30.0 ? AppColors.green : AppColors.red);
            return ScrollReveal(
              delay: Duration(milliseconds: 350 + (index * 100)),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TipBox(text: tip, accentColor: tipColor),
              ),
            );
          }),
        ],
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
              const Text(
                'FINANCIAL HEALTH CHECK',
                style: AppTextStyles.screenTitle,
              ),
              const SizedBox(height: 4),
              const Text(
                'Periksa kondisi kesehatan finansialmu saat ini berdasarkan rasio menabung dan utang.',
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
