import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Styled text field with dark surface background and cyan focus border.
class CyberTextField extends StatefulWidget {
  final String label;
  final String emoji;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final TextInputType keyboardType;

  const CyberTextField({
    super.key,
    required this.label,
    required this.emoji,
    required this.controller,
    required this.onChanged,
    this.keyboardType = TextInputType.number,
  });

  @override
  State<CyberTextField> createState() => _CyberTextFieldState();
}

class _CyberTextFieldState extends State<CyberTextField> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${widget.emoji} ${widget.label}',
            style: AppTextStyles.body.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Focus(
            onFocusChange: (focused) {
              setState(() => _isFocused = focused);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: AppColors.surface2,
                border: Border.all(
                  color: _isFocused ? AppColors.cyan : AppColors.border,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                controller: widget.controller,
                onChanged: widget.onChanged,
                keyboardType: widget.keyboardType,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                style: AppTextStyles.monoValueSmall,
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
