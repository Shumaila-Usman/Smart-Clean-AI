import 'package:flutter/material.dart';
import 'package:cleaner/pages/Screen16.dart';
import 'package:flutter/services.dart';

class MediaCompression extends StatefulWidget {
  const MediaCompression({super.key});

  @override
  State<MediaCompression> createState() => _MediaCompressionState();
}

class _MediaCompressionState extends State<MediaCompression> {
  final int _reclaimBytes = 1782579200;

  String get _reclaimSizeText {
    const units = ['B', 'KB', 'MB', 'GB', 'TB'];
    double size = _reclaimBytes.toDouble();
    int unit = 0;
    while (size >= 1024 && unit < units.length - 1) {
      size /= 1024;
      unit++;
    }
    final numText = size
        .toStringAsFixed(size < 10 ? 2 : 1)
        .replaceFirst(RegExp(r'\.?0+$'), '');
    return '$numText ${units[unit]}';
  }

  double get _reclaimSizeGB => _reclaimBytes / (1024 * 1024 * 1024);

  final List<Map<String, dynamic>> _items = [
    {'name': 'Large File name...', 'size': '2.4GB', 'icon': ''},
    {'name': 'Large File name...', 'size': '2.4GB', 'icon': ''},
    {'name': 'Large File name...', 'size': '2.4GB', 'icon': ''},
    {'name': 'Large File name...', 'size': '2.4GB', 'icon': ''},
    {'name': 'Large File name...', 'size': '2.4GB', 'icon': ''},
    {'name': 'Large File name...', 'size': '2.4GB', 'icon': ''},
    {'name': 'Large File name...', 'size': '2.4GB', 'icon': ''},
    {'name': 'Large File name...', 'size': '2.4GB', 'icon': ''},
    {'name': 'Movie Name', 'size': '01:30:30', 'icon': 'assets/images/ff06e16d29815f673348f37f73d96ebe3925e09d.webp', 'isVideo': true},
    {'name': 'Movie Name', 'size': '01:30:30', 'icon': 'assets/images/f166f4c5f3e4dabf4e9d6a179e6217566e74d6f1.webp', 'isVideo': true},
    {'name': 'Movie Name', 'size': '01:30:30', 'icon': 'assets/images/dd2d1862e0e195bb6d1f9ac7469b7f3ba7318edc.webp', 'isVideo': true},
    {'name': 'Movie Name', 'size': '01:30:30', 'icon': 'assets/images/9cec40bc306cbec85dbfda52aff6d887b7357ff9.webp', 'isVideo': true},
  ];

  final Set<int> _selected = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final w = MediaQuery.of(context).size.width;
    final s = w / 375;
    final crossAxisCount = (w / (110 * s)).floor().clamp(2, 4);

    // ✅ Decide background color dynamically
    final backgroundColor = isDarkMode
        ? theme.scaffoldBackgroundColor // Dark mode background
        : Colors.white; // Light mode background

