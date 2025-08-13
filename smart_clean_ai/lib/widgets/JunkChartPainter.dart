import 'dart:math';
import 'package:flutter/material.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// 1. CustomPainter – draws segmented circular chart & text inside
/// ─────────────────────────────────────────────────────────────────────────────
class JunkChartPainter extends CustomPainter {
  final List<double> segmentValues;
  final List<Color> segmentColors;
  final double totalJunkSize;
  final Color baseColor;   // ✅ base arc color
  final Color textColor;   // ✅ NEW: dynamic text color

  JunkChartPainter({
    required this.segmentValues,
    required this.segmentColors,
    required this.totalJunkSize,
    required this.baseColor,
    required this.textColor, // ✅ add text color
  });

  @override
  void paint(Canvas canvas, Size size) {
    final minDim = min(size.width, size.height);
    final strokeWidth = minDim * 0.15;
    double startAngle = -pi / 2;

    final rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );

    // ✅ Base arc
    final basePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt
      ..color = baseColor;

    canvas.drawArc(rect, 0, 2 * pi, false, basePaint);

    // ✅ Segments
    final segPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    for (int i = 0; i < segmentValues.length; i++) {
      final sweep = 2 * pi * segmentValues[i];
      segPaint.color = segmentColors[i];
      canvas.drawArc(rect, startAngle, sweep, false, segPaint);
      startAngle += sweep;
    }

    // ✅ Center text
    final numFont = minDim * 0.14;
    final gbFont  = minDim * 0.055;
    final labFont = minDim * 0.07;

    final numberSpan = TextSpan(
      text: totalJunkSize.toStringAsFixed(2),
      style: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w700,
        fontSize: numFont,
        height: 1.0,
        color: textColor, // ✅ NOW uses theme-aware color
      ),
    );

    final gbSpan = TextSpan(
      text: ' GB',
      style: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w700,
        fontSize: gbFont,
        height: 1.0,
        color: textColor, // ✅ same here
      ),
    );

    final numberPainter = TextPainter(
      text: TextSpan(children: [numberSpan, gbSpan]),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width * 0.8);

    final labelPainter = TextPainter(
      text: TextSpan(
        text: 'Junk Files',
        style: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w500,
          fontSize: labFont,
          color: textColor, // ✅ also theme-aware
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width * 0.8);

    final totalHeight = numberPainter.height + labelPainter.height;
    final centerY = (size.height - totalHeight) / 2;

    numberPainter.paint(
      canvas,
      Offset((size.width - numberPainter.width) / 2, centerY),
    );

    labelPainter.paint(
      canvas,
      Offset(
        (size.width - labelPainter.width) / 2,
        centerY + numberPainter.height,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant JunkChartPainter oldDelegate) => true;
}

/// ─────────────────────────────────────────────────────────────────────────────
/// 2. Widget – matches chart width to "Phone Cleaner" text & positions below it
/// ─────────────────────────────────────────────────────────────────────────────
class JunkChart extends StatelessWidget {
  final List<double> segmentValues;
  final List<Color> segmentColors;
  final double totalJunkSize;

  const JunkChart({
    Key? key,
    required this.segmentValues,
    required this.segmentColors,
    required this.totalJunkSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // ✅ Theme-aware colors
    final baseColor = isDarkMode
        ? Colors.white        // White arc in dark mode
        : const Color(0xFFE7EEF2);

    final textColor = isDarkMode
        ? Colors.white        // White text in dark mode
        : Colors.black;       // Black text in light mode

    final titleFontSize = screen.width * (22 / 375);
    final textWidth = _estimateTextWidth(
      "Phone Cleaner",
      TextStyle(
        fontSize: titleFontSize,
        fontFamily: 'FunnelDisplay',
        fontWeight: FontWeight.w500,
      ),
    );

    final chartSize = textWidth * 1.2;
    final topMargin = screen.height * 0.025;

    return Padding(
      padding: EdgeInsets.only(top: topMargin),
      child: SizedBox(
        width: chartSize,
        height: chartSize,
        child: CustomPaint(
          painter: JunkChartPainter(
            segmentValues: segmentValues,
            segmentColors: segmentColors,
            totalJunkSize: totalJunkSize,
            baseColor: baseColor,
            textColor: textColor, // ✅ now also pass textColor
          ),
        ),
      ),
    );
  }

  double _estimateTextWidth(String text, TextStyle style) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    return tp.width;
  }
}
