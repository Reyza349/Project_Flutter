import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/currency_formatter.dart';

class ScenarioChart extends StatelessWidget {
  final List<double> yearlyWasted;
  final List<double> yearlyInvested;

  const ScenarioChart({
    super.key,
    required this.yearlyWasted,
    required this.yearlyInvested,
  });

  @override
  Widget build(BuildContext context) {
    if (yearlyWasted.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SizedBox(
          height: 220,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return CustomPaint(
                size: Size(constraints.maxWidth, 220),
                painter: _ScenarioChartPainter(
                  yearlyWasted: yearlyWasted,
                  yearlyInvested: yearlyInvested,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        // Legend
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'Uang Hangus (Wasted)',
              style: TextStyle(
                fontSize: 10,
                fontFamily: 'Space Grotesk',
                fontWeight: FontWeight.w500,
                color: AppColors.textDim,
              ),
            ),
            const SizedBox(width: 24),
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: AppColors.green,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'Potensi Investasi (Invested)',
              style: TextStyle(
                fontSize: 10,
                fontFamily: 'Space Grotesk',
                fontWeight: FontWeight.w500,
                color: AppColors.textDim,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ScenarioChartPainter extends CustomPainter {
  final List<double> yearlyWasted;
  final List<double> yearlyInvested;

  _ScenarioChartPainter({
    required this.yearlyWasted,
    required this.yearlyInvested,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double maxVal = math.max(
      yearlyInvested.isNotEmpty ? yearlyInvested.last : 1.0,
      1.0,
    );

    const double paddingLeft = 65.0;
    const double paddingRight = 10.0;
    const double paddingTop = 20.0;
    const double paddingBottom = 30.0;

    final chartWidth = size.width - paddingLeft - paddingRight;
    final chartHeight = size.height - paddingTop - paddingBottom;

    if (chartWidth <= 0 || chartHeight <= 0) return;

    // Draw Grid Lines (Y-Axis)
    const gridDivisions = 4;
    final gridPaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.5)
      ..strokeWidth = 1;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.right,
    );

    for (int i = 0; i <= gridDivisions; i++) {
      final y = paddingTop + chartHeight - (i * (chartHeight / gridDivisions));
      final val = (i * (maxVal / gridDivisions));

      if (i > 0 && i < gridDivisions) {
        canvas.drawLine(
          Offset(paddingLeft, y),
          Offset(size.width - paddingRight, y),
          gridPaint,
        );
      }

      textPainter.text = TextSpan(
        text: CurrencyFormatter.format(val),
        style: const TextStyle(
          fontFamily: 'JetBrains Mono',
          fontSize: 9,
          color: AppColors.textDim,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(paddingLeft - textPainter.width - 8, y - textPainter.height / 2),
      );
    }

    final int totalItems = yearlyWasted.length;
    // Determine how many bars we show. If totalItems > 8, we step show to prevent clutter.
    final int step = (totalItems / 8).ceil();

    final List<int> indicesToShow = [];
    for (int i = 0; i < totalItems; i += step) {
      indicesToShow.add(i);
    }
    // Always show the last year
    if (indicesToShow.isNotEmpty && indicesToShow.last != totalItems - 1) {
      indicesToShow.add(totalItems - 1);
    }

    final int count = indicesToShow.length;
    if (count == 0) return;

    final double groupSpacing = chartWidth / count;
    final double barWidth = math.max(4.0, (groupSpacing * 0.35) / 2);

    for (int i = 0; i < count; i++) {
      final actualIndex = indicesToShow[i];
      final wastedVal = yearlyWasted[actualIndex];
      final investedVal = yearlyInvested[actualIndex];

      final groupCenterX =
          paddingLeft + (i * groupSpacing) + (groupSpacing / 2);

      // Coordinates for Wasted bar
      final wastedH = (wastedVal / maxVal) * chartHeight;
      final wastedRect = Rect.fromLTRB(
        groupCenterX - barWidth - 2,
        paddingTop + chartHeight - wastedH,
        groupCenterX - 2,
        paddingTop + chartHeight,
      );

      // Coordinates for Invested bar
      final investedH = (investedVal / maxVal) * chartHeight;
      final investedRect = Rect.fromLTRB(
        groupCenterX + 2,
        paddingTop + chartHeight - investedH,
        groupCenterX + barWidth + 2,
        paddingTop + chartHeight,
      );

      // Draw Wasted bar (Red)
      final wastedPaint = Paint()
        ..color = AppColors.red
        ..style = PaintingStyle.fill;
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          wastedRect,
          topLeft: Radius.circular(barWidth / 2),
          topRight: Radius.circular(barWidth / 2),
        ),
        wastedPaint,
      );

      // Draw Invested bar (Green)
      final investedPaint = Paint()
        ..color = AppColors.green
        ..style = PaintingStyle.fill;
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          investedRect,
          topLeft: Radius.circular(barWidth / 2),
          topRight: Radius.circular(barWidth / 2),
        ),
        investedPaint,
      );

      // Draw Year label below group
      textPainter.text = TextSpan(
        text: 'Thn ${actualIndex + 1}',
        style: const TextStyle(
          fontFamily: 'Space Grotesk',
          fontSize: 9,
          fontWeight: FontWeight.w500,
          color: AppColors.textDim,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          groupCenterX - textPainter.width / 2,
          paddingTop + chartHeight + 8,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ScenarioChartPainter oldDelegate) {
    if (oldDelegate.yearlyWasted.length != yearlyWasted.length) return true;
    for (int i = 0; i < yearlyWasted.length; i++) {
      if (oldDelegate.yearlyWasted[i] != yearlyWasted[i] ||
          oldDelegate.yearlyInvested[i] != yearlyInvested[i]) {
        return true;
      }
    }
    return false;
  }
}
