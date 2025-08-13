import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ManageApps extends StatefulWidget {
  final int defaultTabIndex;
  final String? appId;

  const ManageApps({
    Key? key,
    required this.defaultTabIndex,
    this.appId,
  }) : super(key: key);

  @override
  State<ManageApps> createState() => _ManageAppsState();
}

class _ManageAppsState extends State<ManageApps> {
  static final List<AppItem> apps = [
    AppItem(id: '1', name: 'Chrome', iconPath: 'assets/images/social.webp', size: '20MB'),
    AppItem(id: '2', name: 'Facebook', iconPath: 'assets/images/fb.webp', size: '1.2GB'),
    AppItem(id: '3', name: 'Instagram', iconPath: 'assets/images/ig.webp', size: '55GB'),
    AppItem(id: '4', name: 'Skype', iconPath: 'assets/images/sk.webp', size: '20MB'),
    AppItem(id: '7', name: 'Snapchat', iconPath: 'assets/images/sc.webp', size: '2.8GB'),
  ];

  String _formatAppSize(String size) {
    return size
        .replaceAllMapped(RegExp(r'(\d+\.?\d*)\s*(GB|MB)', caseSensitive: false), (match) {
      return '${match[1]} ${match[2]?.toUpperCase()}';
    });
  }

  String selectedApkOption = 'Installed APKs';
  String _getSelectedSize() {
    double totalSize = 0;

    for (final app in apps) {
      if (app.isSelectedInstalled) {
        final sizeStr = app.size.toUpperCase();
        if (sizeStr.endsWith("GB")) {
          totalSize += double.tryParse(sizeStr.replaceAll("GB", "").trim()) ?? 0;
        } else if (sizeStr.endsWith("MB")) {
          totalSize += (double.tryParse(sizeStr.replaceAll("MB", "").trim()) ?? 0) / 1024;
        }
      }
    }

    return "${totalSize.toStringAsFixed(2)} GB";
  }


  final List<String> apkOptions = [
    'Installed APKs',
    'Not yet installed APKs',
  ];
  void _applyApkDropdownSelection() {
    for (int i = 0; i < apps.length; i++) {
      if (selectedApkOption == 'Installed APKs') {
        apps[i].isSelectedApk = (i == 0 || i == 1);
      } else if (selectedApkOption == 'Not yet installed APKs') {
        apps[i].isSelectedApk = (i >= 2);
      }
    }
  }


  bool isDropdownOpen = false;
  @override
  void initState() {
    super.initState();

    if (!isInstalledTabSelected) {
      _applyApkDropdownSelection();
    }

  }


  bool isInstalledTabSelected = true; // true = Installed, false = APK Files

