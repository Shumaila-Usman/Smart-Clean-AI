import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ Needed for status bar style
import 'MediaCompression4.dart';

class MediaCompression3 extends StatelessWidget {
  const MediaCompression3({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // ✅ Status bar style matches page background
    final statusBarStyle = SystemUiOverlayStyle(
      statusBarColor: theme.scaffoldBackgroundColor, // same as background
      statusBarIconBrightness:
      isDark ? Brightness.light : Brightness.dark, // correct icon color
      statusBarBrightness:
      isDark ? Brightness.dark : Brightness.light, // iOS support
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarStyle,
      child: Scaffold(
        backgroundColor: isDark
            ? theme.scaffoldBackgroundColor
            : Colors.white,
        body: const SafeArea(
          child: MediaCompression3WhiteSection(),
        ),
      ),
    );
  }
}

class MediaCompression3WhiteSection extends StatefulWidget {
  const MediaCompression3WhiteSection({super.key});

  @override
  State<MediaCompression3WhiteSection> createState() =>
      _MediaCompression3WhiteSectionState();
}

class _MediaCompression3WhiteSectionState
    extends State<MediaCompression3WhiteSection> {
  final List<String> percentages = ['25%', '50%', '75%'];
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: w * 0.05,
        vertical: h * 0.04,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row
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
                'Media Compression Settings',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontFamily: 'FunnelDisplay',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: h * 0.04),

          // Label
          Text(
            'Select Compression Ratio',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontFamily: 'FunnelDisplay',
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: h * 0.02),

          // Selectable Options
          ...List.generate(percentages.length, (i) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: i != percentages.length - 1 ? h * 0.015 : 0,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() => selectedIndex = i);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const MediaCompression4()),
                  );
                },
                child: Container(
                  height: h * 0.06,
                  padding: EdgeInsets.symmetric(horizontal: w * 0.035),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isDark
                          ? const Color(0xFF2A2273)
                          : const Color(0xFFE8E7F3),
                    ),
                    color: isDark
                        ? const Color(0xFF41535E)
                        : const Color(0xFFF7F6FB),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        percentages[i],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                      Image.asset(
                        selectedIndex == i
                            ? 'assets/images/Check1.webp'
                            : 'assets/images/Uncheck.webp',
                        width: w * 0.06,
                        height: w * 0.06,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
