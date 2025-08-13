import 'dart:ui'; // for BackdropFilter
import 'package:flutter/material.dart';
import '../pages/AppProtection.dart';
import '../pages/AppProtectionSettings.dart';

class ProtectionPopup extends StatelessWidget {
  final bool isCurrentlyProtected;
  final VoidCallback onConfirm;
  final bool cameFromProtectedTab;
  final AppItem appToUpdate;
  final String appId;

  const ProtectionPopup({
    super.key,
    required this.isCurrentlyProtected,
    required this.onConfirm,
    required this.appToUpdate,
    required this.cameFromProtectedTab,
    required this.appId,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final double s = screenWidth / 390;

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      behavior: HitTestBehavior.opaque, // ✅ Detect taps on empty space
      onTap: () => Navigator.pop(context), // ✅ Close popup if background tapped
      child: Center(
        child: GestureDetector(
          onTap: () {}, // ✅ Prevent tap events on popup itself from propagating
          child: Material(
            color: Colors.transparent,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(19),
              child: BackdropFilter(
                filter: isDark
                    ? ImageFilter.blur(sigmaX: 10, sigmaY: 10) // ✅ Blur only in dark mode
                    : ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                child: Container(
                  width: screenWidth * 0.6,
                  padding: EdgeInsets.all(screenWidth * 0.06),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color.fromRGBO(17, 16, 16, 1)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(19),
                    boxShadow: isDark
                        ? [
                      BoxShadow(
                        color: const Color.fromRGBO(255, 255, 255, 0.25),
                        offset: const Offset(0, 0),
                        blurRadius: 4,
                        spreadRadius: 0,
                      ),
                    ]
                        : [],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        isCurrentlyProtected
                            ? 'assets/images/unlocked.webp'
                            : 'assets/images/locked1.webp',
                        height: screenHeight * 0.1,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: screenHeight * 0.025),
                      Text(
                        'Make ${isCurrentlyProtected ? 'Unprotected' : 'Protected'}',
                        style: TextStyle(
                          fontFamily: 'FunnelDisplay',
                          fontWeight: FontWeight.w500,
                          fontSize: 16 * s,
                          height: 1.0,
                          color: isDark
                              ? theme.colorScheme.onSurface // ✅ primary text in dark
                              : const Color(0xFF2B2B2B),     // ✅ unchanged for light
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      Text(
                        'Are you sure you want to make\nthis app ${isCurrentlyProtected ? 'unprotected' : 'protected'}.',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: 12 * s,
                          height: 1.2,
                          color: isDark
                              ? theme.colorScheme.onSurface.withOpacity(0.7) // ✅ secondary text in dark
                              : const Color(0xFF484848),                     // ✅ unchanged for light
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: screenHeight * 0.025),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _popupButton(
                            context,
                            'No',
                            false,
                                () => Navigator.pop(context),
                            s,
                            isDark,
                          ),
                          SizedBox(width: 10 * s),
                          _popupButton(
                            context,
                            'Yes',
                            true,
                                () {
                              Navigator.pop(context);
                              onConfirm(); // update app state
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AppProtectionSettings(
                                    isCurrentlyProtected: isCurrentlyProtected,
                                    appToUpdate: appToUpdate,
                                    cameFromProtectedTab: cameFromProtectedTab,
                                    appId: appId,
                                  ),
                                ),
                              );
                            },
                            s,
                            isDark,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _popupButton(
      BuildContext context,
      String text,
      bool selected,
      VoidCallback onPressed,
      double s,
      bool isDark,
      ) {
    final theme = Theme.of(context);

    final bool isUnprotectPopup = isCurrentlyProtected;
    final bool isProtectPopup = !isCurrentlyProtected;

    Color? bgColor;

    if (isUnprotectPopup) {
      // ✅ Colors for "Make Unprotected"
      if (text == "Yes") {
        bgColor = isDark
            ? const Color.fromRGBO(101, 101, 101, 1)   // dark mode Yes color
            : const Color.fromRGBO(240, 240, 240, 1);  // light mode Yes color
      } else if (text == "No") {
        bgColor = const Color.fromRGBO(2, 164, 255, 1); // No button always blue
      }
    } else if (isProtectPopup) {
      // ✅ Colors for "Make Protected"
      if (text == "Yes") {
        bgColor = const Color.fromRGBO(2, 164, 255, 1); // Always blue
      } else if (text == "No") {
        bgColor = isDark
            ? const Color.fromRGBO(146, 142, 142, 1)    // Dark mode gray
            : const Color.fromRGBO(240, 240, 240, 1);   // Light mode gray
      }
    } else {
      // ✅ Fallback
      bgColor = isDark ? Colors.grey[800] : const Color(0xFFE9E9E9);
    }

    // ✅ Decide TEXT COLOR based on mode & background
    Color textColor;
    if (isDark) {
      textColor = (text == "Yes")
          ? Colors.white
          : theme.textTheme.bodyMedium?.color ?? Colors.white;
    } else {
      if (bgColor == const Color.fromRGBO(2, 164, 255, 1)) {
        textColor = Colors.white; // Blue bg → white text
      } else if (bgColor == const Color.fromRGBO(240, 240, 240, 1)) {
        textColor = const Color(0xFF2B2B2B); // Gray bg → primary text
      } else {
        textColor = const Color(0xFF2B2B2B); // default fallback
      }
    }

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 72 * s,
        height: 38 * s,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12 * s),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
            fontSize: 14 * s,
            height: 1.0,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
