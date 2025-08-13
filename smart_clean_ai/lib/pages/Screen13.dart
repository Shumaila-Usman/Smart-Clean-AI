// lib/pages/features_page.dart
import 'dart:async'; // 👈 added for Timer
import 'package:flutter/material.dart';

import 'package:cleaner/pages/ChargingAnimation.dart';
import 'package:cleaner/pages/EmailCleaner.dart';
import 'package:cleaner/pages/AppProtection.dart';
import 'package:cleaner/pages/Contacts.dart';
import 'package:cleaner/pages/IntruderSnap.dart';
import 'package:cleaner/pages/MediaRecovery.dart';
import 'package:cleaner/pages/Setting.dart';
import 'package:cleaner/pages/HomeScreen1.dart';
import 'package:cleaner/pages/Screen14.dart';
import 'package:flutter/services.dart';

import '../widgets/Bottom_nav_bar.dart';
import '../widgets/MedCompPopup.dart';
import 'ManageApps.dart';
import 'MediaCompression2.dart';
import 'LockScreen.dart';
import 'PrivateVault.dart';
import 'UnusedApps.dart';

class FeaturesPage extends StatefulWidget {
  const FeaturesPage({super.key});

  @override
  State<FeaturesPage> createState() => _FeaturesPageState();
}