    // ✅ Sync the status bar with the background
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: backgroundColor, // same as page background
        statusBarIconBrightness:
        isDarkMode ? Brightness.light : Brightness.dark, // icons adapt
        statusBarBrightness:
        isDarkMode ? Brightness.dark : Brightness.light, // for iOS
      ),
    );

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: _buildAppBar(s, isDarkMode, theme),
      body: Column(
        children: [
          _buildTotalSizeRow(s, isDarkMode, theme),
          _buildBlueTipCard(s, theme, isDarkMode),
          SizedBox(height: 8 * s),
          _buildGrid(s, crossAxisCount),
          _buildBottomButton(s, isDarkMode),
        ],
      ),
    );
  }


  PreferredSizeWidget _buildAppBar(double s, bool isDark, ThemeData theme) => AppBar(
    backgroundColor: isDark ? theme.scaffoldBackgroundColor : Colors.white,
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
            Icon(
              Icons.arrow_back,
              color: isDark ? Colors.white : Colors.black,
              size: 22 * s,
            ),
            SizedBox(width: 6 * s),
            Text(
              'Large Files',
              style: TextStyle(
                fontFamily: 'FunnelDisplay',
                fontSize: 16 * s,
                fontWeight: FontWeight.w500,
                color: isDark ? theme.textTheme.bodyLarge!.color : Colors.black,
              ),
            ),

          ],
        ),
      ),
    ),
  );

  Widget _buildTotalSizeRow(double s, bool isDark, ThemeData theme) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 22 * s, vertical: 4 * s),
    child: Row(
      children: [
        Text(
          'Total Size',
          style: TextStyle(
            fontFamily: 'FunnelDisplay',
            fontSize: 16 * s,
            fontWeight: FontWeight.w500,
            color: isDark
                ? theme.textTheme.bodyLarge!.color // ✅ primary text color in dark
                : const Color(0xFF2B2B2B),
          ),
        ),

        const Spacer(),
        Text(
          '7.66 GB',
          style: TextStyle(
            fontFamily: 'FunnelDisplay',
            fontSize: 18 * s,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF0571FA), // ✅ same blue in both modes
          ),
        ),

      ],
    ),
  );

  Widget _buildBlueTipCard(double s, ThemeData theme, bool isDark) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 20 * s),
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.all(12 * s),
      decoration: BoxDecoration(
        color: isDark
            ? const Color.fromRGBO(56, 69, 87, 1)  // ✅ dark mode color
            : const Color(0xFF0571FA),              // ✅ light mode stays blue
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
                  color: Colors.white, // keep white text for better contrast
                ),
              ),
              Text(
                'to save up to 15% space.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12 * s,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  color: Colors.white, // keep white text for better contrast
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
                  color: Colors.white, // always white for visibility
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
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _buildGrid(double s, int crossAxisCount) => Expanded(
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20 * s),
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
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
  );

  Widget _buildBottomButton(double s, bool isDark) {
    final theme = Theme.of(context);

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
            final backgroundColor = isDarkMode
                ? theme.scaffoldBackgroundColor
                : Colors.white;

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
              color: isDark
                  ? const Color.fromRGBO(65, 83, 94, 1) // ✅ Dark mode BG as requested
                  : const Color.fromRGBO(223, 230, 234, 1), // Light mode stays same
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
                color: isDark
                    ? theme.textTheme.bodyLarge!.color // ✅ Primary text color for dark theme
                    : const Color.fromRGBO(154, 168, 175, 1),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCell(int index, double s) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final item = _items[index];
    final picked = _selected.contains(index);
    final isVideo = item['isVideo'] == true;
    final isPlaceholder = index <= 7; // ✅ first 8 are placeholder widgets

    return GestureDetector(
      onTap: () =>
          setState(() => picked ? _selected.remove(index) : _selected.add(index)),
      child: Container(
        decoration: BoxDecoration(
          // ✅ Different placeholder BG depending on theme
          color: isPlaceholder
              ? (isDark
              ? const Color.fromRGBO(65, 83, 94, 1) // dark theme
              : const Color(0xFFEDEDED))            // light theme
              : null,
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
                    color: isPlaceholder
                        ? theme.textTheme.bodyLarge!.color
                        : Colors.white,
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
              if (isPlaceholder)
                Positioned(
                  left: 6 * s,
                  bottom: 6 * s,
                  child: Text(
                    item['size'],
                    style: TextStyle(
                      fontSize: 9.5 * s,
                      fontWeight: FontWeight.w500,
                      color: theme.textTheme.bodyLarge!.color,
                    ),
                  ),
                ),
              if (isVideo)
                Positioned(
                  left: 6 * s,
                  bottom: 6 * s,
                  child: Image.asset(
                    'assets/images/basil_play-solid.webp',
                    width: 11 * s,
                    height: 11 * s,
                  ),
                ),
              Positioned(
                right: 6 * s,
                bottom: 6 * s,
                child: isVideo
                    ? Text(
                  item['size'],
                  style: TextStyle(
                    fontSize: 9.5 * s,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    shadows: const [
                      Shadow(blurRadius: 2, color: Colors.black)
                    ],
                  ),
                )
                    : Image.asset(
                  'assets/images/music.webp',
                  width: 11 * s,
                  height: 11 * s,
                  color: isPlaceholder
                      ? theme.textTheme.bodyLarge!.color
                      : Colors.white,
                ),
              ),
              if (picked)
                Positioned(
                  top: 4 * s,
                  right: 4 * s,
                  child: Image.asset(
                    'assets/images/Check1.webp',
                    width: 15 * s,
                    height: 15 * s,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _onDeletePressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Deleted ${_selected.length} file(s).')),
    );
    setState(_selected.clear);
  }
}
