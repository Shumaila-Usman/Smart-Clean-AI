import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cleaner/pages/Screen14.dart';
import 'package:cleaner/pages/Screen13.dart';
import 'package:flutter/services.dart';
import '../widgets/JunkChartPainter.dart';
import '../widgets/StorageUsageBar.dart';
import 'JunkPhotos.dart';
import 'LargeFiles.dart';
import 'Setting.dart';
import 'package:cleaner/widgets/Bottom_nav_bar.dart';
import 'package:cleaner/widgets/FeatureCards.dart' as cards;
import 'package:confetti/confetti.dart';
import 'package:lottie/lottie.dart';

class FilesCheckDashboard extends StatefulWidget {
  final double junkSize;
  final bool showConfetti;                  // ← NEW

  const FilesCheckDashboard({
    super.key,
    required this.junkSize,
    this.showConfetti = false,              // ← NEW (defaults to off)
  });

  @override
  State<FilesCheckDashboard> createState() => _CleanupDashboardState();
}


class _CleanupDashboardState extends State<FilesCheckDashboard> with SingleTickerProviderStateMixin  {
  final double totalGB = 256;
  bool _junkCleared = false;
  late final AnimationController _lottieCtrl;
  final Map<String, double> categoryUsagesGB = {
    'Apps': 70,
    'OS': 48,
    'Media': 22,
    'System': 16,
  };
  final Map<String, String> statPercentages = {
    'Junk Files': '5%',
    'Large Files': '7%',
    'Photos': '3%',
    'Unused Apps': '3%',
  };

  late final double usedGB =
  categoryUsagesGB.values.fold<double>(0, (a, b) => a + b);
  bool _showLottie = false;

  @override
  void initState() {
    super.initState();

    _lottieCtrl = AnimationController(vsync: this);  // no duration yet

    if (widget.showConfetti) {
      _showLottie = true;
/*
      Future.delayed(const Duration(seconds: 6), () {
        if (mounted) setState(() => _showLottie = false);
      });*/
    }
  }

