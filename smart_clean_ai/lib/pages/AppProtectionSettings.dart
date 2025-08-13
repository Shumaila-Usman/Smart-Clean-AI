import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ For status bar control

import 'AppProtection.dart';
import 'MediaCompression4.dart';
import 'LockScreen.dart';

class AppProtectionSettings extends StatefulWidget {
  final bool isCurrentlyProtected;
  final AppItem? appToUpdate;
  final bool cameFromProtectedTab;
  final String appId;

  const AppProtectionSettings({
    super.key,
    required this.isCurrentlyProtected,
    this.appToUpdate,
    required this.cameFromProtectedTab,
    required this.appId,
  });

  @override
  State<AppProtectionSettings> createState() => _AppProtectionSettingsState();
}

class _AppProtectionSettingsState extends State<AppProtectionSettings> {
  int selectedIndex = -1;

  final List<String> options = ['Pattern', 'Pin', 'Finger Print'];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // ✅ Background colors for this page
    final Color bgColor = isDark ? theme.scaffoldBackgroundColor : Colors.white;

    // ✅ Match status bar color with page background
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: bgColor, // ✅ SAME as page background
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    // ✅ Primary text color for both modes
    final primaryTextColor = theme.colorScheme.onSurface;

    // ✅ Row background based on theme
    final rowBgColor = isDark
        ? const Color.fromRGBO(37, 36, 42, 1) // dark mode row background
        : const Color.fromRGBO(247, 246, 251, 1); // light mode row background

    // ✅ Border color (same for both modes)
    final borderColor = const Color.fromRGBO(232, 231, 243, 1);

    return Scaffold(
      backgroundColor: bgColor, // ✅ matches status bar
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * 0.05, vertical: h * 0.04),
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
                    'App Protection Settings',
                    style: TextStyle(
                      fontFamily: 'FunnelDisplay',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      height: 1.0,
                      color: primaryTextColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: h * 0.04),

              // ✅ Section title
              Text(
                'Select Password Type',
                style: TextStyle(
                  fontFamily: 'FunnelDisplay',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  height: 1.0,
                  color: primaryTextColor,
                ),
              ),
              SizedBox(height: h * 0.02),

              // ✅ Options List
              ...List.generate(options.length, (i) {
                return Padding(
                  padding: EdgeInsets.only(bottom: i != options.length - 1 ? h * 0.015 : 0),
                  child: GestureDetector(
                    onTap: () {
                      // 1️⃣ Update selected index
                      setState(() => selectedIndex = i);

                      // 2️⃣ Navigate after short delay
                      Future.delayed(const Duration(milliseconds: 100), () {
                        if (options[i] == 'Pattern') {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => LockScreenSetup(
                                cameFromProtectedTab: widget.cameFromProtectedTab,
                                appToUpdate: widget.appToUpdate,
                                appId: widget.appId,
                              ),
                            ),
                          );
                        } else if (options[i] == 'Pin') {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PasswordLockScreen(
                                cameFromProtectedTab: widget.cameFromProtectedTab,
                                appToUpdate: widget.appToUpdate,
                                appId: widget.appId,
                              ),
                            ),
                          );
                        }
                      });
                    },

                    child: Container(
                      height: h * 0.06,
                      padding: EdgeInsets.symmetric(horizontal: w * 0.035),
                      decoration: BoxDecoration(
                        border: Border.all(color: borderColor, width: 1),
                        color: rowBgColor,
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
                              color: primaryTextColor,
                            ),
                          ),
                          Image.asset(
                            selectedIndex == i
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
    );
  }
}
