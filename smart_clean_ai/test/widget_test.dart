import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cleaner/pages/Screen1.dart'; // WelcomePage
import 'package:cleaner/pages/Screen2.dart'; // StorageBoostPage

void main() {
  // ✅ Smoke test for WelcomePage
  testWidgets('WelcomePage renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: WelcomePage(),
    ));
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(find.text("Welcome"), findsOneWidget); // update text if needed
  });

  // ✅ Smoke test for StorageBoostPage
  testWidgets('StorageBoostPage renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: StorageBoostPage(),
    ));
    expect(find.byType(StorageBoostPage), findsOneWidget);
    expect(find.text("More Storage Space"), findsOneWidget); // ✅ matches initial content
  });

  // ✅ Test StorageBoostPage changes content when tapping Next
  testWidgets('Next button changes content inside StorageBoostPage', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: StorageBoostPage()));

    // Initially it should show "More Storage Space"
    expect(find.text("More Storage Space"), findsOneWidget);

    // Tap on Next → should update to "Eliminate Duplicates"
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text("Eliminate Duplicates"), findsOneWidget);

    // Tap Next again → should update to "Save Hours"
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text("Save Hours"), findsOneWidget);
  });
}
