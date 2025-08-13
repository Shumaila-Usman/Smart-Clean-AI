import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ For controlling status bar
import 'package:google_fonts/google_fonts.dart';

class EmailCleanerPage extends StatelessWidget {
  const EmailCleanerPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Size screenSize = MediaQuery.of(context).size;
    final double w = screenSize.width;
    final double h = screenSize.height;
    const double designW = 390, designH = 844;
    final double s = (w / designW).clamp(0.0, h / designH); // responsive scale

    // ✅ Theme-aware background & text colors
    final backgroundColor =
    isDark ? theme.colorScheme.background : Colors.white;
    final primaryTextColor =
    isDark ? theme.colorScheme.onBackground : const Color(0xFF2B2B2B);

    // ✅ Button background colors for dark/light
    final googleButtonBg = isDark
        ? const Color.fromRGBO(65, 83, 94, 1) // dark mode button color
        : const Color(0xFF4F83E9); // light mode button color

    // ✅ Button text color for dark/light
    final googleButtonTextColor =
    isDark ? theme.colorScheme.onBackground : Colors.white;

    // ✅ Make status bar same as background for this page
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: backgroundColor, // ✅ Match page background
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Header Row
            Padding(
              padding:
              EdgeInsets.symmetric(horizontal: 20 * s, vertical: 45 * s),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.arrow_back,
                      size: 24 * s,
                      color: primaryTextColor,
                    ),
                  ),
                  SizedBox(width: 10 * s),
                  Text(
                    'Email Cleaner',
                    style: TextStyle(
                      fontFamily: 'FunnelDisplay',
                      fontWeight: FontWeight.w500,
                      fontSize: 16 * s,
                      height: 1.0,
                      letterSpacing: 0.0,
                      color: primaryTextColor,
                    ),
                  ),
                  const Spacer(),

                  // ✅ Settings icon
                  Image.asset(
                    'assets/images/setting1.webp',
                    width: 24 * s,
                    height: 24 * s,
                    fit: BoxFit.contain,
                    color: isDark ? theme.colorScheme.onBackground : null,
                  ),
                ],
              ),
            ),

            // 🔹 Remaining Content
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: w * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: h * 0.04),

                    // Illustration
                    Image.asset(
                      'assets/images/email_cleaner.webp',
                      height: h * 0.3,
                    ),
                    SizedBox(height: h * 0.035),

                    // ✅ Description Text
                    Transform.translate(
                      offset: Offset(0, -20 * s),
                      child: Text(
                        'Lorem ipsum is a dummy or placeholder\ntext commonly used in graphic design,\npublishing, testing, and web development.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w400,
                          fontSize: 14 * s,
                          height: 1.4,
                          letterSpacing: 0,
                          color: primaryTextColor,
                        ),
                      ),
                    ),

                    Transform.translate(
                      offset: Offset(0, -10 * s),
                      child: Text(
                        'Privacy Policies',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'FunnelDisplay',
                          fontWeight: FontWeight.w500,
                          fontSize: 18 * s,
                          height: 26 / (18 * s),
                          letterSpacing: 0,
                          color: const Color(0xFF1295FF), // stays blue
                        ),
                      ),
                    ),

                    const Spacer(),

                    // ✅ Google Sign-in Button (THEME-AWARE)
                    Center(
                      child: SizedBox(
                        width: 271 * s,
                        height: 63 * s,
                        child: ElevatedButton(
                          onPressed: () {
                            // Handle Google Sign-In
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: googleButtonBg,
                            padding: EdgeInsets.symmetric(horizontal: 16 * s),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17 * s),
                            ),
                            elevation: 2,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // ✅ Slightly larger Google icon
                              Image.asset(
                                'assets/images/google-logo.webp',
                                height: 30 * s,
                                width: 30 * s,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(width: 10 * s), // spacing between icon & text

                              // ✅ Center-aligned text
                              Text(
                                'Sign in with Google',
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18 * s,
                                  height: 1.2,
                                  letterSpacing: 0,
                                  color: googleButtonTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: h * 0.025),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
