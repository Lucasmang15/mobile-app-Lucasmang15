import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mockito/mockito.dart';
import 'package:car_culture/pages/home_page.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

void main() {
  group('HomePage Widget Tests', () {
    setUp(() {
      // Use our own mocks
    });

    testWidgets('HomePage builds and shows title "Car Culture"', (WidgetTester tester) async {
      final mockAuth = MockAuthForSignOut();
      final fakeFirestore = FakeFirebaseFirestore();
      await tester.pumpWidget(
        MaterialApp(
          home: HomePage(auth: mockAuth, firestore: fakeFirestore),
        ),
      );

      // Ensure the title is present
      expect(find.text('Car Culture'), findsOneWidget);
      // Ensure the logout button is present
      expect(find.byIcon(Icons.logout), findsOneWidget);
    });

    testWidgets('Logout button calls signOut and navigates to /login', (WidgetTester tester) async {
      final mockAuth = MockAuthForSignOut();
      final fakeFirestore = FakeFirebaseFirestore();
      await tester.pumpWidget(
        MaterialApp(
          initialRoute: '/',
          routes: {
            '/': (context) => HomePage(auth: mockAuth, firestore: fakeFirestore),
            '/login': (context) => const Scaffold(body: Text('Login Screen')),
          },
        ),
      );

      // Tap the logout icon
      await tester.tap(find.byIcon(Icons.logout));
      await tester.pumpAndSettle();

      // Check signOut was called
      expect(mockAuth.signedOut, true);

      // Check navigation to login happened
      expect(find.text('Login Screen'), findsOneWidget);
    });
  });
}

// Mock classes for FirebaseAuth and Firestore
class MockAuthForSignOut extends Mock implements FirebaseAuth {
  bool signedOut = false;
  @override
  Future<void> signOut() async {
    signedOut = true;
  }
  @override
  User? get currentUser => MockUser();
}

class MockUser extends Mock implements User {
  @override
  String get uid => '123';
  @override
  String? get email => 'test@example.com';
}

class MockFirestore extends Mock implements FirebaseFirestore {}
