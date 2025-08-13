import 'package:flutter/material.dart';

class FeatureCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String imageAsset;
  final Color background;
  final Color iconBackground;
  final Gradient? iconGradient;
  final Color? titleColor;
  final Color? subtitleColor;

  /// Callback fired when the card is tapped.
  /// Leave `null` to show the default SnackBar.
  final VoidCallback? onTap;

  const FeatureCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    required this.background,
    required this.iconBackground,
    this.iconGradient,
    this.titleColor,
    this.subtitleColor,
    this.onTap,
  });

  @override
  State<FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<FeatureCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      upperBound: 1.0,
      lowerBound: 0.94, // how much it shrinks on press
    )..forward();
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  // ────────── gesture helpers ──────────
  void _onTapDown(TapDownDetails _) => _controller.reverse();

  void _onTapUp(TapUpDetails _) {
    _controller.forward();
    // call parent callback (if any)
    if (widget.onTap != null) {
      widget.onTap!();
    } else {
      // fallback SnackBar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${widget.title} tapped')),
      );
    }
  }

  void _onTapCancel() => _controller.forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Make the card size proportional to the available width
    return LayoutBuilder(
      builder: (context, c) {
        final double cardWidth = c.maxWidth;
        final double cardHeight = cardWidth / 1.6;

        return GestureDetector(
          behavior: HitTestBehavior.opaque, // entire card is tappable
          onTapDown: _onTapDown,
          onTapUp: _onTapUp,
          onTapCancel: _onTapCancel,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              width: cardWidth,
              height: cardHeight,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: widget.background,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  // circular icon background
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: widget.iconGradient,
                      color: widget.iconGradient == null
                          ? widget.iconBackground
                          : null,
                    ),
                    child: Center(
                      child: Image.asset(
                        widget.imageAsset,
                        width: 24,
                        height: 24,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  // title + subtitle at the bottom
                  Positioned(
                    left: 0,
                    right: 10,
                    bottom: 0,
                    child: Builder(builder: (context) {
                      final double screenWidth =
                          MediaQuery.of(context).size.width;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.title,
                            style: TextStyle(
                              fontFamily: 'FunnelDisplay',
                              fontWeight: FontWeight.w700,
                              fontSize: screenWidth * 0.036,
                              height: 1.2,
                              color: widget.titleColor ?? Colors.white,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            widget.subtitle,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                              fontSize: screenWidth * 0.028,
                              height: 1.0,
                              color: widget.subtitleColor ??
                                  const Color(0xFF8E8E8E),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
