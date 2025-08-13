import 'package:flutter/material.dart';
import '../pages/Screen16.dart';   // CleaningPage

/*─────────────────────────────────────────*/
/*         CLEANER WHITE SECTION           */
/*─────────────────────────────────────────*/

class CleanerWhiteSection extends StatelessWidget {
  const CleanerWhiteSection({
    super.key,
    required this.isScanning,
    required this.rotationController,
    required this.onActionPressed,
    required this.isRedBackground,
    required this.onNavigateToCleaningPage,
    this.showRowBackground = true,
    this.showBanner = true,
    this.showRight = true,
    this.buttonExtraBottom = 0,
    this.headerText,
    this.rows,
    this.fullScreenWhite = false,
  });

  final bool showRowBackground;
  final bool showBanner;
  final bool showRight;
  final double buttonExtraBottom;
  final String? headerText;
  final List<FileRow>? rows;
  final bool fullScreenWhite; // NEW

  final bool isScanning;
  final AnimationController? rotationController;
  final VoidCallback onActionPressed;
  final bool isRedBackground;
  final VoidCallback onNavigateToCleaningPage;

  static const double _kBodyEstimate = 580; // px

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery
        .of(context)
        .size
        .width;
    final h = MediaQuery
        .of(context)
        .size
        .height;
    final sb = MediaQuery
        .of(context)
        .padding
        .bottom;

    /* 1 ── rows to show (fallback to defaults) */
    final rowsToShow = rows ?? [
      FileRow(
        title: 'Remaining Files',
        iconPath: 'assets/images/clf.webp',
        sizeText: '20 MB',
        dotColor: const Color(0xFF4F83E9),
        fullScreenWhite: fullScreenWhite,
        isScanning: isScanning,
        showBackground: showRowBackground,
      ),
      FileRow(
        title: 'Advertisement Files',
        iconPath: 'assets/images/Vector-ad.webp',
        sizeText: '50 MB',
        dotColor: const Color(0xFF4F83E9),
        fullScreenWhite: fullScreenWhite,
        isScanning: isScanning,
        showBackground: showRowBackground,
      ),
      FileRow(
        title: 'Outdated APK Files',
        iconPath: 'assets/images/fi_11927532.webp',
        sizeText: '10 MB',
        dotColor: Colors.lightBlueAccent,
        fullScreenWhite: fullScreenWhite,
        isScanning: isScanning,
        showSpinner: true,
        rotationController: rotationController,
        showBackground: showRowBackground,
      ),
      FileRow(
        title: 'Cached Files',
        iconPath: 'assets/images/fi_5137857.webp',
        sizeText: '20 MB',
        dotColor: const Color(0xFF39BDE2),
        fullScreenWhite: fullScreenWhite,
        isScanning: isScanning,
        showBackground: showRowBackground,
      ),
    ];

    /* 2 ── build sheet */
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.background, // ✅ Now theme-based
        borderRadius: fullScreenWhite
            ? null
            : const BorderRadius.vertical(top: Radius.circular(45)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final body = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              /* 2‑A header + rows */
              Padding(
                padding: EdgeInsets.fromLTRB(w * 0.05, h * 0.06, w * 0.05, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // 🔺 Full-screen header (with back arrow)
                    if (fullScreenWhite && headerText != null) ...[
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: const Icon(Icons.arrow_back, size: 24),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Unused Apps',
                            style: TextStyle(
                              fontFamily: 'FunnelDisplay',
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              height: 1.0,
                              letterSpacing: 0.0,
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? Theme.of(context).textTheme.bodyLarge!.color // ✅ white in dark mode
                                  : const Color(0xFF2B2B2B), // ✅ dark grey in light
                            ),
                          )

                        ],
                      ),
                      SizedBox(height: h * 0.025),
                    ],

                    if (!fullScreenWhite && headerText != null) ...[
                      const SizedBox(height: 2),
                      Center(
                        child: Text(
                          'Unused Apps',
                          style: TextStyle(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 1.0,
                            letterSpacing: 0.0,
                            color: Theme.of(context).brightness == Brightness.dark
                                ? Theme.of(context).textTheme.bodyLarge!.color // ✅ White in dark mode
                                : const Color(0xFF2B2B2B), // ✅ Grey in light mode
                          ),
                        ),
                      ),
                      SizedBox(height: h * 0.012),
                    ],

