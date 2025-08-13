import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ For controlling status bar

class ChargingAnimationPage extends StatelessWidget {
  const ChargingAnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final List<String> animationImages = [
      'assets/images/charge1.webp',
      'assets/images/charge2.webp',
      'assets/images/charge3.webp',
      'assets/images/charge4.webp',
    ];

    final Size screenSize = MediaQuery.of(context).size;
    final double w = screenSize.width;
    final double h = screenSize.height;
    const double designW = 390, designH = 844;
    final double s = (w / designW).clamp(0.0, h / designH);
    final bool isTablet = w > 600;

    final double cardWidth = 180.62 * s;
    final double cardHeight = 325.72 * s;

    final backgroundColor =
    isDark ? theme.colorScheme.background : Colors.white;
    final primaryTextColor =
    isDark ? theme.colorScheme.onBackground : const Color(0xFF2B2B2B);

    // ✅ Make status bar match page background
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
            // 🔹 Header Row
            Padding(
              padding:
              EdgeInsets.symmetric(horizontal: 20 * s, vertical: 32 * s),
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
                    'Charging Animation',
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

            // 🔹 Image Grid
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16 * s),
                child: GridView.builder(
                  itemCount: animationImages.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isTablet ? 3 : 2,
                    mainAxisSpacing: 5 * s,
                    crossAxisSpacing: 8 * s,
                    childAspectRatio: cardWidth / cardHeight,
                  ),
                  itemBuilder: (context, index) {
                    return Center(
                      child: ClipRRect(
                        borderRadius:
                        BorderRadius.circular(4 * s), // ✅ exact 4px radius
                        child: Image.asset(
                          animationImages[index],
                          width: cardWidth,
                          height: cardHeight,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
