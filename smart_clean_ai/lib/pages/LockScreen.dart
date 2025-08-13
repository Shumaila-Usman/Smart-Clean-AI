import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ Added for status bar control
import '../widgets/custom_pattern_lock.dart';
import 'AppProtection.dart';
import 'IntruderSnap.dart';
import 'IntruderSnap2.dart';
import 'PrivateVault.dart';
import 'PrivateVault1.dart';

class LockScreenSetup extends StatefulWidget {
  final bool cameFromProtectedTab;
  final AppItem? appToUpdate;
  final String appId;
  final bool cameFromVaultSetup;
  final bool cameFromIntruderSnap;
  const LockScreenSetup({
    super.key,
    required this.cameFromProtectedTab,
    this.appToUpdate,
    required this.appId,
    this.cameFromVaultSetup = false,
    this.cameFromIntruderSnap = false,
  });

  @override
  State<LockScreenSetup> createState() => _LockScreenSetupState();
}

class _LockScreenSetupState extends State<LockScreenSetup> {
  List<int> _pattern = [];
  String _patternInstruction = 'Draw Your Pattern';

  void _onPatternCompleted(List<int> pattern) {
    if (pattern.length < 3) {
      setState(() {
        _patternInstruction = 'Draw Your Pattern Again';
      });
      return;
    }

    setState(() => _pattern = pattern);

    Future.delayed(const Duration(milliseconds: 300), () {
      widget.appToUpdate?.isLocked = !widget.cameFromProtectedTab;

      if (widget.cameFromVaultSetup) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => PrivateVault1()),
        );
      } else if (widget.cameFromIntruderSnap) {
        Navigator.of(context).pop(true); // 🔹 Return a value to previous screen
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => AppLockPage(
              defaultTabIndex: widget.cameFromProtectedTab ? 0 : 1,
              appId: widget.appId,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // ✅ MATCH STATUS BAR COLOR TO BACKGROUND
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final Color pageBackground = isDark
        ? theme.scaffoldBackgroundColor
        : const Color(0xFF07A6FF);

    // ✅ Set status bar color & icon brightness only for this screen
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: pageBackground,
      statusBarIconBrightness:
      isDark ? Brightness.light : Brightness.light, // ✅ always white icons
      statusBarBrightness: Brightness.dark, // for iOS
    ));

    // ── rest of your existing code unchanged ──
    const double _designW = 390;
    const double _designH = 844;

    final Size screen = MediaQuery.of(context).size;
    final double w = screen.width;
    final double h = screen.height;
    final double s = (w / _designW).clamp(0.0, h / _designH);

    final double gridW = w * 0.75;
    final double gridH = 285 * s;
    final double gridTop = 378 * s;
    final double gridLeft = (w - gridW) / 2;
    final double dotR = 8 * s;

