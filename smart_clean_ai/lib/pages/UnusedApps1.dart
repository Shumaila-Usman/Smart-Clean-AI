import 'package:flutter/material.dart';
import '../widgets/WhiteSection.dart';
import 'package:flutter/services.dart';

/// Full-screen page showing selectable “Unused Apps”
class UnusedApps1 extends StatefulWidget {
  const UnusedApps1({super.key});

  @override
  State<UnusedApps1> createState() => _UnusedApps1State();
}

class _UnusedApps1State extends State<UnusedApps1> {
  final List<String> appNames = [
    'Chrome', 'Facebook', 'Instagram', 'Snapchat', 'Skype',
  ];

  final List<String> iconPaths = [
    'assets/images/social.webp',
    'assets/images/fb.webp',
    'assets/images/ig.webp',
    'assets/images/sc.webp',
    'assets/images/sk.webp',
  ];

  final Set<int> _selected = {}; // store selected indices

  void _toggle(int index) {
    setState(() {
      if (_selected.contains(index)) {
        _selected.remove(index);
      } else {
        _selected.add(index);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final isDark = Theme.of(context).brightness == Brightness.dark;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Stack(
        children: [
          SafeArea(
            child: CleanerWhiteSection(
              isScanning: false,
              rotationController: null,
              isRedBackground: false,
              onNavigateToCleaningPage: () {},
              onActionPressed: () {},
              fullScreenWhite: true,
              headerText: 'Unused Apps',
              showRowBackground: false,
              showBanner: false,
              buttonExtraBottom: 0,
              rows: List.generate(appNames.length, (i) {
                return FileRow(
                  title: appNames[i],
                  iconPath: iconPaths[i],
                  sizeText: '',
                  isScanning: false,
                  selectable: true,
                  selected: _selected.contains(i),
                  onTap: () => _toggle(i),
                  lastUsedText: '1 year ago',
                  showRight: true,
                  showBackground: false,
                  dotColor: Colors.transparent,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