  @override
  Widget build(BuildContext context) {
    const double _designW = 390, _designH = 844;
    final Size scr = MediaQuery.of(context).size;
    final double w = scr.width;
    final double h = scr.height;
    final double s = (w / _designW).clamp(0.0, h / _designH);

    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    // ✅ Dark mode colors
    final bgColor = isDark ? theme.scaffoldBackgroundColor : Colors.white;
    final textColor = isDark ? theme.colorScheme.onSurface : const Color(0xFF2B2B2B);

    // ✅ Make status bar match page background
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: bgColor, // match page background
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 45 * s),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Top Bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16 * s),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.arrow_back, size: 24 * s, color: textColor),
                    ),
                    SizedBox(width: 8 * s),
                    Text(
                      'Manage Apps',
                      style: TextStyle(
                        fontFamily: 'Funnel Display',
                        fontWeight: FontWeight.w500,
                        fontSize: 16 * s,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24 * s),

              // ✅ Tabs
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16 * s),
                child: Row(
                  children: [
                    _buildTabButton('Installed', installedTab: true, s: s, w: w, isDark: isDark, textColor: textColor),
                    SizedBox(width: 9 * s),
                    _buildTabButton('APK Files', installedTab: false, s: s, w: w, isDark: isDark, textColor: textColor),
                  ],
                ),
              ),

              Expanded(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        if (!isInstalledTabSelected) ...[
                          // ✅ Dropdown for APK files
                          Padding(
                            padding: EdgeInsets.fromLTRB(16 * s, 16 * s, 16 * s, 0),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isDropdownOpen = !isDropdownOpen;
                                });
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 8 * s, horizontal: 24 * s),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? (isDropdownOpen
                                      ? const Color.fromRGBO(57, 68, 74, 1) // OPENED dark color
                                      : const Color.fromRGBO(180, 179, 179, 1)) // CLOSED dark color
                                      : const Color(0xFFE6EAED), // light mode stays same
                                  borderRadius: BorderRadius.circular(34 * s),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      selectedApkOption,
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12 * s,
                                        height: 1.0,
                                        letterSpacing: 0.0,
                                        color: isDark
                                            ? theme.colorScheme.onSurface // dark theme text color
                                            : textColor, // light mode same as before
                                      ),
                                    ),
                                    Icon(
                                      isDropdownOpen
                                          ? Icons.keyboard_arrow_up_outlined
                                          : Icons.keyboard_arrow_down_outlined,
                                      color: isDark
                                          ? theme.colorScheme.onSurface
                                          : textColor,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          if (isDropdownOpen)
                            Padding(
                              padding: EdgeInsets.only(top: 6 * s),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  width: w - 40 * s,
                                  margin: EdgeInsets.symmetric(horizontal: 20 * s),
                                  padding: EdgeInsets.symmetric(vertical: 4 * s),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color.fromRGBO(180, 179, 179, 1) // dropdown menu bg in dark mode
                                        : const Color(0xFFF2F2F2), // light mode stays same
                                    borderRadius: BorderRadius.circular(6 * s),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: apkOptions.map((option) {
                                      return GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            selectedApkOption = option;
                                            _applyApkDropdownSelection();
                                            isDropdownOpen = false;
                                          });
                                        },
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 12 * s, horizontal: 24 * s),
                                          child: Text(
                                            option,
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontWeight: FontWeight.w400,
                                              fontSize: 12 * s,
                                              height: 1.0,
                                              letterSpacing: 0.0,
                                              color: isDark
                                                  ? theme.colorScheme.onSurface // dark mode text color
                                                  : textColor, // light mode stays same
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ),
                        ] else
                          SizedBox(height: 12 * s),


                        // ✅ App List
                        Expanded(
                          child: _buildAppList(
                            key: ValueKey(isInstalledTabSelected ? 'installed' : 'apk'),
                            s: s,
                            textColor: textColor,
                          ),
                        ),
                        SizedBox(height: 70 * s),
                      ],
                    ),

                    // ✅ Bottom uninstall button (unchanged)
                    // ✅ Bottom uninstall button
                    Positioned(
                      bottom: 36 * s,
                      left: (w - 209 * s) / 2,
                      child: Container(
                        width: 209 * s,
                        height: 48 * s,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color.fromRGBO(65, 83, 94, 1) // dark mode background
                              : const Color(0xFF02A4FF),           // light mode background
                          borderRadius: BorderRadius.circular(16 * s),
                        ),
                        child: TextButton(
                          onPressed: () {
                            // uninstall logic
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16 * s),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'Uninstall ${_getSelectedSize()} Data',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                                fontSize: 14 * s,
                                height: 26 / 14,
                                letterSpacing: 0.0,
                                color: isDark
                                    ? theme.colorScheme.onSurface // dark mode text color
                                    : Colors.white,               // light mode text color
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildAppList({
    required Key key,
    required double s,
    required Color textColor,
  }) {
    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    return ListView.builder(
      key: key,
      itemCount: apps.length,
      padding: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 12 * s),
      itemBuilder: (_, i) {
        final app = apps[i];
        final bool isSelected = isInstalledTabSelected
            ? (app.isSelectedInstalled == true)
            : (app.isSelectedApk == true);

        // ✅ Dynamic selected colors based on theme
        final Color selectedBg = isDark
            ? const Color.fromRGBO(32, 42, 48, 1) // dark mode bg
            : const Color(0xFFF5FAFD);            // light mode bg

        final Color selectedBorder = isDark
            ? const Color.fromRGBO(238, 244, 248, 1) // dark mode border
            : const Color(0xFFEEF4F8);               // light mode border

        return Padding(
          padding: EdgeInsets.only(bottom: 6 * s),
          child: GestureDetector(
            onTap: () {
              if (isInstalledTabSelected) {
                setState(() {
                  app.isSelectedInstalled = !app.isSelectedInstalled;
                });
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? selectedBg : Colors.transparent,
                border: isSelected
                    ? Border.all(color: selectedBorder, width: 1) // ✅ width 1 px
                    : null,
                borderRadius: BorderRadius.circular(12 * s),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 14 * s, vertical: 1 * s),
                leading: Image.asset(app.iconPath, width: 30 * s, height: 30 * s),
                title: Text(
                  app.name,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                    fontSize: 15 * s,
                    color: textColor,
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _formatAppSize(app.size),
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                        fontSize: 12 * s,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: textColor,
                      ),
                    ),
                    SizedBox(width: 8 * s),
                    Image.asset(
                      isSelected
                          ? 'assets/images/Frame 108.webp'
                          : 'assets/images/Uncheck.webp',
                      width: 24 * s,
                      height: 24 * s,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabButton(
      String title, {
        required bool installedTab,
        required double s,
        required double w,
        required bool isDark,
        required Color textColor,
      }) {
    final bool selected = (isInstalledTabSelected == installedTab);

    // Dark mode tab colors
    final Color darkActiveColor = const Color.fromRGBO(65, 83, 94, 1);
    final Color darkInactiveColor = const Color.fromRGBO(180, 179, 179, 1);

    final Color bgColor = isDark
        ? (selected ? darkActiveColor : darkInactiveColor)
        : (selected ? const Color(0xFF02A4FF) : const Color(0xFFE9E9E9));

    final Color tabTextColor = isDark
        ? textColor // always use dark theme primary text color
        : (selected ? Colors.white : const Color(0xFF2B2B2B));

    return GestureDetector(
      onTap: () {
        setState(() {
          isInstalledTabSelected = installedTab;
          if (!isInstalledTabSelected) {
            selectedApkOption = 'Installed APKs';
            _applyApkDropdownSelection();
          }
        });
      },
      child: Container(
        width: 150 * s,
        height: 44 * s,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(170 * s),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
            fontSize: 16 * s,
            color: tabTextColor,
          ),
        ),
      ),
    );
  }

}
class AppItem {
  final String id;
  final String name;
  final String iconPath;
  bool isSelected;
  final String size;
  bool isLocked;
  bool isSelectedInstalled;
  bool isSelectedApk;

  AppItem({
    required this.id,
    required this.name,
    this.size='20MB',
    required this.iconPath,
    this.isSelected = false,
    this.isLocked=false,
    this.isSelectedInstalled = false,
    this.isSelectedApk = false,
  });
}
