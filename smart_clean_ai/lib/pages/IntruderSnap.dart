import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ Needed for status bar customization
import '../widgets/DisableIntruderPopup.dart';
import 'LockScreen.dart';

class IntruderSnapScreen extends StatefulWidget {
  const IntruderSnapScreen({Key? key}) : super(key: key);

  @override
  State<IntruderSnapScreen> createState() => _IntruderSnapScreenState();
}

class _IntruderSnapScreenState extends State<IntruderSnapScreen> {
  bool _isSnapEnabled = false;
  bool _showGrid = false;

  // ✅ Store last selected menu value
  String _lastSelectedValue = '';

  @override
  Widget build(BuildContext context) {
    final Size scr = MediaQuery.of(context).size;
    final double w = scr.width;
    final double h = scr.height;
    const double _designW = 390, _designH = 844;
    final double s = (w / _designW).clamp(0.0, h / _designH);

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bgColor = isDark ? const Color(0xFF111111) : Colors.white;
    final primaryTextColor =
    isDark ? theme.colorScheme.onSurface : const Color(0xFF2B2B2B);
    final secondaryTextColor =
    isDark ? Colors.grey.shade400 : const Color(0xFF484848);

    // ✅ Make status bar match this page background
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: bgColor, // ✅ Same as page background
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  // 🔹 Header
                  Positioned(
                    top: 45 * s,
                    left: 16 * s,
                    right: 16 * s,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _isSnapEnabled = false;
                                  _showGrid = false;
                                });
                                Navigator.pop(context);
                              },
                              child: Icon(
                                Icons.arrow_back,
                                size: 24 * s,
                                color: primaryTextColor,
                              ),
                            ),
                            SizedBox(width: 8 * s),
                            Text(
                              'Intruder Snaps',
                              style: TextStyle(
                                fontFamily: 'FunnelDisplay',
                                fontWeight: FontWeight.w500,
                                fontSize: 16 * s,
                                height: 1,
                                color: primaryTextColor,
                              ),
                            ),
                          ],
                        ),

                        if (_showGrid)
                          PopupMenuButton<String>(
                            icon: Icon(Icons.more_vert,
                                size: 24 * s, color: primaryTextColor),
                            offset: Offset(0, 30 * s),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            color: isDark ? const Color(0xFF222222) : Colors.white,

                            onSelected: (value) async {
                              // ✅ Immediately set selected value & rebuild to show highlight
                              setState(() => _lastSelectedValue = value);

                              // Then trigger actual action
                              if (value == 'disable') {
                                await showDialog(
                                  context: context,
                                  barrierDismissible: true,
                                  builder: (ctx) => DisableIntruderPopup(
                                    onConfirm: () {
                                      Navigator.of(context).pop();
                                      setState(() {
                                        _isSnapEnabled = false;
                                        _showGrid = false;
                                      });
                                    },
                                  ),
                                );
                              } else if (value == 'empty') {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'All snaps deleted (mock)',
                                      style: TextStyle(
                                        color: isDark ? primaryTextColor : Colors.white,
                                      ),
                                    ),
                                    backgroundColor: isDark ? Colors.black : Colors.grey[800],
                                  ),
                                );
                              }
                            },

                            // ✅ Pass last selected value for highlight
                            itemBuilder: (context) => _buildCustomMenuItems(
                              isDark,
                              primaryTextColor,
                              _lastSelectedValue,
                            ),
                          ),
                      ],
                    ),
                  ),

                  // 🔹 Main Content
                  Positioned.fill(
                    top: 125 * s,
                    child: _isSnapEnabled
                        ? (_showGrid
                        ? _buildGrid(
                        w, s, primaryTextColor, secondaryTextColor)
                        : _buildSnapMessage(
                        s, primaryTextColor, secondaryTextColor))
                        : _buildEnablePrompt(
                        s, primaryTextColor, secondaryTextColor),
                  ),
                ],
              ),
            ),

            // 🔹 Bottom Banner
            _adBanner(w, h, isDark, primaryTextColor),
          ],
        ),
      ),
    );
  }

  // ✅ Accept selectedValue to highlight
  List<PopupMenuEntry<String>> _buildCustomMenuItems(
      bool isDark,
      Color textColor,
      String selectedValue,
      ) {
    return [
      _menuItem('disable', 'Disable Intruder', isDark, textColor, selectedValue),
      _menuItem('empty', 'Empty Snaps', isDark, textColor, selectedValue),
      _menuItem('settings', 'Setting', isDark, textColor, selectedValue),
    ];
  }

  PopupMenuItem<String> _menuItem(
      String value,
      String text,
      bool isDark,
      Color textColor,
      String selectedValue,
      ) {
    bool isPressed = false;

    return PopupMenuItem<String>(
      value: value,
      height: 36,
      padding: EdgeInsets.zero,
      child: StatefulBuilder(
        builder: (context, setStateSB) {
          return InkWell(
            onTapDown: (_) => setStateSB(() => isPressed = true),
            onTapCancel: () => setStateSB(() => isPressed = false),
            onTap: () {
              Navigator.pop(context, value);
            },
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: isPressed
                    ? (isDark
                    ? const Color.fromRGBO(92, 78, 78, 1)
                    : const Color.fromRGBO(237, 237, 237, 1))
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 13,
                  height: 1.2,
                  color: textColor,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEnablePrompt(
      double s, Color primaryTextColor, Color secondaryTextColor) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24 * s, vertical: 10 * s),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20 * s),
          Center(
            child: Image.asset(
              isDark ? 'assets/images/dark-Group.webp' : 'assets/images/Frame.webp',
              width: 192 * s,
              height: 188 * s,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 30 * s),
          Text(
            'Enable Intruder Snaps',
            style: TextStyle(
              fontFamily: 'FunnelDisplay',
              fontWeight: FontWeight.w500,
              fontSize: 18 * s,
              height: 1,
              color: primaryTextColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12 * s),
          Text(
            'We will take snapshots of intruders\nwhen they access your device',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              fontSize: 14 * s,
              height: 1,
              color: secondaryTextColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30 * s),
          SizedBox(
            width: 209 * s,
            height: 44 * s,
            child: ElevatedButton(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LockScreenSetup(
                      cameFromProtectedTab: false,
                      appId: '',
                      cameFromVaultSetup: false,
                      cameFromIntruderSnap: true,
                    ),
                  ),
                );

                if (result == true) {
                  setState(() {
                    _isSnapEnabled = true;
                    _showGrid = false;
                  });
                }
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
              child: Text(
                'Enable Intruder Snap',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 14 * s,
                  height: 26 / 14,
                  color: isDark ? primaryTextColor : Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSnapMessage(
      double s, Color primaryTextColor, Color secondaryTextColor) =>
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            _showGrid = true;
          });
        },
        child: SizedBox.expand(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'No Intruder Snaps Found',
                  style: TextStyle(
                    fontFamily: 'FunnelDisplay',
                    fontWeight: FontWeight.w500,
                    fontSize: 18 * s,
                    height: 1.2,
                    color: primaryTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 12 * s),
                Text(
                  'Your phone is secure, no\nintruders snaps found',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    fontSize: 14 * s,
                    height: 1.2,
                    color: secondaryTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );

  Widget _buildGrid(
      double w, double s, Color primaryTextColor, Color secondaryTextColor) {
    final List<String> images = [
      'assets/images/e1.webp',
      'assets/images/e2.webp',
      'assets/images/e3.webp',
      'assets/images/e4.webp',
      'assets/images/e5.webp',
      'assets/images/e6.webp',
    ];

    return SizedBox.expand(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 0.5 * s),
        child: GridView.builder(
          itemCount: images.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            return Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    images[index],
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    child: Text(
                      '03:24 PM 5/4/25',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                        fontSize: 10 * s,
                        height: 1,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _adBanner(double sw, double sh, bool isDark, Color textColor) =>
      Container(
        width: sw,
        height: sh * 0.115,
        color: isDark
            ? const Color.fromRGBO(32, 32, 32, 1)
            : const Color(0xFFF4F5F4),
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
