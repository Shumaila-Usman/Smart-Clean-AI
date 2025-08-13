import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ Needed for status bar style
import 'Compressed1.dart';

class CompressorPage extends StatefulWidget {
  final bool isVideo;

  const CompressorPage({Key? key, this.isVideo = false}) : super(key: key);

  @override
  _ImageCompressorPageState createState() => _ImageCompressorPageState();
}

class _ImageCompressorPageState extends State<CompressorPage> {
  double _sliderValue = 50;
  double _imageSize = 0;

  @override
  void initState() {
    super.initState();
    _imageSize = widget.isVideo ? 700.18 * 1024 : 17.18;
  }

  String _formatSize(double sizeInKB) {
    if (sizeInKB >= 1024 * 1024) {
      return '${(sizeInKB / (1024 * 1024)).toStringAsFixed(2)} GB';
    } else if (sizeInKB >= 1024) {
      return '${(sizeInKB / 1024).toStringAsFixed(2)} MB';
    } else {
      return '${sizeInKB.toStringAsFixed(2)} KB';
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    final s = w / 375;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // ✅ Match status bar color to page background
    final statusBarStyle = SystemUiOverlayStyle(
      statusBarColor: theme.scaffoldBackgroundColor, // Same as page background
      statusBarIconBrightness:
      isDark ? Brightness.light : Brightness.dark, // Icons contrast
      statusBarBrightness:
      isDark ? Brightness.dark : Brightness.light, // For iOS
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarStyle,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          child: Column(
            children: [
              /// Content section
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * 0.05,
                  vertical: h * 0.035,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Top Header Row
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Icon(
                            Icons.arrow_back,
                            size: 24 * s,
                            color: theme.iconTheme.color,
                          ),
                        ),
                        SizedBox(width: w * 0.025),
                        Text(
                          widget.isVideo
                              ? 'Video Compression'
                              : 'Photo Compression',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontFamily: 'FunnelDisplay',
                            fontWeight: FontWeight.w500,
                            fontSize: 16 * s,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: h * 0.05),

                    /// Image Preview
                    Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            child: Image.asset(
                              'assets/images/traffic.webp',
                              width: 289 * s,
                              height: 301 * s,
                              fit: BoxFit.cover,
                            ),
                          ),
                          if (widget.isVideo)
                            Image.asset(
                              'assets/images/pb.png',
                              width: 29.59 * s,
                              height: 29.59 * s,
                            ),
                        ],
                      ),
                    ),
                    SizedBox(height: h * 0.02),

                    /// Size Display
                    Center(
                      child: Text(
                        '${widget.isVideo ? 'Video' : 'Image'} Size: ${_formatSize(_imageSize)}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 14 * s,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: h * 0.03),

                    /// Slider Labels
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Adjust size',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontFamily: 'FunnelDisplay',
                              fontWeight: FontWeight.w700,
                              fontSize: 16 * s,
                            ),
                          ),
                          Text(
                            '${_sliderValue.toStringAsFixed(0)}%',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w700,
                              fontSize: 16 * s,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Slider
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 5,
                        activeTrackColor: const Color(0xFF02A4FF),
                        inactiveTrackColor: const Color(0xFFABDDFA),
                        thumbColor: const Color(0xFF0091E2),
                        overlayColor: Colors.transparent,
                        trackShape: const RoundedRectSliderTrackShape(),
                        thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 8),
                      ),
                      child: Slider(
                        value: _sliderValue,
                        min: 0,
                        max: 100,
                        divisions: 100,
                        onChanged: (value) {
                          setState(() {
                            _sliderValue = value;
                            double original =
                            widget.isVideo ? 700.18 * 1024 : 17.18;
                            _imageSize = (original -
                                (_sliderValue / 100) *
                                    (widget.isVideo
                                        ? 200 * 1024
                                        : 5))
                                .clamp(0, original);
                          });
                        },
                      ),
                    ),
                    SizedBox(height: h * 0.03),

                    /// Compress Button
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CompressedPage(
                                video: {'image': 'assets/images/traffic.webp'},
                                isVideo: widget.isVideo,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: 160 * s,
                          height: 44 * s,
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color.fromRGBO(65, 83, 94, 1)
                                : const Color.fromRGBO(2, 164, 255, 1),
                            borderRadius: BorderRadius.circular(16 * s),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Compressed',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              fontSize: 14 * s,
                              height: 26 / 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              /// Bottom Banner Ad
              _adBanner(w, h, isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _adBanner(double sw, double sh, bool isDark) => Container(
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
