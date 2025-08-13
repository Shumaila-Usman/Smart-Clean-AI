import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/WhiteSection.dart';
import 'Screen16.dart';
import 'route_observer.dart'; // ✅ Import RouteObserver

class CleanerScanPage extends StatefulWidget {
  const CleanerScanPage({super.key});

  @override
  State<CleanerScanPage> createState() => _CleanerScanPageState();
}

class _CleanerScanPageState extends State<CleanerScanPage>
    with SingleTickerProviderStateMixin, RouteAware {
  late final AnimationController _spin;
  SystemUiOverlayStyle? _lastAppliedStatusBarStyle;

  bool isScanning = false;
  bool showScanResult = false;
  Color topAreaColor = const Color(0xFF02A4FF); // Blue by default

  @override
  void initState() {
    super.initState();
    _spin = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();

    // ✅ Apply correct status bar color initially
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateStatusBar();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // ✅ Subscribe to RouteObserver to detect when returning
    routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this); // ✅ Clean up
    _spin.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    // ✅ Restore EXACTLY the last applied color
    if (_lastAppliedStatusBarStyle != null) {
      SystemChrome.setSystemUIOverlayStyle(_lastAppliedStatusBarStyle!);
    } else {
      _updateStatusBar(); // fallback
    }
  }


  void _updateStatusBar() {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final currentBgColor = (showScanResult || isScanning)
        ? topAreaColor
        : (isDarkMode ? const Color(0xFF202A30) : const Color(0xFF02A4FF));

    final style = SystemUiOverlayStyle(
      statusBarColor: currentBgColor,
      statusBarIconBrightness: isDarkMode ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDarkMode ? Brightness.dark : Brightness.light,
    );

    SystemChrome.setSystemUIOverlayStyle(style);
    _lastAppliedStatusBarStyle = style; // ✅ Save it
  }


  void handleCleanUpPressed() {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    setState(() {
      isScanning = true;
      showScanResult = true;
      topAreaColor = isDarkMode
          ? const Color.fromRGBO(86, 21, 21, 1)
          : Colors.red;
    });

    // ✅ Update status bar after color change
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateStatusBar();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final dynamicTopColor =
    isDarkMode ? const Color(0xFF202A30) : const Color(0xFF02A4FF);

    // ✅ Decide background dynamically
    final currentBgColor =
    (showScanResult || isScanning) ? topAreaColor : dynamicTopColor;

    // ✅ Build a status bar style that always matches our current background
    final overlayStyle = isDarkMode
        ? SystemUiOverlayStyle.light.copyWith(
      statusBarColor: currentBgColor,
      statusBarIconBrightness: Brightness.light, // white icons
      statusBarBrightness: Brightness.dark, // iOS interprets as dark bg → white icons
    )
        : SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: currentBgColor,
      statusBarIconBrightness: Brightness.dark, // dark icons
      statusBarBrightness: Brightness.light, // iOS interprets as light bg → dark icons
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle, // ✅ Automatically reapplied when visible
        child: Scaffold(
        backgroundColor: currentBgColor,
        body: SafeArea(
        child: Stack(
        children: [
            // Top bar
            Column(
              children: [
                SizedBox(height: screenHeight * 0.02),
                Padding(
                  padding: EdgeInsets.only(
                    left: screenWidth * 0.04,
                    right: screenWidth * 0.04,
                    top: screenHeight * 0.035,
                  ),
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: screenHeight * 0.0015),
                          child: SizedBox(
                            width: screenWidth * 0.042,
                            height: screenHeight * 0.017,
                            child: const Icon(Icons.arrow_back, color: Colors.white, size: 18),
                          ),
                        ),
                        SizedBox(width: screenWidth * 0.025),
                        Text(
                          'Cleaner',
                          style: TextStyle(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w500,
                            fontSize: screenWidth * 0.0425,
                            height: 1.0,
                            letterSpacing: 0.0,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Top content
            Positioned(
              top: screenHeight * 0.1,
              left: 0,
              right: 0,
              child: SizedBox(
                width: screenWidth,
                child: Center(
                  child: showScanResult
                      ? Column(
                    children: [
                      SizedBox(height: screenHeight * 0.005),
                      Image.asset('assets/images/dust.webp', width: screenWidth * 0.60),
                      SizedBox(height: screenHeight * 0.009),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset('assets/images/bin1.webp', width: screenWidth * 0.60),
                          Transform.translate(
                            offset: Offset(0, -screenHeight * 0.13),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    style: const TextStyle(height: 1.0),
                                    children: [
                                      TextSpan(
                                        text: '100',
                                        style: TextStyle(
                                          fontFamily: 'FunnelDisplay',
                                          color: Colors.white,
                                          fontSize: screenWidth * 0.167,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      TextSpan(
                                        text: ' MBs',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          color: Colors.white,
                                          fontSize: screenWidth * 0.052,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.001),
                                Text(
                                  'Data Found',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    color: Colors.white,
                                    fontSize: screenWidth * 0.052,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                      : Stack(
                    alignment: Alignment.center,
                    children: [
                      Transform.translate(
                        offset: Offset(0, -screenHeight * 0.11),
                        child: Image.asset(
                          'assets/images/Group 1.webp',
                          width: screenWidth * 0.9,
                          height: screenHeight * 0.43,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(bottom: screenHeight * 0.13),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Scanning...",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'FunnelDisplay',
                                fontWeight: FontWeight.w600,
                                fontSize: screenWidth * 0.05,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.007),
                            Text(
                              "Scanning File Name",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: screenWidth * 0.035,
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
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SizedBox(
                height: screenHeight * 0.656,
                child: CleanerWhiteSection(
                  isScanning: isScanning,
                  rotationController: _spin,
                  onActionPressed: handleCleanUpPressed,
                  isRedBackground: topAreaColor == Colors.red ||
                      topAreaColor == const Color.fromRGBO(86, 21, 21, 1),
                  onNavigateToCleaningPage: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CleaningPage(
                          cleanedSizeText: '2.16 GB',
                          previousStatusBarColor: currentBgColor,
                          isPreviousDarkMode: isDarkMode,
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
        ),
    );
  }
}
