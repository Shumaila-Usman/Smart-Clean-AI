import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/WhiteSection.dart';
import 'Screen16.dart';
import 'UnusedApps1.dart' as pages;
import 'UnusedApps1.dart';

class UnusedApps extends StatefulWidget {
  const UnusedApps({super.key});

  @override
  State<UnusedApps> createState() => _UnusedAppsState();
}

class _UnusedAppsState extends State<UnusedApps>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin;

  bool isScanning = false;
  bool backgroundIsRed = false;

  @override
  void initState() {
    super.initState();
    _spin = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )
      ..repeat();
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  void _handleAction() {
    setState(() {
      isScanning = true;
      backgroundIsRed = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery
        .of(context)
        .size
        .height;
    final w = MediaQuery
        .of(context)
        .size
        .width;
    final isDark = Theme
        .of(context)
        .brightness == Brightness.dark;

    // ✅ Determine current background color
    final Color bgColor = backgroundIsRed
        ? Colors.red
        : (isDark ? const Color(0xFF202A30) : const Color(0xFF02A4FF));

    // ✅ Make status bar match this page’s background
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: bgColor, // same as page background
        statusBarIconBrightness:
        (backgroundIsRed || isDark) ? Brightness.light : Brightness.dark,
        statusBarBrightness:
        (backgroundIsRed || isDark) ? Brightness.dark : Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Stack(
          children: [
            /* ───────── HEADER ───────── */
            Column(
              children: [
                SizedBox(height: h * .02),
                Padding(
                  padding: EdgeInsets.only(
                    left: w * .04,
                    right: w * .04,
                    top: h * .035,
                  ),
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Row(
                      children: [
                        Icon(Icons.arrow_back,
                            color: Colors.white, size: w * .05),
                        SizedBox(width: w * .025),
                        Text(
                          'Unused Apps',
                          style: TextStyle(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w500,
                            fontSize: w * .045,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            /* ───────── ILLUSTRATION ───────── */
            Positioned(
              top: h * .10,
              left: 0,
              right: 0,
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.translate(
                      offset: Offset(0, -h * 0.11),
                      child: Image.asset(
                        'assets/images/Group 1.webp',
                        width: w * .90,
                        height: h * .43,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: h * .13),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Scanning…',
                            style: TextStyle(
                              fontFamily: 'FunnelDisplay',
                              fontWeight: FontWeight.w600,
                              fontSize: w * .05,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: h * .007),
                          Text(
                            'Scanning File Name',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: w * .035,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /* ───────── WHITE SHEET ───────── */
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SizedBox(
                height: h * .656,
                child: CleanerWhiteSection(
                  headerText: 'Unused Apps',
                  isScanning: false,
                  rotationController: null,
                  onActionPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const UnusedApps1()),
                    );
                  },
                  isRedBackground: false,
                  onNavigateToCleaningPage: () {},
                  fullScreenWhite: false,
                  showRowBackground: false,
                  showBanner: false,
                  buttonExtraBottom: 80,
                  rows: [
                    FileRow(
                        title: 'Chrome',
                        iconPath: 'assets/images/social.webp',
                        sizeText: '',
                        dotColor: Colors.transparent,
                        isScanning: false,
                        showRight: false,
                        showBackground: false),
                    FileRow(
                        title: 'Facebook',
                        iconPath: 'assets/images/fb.webp',
                        sizeText: '',
                        dotColor: Colors.transparent,
                        isScanning: false,
                        showRight: false,
                        showBackground: false),
                    FileRow(
                        title: 'Instagram',
                        iconPath: 'assets/images/ig.webp',
                        sizeText: '',
                        dotColor: Colors.transparent,
                        isScanning: false,
                        showSpinner: true,
                        rotationController: _spin,
                        showBackground: false),
                    FileRow(
                        title: 'Snapchat',
                        iconPath: 'assets/images/sc.webp',
                        sizeText: '',
                        dotColor: Colors.transparent,
                        isScanning: false,
                        showSpinner: true,
                        rotationController: _spin,
                        showBackground: false),
                    FileRow(
                        title: 'Skype',
                        iconPath: 'assets/images/sk.webp',
                        sizeText: '',
                        dotColor: Colors.transparent,
                        isScanning: false,
                        showSpinner: true,
                        rotationController: _spin,
                        showBackground: false),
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