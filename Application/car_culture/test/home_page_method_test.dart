import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;
import 'package:car_culture/pages/home_page.dart';

// Minimal FakeUser class for this test
class FakeUser extends Fake implements User {
  @override
  final String uid;
  FakeUser(this.uid);
}

// Minimal FakeAuth class for this test
class FakeAuth extends Fake implements FirebaseAuth {
  final User? _user;
  FakeAuth(this._user);
  @override
  User? get currentUser => _user;
}

void main() {
  group('HomePage _formatTimestamp method tests', () {
    late FakeFirebaseFirestore firestore;
    late FakeAuth auth;
    late User fakeUser;

    setUp(() {
      firestore = FakeFirebaseFirestore();
      fakeUser = FakeUser('test_user_id');
      auth = FakeAuth(fakeUser);
    });

    testWidgets('_formatTimestamp should correctly format a recent timestamp as minutes ago', (WidgetTester tester) async {
      // Pump the HomePage widget to get an instance of its state
      await tester.pumpWidget(
        MaterialApp(
          home: HomePage(auth: auth, firestore: firestore),
        ),
      );

      // Get the state instance of HomePage.
      final homePageState = tester.state(find.byType(HomePage));

      // Prepare a timestamp that is 5 minutes ago
      final now = DateTime.now();
      final fiveMinutesAgo = now.subtract(const Duration(minutes: 5));
      final timestampInput = Timestamp.fromDate(fiveMinutesAgo);

      // Call the _formatTimestamp method using dynamic dispatch
      // ignore: avoid_dynamic_calls
      final String result = _HomePageState.formatTimestamp(timestampInput);

      // Assert the expected output
      expect(result, '5 minutes ago');
    });
  });
}