import 'package:flutter/material.dart';
import '../pages/HomeScreen1.dart';
import '../pages/Screen13.dart';
import '../pages/Setting.dart';
import '../widgets/Bottom_nav_bar.dart';



class DashboardPage extends StatefulWidget {
  final int initialIndex;

  const DashboardPage({Key? key, this.initialIndex = 0}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex; // start from the given index
  }

  final List<Widget> _pages = const [
    CleanupDashboard(),
    FeaturesPage(),
    SettingsPage(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTabTapped: _onTabTapped,
      ),
    );
  }
}
