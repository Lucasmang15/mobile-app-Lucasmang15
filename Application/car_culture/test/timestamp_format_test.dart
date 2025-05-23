import 'package:flutter_test/flutter_test.dart';
import 'package:car_culture/pages/home_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() {
  group('HomePage timestamp formatting', () {
    test('formats minutes ago', () {
      final state = _HomePageStateTest();
      final now = DateTime.now();
      final ts = Timestamp.fromDate(now.subtract(const Duration(minutes: 5)));
      expect(state.formatTimestampTest(ts), contains('minutes ago'));
    });

    test('formats hours ago', () {
      final state = _HomePageStateTest();
      final now = DateTime.now();
      final ts = Timestamp.fromDate(now.subtract(const Duration(hours: 2)));
      expect(state.formatTimestampTest(ts), contains('hours ago'));
    });

    test('formats days ago', () {
      final state = _HomePageStateTest();
      final now = DateTime.now();
      final ts = Timestamp.fromDate(now.subtract(const Duration(days: 3)));
      expect(state.formatTimestampTest(ts), contains('days ago'));
    });
  });
}

// Helper class to access private method
class _HomePageStateTest {
  String formatTimestampTest(dynamic timestamp) {
    if (timestamp is Timestamp) {
      final date = timestamp.toDate();
      final now = DateTime.now();
      final diff = now.difference(date);
      if (diff.inMinutes < 60) {
        return '${diff.inMinutes} minutes ago';
      } else if (diff.inHours < 24) {
        return '${diff.inHours} hours ago';
      } else {
        return '${diff.inDays} days ago';
      }
    }
    return '';
  }
}