  @override
  void dispose() {
    _lottieCtrl.dispose();          //  ← NEW
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    // ✅ Match status bar color with the Scaffold background
    final backgroundColor = isDarkMode
        ? const Color.fromRGBO(18, 18, 18, 1)
        : const Color(0xFFFFFFFF);

    final overlayStyle = SystemUiOverlayStyle(
      statusBarColor: backgroundColor,
      statusBarIconBrightness: isDarkMode ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDarkMode ? Brightness.dark : Brightness.light,
    );

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final textColor = isDarkMode ? Colors.white : Colors.black;

    // Dark mode card backgrounds
    final darkBorderColor = const Color.fromRGBO(103, 80, 164, 0.08);
    final darkBgLargeFiles = const Color.fromRGBO(27, 40, 48, 1);
    final darkBgImages = const Color.fromRGBO(48, 40, 14, 1);
    final darkBgCleanUp = const Color.fromRGBO(15, 54, 35, 1);
    final darkBgSocialApp = const Color.fromRGBO(29, 20, 63, 1);

    const double lottieScale = 0.7;

    // Measure text width for gauge
    final textPainter = TextPainter(
      text: TextSpan(
        text: 'Phone Cleaner',
        style: TextStyle(
          fontFamily: 'FunnelDisplay',
          fontWeight: FontWeight.w500,
          fontSize: screenWidth * (22 / 375),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final textWidth = textPainter.width;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle, // ✅ apply overlay style
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
            child: Column(
              children: [
                SizedBox(height: screenHeight * 0.02),

                // ── header ──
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
                          color: textColor,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.009),

                // ── rotating gauge + stats ──
                Padding(
                  padding: EdgeInsets.only(top: screenHeight * 0.007),
                  child: Row(
                    children: [
                      Padding(
                          padding: EdgeInsets.only(right: screenWidth * 0.03),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              /* ① Junk gauge */
                              SizedBox(
                                width: textWidth,
                                height: textWidth,
                                child: CustomPaint(
                                  painter:JunkChartPainter(
                                    segmentValues: [0.30, 0.08, 0.08, 0.08],
                                    segmentColors: const [
                                      Color(0xFFFF4C00),
                                      Color(0xFFFEB400),
                                      Color(0xFFFFCC03),
                                      Color(0xFFB0C415),
                                    ],
                                    totalJunkSize: widget.junkSize,

                                    // ✅ Pass theme-aware base color
                                    baseColor: isDarkMode
                                        ? const Color.fromRGBO(255, 255, 255, 1) // white in dark mode
                                        : const Color(0xFFE7EEF2),              // light gray in light mode

                                    // ✅ ALSO pass textColor to match theme
                                    textColor: isDarkMode
                                        ? Colors.white // White text in dark mode
                                        : Colors.black, // Black text in light mode
                                  ),

                                ),
                              ),

                              /* ② Lottie confetti (plays once, then disappears) */
                              if (_showLottie)
                                Positioned.fill(
                                  child: OverflowBox(
                                    maxWidth: screenWidth * lottieScale,      // narrower overflow area
                                    maxHeight: screenHeight,
                                    alignment: Alignment.bottomCenter,
                                    child: Transform.translate(
                                      offset: Offset(screenWidth * 0.25, screenHeight * 0.10),
                                      child: Transform.rotate(
                                        angle: 2*pi,                             // rises upward
                                        child: Lottie.asset(
                                          'assets/animations/Animation - 1750155919631.json',
                                          width: screenWidth * lottieScale,    // narrower width
                                          fit: BoxFit.cover,
                                          repeat: false,
                                          controller: _lottieCtrl,
                                          onLoaded: (composition) {
                                            _lottieCtrl.duration = composition.duration * 2;

                                            // Listen FIRST
                                            _lottieCtrl.addStatusListener((status) {
                                              if (status == AnimationStatus.completed) {
                                                setState(() {
                                                  statPercentages['Junk Files'] = '0%';
                                                  _junkCleared = true;
                                                  _showLottie = false;        // hide after it really ends
                                                });
                                              }
                                            });

                                            _lottieCtrl.forward();            // THEN start
                                          },


                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          )
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: screenWidth * 0.09),
                        child: Column(
                          children: [
                            // ── first row of stats ────────────────────────────────
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildStatItem(
                                  screenWidth,
                                  statPercentages['Junk Files'] ?? '0%',
                                  'Junk Files',
                                  const Color(0xFFFF4C00),
                                  imageAsset: _junkCleared ? 'assets/images/check.webp' : null,
                                  imageScale: 1.4,      // ← 40 % larger (adjust to taste)
                                ),

                                SizedBox(width: screenWidth * (40 / 375)),
                                _buildStatItem(
                                  screenWidth,
                                  statPercentages['Large Files'] ?? '0%',
                                  'Large Files',
                                  const Color(0xFFFFB800),
                                ),

                              ],
                            ),
                            SizedBox(height: screenHeight * 0.03),

                            // ── second row of stats ───────────────────────────────
                            // ── second row ───────────────────────────────────────
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // 1️⃣ small spacer that nudges ONLY the first block
                                SizedBox(width: screenWidth * (10 / 375)),    // ≈ 6 px on the 375 px artboard

                                // 2️⃣ first stat block (“Photos”)
                                _buildStatItem(
                                  screenWidth,
                                  statPercentages['Photos'] ?? '0%',
                                  'Photos',
                                  const Color(0xFFFFCC03),
                                ),
                                SizedBox(width: screenWidth * ((40 - 12) / 375)),
                                _buildStatItem(
                                  screenWidth,
                                  statPercentages['Unused Apps'] ?? '0%',
                                  'Unused Apps',
                                  const Color(0xFFB0C415),
                                ),

                              ],
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ),

                // ── STORAGE HEADER + BAR ──────────────────────────────
                SizedBox(height: screenHeight * 0.02),
                // ── captions under the StorageUsageBar ───────────────
                Row(
                  children: [
                    // “Total Storage” – pushed a little to the right
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: EdgeInsets.only(right: screenWidth * 0.125), // tweak gap here
                          child: Text(
                            'Total Storage',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                              fontSize: screenWidth * (11.8 / 375),
                              height: 1,
                              color: textColor,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // “156 GB of 256 GB Used” – pulled a little to the left
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Transform.translate(          // shifts paint, not layout size
                          offset: Offset(-screenWidth * 0.12, 0),   // ← move 4 % of width
                          child: Text(
                            '${usedGB.toStringAsFixed(0)}GB of '
                                '${totalGB.toStringAsFixed(0)}GB Used',
                            textAlign: TextAlign.right,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                              fontSize: screenWidth * (11.8 / 375),
                              height: 1,
                              color: textColor,
                            ),
                          ),
                        ),
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 12),
                StorageUsageBar(
                  totalGB: 256,
                  categoryUsagesGB: const {
                    'Apps'  : 65.06,   // reddish‑orange
                    'OS'    : 67.94,   // orange
                    'Media' : 45.0,    // yellow
                    'System data': 0.0,     // no space in bar, just legend dot
                  },
                  categoryColors: const {
                    'Apps'  : Color(0xFFFF4C00),
                    'OS'    : Color(0xFFFEB400),
                    'Media' : Color(0xFFFFCC03),
                    'System data': Color(0xFFD9DFE3), // dot color only
                  },
                  extraSegmentGB: const [
                    8.0, // teal-green
                    7.0, // dark teal
                    6.0, // cyan
                    9.0, // former System green
                  ],
                  extraSegmentColors: const [
                    Color.fromRGBO(44, 203, 85, 1.0),
                    Color.fromRGBO(2, 200, 190, 1.0),
                    Color.fromRGBO(64, 171, 197, 1.0),
                    Color(0xFF02C8BE), // green previously used for System
                  ],
                ),



                // ── scan button ───────────────────────────────────────
                SizedBox(height: screenHeight * 0.025),
                // ── clean up button ─────────────────────────────────────
                SizedBox(
                  height: screenHeight * (44 / 844), // ✅ Keep height consistent
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CleanerScanPage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(2, 164, 255, 1),
                      // ✅ Keep a minimum horizontal padding but not too large
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.08,
                        vertical: screenHeight * (12 / 844),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown, // ✅ Prevents text clipping
                      child: Text(
                        'Clean Up',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          fontSize: screenWidth * 0.04, // ✅ Adaptive font size
                          height: 1.0,
                          letterSpacing: 0,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),


                // ── feature grid ───────────────────────────────────────
                SizedBox(height: screenHeight * 0.025),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final bool   wide          = screenWidth > 600;
                      final int    crossAxisCount = wide ? 3 : 2;
                      final double ratio          = wide ? 1.8 : 1.35;

                      return GridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: screenHeight * 0.015,
                        crossAxisSpacing: screenWidth  * 0.025,
                        childAspectRatio: ratio,
                        children: [

                          // ── LARGE FILES card ────────────────────────────────────────
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const MediaCompression()),
                            ),
                            child: Container(
                              decoration: isDarkMode
                                  ? BoxDecoration(
                                color: darkBgLargeFiles,
                                border: Border.all(color: darkBorderColor, width: 1),
                                borderRadius: BorderRadius.circular(15),
                              )
                                  : null, // keep default in light mode
                              child: cards.FeatureCard(
                                title: 'Large Files',
                                subtitle: '2.4 GB ready to clean',
                                imageAsset: 'assets/images/folder-icon.webp',
                                background: isDarkMode
                                    ? darkBgLargeFiles
                                    : const Color.fromRGBO(209, 238, 255, 1.0),
                                iconBackground: const Color(0xFF4F83E9),
                                iconGradient: const LinearGradient(
                                  colors: [Color(0xFF9CDBFF), Color(0xFF02A4FF)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                titleColor: isDarkMode ? Colors.white : const Color(0xFF2B2B2B),
                                subtitleColor: isDarkMode ? Colors.white70 : const Color(0xFF484848),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const MediaCompression()),
                                ),
                              ),
                            ),
                          ),

                          // ── IMAGES card ─────────────────────────────────────────────
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const JunkPhotos()),
                            ),
                            child: Container(
                              decoration: isDarkMode
                                  ? BoxDecoration(
                                color: darkBgImages,
                                border: Border.all(color: darkBorderColor, width: 1),
                                borderRadius: BorderRadius.circular(15),
                              )
                                  : null,
                              child: cards.FeatureCard(
                                title: 'Images',
                                subtitle: '985 junk photos found',
                                imageAsset: 'assets/images/image-icon.webp',
                                background: isDarkMode
                                    ? darkBgImages
                                    : const Color.fromRGBO(255, 238, 178, 1.0),
                                iconBackground: const Color(0x83E900),
                                iconGradient: const LinearGradient(
                                  colors: [Color(0xFFFFE073), Color(0xFFF08200)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                titleColor: isDarkMode ? Colors.white : const Color(0xFF2B2B2B),
                                subtitleColor: isDarkMode ? Colors.white70 : const Color(0xFF484848),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const JunkPhotos()),
                                ),
                              ),
                            ),
                          ),

                          // ── CLEAN UP card ───────────────────────────────────────────
                          Container(
                            decoration: isDarkMode
                                ? BoxDecoration(
                              color: darkBgCleanUp,
                              border: Border.all(color: darkBorderColor, width: 1),
                              borderRadius: BorderRadius.circular(15),
                            )
                                : null,
                            child: cards.FeatureCard(
                              title: 'Clean Up',
                              subtitle: 'Clean Up Files',
                              imageAsset: 'assets/images/brush.webp',
                              background: isDarkMode
                                  ? darkBgCleanUp
                                  : const Color.fromRGBO(206, 255, 232, 1.0),
                              iconBackground: const Color(0x94EFC2),
                              iconGradient: const LinearGradient(
                                colors: [Color(0xFF89FFC6), Color(0xFF00CE2D)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              titleColor: isDarkMode ? Colors.white : const Color(0xFF2B2B2B),
                              subtitleColor: isDarkMode ? Colors.white70 : const Color(0xFF484848),
                            ),
                          ),

                          // ── SOCIAL APP card ─────────────────────────────────────────
                          Container(
                            decoration: isDarkMode
                                ? BoxDecoration(
                              color: darkBgSocialApp,
                              border: Border.all(color: darkBorderColor, width: 1),
                              borderRadius: BorderRadius.circular(15),
                            )
                                : null,
                            child: cards.FeatureCard(
                              title: 'Social App',
                              subtitle: '1 Year since last used',
                              imageAsset: 'assets/images/grid (1).webp',
                              background: isDarkMode
                                  ? darkBgSocialApp
                                  : const Color.fromRGBO(239, 235, 255, 1.0),
                              iconBackground: const Color(0xBCA8F8),
                              iconGradient: const LinearGradient(
                                colors: [Color(0xFFA792FF), Color(0xFF5B33FE)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              titleColor: isDarkMode ? Colors.white : const Color(0xFF2B2B2B),
                              subtitleColor: isDarkMode ? Colors.white70 : const Color(0xFF484848),
                            ),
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
  Widget _buildStatItem(
      double screenWidth,
      String value,
      String label,
      Color  color, {
        String? imageAsset,              // already there
        double imageScale = 1.0,         // ← NEW (defaults to 1 = no change)
      }) {
    final double s = screenWidth / 375;

    final double squareSide = 8.85 * s;     // baseline box
    final double gap        = 6.0  * s;
    final double labelMaxW  = 76.0 * s;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(value,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 11.8 * s,
                )),
            SizedBox(width: gap),

            // ① choose between coloured square or scaled image
            if (imageAsset == null)
              Container(
                width: squareSide,
                height: squareSide,
                color: color,
              )
            else
              Transform.scale(
                scale: imageScale,           // only affects the image
                child: Image.asset(
                  imageAsset,
                  width: squareSide,
                  height: squareSide,
                  fit: BoxFit.contain,
                ),
              ),
          ],
        ),

        SizedBox(height: gap),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: labelMaxW),
          child: Text(label,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                fontSize: 8.85 * s,
              )),
        ),
      ],
    );
  }
}
