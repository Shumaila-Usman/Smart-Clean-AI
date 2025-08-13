import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // ✅ Match background with Scaffold theme
    final statusBarColor = theme.scaffoldBackgroundColor;

    // ✅ Correct overlay for BOTH Android & iOS
    final overlayStyle = isDark
        ? SystemUiOverlayStyle.light.copyWith(
      statusBarColor: statusBarColor,
      statusBarIconBrightness: Brightness.light, // ✅ White icons on Android
      statusBarBrightness: Brightness.dark,      // ✅ iOS treats it as dark bg → white icons
    )
        : SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: statusBarColor,
      statusBarIconBrightness: Brightness.dark,  // ✅ Black icons on Android
      statusBarBrightness: Brightness.light,     // ✅ iOS treats it as light bg → dark icons
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: statusBarColor,
        body: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: screenHeight * 0.13,
                left: 0,
                right: 0,
                child: SizedBox(
                  width: double.infinity,
                  child: Text(
                    'Welcome to\nCleanup',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontFamily: 'FunnelDisplay',
                      fontSize: screenWidth * 0.065,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: screenHeight * 0.23,
                left: screenWidth * 0.09,
                right: screenWidth * 0.09,
                child: SizedBox(
                  width: screenWidth * 0.80,
                  height: screenHeight * 0.40,
                  child: Image.asset(
                    'assets/images/28773469_7471434 1.webp',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Positioned(
                top: screenHeight * 0.851,
                left: screenWidth * 0.256,
                right: screenWidth * 0.256,
                child: SizedBox(
                  width: screenWidth * 0.31,
                  height: screenHeight * 0.063,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/storageBoost');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF02A4FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(17.0),
                      ),
                    ),
                    child: Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: screenWidth * 0.04,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
