import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ For status bar customization
import '../widgets/PrivateVaultPopup.dart';
import 'Photo-Gallery.dart';
import 'Video-Gallery.dart';

class MusicGallery extends StatefulWidget {
  final int initialTabIndex;

  const MusicGallery({Key? key, this.initialTabIndex = 0}) : super(key: key);

  @override
  State<MusicGallery> createState() => _MusicGalleryState();
}

class _MusicGalleryState extends State<MusicGallery> {
  bool showPhotosGrid = true;
  late int selectedIndex;
  final List<String> tabs = ['Photos', 'Videos', 'Music'];

  // ✅ Select All controls
  bool _selectAll = false;
  bool _selectionStarted = false;
  Set<int> selectedItems = {};

  final List<Map<String, dynamic>> _items = [
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r1.webp','isVideo':true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r2.webp','isVideo':true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r3.webp','isVideo':true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r4.webp','isVideo':true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r5.webp','isVideo':true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r6.webp','isVideo':true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r7.webp','isVideo':true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r8.webp', 'isVideo':true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/ff06e16d29815f673348f37f73d96ebe3925e09d.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/f166f4c5f3e4dabf4e9d6a179e6217566e74d6f1.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/dd2d1862e0e195bb6d1f9ac7469b7f3ba7318edc.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/9cec40bc306cbec85dbfda52aff6d887b7357ff9.webp', 'isVideo': true},
  ];

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialTabIndex;
  }

  @override
  Widget build(BuildContext context) {
    final Size scr = MediaQuery.of(context).size;
    final double w = scr.width;
    final double h = scr.height;
    const double _designW = 390, _designH = 844;
    final double s = (w / _designW).clamp(0.0, h / _designH);

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // ✅ THEME COLORS
    final bgColor = isDark ? const Color(0xFF111111) : Colors.white;
    final primaryTextColor = isDark ? theme.colorScheme.onSurface : const Color(0xFF2B2B2B);
    final tabBgColor = isDark ? const Color.fromRGBO(173, 180, 184, 1) : const Color(0xFFE4F5FF);
    final tabSelectedColor = isDark ? const Color.fromRGBO(65, 83, 94, 1) : const Color(0xFF02A4FF);
    final buttonColor = isDark ? const Color.fromRGBO(65, 83, 94, 1) : const Color(0xFF02A4FF);

    // ✅ Set status bar color & brightness dynamically
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: bgColor, // match background color
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Stack(
          children: [
            // 🔹 Header
            Positioned(
              top: 45 * s,
              left: 16 * s,
              right: 16 * s,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back, size: 24 * s, color: primaryTextColor),
                  ),
                  SizedBox(width: 8 * s),
                  Text(
                    'Private Vault',
                    style: TextStyle(
                      fontFamily: 'FunnelDisplay',
                      fontWeight: FontWeight.w500,
                      fontSize: 16 * s,
                      height: 1,
                      letterSpacing: 0,
                      color: primaryTextColor,
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Tabs
            Positioned(
              top: 95 * s,
              left: (w - (280 * s)) / 2,
              child: Container(
                width: 280 * s,
                height: 40 * s,
                decoration: BoxDecoration(
                  color: tabBgColor,
                  borderRadius: BorderRadius.circular(86 * s),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(tabs.length, (index) {
                    bool isSelected = selectedIndex == index;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });

                          Future.delayed(const Duration(milliseconds: 100), () {
                            if (index == 0) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (_) => PhotoGallery(initialTabIndex: 0)),
                              );
                            } else if (index == 1) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (_) => VideoGallery(initialTabIndex: 1)),
                              );
                            }
                          });
                        },
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected ? tabSelectedColor : Colors.transparent,
                            borderRadius: BorderRadius.circular(86 * s),
                          ),
                          child: Text(
                            tabs[index],
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              fontSize: 12 * s,
                              height: 1,
                              letterSpacing: 0,
                              color: isSelected ? Colors.white : primaryTextColor,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),

            // ✅ Select All Button
            if (_selectionStarted)
              Positioned(
                top: 145 * s,
                left: 20 * s,
                right: 20 * s,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _selectAll = !_selectAll;
                        if (_selectAll) {
                          selectedItems = Set.from(List.generate(_items.length, (i) => i));
                        } else {
                          selectedItems.clear();
                        }
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark
                          ? const Color.fromRGBO(65, 83, 94, 1)
                          : const Color.fromRGBO(240, 240, 240, 1),
                      fixedSize: Size(112 * s, 35 * s),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(170 * s),
                      ),
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      splashFactory: NoSplash.splashFactory,
                    ).copyWith(
                      overlayColor: WidgetStateProperty.all(Colors.transparent),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          _selectAll ? 'assets/images/Check1.webp' : 'assets/images/Checker.png',
                          width: 14 * s,
                          height: 14 * s,
                        ),
                        SizedBox(width: 5 * s),
                        Text(
                          _selectAll ? 'Unselect All' : 'Select All',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12 * s,
                            fontWeight: FontWeight.w500,
                            height: 1.0,
                            color: isDark ? Colors.white : primaryTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // ✅ Music Grid
            if (showPhotosGrid || selectedIndex == 2)
              Positioned(
                top: _selectionStarted ? 210 * s : 150 * s,
                left: 10 * s,
                right: 10 * s,
                bottom: 100 * s,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10 * s),
                  child: GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: _items.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: (w / (110 * s)).floor().clamp(2, 4),
                      crossAxisSpacing: 3 * s,
                      mainAxisSpacing: 4 * s,
                      childAspectRatio: 1.0,
                    ),
                    itemBuilder: (_, index) {
                      final item = _items[index];
                      final isSelected = selectedItems.contains(index);

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (!_selectionStarted) _selectionStarted = true;
                            if (isSelected) {
                              selectedItems.remove(index);
                            } else {
                              selectedItems.add(index);
                            }
                            _selectAll = selectedItems.length == _items.length;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color.fromRGBO(29, 46, 58, 1)
                                : const Color.fromRGBO(229, 235, 239, 1),
                            borderRadius: BorderRadius.circular(2 * s),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(2 * s),
                            child: Stack(
                              children: [
                                Center(
                                  child: Image.asset(
                                    'assets/images/music1.webp',
                                    width: 32,
                                    height: 32,
                                    color: isDark ? primaryTextColor : null,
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
                                      color: primaryTextColor,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 4 * s,
                                  right: 4 * s,
                                  child: Image.asset(
                                    isSelected
                                        ? 'assets/images/Check1.webp'
                                        : 'assets/images/Checker.png',
                                    width: 18 * s,
                                    height: 18 * s,
                                    color: (!isSelected && isDark) ? primaryTextColor : null,
                                  ),
                                ),
                                Positioned(
                                  bottom: 8 * s,
                                  left: 6 * s,
                                  child: Image.asset(
                                    'assets/images/music.webp',
                                    width: 16 * s,
                                    height: 16 * s,
                                    color: isDark ? primaryTextColor : null,
                                  ),
                                ),
                                Positioned(
                                  bottom: 4 * s,
                                  right: 4 * s,
                                  child: Text(
                                    item['size'],
                                    style: TextStyle(
                                      fontSize: 8,
                                      fontWeight: FontWeight.w500,
                                      color: primaryTextColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

            // 🔹 Add / Unlock Files button
            if (showPhotosGrid || selectedIndex == 2)
              Positioned(
                bottom: 30 * s,
                left: 0,
                right: 0,
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: w * 0.9, // ✅ Never exceed 90% of screen width
                      minWidth: 160 * s, // ✅ Avoid shrinking too tiny
                    ),
                    child: ElevatedButton(
                      onPressed: () async {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark
                            ? const Color.fromRGBO(65, 83, 94, 1)
                            : buttonColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16 * s),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 20 * s,
                          vertical: 10 * s,
                        ),
                        elevation: 2,
                      ),
                      child: FittedBox( // ✅ Auto-shrink when text is long
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              selectedItems.isEmpty
                                  ? 'assets/images/gridicons_add.webp'
                                  : 'assets/images/uis_unlock.webp',
                              width: 20 * s,
                              height: 20 * s,
                              color: isDark ? primaryTextColor : null,
                            ),
                            SizedBox(width: 8 * s),
                            Text(
                              selectedItems.isEmpty
                                  ? 'Add Files'
                                  : selectedItems.length == _items.length
                                  ? 'Unlock All Files'
                                  : 'Unlock ${selectedItems.length} Files',
                              softWrap: false,
                              overflow: TextOverflow.fade, // ✅ fade if super long
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 18 * s, // ✅ scales with screen size
                                fontWeight: FontWeight.w600,
                                height: 1,
                                letterSpacing: 0,
                                color: isDark ? primaryTextColor : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

          ],
        ),
      ),
    );
  }
}