    return Scaffold(
      backgroundColor: pageBackground, // ✅ same as status bar
      body: SafeArea(
        child: Stack(
          children: [
            // ... ✅ all your original content remains unchanged
            // Header Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.05, vertical: h * 0.035),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back, size: 24 * s, color: Colors.white),
                  ),
                  SizedBox(width: w * 0.025),
                  Text(
                    widget.cameFromProtectedTab
                        ? 'Photo Compression'
                        : 'Setup App Lock',
                    style: TextStyle(
                      fontFamily: 'FunnelDisplay',
                      fontWeight: FontWeight.w500,
                      fontSize: 16 * s,
                      height: 1.0,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  Image.asset(
                    'assets/images/icon-park-solid_setting.webp',
                    width: 35 * s,
                    height: 35 * s,
                  ),
                ],
              ),
            ),

            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(top: 211 * s),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 50 * s,
                      height: 68 * s,
                      child: const Image(
                        image: AssetImage('assets/images/padlock.webp'),
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 44 * s), // Vertical spacing between image and text
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: w * 0.08),
                      child:GestureDetector(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => AppLockPage(
                                defaultTabIndex: widget.cameFromProtectedTab ? 1 : 0,
                              ),
                            ),
                          );
                        },
                        child: Text(
                          _patternInstruction,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w500,
                            fontSize: 16 * s,
                            height: 1.0,
                            letterSpacing: 0,
                            color: isDark
                                ? theme.textTheme.bodyLarge?.color // primary text in dark mode
                                : Colors.white,

                          ),
                        ),
                      ),

                    ),

                  ],
                ),
              ),
            ),


            // ➍  Centred pattern grid (unchanged)
            Positioned(
              top:  gridTop,
              left: gridLeft,
              child: SizedBox(
                width:  gridW,
                height: gridH,
                child: CustomPatternLock(
                  selectedColor:    Colors.white,
                  notSelectedColor: Colors.white,
                  onInputComplete:  _onPatternCompleted,
                  dimension:        3,
                  pointRadius:      dotR,
                  relativePadding:  0.3,
                  showInput:        true,
                  fillPoints:       true,
                  lineWidth:        8.0 * s,
                ),
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              // 👇 no bottom padding → banner flush with bottom edge
              child: _adBanner(w, h),
            ),
          ],
        ),
      ),
    );
  }

  Widget _adBanner(double sw, double sh) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: sw,
      height: sh * 0.115,
      color: isDark ? const Color.fromRGBO(32, 32, 32, 1) : const Color(0xFFF4F5F4),
      alignment: Alignment.center,
      child: Text(
        'Banner Ad Display',
        style: TextStyle(
          color: isDark
              ? const Color.fromRGBO(194, 194, 194, 1)
              : const Color(0xFFC2C2C2),
          fontSize: sw * 0.045,
          fontWeight: FontWeight.w500,
          fontFamily: "FunnelDisplay",
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

}

class PasswordLockScreen extends StatefulWidget {
  final bool cameFromProtectedTab;
  final String appId;
  final AppItem? appToUpdate;
  final bool cameFromVaultSetup;
  final bool cameFromIntruderSnap;
  const PasswordLockScreen({
    super.key,
    required this.cameFromProtectedTab,
    this.appToUpdate,
    required this.appId,
    this.cameFromVaultSetup=false,  this.cameFromIntruderSnap = false,
  });
  @override
  State<PasswordLockScreen> createState() => _PasswordLockScreenState();
}

class _PasswordLockScreenState extends State<PasswordLockScreen> {
  String enteredPin = '';

  void _onKeyboardTap(String value) {
    if (enteredPin.length < 4) {
      setState(() {
        enteredPin += value;
      });

      if (enteredPin.length == 4) {
        Future.delayed(const Duration(milliseconds: 200), _validatePin);
      }
    }
  }

  void _validatePin() {
    if (enteredPin.length == 4) {
      Future.delayed(const Duration(milliseconds: 200), () {
        widget.appToUpdate?.isLocked = !widget.cameFromProtectedTab;

        if (widget.cameFromVaultSetup) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const PrivateVault1()),
          );
        } else if (widget.cameFromIntruderSnap) {
          Navigator.of(context).pop(true); // 🔹 Return a value to previous screen

        } else {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => AppLockPage(
                defaultTabIndex: widget.cameFromProtectedTab ? 0 : 1,
                appId: widget.appId,
              ),
            ),
          );
        }
      });
    }
  }


  void _deletePin() {
    if (enteredPin.isNotEmpty) {
      setState(() {
        enteredPin = enteredPin.substring(0, enteredPin.length - 1);
      });
    }
  }

  Widget _buildPinDots(double s) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SizedBox(
      width: 112 * s,
      height: 16 * s,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(4, (i) {
          return Container(
            width: 16 * s,
            height: 16 * s,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i < enteredPin.length
                  ? (isDark ? Colors.white : Colors.white)
                  : Colors.transparent,
              border: Border.all(
                color: isDark ? Colors.white : Colors.white,
                width: 2,
              ),

            ),
          );
        }),
      ),
    );
  }

  Widget _buildNumberButton(String number, double s) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => _onKeyboardTap(number),
      child: SizedBox(
        width: 80 * s,
        height: 80 * s,
        child: Center(
          child: Text(
            number,
            style: TextStyle(fontSize: 32 * s,color: isDark ? Colors.white : Colors.white,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Responsive metrics like pattern screen
    const double _designW = 390;
    const double _designH = 900;
    final Size screen = MediaQuery.of(context).size;
    final double w = screen.width;
    final double h = screen.height;
    final double s = (w / _designW).clamp(0.0, h / _designH);

    final double gridW = w * 0.85;
    final double gridTop = 305* s;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color pageBackground = isDark
        ? theme.scaffoldBackgroundColor
        : const Color(0xFF07A6FF);

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: pageBackground,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ));

    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? Theme.of(context).scaffoldBackgroundColor
          : const Color(0xFF07A6FF),

      body: SafeArea(
        child: Stack(
          children: [
            // Header Row (same as pattern)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.05, vertical: h * 0.035),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back, size: 24 * s, color: Colors.white),
                  ),
                  SizedBox(width: w * 0.025),
                  Text(
                  widget.cameFromProtectedTab ? 'Photo Compression' : 'Setup App Lock',
                  style: TextStyle(
                  fontFamily: 'FunnelDisplay',
                  fontWeight: FontWeight.w500,
                  fontSize: 16 * s,
                  height: 1.0,
                  letterSpacing: 0,
                  color: Colors.white,  // ✅ Always white, independent of dark/light mode
                  ),
                  ),


                  const Spacer(),
                  Image.asset(
                    'assets/images/icon-park-solid_setting.webp',
                    width: 35* s,
                    height: 35 * s,
                  ),
                ],
              ),
            ),

            // Padlock & "Draw Your Pin"
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(top: 180 * s),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 50 * s,
                      height: 68 * s,
                      child: const Image(
                        image: AssetImage('assets/images/padlock.png'),
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 30 * s),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: w * 0.08),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => AppLockPage(
                                defaultTabIndex: widget.cameFromProtectedTab ? 1 : 0,
                                appId:widget.appId,
                              ),
                            ),
                          );
                        },
                        child: Text(
                          'Draw Your Pin',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w500,
                            fontSize: 16 * s,
                            height: 1.0,
                            letterSpacing: 0,
                            color: isDark
                                ? theme.textTheme.bodyLarge?.color
                                : Colors.white,

                          ),
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ),

            // PIN Dot + Keyboard Grid
            Positioned(
              top: gridTop,
              left: (w - gridW) / 2,
              child: SizedBox(
                width: gridW,
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    _buildPinDots(s),
                    SizedBox(height: 24 * s),
                    for (var row in [
                      ['1', '2', '3'],
                      ['4', '5', '6'],
                      ['7', '8', '9'],
                      ['', '0', '']
                    ])
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: row.map((value) {
                            if (value == '') return SizedBox(width: 80 * s, height: 80 * s);
                            if (value == '⌫') {
                              return GestureDetector(
                                onTap: _deletePin,
                                child: SizedBox(
                                  width: 80 * s,
                                  height: 80 * s,
                                  child: Center(
                                    child: Icon(Icons.backspace_outlined, color: Colors.white, size: 32 * s),
                                  ),
                                ),
                              );
                            }
                            return _buildNumberButton(value, s);
                          }).toList(),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Bottom Banner
            Align(
              alignment: Alignment.bottomCenter,
              child: _adBanner(w, h),
            ),
          ],
        ),
      ),
    );
  }

  Widget _adBanner(double sw, double sh) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: sw,
      height: sh * 0.115,
      color: isDark
          ? const Color.fromRGBO(32, 32, 32, 1)  // ✅ same as pattern screen dark mode
          : const Color(0xFFF4F5F4),             // ✅ keep same light mode
      alignment: Alignment.center,
      child: Text(
        'Banner Ad Display',
        style: TextStyle(
          color: isDark
              ? const Color.fromRGBO(194, 194, 194, 1)  // ✅ same dark mode text color as pattern screen
              : const Color(0xFFC2C2C2),                // ✅ same light mode text color
          fontSize: sw * 0.045,
          fontWeight: FontWeight.w500,
          fontFamily: "FunnelDisplay",
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

}

