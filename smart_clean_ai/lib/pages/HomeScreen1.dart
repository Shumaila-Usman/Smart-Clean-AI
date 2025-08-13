import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cleaner/pages/Screen14.dart';
import 'package:cleaner/pages/Screen13.dart';
import 'package:flutter/services.dart';
import 'HomeScreen2.dart';
import 'Setting.dart';
import 'package:cleaner/widgets/Bottom_nav_bar.dart';
import 'package:cleaner/widgets/FeatureCards.dart' as cards;

class CleanupDashboard extends StatefulWidget {
  const CleanupDashboard({super.key});

  @override
  State<CleanupDashboard> createState() => _CleanupDashboardState();
}

class _CleanupDashboardState extends State<CleanupDashboard> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // ✅ Detect current theme
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // ✅ Background & text colors
    final backgroundColor = isDarkMode
        ? Theme.of(context).scaffoldBackgroundColor // dark theme stays same
        : Theme.of(context).scaffoldBackgroundColor; // will use lightTheme.bg

    final primaryTextColor = isDarkMode
        ? Colors.white
        : Theme.of(context).textTheme.bodyLarge!.color ?? Colors.black;

    final secondaryTextColor = isDarkMode
        ? const Color(0xFF8E8E8E)
        : Theme.of(context).textTheme.bodyMedium!.color ?? const Color(0xFF2B2B2B);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: backgroundColor, // ✅ matches page background

        // ✅ Android: opposite icon colors
        statusBarIconBrightness:
        isDarkMode ? Brightness.light : Brightness.dark,

        // ✅ iOS: opposite icon colors (note iOS uses *inverse* logic)
        statusBarBrightness:
        isDarkMode ? Brightness.dark : Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
            child: Column(
              children: [
                SizedBox(height: screenHeight * 0.02),

                // ── header ───────────────────────────────────────────────
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.only(top: screenHeight * 0.035),
                      child: Text(
                        'Phone Cleaner',
                        style: TextStyle(
                          fontFamily: 'FunnelDisplay',
                          fontWeight: FontWeight.w500,
                          fontSize: screenWidth * (22 / 375),
                          color: primaryTextColor, // ✅ Theme-aware
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.005),

                // ── rotating gauge + stats ────────────────────────────────
                Padding(
                  padding: EdgeInsets.only(top: screenHeight * 0.015),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(right: screenWidth * 0.03),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // ✅ Rotating gauge background
                            Transform.rotate(
                              angle: pi * 2,
                              child: SizedBox(
                                width: screenWidth * 0.55,
                                height: screenWidth * 0.55,
                                child: Image.asset(
                                  'assets/images/Group 15.webp',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),

                            // ✅ Centered text replacing Group 1597883266.png
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "312",
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 23,
                                        height: 1.0,
                                        color: primaryTextColor, // ✅ adapt
                                      ),
                                    ),
                                    const SizedBox(width: 2),
                                    Transform.translate(
                                      offset: const Offset(0, -4),
                                      child: Text(
                                        "MBs",
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontWeight: FontWeight.w700,
                                          fontSize: 9,
                                          height: 1.0,
                                          color: secondaryTextColor, // ✅ adapt
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Junk Files",
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    height: 1.0,
                                    color: secondaryTextColor, // ✅ adapt
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: screenWidth * 0.09),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildStatItem(
                              context,
                              screenWidth,
                              '77%',
                              'Memory Used',
                              const Color(0xFF0BA7FF),
                              primaryTextColor,
                              secondaryTextColor,
                            ),
                            SizedBox(height: screenHeight * 0.015),
                            _buildStatItem(
                              context,
                              screenWidth,
                              '85%',
                              'Storage Used',
                              const Color(0xFFFFB800),
                              primaryTextColor,
                              secondaryTextColor,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // ── clean up button ─────────────────────────────────────────
                SizedBox(height: screenHeight * 0.015),

                Center(
                  child: IntrinsicWidth(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  FilesCheckDashboard(junkSize: 3.12),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDarkMode
                              ? const Color(0xFFFFFFFF) // white button in dark
                              : Theme.of(context).colorScheme.primary, // ✅ primary blue in light
                          padding: const EdgeInsets.symmetric(horizontal: 35),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(170),
                          ),
                          elevation: 0,
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            'Clean Up',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                              fontSize: screenWidth * 0.04,
                              height: 1.0,
                              color: isDarkMode
                                  ? const Color(0xFF4A5155) // same as original
                                  : Colors.white, // ✅ white text on blue in light mode
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // ── feature grid ──────────────────────────────────────────
                SizedBox(height: screenHeight * 0.025),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final bool wide = screenWidth > 600;
                      final int crossAxisCount = wide ? 3 : 2;
                      final double ratio = wide ? 1.8 : 1.35;

                      return GridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: screenHeight * 0.015,
                        crossAxisSpacing: screenWidth * 0.025,
                        childAspectRatio: ratio,
                        children: [
                          cards.FeatureCard(
                            title: 'Large Files',
                            subtitle: 'Clean Up Large Files',
                            imageAsset: 'assets/images/folder-icon.webp',
                            background: isDarkMode
                                ? const Color.fromRGBO(255, 255, 255, 0.05)
                                : const Color.fromRGBO(209, 238, 255, 1),
                            iconBackground: const Color(0xFF4F83E9),
                            iconGradient: const LinearGradient(
                              colors: [Color(0xFF9CDBFF), Color(0xFF02A4FF)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            titleColor: primaryTextColor,
                            subtitleColor: isDarkMode
                                ? const Color(0xFF8E8E8E)  // ✅ same as current dark mode
                                : Theme.of(context).textTheme.bodyMedium?.color ?? const Color(0xFF2B2B2B), // ✅ light mode secondary
                          ),

                          cards.FeatureCard(
                            title: 'Images',
                            subtitle: 'Clean Up Images',
                            imageAsset: 'assets/images/image-icon.webp',
                            background: isDarkMode
                                ? const Color.fromRGBO(255, 255, 255, 0.05)
                                : const Color.fromRGBO(255, 238, 178, 1),
                            iconBackground: const Color(0x83E900),
                            iconGradient: const LinearGradient(
                              colors: [Color(0xFFFFE073), Color(0xFFF08200)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            titleColor: primaryTextColor,
                            subtitleColor: isDarkMode
                                ? const Color(0xFF8E8E8E)
                                : Theme.of(context).textTheme.bodyMedium?.color ?? const Color(0xFF2B2B2B),
                          ),

                          cards.FeatureCard(
                            title: 'Clean Up',
                            subtitle: 'Clean Up Now',
                            imageAsset: 'assets/images/brush.webp',
                            background: isDarkMode
                                ? const Color.fromRGBO(255, 255, 255, 0.05)
                                : const Color.fromRGBO(206, 255, 232, 1),
                            iconBackground: const Color(0x94EFC2),
                            iconGradient: const LinearGradient(
                              colors: [Color(0xFF89FFC6), Color(0xFF00CE2D)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            titleColor: primaryTextColor,
                            subtitleColor: isDarkMode
                                ? const Color(0xFF8E8E8E)
                                : Theme.of(context).textTheme.bodyMedium?.color ?? const Color(0xFF2B2B2B),
                          ),

                          cards.FeatureCard(
                            title: 'Social App',
                            subtitle: 'Clean Up App Data',
                            imageAsset: 'assets/images/grid (1).webp',
                            background: isDarkMode
                                ? const Color.fromRGBO(255, 255, 255, 0.05)
                                : const Color.fromRGBO(239, 235, 255, 1),
                            iconBackground: const Color(0xBCA8F8),
                            iconGradient: const LinearGradient(
                              colors: [Color(0xFFA792FF), Color(0xFF5B33FE)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            titleColor: primaryTextColor,
                            subtitleColor: isDarkMode
                                ? const Color(0xFF8E8E8E)
                                : Theme.of(context).textTheme.bodyMedium?.color ?? const Color(0xFF2B2B2B),
                          ),

                        ],
                      );

                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        //bottomNavigationBar: const CustomBottomNav(currentIndex: 0),
      ),
    );
  }

  /// ✅ Theme-aware stat item
  Widget _buildStatItem(
      BuildContext context,
      double screenWidth,
      String value,
      String label,
      Color color,
      Color primaryText,
      Color secondaryText,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                fontSize: screenWidth * 0.040,
                height: 1.0,
                color: primaryText, // ✅ adapt
              ),
            ),
            const SizedBox(width: 8),
            Container(width: 15, height: 15, color: color),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.right,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
            fontSize: screenWidth * 0.030,
            height: 1.0,
            color: secondaryText, // ✅ adapt
          ),
        ),
      ],
    );
  }
}
