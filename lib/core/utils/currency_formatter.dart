/// Utility for formatting Rupiah values.
/// Compact notation: Rb / Jt / M / T for readability at scale.
class CurrencyFormatter {
  CurrencyFormatter._();

  /// Compact format: Rp 1.25Jt, Rp 2.50M, etc.
  static String format(double value) {
    if (value.isNaN || value.isInfinite) return 'Rp 0';
    final absValue = value.abs();
    final sign = value < 0 ? '-' : '';

    if (absValue >= 1e12) {
      return '${sign}Rp ${(absValue / 1e12).toStringAsFixed(2)}T';
    }
    if (absValue >= 1e9) {
      return '${sign}Rp ${(absValue / 1e9).toStringAsFixed(2)}M';
    }
    if (absValue >= 1e6) {
      return '${sign}Rp ${(absValue / 1e6).toStringAsFixed(2)}Jt';
    }
    if (absValue >= 1e3) {
      return '${sign}Rp ${_addThousandSeparator(absValue.round())}';
    }
    return '${sign}Rp ${absValue.toStringAsFixed(0)}';
  }

  /// Full format with dot separators: 5.000.000
  static String formatFull(double value) {
    return _addThousandSeparator(value.round());
  }

  static String _addThousandSeparator(int value) {
    final str = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write('.');
      buffer.write(str[i]);
    }
    return buffer.toString();
  }
}
