import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ For status bar customization

import 'AppProtection.dart';
import 'MediaCompression4.dart';
import 'LockScreen.dart';

class IntruderSnapsSettings extends StatefulWidget {
  final bool isCurrentlyProtected;
  final AppItem? appToUpdate;
  final bool cameFromProtectedTab;
  final String appId;

  const IntruderSnapsSettings({
    super.key,
    required this.isCurrentlyProtected,
    this.appToUpdate,
    required this.cameFromProtectedTab,
    required this.appId,
  });

  @override
  State<IntruderSnapsSettings> createState() => _IntruderSnapsSettingsState();
}

class _IntruderSnapsSettingsState extends State<IntruderSnapsSettings> {
  Set<int> selectedIndices = {};

  final List<String> options = [
    'Wrong Password 1 time',
    'Wrong Password 2 time',
    'Wrong Password 3 time ',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    // ✅ Background color (dark mode uses scaffold background)
    final bgColor = isDark ? theme.colorScheme.background : Colors.white;

    // ✅ Text color for all labels
    final primaryTextColor =
    isDark ? theme.colorScheme.onBackground : const Color(0xFF2B2B2B);

    // ✅ Row background + border colors
    final listItemBg = isDark
        ? const Color.fromRGBO(75, 74, 85, 1) // dark mode row bg
        : const Color(0xFFF7F6FB); // light mode row bg

    final listItemBorder = isDark
        ? const Color.fromRGBO(75, 74, 85, 1) // dark mode row border
        : const Color(0xFFE8E7F3); // light mode row border

    // ✅ Match status bar color with page background (only for this page)
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: bgColor, // same as page background
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding:
                EdgeInsets.symmetric(horizontal: w * 0.05, vertical: h * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ✅ Top Bar
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Icon(
                            Icons.arrow_back,
                            size: 24,
                            color: primaryTextColor,
                          ),
                        ),
                        SizedBox(width: w * 0.025),
                        Text(
                          'Intruder Snap Settings',
                          style: TextStyle(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 1.0,
                            letterSpacing: 0.0,
                            color: primaryTextColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: h * 0.04),

                    // ✅ Section Title
                    Text(
                      'Select Incorrect Entries',
                      style: TextStyle(
                        fontFamily: 'FunnelDisplay',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: primaryTextColor,
                      ),
                    ),
                    SizedBox(height: h * 0.02),

                    // ✅ Multi-select List
                    ...List.generate(options.length, (i) {
                      final isSelected = selectedIndices.contains(i);
                      return Padding(
                        padding: EdgeInsets.only(
                            bottom: i != options.length - 1 ? h * 0.015 : 0),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                selectedIndices.remove(i);
                              } else {
                                selectedIndices.add(i);
                              }
                            });
                          },
                          child: Container(
                            height: h * 0.06,
                            padding: EdgeInsets.symmetric(horizontal: w * 0.035),
                            decoration: BoxDecoration(
                              border:
                              Border.all(color: listItemBorder, width: 1),
                              color: listItemBg,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  options[i],
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                    height: 1.0,
                                    letterSpacing: 0.0,
                                    color: primaryTextColor,
                                  ),
                                ),
                                Image.asset(
                                  isSelected
                                      ? 'assets/images/Frame 108.webp'
                                      : 'assets/images/Uncheck.webp',
                                  width: w * 0.06,
                                  height: w * 0.06,
                                  fit: BoxFit.contain,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            // ✅ Bottom Banner
            _adBanner(w, h, isDark, theme),
          ],
        ),
      ),
    );
  }

  Widget _adBanner(double sw, double sh, bool isDark, ThemeData theme) {
    final bannerBg = isDark
        ? const Color.fromRGBO(32, 32, 32, 1) // ✅ Dark mode banner background
        : const Color(0xFFF4F5F4); // ✅ Light mode as it is

    final bannerTextColor = isDark
        ? const Color.fromRGBO(194, 194, 194, 1) // ✅ Dark mode banner text
        : const Color(0xFFC2C2C2); // ✅ Light mode as it is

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
          fontFamily: "FunnelDisplay",
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
