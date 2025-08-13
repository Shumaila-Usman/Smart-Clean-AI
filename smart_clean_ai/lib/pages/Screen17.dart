import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'HomeScreen2.dart';
import 'Screen16.dart'; // ✅ Import your CleaningPage

class SuccessfullyCleanedPage extends StatefulWidget {
  const SuccessfullyCleanedPage({Key? key}) : super(key: key);

  @override
  State<SuccessfullyCleanedPage> createState() => _SuccessfullyCleanedPageState();
}

class _SuccessfullyCleanedPageState extends State<SuccessfullyCleanedPage>
    with TickerProviderStateMixin {
  bool _showBottomAd = true;
  bool _showFeatureCards = false;

  late final AnimationController _cardsAnimationController;

  @override
  void initState() {
    super.initState();

    _cardsAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    // Reveal the feature cards after 3s
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        _showBottomAd = false;
        _showFeatureCards = true;
      });
      _cardsAnimationController.forward();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDarkMode
        ? Theme.of(context).scaffoldBackgroundColor
        : const Color(0xFF07A6FF);

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: backgroundColor,
        statusBarIconBrightness:
        isDarkMode ? Brightness.light : Brightness.dark,
        statusBarBrightness:
        isDarkMode ? Brightness.dark : Brightness.light,
      ),
    );
  }

  @override
  void dispose() {
    _cardsAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sw = size.width;
    final sh = size.height;

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor = isDarkMode
        ? Theme.of(context).scaffoldBackgroundColor // Dark theme background (#121212)
        : const Color(0xFF07A6FF); // Light mode blue background

    return WillPopScope(
      onWillPop: () async {
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;
        final currentStatusBarColor = isDarkMode
            ? Theme.of(context).scaffoldBackgroundColor
            : const Color(0xFF07A6FF);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => CleaningPage(
              cleanedSizeText: "1.12 GB", // ✅ or pass the actual cleaned size
              previousStatusBarColor: currentStatusBarColor,
              isPreviousDarkMode: isDarkMode,
            ),
          ),
        );
        return false; // prevent default pop
      },
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: SafeArea(
          child: Stack(
            children: [
              /// ── scrollable content ─────────────────────────────
              SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: _showBottomAd ? sh * 0.135 : sh * 0.02,
                ),
                child: Column(
                  children: [
                    // 🔸 badge + heading
                    AnimatedPadding(
                      duration: const Duration(milliseconds: 500),
                      padding: EdgeInsets.only(
                        top: _showFeatureCards ? sh * 0.015 : sh * 0.05,
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/badge.webp',
                            width: sw * 0.4,
                            height: sw * 0.4,
                          ),
                          SizedBox(height: sh * 0.01),
                          Text(
                            'Successfully\nCleaned',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'FunnelDisplay',
                              fontWeight: FontWeight.w500,
                              fontSize: 24,
                              height: 1.0,
                              letterSpacing: 0.0,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: sh * 0.02),

                    // 🔸 feature cards block
                    AnimatedSlide(
                      offset:
                      _showFeatureCards ? Offset.zero : const Offset(0, 1),
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOut,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 500),
                        opacity: _showFeatureCards ? 1 : 0,
                        child: Column(
                          children: [
                            _buildFeatureCard(
                              context,
                              sw,
                              sh,
                              imagePath: 'assets/images/clf.webp',
                              title: 'Clean Large Files',
                              description:
                              "Clean your phone's large junk files to speed up your phone.",
                            ),
                            _buildFeatureCard(
                              context,
                              sw,
                              sh,
                              imagePath: 'assets/images/ci.webp',
                              title: 'Clean Images',
                              description:
                              "Clean your phone's temporary images to speed up\nyour phone.",
                            ),
                            SizedBox(height: sh * 0.02),
                            _adBanner(sw, sh, isDarkMode), // inline banner
                            SizedBox(height: sh * 0.02),
                            _buildFeatureCard(
                              context,
                              sw,
                              sh,
                              imagePath: 'assets/images/cad.webp',
                              title: 'Clean App Data',
                              description:
                              "Clean your phone's apps data to speed up your\nphone.",
                            ),
                            _buildFeatureCard(
                              context,
                              sw,
                              sh,
                              imagePath: 'assets/images/cn.webp',
                              title: 'Clean Notification',
                              description:
                              "Clean your phone’s Notification data to speed up\nyour phone.",
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              /// ── pinned banner (visible only before cards appear) ──
              if (_showBottomAd)
                Align(
                  alignment: Alignment.bottomCenter,
                  child: _adBanner(sw, sh, isDarkMode),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// ✅ Dynamic banner for dark/light theme
  Widget _adBanner(double sw, double sh, bool isDarkMode) => Container(
    width: sw,
    height: sh * 0.115,
    color: isDarkMode
        ? const Color.fromRGBO(32, 32, 32, 1) // Dark banner background
        : const Color(0xFFF4F5F4), // Light mode background
    alignment: Alignment.center,
    child: Text(
      'Banner Ad Display',
      style: TextStyle(
        color: isDarkMode
            ? const Color.fromRGBO(194, 194, 194, 1) // Dark mode text
            : const Color(0xFFC2C2C2), // Light mode text
        fontSize: sw * 0.045,
        fontWeight: FontWeight.w500,
      ),
      textAlign: TextAlign.center,
    ),
  );

  /// ✅ Card builder with DARK/LIGHT theme awareness
  Widget _buildFeatureCard(
      BuildContext context,
      double sw,
      double sh, {
        required String imagePath,
        required String title,
        required String description,
      }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // Dark mode colors from theme
    final primaryTextColor = Theme.of(context).textTheme.bodyLarge!.color!;
    final secondaryTextColor = Theme.of(context).textTheme.bodyMedium!.color!;

    // Card background based on theme
    final cardBackgroundColor = isDarkMode
        ? const Color.fromRGBO(25, 31, 34, 1) // Dark mode card bg
        : const Color(0xFFE3F5FF); // Light mode card bg

    const refW = 375.0;
    final iconSize = (32 / refW) * sw;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: sw * 0.03,
        vertical: sh * 0.007,
      ),
      child: Container(
        padding: EdgeInsets.all(sw * 0.025),
        decoration: BoxDecoration(
          color: cardBackgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Top row (icon + button)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(imagePath, width: iconSize, height: iconSize),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FilesCheckDashboard(
                          junkSize: 1.12,
                          showConfetti: true,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(sw * (123 / 375), sw * (31 / 375)),
                    backgroundColor: const Color(0xFF07A6FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(sw * (60 / 375)),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Clean Up',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      fontSize: sw * (14 / 375),
                      height: 1.0,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: sh * 0.012),

            /// ✅ Title text uses PRIMARY text color from theme
            Text(
              title,
              style: TextStyle(
                fontFamily: 'FunnelDisplay',
                fontWeight: FontWeight.w500,
                fontSize: sw * (16 / 375),
                height: 1.0,
                color: isDarkMode ? primaryTextColor : const Color(0xFF2B2B2B),
              ),
            ),
            SizedBox(height: sh * 0.004),

            /// ✅ Description text uses SECONDARY text color from theme
            Text(
              description,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: sw * (12 / 375),
                height: 1.2,
                color:
                isDarkMode ? secondaryTextColor : const Color(0xFF484848),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
