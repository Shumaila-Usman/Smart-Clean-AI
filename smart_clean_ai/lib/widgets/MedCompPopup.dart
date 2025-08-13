import 'package:flutter/material.dart';
import '../pages/MediaCompression2.dart';

class CompressionPopup extends StatelessWidget {
  final VoidCallback onOGButtonPressed;

  const CompressionPopup({super.key, required this.onOGButtonPressed});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: screenWidth * 0.6,
          padding: EdgeInsets.all(screenWidth * 0.06),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(19),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 📷 Top image
              Image.asset(
                'assets/images/popupim.webp',
                height: screenHeight * 0.1,
                fit: BoxFit.contain,
              ),

              SizedBox(height: screenHeight * 0.025),

              // 📝 Texts
              // 📝 Texts
              Column(
                children: [
                  // 👇 Only show text in light mode; else preserve spacing
                  if (!isDarkMode)
                    Text(
                      'Select Media',
                      style: const TextStyle(
                        fontFamily: 'FunnelDisplay',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        height: 1.0,
                        letterSpacing: 0,
                        color: Color(0xFF2B2B2B),
                      ),
                      textAlign: TextAlign.center,
                    )
                  else
                    const SizedBox(height: 16), // Preserve spacing in dark mode

                  SizedBox(height: screenHeight * 0.01),

                  Text(
                    'Please Select or Capture Media for Compression',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      height: 1.2,
                      letterSpacing: 0,
                      color: isDarkMode
                          ? theme.textTheme.bodyMedium?.color // ✅ secondary in dark mode
                          : const Color(0xFF484848),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),


              SizedBox(height: screenHeight * 0.025),

              // 📷 Camera + OG Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: screenHeight * 0.06,
                    height: screenHeight * 0.06,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFF3F3F3),
                    ),
                    padding: EdgeInsets.all(screenHeight * 0.012),
                    child: Image.asset(
                      isDarkMode
                          ? 'assets/images/solar_camera-bold.webp'
                          : 'assets/images/cam.webp',
                      fit: BoxFit.contain,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MediaCompression1(),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.04,
                        vertical: screenHeight * 0.014,
                      ),
                      constraints: BoxConstraints(
                        minWidth: screenWidth * 0.15,
                        minHeight: screenHeight * 0.05,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF02A4FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          'Open Gallery',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                            fontSize: screenWidth * 0.037,
                            height: 1.0,
                            letterSpacing: 0,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
