import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/ProtectionPopup.dart';

class AppLockPage extends StatefulWidget {
  final int defaultTabIndex; // 0 = Unprotected, 1 = Protected
  final String? appId;

  const AppLockPage({
    Key? key,
    required this.defaultTabIndex,
    this.appId,
  }) : super(key: key);

  @override
  State<AppLockPage> createState() => _AppLockPageState();
}

class _AppLockPageState extends State<AppLockPage> {
  static final List<AppItem> apps = [
    AppItem(id: '1', name: 'Chrome',   iconPath: 'assets/images/social.webp',   isLocked: true),
    AppItem(id: '2', name: 'Facebook', iconPath: 'assets/images/fb.webp', isLocked: true),
    AppItem(id: '3', name: 'Instagram',iconPath: 'assets/images/ig.webp',isLocked: true),
    AppItem(id: '4', name: 'Skype',    iconPath: 'assets/images/sk.webp',    isLocked: true),
    AppItem(id: '5', name: 'Whatsapp', iconPath: 'assets/images/whatsapp.webp', isLocked: true),
    AppItem(id: '6', name: 'Youtube',  iconPath: 'assets/images/youtube.webp',  isLocked: true),
    AppItem(id: '7', name: 'Snapchat', iconPath: 'assets/images/sc.webp', isLocked: false),
    AppItem(id: '8', name: 'Tiktok',   iconPath: 'assets/images/tiktok.webp',   isLocked: false),
  ];

  bool isLockedTabSelected = true;
  bool _initialised = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_initialised) return;
    _initialised = true;

    final bool cameFromProtectedTab = widget.defaultTabIndex == 1;
    isLockedTabSelected = cameFromProtectedTab;

    if (widget.appId != null) {
      final idx = apps.indexWhere((a) => a.id == widget.appId);
      if (idx != -1) {
        final item = apps[idx];
        isLockedTabSelected = item.isLocked;
      }
    }

    setState(() {});
  }

  void _handleAppStatusToggle(String appId, bool newStatus) {
    setState(() {
      final idx = apps.indexWhere((a) => a.id == appId);
      if (idx != -1) {
        apps[idx].isLocked = newStatus;
        isLockedTabSelected = newStatus; // jump to new tab
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const double _designW = 390, _designH = 844;
    final Size scr = MediaQuery.of(context).size;
    final double w = scr.width;
    final double h = scr.height;
    final double s = (w / _designW).clamp(0.0, h / _designH);

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // ✅ Background color for scaffold
    final Color bgColor =
    isDark ? theme.scaffoldBackgroundColor : Colors.white;

    // ✅ Status bar style matching background
    final statusBarStyle = SystemUiOverlayStyle(
      statusBarColor: bgColor, // match background
      statusBarIconBrightness:
      isDark ? Brightness.light : Brightness.dark, // icons contrast
      statusBarBrightness:
      isDark ? Brightness.dark : Brightness.light, // for iOS
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarStyle,
      child: Scaffold(
        backgroundColor: bgColor,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(top: 60 * s),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /* Tab buttons */
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16 * s),
                  child: Row(
                    children: [
                      _buildTabButton(
                        'Protected',
                        isLocked: true,
                        s: s,
                        w: w,
                        isDark: isDark,
                        theme: theme,
                      ),
                      SizedBox(width: 12 * s),
                      _buildTabButton(
                        'Unprotected',
                        isLocked: false,
                        s: s,
                        w: w,
                        isDark: isDark,
                        theme: theme,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 60 * s),

                /* Header */
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20 * s),
                  child: Text(
                    isLockedTabSelected ? 'Protected Apps' : 'Unprotected Apps',
                    style: TextStyle(
                      fontFamily: 'FunnelDisplay',
                      fontWeight: FontWeight.w500,
                      fontSize: 16 * s,
                      color: isDark
                          ? theme.colorScheme.onSurface // ✅ dark text
                          : Colors.black,               // ✅ light text
                    ),
                  ),
                ),
                SizedBox(height: 12 * s),

                /* List */
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, anim) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: Offset(isLockedTabSelected ? 1 : -1, 0),
                          end: Offset.zero,
                        ).animate(anim),
                        child: child,
                      );
                    },
                    child: _buildAppList(
                      key: ValueKey(isLockedTabSelected),
                      s: s,
                      isDark: isDark,
                      theme: theme,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton(
      String title, {
        required bool isLocked,
        required double s,
        required double w,
        required bool isDark,
        required ThemeData theme,
      }) {
    final bool selected = (isLockedTabSelected == isLocked);
    final double btnW = w * 0.34;
    final double btnH = w * 0.11;

    // ✅ Active tab color is ALWAYS the same
    final Color activeTabColor = const Color(0xFF02A4FF);

    final Color inactiveTabColor = isDark
        ? const Color.fromRGBO(40, 40, 40, 1)
        : const Color(0xFFE9E9E9);

    final Color activeTextColor = Colors.white;

    final Color inactiveTextColor = isDark
        ? theme.colorScheme.onSurface.withOpacity(0.7)
        : const Color(0xFF2B2B2B);

    return GestureDetector(
      onTap: () => setState(() => isLockedTabSelected = isLocked),
      child: Container(
        width: btnW,
        height: btnH,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? activeTabColor : inactiveTabColor,
          borderRadius: BorderRadius.circular(16 * s),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
            fontSize: 16 * s,
            color: selected ? activeTextColor : inactiveTextColor,
          ),
        ),
      ),
    );
  }

  Widget _buildAppList({
    required Key key,
    required double s,
    required bool isDark,
    required ThemeData theme,
  }) {
    final visible =
    apps.where((a) => a.isLocked == isLockedTabSelected).toList();

    return ListView.builder(
      key: key,
      itemCount: visible.length,
      padding: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 12 * s),
      itemBuilder: (_, i) {
        final app = visible[i];
        return Padding(
          padding: EdgeInsets.only(bottom: 4 * s),
          child: ListTile(
            contentPadding:
            EdgeInsets.symmetric(horizontal: 14 * s, vertical: 6 * s),
            leading:
            Image.asset(app.iconPath, width: 30 * s, height: 30 * s),
            title: Text(
              app.name,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                fontSize: 15 * s,
                color: isDark
                    ? theme.colorScheme.onSurface // ✅ dark text
                    : Colors.black,               // ✅ light text
              ),
            ),
            trailing: isLockedTabSelected
                ? Image.asset('assets/images/locked.webp',
                width: 22 * s, height: 22 * s)
                : null,
            onTap: () => showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => ProtectionPopup(
                isCurrentlyProtected: app.isLocked,
                appToUpdate: app,
                cameFromProtectedTab: isLockedTabSelected,
                appId: app.id,
                onConfirm: () =>
                    _handleAppStatusToggle(app.id, !app.isLocked),
              ),
            ),
          ),
        );
      },
    );
  }
}

class AppItem {
  final String id;
  final String name;
  final String iconPath;
  bool isLocked;

  AppItem({
    required this.id,
    required this.name,
    required this.iconPath,
    required this.isLocked,
  });
}
