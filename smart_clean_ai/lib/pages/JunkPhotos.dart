import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ for status bar control
import 'package:cleaner/pages/Screen16.dart';

/// Junk photos cleaner – three titled grids (“Duplicate Images”, “Screenshots”, “Memes”)
class JunkPhotos extends StatefulWidget {
  const JunkPhotos({super.key});
  @override
  State<JunkPhotos> createState() => _JunkPhotosState();
}

class _JunkPhotosState extends State<JunkPhotos> {
  // ───── dynamic reclaim amount (600 MB today) ──────────────────────────
  final int _reclaimBytes = 600 * 1024 * 1024; // 600 MB
  String get _reclaimSizeText {
    const units = ['B', 'KB', 'MB', 'GB', 'TB'];
    double size = _reclaimBytes.toDouble();
    int unit = 0;
    while (size >= 1024 && unit < units.length - 1) {
      size /= 1024;
      unit++;
    }
    final txt = size.toStringAsFixed(size < 10 ? 2 : 1)
        .replaceFirst(RegExp(r'\.?0+$'), '');
    return '$txt ${units[unit]}';
  }

  double get _reclaimSizeGB => _reclaimBytes / (1024 * 1024 * 1024);

  // asset helpers -------------------------------------------------------------
  Map<String, dynamic> _item(String fn) => {
    'name': 'Media File…',
    'icon': 'assets/images/$fn',
    'isVideo': false,
  };
  static const _rowFiles = ['r1.webp', 'r2.webp', 'r3.webp']; // row‑order images

  final Set<int> _selected = {}; // shared selection
  static const _kSpacing = 3.0; // logical spacing between tiles

