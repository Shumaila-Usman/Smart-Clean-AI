import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ For status bar control
import 'Contacts2.dart';

class ContactsPermissionScreen extends StatelessWidget {
  const ContactsPermissionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final screenSize = MediaQuery.of(context).size;
    final double w = screenSize.width;
    final double h = screenSize.height;
    const double designW = 390, designH = 844;
    final double s = (w / designW).clamp(0.0, h / designH); // Responsive scale

    // ✅ Theme-aware colors
    final backgroundColor = isDark ? theme.colorScheme.background : Colors.white;
    final primaryTextColor =
    isDark ? theme.colorScheme.onBackground : const Color(0xFF2B2B2B);
    final secondaryTextColor = isDark
        ? theme.textTheme.bodyMedium?.color?.withOpacity(0.7) ?? Colors.grey
        : Colors.black87;

    // ✅ Button background color for dark/light
    final buttonBg = isDark
        ? const Color.fromRGBO(65, 83, 94, 1) // dark mode button
        : const Color(0xFF02A4FF); // light mode button

    // ✅ Button text color for dark/light
    final buttonTextColor = isDark ? primaryTextColor : Colors.white;

    // ✅ Make status bar match background for this page only
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: backgroundColor, // ✅ same as page background
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20 * s),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 45 * s),

                      // 🔹 Header Row
                      Row(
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
                            'Contacts',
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
                        ],
                      ),

                      SizedBox(height: h * 0.05),

                      // 🔹 Image
                      Center(
                        child: Image.asset(
                          'assets/images/Frame1.webp',
                          height: h * 0.27,
                          fit: BoxFit.contain,
                        ),
                      ),

                      SizedBox(height: h * 0.05),

                      // 🔹 Heading
                      Center(
                        child: Text(
                          'Need Access to Start Scanning',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w500,
                            fontSize: 18 * s,
                            height: 1.0,
                            letterSpacing: 0.0,
                            color: primaryTextColor,
                          ),
                        ),
                      ),

                      SizedBox(height: h * 0.02),

                      // 🔹 Subtext
                      Center(
                        child: Text(
                          'Lorem ipsum is a dummy or placeholder\ntext commonly used in graphic design.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            fontSize: 14 * s,
                            height: 1.3,
                            letterSpacing: 0.0,
                            color: secondaryTextColor,
                          ),
                        ),
                      ),

                      SizedBox(height: h * 0.04),

                      // 🔹 Button (theme-aware)
                      Center(
                        child: SizedBox(
                          width: 209 * s,
                          height: 44 * s,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                  const ContactsListScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: buttonBg,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16 * s),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 20 * s),
                              elevation: 2,
                            ),
                            child: Text(
                              'Go to Settings',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                                fontSize: 14 * s,
                                height: 26 / (14 * s),
                                letterSpacing: 0.0,
                                color: buttonTextColor, // ✅ theme-aware
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: h * 0.05),
                    ],
                  ),
                ),
              ),
            ),

            // 🔹 Bottom Ad Banner
            _adBanner(w, h, isDark, theme),
          ],
        ),
      ),
    );
  }

  // ✅ Ad banner widget
  Widget _adBanner(double sw, double sh, bool isDark, ThemeData theme) {
    final bannerBg =
    isDark ? const Color.fromRGBO(32, 32, 32, 1) : const Color(0xFFF4F5F4);

    final bannerTextColor = isDark
        ? const Color.fromRGBO(194, 194, 194, 1)
        : const Color(0xFFC2C2C2);

    return Container(
      width: sw,
      height: sh * 0.115,
      color: bannerBg,
      alignment: Alignment.center,
      child: Text(
        'Banner Ad Display',
        style: TextStyle(
          color: bannerTextColor,
          fontSize: sw * 0.045,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
