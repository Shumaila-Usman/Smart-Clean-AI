import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ✅ Your Pages
import 'package:cleaner/pages/Music-Gallery.dart';
import 'package:cleaner/pages/Screen12.dart';
import 'package:cleaner/pages/Screen17.dart';
import 'package:cleaner/pages/Screen2.dart';
import 'package:cleaner/pages/Screen1.dart';
import 'package:cleaner/pages/Video-Gallery.dart';

// ✅ Import your global RouteObserver
import 'package:cleaner/pages/route_observer.dart';

// ✅ Import your theme files
import 'package:cleaner/core/theme.dart';
import 'package:cleaner/core/themeProvider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),  // ✅ Provide ThemeProvider globally
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          // ✅ Attach the RouteObserver globally so all pages can listen
          navigatorObservers: [routeObserver],

          // ✅ Theme setup
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeProvider.themeMode,

          // ✅ Start from WelcomePage
          home: const WelcomePage(),

          // ✅ Named routes
          routes: {
            '/storageBoost': (context) => const StorageBoostPage(),
            '/screen17': (context) => const SuccessfullyCleanedPage(),
            '/screen12': (context) => const BoostPhoneDashboard(),
            '/videoGallery': (context) => VideoGallery(initialTabIndex: 1),
            '/musicGallery': (context) => MusicGallery(initialTabIndex: 2),
          },
        );
      },
    );
  }
}
