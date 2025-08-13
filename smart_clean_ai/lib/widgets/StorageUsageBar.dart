// lib/widgets/storage_usage_bar.dart
import 'package:flutter/material.dart';

class StorageUsageBar extends StatelessWidget {
  const StorageUsageBar({
    super.key,
    required this.totalGB,
    required this.categoryUsagesGB,
    required this.categoryColors,

    // Extra (unnamed) blocks, optional
    this.extraSegmentGB = const <double>[],
    this.extraSegmentColors = const <Color>[], // match length above

    this.barHeight = 12,        // baseline size @ 375 px width
    this.captionStyle,
    this.legendSpacing = 16,    // baseline gap @ 375 px width
  })  : assert(categoryUsagesGB.length == categoryColors.length,
  'Provide a colour for every category'),
        assert(extraSegmentGB.length == extraSegmentColors.length,
        'Provide a colour for every extra segment');

  // ────────────── public API ───────────────────────────────
  final double totalGB;

  /// Legend‑visible categories
  final Map<String, double> categoryUsagesGB;
  final Map<String, Color>  categoryColors;

  /// Hidden colour blocks that appear in the bar but NOT the legend
  final List<double> extraSegmentGB;
  final List<Color>  extraSegmentColors;

  /// Baseline dimensions (will be scaled)
  final double     barHeight;
  final TextStyle? captionStyle;
  final double     legendSpacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Design reference width is 375 px → derive scale factor
        final double scale = (constraints.maxWidth / 375).clamp(0.75, 1.6);

        // Mathematically derive usage
        final double usedMainGB  = categoryUsagesGB.values.fold(0, (a, b) => a + b);
        final double usedExtraGB = extraSegmentGB.fold(0, (a, b) => a + b);
        final double usedGB      = usedMainGB + usedExtraGB;
        final double freeGB      = (totalGB - usedGB).clamp(0, totalGB);

        // Scaled dimensions
        final double effectiveBarHeight = barHeight * scale;
        final double dotSize            = 8.85 * scale;  // ← spec: 8.85 px baseline
        final double gapAfterCaption    = 8  * scale;
        final double gapAfterBar        = 12 * scale;
        final double effectiveLegendSpacing = legendSpacing * scale;

        // Caption style (not used for legend text)
        final TextStyle defaultCaption = Theme.of(context)
            .textTheme
            .bodySmall!
            .copyWith(fontWeight: FontWeight.w600, fontSize: 12 * scale);
        final TextStyle appliedCaption =
        (captionStyle ?? defaultCaption).copyWith(
          fontSize:
          (captionStyle?.fontSize ?? defaultCaption.fontSize)! * scale,
        );

        // ── coloured bar segments ──────────────────────────────
        final List<Widget> segments = [
          // legend‑visible parts
          ...categoryUsagesGB.entries.map((e) {
            final flex =
            ((e.value / totalGB) * 1000).round().clamp(1, 1000);
            return Flexible(
              flex: flex,
              child: Container(color: categoryColors[e.key]),
            );
          }),

          // hidden, unnamed parts
          ...List.generate(extraSegmentGB.length, (i) {
            final flex =
            ((extraSegmentGB[i] / totalGB) * 1000).round().clamp(1, 1000);
            return Flexible(
              flex: flex,
              child: Container(color: extraSegmentColors[i]),
            );
          }),
        ];

        // free (grey) tail if needed
        if (freeGB > 0) {
          final flex = ((freeGB / totalGB) * 1000).round().clamp(1, 1000);
          segments.add(
            Flexible(
              flex: flex,
              child: Container(color: const Color(0xFFE7EEF2)),
            ),
          );
        }

        // ── legend items (only named categories) ──────────────
        final legendItems = categoryUsagesGB.keys.map((name) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // colour dot
              Container(
                width:  dotSize,
                height: dotSize,
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(shape: BoxShape.circle),
                child: ColoredBox(color: categoryColors[name]!),
              ),
              SizedBox(width: 4 * scale),

              // label – min 22 px wide, but can grow so text isn't cut
              ConstrainedBox(
                constraints: BoxConstraints(minWidth: 22 * scale),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    name,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w500,
                      fontSize: 8.85 * scale,
                      height: 1.0,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
            ],
          );
        }).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // usage bar
            SizedBox(
              width: constraints.maxWidth * (294 / 375),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2 * scale),
                child: SizedBox(
                  height: effectiveBarHeight,
                  child: Row(children: segments),
                ),
              ),
            ),
            SizedBox(height: gapAfterBar),

            // legend row – 12 px horizontal padding & 14 px item gap (both responsive)
            // legend row – just a small right‑shift
            Padding(
              // old: EdgeInsets.symmetric(horizontal: 12 * scale)
              padding: EdgeInsets.fromLTRB(
                55 * scale,  // ← left inset 8 px more than before (12 → 20)
                0,
                12 * scale, // keep the original right inset
                0,
              ),
              child: Wrap(
                spacing: 14 * scale,          // 14 px gap stays the same
                children: legendItems,
              ),
            ),


          ],
        );
      },
    );
  }
}