                    for (int i = 0; i < rowsToShow.length; i++) ...[
                      rowsToShow[i],
                      if (i != rowsToShow.length - 1)
                        SizedBox(height: h * 0.015),
                    ],
                  ],
                ),
              ),

              /* 2‑B banner (optional) */
              if (showBanner) ...[
                SizedBox(height: h * 0.053),
                _bannerPlaceholder(context, w, h),
                SizedBox(height: h * 0.037),
              ],

              /* 2‑C action button */
              if (!fullScreenWhite)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                      w * 0.05, 0, w * 0.05, sb + h * 0.02),
                  child: Column(
                    children: [
                      SizedBox(height: buttonExtraBottom),
                      Center(child: _actionButton(context, w, h)),
                    ],
                  ),
                ),


            ],
          );

          return Stack(
            children: [
              // Body content (scrollable)
              constraints.maxHeight < _kBodyEstimate
                  ? SingleChildScrollView(
                  physics: const BouncingScrollPhysics(), child: body)
                  : body,

              // Bottom action button
              if (fullScreenWhite)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: sb + h * 0.03,
                  child: Center(
                    child: _actionButton(context, w, h),
                  ),
                ),
            ],
          );
        },
      ),

    );
  }
  Widget _bannerPlaceholder(BuildContext context, double w, double h) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final Color bannerBg = isDark ? const Color(0xFF202020) : const Color(0xFFF4F4F4);
    final Color bannerTextColor = const Color(0xFFC2C2C2); // same in both

    return SizedBox(
      width: double.infinity,
      height: h * (95 / 812),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: bannerBg,
          borderRadius: BorderRadius.circular(w * (12 / 375)),
        ),
        child: Center(
          child: Text(
            'Banner Ad Display',
            style: TextStyle(
              fontSize: w * (16 / 375),
              fontWeight: FontWeight.w500,
              color: bannerTextColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _actionButton(BuildContext ctx, double w, double h) {
    final bool isFullScreen = fullScreenWhite;
    final bool isRed = isRedBackground && !isFullScreen;

    // Text logic
    final String buttonText = isFullScreen
        ? 'Uninstall'
        : isScanning
        ? 'Clean Up'
        : 'Scanning...';

    // Icon should show only for blue background and not scanning
    final bool showIcon = !isFullScreen && !isRed && !isScanning;

    return GestureDetector(
      onTap: () =>
      isRed
          ? onNavigateToCleaningPage()
          : onActionPressed(),
      child: Container(
        width: 160,
        height: 44,
        decoration: BoxDecoration(
          color: isRed
              ? const Color(0xFFFF4C4C) // 🔴 Red button
              : const Color(0xFF02A4FF), // 🔵 Blue button
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!showIcon) ...[
              Image.asset(
                'assets/images/db.webp', // db icon for blue bg only
                width: 20,
                height: 20,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 10),
            ],
            Text(
              buttonText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 14,
                height: 26 / 14,
                // Line height
                letterSpacing: 0.0,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FileRow extends StatelessWidget {
  const FileRow({
    /* mandatory */
    required this.title,
    required this.iconPath,
    required this.sizeText,
    required this.dotColor,
    required this.isScanning,
    /* already‑existing optional */
    this.showSpinner       = false,
    this.rotationController,
    this.showBackground    = true,
    this.showRight         = true,
    /* NEW for selectable rows */
    this.selectable        = false,
    this.selected          = false,
    this.onTap,
    this.lastUsedText,
    this.showArrow         = false, this.fullScreenWhite=false,
  });
  final bool  selectable;
  /* behaviour flags */
  final bool  fullScreenWhite;     // NEW
  final bool  selected;       // NEW
  final bool  showBackground;
  final bool  showRight;
  final bool  showSpinner;
  final bool  showArrow;

  /* static data */
  final String title;
  final String iconPath;
  final String sizeText;
  final Color  dotColor;

  /* extra */
  final String?            lastUsedText;
  final VoidCallback?      onTap;
  final bool               isScanning;
  final AnimationController? rotationController;

  bool get _shouldApplyCustomStyle =>
      fullScreenWhite && selectable && selected;

  Color _getRowBackgroundColor(BuildContext context) {
    if (_shouldApplyCustomStyle) {
      return Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF222F36)
          : const Color(0xFFF5FADF);
    }

    if (!showBackground) return Colors.transparent;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? const Color(0xFF2F2929) : const Color(0xFFF5FAFD);
  }

  Color _getRowBorderColor(BuildContext context) {
    return const Color(0xFFEEF4F8); // same for both themes
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final Color textColor = Theme.of(context).textTheme.bodyLarge!.color!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    // ✅ Selection-specific background & border logic
    final bool isSelectedInFullWhite =
        fullScreenWhite && selectable && selected;

    final Color bgColor = isSelectedInFullWhite
        ? (isDark ? const Color(0xFF222F36) : const Color(0xFFF5FAFD))
        : (!showBackground
        ? Colors.transparent
        : (isDark ? const Color(0xFF2F2929) : const Color(0xFFF5FAFD)));

    final BoxBorder? border = isSelectedInFullWhite
        ? Border.all(color: const Color(0xFFEEF4F8), width: 1)
        : null;

    return GestureDetector(
      onTap: selectable ? onTap : null,
      child: Container(
        width: double.infinity,
        height: h * 0.06,
        padding: EdgeInsets.symmetric(horizontal: w * 0.035),
        decoration: BoxDecoration(
          color: selected
              ? (Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF222F36) // 🔵 dark mode selected bg
              : const Color(0xFFF5FAFD)) // 🔵 light mode selected bg
              : _getRowBackgroundColor(context), // default bg
          borderRadius: BorderRadius.circular(8),
          border: selected
              ? Border.all(
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFFEEF4F8) // 🔵 dark border
                : const Color(0xFFEEF4F8), // 🔵 light border
            width: 1,
          )
              : (_shouldApplyCustomStyle
              ? Border.all(color: _getRowBorderColor(context), width: 1)
              : null),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /* left */
            Row(
              children: [
                Image.asset(iconPath,
                    width: w * 0.065,
                    height: w * 0.065,
                    fit: BoxFit.contain),
                SizedBox(width: w * 0.025),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'FunnelDisplay',
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            /* right */
            _buildRightSide(w),
          ],
        ),
      ),
    );
  }


  Widget _buildRightSide(double w) {
    /* check‑box logic for selectable rows */
    if (selectable) {
      return Builder(
        builder: (context) {
          final theme = Theme.of(context);
          final isDark = theme.brightness == Brightness.dark;
          final Color lastUsedColor = isDark
              ? theme.textTheme.bodyLarge!.color!  // ✅ dark mode → primary text color
              : Colors.black;                     // ✅ light mode → black

          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (lastUsedText != null)
                Padding(
                  padding: EdgeInsets.only(right: w * 0.025),
                  child: Text(
                    lastUsedText!,
                    style: TextStyle(
                      fontFamily: 'FunnelDisplay',
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      height: 1.0,
                      letterSpacing: 0.0,
                      color: lastUsedColor, // ✅ theme-aware now
                    ),
                  ),
                ),
              Image.asset(
                selected
                    ? 'assets/images/Frame 108.webp'   // checked
                    : 'assets/images/Uncheck.webp',     // unchecked
                width: w * 0.06,
                height: w * 0.06,
              ),
            ],
          );
        },
      );
    }

    /* legacy logic for other screens */
    if (!showRight) return const SizedBox.shrink();
    if (!isScanning) {
      if (showSpinner && rotationController != null) {
        return SizedBox(
          width: w * 0.06, height: w * 0.06,
          child: RotationTransition(
            turns: rotationController!,
            child: Image.asset('assets/images/Ellipse 16.webp',
                fit: BoxFit.contain),
          ),
        );
      }
      if (title == 'Remaining Files' || title == 'Advertisement Files') {
        return Image.asset('assets/images/Frame 108.webp',
            width: w * 0.06, height: w * 0.06);
      }
      if (title == 'Cached Files') {
        return Container(
          width: w * 0.06, height: w * 0.06,
          decoration: const BoxDecoration(
              color: Color(0xFFEEF4F8), shape: BoxShape.circle),
        );
      }
    }
    return Image.asset('assets/images/Frame 108.webp',
        width: w * 0.06, height: w * 0.06);
  }

}