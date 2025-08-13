import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ For status bar customization
import '../widgets/PrivateVaultPopup.dart';

class PrivateVault1 extends StatefulWidget {
  final int initialTabIndex;

  const PrivateVault1({Key? key, this.initialTabIndex = 0}) : super(key: key);

  @override
  State<PrivateVault1> createState() => _PrivateVaultState();
}

class _PrivateVaultState extends State<PrivateVault1> {
  bool showPhotosGrid = false;
  late int selectedIndex;
  final List<String> tabs = ['Photos', 'Videos', 'Music'];

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialTabIndex;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Size scr = MediaQuery.of(context).size;
    final double w = scr.width;
    final double h = scr.height;
    const double _designW = 390, _designH = 844;
    final double s = (w / _designW).clamp(0.0, h / _designH);

    // ✅ Page background color
    final bgColor = isDark ? theme.scaffoldBackgroundColor : Colors.white;
    final primaryTextColor = isDark ? theme.colorScheme.onSurface : const Color(0xFF2B2B2B);

    // ✅ Match status bar with page background
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: bgColor, // Same as this page background
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Stack(
          children: [
            // 🔹 Header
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
                      color: primaryTextColor,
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
                      color: primaryTextColor,
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Tabs
            Positioned(
              top: 95 * s,
              left: (w - (280 * s)) / 2,
              child: Container(
                width: 280 * s,
                height: 40 * s,
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color.fromRGBO(173, 180, 184, 1)
                      : const Color(0xFFE4F5FF),
                  borderRadius: BorderRadius.circular(86 * s),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(tabs.length, (index) {
                    bool isSelected = selectedIndex == index;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? (isDark
                                ? const Color.fromRGBO(65, 83, 94, 1)
                                : const Color(0xFF02A4FF))
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(86 * s),
                          ),
                          child: Text(
                            tabs[index],
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              fontSize: 12 * s,
                              height: 1,
                              letterSpacing: 0,
                              color: isSelected
                                  ? Colors.white
                                  : primaryTextColor,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),

            // 🔹 Center Content
            if (!showPhotosGrid)
              Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 20 * s),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/5204685_Vault 1.webp',
                        width: 290 * s,
                        height: 200 * s,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: 20 * s),
                      Text(
                        'You have no secured images.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: 14 * s,
                          height: 1,
                          letterSpacing: 0,
                          color: primaryTextColor,
                        ),
                      ),
                      SizedBox(height: 10 * s),

                      ElevatedButton(
                        onPressed: () async {
                          final result = await showDialog(
                            context: context,
                            barrierDismissible: true,
                            builder: (context) => PrivateVaultPopup(
                              tabType: tabs[selectedIndex].toLowerCase(),
                            ),
                          );

                          if (result == 'photos' && selectedIndex == 0) {
                            setState(() {
                              showPhotosGrid = true;
                            });
                          } else if (result == 'videos' && selectedIndex == 1) {
                            Navigator.pushReplacementNamed(context, '/videoGallery');
                          } else if (result == 'music' && selectedIndex == 2) {
                            Navigator.pushReplacementNamed(context, '/musicGallery');
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDark
                              ? const Color.fromRGBO(65, 83, 94, 1)
                              : const Color(0xFF02A4FF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16 * s),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 24 * s,
                            vertical: 10 * s,
                          ),
                          elevation: 2,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/images/gridicons_add.webp',
                              width: 20 * s,
                              height: 20 * s,
                            ),
                            SizedBox(width: 10 * s),
                            Text(
                              'Add Files',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 18 * s,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? primaryTextColor
                                    : Colors.white,
                              ),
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
    );
  }
}
