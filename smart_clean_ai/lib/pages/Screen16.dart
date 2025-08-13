import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CleaningPage extends StatefulWidget {
  final String cleanedSizeText;
  final Color previousStatusBarColor;
  final bool isPreviousDarkMode;
  const CleaningPage({
    Key? key,
    required this.cleanedSizeText,
    required this.previousStatusBarColor,
    required this.isPreviousDarkMode,
  }) : super(key: key);

  @override
  State<CleaningPage> createState() => _CleaningPageState();
}

class _CleaningPageState extends State<CleaningPage> {
  double _progress = 0.0;
  late Timer _timer;
  bool _isNavigatingForward = false;

  late double _value;
  late String _unit;

  @override
  void initState() {
    super.initState();
    _parseSize(widget.cleanedSizeText);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setStatusBarForCleaningPage(); // ✅ initial sync
    });

    _startFakeCleaning();
  }
  void _setStatusBarForCleaningPage() {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDarkMode
        ? Theme.of(context).scaffoldBackgroundColor
        : const Color(0xFF07A6FF);

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: backgroundColor,
        statusBarIconBrightness:
        isDarkMode ? Brightness.light : Brightness.dark,
        statusBarBrightness:
        isDarkMode ? Brightness.dark : Brightness.light,
      ),
    );
  }


  void _parseSize(String raw) {
    final m = RegExp(r'^\s*([\d.]+)\s*([A-Za-z]+)\s*$').firstMatch(raw);
    if (m != null) {
      _value = double.tryParse(m.group(1)!) ?? 0.0;
      var u = m.group(2)!.toUpperCase();
      _unit = u.endsWith('S') ? u : '${u}s';
    } else {
      _value = 0.0;
      _unit = '';
    }
  }

  String get _valueText {
    if (_value < 10) return _value.toStringAsFixed(2);
    if (_value < 100) return _value.toStringAsFixed(1);
    return _value.toStringAsFixed(0);
  }

  void _startFakeCleaning() {
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        if (_progress < 1.0) {
          _progress += 0.02;
        } else {
          _timer.cancel();
          Future.delayed(const Duration(milliseconds: 500), () {
            _isNavigatingForward = true;
            // ✅ Ensure correct status bar before navigating
            _setStatusBarForCleaningPage();

            Navigator.pushReplacementNamed(context, '/screen17');
          });
        }
      });
    });
  }


  @override
  void dispose() {
    _timer.cancel();
    if (!_isNavigatingForward) {
      // ✅ Only restore when popping back
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: widget.previousStatusBarColor,
          statusBarIconBrightness:
          widget.isPreviousDarkMode ? Brightness.light : Brightness.dark,
          statusBarBrightness:
          widget.isPreviousDarkMode ? Brightness.dark : Brightness.light,
        ),
      );
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _setStatusBarForCleaningPage();
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final screenHeight = size.height;

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // ✅ Background color for the entire page
    final backgroundColor = isDarkMode
        ? Theme.of(context).scaffoldBackgroundColor // dark theme background
        : const Color(0xFF07A6FF); // light mode background

    // ✅ Sync status bar with this page background
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: backgroundColor, // match Scaffold background
        statusBarIconBrightness:
        isDarkMode ? Brightness.light : Brightness.dark,
        statusBarBrightness:
        isDarkMode ? Brightness.dark : Brightness.light, // for iOS
      ),
    );

    // ✅ Dynamic gradient colors based on theme
    final gradientColors = isDarkMode
        ? [
      const Color(0xFFEAEAEA), // very light grey
      const Color(0xFFB5B5B5), // light grey
      const Color(0xFF4A4A4A), // dark grey
    ]
        : [
      const Color(0xFFA6E3FF),
      const Color(0xFFBECEE8),
      const Color(0x6196ACD8),
    ];

    final innerCircleColor =
    isDarkMode ? const Color(0xFF1F1F1F) : const Color(0xCC07A6FA);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.09),

            Stack(
              alignment: Alignment.center,
              children: [
                // Outer Circle with THEME-BASED GRADIENT
                Container(
                  width: screenWidth * 0.78,
                  height: screenWidth * 0.78,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: SweepGradient(
                      colors: gradientColors,
                      stops: const [0.0, 0.5, 1.0],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: innerCircleColor,
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/Ellipse 17.webp',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),

                // Center Recycle Image
                Image.asset(
                  'assets/images/recycle.webp',
                  width: screenWidth * 0.32,
                  height: screenWidth * 0.32,
                  fit: BoxFit.contain,
                ),

                // Spread Out Icons Around Recycle Image
                Positioned(
                  bottom: screenHeight * 0.34,
                  left: screenWidth * 0.18,
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                      'assets/images/folder-1.png',
                      width: screenWidth * 0.09,
                      height: screenWidth * 0.09,
                    ),
                  ),
                ),
                Positioned(
                  top: screenHeight * 0.012,
                  right: screenWidth * 0.16,
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                      'assets/images/bell.png',
                      width: screenWidth * 0.085,
                      height: screenWidth * 0.085,
                    ),
                  ),
                ),
                Positioned(
                  top: screenHeight * 0.28,
                  right: screenWidth * 0.05,
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                      'assets/images/file-1.png',
                      width: screenWidth * 0.085,
                      height: screenWidth * 0.085,
                    ),
                  ),
                ),
                Positioned(
                  bottom: screenHeight * 0.26,
                  right: screenWidth * 0.06,
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                      'assets/images/setting-1.png',
                      width: screenWidth * 0.085,
                      height: screenWidth * 0.085,
                    ),
                  ),
                ),
                Positioned(
                  bottom: screenHeight * 0.25,
                  left: screenWidth * 0.09,
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                      'assets/images/search.png',
                      width: screenWidth * 0.085,
                      height: screenWidth * 0.085,
                    ),
                  ),
                ),
                Positioned(
                  bottom: screenHeight * 0.20,
                  left: screenWidth * 0.25,
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                      'assets/images/folder-2.png',
                      width: screenWidth * 0.09,
                      height: screenWidth * 0.09,
                    ),
                  ),
                ),
                Positioned(
                  top: screenHeight * 0.28,
                  left: screenWidth * 0.05,
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                      'assets/images/photo-1.png',
                      width: screenWidth * 0.095,
                      height: screenWidth * 0.095,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: screenHeight * 0.04),

            // Cleaning Progress Text
            Column(
              children: [
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: _valueText,
                        style: TextStyle(
                          fontFamily: 'FunnelDisplay',
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: screenWidth * 0.15,
                          height: 1.0,
                        ),
                      ),
                      TextSpan(
                        text: ' $_unit',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: screenWidth * 0.045,
                          height: 1.0,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.008),
                Text(
                  'Data Cleanup',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: screenWidth * 0.045,
                    height: 1.0,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),

            const Spacer(),

            // Footer Ad Placeholder
            // Footer Ad Placeholder
            Container(
              width: screenWidth,
              height: screenHeight * 0.115,
              color: isDarkMode
                  ? const Color.fromRGBO(32, 32, 32, 1)   // Dark mode background
                  : const Color(0xFFF4F5F4),              // Light mode background
              alignment: Alignment.center,
              child: Text(
                'Banner Ad Display',
                style: TextStyle(
                  color: isDarkMode
                      ? const Color.fromRGBO(194, 194, 194, 1)  // Dark mode text
                      : const Color(0xFFC2C2C2),                // Light mode text
                  fontSize: screenWidth * 0.045,
                  fontWeight: FontWeight.w500,
                  height: 1.0,
                  letterSpacing: 0,
                ),
                textAlign: TextAlign.center,
              ),
            ),

          ],
        ),
      ),
    );
  }
}
