import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// A single cell in the bento grid with label, value, and optional detail.
class BentoCell extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;
  final String? detail;

  const BentoCell({
    super.key,
    required this.label,
    required this.value,
    required this.valueColor,
    this.detail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: AppTextStyles.cardLabel.copyWith(fontSize: 10),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: AppTextStyles.monoValueMedium.copyWith(color: valueColor),
          ),
          if (detail != null) ...[
            const SizedBox(height: 4),
            Text(detail!, style: AppTextStyles.detail),
          ],
        ],
      ),
    );
  }
}

/// 2-column bento grid wrapper.
class BentoGrid extends StatelessWidget {
  final List<Widget> cells;

  const BentoGrid({super.key, required this.cells});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.4,
      children: cells,
    );
  }
}
