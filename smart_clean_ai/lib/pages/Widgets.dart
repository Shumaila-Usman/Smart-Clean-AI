import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WidgetsPage extends StatefulWidget {
  @override
  _WidgetsPageState createState() => _WidgetsPageState();
}

class _WidgetsPageState extends State<WidgetsPage> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // ✅ Theme-aware background color
    final backgroundColor = theme.colorScheme.background;

    // ✅ Make status bar match the background
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: backgroundColor, // same as page background
        statusBarIconBrightness:
        isDark ? Brightness.light : Brightness.dark, // Android icons
        statusBarBrightness:
        isDark ? Brightness.dark : Brightness.light, // iOS behavior
      ),
    );

    return Scaffold(
      backgroundColor: backgroundColor, // ✅ dynamic background
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;
            final s = screenWidth / 390; // scale factor

            final headerTextColor = theme.colorScheme.onBackground;

            return Stack(
              children: [
                // 🔹 Main content
                Positioned.fill(
                  top: 90 * s,
                  child: Column(
                    children: [
                      SizedBox(height: screenHeight * 0.01),
                      _buildTabs(screenWidth, headerTextColor, isDark),
                      SizedBox(height: screenHeight * 0.02),
                      Expanded(child: _buildWidgetPreview(screenWidth, headerTextColor, isDark)),
                      _adBanner(screenWidth, screenHeight, isDark),
                    ],
                  ),
                ),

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
                          color: headerTextColor, // ✅ dark/light aware
                        ),
                      ),
                      SizedBox(width: 8 * s),
                      Text(
                        'Widgets',
                        style: TextStyle(
                          fontFamily: 'FunnelDisplay',
                          fontWeight: FontWeight.w500,
                          fontSize: 16 * s,
                          height: 1,
                          letterSpacing: 0,
                          color: headerTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
  Widget _adBanner(double sw, double sh, bool isDark) => Container(
    width: sw,
    height: sh * 0.115,
    color: isDark
        ? const Color.fromRGBO(32, 32, 32, 1) // ✅ Dark mode updated bg color
        : const Color(0xFFF4F5F4),            // ✅ Light mode unchanged
    alignment: Alignment.center,
    child: Text(
      'Banner Ad Display',
      style: TextStyle(
        color: isDark
            ? const Color.fromRGBO(194, 194, 194, 1) // ✅ Dark mode updated text color
            : const Color(0xFFC2C2C2),               // ✅ Light mode unchanged
        fontSize: sw * 0.045,
        fontWeight: FontWeight.w500,
        fontFamily: "FunnelDisplay",
      ),
      textAlign: TextAlign.center,
    ),
  );

  Widget _buildTabs(double screenWidth, Color textColor, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? const Color.fromRGBO(173, 180, 184, 1) // keep same for dark
            : const Color.fromRGBO(228, 245, 255, 1), // ✅ Light mode new color
        borderRadius: BorderRadius.circular(100),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTabButton('Battery', 0, textColor, isDark),
          _buildTabButton('Storage', 1, textColor, isDark),
          _buildTabButton('Both', 2, textColor, isDark),
        ],
      ),
    );
  }


  Widget _buildTabButton(String title, int index, Color textColor, bool isDark) {
    bool isSelected = selectedTab == index;

    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark
              ? const Color.fromRGBO(65, 83, 94, 1)   // ✅ Dark mode same
              : const Color.fromRGBO(2, 164, 255, 1)) // ✅ Light mode new
              : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: 12,
            height: 1.0,
            letterSpacing: 0,
            color: isSelected
                ? Colors.white // active tab always white
                : (isDark ? textColor : Colors.black),
          ),
        ),
      ),
    );
  }

  Widget _buildWidgetPreview(double screenWidth, Color textColor, bool isDark) {
    final double containerSize = screenWidth * 0.48;
    final double containerRadius = 0.08 * screenWidth;
    final double circleSize = screenWidth * 0.26;
    final double batteryPercentage = 76;
    final double storageValue = batteryPercentage / 10;
    final String storageText = '${storageValue.toStringAsFixed(1)}';

    const double upwardOffset = -50;

    Widget infoText() => Text(
      'Monitor your battery\nfrom your Home Screen',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w400,
        fontSize: 14,
        height: 1.0,
        letterSpacing: 0,
        color: isDark ? Colors.white70 : const Color.fromRGBO(72, 72, 72, 1),
      ),
    );

    if (selectedTab == 0) {
      // Battery
      return Center(
        child: Transform.translate(
          offset: const Offset(0, upwardOffset),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _widgetContainer(containerSize, containerRadius, circleSize, 'Battery', batteryPercentage),
              SizedBox(height: screenWidth * 0.04),
              Image.asset('assets/images/dots.png', width: screenWidth * 0.2),
              SizedBox(height: screenWidth * 0.04),
              infoText(),
              SizedBox(height: screenWidth * 0.04),
              _addWidgetButton(screenWidth),
            ],
          ),
        ),
      );
    } else if (selectedTab == 1) {
      // Storage
      return Center(
        child: Transform.translate(
          offset: const Offset(0, upwardOffset),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _widgetContainer(containerSize, containerRadius, circleSize, 'Storage', batteryPercentage, storageText),
              SizedBox(height: screenWidth * 0.04),
              Image.asset('assets/images/dots.png', width: screenWidth * 0.2),
              SizedBox(height: screenWidth * 0.04),
              infoText(),
              SizedBox(height: screenWidth * 0.04),
              _addWidgetButton(screenWidth),
            ],
          ),
        ),
      );
    } else {
      // Both
      return Center(
        child: Transform.translate(
          offset: const Offset(0, upwardOffset),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: screenWidth * 0.8,
                height: containerSize + screenWidth * 0.08,
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color.fromRGBO(65, 83, 94, 1) // ✅ Dark mode rectangle color
                      : const Color.fromRGBO(2, 164, 255, 1), // ✅ Light mode original
                  borderRadius: BorderRadius.circular(containerRadius),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _widgetColumn(circleSize, 'Battery', batteryPercentage),
                    _widgetColumn(circleSize, 'Storage', batteryPercentage, storageText),
                  ],
                ),
              ),
              SizedBox(height: screenWidth * 0.04),
              Image.asset('assets/images/dots.png', width: screenWidth * 0.2),
              SizedBox(height: screenWidth * 0.04),
              infoText(),
              SizedBox(height: screenWidth * 0.04),
              _addWidgetButton(screenWidth),
            ],
          ),
        ),
      );
    }
  }

  Widget _widgetContainer(
      double containerSize,
      double radius,
      double circleSize,
      String title,
      double percentage,
      [String? customText]
      ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: containerSize,
      height: containerSize,
      decoration: BoxDecoration(
        color: isDark
            ? const Color.fromRGBO(65, 83, 94, 1) // ✅ Dark mode rectangle color
            : const Color.fromRGBO(2, 164, 255, 1), // ✅ Light mode original
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildCircularWidget(
            percentage: percentage,
            labelText: 'Remaining',
            size: circleSize,
            customText: customText,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'FunnelDisplay',
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }


  Widget _widgetColumn(double circleSize, String title, double percentage, [String? customText]) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildCircularWidget(
          percentage: percentage,
          labelText: 'Remaining',
          size: circleSize,
          customText: customText,
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'FunnelDisplay',
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _addWidgetButton(double screenWidth) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: screenWidth * 0.4,
      height: screenWidth * 0.1,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark
              ? const Color.fromRGBO(65, 83, 94, 1)   // ✅ Dark mode same
              : const Color.fromRGBO(2, 164, 255, 1), // ✅ Light mode new
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          'Add Widget',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Colors.white, // stays white for contrast
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }



  Widget _buildCircularWidget({
    required double percentage,
    required String labelText,
    required double size,
    String? customText,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    String mainText = customText ?? '${percentage.toInt()}';
    String subText = customText != null ? 'GB' : '%';

    return SizedBox(
      width: size + 16,
      height: size + 16,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size + 16,
            height: size + 16,
            child: CustomPaint(
              painter: RoundedCircularProgressPainter(
                percentage: percentage,
                backgroundColor: const Color.fromRGBO(255, 255, 255, 0.32),
                foregroundColor: isDark
                    ? Theme.of(context).colorScheme.onBackground // ✅ Dark mode primary text color
                    : Colors.white, // ✅ Light mode stays white
                strokeWidth: 5,
              ),
            ),
          ),

          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: isDark
                  ? const LinearGradient(
                colors: [
                  Color.fromRGBO(255, 246, 246, 0),
                  Color.fromRGBO(255, 250, 250, 0.33),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
                  : const LinearGradient(
                colors: [
                  Color(0xFFFFF6F6),
                  Color(0x54FFF9F9),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: mainText,
                        style: const TextStyle(
                          fontFamily: 'FunnelDisplay',
                          fontWeight: FontWeight.w600,
                          fontSize: 25.63,
                          color: Colors.white,
                        ),
                      ),
                      TextSpan(
                        text: ' $subText',
                        style: const TextStyle(
                          fontFamily: 'FunnelDisplay',
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  labelText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                    fontSize: 10,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}

class RoundedCircularProgressPainter extends CustomPainter {
  final double percentage;
  final Color backgroundColor;
  final Color foregroundColor;
  final double strokeWidth;

  RoundedCircularProgressPainter({
    required this.percentage,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - strokeWidth / 2;

    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final foregroundPaint = Paint()
      ..color = foregroundColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, backgroundPaint);

    final angle = 2 * 3.141592653589793 * (percentage / 100);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.141592653589793 / 2,
      angle,
      false,
      foregroundPaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
