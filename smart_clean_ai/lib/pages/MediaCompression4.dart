import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ Needed for status bar style
import 'PhotoCompression.dart';

class MediaCompression4 extends StatefulWidget {
  const MediaCompression4({super.key});

  @override
  State<MediaCompression4> createState() => _MediaCompression4State();
}

class _MediaCompression4State extends State<MediaCompression4> {
  final List<Map<String, dynamic>> _items = [
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r1.webp'},
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r2.webp'},
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r3.webp'},
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r4.webp'},
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r5.webp'},
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r6.webp'},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r7.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r8.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30:30', 'icon': 'assets/images/ff06e16d29815f673348f37f73d96ebe3925e09d.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30:30', 'icon': 'assets/images/f166f4c5f3e4dabf4e9d6a179e6217566e74d6f1.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30:30', 'icon': 'assets/images/dd2d1862e0e195bb6d1f9ac7469b7f3ba7318edc.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30:30', 'icon': 'assets/images/9cec40bc306cbec85dbfda52aff6d887b7357ff9.webp', 'isVideo': true},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // ✅ Match status bar color to background
    final statusBarStyle = SystemUiOverlayStyle(
      statusBarColor: theme.scaffoldBackgroundColor, // Same as page background
      statusBarIconBrightness:
      isDark ? Brightness.light : Brightness.dark, // Correct icon contrast
      statusBarBrightness:
      isDark ? Brightness.dark : Brightness.light, // For iOS
    );

    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final s = w / 375;
    final crossAxisCount = (w / (110 * s)).floor().clamp(2, 4);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarStyle,
      child: Scaffold(
        backgroundColor:
        isDark ? theme.scaffoldBackgroundColor : Colors.white,
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * 0.05,
                  vertical: h * 0.04,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Icon(
                            Icons.arrow_back,
                            size: 24,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                        SizedBox(width: w * 0.025),
                        Text(
                          'Media Compression',
                          style: TextStyle(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 1.0,
                            color: isDark
                                ? theme.textTheme.bodyLarge?.color
                                : const Color(0xFF2B2B2B),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: h * 0.015),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Selected Media',
                          style: TextStyle(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: isDark
                                ? theme.textTheme.bodyLarge?.color
                                : const Color(0xFF2B2B2B),
                          ),
                        ),
                        const Text(
                          '1.66GB',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                            color: Color(0xFF0571FA),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: h * 0.03),
              Transform.translate(
                offset: Offset(0, -h * 0.05),
                child: Center(
                  child: Image.asset(
                    isDark
                        ? 'assets/images/dark-badge.webp'
                        : 'assets/images/ch-badge.webp',
                    width: w * 0.21,
                    height: w * 0.21,
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(0, -h * 0.01),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20 * s),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _items.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 3 * s,
                      mainAxisSpacing: 4 * s,
                      childAspectRatio: 1.0,
                    ),
                    itemBuilder: (_, i) => _buildCell(i, s),
                  ),
                ),
              ),
              SizedBox(height: h * 0.05),
              Transform.translate(
                offset: Offset(0, -h * 0.02),
                child: Padding(
                  padding: EdgeInsets.only(bottom: h * 0.04),
                  child: _buildBlueTipCard(s),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: _adBanner(w, h),
              ),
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
      color:
      isDark ? const Color.fromRGBO(32, 32, 32, 1) : const Color(0xFFF4F5F4),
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

  Widget _buildBlueTipCard(double s) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark
        ? Theme.of(context).textTheme.bodyLarge?.color ?? Colors.white
        : Colors.white;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20 * s),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12 * s),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF41535E) : const Color(0xFF0571FA),
          borderRadius: BorderRadius.circular(12 * s),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/wh-ch.webp',
              width: 40 * s,
              height: 40 * s,
            ),
            SizedBox(width: 12 * s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Files Saved in storage/cleanup_app',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12 * s,
                      fontWeight: FontWeight.w400,
                      height: 1.2,
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: 2 * s),
                  Text(
                    '/Compression_230425',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12 * s,
                      fontWeight: FontWeight.w400,
                      height: 1.2,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCell(int index, double s) {
    final item = _items[index];
    final isVideo = item['isVideo'] == true;
    final isPlaceholder =
        item['icon'] == null || item['icon'].toString().isEmpty;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CompressorPage(isVideo: isVideo),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: isPlaceholder ? const Color(0xFFEDEDED) : null,
          borderRadius: BorderRadius.circular(2 * s),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(2 * s),
          child: Stack(
            children: [
              if (!isPlaceholder)
                Positioned.fill(
                  child: Image.asset(
                    item['icon'],
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.medium,
                  ),
                ),
              Positioned(
                top: 4 * s,
                left: 6 * s,
                right: 24 * s,
                child: Text(
                  item['name'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 9 * s,
                    fontWeight: FontWeight.w500,
                    color:
                    isPlaceholder ? const Color(0xFF545454) : Colors.white,
                    shadows: isPlaceholder
                        ? null
                        : const [Shadow(blurRadius: 2, color: Colors.black)],
                  ),
                ),
              ),
              if (isPlaceholder)
                const Center(
                  child: Image(
                    image:
                    AssetImage('assets/images/solar_file-bold-duotone.webp'),
                    width: 36,
                    height: 36,
                  ),
                ),
              if (isVideo)
                Positioned(
                  left: 6 * s,
                  bottom: 6 * s,
                  child: Image.asset(
                    'assets/images/basil_play-solid.webp',
                    width: 14 * s,
                    height: 14 * s,
                  ),
                ),
              if (isVideo)
                Positioned(
                  right: 6 * s,
                  bottom: 6 * s,
                  child: Text(
                    item['size'],
                    style: TextStyle(
                      fontSize: 9.5 * s,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      shadows: const [
                        Shadow(blurRadius: 2, color: Colors.black)
                      ],
                    ),
                  ),
                ),
              Positioned(
                top: 4 * s,
                right: 4 * s,
                child: Image.asset(
                  'assets/images/Check1.webp',
                  width: 18 * s,
                  height: 18 * s,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
