import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/currency_formatter.dart';

class WealthChart extends StatelessWidget {
  final List<double> yearlyValues;
  final List<double> yearlyDeposits;

  const WealthChart({
    super.key,
    required this.yearlyValues,
    required this.yearlyDeposits,
  });

  @override
  Widget build(BuildContext context) {
    if (yearlyValues.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SizedBox(
          height: 220,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return CustomPaint(
                size: Size(constraints.maxWidth, 220),
                painter: _WealthChartPainter(
                  yearlyValues: yearlyValues,
                  yearlyDeposits: yearlyDeposits,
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
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.cyan,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'Total Saldo Akhir',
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
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'Total Setoran Pokok',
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

class _WealthChartPainter extends CustomPainter {
  final List<double> yearlyValues;
  final List<double> yearlyDeposits;

  _WealthChartPainter({
    required this.yearlyValues,
    required this.yearlyDeposits,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double maxVal = math.max(
      yearlyValues.isNotEmpty ? yearlyValues.reduce(math.max) : 1.0,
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

      // Grid line
      if (i > 0 && i < gridDivisions) {
        canvas.drawLine(
          Offset(paddingLeft, y),
          Offset(size.width - paddingRight, y),
          gridPaint,
        );
      }

      // Y-axis label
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

    // Number of points
    final int pointsCount = yearlyValues.length;
    if (pointsCount < 2) return;

    final double stepX = chartWidth / (pointsCount - 1);

    // Generate Points coordinates
    final List<Offset> valuePoints = [];
    final List<Offset> depositPoints = [];

    for (int i = 0; i < pointsCount; i++) {
      final x = paddingLeft + (i * stepX);

      final yVal =
          paddingTop + chartHeight - ((yearlyValues[i] / maxVal) * chartHeight);
      valuePoints.add(Offset(x, yVal));

      final yDep =
          paddingTop +
          chartHeight -
          ((yearlyDeposits[i] / maxVal) * chartHeight);
      depositPoints.add(Offset(x, yDep));
    }

    // Draw Deposit line path
    final depositPath = Path();
    depositPath.moveTo(depositPoints[0].dx, depositPoints[0].dy);
    for (int i = 1; i < depositPoints.length; i++) {
      depositPath.lineTo(depositPoints[i].dx, depositPoints[i].dy);
    }

    final depositPaint = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawPath(depositPath, depositPaint);

    // Draw Gradient area under values line
    final fillPath = Path();
    fillPath.moveTo(valuePoints[0].dx, valuePoints[0].dy);
    for (int i = 1; i < valuePoints.length; i++) {
      fillPath.lineTo(valuePoints[i].dx, valuePoints[i].dy);
    }
    fillPath.lineTo(valuePoints.last.dx, paddingTop + chartHeight);
    fillPath.lineTo(valuePoints.first.dx, paddingTop + chartHeight);
    fillPath.close();

    final fillPaint = Paint()
      ..shader =
          LinearGradient(
            colors: [
              AppColors.cyan.withValues(alpha: 0.25),
              AppColors.cyan.withValues(alpha: 0.0),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ).createShader(
            Rect.fromLTRB(
              paddingLeft,
              paddingTop,
              size.width - paddingRight,
              paddingTop + chartHeight,
            ),
          )
      ..style = PaintingStyle.fill;
    canvas.drawPath(fillPath, fillPaint);

    // Draw Value line path
    final valuePath = Path();
    valuePath.moveTo(valuePoints[0].dx, valuePoints[0].dy);
    for (int i = 1; i < valuePoints.length; i++) {
      valuePath.lineTo(valuePoints[i].dx, valuePoints[i].dy);
    }

    final valuePaint = Paint()
      ..color = AppColors.cyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(valuePath, valuePaint);

    // Draw end marker dot for interactive glow
    final endPoint = valuePoints.last;
    canvas.drawCircle(
      endPoint,
      7,
      Paint()..color = AppColors.cyan.withValues(alpha: 0.4),
    );
    canvas.drawCircle(endPoint, 4, Paint()..color = AppColors.cyan);

    // Draw X-Axis Ticks (e.g. at start, mid, end)
    final labelIndexInterval = (pointsCount - 1) / 2;
    final List<int> labelIndices = [
      0,
      labelIndexInterval.round(),
      pointsCount - 1,
    ];

    for (final index in labelIndices) {
      if (index >= pointsCount) continue;
      final pt = valuePoints[index];

      textPainter.text = TextSpan(
        text: 'Thn $index',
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
        Offset(pt.dx - textPainter.width / 2, paddingTop + chartHeight + 8),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WealthChartPainter oldDelegate) {
    if (oldDelegate.yearlyValues.length != yearlyValues.length) return true;
    for (int i = 0; i < yearlyValues.length; i++) {
      if (oldDelegate.yearlyValues[i] != yearlyValues[i] ||
          oldDelegate.yearlyDeposits[i] != yearlyDeposits[i]) {
        return true;
      }
    }
    return false;
  }
}
