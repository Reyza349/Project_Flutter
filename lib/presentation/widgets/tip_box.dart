import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Tip box with colored left border accent.
class TipBox extends StatelessWidget {
  final String text;
  final Color accentColor;
  final List<InlineSpan>? richText;

  const TipBox({
    super.key,
    this.text = '',
    this.accentColor = AppColors.green,
    this.richText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        border: Border(left: BorderSide(color: accentColor, width: 3)),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: richText != null
          ? Text.rich(TextSpan(style: AppTextStyles.tip, children: richText))
          : Text(text, style: AppTextStyles.tip),
    );
  }
}
