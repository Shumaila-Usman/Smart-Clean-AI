import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

class CompressedPage extends StatefulWidget {
  final Map<String, String> video;
  final bool isVideo;

  const CompressedPage({
    required this.video,
    required this.isVideo,
    Key? key,
  }) : super(key: key);

  @override
  State<CompressedPage> createState() => _CompressedPageState();
}

class _CompressedPageState extends State<CompressedPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Offset> _dots;

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat();
    _dots = List.generate(8, (index) {
      final angle = (2 * pi * index) / 8;
      return Offset(cos(angle), sin(angle));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    final s = w / 375;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // ✅ Match status bar to page background
    final statusBarStyle = SystemUiOverlayStyle(
      statusBarColor: isDark
          ? theme.colorScheme.background
          : Colors.white, // same as Scaffold background
      statusBarIconBrightness:
      isDark ? Brightness.light : Brightness.dark, // icons contrast
      statusBarBrightness:
      isDark ? Brightness.dark : Brightness.light, // for iOS
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarStyle,
      child: Scaffold(
        backgroundColor:
        isDark ? theme.colorScheme.background : Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              /// Header
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * 0.05,
                  vertical: h * 0.035,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.arrow_back,
                        size: 24 * s,
                        color: isDark
                            ? theme.colorScheme.onBackground
                            : null,
                      ),
                    ),
                    SizedBox(width: w * 0.025),
                    Text(
                      'Compressed',
                      style: TextStyle(
                        fontFamily: 'FunnelDisplay',
                        fontWeight: FontWeight.w500,
                        fontSize: 16 * s,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: isDark
                            ? theme.colorScheme.onBackground
                            : const Color(0xFF2B2B2B),
                      ),
                    ),
                  ],
                ),
              ),

              /// Main Content
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(height: h * 0.005),
                      Transform.translate(
                        offset: Offset(0, -h * 0.015),
                        child: Center(
                          child: Image.asset(
                            isDark
                                ? 'assets/images/dark-badge.webp'
                                : 'assets/images/ch-badge.webp',
                            width: 72 * s,
                            height: 72 * s,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      SizedBox(height: h * 0.01),

                      Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              child: Image.asset(
                                widget.video['image'] ??
                                    'assets/images/traffic.webp',
                                width: 289 * s,
                                height: 301 * s,
                                fit: BoxFit.cover,
                              ),
                            ),
                            if (widget.isVideo)
                              Image.asset(
                                'assets/images/basil_play-solid.webp',
                                width: 30 * s,
                                height: 30 * s,
                              ),
                          ],
                        ),
                      ),

                      SizedBox(height: h * 0.02),

                      Text(
                        '${widget.isVideo ? 'Video' : 'Image'} Size: ${widget.isVideo ? '700.18 MB' : '17.18 KB'}',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14 * s,
                          fontWeight: FontWeight.w400,
                          height: 26 / 14,
                          letterSpacing: 0,
                          color: isDark
                              ? theme.colorScheme.onSurfaceVariant
                              : const Color(0xFF484848),
                        ),
                      ),

                      SizedBox(height: h * 0.04),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              // View logic
                            },
                            child: Container(
                              width: 160 * s,
                              height: 44 * s,
                              decoration: BoxDecoration(
                                color: isDark
                                    ? const Color.fromRGBO(65, 83, 94, 1)
                                    : const Color(0xFF02A4FF),
                                borderRadius: BorderRadius.circular(16 * s),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                widget.isVideo ? 'Play' : 'View',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14 * s,
                                  fontWeight: FontWeight.w600,
                                  height: 26 / 14,
                                  letterSpacing: 0,
                                  color: isDark
                                      ? theme.colorScheme.onBackground
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10 * s),
                          GestureDetector(
                            onTap: () {
                              // Share logic
                            },
                            child: Image.asset(
                              isDark
                                  ? 'assets/images/dark-share.webp'
                                  : 'assets/images/share.webp',
                              width: 40 * s,
                              height: 40 * s,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: h * 0.03),
                    ],
                  ),
                ),
              ),

              /// Ad Banner
              _adBanner(w, h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _adBanner(double sw, double sh) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: sw,
      height: sh * 0.115,
      color: isDark ? const Color(0xFF202020) : const Color(0xFFF4F5F4),
      alignment: Alignment.center,
      child: Text(
        'Banner Ad Display',
        style: TextStyle(
          color: const Color(0xFFC2C2C2),
          fontSize: sw * 0.045,
          fontWeight: FontWeight.w500,
          fontFamily: "FunnelDisplay",
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
