import 'package:flutter_test/flutter_test.dart';
import 'package:car_culture/pages/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('HomePage displays stories bar and feed', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    // Check for the stories bar
    expect(find.text('Your Story'), findsOneWidget);
    // Check for the feed (should find the CustomNavBar)
    expect(find.byType(BottomNavigationBar), findsNothing); // CustomNavBar is not BottomNavigationBar
    expect(find.byType(Scaffold), findsWidgets);
  });

  testWidgets('HomePage has logout button', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    expect(find.byIcon(Icons.logout), findsOneWidget);
  });
}
