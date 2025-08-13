import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ For status bar customization
import 'LockScreen.dart';

class PrivateVault extends StatelessWidget {
  const PrivateVault({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Size scr = MediaQuery.of(context).size;
    final double w = scr.width;
    final double h = scr.height;
    const double _designW = 390, _designH = 844;
    final double s = (w / _designW).clamp(0.0, h / _designH);

    // ✅ Background color based on theme
    final bgColor = isDark ? theme.scaffoldBackgroundColor : Colors.white;

    // ✅ Match status bar with this page background
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: bgColor, // same as page background
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Stack(
          children: [
            // 🔹 Header stays pinned at top
            Positioned(
              top: 45 * s,
              left: 16 * s,
              right: 16 * s,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.arrow_back,
                      size: 24 * s,
                      color: isDark
                          ? theme.colorScheme.onSurface
                          : const Color(0xFF2B2B2B),
                    ),
                  ),
                  SizedBox(width: 8 * s),
                  Text(
                    'Private Vault',
                    style: TextStyle(
                      fontFamily: 'FunnelDisplay',
                      fontWeight: FontWeight.w500,
                      fontSize: 16 * s,
                      height: 1,
                      letterSpacing: 0,
                      color: isDark
                          ? theme.colorScheme.onSurface
                          : const Color(0xFF2B2B2B),
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Centered content (excluding header)
            Center(
              child: Padding(
                padding: EdgeInsets.only(top: 10 * s),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      isDark
                          ? 'assets/images/dark-pv.webp'
                          : 'assets/images/pv.webp',
                      width: 44 * s,
                      height: 44 * s,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 30 * s),
                    Text(
                      'Enable Private Vault',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'FunnelDisplay',
                        fontWeight: FontWeight.w500,
                        fontSize: 20 * s,
                        height: 1,
                        letterSpacing: 0,
                        color: isDark
                            ? theme.colorScheme.onSurface
                            : const Color(0xFF2B2B2B),
                      ),
                    ),
                    SizedBox(height: 10 * s),
                    Text(
                      'Please Enable your private \nvault to Secure your Media',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 14 * s,
                        height: 1,
                        letterSpacing: 0,
                        color: isDark
                            ? theme.colorScheme.onSurface.withOpacity(0.7)
                            : const Color(0xFF484848),
                      ),
                    ),
                    SizedBox(height: 30 * s),

                    /// ✅ **Responsive Button**
                    LayoutBuilder(
                      builder: (context, constraints) {
                        // button width is ~65% of screen width (adjust as needed)
                        double buttonWidth = w * 0.65;
                        double buttonHeight = 44 * s;

                        return SizedBox(
                          width: buttonWidth,
                          height: buttonHeight,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => LockScreenSetup(
                                    cameFromVaultSetup: true,
                                    cameFromProtectedTab: false,
                                    appToUpdate: null,
                                    appId: '',
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isDark
                                  ? const Color.fromRGBO(65, 83, 94, 1)
                                  : const Color(0xFF02A4FF),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16 * s),
                              ),
                              elevation: 2,
                            ),
                            child: FittedBox(
                              fit: BoxFit.scaleDown, // ✅ Prevents overflow
                              child: Text(
                                'Enable Private Vault',
                                maxLines: 1, // ✅ Force single line
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: w * 0.04, // ✅ Responsive font
                                  fontWeight: FontWeight.w500,
                                  color: isDark
                                      ? theme.colorScheme.onSurface
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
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
