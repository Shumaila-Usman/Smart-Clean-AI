import 'package:cleaner/pages/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'HomeScreen1.dart';

class StorageCleanupScreen extends StatelessWidget {
  const StorageCleanupScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor = isDarkMode ? const Color(0xFF121212) : Colors.white;
    final cardColor =
    isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF2F2F2);
    final textColor = isDarkMode ? Colors.white : Colors.black;

    final double topRowHeight = screenHeight * 0.05;

    // ✅ Correct overlay style for Android & iOS
    final overlayStyle = isDarkMode
        ? SystemUiOverlayStyle.light.copyWith(
      statusBarColor: backgroundColor,
      statusBarIconBrightness: Brightness.light, // ✅ White icons (Android)
      statusBarBrightness: Brightness.dark,      // ✅ Dark bg → white icons on iOS
    )
        : SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: backgroundColor,
      statusBarIconBrightness: Brightness.dark,  // ✅ Black icons (Android)
      statusBarBrightness: Brightness.light,     // ✅ Light bg → dark icons on iOS
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.05,
              vertical: screenHeight * 0.04,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ✅ Top row (Restore Purchase + Close)
                SizedBox(
                  height: topRowHeight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Restore Purchase",
                        style: TextStyle(
                          fontFamily: 'FunnelDisplay',
                          fontWeight: FontWeight.w500,
                          fontSize: screenWidth * 0.046,
                          color: isDarkMode ? Colors.white : textColor,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const DashboardPage(initialIndex: 0)),
                          );
                        },
                        child: Icon(
                          Icons.close,
                          size: screenWidth * 0.055,
                          color: isDarkMode ? Colors.white : textColor,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: screenHeight * 0.02),

                // ───────── Clean Your Storage title ─────────
                Center(
                  child: Column(
                    children: [
                      Text(
                        "Clean Your Storage",
                        style: TextStyle(
                          fontFamily: 'FunnelDisplay',
                          fontWeight: FontWeight.w500,
                          fontSize: screenWidth * 0.064,
                          height: 1.1,
                          color: textColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: screenHeight * 0.002),
                      Text(
                        "Get rid of what you do not need",
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: screenWidth * 0.037,
                          height: 1.4,
                          color: textColor.withOpacity(0.8),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                // ───────── Hero image ─────────
                SizedBox(height: screenHeight * 0.01),
                Center(
                  child: Image.asset(
                    'assets/images/7119227_3323583 1.webp',
                    width: screenWidth * 0.65,
                    fit: BoxFit.contain,
                  ),
                ),

                // ───────── Cleanup Pro + Free Trial section ─────────
                SizedBox(height: screenHeight * 0.04),

                if (!isDarkMode) ...[
                  // ✅ Light Mode → separate containers
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: cardColor,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Cleanup Pro",
                            style: TextStyle(
                              fontFamily: 'FunnelDisplay',
                              fontWeight: FontWeight.w600,
                              fontSize: screenWidth * 0.0427,
                              color: textColor,
                            )),
                        const SizedBox(height: 6),
                        Text(
                          "Smart Cleaning, video compressor, secret storage, manage contracts, no ads and limits",
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            fontSize: screenWidth * 0.032,
                            color: textColor.withOpacity(0.85),
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        Text(
                          "Free for 7 days, then ₨ 19200.00/week",
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            fontSize: screenWidth * 0.032,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: screenHeight * 0.005),

                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: cardColor,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Free trial enabled",
                          style: TextStyle(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w600,
                            fontSize: screenWidth * (16 / 375),
                            color: textColor,
                          ),
                        ),
                        FlutterSwitch(
                          value: true,
                          onToggle: (_) {},
                          width: screenWidth * (43.71 / 375),
                          height: screenWidth * (21.86 / 375),
                          toggleSize: screenWidth * (16.81 / 375),
                          toggleColor:
                          isDarkMode ? Colors.black : Colors.white,
                          toggleBorder: Border.all(
                              color: textColor, width: screenWidth * 0.001),
                          activeColor:
                          const Color.fromRGBO(79, 131, 233, 1.0),
                          inactiveColor: cardColor,
                          borderRadius: screenWidth * (683 / 375),
                          padding: screenWidth * (1.16 / 375),
                          disabled: true,
                          switchBorder: Border.all(color: Colors.transparent),
                        ),
                      ],
                    ),
                  ),
                ] else ...[
                  // ✅ Dark Mode → merged container
                  SizedBox(height: screenHeight * 0.01),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 25),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromRGBO(64, 123, 255, 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Start Your",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w400,
                                      fontSize: 10,
                                      height: 1.2,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    "7 Days Free Trial",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'FunnelDisplay',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 20,
                                      height: 21.86 / 20,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            FlutterSwitch(
                              value: true,
                              onToggle: (_) {},
                              width: screenWidth * (43.71 / 375),
                              height: screenWidth * (21.86 / 375),
                              toggleSize: screenWidth * (16.81 / 375),
                              toggleColor: Colors.white,
                              toggleBorder: Border.all(
                                color: Colors.white,
                                width: screenWidth * 0.001,
                              ),
                              activeColor:
                              const Color.fromRGBO(22, 68, 153, 1.0),
                              inactiveColor:
                              const Color.fromRGBO(64, 123, 255, 1.0),
                              borderRadius: screenWidth * (683 / 375),
                              padding: screenWidth * (1.16 / 375),
                              disabled: true,
                              switchBorder:
                              Border.all(color: Colors.transparent),
                            ),
                          ],
                        ),
                        SizedBox(height: screenHeight * 0.012),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Smart Cleaning, video compressor, secret storage,",
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                height: 1.2,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "manage contracts, no ads and limits",
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                height: 1.2,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],

                // ───────── Timeline row ─────────
                SizedBox(height: screenHeight * 0.04),

                Transform.translate(
                  offset: !isDarkMode
                      ? const Offset(0, -20)
                      : const Offset(0, -18),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? const Color.fromRGBO(31, 33, 38, 1)
                          : Colors.transparent,
                      border: isDarkMode
                          ? Border.all(
                        color: const Color.fromRGBO(43, 43, 43, 1),
                        width: 1,
                      )
                          : null,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Column(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: isDarkMode
                                      ? Colors.grey[400]
                                      : const Color(0xFF675C5C),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Container(
                                width: 2,
                                height: 32,
                                color: isDarkMode
                                    ? Colors.grey[400]
                                    : const Color(0xFF675C5C),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "Due Today",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w600,
                                      fontSize: screenWidth * (15.97 / 375),
                                      color: textColor,
                                    ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF23FF95),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      "7 days free",
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w400,
                                        fontSize: screenWidth * (9 / 375),
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "₨ 0.00",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w600,
                                      fontSize: screenWidth * (14 / 375),
                                      color: textColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Due 13 April 2025",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w400,
                                      fontSize: screenWidth * (11.77 / 375),
                                      color: textColor.withOpacity(0.8),
                                    ),
                                  ),
                                  Text(
                                    "₨ 1500.00",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w600,
                                      fontSize: screenWidth * (14 / 375),
                                      color: textColor,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                if (isDarkMode) const Spacer(),

                // ───────── Get‑Started button ─────────
                Transform.translate(
                  offset: !isDarkMode
                      ? const Offset(0, -1)
                      : const Offset(0, -15),
                  child: Center(
                    child: Column(
                      children: [
                        SizedBox(
                          width: screenWidth * 0.51,
                          height: screenHeight * 0.063,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const DashboardPage(initialIndex: 0)),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF02A4FF),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(screenWidth * 0.045),
                              ),
                            ),
                            child: Text(
                              'Get Started',
                              style: TextStyle(
                                fontSize: screenWidth * (16 / 375),
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
