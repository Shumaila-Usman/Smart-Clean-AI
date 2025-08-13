import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ For status bar control
import 'IntruderSnap.dart';

class IntruderSnapsGalleryPage extends StatefulWidget {
  final bool showDialogOnStart;

  const IntruderSnapsGalleryPage({Key? key, this.showDialogOnStart = false})
      : super(key: key);

  @override
  State<IntruderSnapsGalleryPage> createState() =>
      _IntruderSnapsGalleryPageState();
}

class _IntruderSnapsGalleryPageState extends State<IntruderSnapsGalleryPage> {
  final List<String> snaps = [
    '',
    '',
    'assets/images/charge2.webp',
    'assets/images/charge3.webp',
    'assets/images/charge4.webp',
    '',
    '',
    'assets/images/charge2.webp',
    'assets/images/charge3.webp',
    'assets/images/charge4.webp',
    '',
    '',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.showDialogOnStart) {
      Future.delayed(Duration.zero, () {
        _showDisableIntruderSnapDialog(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🎨 THEME SETUP
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bgColor = isDark ? const Color(0xFF111111) : Colors.white;
    final primaryTextColor =
    isDark ? theme.colorScheme.onSurface : const Color(0xFF2B2B2B);
    final secondaryTextColor =
    isDark ? Colors.grey.shade400 : const Color(0xFF484848);

    // ✅ Set status bar color to match background for this page
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: bgColor, // ✅ Same as page background
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    // 🎯 Get screen width once
    final screenWidth = MediaQuery.of(context).size.width;

    // 🎯 Decide crossAxisCount based on screen width
    int crossAxisCount = 2;
    if (screenWidth >= 1200) {
      crossAxisCount = 6;
    } else if (screenWidth >= 900) {
      crossAxisCount = 5;
    } else if (screenWidth >= 600) {
      crossAxisCount = 4;
    } else if (screenWidth >= 400) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 2;
    }

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: Text(
          'Intruder Snaps',
          style: TextStyle(
            color: primaryTextColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryTextColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert, color: primaryTextColor),
            onSelected: (value) {
              if (value == 'disable') {
                _showDisableIntruderSnapDialog(context);
              }
            },
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem<String>(
                  value: 'disable',
                  child: Text(
                    'Disable Intruder Snap',
                    style: TextStyle(color: primaryTextColor),
                  ),
                ),
              ];
            },
            color: isDark ? const Color(0xFF222222) : Colors.white,
          ),
        ],
      ),
      body: snaps.isEmpty
          ? _buildNoSnapsMessage(primaryTextColor, secondaryTextColor)
          : Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: snaps.length,
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // Exactly 3 items per row
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9, // Adjust for image height
          ),
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                snaps[index],
                fit: BoxFit.cover,
              ),
            );
          },
        ),
      ),
    );
  }

  /// ✅ No Snaps Message with THEME support
  Widget _buildNoSnapsMessage(
      Color primaryTextColor, Color secondaryTextColor) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'No Intruder Snaps Found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: primaryTextColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Your phone is secure, no intruders snaps found',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: secondaryTextColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showDisableIntruderSnapDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          contentPadding:
          const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 24.0),
          content: Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFEBEE),
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      '',
                      width: 60,
                      height: 60,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Disable Intruder Snap?',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 20.15,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Are you sure you want to disable the intruder snap feature?',
                    style: TextStyle(
                        fontSize: 16.79,
                        fontWeight: FontWeight.w400),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () =>
                            Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          backgroundColor:
                          const Color(0xFFC0D9FF),
                          shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(8)),
                        ),
                        child: const Text(
                          'No',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                              const IntruderSnapScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(0xFF4F83E9),
                          shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(8)),
                        ),
                        child: const Text(
                          'Yes',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Positioned(
                right: 0,
                top: 0,
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Colors.blueAccent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
