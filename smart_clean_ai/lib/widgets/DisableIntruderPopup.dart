import 'package:flutter/material.dart';
import '../pages/IntruderSnapsSettings.dart';

class DisableIntruderPopup extends StatelessWidget {
  final VoidCallback onConfirm;

  const DisableIntruderPopup({
    super.key,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final double s = screenWidth / 390;

    // ✅ Dark mode background
    final popupBgColor = isDark ? const Color.fromRGBO(18, 18, 18, 1) : Colors.white;

    // ✅ Text colors
    final titleColor = isDark ? theme.colorScheme.onSurface : const Color(0xFF2B2B2B);
    final subtitleColor = isDark ? Colors.grey.shade400 : const Color(0xFF484848);

    // ✅ Dark mode shadow
    final popupShadow = isDark
        ? [
      const BoxShadow(
        color: Color.fromRGBO(255, 255, 255, 0.25),
        blurRadius: 4,
        spreadRadius: 0,
        offset: Offset(0, 0),
      )
    ]
        : <BoxShadow>[];

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: screenWidth * 0.6,
          padding: EdgeInsets.all(screenWidth * 0.06),
          decoration: BoxDecoration(
            color: popupBgColor,
            borderRadius: BorderRadius.circular(19),
            boxShadow: popupShadow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/Frame 79.webp',
                height: screenHeight * 0.1,
                fit: BoxFit.contain,
              ),
              SizedBox(height: screenHeight * 0.025),

              // ✅ Title text
              Text(
                'Disable Intruder Snap',
                style: TextStyle(
                  fontFamily: 'FunnelDisplay',
                  fontWeight: FontWeight.w500,
                  fontSize: 16 * s,
                  height: 1.0,
                  color: titleColor, // ✅ Primary text color in dark mode
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: screenHeight * 0.01),

              // ✅ Subtitle text
              Text(
                'Are you sure you want to\ndisable Intruder Snap',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12 * s,
                  height: 1.2,
                  color: subtitleColor, // ✅ Secondary text color in dark mode
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: screenHeight * 0.025),

              // ✅ Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _popupButton(
                    text: 'Yes',              // ✅ named parameter
                    isYesButton: true,
                    onPressed: () {
                      Navigator.pop(context);
                      onConfirm();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => IntruderSnapsSettings(
                            isCurrentlyProtected: true,
                            cameFromProtectedTab: false,
                            appId: '',
                            appToUpdate: null,
                          ),
                        ),
                      );
                    },
                    s: s,
                    isDark: isDark,
                    theme: theme,
                  ),

                  SizedBox(width: 10 * s),
                  _popupButton(
                    text: 'No',
                    isYesButton: false,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    s: s,
                    isDark: isDark,
                    theme: theme,
                  ),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _popupButton({
    required String text,
    required bool isYesButton,
    required VoidCallback onPressed,
    required double s,
    required bool isDark,
    required ThemeData theme,
  }) {
    // ✅ Light mode colors (unchanged)
    final lightYesColor = const Color(0xFFE9E9E9);
    final lightNoColor = const Color(0xFF02A4FF);

    // ✅ Dark mode colors for buttons
    final darkYesColor = const Color.fromRGBO(123, 93, 93, 1);
    final darkNoColor = const Color.fromRGBO(65, 83, 94, 1);

    // ✅ Final background color
    final bgColor = isDark
        ? (isYesButton ? darkYesColor : darkNoColor)
        : (isYesButton ? lightYesColor : lightNoColor);

    // ✅ Text color for dark mode -> primary text color
    final textColor = isDark
        ? theme.colorScheme.onSurface
        : (isYesButton ? const Color(0xFF2B2B2B) : Colors.white);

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
