import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:provider/provider.dart';
import '../core/themeProvider.dart';
import 'HomeScreen1.dart';
import 'Widgets.dart';
import '../widgets/bottom_nav_bar.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool usePin = true;
  bool removeAfterImport = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    const designW = 390.0, designH = 844.0;
    final Size screen = MediaQuery.of(context).size;
    final double w = screen.width;
    final double h = screen.height;
    final double s = (w / designW).clamp(0.0, h / designH);

    // ✅ Theme-aware background
    final backgroundColor = theme.colorScheme.background;
    final primaryTextColor = theme.colorScheme.onBackground;

    // ✅ Status bar matches the current background
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: backgroundColor, // same as page background
        statusBarIconBrightness:
        isDark ? Brightness.light : Brightness.dark, // icons visible
        statusBarBrightness:
        isDark ? Brightness.dark : Brightness.light, // for iOS
      ),
    );

    return Scaffold(
      backgroundColor: backgroundColor, // ✅ background adapts to theme
      body: Stack(
        children: [
          SafeArea(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16 * s),
              children: [

                SizedBox(height: 30 * s), // ✅ smaller top padding, moves header upwards

                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.arrow_back,
                        size: 24 * s,
                        color: primaryTextColor,
                      ),
                    ),
                    SizedBox(width: 10 * s),
                    Text(
                      'Setting',
                      style: TextStyle(
                        fontFamily: 'FunnelDisplay',
                        fontWeight: FontWeight.w500,
                        fontSize: 17 * s,  // ✅ slightly more visible on all screens
                        height: 1.0,
                        color: primaryTextColor,
                      ),
                    ),
                  ],
                ),



                SizedBox(height: 20 * s),
// Premium Banner
                // Premium Banner
                LayoutBuilder(
                  builder: (context, constraints) {
                    final double containerW = constraints.maxWidth;
                    final double cs = containerW / 390.0; // scale relative to base design width
                    final double containerH =
                    (containerW * 0.45).clamp(140, 240); // responsive height

                    return Container(
                      width: containerW,
                      height: containerH,
                      padding: EdgeInsets.all((20 * cs).clamp(14, 28)),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color.fromRGBO(255, 199, 45, 0.8),
                            Color.fromRGBO(255, 199, 45, 0.1),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.circular((16 * cs).clamp(12, 24)),
                      ),
                      child: Stack(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // ✅ Title
                                    Text(
                                      'Unlock Unlimited\nAccess',
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w600,
                                        fontSize: (18 * cs).clamp(16, 22),
                                        height: 1.3,
                                        color: isDark
                                            ? theme.colorScheme.onBackground
                                            : Colors.black,
                                      ),
                                    ),

                                    SizedBox(height: (6 * cs).clamp(6, 10)),

                                    // ✅ Subtitle
                                    Text(
                                      'Enjoy unlimited access with ad‑free features',
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w400,
                                        fontSize: (10 * cs).clamp(9, 13),
                                        height: 1.4,
                                        color: isDark
                                            ? theme.colorScheme.onSurfaceVariant
                                            : Colors.black54,
                                      ),
                                    ),

                                    // ✅ Spacer forces button towards middle consistently
                                    Spacer(),

                                    // ✅ Add More Button
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: ElevatedButton(
                                        onPressed: () {},
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: theme.brightness == Brightness.dark
                                              ? const Color.fromRGBO(132, 112, 57, 1)
                                              : const Color(0xFFFFC735),
                                          padding: EdgeInsets.symmetric(
                                            vertical: (8 * cs).clamp(6, 14),
                                            horizontal: (40 * cs).clamp(24, 60),
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular((8 * cs).clamp(6, 16)),
                                          ),
                                          minimumSize: Size(
                                            (constraints.maxWidth * 0.35).clamp(120, 200),
                                            (36 * cs).clamp(32, 48),
                                          ),
                                          elevation: 0,
                                        ),
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            'Add More',
                                            style: TextStyle(
                                              fontSize: (11 * cs).clamp(10, 16),
                                              fontWeight: FontWeight.w500,
                                              color: isDark
                                                  ? theme.colorScheme.onBackground
                                                  : Colors.black,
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

                          Align(
                            alignment: Alignment.topRight,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                maxHeight: containerH * 0.8, // image will never exceed 80% of banner height
                              ),
                              child: FractionallySizedBox(
                                widthFactor: 0.35, // always 35% width of banner
                                child: FittedBox(
                                  fit: BoxFit.contain,
                                  child: Image.asset('assets/images/robot.webp'),
                                ),
                              ),
                            ),
                          ),

                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: 15 * s),

                const SectionTitle(title: 'For Developer'),
                LightBlueTile(
                  child: CustomTile(
                    title: 'More Apps From Us',
                    imagePath: 'assets/images/review.webp',
                    showArrow: true,
                  ),
                ),

                SizedBox(height: 5 * s),

                const SectionTitle(title: 'Email & Account'),
                LightBlueTile(
                  child: CustomTile(
                    title: 'Sign In',
                    imagePath: 'assets/images/sign-in.webp',
                    showArrow: true,
                  ),
                ),
                SizedBox(height: 5 * s),

                const SectionTitle(title: 'Utilities'),
                LightBlueTile(
                  child: CustomTile(
                    title: 'Widgets and Tips',
                    imagePath: 'assets/images/open.webp',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => WidgetsPage()),
                      );
                    },
                    showArrow: true,
                  ),
                ),
                SizedBox(height: 5 * s),
