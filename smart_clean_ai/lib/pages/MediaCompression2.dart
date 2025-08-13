import 'package:flutter/material.dart';
import 'package:cleaner/pages/Screen16.dart';
import 'package:flutter/services.dart';

import 'MediaCompression3.dart';

/// “Large Files” / media‑compression page
class MediaCompression1 extends StatefulWidget {
  const MediaCompression1({super.key});

  @override
  State<MediaCompression1> createState() => _MediaCompression1State();
}

class _MediaCompression1State extends State<MediaCompression1> {
  // ── tweak this and everything else follows ────────────────────────────────
  final int _reclaimBytes = 1782579200;

  // 2.  Human‑readable text  ->  “1.66 GB”, “850 MB”, “23.4 KB”, …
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

  // 3.  Convenience getter for pages that still expect “cleanedSizeGB”
  double get _reclaimSizeGB => _reclaimBytes / (1024 * 1024 * 1024);

  // demo data (unchanged)
  final List<Map<String, dynamic>> _items = [
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r1.webp'},
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r2.webp'},
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r3.webp'},
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r4.webp'},
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r5.webp'},
    {'name': 'Media File...', 'size': '2.4GB', 'icon': 'assets/images/r6.webp'},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r7.webp','isVideo':true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r8.webp', 'isVideo':true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/ff06e16d29815f673348f37f73d96ebe3925e09d.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30:30', 'icon': 'assets/images/f166f4c5f3e4dabf4e9d6a179e6217566e74d6f1.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30:30', 'icon': 'assets/images/dd2d1862e0e195bb6d1f9ac7469b7f3ba7318edc.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30:30', 'icon': 'assets/images/9cec40bc306cbec85dbfda52aff6d887b7357ff9.webp', 'isVideo': true},
  ];


  final Set<int> _selected = {};

  // ── build ────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final s = w / 375;                           // master scale factor
    final crossAxisCount = (w / (110 * s)).floor().clamp(2, 4);

    // ✅ Set status bar color same as scaffold background
    final statusBarStyle = SystemUiOverlayStyle(
      statusBarColor: theme.scaffoldBackgroundColor,
      statusBarIconBrightness:
      isDarkMode ? Brightness.light : Brightness.dark,
      statusBarBrightness:
      isDarkMode ? Brightness.dark : Brightness.light,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarStyle,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        extendBodyBehindAppBar: true, // ✅ already present
        appBar: _buildAppBar(s, theme),
        body: SafeArea(
          child: Column(
            children: [
              _buildTotalSizeRow(s, theme),
              _buildBlueTipCard(s, theme, isDarkMode),
              SizedBox(height: 8 * s),
              _buildGrid(s, crossAxisCount),
              _buildBottomButton(s),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(double s, ThemeData theme) => AppBar(
    backgroundColor: Colors.transparent, // <== Make transparent
    elevation: 0,
    automaticallyImplyLeading: false,
    leadingWidth: 0,
    titleSpacing: 0,
    title: GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Padding(
        padding: EdgeInsets.only(left: 20 * s),
        child: Row(
          children: [
            Icon(Icons.arrow_back, color: theme.iconTheme.color, size: 22 * s),
            SizedBox(width: 6 * s),
            Text(
              'Media Compression',
              style: TextStyle(
                fontFamily: 'FunnelDisplay',
                fontSize: 16 * s,
                fontWeight: FontWeight.w500,
                color: theme.textTheme.bodyLarge?.color,
              ),
            ),
          ],
        ),
      ),
    ),
  );



  Widget _buildTotalSizeRow(double s, ThemeData theme) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 22 * s, vertical: 4 * s),
    child: Row(
      children: [
        Text(
          'Total Size',
          style: TextStyle(
            fontFamily: 'FunnelDisplay',
            fontSize: 16 * s,
            fontWeight: FontWeight.w500,
            color: theme.textTheme.bodyLarge?.color,
          ),
        ),
        const Spacer(),
        Text(
          '7.66 GB',
          style: TextStyle(
            fontFamily: 'FunnelDisplay',
            fontSize: 18 * s,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF0571FA),
          ),
        ),
      ],
    ),
  );

  Widget _buildBlueTipCard(double s, ThemeData theme, bool isDarkMode) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 20 * s),
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.all(12 * s),
      decoration: BoxDecoration(
        color: isDarkMode
            ? const Color.fromRGBO(65, 83, 94, 1)
            : const Color(0xFF0571FA),
        borderRadius: BorderRadius.circular(12 * s),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Compress your videos and save',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12 * s,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  color: isDarkMode
                      ? theme.textTheme.bodyLarge?.color
                      : Colors.white,
                ),
              ),
              SizedBox(height: 2 * s),
              Text(
                'storage up to the 50%',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12 * s,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  color: isDarkMode
                      ? theme.textTheme.bodyLarge?.color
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
                  color: isDarkMode
                      ? theme.textTheme.bodyLarge?.color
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
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MediaCompression3(),
              ),
            );
          },
          splashColor: Colors.white24,
          child: Container(
            width: 160 * s,
            height: 44 * s,
            decoration: BoxDecoration(
              color: isDarkMode
                  ? const Color.fromRGBO(65, 83, 94, 1)
                  : const Color.fromRGBO(223, 230, 234, 1),
              borderRadius: BorderRadius.circular(16 * s),
            ),
            alignment: Alignment.center,
            child: Text(
              'Compress Media',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 14 * s,
                height: 26 / 14,
                color: isDarkMode
                    ? theme.textTheme.bodyLarge?.color
                    : const Color.fromRGBO(154, 168, 175, 1),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // -------------------------------------------------------------------------
  //  grid cell + delete handler (unchanged)
  // -------------------------------------------------------------------------
  Widget _buildCell(int index, double s) {
    final item = _items[index];
    final picked = _selected.contains(index);
    final isVideo = item['isVideo'] == true;
    final isPlaceholder = item['icon'] == null || item['icon'].toString().isEmpty;


    return GestureDetector(
      onTap: () =>
          setState(() => picked ? _selected.remove(index) : _selected.add(index)),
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
                    color: isPlaceholder ? const Color(0xFF545454) : Colors.white,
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
                    : const SizedBox.shrink(), // hides music icon for non-videos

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