class _FeaturesPageState extends State<FeaturesPage> {
  // flips every 2 s → false/true/false/…
  bool _flipped = false;
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      setState(() => _flipped = !_flipped);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _handleOGPress() {
    // Your logic for OG button tap
    print("OG button pressed!");
    Navigator.pop(context); // Optional: close popup after tap
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final pageBgColor = theme.scaffoldBackgroundColor;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: pageBgColor, // matches page background
        statusBarIconBrightness:
        isDarkMode ? Brightness.light : Brightness.dark, // ✅ Android icons
        statusBarBrightness:
        isDarkMode ? Brightness.dark : Brightness.light, // ✅ iOS icons
      ),
    );


    // ✅ Use textTheme for titles
    final headingStyle = theme.textTheme.titleLarge?.copyWith(
      fontFamily: 'FunnelDisplay',
      fontWeight: FontWeight.w500,
      fontSize: screenWidth * (22 / 375),
    );

    // ✅ Banner colors respect theme
    final bannerBg = isDarkMode
        ? const Color.fromRGBO(32, 32, 32, 1) // special dark mode override
        : const Color(0xFFF4F4F4);
    final bannerTextColor = isDarkMode
        ? theme.textTheme.bodyLarge?.color ?? Colors.white
        : const Color(0xFFC2C2C2);

    return Scaffold(
      backgroundColor: pageBgColor, // ✅ uses theme’s scaffoldBackgroundColor
      body: ListView(
        padding: EdgeInsets.only(top: screenHeight * 0.035),
        children: [
          // ── TITLE ───────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: screenHeight * 0.03),
                Padding(
                  padding: EdgeInsets.only(top: screenHeight * 0.035),
                  child: Text(
                    'Top Features',
                    style: headingStyle, // ✅ uses theme title style
                  ),
                ),
                SizedBox(height: screenHeight * 0.002),
              ],
            ),
          ),

          // ── FIRST GRID (3 cards) ────────────────────────────────────────────
          // ── FIRST GRID (3 cards) ──────────────────────────────
          Transform.translate(
            offset: Offset(0, -screenHeight * 0.035),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildResponsiveGrid(
                [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder: (child, anim) =>
                        FadeTransition(opacity: anim, child: child),
                    child: FeatureCard(
                      key: ValueKey('card1-${_flipped ? 'B' : 'A'}'),
                      title: _flipped
                          ? 'Charging animation'
                          : 'Notification\nClean Up',
                      imagePath: _flipped
                          ? 'assets/images/Vector-1.webp'
                          : 'assets/images/fi_10419420.webp',
                      background: const Color(0xFFE3F5FF),
                      iconBackground: const Color(0xB5CDFD),
                      darkModeBackground: const Color.fromRGBO(10, 45, 64, 1),
                      onTap: () {
                        if (_flipped) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const ChargingAnimationPage()),
                          );
                        }
                      },
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder: (child, anim) =>
                        FadeTransition(opacity: anim, child: child),
                    child: FeatureCard(
                      key: ValueKey('card2-${_flipped ? 'B' : 'A'}'),
                      title: _flipped ? 'Email\nClean Up' : 'Report\nClean Up',
                      imagePath: _flipped
                          ? 'assets/images/Vector-2.webp'
                          : 'assets/images/fi_2602467.webp',
                      background: const Color(0xFFFFF2C6),
                      iconBackground: const Color(0xFDDC8A),
                      darkModeBackground: Color.fromRGBO(69, 57, 16, 1),
                      onTap: () {
                        if (_flipped) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const EmailCleanerPage(),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder: (child, anim) =>
                        FadeTransition(opacity: anim, child: child),
                    child: FeatureCard(
                      key: ValueKey('card3-${_flipped ? 'B' : 'A'}'),
                      title: _flipped ? 'Compression' : 'Photo\nCompression',
                      imagePath: 'assets/images/fi_12358880-1.webp',
                      background: const Color(0xFFCEFFE8),
                      darkModeBackground: Color.fromRGBO(8, 54, 33, 1),
                      iconBackground: const Color(0x94EFC2),
                      onTap: () {
                        if (_flipped) {
                          showDialog(
                            context: context,
                            barrierColor: Colors.black
                                .withOpacity(0.4), // optional dim background
                            barrierDismissible: true,
                            builder: (BuildContext context) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.of(context)
                                      .pop(); // dismiss when tap outside
                                },
                                child: Scaffold(
                                  backgroundColor: Colors.transparent,
                                  body: Center(
                                    child: GestureDetector(
                                      onTap:
                                          () {}, // absorb tap on actual popup to prevent closing
                                      child: CompressionPopup(
                                        onOGButtonPressed: () {
                                          Navigator.of(context)
                                              .pop(); // optionally close on button press
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    AppLockPage(defaultTabIndex: 0)),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── BANNER ───────────────────────────────────────────────
          SizedBox(height: screenHeight * (0.9 / 812)),
          Transform.translate(
            offset: Offset(0, -screenHeight * 0.01),
            child: SizedBox(
              width: double.infinity,
              height: screenHeight * (95 / 812),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: bannerBg,
                  borderRadius: BorderRadius.circular(screenWidth * (12 / 375)),
                ),
                child: Center(
                  child: Text(
                    'Banner Ad Display',
                    style: TextStyle(
                      fontSize: screenWidth * (16 / 375),
                      fontWeight: FontWeight.w500,
                      fontFamily: "FunnelDisplay",
                      color: bannerTextColor, // ✅ adapts to theme
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── SECOND GRID TITLE ───────────────────────────────────
          Padding(
            padding: EdgeInsets.only(
              left: screenWidth * (16 / 375),
              right: screenWidth * (20 / 375),
              top: screenHeight * (0.5 / 812),
            ),
            child: Text(
              'Other Features',
              style: headingStyle, // ✅ uses theme title style
            ),
          ),

          // ── SECOND GRID (Other Features) ────────────────────────────────────
          Transform.translate(
            offset: Offset(0, -screenHeight * 0.03),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: LayoutBuilder(builder: (context, constraints) {
                // ✅ get full width available for the grid
                final availableWidth = constraints.maxWidth;
                final columns = 3;
                final spacing = 12.0;

                // ✅ same card width logic as before
                final totalSpacing = spacing * (columns - 1);
                final cardWidth = (availableWidth - totalSpacing) / columns;

                // ✅ keep the SAME aspect ratio you had
                final cardHeight = cardWidth / 1.15;

                return GridView.count(
                  crossAxisCount: columns,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: spacing,
                  crossAxisSpacing: spacing,
                  // ✅ lock same card ratio visually
                  childAspectRatio: cardWidth / cardHeight,
                  children: [
                    FeatureCard(
                      title: 'Application\nLock',
                      imagePath: 'assets/images/fi_17508481.webp',
                      background: const Color(0xFFE3F5FF),
                      iconBackground: const Color(0xFFE5F1),
                      darkModeBackground: const Color.fromRGBO(10, 45, 64, 1),
                      onTap: () {},
                    ),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      transitionBuilder: (child, anim) =>
                          FadeTransition(opacity: anim, child: child),
                      child: FeatureCard(
                        key: ValueKey('card5-${_flipped ? 'B' : 'A'}'),
                        title: _flipped ? 'Contacts' : 'App Data\nBackup',
                        imagePath: _flipped
                            ? 'assets/images/mdi_contact.webp'
                            : 'assets/images/fi_10303704.webp',
                        background: const Color(0xFFFFF2C6),
                        iconBackground: const Color(0xFFA6C8),
                        darkModeBackground: const Color.fromRGBO(69, 57, 16, 1),
                        onTap: () {
                          if (_flipped) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => ContactsPermissionScreen()),
                            );
                          }
                        },
                      ),
                    ),
                    FeatureCard(
                      title: 'Intruder\nSnaps',
                      imagePath: 'assets/images/fi_2062582.webp',
                      background: const Color(0xFFFFEBE3),
                      iconBackground: const Color(0xFF8686),
                      darkModeBackground: Color.fromRGBO(102, 44, 22, 1),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => IntruderSnapScreen(),
                          ),
                        );
                      },
                    ),
                    FeatureCard(
                      title: 'Data\nMonitor',
                      imagePath: 'assets/images/fi_2970657.webp',
                      background: const Color(0xFFE8EDEB),
                      iconBackground: const Color(0x94EFC2),
                      darkModeBackground: Color.fromRGBO(102, 44, 22, 1),
                      onTap: () {

                      },
                    ),
                    FeatureCard(
                      title: 'Private\nVault',
                      imagePath: 'assets/images/fi_6996583.webp',
                      background: const Color(0xFFFFEBEB),
                      darkModeBackground: Color.fromRGBO(28, 54, 147, 1),
                      iconBackground: const Color(0xFFA6C8),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => PrivateVault()),
                        );
                      },
                    ),
                    FeatureCard(
                      title: 'Media\nRecovery',
                      imagePath: 'assets/images/fi_18801479.webp',
                      background: const Color(0xFFFFEDBD),
                      iconBackground: const Color(0xFDDC8A),
                      darkModeBackground: Color.fromRGBO(69, 53, 12, 1),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => MediaRecoveryPage()),
                        );
                      },
                    ),
                    FeatureCard(
                      title: 'Manage\nSoftware',
                      imagePath: 'assets/images/fi_13479578.webp',
                      background: const Color(0xFFE3F5FF),
                      iconBackground: const Color(0x94EFC2),
                      darkModeBackground: Color.fromRGBO(54, 67, 74, 1),
                    ),
                    FeatureCard(
                      title: 'Manage\nFiles',
                      imagePath: 'assets/images/fi_861319.webp',
                      background: const Color(0xFFE3DEFF),
                      iconBackground: const Color(0x94EFC2),
                      darkModeBackground: Color.fromRGBO(63, 54, 113, 1),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const ManageApps(defaultTabIndex: 1),
                          ),
                        );
                      },
                    ),
                    FeatureCard(
                      title: 'Unused\nApps',
                      imagePath: 'assets/images/fi_10550106.webp',
                      background: const Color(0xFFFFE2D2),
                      iconBackground: const Color(0x94EFC2),
                      darkModeBackground: Color.fromRGBO(85, 43, 21, 1),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const UnusedApps()),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
      //bottomNavigationBar: const CustomBottomNav(currentIndex: 1),
    );
  }

  // ✅ Inside your build method, wrap GridView in LayoutBuilder
  Widget _buildResponsiveGrid(List<Widget> cards) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;

        // ✅ Calculate card width based on 3 columns + spacing
        final crossAxisSpacing = 12.0;
        final columns = 3;
        final totalSpacing = crossAxisSpacing * (columns - 1);
        final cardWidth = (availableWidth - totalSpacing) / columns;

        // ✅ Maintain same height proportionally → matches your original aspect ratio look
        final cardHeight = cardWidth * 1.15; // keep same feel

        final aspectRatio = cardWidth / cardHeight;

        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(), // ❌ no scroll
          mainAxisSpacing: crossAxisSpacing,
          crossAxisSpacing: crossAxisSpacing,
          childAspectRatio: aspectRatio, // ✅ adaptive but visually same
          children: cards,
        );
      },
    );
  }
}

class FeatureCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final Color background; // light mode background
  final Color iconBackground;
  final Color? darkModeBackground; // ✅ new optional dark-mode color
  final VoidCallback? onTap;

  const FeatureCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.background,
    required this.iconBackground,
    this.darkModeBackground,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    const referenceWidth = 375.0;
    const referenceHeight = 812.0;

    final cardWidth = screenWidth * (104 / referenceWidth);
    final cardHeight = screenHeight * (98 / referenceHeight);
    final borderRadius = screenWidth * (13 / referenceWidth);
    final padding = screenWidth * (12 / referenceWidth);
    final iconSize = screenWidth * (22 / referenceWidth);
    final gap = screenHeight * (16 / referenceHeight);
    final textSize = screenWidth * (12 / referenceWidth);

    final effectiveBg = isDarkMode && darkModeBackground != null
        ? darkModeBackground!
        : background;

    final textColor = isDarkMode ? Colors.white : Colors.black;

    return GestureDetector(
      onTap: onTap ?? () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title tapped')),
        );
      },
      child: Container(
        width: cardWidth,
        height: cardHeight,
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          color: effectiveBg,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start, // ✅ keep everything aligned top
          children: [
            SizedBox(
              width: iconSize,
              height: iconSize,
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),

            SizedBox(height: cardHeight * 0.19), // ✅ small gap instead of spaceBetween

            Text(
              title,
              maxLines: 2,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'FunnelDisplay',
                fontWeight: FontWeight.w500,
                fontSize: textSize,
                height: 1.1,
                color: textColor,
              ),
            ),
          ],
        ),


      ),
    );
  }
}
