import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTabTapped;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTabTapped,
  });

  double adaptiveTextSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    return (screenWidth / 375) * baseSize;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    const imagePaths = [
      'assets/images/home.webp',
      'assets/images/open.webp',
      'assets/images/setting1.webp',
    ];
    const labels = ['Home', 'Features', 'Settings'];

    final baseColor =
    isDarkMode ? const Color.fromRGBO(47, 41, 41, 1) : Colors.white;

    final boxShadow = [
      BoxShadow(
        color: isDarkMode ? Colors.black26 : Colors.black12,
        blurRadius: 6,
        offset: const Offset(0, 3),
      ),
    ];

    final double navBarVerticalPadding = screenHeight * 0.007;
    final double normalVerticalPadding = screenHeight * 0.010;

    return SafeArea(
      top: false,
      child: Container(
        margin: EdgeInsets.only(
          left: screenWidth * 0.05,
          right: screenWidth * 0.05,
          bottom: screenHeight * 0.015,
        ),
        padding: EdgeInsets.symmetric(
          vertical: navBarVerticalPadding,
          horizontal: screenWidth * 0.04,
        ),
        decoration: BoxDecoration(
          color: baseColor,
          borderRadius: BorderRadius.circular(30),
          boxShadow: boxShadow,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(3, (index) {
            final isSelected = currentIndex == index;
            final inactiveColor =
            isDarkMode ? Colors.white : Colors.black;
            final activeColor = Colors.white;

            if (isSelected) {
              return GestureDetector(
                onTap: () => onTabTapped(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: EdgeInsets.symmetric(
                    vertical: normalVerticalPadding,
                    horizontal: screenWidth * 0.045,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF02A4FF),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: IntrinsicWidth(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          imagePaths[index],
                          width: screenWidth * 0.06,
                          height: screenWidth * 0.06,
                          color: activeColor,
                        ),
                        SizedBox(width: screenWidth * 0.015),
                        Text(
                          labels[index],
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                            fontSize: adaptiveTextSize(context, 14),
                            color: activeColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            } else {
              return GestureDetector(
                onTap: () => onTabTapped(index),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: normalVerticalPadding,
                    horizontal: screenWidth * 0.015,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        imagePaths[index],
                        width: screenWidth * 0.06,
                        height: screenWidth * 0.06,
                        color: inactiveColor,
                      ),
                      SizedBox(width: screenWidth * 0.015),
                      Text(
                        labels[index],
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          fontSize: adaptiveTextSize(context, 14),
                          color: inactiveColor,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
          }),
        ),
      ),
    );
  }
}