// ✅ Theme Toggle Section
                const SectionTitle(title: 'Theme'),

                Consumer<ThemeProvider>(
                  builder: (context, themeProvider, child) {
                    bool isLight = themeProvider.themeMode == ThemeMode.light;

                    return Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color.fromRGBO(99, 98, 109, 1)
                            : const Color(0xFFF6F7FB),
                        border: isDark
                            ? Border.all(
                          color: const Color.fromRGBO(232, 231, 243, 1),
                          width: 1,
                        )
                            : null,
                        borderRadius: BorderRadius.circular(12 * s),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 12 * s),

                        // ✅ Dynamic icon changes based on mode
                        leading: ColorFiltered(
                          colorFilter: ColorFilter.mode(
                            Theme.of(context).colorScheme.onBackground,
                            BlendMode.srcIn,
                          ),
                          child: Image.asset(
                            isLight
                                ? 'assets/images/material-symbols_dark-mode.webp'           // Light mode icon
                                : 'assets/images/entypo_light-up.webp', // Dark mode icon
                            width: 24 * s,
                            height: 24 * s,
                          ),
                        ),

                        // ✅ Title also adapts
                        title: Text(
                          isLight ? "Light Mode" : "Dark Mode",
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                            fontSize: 14 * s,
                            height: 1.0,
                            color: Theme.of(context).colorScheme.onBackground,
                          ),
                        ),

                        trailing: SizedBox(
                          width: 53.6 * s,
                          height: 30.8 * s,
                          child: FlutterSwitch(
                            width: 50.6 * s,
                            height: 22.8 * s,
                            toggleSize: 22.8 * s,
                            value: isLight,
                            onToggle: (value) {
                              if (value) {
                                themeProvider.setLightMode();
                              } else {
                                themeProvider.setDarkMode();
                              }
                            },
                            activeColor: Theme.of(context).brightness == Brightness.dark
                                ? const Color.fromRGBO(37, 45, 61, 1)
                                : const Color(0xFF4F83E9),
                            inactiveColor: Theme.of(context).brightness == Brightness.dark
                                ? const Color.fromRGBO(183, 183, 183, 1)
                                : const Color(0xFFB7B7B7),
                            toggleColor: Colors.white,
                            borderRadius: 712.53,
                            padding: 2,
                            showOnOff: false,
                            duration: const Duration(milliseconds: 0),
                          ),
                        ),
                        onTap: () => isLight
                            ? themeProvider.setDarkMode()
                            : themeProvider.setLightMode(),
                      ),
                    );
                  },
                ),

                SizedBox(height: 5 * s),

                const SectionTitle(title: 'Security'),
                Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color.fromRGBO(99, 98, 109, 1)
                        : const Color(0xFFF6F7FB),
                    border: isDark
                        ? Border.all(
                      color: const Color.fromRGBO(232, 231, 243, 1),
                      width: 1,
                    )
                        : null,
                    borderRadius: BorderRadius.circular(12 * s),
                  ),
                  child: Column(
                    children: [
                      SwitchTile(
                        title: 'Use PIN',
                        imagePath: 'assets/images/lock.png',
                        value: usePin,
                        onChanged: (val) => setState(() => usePin = val),
                      ),
                      SwitchTile(
                        title: 'Remove After Import',
                        imagePath: 'assets/images/recycle-bin.png',
                        value: removeAfterImport,
                        onChanged: (val) =>
                            setState(() => removeAfterImport = val),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5 * s),

                const SectionTitle(title: 'Support'),
                LightBlueTile(
                  child: Column(
                    children: [
                      CustomTile(
                        title: 'Privacy Policy',
                        imagePath: 'assets/images/open-padlock.png',
                        showArrow: false,
                      ),
                      CustomTile(
                        title: 'FAQs',
                        imagePath: 'assets/images/faq.webp',
                        showArrow: false,
                      ),
                      CustomTile(
                        title: 'Contact',
                        imagePath: 'assets/images/headphones.webp',
                        showArrow: false,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 50 * s),

                LightBlueTile(
                  child: Column(
                    children: [
                      CustomTile(
                        title: 'Rate the App',
                        imagePath: 'assets/images/appreciation.webp',
                        showArrow: false,
                      ),
                      CustomTile(
                        title: 'Share',
                        imagePath: Theme.of(context).brightness == Brightness.light
                            ? 'assets/images/light-share.webp'   // ✅ light mode image
                            : 'assets/images/share-new.webp',     // ✅ dark mode stays same
                        showArrow: false,
                      ),

                      CustomTile(
                        title: 'Follow on Instagram',
                        imagePath: 'assets/images/follow.webp',
                        showArrow: false,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 5 * s),



                SizedBox(height: h * 0.12),
              ],
            ),
          ),

        ],
      ),
    );
  }
}


