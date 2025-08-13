import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ For status bar color control
import 'MediaCompression3.dart';

class PhotoRecovery extends StatefulWidget {
  final bool fromVideoRecovery;
  final bool fromMusicRecovery;
  const PhotoRecovery({
    super.key,
    this.fromVideoRecovery = false,
    this.fromMusicRecovery = false,
  });

  @override
  State<PhotoRecovery> createState() => _PhotoRecoveryState();
}

class _PhotoRecoveryState extends State<PhotoRecovery> {
  final int _reclaimBytes = 1782579200;
  bool _selectAll = false;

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
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r1.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r2.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r3.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r4.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r5.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r6.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r7.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/r8.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/ff06e16d29815f673348f37f73d96ebe3925e09d.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/f166f4c5f3e4dabf4e9d6a179e6217566e74d6f1.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/dd2d1862e0e195bb6d1f9ac7469b7f3ba7318edc.webp', 'isVideo': true},
    {'name': 'Media File...', 'size': '01:30', 'icon': 'assets/images/9cec40bc306cbec85dbfda52aff6d887b7357ff9.webp', 'isVideo': true},
  ];

  final Set<int> _selected = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final w = MediaQuery.of(context).size.width;
    final s = w / 375;
    final crossAxisCount = (w / (110 * s)).floor().clamp(2, 4);

    // ✅ Theme-aware background
    final bgColor = isDark ? theme.scaffoldBackgroundColor : Colors.white;

    // ✅ Set status bar color SAME as page background
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: bgColor,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    ));

    return Scaffold(
      backgroundColor: bgColor,
      appBar: _buildAppBar(s, isDark, theme),
      body: Column(
        children: [
          _buildHeaderRow(s, isDark, theme),
          SizedBox(height: 8 * s),
          _buildGrid(s, crossAxisCount),
          _buildBottomButton(s, isDark, theme),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(double s, bool isDark, ThemeData theme) {
    final titleColor = isDark ? theme.colorScheme.onSurface : Colors.black;
    return AppBar(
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
              Icon(Icons.arrow_back, color: titleColor, size: 22 * s),
              SizedBox(width: 6 * s),
              Text(
                widget.fromMusicRecovery
                    ? 'Music Recovery'
                    : widget.fromVideoRecovery
                    ? 'Videos Recovery'
                    : 'Photo Recovery',
                style: TextStyle(
                  fontFamily: 'FunnelDisplay',
                  fontSize: 16 * s,
                  fontWeight: FontWeight.w500,
                  color: titleColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderRow(double s, bool isDark, ThemeData theme) {
    String title;
    if (widget.fromMusicRecovery) {
      title = 'All Music';
    } else if (widget.fromVideoRecovery) {
      title = 'All Videos';
    } else {
      title = 'All Photos';
    }

    final headerTextColor =
    isDark ? theme.colorScheme.onSurface : const Color(0xFF2B2B2B);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20 * s, vertical: 12 * s),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'FunnelDisplay',
              fontSize: 16 * s,
              fontWeight: FontWeight.w500,
              color: headerTextColor,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _selectAll = !_selectAll;
                if (_selectAll) {
                  _selected.addAll(List.generate(_items.length, (index) => index));
                } else {
                  _selected.clear();
                }
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark
                  ? const Color.fromRGBO(180, 179, 179, 1)
                  : const Color.fromRGBO(240, 240, 240, 1),
              fixedSize: Size(112 * s, 35 * s),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(170 * s),
              ),
              elevation: 0,
              padding: EdgeInsets.zero,
            ),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    _selectAll
                        ? 'assets/images/Check1.webp'
                        : 'assets/images/Checker.png',
                    width: 14 * s,
                    height: 14 * s,
                    color: isDark ? Colors.white : null,
                  ),
                  SizedBox(width: 10 * s),
                  Text(
                    'Select All',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12 * s,
                      fontWeight: FontWeight.w500,
                      height: 1.0,
                      letterSpacing: 0.0,
                      color: isDark ? Colors.black : headerTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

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

  Widget _buildBottomButton(double s, bool isDark, ThemeData theme) {
    final darkTextColor = theme.colorScheme.onSurface;

    return Padding(
      padding: EdgeInsets.only(bottom: 25 * s),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: (_selected.isEmpty
            ? 160
            : _selected.length == _items.length
            ? 210
            : 200 + (_selected.length.toString().length * 8)) *
            s,
        height: 44 * s,
        child: ElevatedButton(
          onPressed: _selected.isEmpty
              ? null
              : () {
            _onDeletePressed();
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => MediaCompression3()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: isDark
                ? (_selected.isEmpty
                ? const Color.fromRGBO(180, 179, 179, 1)
                : const Color.fromRGBO(65, 83, 94, 1))
                : (_selected.isEmpty
                ? const Color.fromRGBO(223, 230, 234, 1)
                : const Color.fromRGBO(2, 164, 255, 1)),
            disabledBackgroundColor: isDark
                ? const Color.fromRGBO(180, 179, 179, 1)
                : const Color.fromRGBO(223, 230, 234, 0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16 * s),
            ),
            padding: EdgeInsets.zero,
            elevation: 0,
          ),
          child: Text(
            _selected.isEmpty
                ? widget.fromMusicRecovery
                ? 'Recover Music'
                : widget.fromVideoRecovery
                ? 'Recover Videos'
                : 'Recover Photos'
                : _selected.length == _items.length
                ? widget.fromMusicRecovery
                ? 'Recover All Music'
                : widget.fromVideoRecovery
                ? 'Recover All Videos'
                : 'Recover All Photos'
                : 'Recover ${_selected.length} ${widget.fromMusicRecovery ? 'Music' : widget.fromVideoRecovery ? 'Videos' : 'Photos'}',
            style: TextStyle(
              fontSize: 14 * s,
              fontWeight: FontWeight.w600,
              fontFamily: 'FunnelDisplay',
              color: isDark
                  ? darkTextColor
                  : (_selected.isEmpty
                  ? const Color.fromRGBO(154, 168, 175, 1)
                  : Colors.white),
            ),
            textAlign: TextAlign.center,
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
    final isPlaceholder = item['icon'] == null || item['icon'].toString().isEmpty;
    final isMusic = widget.fromMusicRecovery;
    final isVideo = widget.fromVideoRecovery;

    return GestureDetector(
      onTap: () =>
          setState(() => picked ? _selected.remove(index) : _selected.add(index)),
      child: Container(
        decoration: BoxDecoration(
          color: isMusic
              ? (isDark
              ? const Color.fromRGBO(29, 46, 58, 1)
              : const Color.fromRGBO(229, 235, 239, 1))
              : null,
          borderRadius: BorderRadius.circular(2 * s),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(2 * s),
          child: Stack(
            children: [
              if (!isMusic && !isPlaceholder)
                Positioned.fill(
                  child: Image.asset(
                    item['icon'],
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.medium,
                  ),
                ),
              if (isMusic)
                Center(
                  child: Image.asset(
                    'assets/images/music1.webp',
                    width: 32,
                    height: 32,
                    color: isMusic && isDark
                        ? theme.colorScheme.onSurface
                        : null,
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
                    color: isMusic
                        ? (isDark
                        ? theme.colorScheme.onSurface
                        : const Color(0xFF2B2B2B))
                        : isPlaceholder
                        ? const Color(0xFF545454)
                        : Colors.white,
                    shadows: isMusic || isPlaceholder
                        ? null
                        : const [Shadow(blurRadius: 2, color: Colors.black)],
                  ),
                ),
              ),
              if (isPlaceholder && !isMusic)
                const Center(
                  child: Image(
                    image: AssetImage('assets/images/solar_file-bold-duotone.webp'),
                    width: 36,
                    height: 36,
                  ),
                ),
              Positioned(
                top: 4 * s,
                right: 4 * s,
                child: Image.asset(
                  picked ? 'assets/images/Check1.webp' : 'assets/images/Checker.png',
                  width: 18 * s,
                  height: 18 * s,
                  color: null,
                ),
              ),
              if (isVideo || isMusic)
                Positioned(
                  bottom: 8 * s,
                  left: 6 * s,
                  child: Image.asset(
                    isMusic ? 'assets/images/music.webp' : 'assets/images/basil_play-solid.webp',
                    width: isMusic ? 16 * s : 10 * s,
                    height: isMusic ? 16 * s : 10 * s,
                    color: isMusic && isDark
                        ? theme.colorScheme.onSurface
                        : null,
                  ),
                ),
              if (isVideo || isMusic)
                Positioned(
                  bottom: 4 * s,
                  right: 4 * s,
                  child: Container(
                    padding:
                    EdgeInsets.symmetric(horizontal: 4 * s, vertical: 2 * s),
                    child: Text(
                      item['size'],
                      style: TextStyle(
                        fontSize: 8 * s,
                        fontWeight: FontWeight.w500,
                        color: isMusic
                            ? (isDark
                            ? theme.colorScheme.onSurface
                            : const Color.fromRGBO(84, 84, 84, 1))
                            : Colors.white,
                      ),
                    ),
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
