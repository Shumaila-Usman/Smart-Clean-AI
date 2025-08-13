import 'package:flutter/material.dart';

import '../pages/Music-Gallery.dart';
import '../pages/Photo-Gallery.dart';
import '../pages/Video-Gallery.dart';

class PrivateVaultPopup extends StatelessWidget {
  final String tabType;

  const PrivateVaultPopup({
    super.key,
    required this.tabType,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // ✅ Scaling factor (base on iPhone 14 width ~390)
    final s = screenWidth / 390;

    // ✅ Colors for dark mode
    final popupBgColor =
    isDark ? const Color.fromRGBO(17, 16, 16, 1) : Colors.white;

    final titleTextColor =
    isDark ? theme.colorScheme.onSurface : const Color(0xFF2B2B2B);

    final descriptionTextColor = isDark
        ? theme.colorScheme.onSurface.withOpacity(0.7) // dark mode secondary
        : const Color(0xFF484848);

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: screenWidth * 0.6, // ✅ Still relative to screen width
          padding: EdgeInsets.all(screenWidth * 0.06), // ✅ Relative padding
          decoration: BoxDecoration(
            color: popupBgColor,
            borderRadius: BorderRadius.circular(19 * s), // ✅ scale radius
            boxShadow: isDark
                ? [
              BoxShadow(
                color: const Color.fromRGBO(255, 255, 255, 0.25),
                offset: const Offset(0, 0),
                blurRadius: 4 * s,
                spreadRadius: 0,
              ),
            ]
                : [],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ✅ Top image based on theme
              Image.asset(
                isDark
                    ? 'assets/images/dark-fi.webp'
                    : 'assets/images/fi.webp',
                height: screenHeight * 0.1,
                fit: BoxFit.contain,
              ),

              SizedBox(height: screenHeight * 0.025),

              // ✅ Title text
              Text(
                'Add Files',
                style: TextStyle(
                  fontFamily: 'FunnelDisplay',
                  fontWeight: FontWeight.w500,
                  fontSize: 16 * s,
                  height: 1.0,
                  color: titleTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: screenHeight * 0.01),

              // ✅ Description text
              Text(
                'Capture image or select files\nfrom gallery to add.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12 * s,
                  height: 1.2,
                  color: descriptionTextColor,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: screenHeight * 0.025),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // ✅ Camera circular icon
                  Container(
                    height: 38 * s,
                    width: 38 * s,
                    decoration: const BoxDecoration(
                      color: Color.fromRGBO(240, 240, 240, 1),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Image.asset(
                      isDark
                          ? 'assets/images/dark-cam.webp'
                          : 'assets/images/cam.webp',
                      height: 18 * s,
                      fit: BoxFit.contain,
                    ),
                  ),

                  // ✅ Open Gallery Button
                  GestureDetector(
                    onTap: () {
                      String type = tabType.toLowerCase();

                      if (type == 'photos') {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PhotoGallery(initialTabIndex: 0),
                          ),
                        );
                      } else if (type == 'videos') {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => VideoGallery(initialTabIndex: 1),
                          ),
                        );
                      } else if (type == 'music') {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MusicGallery(initialTabIndex: 2),
                          ),
                        );
                      }
                    },
                    child: Container(
                      width: 128 * s,
                      height: 38 * s,
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color.fromRGBO(65, 83, 94, 1)
                            : const Color.fromRGBO(2, 164, 255, 1),
                        borderRadius: BorderRadius.circular(12 * s),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Open Gallery",
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: 14 * s,
                          color: isDark
                              ? theme.colorScheme.onSurface
                              : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // ✅ Extra margin at bottom
              SizedBox(height: screenHeight * 0.02),
            ],
          ),

        ),
      ),
    );
  }
}