// ───────── SMALL WIDGETS ─────────
class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final s = w / 390;
    final theme = Theme.of(context);
    final primaryTextColor = theme.colorScheme.onBackground; // ✅

    return Padding(
      padding: EdgeInsets.only(bottom: 8 * s, top: 16 * s, left: 4 * s),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
            fontSize: 15 * s,
            height: 22.8 / 15,
            letterSpacing: 0,
            color: primaryTextColor, // ✅ dark/light aware
          ),
        ),
      ),
    );
  }
}

class CustomTile extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback? onTap;
  final bool showArrow;

  const CustomTile({
    super.key,
    required this.title,
    required this.imagePath,
    this.onTap,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final s = w / 390;
    final theme = Theme.of(context);
    final textColor = theme.colorScheme.onBackground;
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 12 * s),
      leading: ColorFiltered(
        colorFilter: ColorFilter.mode(
          theme.colorScheme.onBackground, // ✅ dark/light aware tint
          BlendMode.srcIn,
        ),
        child: Image.asset(imagePath, width: 24 * s, height: 24 * s),
      ),

      title: Text(
        title,
        style: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w500,
          fontSize: 14 * s,
          height: 1.0,
          letterSpacing: 0,
          color: textColor, // ✅ theme aware
        ),
      ),
      trailing: showArrow
          ? Icon(
        Icons.chevron_right,
        size: 24 * s,
        color: theme.colorScheme.onBackground, // ✅ dark/light aware
      )
          : null,

      onTap: onTap,
    );
  }
}

class SwitchTile extends StatelessWidget {
  final String title;
  final String imagePath;
  final bool value;
  final ValueChanged<bool> onChanged;

  const SwitchTile({
    super.key,
    required this.title,
    required this.imagePath,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final s = w / 390;
    final theme = Theme.of(context);

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 12 * s),
      leading: ColorFiltered(
        colorFilter: ColorFilter.mode(
          theme.brightness == Brightness.dark
              ? theme.colorScheme.onBackground // ✅ dark mode tint
              : Colors.black,                  // ✅ black in light mode
          BlendMode.srcIn,
        ),
        child: Image.asset(imagePath, width: 24 * s, height: 24 * s),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w500,
          fontSize: 14 * s,
          height: 1.0,
          letterSpacing: 0,
          color: theme.colorScheme.onBackground,
        ),
      ),
      trailing: SizedBox(
        width: 53.6 * s,
        height: 30.8 * s,
        child: FlutterSwitch(
          width: 50.6 * s,
          height: 22.8 * s,
          toggleSize: 22.8 * s,
          value: value,
          onToggle: onChanged,

          // ✅ Dynamic colors for dark/light mode
          activeColor: theme.brightness == Brightness.dark
              ? const Color.fromRGBO(37, 45, 61, 1)
              : const Color(0xFF4F83E9),
          inactiveColor: theme.brightness == Brightness.dark
              ? const Color.fromRGBO(183, 183, 183, 1)
              : const Color(0xFFB7B7B7),
          toggleColor: Colors.white,

          borderRadius: 712.53,
          padding: 2,
          showOnOff: false,
          duration: const Duration(milliseconds: 0),
        ),
      ),
      onTap: () => onChanged(!value),
    );
  }
}


class LightBlueTile extends StatelessWidget {
  final Widget child;
  const LightBlueTile({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final s = w / 390;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // ✅ Different backgrounds & borders for dark mode
    final Color bgColor = isDark
        ? const Color.fromRGBO(99, 98, 109, 1) // dark mode background
        : const Color(0xFFF7F6FB); // light mode stays same

    final BoxBorder? border = isDark
        ? Border.all(
      color: const Color.fromRGBO(232, 231, 243, 1),
      width: 1,
    )
        : null; // no border in light mode

    return Container(
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: bgColor,
        border: border, // ✅ applies only in dark mode
        borderRadius: BorderRadius.circular(12 * s),
      ),
      child: child,
    );
  }
}
