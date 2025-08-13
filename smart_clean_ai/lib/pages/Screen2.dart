import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'Screen7.dart'; // final screen

class StorageBoostPage extends StatefulWidget {
  const StorageBoostPage({super.key});

  @override
  State<StorageBoostPage> createState() => _StorageBoostPageState();
}

class _StorageBoostPageState extends State<StorageBoostPage> {
  int currentIndex = 0;

  final List<Map<String, dynamic>> pages = [
    {
      "image": "assets/images/OBJECTS.webp",
      "scale": 1.06,
      "title": "More Storage Space",
      "subtitle": [
        ["+80% ", FontWeight.w700, Color(0xFF02A4FF)],
        ["extra ", FontWeight.w700, null],
        ["space for all your\nmedia with ", FontWeight.w400, null],
        ["cleanup", FontWeight.w700, null],
      ],
      "dot": "assets/images/Frame 1597883241.webp",
    },
    {
      "image": "assets/images/5204684_2665818 1.webp",
      "scale": 1.18,
      "title": "Eliminate Duplicates",
      "subtitle": [
        ["+180%", FontWeight.w700, Color(0xFF02A4FF)],
        [" duplicate content remove\nin average", FontWeight.w400, null],
      ],
      "dot": "assets/images/Frame 1597883241 (1).webp",
    },
    {
      "image": "assets/images/10801348_4573414 1.webp",
      "scale": 1.18,
      "title": "Save Hours",
      "subtitle": [
        ["9 Hours", FontWeight.w700, Color(0xFF02A4FF)],
        [" gained per month with\nautomated clean ups", FontWeight.w400, null],
      ],
      "dot": "assets/images/Frame 1597883241 (2).webp",
    },
  ];

  void _nextPage() {
    if (currentIndex < pages.length - 1) {
      setState(() => currentIndex++);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StorageCleanupScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final statusBarColor = theme.scaffoldBackgroundColor;

    final overlayStyle = isDark
        ? SystemUiOverlayStyle.light.copyWith(
      statusBarColor: statusBarColor,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    )
        : SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: statusBarColor,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    );

    final page = pages[currentIndex];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: statusBarColor,
        body: SafeArea(
          child: Stack(
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: screenHeight * 0.16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              /// ✅ IMAGE with SCALE animation
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 500),
                                transitionBuilder:
                                    (Widget child, Animation<double> animation) {
                                  return ScaleTransition(
                                    scale: Tween<double>(begin: 0.9, end: 1.0)
                                        .animate(
                                      CurvedAnimation(
                                        parent: animation,
                                        curve: Curves.easeOutBack,
                                      ),
                                    ),
                                    child: child,
                                  );
                                },
                                child: Transform.scale(
                                  key: ValueKey<String>(page["image"]),
                                  scale: page["scale"] ?? 1.0,
                                  child: SizedBox(
                                    height: screenHeight * 0.35,
                                    child: Image.asset(
                                      page["image"],
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 38),

                              /// ✅ TEXT (title + subtitle) with FADE animation
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 400),
                                transitionBuilder: (child, animation) =>
                                    FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    ),
                                child: Column(
                                  key: ValueKey<String>(page["title"]),
                                  children: [
                                    // ✅ Title
                                    Text(
                                      page["title"],
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.titleLarge?.copyWith(
                                        fontFamily: 'FunnelDisplay',
                                        fontSize: 24,
                                        fontWeight: FontWeight.w500,
                                        height: 1.0,
                                      ),
                                    ),
                                    const SizedBox(height: 8),

                                    // ✅ Subtitle
                                    Text.rich(
                                      TextSpan(
                                        children: (page["subtitle"] as List)
                                            .map<TextSpan>((item) {
                                          return TextSpan(
                                            text: item[0] as String,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontFamily: 'Inter',
                                              fontWeight: item[1] as FontWeight,
                                              height: 1.2,
                                              letterSpacing: -0.2,
                                              color: item[2] ??
                                                  theme.textTheme.bodyMedium
                                                      ?.color,
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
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

              /// ✅ NEXT BUTTON (unchanged)
              Positioned(
                top: screenHeight * 0.831,
                left: screenWidth * 0.256,
                right: screenWidth * 0.256,
                child: SizedBox(
                  width: screenWidth * 0.31,
                  height: screenHeight * 0.063,
                  child: ElevatedButton(
                    onPressed: _nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF02A4FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(17.0),
                      ),
                    ),
                    child: const Text(
                      "Next",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              /// ✅ Bottom Dot (no animation at all, just updates)
              Positioned(
                top: screenHeight * 0.92,
                left: 0,
                right: 0,
                child: SizedBox(
                  height: 5,
                  width: 60,
                  child: Image.asset(
                    page["dot"],
                    fit: BoxFit.contain,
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
