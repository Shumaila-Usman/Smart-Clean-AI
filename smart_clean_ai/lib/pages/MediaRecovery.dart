import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ Needed for status bar customization
import 'PhotoRecovery.dart';

class MediaRecoveryPage extends StatelessWidget {
  const MediaRecoveryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Size scr = MediaQuery.of(context).size;
    final double w = scr.width;
    final double h = scr.height;
    const double _designW = 390, _designH = 844;
    final double s = (w / _designW).clamp(0.0, h / _designH);

    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    // ✅ Page background + title color
    final bgColor = isDark ? theme.scaffoldBackgroundColor : Colors.white;
    final topTitleColor = isDark ? theme.colorScheme.onSurface : const Color(0xFF2B2B2B);

    // ✅ Set status bar same color as page background
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: bgColor,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 45 * s),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ⬇️ Header row: back arrow + "Media Recovery"
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16 * s),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.arrow_back,
                        size: 24 * s,
                        color: topTitleColor,
                      ),
                    ),
                    SizedBox(width: 8 * s),
                    Text(
                      'Media Recovery',
                      style: TextStyle(
                        fontFamily: 'FunnelDisplay',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: topTitleColor,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(w * 0.05), // ✨ Responsive padding
                  child: Column(
                    children: [
                      SizedBox(height: w * 0.04),

                      // ✅ Photos Recovery Tile
                      RecoveryTile(
                        imagePath: 'assets/images/photo-gallery.webp',
                        title: 'Photos Recovery',
                        subtitle: '15 photos found',
                        color: const Color(0xFFDDF3FF),
                        isDark: isDark,
                        darkModeColor: const Color.fromRGBO(123, 151, 167, 1),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PhotoRecovery(
                                fromVideoRecovery: false,
                                fromMusicRecovery: false,
                              ),
                            ),
                          );
                        },
                      ),

                      SizedBox(height: h * 0.01),

                      // ✅ Videos Recovery Tile
                      RecoveryTile(
                        imagePath: 'assets/images/play-button.webp',
                        title: 'Videos Recovery',
                        subtitle: '05 Videos found',
                        color: const Color(0xFFE5DFFF),
                        isDark: isDark,
                        darkModeColor: const Color.fromRGBO(104, 96, 139, 1),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PhotoRecovery(fromVideoRecovery: true),
                            ),
                          );
                        },
                      ),

                      SizedBox(height: h * 0.01),

                      // ✅ Music Recovery Tile
                      RecoveryTile(
                        imagePath: 'assets/images/playlist.webp',
                        title: 'Music Recovery',
                        subtitle: '04 Audios found',
                        color: const Color(0xFFFFEEB2),
                        isDark: isDark,
                        darkModeColor: const Color.fromRGBO(126, 115, 73, 1),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PhotoRecovery(fromMusicRecovery: true),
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
      ),
    );
  }
}

class RecoveryTile extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final Color color;           // ✅ Light mode color
  final Color darkModeColor;   // ✅ Dark mode color
  final VoidCallback? onTap;
  final bool isDark;

  const RecoveryTile({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.isDark,
    required this.darkModeColor,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Size scr = MediaQuery.of(context).size;
    final double w = scr.width;
    final double h = scr.height;
    const double _designW = 390, _designH = 844;
    final double s = (w / _designW).clamp(0.0, h / _designH);

    final theme = Theme.of(context);

    // ✅ Text colors adapt to theme
    final titleColor = isDark ? theme.colorScheme.onSurface : const Color(0xFF2B2B2B);
    final subtitleColor = isDark
        ? theme.colorScheme.onSurface.withOpacity(0.7)
        : const Color(0xFF484848);

    // ✅ Pick the correct tile background color based on theme
    final tileBgColor = isDark ? darkModeColor : color;

    return Padding(
      padding: EdgeInsets.only(bottom: 0 * s),
      child: InkWell(
        borderRadius: BorderRadius.circular(13 * s),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 125.33 * s,
          padding: EdgeInsets.all(12 * s),
          decoration: BoxDecoration(
            color: tileBgColor,
            borderRadius: BorderRadius.circular(13 * s),
          ),
          child: Row(
            children: [
              Container(
                width: 60 * s,
                height: 60 * s,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12 * s),
                  image: DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(width: 12 * s),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'FunnelDisplay',
                        fontWeight: FontWeight.w500,
                        fontSize: 18 * s,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: titleColor,
                      ),
                    ),
                    SizedBox(height: 4 * s),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 12 * s,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: subtitleColor,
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
}
