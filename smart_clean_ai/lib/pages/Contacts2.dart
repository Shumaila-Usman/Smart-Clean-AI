import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ Needed for status bar control

class ContactsListScreen extends StatelessWidget {
  const ContactsListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final screenSize = MediaQuery.of(context).size;
    final double w = screenSize.width;
    final double h = screenSize.height;

    // ✅ Scale factor for responsiveness
    const double designW = 390, designH = 844;
    final double s = (w / designW).clamp(0.0, h / designH);

    // ✅ Theme-aware colors
    final backgroundColor =
    isDark ? theme.colorScheme.background : Colors.white;

    final primaryTextColor =
    isDark ? theme.colorScheme.onBackground : const Color(0xFF2B2B2B);

    final secondaryTextColor = isDark
        ? theme.textTheme.bodyMedium?.color?.withOpacity(0.7) ?? Colors.grey
        : const Color(0xFF484848);

    // ✅ Bottom container color changes based on theme
    final bottomContainerBg =
    isDark ? const Color.fromRGBO(22, 5, 5, 1) : const Color(0xFFF7F7F7);

    // ✅ Button colors
    const selectButtonColor = Color.fromRGBO(65, 83, 94, 1);
    const shareAllButtonColor = Color.fromRGBO(23, 26, 28, 1);

    // ✅ Make status bar match this page background
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: backgroundColor, // ✅ Same as page background
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                /// ✅ Top Scrollable Section
                Expanded(
                  flex: 0,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20 * s),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // 🔹 Header Row with reduced top space
                          SizedBox(height: 30 * s),
                          Row(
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
                                'Contacts',
                                style: TextStyle(
                                  fontFamily: 'FunnelDisplay',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16 * s,
                                  height: 1.0,
                                  letterSpacing: 0.0,
                                  color: primaryTextColor,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: h * 0.02),

                          // 🔹 Grid Section
                          Center(
                            child: SizedBox(
                              width: w * 0.85,
                              child: GridView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: 24,
                                padding: EdgeInsets.only(bottom: h * 0.02),
                                gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 6,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                  childAspectRatio: 1,
                                ),
                                itemBuilder: (context, index) {
                                  return Container(
                                    width: 42 * s,
                                    height: 42 * s,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(0xFFD9D9D9),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      '1x',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14 * s,
                                        height: 26 / (14 * s),
                                        letterSpacing: 0.0,
                                        color: Colors.black,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),

                          // 🔹 Contact count
                          Text(
                            'You have 37 contacts',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'FunnelDisplay',
                              fontWeight: FontWeight.w700,
                              fontSize: 17.1 * s,
                              height: 22.23 / (17.1 * s),
                              letterSpacing: 0.0,
                              color: primaryTextColor,
                            ),
                          ),

                          SizedBox(height: h * 0.008),

                          // 🔹 Subtext
                          Text(
                            'Lorem ipsum is a dummy or placeholder text\ncommonly used in graphic design.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: 12 * s,
                              height: 1.4,
                              letterSpacing: 0.0,
                              color: secondaryTextColor,
                            ),
                          ),

                          SizedBox(height: h * 0.015),
                        ],
                      ),
                    ),
                  ),
                ),

                /// ✅ Bottom Container FULL HEIGHT but REDUCED WIDTH
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.06,
                    ),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: bottomContainerBg,
                        borderRadius: BorderRadius.circular(18 * s),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: w * 0.05,
                        vertical: h * 0.035,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(height: h * 0.015),
                          Text(
                            'How do you want to share contacts',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'FunnelDisplay',
                              fontSize: w * 0.055,
                              fontWeight: FontWeight.w700,
                              color: primaryTextColor,
                              height: 1.2,
                            ),
                          ),

                          SizedBox(height: h * 0.02),

                          Text(
                            'Lorem ipsum is a dummy or placeholder text\ncommonly used in graphic designLorem ipsum\nis a dummy or placeholder text commonly\nused in graphic design.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: 12 * s,
                              height: 1.4,
                              letterSpacing: 0.0,
                              color: secondaryTextColor,
                            ),
                          ),

                          SizedBox(height: h * 0.02),

                          Text(
                            'Lorem ipsum is a dummy or placeholder text\ncommonly used in graphic design.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: 12 * s,
                              height: 1.4,
                              letterSpacing: 0.0,
                              color: secondaryTextColor,
                            ),
                          ),

                          const Spacer(),

                          // ✅ Select Contacts Button
                          SizedBox(
                            width: w * 0.6,
                            height: 50 * s,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: selectButtonColor,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 25 * s,
                                  vertical: 5 * s,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14.54 * s),
                                ),
                              ),
                              child: Text(
                                'Select Contacts',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.25 * s,
                                  height: 22.23 / (16.25 * s),
                                  letterSpacing: 0.0,
                                  color: isDark ? primaryTextColor : Colors.white,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: h * 0.015),

                          // ✅ Share all contacts Button
                          SizedBox(
                            width: w * 0.6,
                            height: 50 * s,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: shareAllButtonColor,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 25 * s,
                                  vertical: 5 * s,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14.54 * s),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                'Share all contacts',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.25 * s,
                                  height: 22.23 / (16.25 * s),
                                  letterSpacing: 0.0,
                                  color:
                                  isDark ? primaryTextColor : Colors.black,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: h * 0.01),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