  // ──────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    // ✅ Match status bar color with page background
    final backgroundColor =
    isDarkMode ? theme.scaffoldBackgroundColor : Colors.white;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: backgroundColor, // ✅ same as Scaffold background
        statusBarIconBrightness:
        isDarkMode ? Brightness.light : Brightness.dark, // Android icons
        statusBarBrightness:
        isDarkMode ? Brightness.dark : Brightness.light, // iOS icons
      ),
    );

    final w = MediaQuery.of(context).size.width;
    final s = w / 375;

    final totalCols = (w / (110 * s)).floor().clamp(2, 4);
    final visibleCols = math.max(1, totalCols - 1);
    final spacingPx = _kSpacing * s;
    final colWidth = (w - spacingPx * (totalCols - 1)) / totalCols;
    final gridWidth =
        colWidth * visibleCols + spacingPx * math.max(0, visibleCols - 1);

    List<Map<String, dynamic>> _buildGridData() => [
      for (var file in _rowFiles)
        for (int i = 0; i < visibleCols; i++) _item(file),
    ];

    int idCursor = 0;

    Widget buildTitledGrid(String title) {
      final items = _buildGridData();
      final startId = idCursor;
      idCursor += items.length;

      return Padding(
        padding: EdgeInsets.only(top: 20 * s),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Padding(
              padding: EdgeInsets.only(bottom: 0.01 * s),
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'FunnelDisplay',
                  fontSize: 16 * s,
                  fontWeight: FontWeight.w500,
                  height: 1.0,
                  letterSpacing: 0,
                  color: isDarkMode
                      ? theme.textTheme.bodyLarge!.color // ✅ dark mode text
                      : const Color(0xFF2B2B2B),
                ),
              ),
            ),

            // Grid
            Transform.translate(
              offset: Offset(0, -25 * s),
              child: SizedBox(
                width: gridWidth,
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: items.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: visibleCols,
                    crossAxisSpacing: spacingPx,
                    mainAxisSpacing: 4 * s,
                    childAspectRatio: 1.0,
                  ),
                  itemBuilder: (_, idx) =>
                      _buildCell(items[idx], startId + idx, s),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor, // ✅ match with status bar
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20 * s),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10 * s),

            // Back arrow + Junk Photos
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 25 * s,
                  bottom: 10 * s,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.arrow_back,
                      color: isDarkMode
                          ? theme.textTheme.bodyLarge!.color // ✅ dark mode
                          : Colors.black,
                      size: 22 * s,
                    ),
                    SizedBox(width: 6 * s),
                    Text(
                      'Junk Photos',
                      style: TextStyle(
                        fontFamily: 'FunnelDisplay',
                        fontSize: 16 * s,
                        fontWeight: FontWeight.w500,
                        color: isDarkMode
                            ? theme.textTheme.bodyLarge!.color // ✅ dark mode
                            : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            _buildTopStats(s, isDarkMode, theme),
            _buildBlueTipCard(s, isDarkMode, theme),

            buildTitledGrid('Duplicate Images'),
            buildTitledGrid('Screenshots'),
            buildTitledGrid('Memes'),
            SizedBox(height: 20 * s),
            Center(child: _buildBottomButton(s)),
            SizedBox(height: 40 * s),
          ],
        ),
      ),
    );
  }

  // ─── UI helpers (unchanged) ───────────────────────────────────────────
  PreferredSizeWidget _buildAppBar(double s) => AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    automaticallyImplyLeading: false,
    leadingWidth: 0,
    titleSpacing: 0,
    title: GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Padding(
        padding: EdgeInsets.only(left: 20 * s, top: 25 * s),
        child: Row(
          children: [
            Icon(Icons.arrow_back, color: Colors.black, size: 22 * s),
            SizedBox(width: 6 * s),
            Text('Junk Photos',
                style: TextStyle(
                  fontFamily: 'FunnelDisplay',
                  fontSize: 16 * s,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                )),
          ],
        ),
      ),
    ),
  );

  Widget _buildTopStats(double s, bool isDark, ThemeData theme) => Padding(
    padding: EdgeInsets.fromLTRB(3 * s, 4 * s, 3 * s, 0),
    child: Row(
      children: [
        Text(
          'Total Size',
          style: TextStyle(
            fontFamily: 'FunnelDisplay',
            fontSize: 16 * s,
            fontWeight: FontWeight.w500,
            color: isDark
                ? theme.textTheme.bodyLarge!.color // ✅ dark mode
                : const Color(0xFF2B2B2B),
          ),
        ),
        const Spacer(),
        Text(
          '1.66 GB',
          style: TextStyle(
            fontFamily: 'FunnelDisplay',
            fontSize: 18 * s,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF0571FA), // stays blue always
          ),
        ),
      ],
    ),
  );

  Widget _buildBlueTipCard(double s, bool isDark, ThemeData theme) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 2 * s),
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.all(12 * s),
      decoration: BoxDecoration(
        color: isDark
            ? const Color.fromRGBO(56, 69, 87, 1) // ✅ dark mode bg tweak
            : const Color(0xFF0571FA),
        borderRadius: BorderRadius.circular(12 * s),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Delete your unwanted large files',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12 * s,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  color: isDark
                      ? theme.textTheme.bodyLarge!.color // ✅ dark mode
                      : Colors.white,
                ),
              ),
              SizedBox(height: 2 * s),
              Text(
                'to save up to 15% space.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12 * s,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  color: isDark
                      ? theme.textTheme.bodyLarge!.color // ✅ dark mode
                      : Colors.white,
                ),
              ),
              SizedBox(height: 8 * s),
              Text(
                _reclaimSizeText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'FunnelDisplay',
                  fontSize: 20 * s,
                  fontWeight: FontWeight.w600,
                  height: 26 / 20,
                  color: isDark
                      ? theme.textTheme.bodyLarge!.color // ✅ dark mode
                      : Colors.white,
                ),
              ),
            ],
          ),
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Center(
              child: Image.asset(
                'assets/images/icon-park-solid_setting.webp',
                width: 45 * s,
                height: 45 * s,
                color: isDark
                    ? theme.textTheme.bodyLarge!.color // ✅ dark mode icon
                    : Colors.white,
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _buildBottomButton(double s) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.only(bottom: 35 * s),
      child: Opacity(
        opacity: _selected.isEmpty ? 0.4 : 1.0,
        child: InkWell(
          borderRadius: BorderRadius.circular(16 * s),
          onTap: () {
            if (_selected.isNotEmpty) _onDeletePressed();

            final theme = Theme.of(context);
            final isDarkMode = theme.brightness == Brightness.dark;
            final backgroundColor =
            isDarkMode ? theme.scaffoldBackgroundColor : Colors.white;

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CleaningPage(
                  cleanedSizeText: '1.66 GB',
                  previousStatusBarColor: backgroundColor, // ✅ pass current background color
                  isPreviousDarkMode: isDarkMode,          // ✅ pass dark mode state
                ),
              ),
            );
          },

          child: Container(
            width: 160 * s,
            height: 44 * s,
            decoration: BoxDecoration(
              color: isDarkMode
                  ? const Color.fromRGBO(65, 83, 94, 1) // ✅ dark mode bg
                  : const Color.fromRGBO(223, 230, 234, 1),
              borderRadius: BorderRadius.circular(16 * s),
            ),
            alignment: Alignment.center,
            child: Text(
              'Delete Files',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 14 * s,
                height: 26 / 14,
                letterSpacing: 0.0,
                color: isDarkMode
                    ? theme.textTheme.bodyLarge!.color // ✅ dark mode text color
                    : const Color.fromRGBO(154, 168, 175, 1),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ─── grid cell (circle / check overlays) ──────────────────────────────
  Widget _buildCell(Map<String, dynamic> item, int id, double s) {
    final picked = _selected.contains(id);

    return GestureDetector(
      onTap: () =>
          setState(() => picked ? _selected.remove(id) : _selected.add(id)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2 * s),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                item['icon'],
                fit: BoxFit.cover,
                filterQuality: FilterQuality.medium,
              ),
            ),
            Positioned(
              top: 6 * s,
              left: 6 * s,
              right: 24 * s,
              child: Text(
                item['name'],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11 * s,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  shadows: const [Shadow(blurRadius: 2, color: Colors.black)],
                ),
              ),
            ),
            if (!picked)
              Positioned(
                top: 4 * s,
                right: 3 * s,
                child: Image.asset(
                  'assets/images/Checker.png',
                  filterQuality: FilterQuality.none,
                ),
              ),
            if (picked)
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
    );
  }

  // ─── delete handler ───────────────────────────────────────────────────
  void _onDeletePressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Deleted ${_selected.length} file(s).')),
    );
    setState(_selected.clear);
  }
}
