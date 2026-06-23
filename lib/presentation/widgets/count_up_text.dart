import 'package:flutter/material.dart';

import '../../core/utils/currency_formatter.dart';

/// Animated counter that smoothly transitions between values.
/// Shows the number "counting up/down" from old to new value.
class CountUpText extends StatelessWidget {
  final double value;
  final TextStyle style;
  final String Function(double)? formatter;

  const CountUpText({
    super.key,
    required this.value,
    required this.style,
    this.formatter,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
      builder: (context, animatedValue, _) {
        final text = formatter != null
            ? formatter!(animatedValue)
            : CurrencyFormatter.format(animatedValue);
        return Text(text, style: style);
      },
    );
  }
}
